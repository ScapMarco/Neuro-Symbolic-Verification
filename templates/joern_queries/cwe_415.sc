// cwe415_double_free.sc — CWE-415: Double Free

@main def main(cpgFile: String) = {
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

  val allDeallocCalls: List[DeallocCall] = cpg.call
    .filter(c => deallocSinkNames.contains(c.name.toLowerCase))
    .l
    .flatMap { c =>
      c.argument.filter(_.argumentIndex == 1).l.map { arg =>
        DeallocCall(c.id, c.name.toLowerCase, c.code, c.method.name, arg.id, findOriginWithinFunction(arg.id))
      }
    }

  case class Finding(
    detectionPass: String,   // "same_function" or "cross_function_wrapper"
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

  def sameNameOrdinal(targetId: Long, allSameNameSorted: List[Long]): Int =
    allSameNameSorted.indexOf(targetId) + 1

  val byFunction: Map[String, List[DeallocCall]] = allDeallocCalls.groupBy(_.inFunction)

  val sameFunctionFindings: List[Finding] = byFunction.flatMap { case (fnName, deallocsInFn) =>
    val deallocsSortedById = deallocsInFn.sortBy(_.id)

    deallocsInFn.flatMap { dc =>
      dc.originId match {
        case None => Nil
        case Some(origin) =>
          val sameNameDeallocs = deallocsSortedById.filter(_.name == dc.name).map(_.id)
          val freeOrdinal = sameNameOrdinal(dc.id, sameNameDeallocs)

          val laterSameOriginDeallocs = deallocsInFn.filter(other =>
            other.id > dc.id && other.originId.contains(origin))

          laterSameOriginDeallocs.map { other =>
            val sameNameSinks = deallocsSortedById
              .filter(_.name == other.name)
              .map(_.id)
            val sinkOrdinal = sameNameOrdinal(other.id, sameNameSinks)

            Finding(
              detectionPass = "same_function",
              inFunction  = fnName,
              sinkType    = other.name,
              sinkCode    = other.code,
              sinkId      = other.id,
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

  val deallocsByFunction: Map[String, List[DeallocCall]] = allDeallocCalls.groupBy(_.inFunction)

  val wrapperFunctionNames: Set[String] = deallocsByFunction.collect {
    case (fnName, List(singleDealloc)) if resolveById(singleDealloc.argId).label == "PARAM" ||
        singleDealloc.originId.exists(oid => resolveById(oid).label == "PARAM") =>
      fnName
  }.toSet

  case class WrapperCallSite(callId: Long, code: String, callerFunction: String, argId: Long, originId: Option[Long])

  val wrapperCallSitesWithName: List[(String, WrapperCallSite)] = wrapperFunctionNames.toList.flatMap { wrapperName =>
    cpg.call.name(wrapperName)
      .l
      .flatMap { c =>
        c.argument.filter(_.argumentIndex == 1).l.map { arg =>
          (wrapperName, WrapperCallSite(c.id, c.code, c.method.name, arg.id, findOriginWithinFunction(arg.id)))
        }
      }
  }

  val crossFunctionFindings: List[Finding] = wrapperCallSitesWithName
    .groupBy { case (wrapperName, wcs) => (wrapperName, wcs.callerFunction) }
    .flatMap { case ((wrapperName, callerFn), sites) =>
      val sitesSorted = sites.map(_._2).sortBy(_.callId)
      val withOrigin = sitesSorted.filter(_.originId.isDefined)

      withOrigin.flatMap { site =>
        val laterSameOrigin = withOrigin.filter(other =>
          other.callId > site.callId && other.originId == site.originId)

        val sameCalleeSites = sitesSorted.map(_.callId)

        laterSameOrigin.map { other =>
          Finding(
            detectionPass = "cross_function_wrapper",
            inFunction  = callerFn,
            sinkType    = wrapperName,
            sinkCode    = other.code,
            sinkId      = other.callId,
            sinkOrdinal = sameCalleeSites.indexOf(other.callId) + 1,
            freeType    = wrapperName,
            freeCode    = site.code,
            freeId      = site.callId,
            freeOrdinal = sameCalleeSites.indexOf(site.callId) + 1,
            originId    = site.originId.get
          )
        }
      }
    }.toList

  val allFindings: List[Finding] = sameFunctionFindings ++ crossFunctionFindings

  val dedupedFindings: List[Finding] = allFindings
    .groupBy(f => (f.inFunction, f.sinkId, f.freeId))
    .values.map(_.head).toList
    .sortBy(f => (f.inFunction, f.freeId, f.sinkId))

  println(s"\nTotal CWE-415 findings: ${dedupedFindings.size}\n")
  dedupedFindings.foreach { f =>
    println(s"== [CWE-415 DOUBLE FREE / ${f.detectionPass}] in ${f.inFunction}")
    println(s"   freed_at   : ${f.freeCode} (id=${f.freeId}, ordinal=${f.freeOrdinal})")
    println(s"   refreed_at : ${f.sinkCode} (id=${f.sinkId}, ordinal=${f.sinkOrdinal})")
    println(s"   origin_id  : ${f.originId}")
    println("")
  }

  if (wrapperFunctionNames.nonEmpty) {
    println(s"Wrapper functions identified for cross-function pass: ${wrapperFunctionNames.mkString(", ")}\n")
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
        "cwe":            "CWE-415",
        "finding_type":   "double_free",
        "detection_pass": ${js(f.detectionPass)},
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

  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-415",
    "checker_description": "Double Free",
    "detection_method":   "two passes: (1) same-function-scoped backward-walk origin correlation between dealloc call nodes in the same function; (2) cross-function correlation for single-dealloc wrapper functions called twice from the same caller with arguments resolving to the same origin in the caller's scope.",
    "sinks_searched":     ${js(deallocSinkNames.mkString(", "))},
    "sources": [
      "https://cwe.mitre.org/data/definitions/415.html",
      "https://github.com/fkie-cad/cwe_checker (CWE416 config, deallocation_symbols)"
    ],
    "findings": [
      ${dedupedFindings.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe415_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe415_report.json  (binary=$binaryName, ${dedupedFindings.size} findings)")
}