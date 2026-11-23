// ============================================================================
// cwe134_format_string.sc — CWE-134: Use of Externally-Controlled Format String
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
  // formatArgIndex uses Joern's 1-based argumentIndex convention (ARG[0] in
  // C source == argumentIndex 1 in Joern, since argumentIndex 0 is reserved
  // for the receiver in method-call-style langs; for plain C calls the first
  // real argument is argumentIndex 1). This mirrors sinkDefs' convention in
  // the existing taint-tracking file (e.g. strcpy dst=argumentIndex 1).

  case class FormatSink(name: String, formatArgIndex: Int, note: String)

  val formatStringSinks: List[FormatSink] = List(
    FormatSink("printf",         1, "Format string is ARG[0] in C source"),
    FormatSink("fprintf",        2, "Format string is ARG[1] in C source (ARG[0] is FILE*)"),
    FormatSink("sprintf",        2, "Format string is ARG[1] in C source (ARG[0] is dst buffer)"),
    FormatSink("snprintf",       3, "Format string is ARG[2] in C source (ARG[0]=dst, ARG[1]=size)"),
    FormatSink("vprintf",        1, "Format string is ARG[0] in C source"),
    FormatSink("vfprintf",       2, "Format string is ARG[1] in C source (ARG[0] is FILE*)"),
    FormatSink("vsprintf",       2, "Format string is ARG[1] in C source (ARG[0] is dst buffer)"),
    FormatSink("vsnprintf",      3, "Format string is ARG[2] in C source (ARG[0]=dst, ARG[1]=size)"),
    FormatSink("scanf",          1, "Format string is ARG[0] in C source"),
    FormatSink("__isoc99_scanf", 1, "glibc symbol-versioned alias for scanf"),
    FormatSink("sscanf",         2, "Format string is ARG[1] in C source (ARG[0] is input str)"),
    FormatSink("__isoc99_sscanf",2, "glibc symbol-versioned alias for sscanf"),
    FormatSink("fscanf",         2, "Format string is ARG[1] in C source (ARG[0] is FILE*)"),
    FormatSink("__isoc99_fscanf",2, "glibc symbol-versioned alias for fscanf"),
    FormatSink("vscanf",         1, "Format string is ARG[0] in C source"),
    FormatSink("vsscanf",        2, "Format string is ARG[1] in C source (ARG[0] is input str)"),
    FormatSink("vfscanf",        2, "Format string is ARG[1] in C source (ARG[0] is FILE*)"),
    FormatSink("syslog",         2, "Format string is ARG[1] in C source (ARG[0] is priority)"),
    FormatSink("vsyslog",        2, "Format string is ARG[1] in C source (ARG[0] is priority)"),
    FormatSink("warn",           1, "Format string is ARG[0] in C source (glibc err.h)"),
    FormatSink("warnx",          1, "Format string is ARG[0] in C source (glibc err.h)"),
    FormatSink("err",            2, "Format string is ARG[1] in C source (ARG[0] is exit code)"),
    FormatSink("errx",           2, "Format string is ARG[1] in C source (ARG[0] is exit code)")
  )

  val formatStringSinkMap: Map[String, FormatSink] =
    formatStringSinks.map(s => s.name.toLowerCase -> s).toMap
  val formatStringSinkNames: Set[String] = formatStringSinkMap.keySet

  // ── Input source definitions (identical to cwe121_buffer_overflow_taint.sc) ─
  // Needed here because taint seeding must be self-contained per the
  // established convention (each .sc file runs standalone; shared helpers
  // are duplicated rather than imported).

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

  // ── Node resolution helper (identical to cwe121) ────────────────────────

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
  // Re-pointed at formatStringSinkNames instead of cwe121's sinksNameA, so
  // sibling-argument filtering actually triggers for printf/scanf-family
  // calls (identical logic otherwise).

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
      formatStringSinkNames.contains(c.name.toLowerCase))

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

  // ── Taint set expansion (identical to cwe121) ───────────────────────────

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

  // ── Backward walk (identical to cwe121) ─────────────────────────────────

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

  // ── External taint seed set (argv/argc + input sources; identical to cwe121) ─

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

  // ── Sink ordinal computation (identical pattern to cwe121/cwe676) ──────

  val sinkOrdinals: Map[Long, Int] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => formatStringSinkNames.contains(c.name.toLowerCase))
    .l
    .groupBy(c => (c.method.name, c.name.toLowerCase))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  // ── Build full chains: walk backward ONLY from the format-string argument ──

  case class FullChain(
    sinkId:     Long,
    sinkCode:   String,
    sinkName:   String,   // exact matched callee name, captured at match time (fixes substring-collision mislabeling)
    inFunction: String,
    argIndex:   Int,
    argId:      Long,
    path:       List[ResolvedNode]
  )

  val fullChains: List[FullChain] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => formatStringSinkMap.contains(c.name.toLowerCase))
    .l
    .flatMap { sinkCall =>
      val defn = formatStringSinkMap(sinkCall.name.toLowerCase)
      sinkCall.argument.l
        .filter(_.argumentIndex == defn.formatArgIndex)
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

  val dedupedChains = fullChains
    .groupBy(c => (c.sinkId, c.argIndex, c.path.map(_.id).mkString(",")))
    .values.map(_.head).toList
    .sortBy(c => (c.inFunction, c.sinkCode, c.argIndex))

  println(s"Total chains: ${dedupedChains.size}")

  // ── Build reports: one FormatStringReport per sink call ────────────────
  // Unlike cwe121's SinkReport (which has multiple args with different roles
  // dst/src/size), each CWE-134 sink has exactly ONE risky argument, so the
  // report simplifies to a single-role structure.

  case class FormatStringReport(
    sinkId:        Long,
    sinkOrdinal:   Int,
    sinkCode:      String,
    sinkType:      String,
    inFunction:    String,
    isTainted:     Boolean,
    externalEntry: Option[ResolvedNode],
    entryFunction: String,
    entryKind:     String,
    isInterProc:   Boolean,
    paths:         List[List[ResolvedNode]],
    allCallChains: List[List[String]]
  )

  val reports: List[FormatStringReport] = dedupedChains
    .groupBy(c => (c.sinkId, c.sinkCode, c.inFunction))
    .map { case ((sinkId, sinkCode, inFn), chains) =>

      // Exact matched name, carried through from FullChain.sinkName — no substring
      // guessing, fixes fscanf-mislabeled-as-scanf bug confirmed via testing.
      val sinkType = chains.headOption.map(_.sinkName).getOrElse("unknown")

      val meaningfulPaths = chains
        .map(_.path)
        .filter(p => p.nonEmpty && p.head.label != "LITERAL")

      val allPaths = if (meaningfulPaths.nonEmpty) meaningfulPaths
                     else chains.map(_.path).filter(_.nonEmpty)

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
        // Fixed: check seed-set membership directly, not call-node syntax in the
        // path — confirmed via testing that input-source taint (e.g. read()'s
        // buffer arg) enters the path as an IDENTIFIER seed node, never as a
        // CALL node for read()/recv()/etc. itself.
        val pathContainsInputSourceSeed = bestPath.exists(n => inputSourceSeedIds.contains(n.id))
        if (entryNode.exists(n => externalTaintIdsFull.contains(n.id) && n.function == "main")) "argv"
        else if (pathContainsInputSourceSeed) "input_source"
        else "unknown"
      }

      val isInterProc = allPaths.exists(p => p.map(_.function).distinct.size > 1)

      val allCallChains = allPaths.map(_.map(_.function).distinct).distinct

      FormatStringReport(
        sinkId        = sinkId,
        sinkOrdinal   = sinkOrdinals.getOrElse(sinkId, -1),
        sinkCode      = sinkCode,
        sinkType      = sinkType,
        inFunction    = inFn,
        isTainted     = isTainted,
        externalEntry = externalEntry,
        entryFunction = entryFn,
        entryKind     = entryKind,
        isInterProc   = isInterProc,
        paths         = allPaths,
        allCallChains = allCallChains
      )
    }.toList.sortBy(r => (r.inFunction, r.sinkType, r.sinkOrdinal))

  // ── Console report (mirrors cwe121's print block, simplified for single-role) ─

  println(s"\nTotal CWE-134 sink sites: ${reports.size}\n")
  reports.foreach { r =>
    r.paths.zipWithIndex.foreach { case (path, pathIdx) =>
      val pathTainted = hasExternalOrigin(path)
      val pathMark    = if (pathTainted) "WARNING" else "OK"
      val entryNode   = path.headOption.map(n => s"${n.code}@${n.function}").getOrElse("?")
      println(s"   PATH[${pathIdx+1}] $pathMark  entry=$entryNode  (${path.size} hops)")
      path.zipWithIndex.foreach { case (n, i) =>
        val ext = if (externalTaintIdsFull.contains(n.id)) " <- EXT" else ""
        val tag = if (i == 0) "ENTRY" else if (i == path.size - 1) "SINK " else s"  $i  "
        println(s"     [$tag] [${n.label}] id=${n.id}  code=${n.code}  fn=${n.function}$ext")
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

  def reportJson(r: FormatStringReport): String = {
    val allCallChainsJson = r.allCallChains.map(chain => s"[${chain.map(js).mkString(",")}]").mkString(",")
    s"""{
        "cwe":            "CWE-134",
        "sink_type":      ${js(r.sinkType)},
        "sink_ordinal":   ${r.sinkOrdinal},
        "sink_code":      ${js(r.sinkCode)},
        "sink_id":        ${r.sinkId},
        "sink_address":   ${cpg.call.where(_.id(r.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "sink_method_full_name": ${js(cpg.call.where(_.id(r.sinkId)).headOption.map(_.methodFullName).getOrElse("?"))},
        "in_function":    ${js(r.inFunction)},
        "entry_function": ${js(r.entryFunction)},
        "entry_kind":     ${js(r.entryKind)},
        "external_entry": ${r.externalEntry.map(n => js(n.code)).getOrElse("null")},
        "is_inter_proc":  ${r.isInterProc},
        "caller_paths":   [${r.paths.map(pathJson).mkString(",")}],
        "all_call_chains": [$allCallChainsJson]
      }"""
  }

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = formatStringSinks.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-134",
    "checker_description": "Use of Externally-Controlled Format String",
    "detection_method":   "backward taint walk from format-string argument to argv/argc or known input sources",
    "sinks_searched":     ${js(sinksSearched)},
    "sources": [
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_134/index.html",
      "https://cwe.mitre.org/data/definitions/134.html"
    ],
    "findings": [
      ${reports.map(reportJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe134_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe134_report.json  (binary=$binaryName, ${reports.size} findings)")
}