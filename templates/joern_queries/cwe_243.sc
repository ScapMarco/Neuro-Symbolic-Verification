// cwe_243.sc

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val chdirName  = "chdir"
  val chrootName = "chroot"
  val privDropFns = Set("setuid", "seteuid", "setreuid", "setresuid")
  val targetNames = privDropFns + chdirName + chrootName

  val validPairs: List[List[String]] = List(
    List("chroot", "chdir"),
    List("chdir", "chroot", "setresuid"),
    List("chdir", "chroot", "seteuid"),
    List("chdir", "chroot", "setreuid"),
    List("chdir", "chroot", "setuid")
  )

  case class TargetCall(id: Long, name: String, code: String)

  val allTargetCalls = cpg.call
    .filter(c => targetNames.contains(c.name))
    .l

  val byFunction: Map[String, List[TargetCall]] = allTargetCalls
    .groupBy(_.method.name)
    .map { case (fn, calls) =>
      fn -> calls.sortBy(_.id).map(c => TargetCall(c.id, c.name, c.code))
    }

  def isSubsequence(pattern: List[String], seq: List[String]): Boolean = {
    var remaining = pattern
    seq.foreach { s =>
      if (remaining.nonEmpty && remaining.head == s) remaining = remaining.tail
    }
    remaining.isEmpty
  }

  case class Cwe243Finding(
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

  val findings = scala.collection.mutable.ListBuffer[Cwe243Finding]()

  byFunction.foreach { case (fn, calls) =>
    val hasChroot = calls.exists(_.name == chrootName)
    if (hasChroot) {
      val seq = calls.map(_.name)
      val chrootCall = calls.find(_.name == chrootName).get
      val chrootOrdinal = calls.zipWithIndex.collect {
        case (c, idx) if c.name == chrootName => idx + 1
      }.head

      val matched = validPairs.find(p => isSubsequence(p, seq))

      if (matched.isEmpty) {
        findings += Cwe243Finding(
          findingType  = "chroot_ordering_violation",
          inFunction   = fn,
          sinkType     = chrootName,
          sinkCode     = chrootCall.code,
          sinkId       = chrootCall.id,
          sinkOrdinal  = chrootOrdinal,
          callSequence = seq,
          matchedPair  = None,
          note         = "chroot() present but no valid chdir/chroot/priv-drop ordering found in this function; CWD may remain outside the new root, allowing potential jail escape"
        )
      }

      val hasPrivDrop = calls.exists(c => privDropFns.contains(c.name))
      if (!hasPrivDrop) {
        findings += Cwe243Finding(
          findingType  = "chroot_no_privilege_drop",
          inFunction   = fn,
          sinkType     = chrootName,
          sinkCode     = chrootCall.code,
          sinkId       = chrootCall.id,
          sinkOrdinal  = chrootOrdinal,
          callSequence = seq,
          matchedPair  = matched,
          note         = "chroot() present but no privilege-dropping call (setuid/seteuid/setreuid/setresuid) found in this function; process may continue running as root inside the jail"
        )
      }
    }
  }

  val findingsFinal = findings.toList

  println(s"Total target calls scanned: ${allTargetCalls.size}")
  println(s"CWE-243 findings: ${findingsFinal.size}")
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

  def cweTagsFor(f: Cwe243Finding): List[String] = List("CWE-243")

  def findingJson(f: Cwe243Finding): String = {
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
    "checker":               "CWE-243",
    "checker_description":   "Creation of chroot Jail Without Changing Working Directory",
    "detection_method":      "per-function call-id-sort subsequence match against known-valid chdir/chroot/priv-drop orderings; no taint tracking, no CFG traversal",
    "sinks_searched":        ${js(sinksSearched)},
    "valid_pairs_reference": [
      ${validPairs.map(p => s"[${p.map(js).mkString(",")}]").mkString(",\n      ")}
    ],
    "sources": [
      "http://www.unixwiz.net/techtips/chroot-practices.html",
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_243/index.html",
      "https://cwe.mitre.org/data/definitions/243.html"
    ],
    "findings": [
      ${findingsFinal.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe243_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe243_report.json  (binary=$binaryName, ${findingsFinal.size} findings)")
}