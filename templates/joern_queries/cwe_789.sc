// cwe789_excessive_alloc.sc

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  case class AllocSink(name: String, sizeArgIndices: List[Int])

  val allocSinks: List[AllocSink] = List(
    AllocSink("malloc",  List(1)),
    AllocSink("xmalloc", List(1)),
    AllocSink("calloc",  List(1, 2)),
    AllocSink("realloc", List(2))
  )

  val allocSinkMap: Map[String, AllocSink] = allocSinks.map(s => s.name.toLowerCase -> s).toMap
  val allocSinkNames: Set[String] = allocSinkMap.keySet

  val heapThreshold: Long = 1000000L

  val comparisonOperatorNames: Set[String] = Set(
    "<operator>.lessThan",
    "<operator>.lessEqualsThan",
    "<operator>.greaterThan",
    "<operator>.greaterEqualsThan"
  )

  val wrapperNamePattern = "^function_[0-9a-fA-F]+$".r

  val validMethods = cpg.method.l
  val validMethodNames = validMethods
    .map(_.name)
    .filterNot(n => wrapperNamePattern.matches(n))
    .toSet

  case class InputSourceDef(name: String, taintArgIndex: Int)

  val inputSourceDefs: List[InputSourceDef] = List(
    InputSourceDef("read",     taintArgIndex = 2),
    InputSourceDef("recv",     taintArgIndex = 2),
    InputSourceDef("recvfrom", taintArgIndex = 2),
    InputSourceDef("fread",    taintArgIndex = 1),
    InputSourceDef("fgets",    taintArgIndex = 1),
    InputSourceDef("gets",     taintArgIndex = 1),
    InputSourceDef("scanf",    taintArgIndex = 2),
    InputSourceDef("fscanf",   taintArgIndex = 3),
    InputSourceDef("sscanf",   taintArgIndex = 3),
    InputSourceDef("atoi",     taintArgIndex = -1),
    InputSourceDef("atol",     taintArgIndex = -1),
    InputSourceDef("strtol",   taintArgIndex = -1),
    InputSourceDef("ntohl",    taintArgIndex = -1),
    InputSourceDef("ntohs",    taintArgIndex = -1)
  )
  val inputSourceMap: Map[String, InputSourceDef] = inputSourceDefs.map(d => d.name -> d).toMap

  case class ResolvedNode(
    id: Long, label: String, code: String, function: String, argumentIndex: Option[Int]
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

  def isSinkCall(callId: Long): Boolean = cpg.call.where(_.id(callId)).headOption.exists(c =>
      allocSinkNames.contains(c.name.toLowerCase))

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
      case Some(cid) if isSinkCall(cid) => getSiblingArgIds(cid) - nodeId
      case _                            => Set.empty[Long]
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

  def expandTaintSetFull(seeds: Set[Long], maxIter: Int = 20): Set[Long] = {
    var current = seeds
    var iter = 0
    var changed = true
    while (changed && iter < maxIter) {
      val additions = scala.collection.mutable.Set[Long]()
      current.foreach { id =>
        val succs = (
          cpg.parameter.where(_.id(id)).headOption
            .map(_._reachingDefOut.map(_.id).toList)
          .orElse(cpg.identifier.where(_.id(id)).headOption
            .map(_._reachingDefOut.map(_.id).toList))
          .orElse(cpg.call.where(_.id(id)).headOption
            .map(_._reachingDefOut.map(_.id).toList))
        ).getOrElse(Nil)
        .filter(sid =>
          cpg.methodReturn.where(_.id(sid)).isEmpty &&
          cpg.method.where(_.id(sid)).isEmpty)
        additions ++= succs
        val parentCalls = cpg.identifier.where(_.id(id)).headOption.toList
          .flatMap(_._astIn.collect { case c: Call => c })
          .filter(_.name.startsWith("<operator>"))
        parentCalls.foreach { pc =>
          additions += pc.id
          pc._reachingDefOut
            .filter(n =>
              cpg.methodReturn.where(_.id(n.id)).isEmpty &&
              cpg.method.where(_.id(n.id)).isEmpty)
            .foreach(n => additions += n.id)
        }
      }
      val newSet = current ++ additions
      changed = newSet.size > current.size
      current = newSet
      iter += 1
    }
    current
  }

  def walkBackwardsFinal(
    nodeId:   Long,
    visited:  Set[Long] = Set(),
    depth:    Int       = 0,
    maxDepth: Int       = 60
  ): List[List[Long]] = {
    if (visited.contains(nodeId) || depth > maxDepth) return List(Nil)
    if (cpg.literal.where(_.id(nodeId)).nonEmpty) return List(List(nodeId))
    val resolved = resolveById(nodeId)
    if (resolved.label == "UNKNOWN") return List(List(nodeId))
    if (cpg.parameter.where(_.id(nodeId)).nonEmpty) {
      val paramNode = cpg.parameter.where(_.id(nodeId)).head
      val callerArgs: List[Long] = cpg.call
        .filter(c => validMethodNames.contains(c.method.name))
        .flatMap { c =>
          c.callee
            .filter(_.name == paramNode.method.name)
            .flatMap(_.parameter.filter(_.order == paramNode.order))
            .flatMap(_ => c.argument.filter(_.argumentIndex == paramNode.order).map(_.id))
        }.l
      if (callerArgs.isEmpty) return List(List(nodeId))
      return callerArgs.flatMap { argId =>
        walkBackwardsFinal(argId, visited + nodeId, depth + 1, maxDepth)
          .map(path => nodeId :: path)
      }
    }
    val preds = getReachingDefPredsClean(nodeId)
    if (preds.isEmpty) return List(List(nodeId))
    preds.flatMap { pid =>
      walkBackwardsFinal(pid, visited + nodeId, depth + 1, maxDepth)
        .map(path => nodeId :: path)
    }
  }

  val inputSourceSeedIds: Set[Long] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => inputSourceMap.contains(c.name.toLowerCase))
    .flatMap { c =>
      val defn = inputSourceMap(c.name.toLowerCase)
      if (defn.taintArgIndex == -1) {
        List(c.id)
      } else {
        c.argument.filter(_.argumentIndex == defn.taintArgIndex).map(_.id).toList
      }
    }.toSet

  val argvParam = cpg.method.nameExact("main").parameter.filter(_.order == 2).id.headOption
  val argcParam = cpg.method.nameExact("main").parameter.filter(_.order == 1).id.headOption
  val allSeeds: Set[Long] = (Set(argvParam, argcParam).flatten ++ inputSourceSeedIds).toSet

  val externalTaintIdsFull: Set[Long] = expandTaintSetFull(allSeeds)

  def hasExternalOrigin(path: List[ResolvedNode]): Boolean =
    path.exists(n => externalTaintIdsFull.contains(n.id))

  def findExternalEntry(path: List[ResolvedNode]): Option[ResolvedNode] =
    path.find(n => externalTaintIdsFull.contains(n.id))

  val sinkOrdinals: Map[Long, Int] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => allocSinkNames.contains(c.name.toLowerCase))
    .l
    .groupBy(c => (c.method.name, c.name.toLowerCase))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  def parseLiteralValue(code: String): Option[Long] =
    scala.util.Try(code.trim.stripSuffix("L").stripSuffix("U").stripSuffix("l").stripSuffix("u").toLong).toOption

  def hasComparisonOnPath(path: List[ResolvedNode]): Boolean =
    path.exists(n => n.label == "CALL" &&
      cpg.call.where(_.id(n.id)).headOption.exists(c => comparisonOperatorNames.contains(c.name)))

  case class SizeArgAnalysis(
    argIndex:         Int,
    argId:            Long,
    argCode:          String,
    argLabel:         String,
    constantValue:    Option[Long],
    constantExcessive: Boolean,
    isTainted:        Boolean,
    hasBoundsCheck:   Boolean,
    taintedUnbounded: Boolean,
    entryFunction:    String,
    externalEntry:    Option[ResolvedNode],
    isInterProc:      Boolean,
    paths:            List[List[ResolvedNode]]
  )

  case class Cwe789Report(
    sinkId:      Long,
    sinkOrdinal: Int,
    sinkCode:    String,
    sinkType:    String,
    inFunction:  String,
    args:        List[SizeArgAnalysis]
  )

  val reports: List[Cwe789Report] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => allocSinkMap.contains(c.name.toLowerCase))
    .l
    .map { sinkCall =>
      val defn = allocSinkMap(sinkCall.name.toLowerCase)

      val argResults: List[SizeArgAnalysis] = defn.sizeArgIndices.flatMap { riskyIdx =>
        sinkCall.argument.l.filter(_.argumentIndex == riskyIdx).map { arg =>

          if (arg.label == "LITERAL") {
            val constVal = parseLiteralValue(arg.code)
            val excessive = constVal.exists(_ > heapThreshold)
            SizeArgAnalysis(
              argIndex          = riskyIdx,
              argId             = arg.id,
              argCode           = arg.code,
              argLabel          = arg.label,
              constantValue     = constVal,
              constantExcessive = excessive,
              isTainted         = false,
              hasBoundsCheck    = false,
              taintedUnbounded  = false,
              entryFunction     = sinkCall.method.name,
              externalEntry     = None,
              isInterProc       = false,
              paths             = Nil
            )
          } else {
            val rawPaths = walkBackwardsFinal(arg.id)
              .filter(_.nonEmpty)
              .map(_.reverse)
              .map(_.map(resolveById))

            val meaningfulPaths = rawPaths.filter(p => p.nonEmpty && p.head.label != "LITERAL")
            val allPaths = if (meaningfulPaths.nonEmpty) meaningfulPaths else rawPaths

            val tainted = allPaths.exists(p => hasExternalOrigin(p))
            val boundsCheckPresent = allPaths.exists(p => hasComparisonOnPath(p))
            val taintedUnbounded = tainted && !boundsCheckPresent

            val bestPath = if (tainted) allPaths.find(p => hasExternalOrigin(p)).getOrElse(allPaths.headOption.getOrElse(Nil))
                           else allPaths.headOption.getOrElse(Nil)
            val externalEntry = if (tainted) findExternalEntry(bestPath) else None
            val entryFn = bestPath.collectFirst { case n if n.label == "PARAM" => n.function }
              .orElse(bestPath.headOption.map(_.function)).getOrElse(sinkCall.method.name)
            val isInterProc = allPaths.exists(p => p.map(_.function).distinct.size > 1)

            SizeArgAnalysis(
              argIndex          = riskyIdx,
              argId             = arg.id,
              argCode           = arg.code,
              argLabel          = arg.label,
              constantValue     = None,
              constantExcessive = false,
              isTainted         = tainted,
              hasBoundsCheck    = boundsCheckPresent,
              taintedUnbounded  = taintedUnbounded,
              entryFunction     = entryFn,
              externalEntry     = externalEntry,
              isInterProc       = isInterProc,
              paths             = allPaths
            )
          }
        }
      }

      Cwe789Report(
        sinkId      = sinkCall.id,
        sinkOrdinal = sinkOrdinals.getOrElse(sinkCall.id, -1),
        sinkCode    = sinkCall.code,
        sinkType    = sinkCall.name.toLowerCase,
        inFunction  = sinkCall.method.name,
        args        = argResults
      )
    }.sortBy(r => (r.inFunction, r.sinkType, r.sinkOrdinal))

  println(s"\nTotal CWE-789 sink sites: ${reports.size}\n")
  reports.foreach { r =>
    val verdict = if (r.args.exists(a => a.constantExcessive || a.taintedUnbounded)) "WARNING VULNERABLE" else "OK SAFE"
    println(s"== [${r.sinkType.toUpperCase}#${r.sinkOrdinal}] ${r.sinkCode}")
    println(s"   in_function : ${r.inFunction}")
    println(s"   verdict     : $verdict")
    r.args.foreach { a =>
      println(s"   ARG[${a.argIndex}] code=${a.argCode} label=${a.argLabel} const_excessive=${a.constantExcessive} tainted=${a.isTainted} bounds_check=${a.hasBoundsCheck} tainted_unbounded=${a.taintedUnbounded}")
    }
    println("")
  }

  import java.io.{File, PrintWriter}

  def writeFile(path: String, content: String): Unit = {
    val pw = new PrintWriter(new File(path))
    try pw.write(content)
    finally pw.close()
  }

  def escapeStr(s: String): String =
    if (s == null) ""
    else s.replace("\\", "\\\\")
          .replace("\"", "\\\"")
          .replace("\n", "\\n")
          .replace("\r", "\\r")
          .replace("\t", "\\t")

  def js(s: String): String = s""""${escapeStr(s)}""""

  def nodeJson(n: ResolvedNode): String =
    s"""{"id":${n.id},"label":${js(n.label)},"code":${js(n.code)},"function":${js(n.function)},"is_external":${externalTaintIdsFull.contains(n.id)}}"""

  def pathJson(path: List[ResolvedNode]): String = s"[${path.map(nodeJson).mkString(",")}]"

  def argJson(a: SizeArgAnalysis): String =
    s"""{
          "arg_index":          ${a.argIndex},
          "arg_id":             ${a.argId},
          "arg_code":           ${js(a.argCode)},
          "arg_label":          ${js(a.argLabel)},
          "constant_value":     ${a.constantValue.map(_.toString).getOrElse("null")},
          "constant_excessive": ${a.constantExcessive},
          "is_tainted":         ${a.isTainted},
          "has_bounds_check":   ${a.hasBoundsCheck},
          "tainted_unbounded":  ${a.taintedUnbounded},
          "entry_function":     ${js(a.entryFunction)},
          "external_entry":     ${a.externalEntry.map(n => js(n.code)).getOrElse("null")},
          "is_inter_proc":      ${a.isInterProc},
          "caller_paths":       [${a.paths.map(pathJson).mkString(",")}]
        }"""

  def reportJson(r: Cwe789Report): String =
    s"""{
        "cwe":            "CWE-789",
        "sink_type":      ${js(r.sinkType)},
        "sink_ordinal":   ${r.sinkOrdinal},
        "sink_code":      ${js(r.sinkCode)},
        "sink_id":        ${r.sinkId},
        "sink_address":   ${cpg.call.where(_.id(r.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "in_function":    ${js(r.inFunction)},
        "args":           [${r.args.map(argJson).mkString(",")}]
      }"""

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = allocSinks.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-789",
    "checker_description": "Memory Allocation with Excessive Size Value",
    "detection_method":   "constant size arguments checked directly against a heap threshold; non-constant size arguments backward-walked for external taint and checked for the absence of a reachable comparison operator",
    "sinks_searched":     ${js(sinksSearched)},
    "heap_threshold":     $heapThreshold,
    "sources": [
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_789/index.html",
      "https://cwe.mitre.org/data/definitions/789.html"
    ],
    "findings": [
      ${reports.map(reportJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe789_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe789_report.json  (binary=$binaryName, ${reports.size} findings)")
}