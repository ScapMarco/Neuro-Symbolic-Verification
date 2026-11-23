// cwe426_untrusted_search_path.sc

@main def main(cpgFile: String) = {
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  val validMethods = cpg.method.l
  val validMethodNames = validMethods.map(_.name).toSet

  val privilegeDropNames: Set[String] = Set("setuid", "setgid", "seteuid", "setegid", "setresuid", "setresgid")
  val execSinkNames: Set[String] = Set("system", "popen")

  // ===================== STRATEGY 1: privilege-drop reachability =====================
  // Unchanged from the original query. Covers the classic "drop privileges, then run
  // an untrusted-relative-path command" CWE-426 pattern.

  val callGraphEdges: List[(String, String)] = cpg.call.l
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => validMethodNames.contains(c.name))
    .map(c => (c.method.name, c.name))
    .distinct

  val callerToCallees: Map[String, List[String]] =
    callGraphEdges.groupBy(_._1).view.mapValues(_.map(_._2)).toMap

  def canReach(from: String, to: String, visited: Set[String] = Set()): Boolean = {
    if (from == to) return true
    if (visited.contains(from)) return false
    val callees = callerToCallees.getOrElse(from, Nil)
    if (callees.contains(to)) return true
    callees.exists(callee => canReach(callee, to, visited + from))
  }

  case class PrivDropCall(id: Long, name: String, code: String, inFunction: String)
  case class ExecCall(id: Long, name: String, code: String, inFunction: String)

  val allPrivDropCalls: List[PrivDropCall] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => privilegeDropNames.contains(c.name.toLowerCase))
    .l
    .map(c => PrivDropCall(c.id, c.name.toLowerCase, c.code, c.method.name))

  val allExecCalls: List[ExecCall] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => execSinkNames.contains(c.name.toLowerCase))
    .l
    .map(c => ExecCall(c.id, c.name.toLowerCase, c.code, c.method.name))

  sealed trait FindingType
  case object PrivilegeEscalationReachability extends FindingType
  case object RelativePathExec                extends FindingType
  case object RelativePathExecPackedBytes     extends FindingType

  case class Finding(
    findingType:       FindingType,
    sinkType:          String,
    sinkCode:          String,
    sinkId:            Long,
    sinkFunction:      String,
    // Strategy 1 fields (None for strategy 2/2b findings)
    privDropType:      Option[String],
    privDropCode:      Option[String],
    privDropId:        Option[Long],
    privDropFunction:  Option[String],
    // Strategy 2 / 2b fields (None for strategy 1 findings)
    resolvedPathLiteral: Option[String],
    // Strategy 2b only: which store node-ids contributed, for auditability
    decodedFromStoreIds: Option[List[Long]]
  )

  // ===================== STRATEGY 2: relative-path literal resolution =====================
  // Covers Juliet's actual CWE-426 pattern (e.g. CWE426_Untrusted_Search_Path__char_system_01),
  // which has NO privilege-drop call at all - just system()/popen() invoked with a relative
  // (non-/-prefixed) command string, often via one level of indirection.

  def resolveToStringLiteral(
    nodeId:  Long,
    visited: Set[Long] = Set(),
    depth:   Int        = 0,
    maxDepth: Int        = 30
  ): Option[String] = {
    if (visited.contains(nodeId) || depth > maxDepth) return None

    // llvm2cpg's string literal .code is UNQUOTED (e.g. code=`ls -la`, not `"ls -la"`).
    // Discriminate string vs packed-integer literals by TYPE, not by code-shape:
    // string literals have typeFullName like "[7 x i8]"; integer literals have
    // scalar types like "i64"/"i32". This replaces the old quote-based guard.
    cpg.literal.where(_.id(nodeId)).headOption.foreach { lit =>
      val isStringType = lit.typeFullName.matches("""\[\d+ x i8\]""")
      if (isStringType) {
        return Some(lit.code.trim)
      } else {
        return None
      }
    }

    val asIdent = cpg.identifier.where(_.id(nodeId)).headOption
    val asCall  = cpg.call.where(_.id(nodeId)).headOption

    val preds: List[Long] = asIdent.map(_._reachingDefIn.toList.map(_.id))
      .orElse(asCall.map(_._reachingDefIn.toList.map(_.id)))
      .getOrElse(Nil)
      .filterNot(visited.contains)

    if (asCall.isDefined) {
      val isOperator = asCall.get.name.startsWith("<operator>")
      if (!isOperator) return None
    }

    if (preds.isEmpty) return None
    preds.flatMap(p => resolveToStringLiteral(p, visited + nodeId, depth + 1, maxDepth)).headOption
  }

  def isRelativePathLiteral(lit: String): Boolean = {
    lit.nonEmpty && !lit.startsWith("/")
  }

  // ===================== STRATEGY 2b: packed-integer byte-decoder (REWRITTEN) =====================
  // Walks the LHS pointer expression's _reachingDefIn chain to find the ultimate base
  // identifier, accumulating offset arithmetic (+ and ||) along the way, instead of
  // regexing the store's own .code string. This handles retdec's SSA'd shape where the
  // offset math lives in PRIOR statements (tmp1 = (i64)stack_var_-120; tmp2 = tmp1 || 3;
  // tmp3 = (i32*)tmp2; *tmp3 = 6384685), not inlined into the store's LHS text.

  case class ResolvedPointer(baseIdent: String, offset: Long)

  // Walk backward from a pointer-valued node (identifier or call result) through casts
  // and offset-arithmetic operators until we hit the base identifier. Accumulates offset
  // contributions from <operator>.addition / <operator>.or (retdec's no-carry offset
  // pseudo-op) along the way. Casts ((i32*), (i64), etc.) are transparent - just recurse
  // into their single argument without changing the accumulated offset.
  def resolvePointerChain(
    nodeId:   Long,
    visited:  Set[Long] = Set(),
    depth:    Int = 0,
    maxDepth: Int = 30
  ): Option[ResolvedPointer] = {
    if (visited.contains(nodeId) || depth > maxDepth) return None
    val nextVisited = visited + nodeId

    // Base case: reached a raw identifier with no further def-chain to walk, or the
    // def-chain dead-ends here - this identifier IS the base buffer.
    cpg.identifier.where(_.id(nodeId)).headOption.foreach { ident =>
      val preds = ident._reachingDefIn.toList.map(_.id).filterNot(visited.contains)
      if (preds.isEmpty) return Some(ResolvedPointer(ident.name, 0L))
      // Identifier has its own reaching def (e.g. reassigned) - keep walking, but if
      // that walk fails, fall back to treating THIS identifier as the base.
      val viaPred = preds.flatMap(p => resolvePointerChain(p, nextVisited, depth + 1, maxDepth)).headOption
      return viaPred.orElse(Some(ResolvedPointer(ident.name, 0L)))
    }

    val asCall = cpg.call.where(_.id(nodeId)).headOption
    asCall match {
      case None => None
      case Some(call) =>
        val name = call.name
        val args = call.argument.l.sortBy(_.argumentIndex)

        name match {
          // Cast: (T)x — transparent, recurse into the single operand, offset unchanged.
          case "<operator>.cast" =>
            args.lastOption.flatMap(a => resolvePointerChain(a.id, nextVisited, depth + 1, maxDepth))

          // Addition: base + N (or N + base) — recurse into the non-constant side,
          // add the constant side to the accumulated offset.
          case "<operator>.addition" if args.size == 2 =>
            val (a1, a2) = (args(0), args(1))
            val c1 = cpg.literal.where(_.id(a1.id)).headOption.flatMap(l => scala.util.Try(BigInt(l.code.trim)).toOption)
            val c2 = cpg.literal.where(_.id(a2.id)).headOption.flatMap(l => scala.util.Try(BigInt(l.code.trim)).toOption)
            (c1, c2) match {
              case (None, Some(off)) =>
                resolvePointerChain(a1.id, nextVisited, depth + 1, maxDepth).map(rp => rp.copy(offset = rp.offset + off.toLong))
              case (Some(off), None) =>
                resolvePointerChain(a2.id, nextVisited, depth + 1, maxDepth).map(rp => rp.copy(offset = rp.offset + off.toLong))
              case _ => None // both/neither constant - not a shape we handle
            }

          // Decompiler pseudo-op: base || N — retdec's stand-in for pointer-arithmetic
          // offset in a provably-no-carry case. Same handling as addition.
          case "<operator>.or" if args.size == 2 =>
            val (a1, a2) = (args(0), args(1))
            val c1 = cpg.literal.where(_.id(a1.id)).headOption.flatMap(l => scala.util.Try(BigInt(l.code.trim)).toOption)
            val c2 = cpg.literal.where(_.id(a2.id)).headOption.flatMap(l => scala.util.Try(BigInt(l.code.trim)).toOption)
            (c1, c2) match {
              case (None, Some(off)) =>
                resolvePointerChain(a1.id, nextVisited, depth + 1, maxDepth).map(rp => rp.copy(offset = rp.offset + off.toLong))
              case (Some(off), None) =>
                resolvePointerChain(a2.id, nextVisited, depth + 1, maxDepth).map(rp => rp.copy(offset = rp.offset + off.toLong))
              case _ => None
            }

          // Any other operator (e.g. indirection *x showing up mid-chain) - try to
          // recurse through reachingDefIn as a last resort, offset unchanged.
          case _ =>
            val preds = call._reachingDefIn.toList.map(_.id).filterNot(visited.contains)
            preds.flatMap(p => resolvePointerChain(p, nextVisited, depth + 1, maxDepth)).headOption
        }
    }
  }

  case class DecodedStore(
    storeId:      Long,
    baseIdent:    String,
    offset:       Long,
    widthBytes:   Int,
    rawConstant:  BigInt,
    decodedBytes: Array[Byte],
    targetCode:   String,
    rhsCode:      String
  )

  def decodeLittleEndian(value: BigInt, widthBytes: Int): Array[Byte] = {
    val mask = BigInt(255)
    (0 until widthBytes).map(i => ((value >> (8 * i)) & mask).toByte).toArray
  }

  def inferWidthBytes(assignCall: io.shiftleft.codepropertygraph.generated.nodes.Call, rawConstant: BigInt): Int = {
    val typeFullName = assignCall.argument.filter(_.argumentIndex == 1).headOption
      .flatMap(_.typ.headOption.map(_.fullName))
      .getOrElse("")
    if (typeFullName.contains("64")) 8
    else if (typeFullName.contains("32")) 4
    else if (typeFullName.contains("16")) 2
    else if (typeFullName.contains("8")) 1
    else if (rawConstant.bitLength > 32) 8
    else 4
  }

  case class StoreDiag(callId: Long, targetCode: String, rhsCode: String, matched: Boolean, note: String)
  val storeDiagnostics = scala.collection.mutable.ListBuffer[StoreDiag]()

  val allIndirectionAssignments = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(_.name == "<operator>.assignment")
    .l

  // Only treat an assignment as a candidate packed-string store if its LHS is an
  // indirection (*x) — i.e. a write THROUGH a pointer, not a plain scalar assignment.
  def isIndirectionTarget(lhs: io.shiftleft.codepropertygraph.generated.nodes.Expression): Boolean =
    cpg.call.where(_.id(lhs.id)).headOption.exists(_.name == "<operator>.indirection")

  def tryParseStore(assignCall: io.shiftleft.codepropertygraph.generated.nodes.Call): Option[DecodedStore] = {
    val argsOpt = for {
      lhs <- assignCall.argument.filter(_.argumentIndex == 1).headOption
      rhs <- assignCall.argument.filter(_.argumentIndex == 2).headOption
    } yield (lhs, rhs)

    argsOpt.flatMap { case (lhs, rhs) =>
      val targetCode = lhs.code.trim
      val rhsCode    = rhs.code.trim

      if (!isIndirectionTarget(lhs)) {
        storeDiagnostics += StoreDiag(assignCall.id, targetCode, rhsCode, matched = false,
          note = "LHS is not an indirection (*x) - not a candidate packed-string store")
        return None
      }

      val rhsConstOpt: Option[BigInt] =
        cpg.literal.where(_.id(rhs.id)).headOption.flatMap { lit =>
          scala.util.Try(BigInt(lit.code.trim)).toOption
        }

      rhsConstOpt match {
        case None =>
          storeDiagnostics += StoreDiag(assignCall.id, targetCode, rhsCode, matched = false,
            note = "RHS is not a plain integer literal - skipped")
          None
        case Some(rawConstant) =>
          // The indirection's own operand is the pointer expression to walk - not the
          // indirection call itself, and NOT the LHS .code string.
          val pointerOperand = cpg.call.where(_.id(lhs.id)).headOption
            .flatMap(_.argument.filter(_.argumentIndex == 1).headOption)

          val resolved = pointerOperand.flatMap(p => resolvePointerChain(p.id))

          resolved match {
            case None =>
              storeDiagnostics += StoreDiag(assignCall.id, targetCode, rhsCode, matched = false,
                note = "pointer def-chain walk failed to resolve a base identifier - NEW SHAPE, needs investigation")
              None
            case Some(ResolvedPointer(base, offset)) =>
              val width = inferWidthBytes(assignCall, rawConstant)
              val bytes = decodeLittleEndian(rawConstant, width)
              storeDiagnostics += StoreDiag(assignCall.id, targetCode, rhsCode, matched = true,
                note = s"base=$base offset=$offset width=$width decoded=${new String(bytes, "ISO-8859-1").filter(c => c >= ' ' && c <= '~')}")
              Some(DecodedStore(assignCall.id, base, offset, width, rawConstant, bytes, targetCode, rhsCode))
          }
      }
    }
  }

  val allDecodedStores: List[DecodedStore] = allIndirectionAssignments.flatMap(tryParseStore)

  def resolvePackedString(baseIdent: String, inFunction: String): Option[(String, List[Long])] = {
    val storesInScope = allDecodedStores
      .filter(s => s.baseIdent == baseIdent)
      .filter(s => cpg.call.where(_.id(s.storeId)).headOption.exists(_.method.name == inFunction))

    if (storesInScope.isEmpty) return None

    // Build an absolute byte buffer by writing each store's decoded bytes at its own
    // offset, overlaying later/overlapping stores as needed - NOT pure concatenation.
    // This matters because a wider store (e.g. i64, 8 bytes, mostly zero-padding) can
    // legitimately overlap with a narrower store at a smaller offset (e.g. i32 at
    // byte-offset 3), where the narrower store's real bytes should win over the wider
    // store's trailing zero padding at those positions.
    val maxEnd = storesInScope.map(s => s.offset + s.widthBytes).max
    val buffer = Array.fill[Byte](maxEnd.toInt)(0)

    // Process in ascending offset order so a later store at a higher offset can overlay
    // a prior store's tail, matching the actual temporal/positional layout.
    storesInScope.sortBy(_.offset).foreach { s =>
      val start = s.offset.toInt
      s.decodedBytes.zipWithIndex.foreach { case (b, i) =>
        if (start + i < buffer.length) buffer(start + i) = b
      }
    }

    val nullIdx  = buffer.indexOf(0.toByte)
    val strBytes = if (nullIdx >= 0) buffer.take(nullIdx) else buffer
    val decoded  = new String(strBytes, "ISO-8859-1")

    if (decoded.isEmpty) None
    else Some((decoded, storesInScope.sortBy(_.offset).map(_.storeId)))
  }

  // Now uses the SAME resolvePointerChain walker as tryParseStore, so "base identifier"
  // means the same thing on both the write side and the read side. Walks from the sink's
  // first-argument node down to an indirection, then resolves that indirection's pointer
  // operand through the def-chain to the base identifier.
  def findBaseBufferIdentifier(nodeId: Long): Option[String] = {
    // The sink argument itself might already be the pointer value (e.g. system(buf)),
    // or might be an indirection expression - try resolving it directly first.
    resolvePointerChain(nodeId).map(_.baseIdent)
  }







  val strategy2And2bFindings: List[Finding] = allExecCalls.flatMap { ec =>
    val firstArgId = cpg.call.where(_.id(ec.id)).headOption
      .flatMap(_.argument.filter(_.argumentIndex == 1).headOption)
      .map(_.id)

    // Strategy 2 first: plain literal resolution (cheap, exact when it works).
    val strategy2Result = firstArgId.flatMap(resolveToStringLiteral(_))

    strategy2Result match {
      case Some(litValue) if isRelativePathLiteral(litValue) =>
        Some(Finding(
          findingType          = RelativePathExec,
          sinkType              = ec.name,
          sinkCode              = ec.code,
          sinkId                = ec.id,
          sinkFunction          = ec.inFunction,
          privDropType          = None,
          privDropCode          = None,
          privDropId            = None,
          privDropFunction      = None,
          resolvedPathLiteral   = Some(litValue),
          decodedFromStoreIds   = None
        ))
      case _ =>
        // Strategy 2 didn't resolve (or resolved to something not a relative-path literal
        // string) - fall back to 2b: find the base buffer identifier, then decode all
        // packed-integer stores into it.
        val baseIdentOpt = firstArgId.flatMap(findBaseBufferIdentifier(_))
        baseIdentOpt.flatMap(base => resolvePackedString(base, ec.inFunction)) match {
          case Some((decodedStr, storeIds)) if isRelativePathLiteral(decodedStr) =>
            Some(Finding(
              findingType          = RelativePathExecPackedBytes,
              sinkType              = ec.name,
              sinkCode              = ec.code,
              sinkId                = ec.id,
              sinkFunction          = ec.inFunction,
              privDropType          = None,
              privDropCode          = None,
              privDropId            = None,
              privDropFunction      = None,
              resolvedPathLiteral   = Some(decodedStr),
              decodedFromStoreIds   = Some(storeIds)
            ))
          case _ => None
        }
    }
  }

  val strategy1Findings: List[Finding] = allPrivDropCalls.flatMap { pd =>
    allExecCalls
      .filter(ec => ec.inFunction == pd.inFunction || canReach(pd.inFunction, ec.inFunction))
      .map { ec =>
        Finding(
          findingType          = PrivilegeEscalationReachability,
          sinkType              = ec.name,
          sinkCode              = ec.code,
          sinkId                = ec.id,
          sinkFunction          = ec.inFunction,
          privDropType          = Some(pd.name),
          privDropCode          = Some(pd.code),
          privDropId            = Some(pd.id),
          privDropFunction      = Some(pd.inFunction),
          resolvedPathLiteral   = None,
          decodedFromStoreIds   = None
        )
      }
  }

  val allFindings: List[Finding] = strategy1Findings ++ strategy2And2bFindings

  val dedupedFindings: List[Finding] = allFindings
    .groupBy(f => (f.findingType, f.sinkId, f.privDropId))
    .values.map(_.head).toList
    .sortBy(f => (f.sinkFunction, f.sinkId))

  def sameNameOrdinal(targetId: Long, allSameNameSorted: List[Long]): Int =
    allSameNameSorted.indexOf(targetId) + 1

  println(s"\nTotal CWE-426 findings: ${dedupedFindings.size}\n")
  dedupedFindings.foreach { f =>
    f.findingType match {
      case PrivilegeEscalationReachability =>
        println(s"== [CWE-426 PRIVILEGE-DROP REACHABILITY]")
        println(s"   priv_drop_at : ${f.privDropCode.getOrElse("")} (id=${f.privDropId.getOrElse(-1L)}, in=${f.privDropFunction.getOrElse("")})")
        println(s"   exec_sink_at : ${f.sinkCode} (id=${f.sinkId}, in=${f.sinkFunction})")
      case RelativePathExec =>
        println(s"== [CWE-426 RELATIVE-PATH EXEC - literal]")
        println(s"   exec_sink_at : ${f.sinkCode} (id=${f.sinkId}, in=${f.sinkFunction})")
        println(s"   resolved_path: ${f.resolvedPathLiteral.getOrElse("")}")
      case RelativePathExecPackedBytes =>
        println(s"== [CWE-426 RELATIVE-PATH EXEC - packed-byte decode]")
        println(s"   exec_sink_at : ${f.sinkCode} (id=${f.sinkId}, in=${f.sinkFunction})")
        println(s"   resolved_path: ${f.resolvedPathLiteral.getOrElse("")}")
        println(s"   from_stores  : ${f.decodedFromStoreIds.getOrElse(Nil).mkString(", ")}")
    }
    println("")
  }

  // ---- DIAGNOSTICS: print every candidate store found, matched or not ----
  println(s"\n---STORE_DIAGNOSTICS_START--- (${storeDiagnostics.size} candidate assignment(s) inspected)")
  storeDiagnostics.foreach { d =>
    println(s"[store id=${d.callId}] matched=${d.matched} target=${js2(d.targetCode)} rhs=${js2(d.rhsCode)} :: ${d.note}")
  }
  println("---STORE_DIAGNOSTICS_END---\n")

  def js2(s: String): String = "\"" + s.replace("\"", "\\\"") + "\""

  import java.io.{File, PrintWriter}

  def writeFile(path: String, content: String): Unit = {
    val pw = new PrintWriter(new File(path))
    try pw.write(content) finally pw.close()
  }

  def escapeStr(s: String): String =
    if (s == null) "" else s.replace("\\", "\\\\").replace("\"", "\\\"")
      .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")

  def js(s: String): String = s""""${escapeStr(s)}""""
  def jsOpt(s: Option[String]): String = s.map(js).getOrElse("null")
  def jsOptLong(l: Option[Long]): String = l.map(_.toString).getOrElse("null")
  def jsOptLongList(l: Option[List[Long]]): String =
    l.map(ids => "[" + ids.mkString(", ") + "]").getOrElse("null")

  def findingTypeJson(t: FindingType): String = t match {
    case PrivilegeEscalationReachability => "privilege_escalation_reachability"
    case RelativePathExec                => "relative_path_exec_literal"
    case RelativePathExecPackedBytes     => "relative_path_exec_packed_bytes"
  }

  def findingJson(f: Finding): String = {
    val sameNameSinks = allExecCalls
      .filter(_.inFunction == f.sinkFunction)
      .filter(_.name == f.sinkType)
      .map(_.id)
      .sortBy(identity)
    val sinkOrdinal = sameNameOrdinal(f.sinkId, sameNameSinks)

    val privDropOrdinalJson: String = f.privDropId match {
      case Some(pdId) =>
        val sameNamePrivDrops = allPrivDropCalls
          .filter(pd => Some(pd.inFunction) == f.privDropFunction)
          .filter(pd => Some(pd.name) == f.privDropType)
          .map(_.id)
          .sortBy(identity)
        sameNameOrdinal(pdId, sameNamePrivDrops).toString
      case None => "null"
    }

    s"""{
        "cwe":                "CWE-426",
        "finding_type":       ${js(findingTypeJson(f.findingType))},
        "sink_type":          ${js(f.sinkType)},
        "sink_code":          ${js(f.sinkCode)},
        "sink_id":            ${f.sinkId},
        "sink_ordinal":       $sinkOrdinal,
        "sink_address":       ${cpg.call.where(_.id(f.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "in_function":        ${js(f.sinkFunction)},
        "priv_drop_type":     ${jsOpt(f.privDropType)},
        "priv_drop_code":     ${jsOpt(f.privDropCode)},
        "priv_drop_id":       ${jsOptLong(f.privDropId)},
        "priv_drop_ordinal":  $privDropOrdinalJson,
        "priv_drop_function": ${jsOpt(f.privDropFunction)},
        "resolved_path_literal": ${jsOpt(f.resolvedPathLiteral)},
        "decoded_from_store_ids": ${jsOptLongList(f.decodedFromStoreIds)},
        "pattern_only":       true
      }"""
  }

  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "checker":            "CWE-426",
    "checker_description": "Untrusted Search Path",
    "detection_method":   "THREE independent strategies. (1) privilege_escalation_reachability: cross-function call-graph reachability from a privilege-dropping call to a reachable exec-like call. (2) relative_path_exec_literal: same-function-scoped backward walk resolving a system()/popen() call's first argument to a plain string LITERAL node; flagged if it does not start with '/'. (3) relative_path_exec_packed_bytes [ADDED 2026-07]: fallback when (2) dead-ends at a non-literal store - identifies the base stack-buffer identifier feeding the sink's first argument, collects every constant-integer store into that base within the same function, decodes each store's RHS as little-endian bytes per its inferred pointer width, orders by offset, concatenates, truncates at the first NUL byte, then applies the same relative-path check. Added because GCC/retdec constant-folds short string writes into packed-integer stores rather than LITERAL nodes, which strategy 2 alone cannot see.",
    "sinks_searched":     ${js(execSinkNames.mkString(", "))},
    "sources": [
      "https://cwe.mitre.org/data/definitions/426.html",
      "https://github.com/fkie-cad/cwe_checker (CWE426 config, privilege-dropping symbols)",
      "BinAbsInspector CWE426.java (call-graph reachability strategy, and second string-resolution strategy which strategies 2/2b here approximate)"
    ],
    "findings": [
      ${dedupedFindings.map(findingJson).mkString(",\n      ")}
    ]
  }"""

  writeFile("/tmp/cwe426_report.json", jsonFinal)
  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")
  println(s"Written: /tmp/cwe426_report.json  (binary=$binaryName, ${dedupedFindings.size} findings)")
}