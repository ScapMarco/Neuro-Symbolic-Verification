
@main def main(cpgFile: String) = {
  // 1. Start the timer at the very beginning
  val t0 = System.currentTimeMillis()

  importCpg(cpgFile)

  val t1 = System.currentTimeMillis()
  val cpgLoadMs = t1 - t0

  // 0 - Importing the CPG 
  //importCpg("/home/ubuntu/test/cpg_full_test_code_llvm2cpg.bin.zip")


  // 1 - Define sink groups with argument semantics
  // format: name -> (relevantArgIndices, role descriptions)
  // For the taint walk, we track ALL args but label them by role
  case class SinkDef(
    name:        String,
    group:       String,   // "A", "B", "C"
    dstArgIndex: Int,      // buffer being written to
    srcArgIndex: Option[Int],  // data source (None for input functions)
    sizeArgIndex: Option[Int]  // size argument if present
  )

  // Define the sinks we want to track
  val sinkDefs: List[SinkDef] = List(
    SinkDef("strcpy",  "A", dstArgIndex=1, srcArgIndex=Some(2), sizeArgIndex=None),
    SinkDef("strcat",  "A", dstArgIndex=1, srcArgIndex=Some(2), sizeArgIndex=None),
    SinkDef("fgets",   "A", dstArgIndex=1, srcArgIndex=None, sizeArgIndex=Some(2)),
    SinkDef("gets",    "A", dstArgIndex=1, srcArgIndex=None,    sizeArgIndex=None),
    SinkDef("scanf",   "A", dstArgIndex=2, srcArgIndex=None, sizeArgIndex=None),
    SinkDef("memcpy",  "B", dstArgIndex=1, srcArgIndex=Some(2), sizeArgIndex=Some(3)),
    SinkDef("strncpy", "B", dstArgIndex=1, srcArgIndex=Some(2), sizeArgIndex=Some(3)),
    SinkDef("strncat", "B", dstArgIndex=1, srcArgIndex=Some(2), sizeArgIndex=Some(3)),
    SinkDef("read",    "B", dstArgIndex=2, srcArgIndex=None, sizeArgIndex=Some(3)),
    SinkDef("recv",    "B", dstArgIndex=2, srcArgIndex=None, sizeArgIndex=Some(3))
    // memmove excluded: RetDec inlines or renames it, never appears as a CPG call node
  )

  val sinkDefMap: Map[String, SinkDef] = sinkDefs.map(s => s.name -> s).toMap
  val sinksNameA: Set[String] = sinkDefs.map(_.name).toSet

  // ── Extended taint source definitions ────────────────────────────────────────
  // For each input function: which argument index receives the tainted data
  // (or -1 if the return value itself is tainted)

  case class InputSourceDef(
    name:         String,
    taintArgIndex: Int   // -1 = return value, N = argument N is written with external data
  )

  val inputSourceDefs: List[InputSourceDef] = List(
    // Existing definitions
    InputSourceDef("read",     taintArgIndex = 2),  // read(fd, buf, n)    -> buf=ARG[2]
    InputSourceDef("recv",     taintArgIndex = 2),  // recv(fd, buf, n, f) -> buf=ARG[2]
    InputSourceDef("recvfrom", taintArgIndex = 2),  // recvfrom(...)       -> buf=ARG[2]
    InputSourceDef("fread",    taintArgIndex = 1),  // fread(buf, ...)     -> buf=ARG[1]
    InputSourceDef("fgets",    taintArgIndex = 1),  // fgets(buf, n, fp)   -> buf=ARG[1]
    InputSourceDef("gets",     taintArgIndex = 1),  // gets(buf)           -> buf=ARG[1]
    InputSourceDef("scanf",    taintArgIndex = 2),  // scanf(fmt, buf)     -> buf=ARG[2]
    InputSourceDef("fscanf",   taintArgIndex = 3),  // fscanf(fp, fmt, buf)-> buf=ARG[3]
    
    // New Network and String integrations
    InputSourceDef("sscanf",   taintArgIndex = 3),  // sscanf(str, fmt, buf) -> buf=ARG[3]
    InputSourceDef("ntohl",    taintArgIndex = -1), // return value is tainted
    InputSourceDef("ntohs",    taintArgIndex = -1)  // return value is tainted
  )

  val inputSourceMap: Map[String, InputSourceDef] = inputSourceDefs.map(d => d.name -> d).toMap

  // 2 - Filtering by valid internal methods
  // val validMethods = cpg.method.internal.filter(m =>
  //   m.callIn.nonEmpty || m.name == "main").l

  val validMethods = cpg.method.l


  val validMethodNames = validMethods.map(_.name).toSet

  // Tries to resolve function addresses for valid methods, if available
  val functionAddresses: Map[String, String] = validMethods
  .flatMap { m =>
    m.address.map(addr => m.name -> s"0x${addr.toString}")
  }.toMap



  // 3 -  External taint seed (argv expansion)

  // Recursively expand the taint set by following reachingDefOut edges, but only through 
  // PARAM, IDENTIFIER, and CALL nodes. 
  // Stop expansion at METHOD/METHOD_RETURN nodes to avoid including unrelated method outputs. 
  // Additionally, for IDENTIFIER nodes, also include their parent CALL if it's an operator, and that CALL's reachingDefOut nodes (also stopping at METHOD/METHOD_RETURN).
  // This way we capture data flow through assignments and operators without over-expanding into unrelated code.
  def expandTaintSetFull(seeds: Set[Long], maxIter: Int = 20): Set[Long] = {
    var current = seeds
    var iter = 0
    var changed = true
    while (changed && iter < maxIter) {
      val additions = scala.collection.mutable.Set[Long]()
      current.foreach { id =>
        val succs = (
          cpg.parameter.where(_.id(id)).headOption
            .map(_._reachingDefOut.map(_.id).toList)
          .orElse(cpg.identifier.where(_.id(id)).headOption
            .map(_._reachingDefOut.map(_.id).toList))
          .orElse(cpg.call.where(_.id(id)).headOption
            .map(_._reachingDefOut.map(_.id).toList))
        ).getOrElse(Nil)
        .filter(sid =>
          cpg.methodReturn.where(_.id(sid)).isEmpty &&
          cpg.method.where(_.id(sid)).isEmpty)
        additions ++= succs
        val parentCalls = cpg.identifier.where(_.id(id)).headOption.toList
          .flatMap(_._astIn.collect { case c: Call => c })
          .filter(_.name.startsWith("<operator>"))
        parentCalls.foreach { pc =>
          additions += pc.id
          pc._reachingDefOut
            .filter(n =>
              cpg.methodReturn.where(_.id(n.id)).isEmpty &&
              cpg.method.where(_.id(n.id)).isEmpty)
            .foreach(n => additions += n.id)
        }
      }
      val newSet = current ++ additions
      changed = newSet.size > current.size
      current = newSet
      iter += 1
    }
    current
  }

  // A utility to resolve a node ID to its type (PARAM, IDENTIFIER, CALL, etc.), code snippet, and function context.
  case class ResolvedNode(
    id: Long, 
    label: String, 
    code: String, 
    function: String,
    argumentIndex: Option[Int]   // which argument position this node occupies, if any
  )

  // Helpful function to resolve a node ID to its type (PARAM, IDENTIFIER, CALL, etc.), code snippet, function context, and argument index if applicable. This is useful for debugging and reporting.
  def resolveById(id: Long): ResolvedNode = {
    cpg.parameter.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "PARAM", n.code, n.method.name, Some(n.order)))
    .orElse(cpg.identifier.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "IDENTIFIER", n.code, n.method.name, Some(n.argumentIndex))))
    .orElse(cpg.call.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "CALL", n.code, n.method.name, Some(n.argumentIndex))))
    .orElse(cpg.ret.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "RETURN", n.code, n.method.name, None)))
    .orElse(cpg.methodReturn.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "METHOD_RETURN", n.typeFullName, n.method.name, None)))
    .orElse(cpg.local.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "LOCAL", n.code, n.method.headOption.map(_.name).getOrElse("?"), None)))
    .orElse(cpg.literal.where(_.id(id)).headOption.map(n =>
      ResolvedNode(id, "LITERAL", n.code, n.method.name, Some(n.argumentIndex))))
    .getOrElse(ResolvedNode(id, "UNKNOWN", s"id=$id", "?", None))
  }

  // ── Collect all input source seed nodes from the entire CPG ──────────────────
  // For each known input function call, find the argument node that receives taint
  // and seed expandTaintSetFull from those nodes
  val inputSourceSeedIds: Set[Long] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => inputSourceMap.contains(c.name.toLowerCase))
    .flatMap { c =>
      val defn = inputSourceMap(c.name.toLowerCase)
      if (defn.taintArgIndex == -1) {
        // Return value: seed from the call node itself
        List(c.id)
      } else {
        // Seed from the specific argument that receives written data
        c.argument.filter(_.argumentIndex == defn.taintArgIndex).map(_.id).toList
      }
    }.toSet

  println(s"Input source seeds: ${inputSourceSeedIds.size}")
  inputSourceSeedIds.foreach { id =>
    val n = resolveById(id)
    println(s"  id=$id [${n.label}] code=${n.code} fn=${n.function}")
  }



  // Assuming main has signature: int main(int argc, char** argv)
  // Taking PARAM[1] (argc) and PARAM[2] (argv) as initial taint sources
  // AND
  // our set of input functions 
  // (both argv AND input sources)

  // argv/argc seeds (existing)
  val argvParam = cpg.method.nameExact("main").parameter.filter(_.order == 2).id.headOption
  val argcParam = cpg.method.nameExact("main").parameter.filter(_.order == 1).id.headOption

  // Merge only if they exist
  val allSeeds: Set[Long] = (Set(argvParam, argcParam).flatten ++ inputSourceSeedIds).toSet

  val externalTaintIdsFull: Set[Long] = expandTaintSetFull(allSeeds)

  println(s"externalTaintIdsFull: ${externalTaintIdsFull.size} nodes")

  // Check if there is the usual pattern of argc less than or greater than a constant
  val minArgcCheck: Option[Int] = {
    // Look for comparisons involving argc in main: argc < N or argc > N
    cpg.method.nameExact("main").ast.isCall
      .filter(c => c.name == "<operator>.lessThan" || c.name == "<operator>.greaterThan")
      .flatMap { cmp =>
        // Find if one argument is argc-derived and the other is a literal
        val args = cmp.argument.l
        val literalArg = args.find(a => cpg.literal.where(_.id(a.id)).nonEmpty)
        val argcRelated = args.exists(a => externalTaintIdsFull.contains(a.id))
        if (argcRelated) literalArg.flatMap(l => cpg.literal.where(_.id(l.id)).headOption.map(_.code.toIntOption).flatten.map(_ + 1))
        else None
      }.headOption
  }



  // Helper functions to check if a path has external origin and to find the first external entry in the path
  def hasExternalOrigin(path: List[ResolvedNode]): Boolean = path.exists(n => externalTaintIdsFull.contains(n.id))

  // Returns the first node in the path that is in the external taint set, if any
  def findExternalEntry(path: List[ResolvedNode]): Option[ResolvedNode] = path.find(n => externalTaintIdsFull.contains(n.id))





  // To avoid false positives from bookkeeping edges, we 
  // filter out METHOD/METHOD_RETURN/METHOD_PARAMETER_OUT nodes from the reachingDefIn predecessors.
  def getParentCallId(nodeId: Long): Option[Long] = {
    val astParents = (
      cpg.identifier.where(_.id(nodeId)).headOption.map(_._astIn.toList)
      .orElse(cpg.call.where(_.id(nodeId)).headOption.map(_._astIn.toList))
    ).getOrElse(Nil)
    astParents.collectFirst {
      case c: io.shiftleft.codepropertygraph.generated.nodes.Call => c.id
    }
  }

  // For sink calls, we want to filter out sibling arguments from the reachingDefIn predecessors, 
  // because they represent the same data flow into the sink, not separate definitions.
  def getSiblingArgIds(callId: Long): Set[Long] = cpg.call.where(_.id(callId)).headOption
      .map(_.argument.map(_.id).toSet)
      .getOrElse(Set.empty)

  // Check if a call is a real sink call based on its name, to decide whether to apply sibling argument filtering
  def isSinkCall(callId: Long): Boolean = cpg.call.where(_.id(callId)).headOption.exists(c =>
      sinksNameA.contains(c.name.toLowerCase))

  // Get reachingDefIn predecessors for a node, while 
  // filtering out METHOD/METHOD_RETURN/METHOD_PARAMETER_OUT nodes and sibling args at sink calls
  def getReachingDefPredsClean(nodeId: Long): List[Long] = {
    val rawPreds = (
      cpg.identifier.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList)
      .orElse(cpg.call.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList))
      .orElse(cpg.ret.where(_.id(nodeId)).headOption
        .map(_._reachingDefIn.toList))
    ).getOrElse(Nil)

    val parentCallId  = getParentCallId(nodeId)
    val siblingArgIds = parentCallId match {
      case Some(cid) if isSinkCall(cid) => getSiblingArgIds(cid) - nodeId
      case _                            => Set.empty[Long]
    }

    val filtered = rawPreds
      .filter(pred =>
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.Method] &&
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.MethodReturn] &&
        !pred.isInstanceOf[io.shiftleft.codepropertygraph.generated.nodes.MethodParameterOut] &&
        !siblingArgIds.contains(pred.id))
      .map(_.id)

    // If this is an operator CALL with no reachingDefIn predecessors,
    // descend into its argument children instead.
    // This covers chains like: *(i64*)dest_-48 → (i64*)dest_-48 → dest_-48
    // where each operator node has no _reachingDefIn but its argument IS the predecessor.
    if (filtered.isEmpty) {
      cpg.call.where(_.id(nodeId)).headOption match {
        case Some(c) if c.name.startsWith("<operator>") =>
          c.argument.map(_.id).toList
        case _ =>
          filtered
      }
    } else {
      filtered
    }
  }


  // 4 - Walk backwards from a given node ID, following reachingDefIn edges, 
  // while applying the following rules:
  // - Stop if we encounter a LITERAL node (treat as local constant, never externally tainted)
  // - Stop if we encounter an UNKNOWN node (unresolvable, treat as local dead end)
  // - If we encounter a PARAM node, also walk backwards from the corresponding caller arguments in the caller method(s)
  def walkBackwardsFinal(
    nodeId:   Long,
    visited:  Set[Long] = Set(),
    depth:    Int       = 0,
    maxDepth: Int       = 60
  ): List[List[Long]] = {
    if (visited.contains(nodeId) || depth > maxDepth) return List(Nil)
    // Literals are constants, never externally tainted, treat as leaf nodes
    if (cpg.literal.where(_.id(nodeId)).nonEmpty) return List(List(nodeId))
    // Resolve the node to check if it's UNKNOWN
    val resolved = resolveById(nodeId)
    // UNKNOWN nodes are unresolvable, treat as local dead ends
    if (resolved.label == "UNKNOWN") return List(List(nodeId))

    if (cpg.parameter.where(_.id(nodeId)).nonEmpty) {
      val paramNode = cpg.parameter.where(_.id(nodeId)).head
      val callerArgs: List[Long] = cpg.call
        .filter(c => validMethodNames.contains(c.method.name))
        .flatMap { c =>
          c.callee
            .filter(_.name == paramNode.method.name)
            .flatMap(_.parameter.filter(_.order == paramNode.order))
            .flatMap(_ => c.argument.filter(_.argumentIndex == paramNode.order).map(_.id))
        }.l
      if (callerArgs.isEmpty) return List(List(nodeId))
      return callerArgs.flatMap { argId =>
        walkBackwardsFinal(argId, visited + nodeId, depth + 1, maxDepth)
          .map(path => nodeId :: path)
      }
    }

    val preds = getReachingDefPredsClean(nodeId)
    if (preds.isEmpty) return List(List(nodeId))
    preds.flatMap { pid =>
      walkBackwardsFinal(pid, visited + nodeId, depth + 1, maxDepth)
        .map(path => nodeId :: path)
    }
  }


  // 5 - Use the walkBackwardsFinal function to build full chains from sinks to their origins

  // A case class to represent a full chain from a sink argument back to its origins, including the path of nodes
  case class FullChain(
    sinkId:     Long,
    sinkCode:   String,
    inFunction: String,
    argIndex:   Int,
    argId:      Long,
    path:       List[ResolvedNode]   // from entry point down to sink arg
  )




  val fullChainsFinal: List[FullChain] = cpg.call
    .filter(c => validMethodNames.contains(c.method.name))
    .filter(c => sinksNameA.contains(c.name.toLowerCase))
    .l
    .flatMap { sinkCall =>
      sinkCall.argument.l
        .filter(_.argumentIndex >= 1)
        .flatMap { arg =>
          walkBackwardsFinal(arg.id)
            .filter(_.nonEmpty)
            .map(_.reverse)
            .map { path =>
              FullChain(
                sinkId     = sinkCall.id,
                sinkCode   = sinkCall.code,
                inFunction = sinkCall.method.name,
                argIndex   = arg.argumentIndex,
                argId      = arg.id,
                path       = path.map(resolveById)
              )
            }
        }
    }




  val dedupedChainsFinal = fullChainsFinal
    .groupBy(c => (c.sinkId, c.argIndex, c.path.map(_.id).mkString(",")))
    .values.map(_.head).toList
    .sortBy(c => (c.inFunction, c.sinkCode, c.argIndex))

  println(s"Total chains: ${dedupedChainsFinal.size}")


  // ── Helper: compute sink ordinal (nth call to this sink in this function) ──────
  // Purely structural: count by order of appearance in the CPG (sorted by node ID
  // as a stable proxy for program order in the absence of line numbers)
  def computeSinkOrdinals(): Map[Long, Int] = {
    cpg.call
      .filter(c => validMethodNames.contains(c.method.name))
      .filter(c => sinksNameA.contains(c.name.toLowerCase))
      .l
      .groupBy(c => (c.method.name, c.name.toLowerCase))
      .flatMap { case (_, calls) =>
        calls.sortBy(_.id).zipWithIndex.map { case (c, idx) =>
          c.id -> (idx + 1)  // 1-based ordinal
        }
      }.toMap
  }

  val sinkOrdinals: Map[Long, Int] = computeSinkOrdinals()

  // Class for each argument chain, including whether it's tainted
  case class ArgChain(
    argIndex:       Int,
    argId:          Long,
    paths:          List[List[ResolvedNode]], // ALL paths, one per caller
    isTainted:      Boolean,
    externalEntry:  Option[ResolvedNode], // first node in path that is external
    entryFunction:  String,
    role:           String,           // "dst", "src", "size", "unknown"
    dstKind:        String,          // "heap", "stack", "unknown" — only for role=dst
    heapAllocSize:  Option[String],  // allocation size code if dst is heap
    isInterProc:    Boolean,          // does any path cross function boundaries
    callChain:      List[String],  // distinct function names in order from entry to sink
    entryKind:      String  // "argv", "network_read", "stdin_read", "unknown"
  )



  // Class for the sink report with vulnerability verdict and argument chains
  case class SinkReport(
    sinkId:       Long,
    sinkOrdinal:  Int,     // nth call to this sink name within this function
    sinkCode:     String,
    sinkType:     String,
    sinkGroup:    String, // "A" or "B"
    inFunction:   String,
    vulnerable:   Boolean,  // true if ANY argument is externally tainted
    args:         List[ArgChain],
    hasSizeMismatch: Boolean,   // true if Group A sink has a size argument that is externally tainted with a different size than the dst buffer (potential mismatch)
    isInterProc: Boolean  // true if any arg has an inter-proc path
  )


  // Destination kind classifier — works in llvm2cpg context 
  // Uses the backward walk we already have, not reachableBy
  def classifyDstPath(path: List[ResolvedNode]): String = {
    // Heap: path entry comes from malloc/calloc/realloc
    val hasHeapOrigin = path.exists(n =>
      n.label == "CALL" && 
      Set("malloc", "calloc", "realloc").exists(h => n.code.toLowerCase.contains(h))
    )
    // Literal: path entry is a LITERAL (constant size allocation like malloc(16))
    val hasLiteralOrigin = path.headOption.exists(_.label == "LITERAL")
    // Stack: path terminates at a local stack variable (METHOD phi node = stack alloc)
    val isStackLocal = path.headOption.exists(n =>
      n.label == "IDENTIFIER" && !hasHeapOrigin
    )

    if (hasHeapOrigin)   "heap"
    else if (isStackLocal) "stack"
    else                 "unknown"
  }

  // Heap allocation size extractor
  // For a dst path that originates from malloc(N), extract N's code string
  def extractHeapAllocSize(dstPath: List[ResolvedNode]): Option[String] = {
    // Find the malloc/calloc CALL node in the dst path
    val allocNode = dstPath.find(n =>
      n.label == "CALL" &&
      Set("malloc", "calloc", "realloc").exists(h => n.code.toLowerCase.contains(h))
    )
    allocNode.map { n =>
      // The allocation size is ARG[1] of malloc — extract from code string
      // e.g. "malloc(16)" → "16", "malloc(user_count * 4)" → "user_count * 4"
      cpg.call.where(_.id(n.id)).headOption
        .flatMap(_.argument.filter(_.argumentIndex == 1).headOption)
        .map(_.code)
        .getOrElse("?")
    }
  }

  // Already derivable from our paths:
  // val isInterProc = path.map(_.function).distinct.size > 1


  // Builds the report 
  // Updated sinkReportsFinal — keeps all paths per argIndex
  val sinkReportsFinal: List[SinkReport] = dedupedChainsFinal
    .groupBy(c => (c.sinkId, c.sinkCode, c.inFunction))
    .map { case ((sinkId, sinkCode, inFn), chains) =>

      val sinkType = sinksNameA
        .find(s => sinkCode.toLowerCase.contains(s))
        .getOrElse("unknown")

      val sinkDef = sinkDefMap.get(sinkType)

      def roleOf(argIdx: Int): String = sinkDef match {
        case None => "unknown"
        case Some(sd) =>
          if (argIdx == sd.dstArgIndex)              "dst"
          else if (sd.srcArgIndex.contains(argIdx))  "src"
          else if (sd.sizeArgIndex.contains(argIdx)) "size"
          else                                       "unknown"
      }

      val argChains: List[ArgChain] = chains
        .groupBy(_.argIndex)
        .map { case (argIdx, argChains) =>

          // Keep ALL paths — filter noise (literal-only paths with no real entry)
          val meaningfulPaths = argChains
            .map(_.path)
            .filter(p => p.nonEmpty && p.head.label != "LITERAL")

          val allPaths = if (meaningfulPaths.nonEmpty) meaningfulPaths
                        else argChains.map(_.path).filter(_.nonEmpty)

          val pathSummaries = allPaths.map { p =>
            val entry = p.collectFirst {
              case n if n.label == "PARAM" => n.function
            }.orElse(p.headOption.map(_.function)).getOrElse("?")
            
            val chain = p.map(_.function).distinct
            (entry, chain)
          }

          // Collect all unique call chains found for this argument
          val allCallChains = pathSummaries.map(_._2).distinct

          // Taint: true if ANY path has external origin (and role != dst)
          val rawTainted    = allPaths.exists(p => hasExternalOrigin(p))
          val isTainted     = rawTainted && (roleOf(argIdx) != "dst")
          val externalEntry = if (isTainted)
            allPaths.flatMap(p => findExternalEntry(p)).headOption
          else None
          // For dst arguments, try to classify the kind of destination based on the first path
          val dstKind = if (roleOf(argIdx) == "dst") {
            classifyDstPath(allPaths.head)
          } else "n/a"
          // For heap destinations, try to extract the allocation size if possible
          val heapAllocSize = if (dstKind == "heap") {
            extractHeapAllocSize(allPaths.head)
          } else None
          // Inter-procedural: true if ANY path has more than 1 distinct function in its nodes
          val isInterProc = allPaths.exists(p => p.map(_.function).distinct.size > 1)

          // Entry function: from the externally tainted path if exists, else first path
          val bestPath = if (isTainted)
            allPaths.find(p => hasExternalOrigin(p)).getOrElse(allPaths.head)
          else allPaths.head

          val entryFn = bestPath.collectFirst {
            case n if n.label == "PARAM" => n.function
          }.orElse(bestPath.headOption.map(_.function)).getOrElse("?")

          // Call chain: distinct function names in order from entry to sink across the path
          val callChain = bestPath.map(_.function).distinct
          // Entry kind classifier: based on the first node in the best path that has external taint
          val entryKind = {
            val entryNode = bestPath.headOption
            if (entryNode.exists(n => externalTaintIdsFull.contains(n.id) && n.function == "main")) "argv"
            else if (entryNode.exists(n => inputSourceMap.contains(n.code.split("\\(").head.toLowerCase.trim))) "input_source"
            else "unknown"
          }

          ArgChain(
            argIndex      = argIdx,
            argId         = argChains.head.argId,
            paths         = allPaths,
            isTainted     = isTainted,
            externalEntry = externalEntry,
            entryFunction = entryFn,
            role          = roleOf(argIdx),
            dstKind       = dstKind,
            heapAllocSize = heapAllocSize,
            isInterProc   = isInterProc,
            //callChain     = callChain,
            callChain     = allCallChains.flatten.distinct,
            entryKind     = entryKind 
          )
        }.toList.sortBy(_.argIndex)


      // Vulnerability condition: 
      // for UNBOUNDED sinks (Group A), any tainted src or size argument is a vulnerability. 
      // for BOUNDED sinks (Group B), we can be more lenient since they have a size parameter, but we still flag taint in src or size as potentially vulnerable for manual review.
      val vulnerable = argChains.exists(a =>
        a.isTainted && (a.role == "src" || a.role == "size")
      )

      // Additional flag for reporting
      val hasSizeMismatch = {
        val dstArg  = argChains.find(_.role == "dst")
        val sizeArg = argChains.find(_.role == "size")
        (dstArg, sizeArg) match {
          case (Some(d), Some(s)) if d.dstKind == "heap" && d.heapAllocSize.isDefined =>
            // Size is tainted OR size code differs from alloc size code
            s.isTainted || 
            s.paths.headOption.flatMap(_.headOption).map(_.code) != d.heapAllocSize
          case _ => false
        }
      }
      // True if any argument chain has an inter-procedural path
      val isInterProc = argChains.exists(_.isInterProc)

      SinkReport(
        sinkId      = sinkId,
        sinkOrdinal = sinkOrdinals.getOrElse(sinkId, -1),
        sinkCode    = sinkCode,
        sinkType    = sinkType,
        sinkGroup   = sinkDef.map(_.group).getOrElse("?"),
        inFunction  = inFn,
        vulnerable  = vulnerable,
        args        = argChains,
        hasSizeMismatch = hasSizeMismatch,
        isInterProc = isInterProc
      )
    }.toList.sortBy(r => (r.inFunction, r.sinkType, r.sinkOrdinal))


  // 6 - Prints and save the report as JSON

  // Helper case class to represent a PARAM crossing in the path, for reporting purposes
  case class ParamCrossing(
    callerNodeId: Long,
    paramOrder:   Int,
    calleeName:   String,
    calleeArity:  Int,              // total number of parameters
    calleeParams: List[String]      // param type strings in order e.g. List("i8*", "i32")
  )

  // ── Helper: find which node in the path immediately precedes a PARAM crossing ─
  // Returns Set of (nodeId, paramOrder) pairs for nodes that are call-site arguments
  // feeding directly into a PARAM node in the same path

  def getParamCrossingsExtended(path: List[ResolvedNode]): Map[Long, ParamCrossing] = {
    path.sliding(2).flatMap {
      case List(caller, callee) if callee.label == "PARAM" =>
        cpg.parameter.where(_.id(callee.id)).headOption.map { p =>
          val allParams = p.method.parameter.sortBy(_.order).map(_.typeFullName).toList
          caller.id -> ParamCrossing(
            callerNodeId = caller.id,
            paramOrder   = p.order,
            calleeName   = p.method.name,
            calleeArity  = allParams.size,
            calleeParams = allParams
          )
        }
      case _ => None
    }.toMap
  }



  // ── Updated print block — arg_pos only at function boundary crossings ─────────
  println(s"\nTotal sink sites: ${sinkReportsFinal.size}\n")
  sinkReportsFinal.foreach { r =>
    val verdict = if (r.vulnerable) "⚠  VULNERABLE" else "✓  SAFE (no external taint)"
    println(s"╔══ [Group ${r.sinkGroup}] [${r.sinkType.toUpperCase}#${r.sinkOrdinal}] ${r.sinkCode}")
    println(s"║   in_function : ${r.inFunction}")
    println(s"║   verdict     : $verdict")

    r.args.foreach { a =>
      val taintMark = if (a.isTainted) "TAINTED" else "local"
      val dstNote   = if (a.role == "dst") s"  [dst_kind=${a.dstKind}${a.heapAllocSize.map(s => s" alloc_size=$s").getOrElse("")}]" else ""
      val ipNote    = if (a.isInterProc) " [inter-proc]" else ""
      val extNote   = a.externalEntry
        .map(e => s"  ← first external: [${e.label}] id=${e.id} in ${e.function}")
        .getOrElse("")
      println(s"║")
      println(s"║   ARG[${a.argIndex}] [role=${a.role}] [$taintMark]$dstNote$ipNote entry_fn=${a.entryFunction}$extNote")
      println(s"║   ${a.paths.size} caller path(s):")

      a.paths.zipWithIndex.foreach { case (path, pathIdx) =>
        val pathTainted = hasExternalOrigin(path)
        val pathMark    = if (pathTainted && a.role != "dst") "⚠" else "✓"
        val entryNode   = path.headOption.map(n => s"${n.code}@${n.function}").getOrElse("?")
        println(s"║   ┌─ PATH[${pathIdx+1}] $pathMark  entry=$entryNode  (${path.size} hops)")

        val paramCrossings = getParamCrossingsExtended(path)
        path.zipWithIndex.foreach { case (n, i) =>
          val ext     = if (externalTaintIdsFull.contains(n.id)) " ◄ EXT" else ""
          val tag     = if (i == 0) "ENTRY"
                        else if (i == path.size - 1) "SINK "
                        else s"  $i  "
          val argNote = n.label match {
            case "PARAM" =>
              paramCrossings.get(n.id).map { pc =>  // note: key is caller node, not param node
                s" → passed_as_arg=${pc.paramOrder} of ${pc.calleeName}(arity=${pc.calleeArity} params=[${pc.calleeParams.mkString(",")}])"
              }.orElse(
                cpg.parameter.where(_.id(n.id)).headOption
                  .map(p => s" → passed_as_arg=${p.order} of ${p.method.name}")
              ).getOrElse("")
            case _ =>
              paramCrossings.get(n.id)
                .map(order => s" → feeds_arg=$order of next fn")
                .getOrElse("")
          }
          println(s"║   │  [$tag] [${n.label}] id=${n.id}  code=${n.code}  fn=${n.function}$argNote$ext")
        }
      }
    }
    println(s"╚══\n")
  }



  // JSON export
  import java.io.{File, PrintWriter}

  def writeFile(path: String, content: String): Unit = {
    val pw = new PrintWriter(new File(path))
    try pw.write(content)
    finally pw.close()
  }

  /// Updated escape/json helpers matching your working pattern
  def escapeStr(s: String): String =
    if (s == null) ""
    else s.replace("\\", "\\\\")
          .replace("\"", "\\\"")
          .replace("\n", "\\n")
          .replace("\r", "\\r")
          .replace("\t", "\\t")

  def js(s: String): String = s""""${escapeStr(s)}""""

  def nodeJson(n: ResolvedNode) = {
    val (paramOrder, calleeArity, calleeParams) = n.label match {
      case "PARAM" =>
        cpg.parameter.where(_.id(n.id)).headOption match {
          case Some(p) =>
            val allParams = p.method.parameter.sortBy(_.order).map(_.typeFullName).toList
            (p.order, allParams.size, allParams)
          case None => (-1, -1, Nil)
        }
      case _ => (-1, -1, Nil)
    }
    s"""{"id":${n.id},"label":${js(n.label)},"code":${js(n.code)},"function":${js(n.function)},"param_order":$paramOrder,"is_external":${externalTaintIdsFull.contains(n.id)}}"""
  }

  // ── CWE-119/125/126/787 tagging (pure labeling, derived from existing role/group data) ──
  // CWE-119: umbrella "improper restriction of operations within buffer bounds" —
  // applies to every finding from this file, regardless of role, since all sinkDefs
  // here are buffer-bounds-relevant by construction.
  // CWE-787 (Out-of-bounds WRITE): tagged on any argument whose role == "dst".
  // CWE-125 (Out-of-bounds READ): tagged on any argument whose role == "src".
  // CWE-126 (Buffer Over-read): tagged identically to CWE-125, same role=="src"
  // taint signal — byproduct tagging, no independent boundary/terminator
  // verification specific to over-read vs. general out-of-bounds read.
  // "size"/"unknown" roles get no 787/125/126 tag (neither read nor write target).
  def argCweTags(role: String): List[String] = role match {
    case "dst" => List("CWE-119", "CWE-120", "CWE-121", "CWE-787")
    case "src" => List("CWE-119", "CWE-120", "CWE-121", "CWE-125", "CWE-126")
    case _     => Nil
  }

  val reportCweTags: List[String] = List("CWE-119")

  // CWE-120/CWE-121 (Buffer Copy without Checking Size of Input / Stack Based Buffer Overflow): 
  // report-level tag,
  // fires when the finding is already flagged `vulnerable` — i.e. a tainted
  // src or size argument reaches a copy-family sink.
  def reportCweTagsFor(r: SinkReport): List[String] =
    reportCweTags ++ (if (r.vulnerable) List("CWE-120", "CWE-121") else Nil)

  def argJson(a: ArgChain) = {
    def pathJson(path: List[ResolvedNode]) = s"[${path.map(nodeJson).mkString(",")}]"
    
    // Create a list of call chains (List of Lists)
    val allCallChainsJson = a.paths.map { p =>
      s"[${p.map(_.function).distinct.map(js).mkString(",")}]"
    }.distinct.mkString(",")

    val argTags = argCweTags(a.role)
    val argTagsJson = argTags.map(js).mkString(",")

    s"""{
          "arg_index":       ${a.argIndex},
          "arg_id":          ${a.argId},
          "role":            ${js(a.role)},
          "cwe_tags":        [$argTagsJson],
          "dst_kind":        ${js(a.dstKind)},
          "heap_alloc_size": ${a.heapAllocSize.map(js).getOrElse("null")},
          "is_inter_proc":   ${a.isInterProc},
          "is_tainted":      ${a.isTainted},
          "entry_function":  ${js(a.entryFunction)},
          "external_entry":  ${a.externalEntry.map(n => js(n.code)).getOrElse("null")},
          "caller_paths":    [${a.paths.map(pathJson).mkString(",")}],
          "all_call_chains": [$allCallChainsJson]
        }"""
  }

  def reportJson(r: SinkReport) = {
    val baseTags = reportCweTagsFor(r)
    val reportTagsJson = baseTags.map(js).mkString(",")
    // Aggregate: every distinct CWE tag appearing on any argument, plus the
    // report-level umbrella tag — gives a single "all CWEs relevant to this
    // finding" list without requiring the consumer to walk into args[].
    val aggregateTags = (baseTags ++ r.args.flatMap(a => argCweTags(a.role))).distinct
    val aggregateTagsJson = aggregateTags.map(js).mkString(",")

    s"""{
        "sink_type":    ${js(r.sinkType)},
        "sink_group":   ${js(r.sinkGroup)},
        "sink_ordinal": ${r.sinkOrdinal},
        "sink_code":    ${js(r.sinkCode)},
        "sink_id":      ${r.sinkId},
        "sink_address": ${cpg.call.where(_.id(r.sinkId)).headOption.flatMap(_.address).map(a => js(s"0x${a.toString}")).getOrElse("null")},
        "sink_method_full_name": ${js(cpg.call.where(_.id(r.sinkId)).headOption.map(_.methodFullName).getOrElse("?"))},
        "in_function":  ${js(r.inFunction)},
        "vulnerable":   ${r.vulnerable},
        "cwe_tags":     [$aggregateTagsJson],
        "args":         [${r.args.map(argJson).mkString(",")}]
      }"""
  }

  // Extract binary name
  val binaryName = cpg.metaData.headOption
    .flatMap(m => Option(m.root).filter(_.nonEmpty))
    .map(_.split("[/\\\\]").last)
    .getOrElse("unknown")

  val sinksSearched = sinkDefs.map(_.name).mkString(", ")

  // 2. Stop the timer right before JSON generation
  val t2 = System.currentTimeMillis()
  val queryLogicMs = t2 - t1

  val jsonFinal = s"""{
    "binary":             ${js(binaryName)},
    "cpg_load_ms":          $cpgLoadMs,
    "query_logic_ms":       $queryLogicMs,
    "cpg_kind":           "llvm2cpg",
    "argc_min_check":     ${minArgcCheck.map(_.toString).getOrElse("null")},
    "sinks_searched":     ${js(sinksSearched)},
    "function_addresses": {${functionAddresses.map { case (n,a) => s"${js(n)}:${js(a)}" }.mkString(",")}},
    "findings": [
      ${sinkReportsFinal.map(reportJson).mkString(",\n    ")}
    ]
  }"""

  // File write if you want it for debugging 
  writeFile("/tmp/taint_report.json", jsonFinal)


  println("---JSON_START---")
  println(jsonFinal)
  println("---JSON_END---")


  println(s"Written: /tmp/taint_report.json  (binary=$binaryName, ${sinkReportsFinal.size} findings)")

}