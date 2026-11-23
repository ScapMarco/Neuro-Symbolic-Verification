// cwe327_broken_crypto_algorithm.sc

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val validMethods = cpg.method.l


  val weakCryptoSinkNames: Set[String] = Set(
    "md5", "md5_init", "md5_update", "md5_final", "md5_transform",
    "sha1", "sha1_init", "sha1_update", "sha1_final", "sha1_transform",
    "md4", "md4_init", "md4_update", "md4_final",
    "mdc2", "mdc2_init", "mdc2_update", "mdc2_final",
    "ripemd160", "ripemd160_init", "ripemd160_update", "ripemd160_final",
    "des_encrypt", "des_encrypt2", "des_ecb_encrypt", "des_cbc_encrypt",
    "des_set_key", "des_set_key_checked", "des_set_odd_parity",
    "rc4", "rc4_set_key",
    "rc2_encrypt", "rc2_decrypt", "rc2_set_key", "rc2_cbc_encrypt", "rc2_ecb_encrypt"
  )

  val functionAddresses: Map[String, String] = validMethods
    .flatMap { m =>
      m.address.map(addr => m.name -> s"0x${addr.toString}")
    }.toMap

  case class WeakCryptoCall(id: Long, name: String, code: String, inFunction: String)

  val allWeakCryptoCalls: List[WeakCryptoCall] = cpg.call
    .filter(c => weakCryptoSinkNames.contains(c.name.toLowerCase))
    .l
    .map(c => WeakCryptoCall(c.id, c.name.toLowerCase, c.code, c.method.name))

  def sameNameOrdinal(targetId: Long, allSameNameSorted: List[Long]): Int =
    allSameNameSorted.indexOf(targetId) + 1

  val dedupedCalls: List[WeakCryptoCall] = allWeakCryptoCalls
    .groupBy(_.id)
    .values.map(_.head).toList
    .sortBy(c => (c.inFunction, c.name, c.id))

  println(s"\nTotal CWE-327 findings: ${dedupedCalls.size}\n")
  dedupedCalls.foreach { c =>
    println(s"== [CWE-327 BROKEN CRYPTO] ${c.name}")
    println(s"   call_at    : ${c.code} (id=${c.id}, in=${c.inFunction})")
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

  def findingJson(c: WeakCryptoCall): String = {
    val sameNameSinks = allWeakCryptoCalls
      .filter(_.inFunction == c.inFunction)
      .filter(_.name == c.name)
      .map(_.id)
      .sortBy(identity)
    val sinkOrdinal = sameNameOrdinal(c.id, sameNameSinks)

    s"""{
        "cwe":            "CWE-327",
        "finding_type":   "broken_crypto_algorithm",
        "sink_type":      ${js(c.name)},
        "sink_code":      ${js(c.code)},
        "sink_id":        ${c.id},
        "sink_ordinal":   $sinkOrdinal,
        "sink_address":   ${cpg.call.where(_.id(c.id)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "in_function":    ${js(c.inFunction)},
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
    "checker":            "CWE-327",
    "checker_description": "Use of a Broken or Risky Cryptographic Algorithm",
    "detection_method":   "symbol/call-name presence check: flags any call whose name matches a known list of weak/broken cryptographic primitive functions (MD5, SHA1, MD4, MDC2, RIPEMD160, DES, RC4, RC2 family). No taint, reachability, or argument analysis performed.",
    "sinks_searched":     ${js(weakCryptoSinkNames.mkString(", "))},
    "function_addresses": {${functionAddresses.map { case (n,a) => s"${js(n)}:${js(a)}" }.mkString(",")}},
    "sources": [
      "https://cwe.mitre.org/data/definitions/327.html",
      "OpenSSL migration guide, deprecated low-level digest/encryption function names"
    ],
    "findings": [
      ${dedupedCalls.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe327_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe327_report.json  (binary=$binaryName, ${dedupedCalls.size} findings)")
}