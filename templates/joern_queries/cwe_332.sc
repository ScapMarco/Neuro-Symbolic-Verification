// cwe_332.sc
// CWE-332: Insufficient Entropy in PRNG

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val srandName = "srand"
  val randName  = "rand"
  val targetNames = Set(srandName, randName)

  case class TargetCall(id: Long, name: String, code: String)


  val allTargetCalls = cpg.call
    .filter(c => targetNames.contains(c.name))
    .l

  val byFunction: Map[String, List[TargetCall]] = allTargetCalls
    .groupBy(_.method.name)
    .map { case (fn, calls) =>
      fn -> calls.sortBy(_.id).map(c => TargetCall(c.id, c.name, c.code))
    }

  case class Cwe332Finding(
    findingType:  String,
    inFunction:   String,
    sinkType:     String,
    sinkCode:     String,
    sinkId:       Long,
    sinkOrdinal:  Int,
    callSequence: List[String],
    matchedPair:  Option[List[String]],
    note:         String
  )

  val findings = scala.collection.mutable.ListBuffer[Cwe332Finding]()

  byFunction.foreach { case (fn, calls) =>
    // full mixed sequence, id-sorted, for reporting/context
    val seq = calls.map(_.name)

    // running check: has an srand() been seen at a lower id than this rand() call?
    // (calls list is already globally id-sorted per function, so a simple
    // linear scan tracking "srand seen so far" is correct and cheap)
    var srandSeen = false
    var randOrdinal = 0

    calls.foreach { c =>
      if (c.name == srandName) {
        srandSeen = true
      } else if (c.name == randName) {
        randOrdinal += 1
        if (!srandSeen) {
          findings += Cwe332Finding(
            findingType  = "rand_without_srand",
            inFunction   = fn,
            sinkType     = randName,
            sinkCode     = c.code,
            sinkId       = c.id,
            sinkOrdinal  = randOrdinal,
            callSequence = seq,
            matchedPair  = None,
            note         = "rand() called with no preceding srand() call in this function; PRNG uses a fixed default seed, producing a predictable/repeatable sequence across runs"
          )
        }
      }
    }
  }

  val findingsFinal = findings.toList

  println(s"Total target calls scanned: ${allTargetCalls.size}")
  println(s"CWE-332 findings: ${findingsFinal.size}")
  findingsFinal.foreach { f =>
    println(s"  [${f.findingType}] ${f.inFunction} -> ${f.sinkType} (ordinal=${f.sinkOrdinal})  seq=${f.callSequence.mkString(",")}")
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

  def cweTagsFor(f: Cwe332Finding): List[String] = List("CWE-332")

  def findingJson(f: Cwe332Finding): String = {
    val tags = cweTagsFor(f)
    val tagsJson = tags.map(js).mkString(",")
    val seqJson = f.callSequence.map(js).mkString(",")
    val matchedJson = f.matchedPair.map(p => s"[${p.map(js).mkString(",")}]").getOrElse("null")

    s"""{
        "finding_type":   ${js(f.findingType)},
        "in_function":    ${js(f.inFunction)},
        "sink_type":      ${js(f.sinkType)},
        "sink_code":      ${js(f.sinkCode)},
        "sink_id":        ${f.sinkId},
        "sink_ordinal":   ${f.sinkOrdinal},
        "sink_address":   null,
        "call_sequence":  [$seqJson],
        "matched_pair":   $matchedJson,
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
    "checker":               "CWE-332",
    "checker_description":   "Insufficient Entropy in PRNG (rand() called without a preceding srand())",
    "detection_method":      "per-function call-id-sort scan: a rand() call is flagged if no srand() call at a lower node id precedes it in the same function; no taint tracking, no CFG traversal",
    "sinks_searched":        ${js(sinksSearched)},
    "valid_pairs_reference": [
      ["srand", "rand"]
    ],
    "sources": [
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_332/index.html",
      "https://cwe.mitre.org/data/definitions/332.html"
    ],
    "findings": [
      ${findingsFinal.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe332_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe332_report.json  (binary=$binaryName, ${findingsFinal.size} findings)")
}