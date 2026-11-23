// cwe338_weak_prng.sc

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val validMethods = cpg.method.l

  val weakPrngSinkNames: Set[String] = Set(
    "rand", "random", "drand48", "lrand48", "mrand48", "rand_r"
  )

  val seedFunctionNames: Set[String] = Set(
    "srand", "srandom", "srand48", "srandom_r"
  )

  val functionAddresses: Map[String, String] = validMethods
    .flatMap { m =>
      m.address.map(addr => m.name -> s"0x${addr.toString}")
    }.toMap

  case class WeakPrngCall(id: Long, name: String, code: String, inFunction: String)

  val allWeakPrngCalls: List[WeakPrngCall] = cpg.call
    .filter(c => weakPrngSinkNames.contains(c.name.toLowerCase))
    .l
    .map(c => WeakPrngCall(c.id, c.name.toLowerCase, c.code, c.method.name))

  val functionsWithSeedCall: Set[String] = cpg.call
    .filter(c => seedFunctionNames.contains(c.name.toLowerCase))
    .l
    .map(_.method.name)
    .toSet

  def sameNameOrdinal(targetId: Long, allSameNameSorted: List[Long]): Int =
    allSameNameSorted.indexOf(targetId) + 1

  val dedupedCalls: List[WeakPrngCall] = allWeakPrngCalls
    .groupBy(_.id)
    .values.map(_.head).toList
    .sortBy(c => (c.inFunction, c.name, c.id))

  println(s"\nTotal CWE-338 findings: ${dedupedCalls.size}\n")
  dedupedCalls.foreach { c =>
    val hasSeedCall = functionsWithSeedCall.contains(c.inFunction)
    println(s"== [CWE-338 WEAK PRNG] ${c.name}")
    println(s"   call_at         : ${c.code} (id=${c.id}, in=${c.inFunction})")
    println(s"   seed_call_in_fn : $hasSeedCall")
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

  def findingJson(c: WeakPrngCall): String = {
    val sameNameSinks = allWeakPrngCalls
      .filter(_.inFunction == c.inFunction)
      .filter(_.name == c.name)
      .map(_.id)
      .sortBy(identity)
    val sinkOrdinal = sameNameOrdinal(c.id, sameNameSinks)
    val hasSeedCall = functionsWithSeedCall.contains(c.inFunction)

    s"""{
        "cwe":               "CWE-338",
        "finding_type":      "weak_prng",
        "sink_type":         ${js(c.name)},
        "sink_code":         ${js(c.code)},
        "sink_id":           ${c.id},
        "sink_ordinal":      $sinkOrdinal,
        "sink_address":      ${cpg.call.where(_.id(c.id)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "in_function":       ${js(c.inFunction)},
        "seed_call_in_function": $hasSeedCall,
        "pattern_only":      true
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
    "checker":            "CWE-338",
    "checker_description": "Use of a Cryptographically Weak Pseudo-Random Number Generator",
    "detection_method":   "symbol/call-name presence check: flags any call to a known non-cryptographic PRNG function (rand, random, drand48, lrand48, mrand48, rand_r), independent of seed quality. Also records, per finding, whether the containing function also calls a srand-family seeding function (informational only, not a precondition for the finding).",
    "sinks_searched":     ${js(weakPrngSinkNames.mkString(", "))},
    "function_addresses": {${functionAddresses.map { case (n,a) => s"${js(n)}:${js(a)}" }.mkString(",")}},
    "sources": [
      "https://cwe.mitre.org/data/definitions/338.html",
      "CWE-338 relationship note: rand()-family functions are not cryptographically strong regardless of seed quality; related to but distinct from CWE-337 (Predictable Seed)"
    ],
    "findings": [
      ${dedupedCalls.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe338_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe338_report.json  (binary=$binaryName, ${dedupedCalls.size} findings)")
}