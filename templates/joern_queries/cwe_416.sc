// cwe416_use_after_free.sc — CWE-416: Use After Free

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val deallocSinkNames: Set[String] = Set("free", "realloc", "reallocarray")

  case class ResolvedNode(
    id: Long,
    label: String,
    code: String,
    function: String,
    argumentIndex: Option[Int]
  )

  def resolveById(id: Long): ResolvedNode = {
    cpg.parameter.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "PARAM", n.code, n.method.name, Some(n.order)))
    .orElse(cpg.identifier.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "IDENTIFIER", n.code, n.method.name, Some(n.argumentIndex))))
    .orElse(cpg.call.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "CALL", n.code, n.method.name, Some(n.argumentIndex))))
    .orElse(cpg.ret.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "RETURN", n.code, n.method.name, None)))
    .orElse(cpg.methodReturn.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "METHOD_RETURN", n.typeFullName, n.method.name, None)))
    .orElse(cpg.local.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "LOCAL", n.code, n.method.headOption.map(_.name).getOrElse("?"), None)))
    .orElse(cpg.literal.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "LITERAL", n.code, n.method.name, Some(n.argumentIndex))))
    .getOrElse(ResolvedNode(id, "UNKNOWN", s"id=$id", "?", None))
  }

  def getParentCallId(nodeId: Long): Option[Long] = {
    val astParents = (
      cpg.identifier.where(_.id(nodeId)).headOption.map(_._astIn.toList)
      .orElse(cpg.call.where(_.id(nodeId)).headOption.map(_._astIn.toList))
    ).getOrElse(Nil)
    astParents.collectFirst {
      case c: io.shiftleft.codepropertygraph.generated.nodes.Call => c.id
    }
  }

  def getSiblingArgIds(callId: Long): Set[Long] = cpg.call.where(_.id(callId)).headOption
      .map(_.argument.map(_.id).toSet)
      .getOrElse(Set.empty)

  def isDeallocSinkCall(callId: Long): Boolean = cpg.call.where(_.id(callId)).headOption.exists(c =>
      deallocSinkNames.contains(c.name.toLowerCase))

  def getReachingDefPredsClean(nodeId: Long): List[Long] = {
    val rawPreds = (
      cpg.identifier.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList)
      .orElse(cpg.call.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList))
      .orElse(cpg.ret.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList))
    ).getOrElse(Nil)

    val parentCallId  = getParentCallId(nodeId)
    val siblingArgIds = parentCallId match {
      case Some(cid) if isDeallocSinkCall(cid) => getSiblingArgIds(cid) - nodeId
      case _                                   => Set.empty[Long]
    }

    val filtered = rawPreds
      .filter(pred =>
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.Method] &&
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.MethodReturn] &&
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.MethodParameterOut] &&
        !siblingArgIds.contains(pred.id))
      .map(_.id)

    if (filtered.isEmpty) {
      cpg.call.where(_.id(nodeId)).headOption match {
        case Some(c) if c.name.startsWith("<operator>") =>
          c.argument.map(_.id).toList
        case _ =>
          filtered
      }
    } else {
      filtered
    }
  }

  def findOriginWithinFunction(
    nodeId:   Long,
    visited:  Set[Long] = Set(),
    depth:    Int       = 0,
    maxDepth: Int        = 60
  ): Option[Long] = {
    if (visited.contains(nodeId) || depth > maxDepth) return None
    if (cpg.literal.where(_.id(nodeId)).nonEmpty) return None
    val resolved = resolveById(nodeId)
    if (resolved.label == "UNKNOWN") return None
    if (resolved.label == "PARAM" || resolved.label == "LOCAL") return Some(nodeId)

    if (resolved.label == "CALL") {
      val isOperator = cpg.call.where(_.id(nodeId)).headOption.exists(_.name.startsWith("<operator>"))
      if (!isOperator) return Some(nodeId)
    }

    val preds = getReachingDefPredsClean(nodeId)
    if (preds.isEmpty) return None
    preds.flatMap { pid =>
      findOriginWithinFunction(pid, visited + nodeId, depth + 1, maxDepth)
    }.headOption
  }

  case class DeallocCall(id: Long, name: String, code: String, inFunction: String, argId: Long, originId: Option[Long])
  case class ReuseCall(id: Long, name: String, code: String, inFunction: String, argId: Long, originId: Option[Long])

  val allDeallocCalls: List[DeallocCall] = cpg.call
    .filter(c => deallocSinkNames.contains(c.name.toLowerCase))
    .l
    .flatMap { c =>
      c.argument.filter(_.argumentIndex == 1).l.map { arg =>
        DeallocCall(c.id, c.name.toLowerCase, c.code, c.method.name, arg.id, findOriginWithinFunction(arg.id))
      }
    }

  val allCallsInScope: List[Call] = cpg.call.l

  def reuseCandidatesForFunction(fnName: String): List[ReuseCall] =
    allCallsInScope
      .filter(_.method.name == fnName)
      .filter(c => !c.name.startsWith("<operator>"))
      .filter(c => !deallocSinkNames.contains(c.name.toLowerCase))
      .flatMap { c =>
        c.argument.filter(_.argumentIndex >= 1).l.map { arg =>
          ReuseCall(c.id, c.name.toLowerCase, c.code, c.method.name, arg.id, findOriginWithinFunction(arg.id))
        }
      }

  case class Finding(
    inFunction:    String,
    sinkType:      String,
    sinkCode:      String,
    sinkId:        Long,
    sinkOrdinal:   Int,
    freeType:      String,
    freeCode:      String,
    freeId:        Long,
    freeOrdinal:   Int,
    originId:      Long
  )

  val byFunction: Map[String, List[DeallocCall]] = allDeallocCalls.groupBy(_.inFunction)

  def sameNameOrdinal(calls: List[Long], targetId: Long, allSameNameSorted: List[Long]): Int =
    allSameNameSorted.indexOf(targetId) + 1

  val findings: List[Finding] = byFunction.flatMap { case (fnName, deallocsInFn) =>
    val reuses = reuseCandidatesForFunction(fnName)
    val deallocsSortedById = deallocsInFn.sortBy(_.id)

    deallocsInFn.flatMap { dc =>
      dc.originId match {
        case None => Nil
        case Some(origin) =>
          val sameNameDeallocs = deallocsSortedById.filter(_.name == dc.name).map(_.id)
          val freeOrdinal = sameNameOrdinal(Nil, dc.id, sameNameDeallocs)

          val laterReusesSameOrigin = reuses.filter(rc =>
            rc.id > dc.id && rc.originId.contains(origin))

          laterReusesSameOrigin.map { rc =>
            val sameNameSinks = allCallsInScope
              .filter(_.method.name == fnName)
              .filter(_.name.toLowerCase == rc.name)
              .map(_.id)
              .sortBy(identity)
            val sinkOrdinal = sameNameOrdinal(Nil, rc.id, sameNameSinks)

            Finding(
              inFunction  = fnName,
              sinkType    = rc.name,
              sinkCode    = rc.code,
              sinkId      = rc.id,
              sinkOrdinal = sinkOrdinal,
              freeType    = dc.name,
              freeCode    = dc.code,
              freeId      = dc.id,
              freeOrdinal = freeOrdinal,
              originId    = origin
            )
          }
      }
    }
  }.toList

  // Same dedup rationale as cwe415_416: multiple arguments of the same call can
  // independently resolve to the same origin, producing duplicate findings for the
  // same statement. One finding per (function, sink call id, free call id).
  val dedupedFindings: List[Finding] = findings
    .groupBy(f => (f.inFunction, f.sinkId, f.freeId))
    .values.map(_.head).toList
    .sortBy(f => (f.inFunction, f.freeId, f.sinkId))

  println(s"\nTotal CWE-416 findings: ${dedupedFindings.size}\n")
  dedupedFindings.foreach { f =>
    println(s"== [CWE-416 USE AFTER FREE] in ${f.inFunction}")
    println(s"   freed_at   : ${f.freeCode} (id=${f.freeId}, ordinal=${f.freeOrdinal})")
    println(s"   reused_at  : ${f.sinkCode} (id=${f.sinkId}, ordinal=${f.sinkOrdinal})")
    println(s"   origin_id  : ${f.originId}")
    println("")
  }

  import java.io.{File, PrintWriter}

  def writeFile(path: String, content: String): Unit = {
    val pw = new PrintWriter(new File(path))
    try pw.write(content) finally pw.close()
  }

  def escapeStr(s: String): String =
    if (s == null) "" else s.replace("\\", "\\\\").replace("\"", "\\\"")
      .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")

  def js(s: String): String = s""""${escapeStr(s)}""""

  def findingJson(f: Finding): String = {
    s"""{
        "cwe":            "CWE-416",
        "finding_type":   "use_after_free",
        "sink_type":      ${js(f.sinkType)},
        "sink_code":      ${js(f.sinkCode)},
        "sink_id":        ${f.sinkId},
        "sink_ordinal":   ${f.sinkOrdinal},
        "sink_address":   ${cpg.call.where(_.id(f.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "in_function":    ${js(f.inFunction)},
        "free_type":      ${js(f.freeType)},
        "free_code":      ${js(f.freeCode)},
        "free_id":        ${f.freeId},
        "free_ordinal":   ${f.freeOrdinal},
        "origin_id":      ${f.originId},
        "pattern_only":   true
      }"""
  }

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-416",
    "checker_description": "Use After Free",
    "detection_method":   "same-function-scoped backward-walk origin correlation: for each deallocation call, resolve the freed argument's origin (first PARAM/LOCAL node reached via reachingDefIn walk, or the return value of a non-operator call if reached first, not following into caller). For each later NON-DEALLOC call (by node id) in the same function, resolve its argument origins the same way. A match on origin node id after a free call flags use_after_free. Reuse candidates that are themselves a dealloc-sink call are excluded entirely - that pattern is CWE-415 (double free), handled by a separate dedicated query.",
    "sinks_searched":     ${js(deallocSinkNames.mkString(", "))},
    "sources": [
      "https://cwe.mitre.org/data/definitions/416.html",
      "https://github.com/fkie-cad/cwe_checker (CWE416 config, deallocation_symbols)"
    ],
    "findings": [
      ${dedupedFindings.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe416_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe416_report.json  (binary=$binaryName, ${dedupedFindings.size} findings)")
}