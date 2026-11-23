// cwe250_unnecessary_privileges.sc

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  // Explicitly scoped to privilege management and jail APIs
  val privilegeSinks = Set("setuid", "setgid", "seteuid", "setegid", "setresuid", "setresgid", "chroot")
  
  val allSinkCalls = cpg.call
    .filter(c => privilegeSinks.contains(c.name.toLowerCase))
    .l

  def sameNameOrdinal(targetId: Long, allSameNameSorted: List[Long]): Int =
    allSameNameSorted.indexOf(targetId) + 1

  println(s"\nTotal CWE-250 findings: ${allSinkCalls.size}\n")

  import java.io.{File, PrintWriter}

  def writeFile(path: String, content: String): Unit = {
    val pw = new PrintWriter(new File(path))
    try pw.write(content) finally pw.close()
  }

  def escapeStr(s: String): String =
    if (s == null) "" else s.replace("\\", "\\\\").replace("\"", "\\\"")
      .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")

  def js(s: String): String = s""""${escapeStr(s)}""""

  def findingJson(c: io.shiftleft.codepropertygraph.generated.nodes.Call): String = {
    val sinkType = c.name.toLowerCase
    val inFunction = c.method.name
    
    val sameNameSinks = allSinkCalls
      .filter(_.method.name == inFunction)
      .filter(_.name.toLowerCase == sinkType)
      .map(_.id)
      .sortBy(identity)
      
    val sinkOrdinal = sameNameOrdinal(c.id, sameNameSinks)
    val sinkAddress = c.address.map(a => js(s"0x${a.toString}")).getOrElse("null")

    s"""{
        "cwe":              "CWE-250",
        "finding_type":     "execution_with_unnecessary_privileges",
        "sink_type":        ${js(sinkType)},
        "sink_code":        ${js(c.code)},
        "sink_id":          ${c.id},
        "sink_ordinal":     $sinkOrdinal,
        "sink_address":     $sinkAddress,
        "in_function":      ${js(inFunction)},
        "pattern_only":     true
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
    "binary":              ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":            "llvm2cpg",
    "checker":             "CWE-250",
    "checker_description": "Execution with Unnecessary Privileges",
    "detection_method":    "Pure symbol presence check against privilege management APIs (setuid, setgid, chroot, etc.).",
    "sinks_searched":      ${js(privilegeSinks.mkString(", "))},
    "sources": [
      "https://cwe.mitre.org/data/definitions/250.html"
    ],
    "findings": [
      ${allSinkCalls.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe250_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe250_report.json (binary=$binaryName, ${allSinkCalls.size} findings)")
}