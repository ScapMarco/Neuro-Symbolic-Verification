// ============================================================================
// cwe252_unchecked_return.sc — CWE-252: Unchecked Return Value
// ============================================================================

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  // Sink definitions. category is for reporting only. Ambiguous-signal
  // sinks (atoi/strtol/etc, where 0 means both failure and valid zero)
  // still work under our "any comparison touches the value" check.

  case class ReturnCheckSink(name: String, category: String, note: String)

  val returnCheckSinks: List[ReturnCheckSink] = List(
    ReturnCheckSink("malloc",  "alloc", "NULL on failure"),
    ReturnCheckSink("calloc",  "alloc", "NULL on failure"),
    ReturnCheckSink("realloc", "alloc", "NULL on failure; leaks original block if reassigned unchecked"),
    ReturnCheckSink("posix_memalign", "alloc", "Nonzero on failure"),
    ReturnCheckSink("mmap",    "alloc", "MAP_FAILED on failure"),

    ReturnCheckSink("read",   "io", "-1 on error, short count on partial read"),
    ReturnCheckSink("write",  "io", "-1 on error, short count on partial write"),
    ReturnCheckSink("pread",  "io", "-1 on error, short count on partial read"),
    ReturnCheckSink("preadv", "io", "-1 on error, short count on partial read"),
    ReturnCheckSink("preadv2","io", "-1 on error, short count on partial read"),
    ReturnCheckSink("pwritev","io", "-1 on error, short count on partial write"),
    ReturnCheckSink("pwritev2","io","-1 on error, short count on partial write"),
    ReturnCheckSink("readv",  "io", "-1 on error, short count on partial read"),
    ReturnCheckSink("writev", "io", "-1 on error, short count on partial write"),
    ReturnCheckSink("recv",   "io", "-1 on error, 0 on orderly shutdown"),
    ReturnCheckSink("send",   "io", "-1 on error, short count on partial send"),
    ReturnCheckSink("dup",    "io", "-1 on error"),
    ReturnCheckSink("pipe",   "io", "-1 on error"),
    ReturnCheckSink("pipe2",  "io", "-1 on error"),
    ReturnCheckSink("readlink",   "io", "-1 on error"),
    ReturnCheckSink("readlinkat","io", "-1 on error"),
    ReturnCheckSink("getline",    "io", "-1 on error/EOF"),
    ReturnCheckSink("getdelim",   "io", "-1 on error/EOF"),
    ReturnCheckSink("fgets",  "io", "NULL on error/EOF"),
    ReturnCheckSink("fgetws", "io", "NULL on error/EOF"),
    ReturnCheckSink("fread",  "io", "Short count on error/EOF"),
    ReturnCheckSink("feof",   "io", "Return value must be checked to distinguish EOF from error"),
    ReturnCheckSink("ftell",  "io", "-1 on error"),
    ReturnCheckSink("ftello", "io", "-1 on error"),
    ReturnCheckSink("ftruncate", "io", "Nonzero on error"),
    ReturnCheckSink("fputc",  "io", "EOF on error"),
    ReturnCheckSink("lockf",  "io", "-1 on error"),
    ReturnCheckSink("ftrylockfile", "io", "Nonzero if already locked"),
    ReturnCheckSink("mkstemp",  "io", "-1 on error"),
    ReturnCheckSink("mkstemps", "io", "-1 on error"),
    ReturnCheckSink("mkostemp", "io", "-1 on error"),
    ReturnCheckSink("mkostemps","io", "-1 on error"),

    ReturnCheckSink("setuid",  "privilege", "Silent failure keeps original privileges - CWE-252's canonical example"),
    ReturnCheckSink("seteuid", "privilege", "Silent failure keeps original privileges"),
    ReturnCheckSink("setgid",  "privilege", "Silent failure keeps original privileges"),
    ReturnCheckSink("setegid", "privilege", "Silent failure keeps original privileges"),
    ReturnCheckSink("setreuid","privilege", "Silent failure keeps original privileges"),
    ReturnCheckSink("setregid","privilege", "Silent failure keeps original privileges"),
    ReturnCheckSink("setresuid","privilege","Silent failure keeps original privileges"),
    ReturnCheckSink("setresgid","privilege","Silent failure keeps original privileges"),
    ReturnCheckSink("setrlimit","privilege","-1 on error"),
    ReturnCheckSink("setsid",  "privilege", "-1 on error"),
    ReturnCheckSink("chroot",  "privilege", "-1 on error; unchecked use assumes sandbox is active"),

    ReturnCheckSink("snprintf",  "format", "Chars that would've been written; unchecked misses truncation"),
    ReturnCheckSink("vsnprintf", "format", "Chars that would've been written; unchecked misses truncation"),
    ReturnCheckSink("asprintf",  "format", "-1 on error"),
    ReturnCheckSink("vasprintf", "format", "-1 on error"),

    ReturnCheckSink("scanf",   "scanf", "EOF/short count on failure"),
    ReturnCheckSink("sscanf",  "scanf", "EOF/short count on failure"),
    ReturnCheckSink("fscanf",  "scanf", "EOF/short count on failure"),
    ReturnCheckSink("vscanf",  "scanf", "EOF/short count on failure"),
    ReturnCheckSink("vfscanf", "scanf", "EOF/short count on failure"),

    ReturnCheckSink("access",     "fs", "-1 on error"),
    ReturnCheckSink("faccessat",  "fs", "-1 on error"),
    ReturnCheckSink("chdir",      "fs", "-1 on error"),
    ReturnCheckSink("fchdir",     "fs", "-1 on error"),
    ReturnCheckSink("chown",      "fs", "-1 on error"),
    ReturnCheckSink("fchown",     "fs", "-1 on error"),
    ReturnCheckSink("fchownat",   "fs", "-1 on error"),
    ReturnCheckSink("lchown",     "fs", "-1 on error"),
    ReturnCheckSink("fchmodat",   "fs", "-1 on error"),
    ReturnCheckSink("link",       "fs", "-1 on error"),
    ReturnCheckSink("linkat",     "fs", "-1 on error"),
    ReturnCheckSink("symlink",    "fs", "-1 on error"),
    ReturnCheckSink("symlinkat",  "fs", "-1 on error"),
    ReturnCheckSink("truncate",   "fs", "-1 on error"),
    ReturnCheckSink("stat",       "fs", "-1 on error"),
    ReturnCheckSink("gets",       "fs", "NULL on error/EOF (also independently flagged elsewhere as inherently unsafe)"),

    ReturnCheckSink("getrandom",  "random", "-1 on error, or short count"),
    ReturnCheckSink("getentropy", "random", "-1 on error"),
    ReturnCheckSink("arc4random_uniform", "random", "No error return, but included per cwe_checker parity"),

    ReturnCheckSink("system", "process", "-1/127 on error; unchecked use assumes command ran"),
    ReturnCheckSink("fork",   "process", "-1 on error"),
    ReturnCheckSink("daemon", "process", "-1 on error"),
    ReturnCheckSink("nice",   "process", "-1 on error (ambiguous: -1 can be a valid new niceness)"),
    ReturnCheckSink("prctl",  "process", "-1 on error"),

    ReturnCheckSink("pthread_mutex_lock",    "concurrency", "Nonzero on error"),
    ReturnCheckSink("pthread_mutex_trylock", "concurrency", "Nonzero if already locked"),
    ReturnCheckSink("pthread_spin_lock",     "concurrency", "Nonzero on error"),
    ReturnCheckSink("pthread_spin_trylock",  "concurrency", "Nonzero if already locked"),
    ReturnCheckSink("pthread_cond_wait",     "concurrency", "Nonzero on error"),
    ReturnCheckSink("pthread_cond_timedwait","concurrency", "Nonzero on error/timeout"),

    ReturnCheckSink("atoi",   "conversion", "Ambiguous: 0 means both failure and valid zero"),
    ReturnCheckSink("atol",   "conversion", "Ambiguous: 0 means both failure and valid zero"),
    ReturnCheckSink("atoll",  "conversion", "Ambiguous: 0 means both failure and valid zero"),
    ReturnCheckSink("atof",   "conversion", "Ambiguous: 0.0 means both failure and valid zero"),
    ReturnCheckSink("strtol",  "conversion", "Ambiguous without checking errno; 0/ULONG_MAX on failure"),
    ReturnCheckSink("strtoul", "conversion", "Ambiguous without checking errno"),
    ReturnCheckSink("strtoll", "conversion", "Ambiguous without checking errno"),
    ReturnCheckSink("strtoull","conversion", "Ambiguous without checking errno"),
    ReturnCheckSink("strtod",  "conversion", "Ambiguous without checking errno"),
    ReturnCheckSink("strtof",  "conversion", "Ambiguous without checking errno"),
    ReturnCheckSink("strtold", "conversion", "Ambiguous without checking errno"),

    ReturnCheckSink("getsubopt", "misc", "-1 on error"),
    ReturnCheckSink("confstr",   "misc", "0 on error"),
    ReturnCheckSink("getdomainname", "misc", "-1 on error"),
    ReturnCheckSink("sethostname",   "misc", "-1 on error"),
    ReturnCheckSink("sethostid",     "misc", "-1 on error"),
    ReturnCheckSink("setdomainname", "misc", "-1 on error"),
    ReturnCheckSink("getgroups",     "misc", "-1 on error"),
    ReturnCheckSink("rpmatch",       "misc", "-1 if answer unrecognized"),
    ReturnCheckSink("revoke",        "misc", "-1 on error"),
    ReturnCheckSink("posix_openpt",  "misc", "-1 on error"),
    ReturnCheckSink("ttyname_r",     "misc", "Nonzero on error"),
    ReturnCheckSink("wcrtomb",       "misc", "-1 (as size_t) on error")
  )

  val returnCheckSinkMap: Map[String, ReturnCheckSink] = returnCheckSinks.map(s => s.name -> s).toMap
  val returnCheckSinkNames: Set[String] = returnCheckSinkMap.keySet

  // Comparison operators. equals/notEquals/lessThan/greaterThan CONFIRMED
  // present via probe. logicalNot/conditional: never observed this session
  // (truthy checks canonicalized to explicit == comparisons instead) --
  // kept defensively, treat as unconfirmed.

  val comparisonOperatorSuffixes: Set[String] = Set(
    "equals", "notEquals", "lessThan", "greaterThan",
    "lessEqualsThan", "greaterEqualsThan", "logicalNot", "conditional"
  )

  def isComparisonCall(callName: String): Boolean =
    callName.startsWith("<operator>") &&
    comparisonOperatorSuffixes.exists(sfx => callName == s"<operator>.$sfx")

  // Node resolution (identical to cwe121/cwe134/cwe78).

  case class ResolvedNode(id: Long, label: String, code: String, function: String, argumentIndex: Option[Int])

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

  // Forward use-set expansion (mirrors expandTaintSetFull, forward
  // direction). Fixpoint required: single-hop confirmed insufficient.
  // Fixpoint termination confirmed via direct trace.

  def expandForwardUseSetFull(seeds: Set[Long], maxIter: Int = 20): Set[Long] = {
    var current = seeds
    var iter = 0
    var changed = true
    while (changed && iter < maxIter) {
      val additions = scala.collection.mutable.Set[Long]()
      current.foreach { id =>
        val succs = (
          cpg.identifier.where(_.id(id)).headOption.map(_._reachingDefOut.map(_.id).toList)
          .orElse(cpg.call.where(_.id(id)).headOption.map(_._reachingDefOut.map(_.id).toList))
          .orElse(cpg.parameter.where(_.id(id)).headOption.map(_._reachingDefOut.map(_.id).toList))
        ).getOrElse(Nil)
        additions ++= succs
      }
      val newSet = current ++ additions
      changed = newSet.size > current.size
      current = newSet
      iter += 1
    }
    current
  }

  // Per-sink-call classification.

  sealed trait CheckVerdict
  case object Checked                     extends CheckVerdict
  case object UncheckedDiscardedEntirely  extends CheckVerdict
  case object UncheckedNotCompared        extends CheckVerdict

  case class ReturnCheckResult(
    sinkId: Long, sinkCode: String, sinkName: String, inFunction: String,
    verdict: CheckVerdict, assignedVarCode: Option[String],
    forwardUseSetSize: Int, comparisonNodeCode: Option[String]
  )

  def findAssignmentFor(sinkCall: Call): Option[Call] =
    sinkCall._cfgOut.collectFirst {
      case c: Call if c.name == "<operator>.assignment" &&
                       c.argument.filter(_.argumentIndex == 2).exists(_.id == sinkCall.id) => c
    }

  def classifySinkCall(sinkCall: Call): ReturnCheckResult = {
    findAssignmentFor(sinkCall) match {
      case None =>
        ReturnCheckResult(sinkCall.id, sinkCall.code, sinkCall.name.toLowerCase, sinkCall.method.name,
          UncheckedDiscardedEntirely, None, 0, None)
      case Some(asn) =>
        asn.argument.filter(_.argumentIndex == 1).headOption match {
          case None =>
            ReturnCheckResult(sinkCall.id, sinkCall.code, sinkCall.name.toLowerCase, sinkCall.method.name,
              UncheckedDiscardedEntirely, None, 0, None)
          case Some(lhs) =>
            val forwardSet = expandForwardUseSetFull(Set(lhs.id))
            val comparisonHit = forwardSet.flatMap(id => cpg.call.where(_.id(id)).headOption)
              .find(c => isComparisonCall(c.name))
            comparisonHit match {
              case Some(cmp) =>
                ReturnCheckResult(sinkCall.id, sinkCall.code, sinkCall.name.toLowerCase, sinkCall.method.name,
                  Checked, Some(lhs.code), forwardSet.size, Some(cmp.code))
              case None =>
                ReturnCheckResult(sinkCall.id, sinkCall.code, sinkCall.name.toLowerCase, sinkCall.method.name,
                  UncheckedNotCompared, Some(lhs.code), forwardSet.size, None)
            }
        }
    }
  }

  // Interprocedural: risky helper functions (call-site-level, no return-
  // boundary crossing -- confirmed that edge does not exist via probe).

  def methodReturnsUncheckedSinkValue(m: Method): Boolean = {
    m.call.filter(c => returnCheckSinkNames.contains(c.name.toLowerCase)).l.exists { sc =>
      val result = classifySinkCall(sc)
      val reachesReturn = findAssignmentFor(sc).exists { asn =>
        asn.argument.filter(_.argumentIndex == 1).headOption.exists { lhs =>
          expandForwardUseSetFull(Set(lhs.id)).exists(id => cpg.ret.where(_.id(id)).nonEmpty)
        }
      }
      (result.verdict == UncheckedNotCompared || result.verdict == UncheckedDiscardedEntirely) && reachesReturn
    }
  }

  val riskyHelperFunctionNames: Set[String] = validMethods
    .filter(m => !returnCheckSinkNames.contains(m.name.toLowerCase))
    .filter(methodReturnsUncheckedSinkValue)
    .map(_.name)
    .toSet

  val directSinkCalls: List[Call] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => returnCheckSinkNames.contains(c.name.toLowerCase))
    .l

  val helperSinkCalls: List[Call] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => riskyHelperFunctionNames.contains(c.name))
    .l

  val allSinkCalls: List[Call] = directSinkCalls ++ helperSinkCalls
  val results: List[ReturnCheckResult] = allSinkCalls.map(classifySinkCall)

  val sinkOrdinals: Map[Long, Int] = allSinkCalls
    .groupBy(c => (c.method.name, c.name.toLowerCase))
    .flatMap { case (_, calls) => calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) } }

  // Console report.

  println(s"\nTotal CWE-252 sink sites: ${results.size}\n")
  results.foreach { r =>
    val verdictStr = r.verdict match {
      case Checked                    => "OK CHECKED"
      case UncheckedDiscardedEntirely => "WARNING UNCHECKED (discarded entirely)"
      case UncheckedNotCompared       => "WARNING UNCHECKED (assigned but never compared)"
    }
    println(s"== [${r.sinkName.toUpperCase}#${sinkOrdinals.getOrElse(r.sinkId, -1)}] ${r.sinkCode}")
    println(s"   in_function : ${r.inFunction}")
    println(s"   verdict     : $verdictStr")
    println(s"   assigned_to : ${r.assignedVarCode.getOrElse("(discarded)")}")
    println(s"   forward_use_set_size : ${r.forwardUseSetSize}")
    r.comparisonNodeCode.foreach(c => println(s"   checked_via : $c"))
    println("")
  }
  println(s"Risky helper functions: ${riskyHelperFunctionNames.mkString(", ")}")

  // JSON export. Matches pipeline's ---JSON_START---/END--- contract.

  import java.io.{File, PrintWriter}

  def writeFile(path: String, content: String): Unit = {
    val pw = new PrintWriter(new File(path))
    try pw.write(content) finally pw.close()
  }

  def escapeStr(s: String): String =
    if (s == null) "" else s.replace("\\", "\\\\").replace("\"", "\\\"")
      .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")

  def js(s: String): String = s""""${escapeStr(s)}""""

  def verdictJson(v: CheckVerdict): String = v match {
    case Checked                    => "checked"
    case UncheckedDiscardedEntirely => "unchecked_discarded_entirely"
    case UncheckedNotCompared       => "unchecked_not_compared"
  }

  def resultJson(r: ReturnCheckResult): String = {
    val sinkDef = returnCheckSinkMap.get(r.sinkName)
    s"""{
        "cwe":            "CWE-252",
        "sink_type":      ${js(r.sinkName)},
        "sink_category":  ${js(sinkDef.map(_.category).getOrElse("helper_function"))},
        "sink_note":      ${js(sinkDef.map(_.note).getOrElse("Return value derived from an unchecked call inside this helper function"))},
        "sink_ordinal":   ${sinkOrdinals.getOrElse(r.sinkId, -1)},
        "sink_code":      ${js(r.sinkCode)},
        "sink_id":        ${r.sinkId},
        "sink_address":   ${cpg.call.where(_.id(r.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "sink_method_full_name": ${js(cpg.call.where(_.id(r.sinkId)).headOption.map(_.methodFullName).getOrElse("?"))},
        "in_function":    ${js(r.inFunction)},
        "verdict":        ${js(verdictJson(r.verdict))},
        "assigned_to":    ${r.assignedVarCode.map(js).getOrElse("null")},
        "forward_use_set_size": ${r.forwardUseSetSize},
        "checked_via":    ${r.comparisonNodeCode.map(js).getOrElse("null")}
      }"""
  }

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = returnCheckSinks.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-252",
    "checker_description": "Unchecked Return Value",
    "detection_method":   "forward use-set expansion (fixpoint over _reachingDefOut) from a sink's assignment target, checking whether any reached node is a comparison operator; no assignment at all = discarded entirely",
    "sinks_searched":     ${js(sinksSearched)},
    "risky_helper_functions": [${riskyHelperFunctionNames.map(js).mkString(",")}],
    "sources": [
      "https://cwe.mitre.org/data/definitions/252.html",
      "https://github.com/fkie-cad/cwe_checker (CWE252 config, glibc warn_unused_result symbols)"
    ],
    "findings": [
      ${results.map(resultJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe252_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe252_report.json  (binary=$binaryName, ${results.size} findings)")
}