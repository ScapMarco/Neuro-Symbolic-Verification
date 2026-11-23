// ============================================================================
// cwe676.sc — CWE-676: Use of Potentially Dangerous Function
// ============================================================================

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  // ── Sink definitions ────────────────────────────────────────────────────

  case class DangerousFn(
    name:     String,
    category: String,  // grouping for reporting, not used for detection logic
    note:     String   // short rationale, included in findings for transparency
  )

  val dangerousFunctions: List[DangerousFn] = List(
    // --- String copy family ---
    DangerousFn("strcpy",   "copy", "No bounds checking; classic overflow vector"),
    DangerousFn("strncpy",  "copy", "Bounded but does not guarantee null-termination"),
    DangerousFn("stpcpy",   "copy", "Same risk profile as strcpy"),
    DangerousFn("stpncpy",  "copy", "Same risk profile as strncpy"),
    DangerousFn("wcscpy",   "copy", "Wide char: No bounds checking"),
    DangerousFn("wcsncpy",  "copy", "Wide char: Bounded but does not guarantee null-termination"),
    DangerousFn("wcpcpy",   "copy", "Wide char: Same risk profile as stpcpy"),
    DangerousFn("wcpncpy",  "copy", "Wide char: Same risk profile as stpncpy"),

    // --- String concatenation family ---
    DangerousFn("strcat",   "concat", "No bounds checking; classic overflow vector"),
    DangerousFn("strncat",  "concat", "Bounded but frequently miscalculated by callers"),
    DangerousFn("wcscat",   "concat", "Wide char: No bounds checking"),
    DangerousFn("wcsncat",  "concat", "Wide char: Bounded but frequently miscalculated"),

    // --- Formatted output family ---
    DangerousFn("sprintf",  "printf", "No bounds checking on output buffer"),
    DangerousFn("vsprintf", "printf", "No bounds checking on output buffer"),
    DangerousFn("snprintf", "printf", "Bounded but return value misuse is a common bug source"),
    DangerousFn("vsnprintf","printf", "Bounded but return value misuse is a common bug source"),
    DangerousFn("swprintf", "printf", "Wide char: No bounds checking on output buffer"),
    DangerousFn("vswprintf","printf", "Wide char: No bounds checking on output buffer"),

    // --- Formatted input family ---
    DangerousFn("scanf",    "scanf", "Unbounded %s conversion can overflow destination"),
    DangerousFn("sscanf",   "scanf", "Unbounded %s conversion can overflow destination"),
    DangerousFn("fscanf",   "scanf", "Unbounded %s conversion can overflow destination"),
    DangerousFn("vscanf",   "scanf", "Unbounded %s conversion can overflow destination"),
    DangerousFn("vsscanf",  "scanf", "Unbounded %s conversion can overflow destination"),
    DangerousFn("vfscanf",  "scanf", "Unbounded %s conversion can overflow destination"),
    DangerousFn("wscanf",   "scanf", "Wide char: Unbounded conversion"),
    DangerousFn("swscanf",  "scanf", "Wide char: Unbounded conversion"),

    // --- Unbounded input ---
    DangerousFn("gets",     "input", "Inherently unsafe; no bounds argument exists at all"),

    // --- Memory family ---
    DangerousFn("memcpy",   "memory", "No bounds checking against destination capacity"),
    DangerousFn("memmove",  "memory", "No bounds checking against destination capacity"),
    DangerousFn("memset",   "memory", "Size argument miscalculation can overflow destination"),
    DangerousFn("memcmp",   "memory", "Non-constant-time; also flagged for timing side channels"),
    DangerousFn("alloca",   "memory", "Stack allocation with attacker-influenced size can exhaust stack"),
    DangerousFn("_alloca",  "memory", "Stack allocation with attacker-influenced size can exhaust stack"),
    DangerousFn("wmemcpy",  "memory", "Wide char: No bounds checking against destination capacity"),
    DangerousFn("wmemmove", "memory", "Wide char: No bounds checking against destination capacity"),
    DangerousFn("wmemset",  "memory", "Wide char: Size argument miscalculation can overflow destination"),
    DangerousFn("wmemcmp",  "memory", "Wide char: Non-constant-time; also flagged for timing side channels"),

    // --- String inspection (unsafe on non-null-terminated buffers) ---
    DangerousFn("strlen",   "inspect", "Assumes null-termination; can over-read if violated"),
    DangerousFn("strtok",   "inspect", "Not reentrant; also assumes null-termination"),
    DangerousFn("strtok_r", "inspect", "Assumes null-termination"),
    DangerousFn("wcslen",   "inspect", "Wide char: Assumes null-termination"),
    DangerousFn("wcstok",   "inspect", "Wide char: Not reentrant; also assumes null-termination"),

    // --- Path / network (explicitly listed in SDL banned table) ---
    DangerousFn("realpath",       "path",    "Historically unsafe without PATH_MAX-sized buffer"),
    DangerousFn("getwd",          "path",    "No bounds checking; superseded by getcwd"),
    DangerousFn("gethostbyname",  "network", "Not reentrant; superseded by getaddrinfo"),
    DangerousFn("gethostbyaddr",  "network", "Not reentrant; superseded by getnameinfo"),
    
    // --- Multibyte / Wide Character Conversions (cwe_checker additions) ---
    DangerousFn("wctomb",     "conversion", "Can over-read or under-allocate without proper bounds"),
    DangerousFn("wcrtomb",    "conversion", "Can over-read or under-allocate without proper bounds"),
    DangerousFn("wcstombs",   "conversion", "Can overflow output buffer if not properly sized"),
    DangerousFn("wcsrtombs",  "conversion", "Can overflow output buffer if not properly sized"),
    DangerousFn("wcsnrtombs", "conversion", "Can overflow output buffer if not properly sized"),

    // --- Glibc _FORTIFY_SOURCE fortified variants (defensive inclusion) ---
    DangerousFn("__strcpy_chk",   "fortified", "Fortified strcpy; still flagged, underlying pattern is unsafe usage"),
    DangerousFn("__strncpy_chk",  "fortified", "Fortified strncpy"),
    DangerousFn("__strcat_chk",   "fortified", "Fortified strcat"),
    DangerousFn("__strncat_chk",  "fortified", "Fortified strncat"),
    DangerousFn("__sprintf_chk",  "fortified", "Fortified sprintf"),
    DangerousFn("__vsprintf_chk", "fortified", "Fortified vsprintf"),
    DangerousFn("__snprintf_chk", "fortified", "Fortified snprintf"),
    DangerousFn("__vsnprintf_chk","fortified", "Fortified vsnprintf"),
    DangerousFn("__memcpy_chk",   "fortified", "Fortified memcpy"),
    DangerousFn("__memmove_chk",  "fortified", "Fortified memmove"),
    DangerousFn("__memset_chk",   "fortified", "Fortified memset"),
    DangerousFn("__gets_chk",     "fortified", "Fortified gets (still unsafe by nature)")
  )

  val dangerousFnMap: Map[String, DangerousFn] =
    dangerousFunctions.map(d => d.name -> d).toMap

  // ── Method enumeration (mirrors existing pipeline's approach) ──────────

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  // ── Enumerate matches ────────────────────────────────────────────────

  case class Cwe676Finding(
    callId:      Long,
    functionName: String,
    calleeName:  String,
    category:    String,
    note:        String,
    code:        String,
    address:     Option[String],
    ordinal:     Int   // nth call to this calleeName within this function, 1-based
  )

  val matchedCalls = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => dangerousFnMap.contains(c.name))
    .l

  // Ordinal computed the same way as the existing taint-tracking pipeline:
  // stable proxy via node ID ordering within (function, calleeName) groups,
  // since line numbers are not reliably available in this LLVM-IR-derived CPG.
  val ordinalMap: Map[Long, Int] = matchedCalls
    .groupBy(c => (c.method.name, c.name))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  val findings: List[Cwe676Finding] = matchedCalls.map { c =>
    val defn = dangerousFnMap(c.name)
    Cwe676Finding(
      callId       = c.id,
      functionName = c.method.name,
      calleeName   = c.name,
      category     = defn.category,
      note         = defn.note,
      code         = c.code,
      address      = c.address.map(a => s"0x${a.toString}"),
      ordinal      = ordinalMap.getOrElse(c.id, 1)
    )
  }.sortBy(f => (f.functionName, f.calleeName, f.callId))

  println(s"Total calls scanned: ${cpg.call.filter(c => validMethodNames.contains(c.method.name)).size}")
  println(s"CWE-676 findings: ${findings.size}")
  findings.foreach { f =>
    println(s"  [${f.category}] ${f.functionName} -> ${f.calleeName}  code=${f.code}")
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

  def findingJson(f: Cwe676Finding): String =
    s"""{
        "cwe":            "CWE-676",
        "call_id":        ${f.callId},
        "in_function":    ${js(f.functionName)},
        "callee_name":    ${js(f.calleeName)},
        "category":       ${js(f.category)},
        "note":           ${js(f.note)},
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

  val dangerousFnNamesSearched = dangerousFunctions.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":               ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":              "llvm2cpg",
    "checker":               "CWE-676",
    "checker_description":   "Use of Potentially Dangerous Function",
    "detection_method":      "name-match enumeration, no taint tracking",
    "functions_searched":    ${js(dangerousFnNamesSearched)},
    "sources": [
      "https://github.com/intel/safestringlib/wiki/SDL-List-of-Banned-Functions",
      "https://learn.microsoft.com/en-us/previous-versions/bb288454(v=msdn.10)",
      "https://docs.cwe-checker.io/cwe_checker_lib/checkers/cwe_676/index.html",
      "https://cwe.mitre.org/data/definitions/676.html"
    ],
    "findings": [
      ${findings.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe676_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe676_report.json  (binary=$binaryName, ${findings.size} findings)")
}