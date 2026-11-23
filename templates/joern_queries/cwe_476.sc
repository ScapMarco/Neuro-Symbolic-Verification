// ============================================================================
// cwe_476.sc — CWE-476: NULL Pointer Dereference
// ============================================================================

@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  case class NullableSourceFn(name: String)

  val nullableSourceFunctions: List[NullableSourceFn] = List(
    "malloc", "calloc", "realloc", "getenv", "bsearch", "setlocale",
    "tmpfile", "tmpnam", "fopen", "freopen", "fgets", "memchr",
    "strchr", "strpbrk", "strrchr", "strstr", "strtok",
    "fgetws", "wcschr", "wcspbrk", "wcsrchr", "wcsstr", "wcstok", "wmemchr"
  ).map(NullableSourceFn(_))

  val nullableFnNames: Set[String] = nullableSourceFunctions.map(_.name).toSet

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  case class Cwe476Finding(
    callId:       Long,
    functionName: String,
    calleeName:   String,
    assignedVar:  String,
    derefType:    String,
    derefCode:    String,
    code:         String,
    address:      Option[String],
    ordinal:      Int
  )

  val matchedCalls = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => nullableFnNames.contains(c.name))
    .l

  val ordinalMap: Map[Long, Int] = matchedCalls
    .groupBy(c => (c.method.name, c.name))
    .flatMap { case (_, calls) =>
      calls.sortBy(_.id).zipWithIndex.map { case (c, idx) => c.id -> (idx + 1) }
    }

  val maxWalkDepth = 25

  val findings: List[Cwe476Finding] = matchedCalls.flatMap { c =>
    val assignOpt = c._cfgOut.l.collectFirst {
      case call: nodes.Call if call.code.contains("=") && call.code.contains(c.code) => call
    }

    assignOpt.flatMap { assignCall =>
      val varNameOpt = assignCall.code.split("=").headOption.map(_.trim)

      varNameOpt.flatMap { varName =>
        var current: List[io.shiftleft.codepropertygraph.generated.nodes.StoredNode] = assignCall._cfgOut.l
        var depth = 0
        var checked = false
        var derefFound: Option[(String, String)] = None

        while (depth < maxWalkDepth && current.nonEmpty && derefFound.isEmpty) {
          current.foreach { n =>
            val nCode = n match {
              case astNode: io.shiftleft.codepropertygraph.generated.nodes.AstNode => astNode.code
              case _ => ""
            }
            val mentionsVar = nCode.contains(varName)

            if (mentionsVar && (nCode.contains("== nullptr") || nCode.contains("!= nullptr") ||
                nCode.contains("== 0") || nCode.contains("!= 0"))) {
              checked = true
            }

            if (!checked && derefFound.isEmpty && mentionsVar) {
              if (nCode.trim.startsWith("*") || nCode.contains(s"*(")) {
                derefFound = Some(("deref", nCode))
              } else {
                n match {
                  case call: nodes.Call if !call.name.startsWith("<operator>") &&
                    call.name != c.name && call.argument.exists(_.code.contains(varName)) =>
                    derefFound = Some(("call_arg", nCode))
                  case _ =>
                }
              }
            }
          }
          current = current.flatMap {
            case cfgNode: io.shiftleft.codepropertygraph.generated.nodes.CfgNode => cfgNode._cfgOut.l
            case _ => Nil
          }
          depth += 1
        }

        derefFound.map { case (dType, dCode) =>
          Cwe476Finding(
            callId       = c.id,
            functionName = c.method.name,
            calleeName   = c.name,
            assignedVar  = varName,
            derefType    = dType,
            derefCode    = dCode,
            code         = c.code,
            address      = c.address.map(a => s"0x${a.toString}"),
            ordinal      = ordinalMap.getOrElse(c.id, 1)
          )
        }
      }
    }
  }.sortBy(f => (f.functionName, f.calleeName, f.callId))

  println(s"Total calls scanned: ${matchedCalls.size}")
  println(s"CWE-476 findings: ${findings.size}")
  findings.foreach { f =>
    println(s"  ${f.functionName} -> ${f.calleeName}  var=${f.assignedVar}  derefType=${f.derefType}  derefCode=${f.derefCode}")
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

  def findingJson(f: Cwe476Finding): String =
    s"""{
      "cwe":            "CWE-476",
      "call_id":        ${f.callId},
      "in_function":    ${js(f.functionName)},
      "callee_name":    ${js(f.calleeName)},
      "assigned_var":   ${js(f.assignedVar)},
      "deref_type":     ${js(f.derefType)},
      "deref_code":     ${js(f.derefCode)},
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

  val fnNamesSearched = nullableSourceFunctions.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":               ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":              "llvm2cpg",
    "checker":               "CWE-476",
    "checker_description":   "NULL Pointer Dereference",
    "detection_method":      "linear CFG-forward walk from nullable-return call to first deref/call-arg use, path-insensitive null-check detection",
    "functions_searched":    ${js(fnNamesSearched)},
    "sources": [
      "https://cwe.mitre.org/data/definitions/476.html",
      "https://docs.claude.com"
    ],
    "findings": [
      ${findings.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe476_report.json", jsonFinal)

  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")

  println(s"Written: /tmp/cwe476_report.json  (binary=$binaryName, ${findings.size} findings)")
}