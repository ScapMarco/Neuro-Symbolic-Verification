@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  // 0 - Importing the CPG
  //importCpg("/home/ubuntu/test/cpg_full_test_code_llvm2cpg.bin.zip")


  // ── CWE-337: Predictable Seed in Pseudo-Random Number Generator ────────────
  // Unlike CWE-119/121 (external-input taint → buffer sink), this CWE flips the
  // taint direction: we're not looking for ATTACKER-controlled data reaching a
  // sink, we're looking for LOW-ENTROPY / PREDICTABLE data reaching a PRNG seed
  // function. The "taint source" set here is small and specific (time/pid-family
  // calls), not argv/network/stdin. A bare literal argument (srand(1)) is an
  // even more direct case and needs no taint walk at all.
  //
  // Reuses the core taint-engine helpers (walkBackwardsFinal, getReachingDefPredsClean,
  // resolveById, expandTaintSetFull) from the established template — only the
  // sink list and the seed (source) set are new.


  // 1 - Define PRNG seeding sink functions
  case class SeedSinkDef(
    name:        String,
    seedArgIndex: Int   // which argument index carries the seed value
  )

  val seedSinkDefs: List[SeedSinkDef] = List(
    SeedSinkDef("srand",     seedArgIndex = 1),
    SeedSinkDef("srandom",   seedArgIndex = 1),
    SeedSinkDef("srand48",   seedArgIndex = 1),
    SeedSinkDef("srandom_r", seedArgIndex = 1)
    // initstate/seed48 excluded for now: different arity/semantics (initstate takes
    // seed + state buffer + size; seed48 takes a 3-element array) — would need a
    // dedicated SeedSinkDef shape if added later, not a drop-in fit for this one.
  )

  val seedSinkMap: Map[String, SeedSinkDef] = seedSinkDefs.map(s => s.name -> s).toMap
  val seedSinkNames: Set[String] = seedSinkDefs.map(_.name).toSet


  // 2 - Define predictability source functions
  // These are NOT external-attacker-controlled sources (that's the OTHER taint
  // direction, used by the buffer-overflow file) — they're LOW-ENTROPY sources:
  // values an attacker can guess or closely bound (wall-clock time, process ID),
  // making any PRNG seeded from them predictable.
  case class PredictableSourceDef(
    name:          String,
    taintArgIndex: Int   // -1 = return value is the predictable value
  )

  val predictableSourceDefs: List[PredictableSourceDef] = List(
    PredictableSourceDef("time",    taintArgIndex = -1),  // time(NULL) -> return value
    PredictableSourceDef("getpid",  taintArgIndex = -1),  // getpid()   -> return value
    PredictableSourceDef("gettid",  taintArgIndex = -1)   // gettid()   -> return value
  )

  val predictableSourceMap: Map[String, PredictableSourceDef] =
    predictableSourceDefs.map(d => d.name -> d).toMap


  // 3 - Filtering by valid internal methods (same pattern as buffer-overflow file)
  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  val functionAddresses: Map[String, String] = validMethods
    .flatMap { m =>
      m.address.map(addr => m.name -> s"0x${addr.toString}")
    }.toMap


  // 4 - Node resolution helper (identical to buffer-overflow file's resolveById)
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


  // 5 - Seed the predictability taint set from time/getpid/gettid call sites
  val predictableSeedIds: Set[Long] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => predictableSourceMap.contains(c.name.toLowerCase))
    .flatMap { c =>
      val defn = predictableSourceMap(c.name.toLowerCase)
      if (defn.taintArgIndex == -1) {
        // Return value is the predictable value: seed from the call node itself
        List(c.id)
      } else {
        c.argument.filter(_.argumentIndex == defn.taintArgIndex).map(_.id).toList
      }
    }.toSet

  println(s"Predictable-source seeds: ${predictableSeedIds.size}")
  predictableSeedIds.foreach { id =>
    val n = resolveById(id)
    println(s"  id=$id [${n.label}] code=${n.code} fn=${n.function}")
  }


  // Expand the predictability taint set (same recursive reachingDefOut expansion
  // as expandTaintSetFull in the buffer-overflow file, kept local to this file
  // since it operates over a completely different seed set)
  def expandPredictableSet(seeds: Set[Long], maxIter: Int = 20): Set[Long] = {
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

  val predictableTaintIdsFull: Set[Long] = expandPredictableSet(predictableSeedIds)
  println(s"predictableTaintIdsFull: ${predictableTaintIdsFull.size} nodes")


  // 6 - Backward walk from a node, following reachingDefIn edges (same shape as
  // walkBackwardsFinal in the buffer-overflow file — kept local since PARAM
  // cross-function walking isn't needed here: srand's seed arg is virtually
  // always computed in the same function it's called from, and keeping this
  // walk shallow/local avoids dragging in unrelated cross-proc noise for a
  // single-argument check)
  def getReachingDefPredsClean(nodeId: Long): List[Long] = {
    val rawPreds = (
      cpg.identifier.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList)
      .orElse(cpg.call.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList))
    ).getOrElse(Nil)

    val filtered = rawPreds
      .filter(pred =>
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.Method] &&
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.MethodReturn] &&
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.MethodParameterOut])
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

  def walkBackwardsLocal(
    nodeId:   Long,
    visited:  Set[Long] = Set(),
    depth:    Int       = 0,
    maxDepth: Int       = 30
  ): List[List[Long]] = {
    if (visited.contains(nodeId) || depth > maxDepth) return List(Nil)
    if (cpg.literal.where(_.id(nodeId)).nonEmpty) return List(List(nodeId))
    val resolved = resolveById(nodeId)
    if (resolved.label == "UNKNOWN") return List(List(nodeId))

    val preds = getReachingDefPredsClean(nodeId)
    if (preds.isEmpty) return List(List(nodeId))
    preds.flatMap { pid =>
      walkBackwardsLocal(pid, visited + nodeId, depth + 1, maxDepth)
        .map(path => nodeId :: path)
    }
  }

  def hasPredictableOrigin(path: List[ResolvedNode]): Boolean =
    path.exists(n => predictableTaintIdsFull.contains(n.id))

  def findPredictableEntry(path: List[ResolvedNode]): Option[ResolvedNode] =
    path.find(n => predictableTaintIdsFull.contains(n.id))


  // 7 - Sink ordinal helper (same pattern as buffer-overflow file, phase-3 compat)
  def computeSinkOrdinals(): Map[Long, Int] = {
    cpg.call
      .filter(c => validMethodNames.contains(c.method.name))
      .filter(c => seedSinkNames.contains(c.name.toLowerCase))
      .l
      .groupBy(c => (c.method.name, c.name.toLowerCase))
      .flatMap { case (_, calls) =>
        calls.sortBy(_.id).zipWithIndex.map { case (c, idx) =>
          c.id -> (idx + 1)
        }
      }.toMap
  }

  val sinkOrdinals: Map[Long, Int] = computeSinkOrdinals()


  // 8 - Build findings: for each srand-family call, examine its seed argument
  case class SeedFinding(
    sinkId:            Long,
    sinkOrdinal:        Int,
    sinkCode:           String,
    sinkType:           String,
    inFunction:         String,
    seedArgId:          Long,
    seedArgCode:        String,
    isLiteralSeed:      Boolean,       // srand(1), srand(0), srand(42) — direct constant
    isPredictableTainted: Boolean,     // seed traces back to time()/getpid()/gettid()
    predictableEntry:   Option[ResolvedNode],
    predictableSourceFn: Option[String], // which fn (time/getpid/gettid) tainted it
    paths:              List[List[ResolvedNode]],
  )

  val seedFindings: List[SeedFinding] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => seedSinkNames.contains(c.name.toLowerCase))
    .l
    .flatMap { sinkCall =>
      val sinkType = seedSinkNames.find(s => sinkCall.name.toLowerCase == s).getOrElse("unknown")
      val sinkDef  = seedSinkMap.get(sinkType)

      sinkDef.toList.flatMap { sd =>
        sinkCall.argument.filter(_.argumentIndex == sd.seedArgIndex).l.map { seedArg =>

          val paths = walkBackwardsLocal(seedArg.id)
            .filter(_.nonEmpty)
            .map(_.reverse)
            .map(_.map(resolveById))

          val isLiteralSeed = cpg.literal.where(_.id(seedArg.id)).nonEmpty ||
            paths.exists(p => p.headOption.exists(_.label == "LITERAL"))

          val isPredictableTainted = paths.exists(p => hasPredictableOrigin(p))

          val predictableEntry = if (isPredictableTainted)
            paths.flatMap(p => findPredictableEntry(p)).headOption
          else None

          val predictableSourceFn = predictableEntry.flatMap { e =>
            predictableSourceMap.keys.find(name => e.code.toLowerCase.contains(name))
          }

          SeedFinding(
            sinkId              = sinkCall.id,
            sinkOrdinal         = sinkOrdinals.getOrElse(sinkCall.id, -1),
            sinkCode            = sinkCall.code,
            sinkType            = sinkType,
            inFunction          = sinkCall.method.name,
            seedArgId           = seedArg.id,
            seedArgCode         = seedArg.code,
            isLiteralSeed       = isLiteralSeed,
            isPredictableTainted = isPredictableTainted,
            predictableEntry    = predictableEntry,
            predictableSourceFn = predictableSourceFn,
            paths               = paths
          )
        }
      }
    }
    .sortBy(f => (f.inFunction, f.sinkType, f.sinkOrdinal))


  // 9 - Print block (mirrors buffer-overflow file's report format)
  println(s"\nTotal PRNG seed sites: ${seedFindings.size}\n")
  seedFindings.foreach { f =>
    val verdict = if (f.isLiteralSeed || f.isPredictableTainted) "⚠  PREDICTABLE SEED" else "✓  SAFE (non-predictable seed)"
    println(s"╔══ [${f.sinkType.toUpperCase}#${f.sinkOrdinal}] ${f.sinkCode}")
    println(s"║   in_function        : ${f.inFunction}")
    println(s"║   verdict            : $verdict")
    println(s"║   seed_arg_code      : ${f.seedArgCode}")
    println(s"║   is_literal_seed    : ${f.isLiteralSeed}")
    println(s"║   is_predictable_tainted : ${f.isPredictableTainted}")
    f.predictableEntry.foreach { e =>
      println(s"║   predictable_entry  : [${e.label}] id=${e.id} code=${e.code} fn=${e.function}")
    }
    f.predictableSourceFn.foreach { s =>
      println(s"║   predictable_source_fn : $s")
    }
    f.paths.zipWithIndex.foreach { case (path, idx) =>
      println(s"║   PATH[${idx+1}]:")
      path.foreach { n =>
        val pred = if (predictableTaintIdsFull.contains(n.id)) " ◄ PREDICTABLE" else ""
        println(s"║     [${n.label}] id=${n.id} code=${n.code} fn=${n.function}$pred")
      }
    }
    println(s"╚══\n")
  }


  // 10 - JSON export (identical helpers/pattern to buffer-overflow file)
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

  def nodeJson(n: ResolvedNode) = {
    val (paramOrder, _, _) = n.label match {
      case "PARAM" =>
        cpg.parameter.where(_.id(n.id)).headOption match {
          case Some(p) =>
            val allParams = p.method.parameter.sortBy(_.order).map(_.typeFullName).toList
            (p.order, allParams.size, allParams)
          case None => (-1, -1, Nil)
        }
      case _ => (-1, -1, Nil)
    }
    s"""{"id":${n.id},"label":${js(n.label)},"code":${js(n.code)},"function":${js(n.function)},"param_order":$paramOrder,"is_predictable":${predictableTaintIdsFull.contains(n.id)}}"""
  }

  val reportCweTags: List[String] = List("CWE-337")

  def findingJson(f: SeedFinding) = {
    def pathJson(path: List[ResolvedNode]) = s"[${path.map(nodeJson).mkString(",")}]"
    val tagsJson = (if (f.isLiteralSeed || f.isPredictableTainted) reportCweTags else Nil).map(js).mkString(",")

    s"""{
        "sink_type":    ${js(f.sinkType)},
        "sink_group":   "PRNG_SEED",
        "sink_ordinal": ${f.sinkOrdinal},
        "sink_code":    ${js(f.sinkCode)},
        "sink_id":      ${f.sinkId},
        "sink_address": ${cpg.call.where(_.id(f.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "sink_method_full_name": ${js(cpg.call.where(_.id(f.sinkId)).headOption.map(_.methodFullName).getOrElse("?"))},
        "in_function":  ${js(f.inFunction)},
        "cwe_tags":     [$tagsJson],
        "seed_arg_id":  ${f.seedArgId},
        "seed_arg_code": ${js(f.seedArgCode)},
        "is_literal_seed": ${f.isLiteralSeed},
        "is_predictable_tainted": ${f.isPredictableTainted},
        "predictable_entry": ${f.predictableEntry.map(e => js(e.code)).getOrElse("null")},
        "predictable_source_fn": ${f.predictableSourceFn.map(js).getOrElse("null")},
        "paths": [${f.paths.map(pathJson).mkString(",")}]
      }"""
  }

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = seedSinkDefs.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "sinks_searched":     ${js(sinksSearched)},
    "function_addresses": {${functionAddresses.map { case (n,a) => s"${js(n)}:${js(a)}" }.mkString(",")}},
    "findings": [
      ${seedFindings.map(findingJson).mkString(",\n    ")}
    ]
  }"""

  writeFile("/tmp/cwe337_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe337_report.json  (binary=$binaryName, ${seedFindings.size} findings)")

}