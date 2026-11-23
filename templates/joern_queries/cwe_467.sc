// ============================================================================
// cwe_467.sc — CWE-467: Use of sizeof() on a Pointer Type
// ============================================================================

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  case class SizeofCandidateFn(
    name:         String,
    sizeArgIndex: Int
  )

  val candidateFunctions: List[SizeofCandidateFn] = List(
    SizeofCandidateFn("malloc",      1),
    SizeofCandidateFn("alloca",      1),
    SizeofCandidateFn("_alloca",     1),
    SizeofCandidateFn("strncpy",     3),
    SizeofCandidateFn("wcsncpy",     3),
    SizeofCandidateFn("stpncpy",     3),
    SizeofCandidateFn("wcpncpy",     3),
    SizeofCandidateFn("strncat",     3),
    SizeofCandidateFn("wcsncat",     3),
    SizeofCandidateFn("strncmp",     3),
    SizeofCandidateFn("memcpy",      3),
    SizeofCandidateFn("wmemcpy",     3),
    SizeofCandidateFn("memmove",     3),
    SizeofCandidateFn("wmemmove",    3),
    SizeofCandidateFn("memcmp",      3),
    SizeofCandidateFn("wmemcmp",     3)
  )

  val candidateFnMap: Map[String, SizeofCandidateFn] =
    candidateFunctions.map(d => d.name -> d).toMap

  val pointerWordSize: Int = 8

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  case class Cwe467Finding(
    callId:        Long,
    functionName:  String,
    calleeName:    String,
    sizeArgIndex:  Int,
    sizeArgValue:  String,
    code:          String,
    address:       Option[String],
    ordinal:       Int
  )

  val matchedCalls = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => candidateFnMap.contains(c.name))
    .l

  val ordinalMap: Map[Long, Int] = matchedCalls
    .groupBy(c => (c.method.name, c.name))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  val findings: List[Cwe467Finding] = matchedCalls.flatMap { c =>
    val defn = candidateFnMap(c.name)
    val sizeArgOpt = c.argument.l.find(_.argumentIndex == defn.sizeArgIndex)

    sizeArgOpt.flatMap { arg =>
      if (arg.label == "LITERAL" && arg.code == pointerWordSize.toString) {
        Some(Cwe467Finding(
          callId       = c.id,
          functionName = c.method.name,
          calleeName   = c.name,
          sizeArgIndex = defn.sizeArgIndex,
          sizeArgValue = arg.code,
          code         = c.code,
          address      = c.address.map(a => s"0x${a.toString}"),
          ordinal      = ordinalMap.getOrElse(c.id, 1)
        ))
      } else {
        None
      }
    }
  }.sortBy(f => (f.functionName, f.calleeName, f.callId))

  println(s"Total calls scanned: ${matchedCalls.size}")
  println(s"CWE-467 findings: ${findings.size}")
  findings.foreach { f =>
    println(s"  ${f.functionName} -> ${f.calleeName}  arg[${f.sizeArgIndex}]=${f.sizeArgValue}  code=${f.code}")
  }

  // ── JSON export (matches pipeline's expected ---JSON_START---/END--- contract) ──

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

  def findingJson(f: Cwe467Finding): String =
    s"""{
      "cwe":            "CWE-467",
      "call_id":        ${f.callId},
      "in_function":    ${js(f.functionName)},
      "callee_name":    ${js(f.calleeName)},
      "size_arg_index": ${f.sizeArgIndex},
      "size_arg_value": ${js(f.sizeArgValue)},
      "code":           ${js(f.code)},
      "address":        ${f.address.map(js).getOrElse("null")},
      "sink_type":      ${js(f.calleeName)},
      "sink_code":      ${js(f.code)},
      "sink_ordinal":   ${f.ordinal},
      "sink_address":   ${f.address.map(js).getOrElse("null")}
    }"""

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val candidateFnNamesSearched = candidateFunctions.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":               ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":              "llvm2cpg",
    "checker":               "CWE-467",
    "checker_description":   "Use of sizeof() on a Pointer Type",
    "detection_method":      "constant-value match on known size-argument position, no taint tracking",
    "functions_searched":    ${js(candidateFnNamesSearched)},
    "sources": [
      "https://cwe.mitre.org/data/definitions/467.html"
    ],
    "findings": [
      ${findings.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe467_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe467_report.json  (binary=$binaryName, ${findings.size} findings)")
}