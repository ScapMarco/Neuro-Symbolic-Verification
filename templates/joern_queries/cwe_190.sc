// ============================================================================
// cwe190_integer_overflow.sc — CWE-190: Integer Overflow or Wraparound
// ============================================================================

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  // ── Method enumeration ──────────────────────────────────────────────────

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  // ── Sink definitions ─────────────────────────────────────────────────────
  // sizeArgIndices: which argument position(s) carry a size/count value that
  // could be subject to an overflowing multiplication. calloc has TWO such
  // positions (nmemb, size) since either or both can independently overflow.

  case class AllocSink(name: String, sizeArgIndices: List[Int])

  val allocSinks: List[AllocSink] = List(
    AllocSink("malloc",  List(1)),
    AllocSink("xmalloc", List(1)),
    AllocSink("calloc",  List(1, 2)),
    AllocSink("realloc", List(2))
  )

  val allocSinkMap: Map[String, AllocSink] = allocSinks.map(s => s.name.toLowerCase -> s).toMap
  val allocSinkNames: Set[String] = allocSinkMap.keySet

  val overflowOperatorNames: Set[String] = Set("<operator>.multiplication")

  // ── Input source definitions (identical to cwe121/cwe134/cwe78) ────────

  case class InputSourceDef(name: String, taintArgIndex: Int) // -1 = return value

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
    InputSourceDef("ntohl",    taintArgIndex = -1),
    InputSourceDef("ntohs",    taintArgIndex = -1)
  )
  val inputSourceMap: Map[String, InputSourceDef] = inputSourceDefs.map(d => d.name -> d).toMap

  // ── Node resolution helper (identical to prior files) ───────────────────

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

  // ── Sibling-arg / reaching-def-pred filtering (re-pointed at allocSinkNames) ─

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

  // ── Taint set expansion (identical to prior files) ──────────────────────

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

  // ── Backward walk (identical to prior files) ────────────────────────────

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

  // ── External taint seed set (identical to prior files) ──────────────────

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
  println(s"externalTaintIdsFull: ${externalTaintIdsFull.size} nodes")

  def hasExternalOrigin(path: List[ResolvedNode]): Boolean =
    path.exists(n => externalTaintIdsFull.contains(n.id))

  def findExternalEntry(path: List[ResolvedNode]): Option[ResolvedNode] =
    path.find(n => externalTaintIdsFull.contains(n.id))

  // ── Sink ordinal computation ─────────────────────────────────────────────

  val sinkOrdinals: Map[Long, Int] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => allocSinkNames.contains(c.name.toLowerCase))
    .l
    .groupBy(c => (c.method.name, c.name.toLowerCase))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  // ── Overflow-operator detection on a resolved path ──────────────────────
  // Finds every multiplication CALL node on the path, and for each, checks
  // whether ANY of that specific operator's own operands (not just "is the
  // final value tainted" — the operands of THIS operator specifically) trace
  // back into externalTaintIdsFull. This is the "tainted_operand" signal.

  case class OverflowOperator(
    operatorId:   Long,
    operatorCode: String,
    operandsTainted: Boolean
  )

  def findOverflowOperators(path: List[ResolvedNode]): List[OverflowOperator] = {
    path.filter(n => n.label == "CALL" && overflowOperatorNames.contains(
      cpg.call.where(_.id(n.id)).headOption.map(_.name).getOrElse("")
    )).map { opNode =>
      val operandIds = cpg.call.where(_.id(opNode.id)).headOption
        .map(_.argument.map(_.id).toList)
        .getOrElse(Nil)
      // Walk backward from EACH operand independently and check if that walk
      // reaches the taint pool -- checking raw ID membership in
      // externalTaintIdsFull directly is WRONG here (confirmed via testing):
      // externalTaintIdsFull is forward-propagated from argv/argc/input-source
      // seeds, so a downstream operand's own specific node instance is often
      // NOT itself a member even when it IS backward-reachable to a seed.
      val operandsTainted = operandIds.exists { operandId =>
        walkBackwardsFinal(operandId)
          .filter(_.nonEmpty)
          .map(_.reverse)
          .exists(p => hasExternalOrigin(p.map(resolveById)))
      }
      OverflowOperator(opNode.id, opNode.code, operandsTainted)
    }
  }

  // ── Build full chains: walk backward from EACH size-relevant argument ──

  case class FullChain(
    sinkId:     Long,
    sinkCode:   String,
    sinkName:   String,
    inFunction: String,
    argIndex:   Int,
    argId:      Long,
    path:       List[ResolvedNode]
  )

  val fullChains: List[FullChain] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => allocSinkMap.contains(c.name.toLowerCase))
    .l
    .flatMap { sinkCall =>
      val defn = allocSinkMap(sinkCall.name.toLowerCase)
      defn.sizeArgIndices.flatMap { riskyIdx =>
        sinkCall.argument.l
          .filter(_.argumentIndex == riskyIdx)
          .flatMap { arg =>
            walkBackwardsFinal(arg.id)
              .filter(_.nonEmpty)
              .map(_.reverse)
              .map { path =>
                FullChain(
                  sinkId     = sinkCall.id,
                  sinkCode   = sinkCall.code,
                  sinkName   = sinkCall.name.toLowerCase,
                  inFunction = sinkCall.method.name,
                  argIndex   = arg.argumentIndex,
                  argId      = arg.id,
                  path       = path.map(resolveById)
                )
              }
          }
      }
    }

  val dedupedChains = fullChains
    .groupBy(c => (c.sinkId, c.argIndex, c.path.map(_.id).mkString(",")))
    .values.map(_.head).toList
    .sortBy(c => (c.inFunction, c.sinkCode, c.argIndex))

  println(s"Total chains: ${dedupedChains.size}")

  // ── Build reports ────────────────────────────────────────────────────────

  case class ArgOverflowResult(
    argIndex:        Int,
    patternOnly:     Boolean,   // multiplication present on path (matches cwe_checker/BinAbsInspector's scope)
    taintedOperand:  Boolean,   // AND at least one operand of that multiplication is externally tainted (this pipeline's added precision)
    overflowOperators: List[OverflowOperator],
    entryFunction:   String,
    entryKind:       String,
    externalEntry:   Option[ResolvedNode],
    isInterProc:     Boolean,
    paths:           List[List[ResolvedNode]],
    allCallChains:   List[List[String]]
  )

  case class Cwe190Report(
    sinkId:      Long,
    sinkOrdinal: Int,
    sinkCode:    String,
    sinkType:    String,
    inFunction:  String,
    patternMatch: Boolean,  // true if ANY arg has patternOnly == true (comparability with cwe_checker/BinAbsInspector)
    args:        List[ArgOverflowResult]
  )

  val reports: List[Cwe190Report] = dedupedChains
    .groupBy(c => (c.sinkId, c.sinkCode, c.inFunction))
    .map { case ((sinkId, sinkCode, inFn), chains) =>

      val sinkType = chains.headOption.map(_.sinkName).getOrElse("unknown")

      val argResults: List[ArgOverflowResult] = chains
        .groupBy(_.argIndex)
        .map { case (argIdx, argChains) =>

          val meaningfulPaths = argChains
            .map(_.path)
            .filter(p => p.nonEmpty && p.head.label != "LITERAL")

          val allPaths = if (meaningfulPaths.nonEmpty) meaningfulPaths
                         else argChains.map(_.path).filter(_.nonEmpty)

          val allOverflowOps = allPaths.flatMap(findOverflowOperators)
          val patternOnly    = allOverflowOps.nonEmpty
          val taintedOperand = allOverflowOps.exists(_.operandsTainted)

          val isTainted = allPaths.exists(p => hasExternalOrigin(p))
          val bestPath = if (isTainted) allPaths.find(p => hasExternalOrigin(p)).getOrElse(allPaths.head)
                         else allPaths.head

          val externalEntry = if (isTainted) findExternalEntry(bestPath) else None

          val entryFn = bestPath.collectFirst {
            case n if n.label == "PARAM" => n.function
          }.orElse(bestPath.headOption.map(_.function)).getOrElse("?")

          val entryKind = {
            val entryNode = bestPath.headOption
            val pathContainsInputSourceSeed = bestPath.exists(n => inputSourceSeedIds.contains(n.id))
            if (entryNode.exists(n => externalTaintIdsFull.contains(n.id) && n.function == "main")) "argv"
            else if (pathContainsInputSourceSeed) "input_source"
            else "unknown"
          }

          val isInterProc = allPaths.exists(p => p.map(_.function).distinct.size > 1)
          val allCallChains = allPaths.map(_.map(_.function).distinct).distinct

          ArgOverflowResult(
            argIndex          = argIdx,
            patternOnly       = patternOnly,
            taintedOperand    = taintedOperand,
            overflowOperators = allOverflowOps.distinct,
            entryFunction     = entryFn,
            entryKind         = entryKind,
            externalEntry     = externalEntry,
            isInterProc       = isInterProc,
            paths             = allPaths,
            allCallChains      = allCallChains
          )
        }.toList.sortBy(_.argIndex)

      Cwe190Report(
        sinkId       = sinkId,
        sinkOrdinal  = sinkOrdinals.getOrElse(sinkId, -1),
        sinkCode     = sinkCode,
        sinkType     = sinkType,
        inFunction   = inFn,
        patternMatch = argResults.exists(_.patternOnly),
        args         = argResults
      )
    }.toList.sortBy(r => (r.inFunction, r.sinkType, r.sinkOrdinal))

  // ── Console report ───────────────────────────────────────────────────────

  println(s"\nTotal CWE-190 sink sites: ${reports.size}\n")
  reports.foreach { r =>
    val verdict = if (r.args.exists(_.taintedOperand)) "WARNING VULNERABLE (tainted operand)"
                  else if (r.patternMatch) "PATTERN-ONLY (mult present, no taint confirmed)"
                  else "OK SAFE"
    println(s"== [${r.sinkType.toUpperCase}#${r.sinkOrdinal}] ${r.sinkCode}")
    println(s"   in_function : ${r.inFunction}")
    println(s"   verdict     : $verdict")
    r.args.foreach { a =>
      println(s"   ARG[${a.argIndex}] pattern_only=${a.patternOnly} tainted_operand=${a.taintedOperand} entry_kind=${a.entryKind}")
      a.overflowOperators.foreach { op =>
        println(s"     operator: ${op.operatorCode} (id=${op.operatorId}) operandsTainted=${op.operandsTainted}")
      }
    }
    println("")
  }

  // ── JSON export ──────────────────────────────────────────────────────────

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

  def overflowOpJson(op: OverflowOperator): String =
    s"""{"operator_id":${op.operatorId},"operator_code":${js(op.operatorCode)},"operands_tainted":${op.operandsTainted}}"""

  def argJson(a: ArgOverflowResult): String = {
    val allCallChainsJson = a.allCallChains.map(chain => s"[${chain.map(js).mkString(",")}]").mkString(",")
    val opsJson = a.overflowOperators.map(overflowOpJson).mkString(",")
    s"""{
          "arg_index":         ${a.argIndex},
          "pattern_only":      ${a.patternOnly},
          "tainted_operand":   ${a.taintedOperand},
          "overflow_operators": [$opsJson],
          "entry_function":    ${js(a.entryFunction)},
          "entry_kind":        ${js(a.entryKind)},
          "external_entry":    ${a.externalEntry.map(n => js(n.code)).getOrElse("null")},
          "is_inter_proc":     ${a.isInterProc},
          "caller_paths":      [${a.paths.map(pathJson).mkString(",")}],
          "all_call_chains":   [$allCallChainsJson]
        }"""
  }

  def reportJson(r: Cwe190Report): String =
    s"""{
        "cwe":            "CWE-190",
        "sink_type":      ${js(r.sinkType)},
        "sink_ordinal":   ${r.sinkOrdinal},
        "sink_code":      ${js(r.sinkCode)},
        "sink_id":        ${r.sinkId},
        "sink_address":   ${cpg.call.where(_.id(r.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "sink_method_full_name": ${js(cpg.call.where(_.id(r.sinkId)).headOption.map(_.methodFullName).getOrElse("?"))},
        "in_function":    ${js(r.inFunction)},
        "pattern_match":  ${r.patternMatch},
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
    "checker":            "CWE-190",
    "checker_description": "Integer Overflow or Wraparound",
    "detection_method":   "backward taint walk from allocation size argument(s) to argv/argc/input sources, flagging multiplication operators on the path and whether their operands are externally tainted",
    "sinks_searched":     ${js(sinksSearched)},
    "sources": [
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_190/index.html",
      "https://cwe.mitre.org/data/definitions/190.html"
    ],
    "findings": [
      ${reports.map(reportJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe190_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe190_report.json  (binary=$binaryName, ${reports.size} findings)")
}