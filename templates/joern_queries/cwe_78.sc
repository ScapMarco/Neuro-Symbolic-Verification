// ============================================================================
// cwe78_command_injection.sc — CWE-78: OS Command Injection
// ============================================================================

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  // ── Method enumeration (mirrors existing pipeline's approach) ──────────

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  // ── Sink definitions ────────────────────────────────────────────────────
  // riskyArgMode distinguishes the three shapes described above.

  sealed trait RiskyArgMode
  case object FixedArg      extends RiskyArgMode  // single fixed argumentIndex
  case object ArrayPointer  extends RiskyArgMode  // single pointer-to-array argument, walked as-is (approximation)

  case class CommandSink(
    name:          String,
    mode:          RiskyArgMode,
    fixedArgIndex: Option[Int],  // used when mode == FixedArg or ArrayPointer
    note:          String
  )

  // execl/execlp: originally modeled as variadic (arbitrary number of risky
  // args). EMPIRICALLY CONFIRMED via testing that retdec truncates EVERY
  // execl/execlp call to exactly 2 arguments regardless of true source-level
  // arity (verified against calls with 2, 3, and 4 source-level arguments —
  // all showed only argIndex 1 and 2 in the CPG, with any additional variadic
  // arguments and the NULL terminator silently absent). Simplified to
  // FixedArg at index 2 (the one recoverable variadic position) to honestly
  // reflect this toolchain ceiling rather than implying broader coverage via
  // dynamic-arity logic that can never actually find more than one argument.
  val commandSinks: List[CommandSink] = List(
    CommandSink("system", FixedArg,     fixedArgIndex = Some(1), note = "Command string is ARG[0] in C source"),
    CommandSink("popen",  FixedArg,     fixedArgIndex = Some(1), note = "Command string is ARG[0] in C source"),
    CommandSink("execl",  FixedArg,     fixedArgIndex = Some(2), note = "Path (ARG[0]) excluded; only the FIRST variadic argument (ARG[1] in C source) is checkable — retdec truncates all execl calls to 2 arguments regardless of true arity, confirmed empirically; later variadic arguments are unrecoverable from this CPG"),
    CommandSink("execlp", FixedArg,     fixedArgIndex = Some(2), note = "Path (ARG[0]) excluded; only the FIRST variadic argument (ARG[1] in C source) is checkable — retdec truncates all execlp calls to 2 arguments regardless of true arity, confirmed empirically; later variadic arguments are unrecoverable from this CPG"),
    CommandSink("execv",  ArrayPointer, fixedArgIndex = Some(2), note = "Path (ARG[0]) excluded; ARG[1] is a pointer to the argv array — walked as a single identifier, does NOT trace individual argv[i] element writes (approximation, see known_limitations)"),
    CommandSink("execvp", ArrayPointer, fixedArgIndex = Some(2), note = "Path (ARG[0]) excluded; ARG[1] is a pointer to the argv array — walked as a single identifier, does NOT trace individual argv[i] element writes (approximation, see known_limitations)")
  )

  val commandSinkMap: Map[String, CommandSink] = commandSinks.map(s => s.name.toLowerCase -> s).toMap
  val commandSinkNames: Set[String] = commandSinkMap.keySet

  // ── Input source definitions (identical to cwe121/cwe134) ──────────────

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

  // ── Node resolution helper (identical to cwe121/cwe134) ─────────────────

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

  // ── Sibling-arg / reaching-def-pred filtering ───────────────────────────
  // Re-pointed at commandSinkNames instead of cwe121's sinksNameA/cwe134's
  // formatStringSinkNames, so sibling-argument filtering triggers correctly
  // for system/popen/execl/execlp/execv/execvp calls.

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
      commandSinkNames.contains(c.name.toLowerCase))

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

  // ── Taint set expansion (identical to cwe121/cwe134) ────────────────────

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

  // ── Backward walk (identical to cwe121/cwe134) ──────────────────────────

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

  // ── External taint seed set (argv/argc + input sources; identical to cwe121/cwe134) ─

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

  // ── Sink ordinal computation (identical pattern to cwe121/cwe134/cwe676) ─

  val sinkOrdinals: Map[Long, Int] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => commandSinkNames.contains(c.name.toLowerCase))
    .l
    .groupBy(c => (c.method.name, c.name.toLowerCase))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  // ── Build full chains ────────────────────────────────────────────────────
  // riskyArgIndex is retained per-chain so the report can show which specific
  // argument position was found tainted (relevant for execl/execlp, where
  // multiple positions are each walked independently).

  case class FullChain(
    sinkId:       Long,
    sinkCode:     String,
    sinkName:     String,   // exact matched callee name, captured at match time
    inFunction:   String,
    argIndex:     Int,
    argId:        Long,
    path:         List[ResolvedNode]
  )

  val fullChains: List[FullChain] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => commandSinkMap.contains(c.name.toLowerCase))
    .l
    .flatMap { sinkCall =>
      val defn = commandSinkMap(sinkCall.name.toLowerCase)

      // Both remaining modes resolve to a single fixed argument index now
      // that execl/execlp's variadic handling was simplified to FixedArg
      // (see commandSinks definition above for the empirical justification).
      val riskyArgs: List[Int] = List(defn.fixedArgIndex.get)

      riskyArgs.flatMap { riskyIdx =>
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

  // ── Build reports: one CommandInjectionReport per sink call ─────────────
  // Unlike CWE-134 (exactly one arg per sink), a single sink call here may
  // have MULTIPLE risky argument chains (execl/execlp's variadic args), so
  // the report groups all of them under argChains, each independently
  // classified as tainted/not, mirroring CWE-121's per-argument ArgChain
  // structure but without the dst/src/size role split (all risky args share
  // the same "command_arg" role here).

  case class ArgResult(
    argIndex:      Int,
    isTainted:     Boolean,
    externalEntry: Option[ResolvedNode],
    entryFunction: String,
    entryKind:     String,
    isInterProc:   Boolean,
    paths:         List[List[ResolvedNode]],
    allCallChains: List[List[String]]
  )

  case class CommandInjectionReport(
    sinkId:      Long,
    sinkOrdinal: Int,
    sinkCode:    String,
    sinkType:    String,
    inFunction:  String,
    tainted:     Boolean,
    args:        List[ArgResult]
  )

  val reports: List[CommandInjectionReport] = dedupedChains
    .groupBy(c => (c.sinkId, c.sinkCode, c.inFunction))
    .map { case ((sinkId, sinkCode, inFn), chains) =>

      val sinkType = chains.headOption.map(_.sinkName).getOrElse("unknown")

      val argResults: List[ArgResult] = chains
        .groupBy(_.argIndex)
        .map { case (argIdx, argChains) =>

          val meaningfulPaths = argChains
            .map(_.path)
            .filter(p => p.nonEmpty && p.head.label != "LITERAL")

          val allPaths = if (meaningfulPaths.nonEmpty) meaningfulPaths
                         else argChains.map(_.path).filter(_.nonEmpty)

          val isTainted = allPaths.exists(p => hasExternalOrigin(p))

          val bestPath = if (isTainted)
            allPaths.find(p => hasExternalOrigin(p)).getOrElse(allPaths.head)
          else allPaths.head

          val externalEntry = if (isTainted) findExternalEntry(bestPath) else None

          val entryFn = bestPath.collectFirst {
            case n if n.label == "PARAM" => n.function
          }.orElse(bestPath.headOption.map(_.function)).getOrElse("?")

          val entryKind = {
            val entryNode = bestPath.headOption
            // Fixed the same way as cwe134's Bug #2: check seed-set membership
            // directly, not call-node syntax in the path.
            val pathContainsInputSourceSeed = bestPath.exists(n => inputSourceSeedIds.contains(n.id))
            if (entryNode.exists(n => externalTaintIdsFull.contains(n.id) && n.function == "main")) "argv"
            else if (pathContainsInputSourceSeed) "input_source"
            else "unknown"
          }

          val isInterProc = allPaths.exists(p => p.map(_.function).distinct.size > 1)
          val allCallChains = allPaths.map(_.map(_.function).distinct).distinct

          ArgResult(
            argIndex      = argIdx,
            isTainted     = isTainted,
            externalEntry = externalEntry,
            entryFunction = entryFn,
            entryKind     = entryKind,
            isInterProc   = isInterProc,
            paths         = allPaths,
            allCallChains = allCallChains
          )
        }.toList.sortBy(_.argIndex)

      val tainted = argResults.exists(_.isTainted)

      CommandInjectionReport(
        sinkId      = sinkId,
        sinkOrdinal = sinkOrdinals.getOrElse(sinkId, -1),
        sinkCode    = sinkCode,
        sinkType    = sinkType,
        inFunction  = inFn,
        tainted     = tainted,
        args        = argResults
      )
    }.toList.sortBy(r => (r.inFunction, r.sinkType, r.sinkOrdinal))

  // ── Console report ───────────────────────────────────────────────────────

  println(s"\nTotal CWE-78 sink sites: ${reports.size}\n")
  reports.foreach { r =>
    val verdict = if (r.tainted) "WARNING TAINTED" else "OK SAFE (no external taint)"
    println(s"== [${r.sinkType.toUpperCase}#${r.sinkOrdinal}] ${r.sinkCode}")
    println(s"   in_function : ${r.inFunction}")
    println(s"   verdict     : $verdict")
    r.args.foreach { a =>
      val taintMark = if (a.isTainted) "TAINTED" else "local"
      println(s"   ARG[${a.argIndex}] [$taintMark] entry_kind=${a.entryKind} entry_fn=${a.entryFunction}")
      a.paths.zipWithIndex.foreach { case (path, pathIdx) =>
        val pathTainted = hasExternalOrigin(path)
        val pathMark    = if (pathTainted) "WARNING" else "OK"
        val entryNode   = path.headOption.map(n => s"${n.code}@${n.function}").getOrElse("?")
        println(s"     PATH[${pathIdx+1}] $pathMark  entry=$entryNode  (${path.size} hops)")
        path.zipWithIndex.foreach { case (n, i) =>
          val ext = if (externalTaintIdsFull.contains(n.id)) " <- EXT" else ""
          val tag = if (i == 0) "ENTRY" else if (i == path.size - 1) "SINK " else s"  $i  "
          println(s"       [$tag] [${n.label}] id=${n.id}  code=${n.code}  fn=${n.function}$ext")
        }
      }
    }
    println("")
  }

  // ── JSON export (matches pipeline's ---JSON_START---/END--- contract) ──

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

  def argJson(a: ArgResult): String = {
    val allCallChainsJson = a.allCallChains.map(chain => s"[${chain.map(js).mkString(",")}]").mkString(",")
    s"""{
          "arg_index":       ${a.argIndex},
          "role":            "command_arg",
          "is_tainted":      ${a.isTainted},
          "entry_function":  ${js(a.entryFunction)},
          "entry_kind":      ${js(a.entryKind)},
          "external_entry":  ${a.externalEntry.map(n => js(n.code)).getOrElse("null")},
          "is_inter_proc":   ${a.isInterProc},
          "caller_paths":    [${a.paths.map(pathJson).mkString(",")}],
          "all_call_chains": [$allCallChainsJson]
        }"""
  }

  def reportJson(r: CommandInjectionReport): String =
    s"""{
        "cwe":            "CWE-78",
        "sink_type":      ${js(r.sinkType)},
        "sink_ordinal":   ${r.sinkOrdinal},
        "sink_code":      ${js(r.sinkCode)},
        "sink_id":        ${r.sinkId},
        "sink_address":   ${cpg.call.where(_.id(r.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "sink_method_full_name": ${js(cpg.call.where(_.id(r.sinkId)).headOption.map(_.methodFullName).getOrElse("?"))},
        "in_function":    ${js(r.inFunction)},
        "args":           [${r.args.map(argJson).mkString(",")}]
      }"""

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = commandSinks.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-78",
    "checker_description": "Improper Neutralization of Special Elements used in an OS Command (OS Command Injection)",
    "detection_method":   "backward taint walk from command-string/argv-array argument(s) to argv/argc or known input sources",
    "sinks_searched":     ${js(sinksSearched)},
    "sources": [
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_78/index.html",
      "https://cwe.mitre.org/data/definitions/78.html"
    ],
    "findings": [
      ${reports.map(reportJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe78_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe78_report.json  (binary=$binaryName, ${reports.size} findings)")
}