// cwe367_toctou.sc

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val checkNames = Set("access", "stat")
  val useName = "open"
  val targetNames = checkNames + useName

  case class TargetCall(id: Long, name: String, code: String)

  val allTargetCalls = cpg.call
    .filter(c => targetNames.contains(c.name))
    .l

  val byFunction: Map[String, List[TargetCall]] = allTargetCalls
    .groupBy(_.method.name)
    .map { case (fn, calls) =>
      fn -> calls.sortBy(_.id).map(c => TargetCall(c.id, c.name, c.code))
    }

  case class Cwe367Finding(
    findingType: String,
    inFunction:  String,
    sinkType:    String,
    sinkCode:    String,
    sinkId:      Long,
    sinkOrdinal: Int,
    checkType:   String,
    checkCode:   String,
    checkId:     Long,
    checkOrdinal: Int,
    callSequence: List[String],
    patternOnly: Boolean,
    note:        String
  )

  val findings = scala.collection.mutable.ListBuffer[Cwe367Finding]()

  byFunction.foreach { case (fn, calls) =>
    val checkCalls = calls.filter(c => checkNames.contains(c.name))
    val useCalls = calls.filter(_.name == useName)

    if (checkCalls.nonEmpty && useCalls.nonEmpty) {
      val seq = calls.map(_.name)
      val firstCheck = checkCalls.head
      val sameNameChecks = checkCalls.filter(_.name == firstCheck.name)
      val firstCheckOrdinal = sameNameChecks.indexWhere(_.id == firstCheck.id) + 1

      useCalls.zipWithIndex.foreach { case (useCall, useIdx) =>
        if (useCall.id > firstCheck.id) {
          val useOrdinal = useIdx + 1
          findings += Cwe367Finding(
            findingType  = "toctou_pattern",
            inFunction   = fn,
            sinkType     = useCall.name,
            sinkCode     = useCall.code,
            sinkId       = useCall.id,
            sinkOrdinal  = useOrdinal,
            checkType    = firstCheck.name,
            checkCode    = firstCheck.code,
            checkId      = firstCheck.id,
            checkOrdinal = firstCheckOrdinal,
            callSequence = seq,
            patternOnly  = true,
            note         = "check call (" + firstCheck.name + ") precedes use call (" + useCall.name + ") in the same function; resource state may change between check and use"
          )
        }
      }
    }
  }

  val findingsFinal = findings.toList

  println(s"Total target calls scanned: ${allTargetCalls.size}")
  println(s"CWE-367 findings: ${findingsFinal.size}")
  findingsFinal.foreach { f =>
    println(s"  [${f.findingType}] ${f.inFunction} -> ${f.sinkType}  seq=${f.callSequence.mkString(",")}")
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

  def cweTagsFor(f: Cwe367Finding): List[String] = List("CWE-367")

  def findingJson(f: Cwe367Finding): String = {
    val tags = cweTagsFor(f)
    val tagsJson = tags.map(js).mkString(",")
    val seqJson = f.callSequence.map(js).mkString(",")

    s"""{
        "finding_type":   ${js(f.findingType)},
        "in_function":    ${js(f.inFunction)},
        "sink_type":      ${js(f.sinkType)},
        "sink_code":      ${js(f.sinkCode)},
        "sink_id":        ${f.sinkId},
        "sink_ordinal":   ${f.sinkOrdinal},
        "sink_address":   null,
        "check_type":     ${js(f.checkType)},
        "check_code":     ${js(f.checkCode)},
        "check_id":       ${f.checkId},
        "check_ordinal":  ${f.checkOrdinal},
        "call_sequence":  [$seqJson],
        "pattern_only":   ${f.patternOnly},
        "cwe_tags":       [$tagsJson],
        "note":           ${js(f.note)}
      }"""
  }

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = targetNames.toList.sorted.mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":               ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":              "llvm2cpg",
    "checker":               "CWE-367",
    "checker_description":   "Time-of-check Time-of-use (TOCTOU) Race Condition",
    "detection_method":      "per-function call-id-sort check that a check call (access/stat) precedes a use call (open) in the same function; no taint tracking, no CFG traversal, no interprocedural analysis",
    "sinks_searched":        ${js(sinksSearched)},
    "sources": [
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_367/index.html",
      "https://cwe.mitre.org/data/definitions/367.html"
    ],
    "findings": [
      ${findingsFinal.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe367_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe367_report.json  (binary=$binaryName, ${findingsFinal.size} findings)")
}