source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4018 = global i64 0
@0 = constant [5 x i32] %wide-string
@global_var_2018 = constant [4 x i8] c"%d\0A\00"
@global_var_201c = constant [5 x i8] c"%hd\0A\00"
@global_var_2021 = constant [4 x i8] c"%f\0A\00"
@global_var_2025 = constant [5 x i8] c"%ld\0A\00"
@global_var_202a = constant [5 x i8] c"%zu\0A\00"
@global_var_202f = constant [6 x i8] c"%02x\0A\00"
@global_var_2035 = constant [5 x i8] c"%ls\0A\00"
@global_var_203a = constant [4 x i8] c"%u\0A\00"
@global_var_203e = constant [4 x i8] c"%g\0A\00"
@global_var_2042 = constant [10 x i8] c"%d -- %d\0A\00"
@global_var_204c = constant [5 x i8] c"%02x\00"
@global_var_2054 = constant [5 x i32] %wide-string
@global_var_2078 = constant [45 x i8] c"Temporary file was opened...now closing file\00"
@global_var_20a5 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_20ba = constant [18 x i8] c"Calling good()...\00"
@global_var_20cc = constant [16 x i8] c"Finished good()\00"
@global_var_20dc = constant [17 x i8] c"Calling bad()...\00"
@global_var_20ed = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_2051 = external constant i8*
@global_var_2004 = constant [5 x i32] %wide-string

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 16360 to i64*), align 8, !insn.addr !1
  %1 = icmp eq i64 %0, 0, !insn.addr !2
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !3
  br i1 %1, label %dec_label_pc_1016, label %dec_label_pc_1014, !insn.addr !3

dec_label_pc_1014:                                ; preds = %dec_label_pc_1000
  call void @__gmon_start__(), !insn.addr !4
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !4
  br label %dec_label_pc_1016, !insn.addr !4

dec_label_pc_1016:                                ; preds = %dec_label_pc_1014, %dec_label_pc_1000
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !5
}

define void @function_1140(i64* %d) local_unnamed_addr {
dec_label_pc_1140:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1150(i64* %ptr) local_unnamed_addr {
dec_label_pc_1150:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1160(i8* %s) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1170(i32 %wc) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1180() local_unnamed_addr {
dec_label_pc_1180:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_11a0(i32 %fd) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @close(i32 %fd), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_11b0(i32 %seed) local_unnamed_addr {
dec_label_pc_11b0:
  call void @srand(i32 %seed), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_11c0(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i8* @function_11d0(i8* %dir, i8* %pfx) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i8* @tempnam(i8* %dir, i8* %pfx), !insn.addr !15
  ret i8* %0, !insn.addr !15
}

define i32 @function_11e0(i32* %timer) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @time(i32* %timer), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11f0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1200(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1210(i8* %template) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @mkstemp(i8* %template), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1220(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define void @function_1230(i32 %status) local_unnamed_addr {
dec_label_pc_1230:
  call void @exit(i32 %status), !insn.addr !21
  ret void, !insn.addr !21
}

define i32 @function_1240() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 @rand(), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i16** @function_1250() local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !23
  ret i16** %0, !insn.addr !23
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1260:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !24
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !24
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !24
  %3 = call i32 @__libc_start_main(i64 7027, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !24
  %4 = call i64 @__asm_hlt(), !insn.addr !25
  unreachable, !insn.addr !25
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1290:
  ret i64 ptrtoint (i64* @global_var_4018 to i64), !insn.addr !26
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12c0:
  ret i64 0, !insn.addr !27
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1300:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !28
  %3 = icmp eq i8 %2, 0, !insn.addr !28
  %4 = icmp eq i1 %3, false, !insn.addr !29
  br i1 %4, label %dec_label_pc_1338, label %dec_label_pc_130d, !insn.addr !29

dec_label_pc_130d:                                ; preds = %dec_label_pc_1300
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !30
  %6 = icmp eq i64 %5, 0, !insn.addr !30
  br i1 %6, label %dec_label_pc_1327, label %dec_label_pc_131b, !insn.addr !31

dec_label_pc_131b:                                ; preds = %dec_label_pc_130d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !32
  %8 = inttoptr i64 %7 to i64*, !insn.addr !33
  call void @__cxa_finalize(i64* %8), !insn.addr !33
  br label %dec_label_pc_1327, !insn.addr !33

dec_label_pc_1327:                                ; preds = %dec_label_pc_131b, %dec_label_pc_130d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !34
  store i8 1, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !35
  ret i64 %9, !insn.addr !36

dec_label_pc_1338:                                ; preds = %dec_label_pc_1300
  ret i64 %1, !insn.addr !37
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1340:
  %0 = call i64 @register_tm_clones(), !insn.addr !38
  ret i64 %0, !insn.addr !38
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1349:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %0 = icmp eq i64 %arg1, 0, !insn.addr !40
  br i1 %0, label %dec_label_pc_136c, label %dec_label_pc_1360, !insn.addr !41

dec_label_pc_1360:                                ; preds = %dec_label_pc_1349
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %2 = call i32 @puts(i8* %1), !insn.addr !42
  %3 = sext i32 %2 to i64, !insn.addr !42
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_136c, !insn.addr !42

dec_label_pc_136c:                                ; preds = %dec_label_pc_1360, %dec_label_pc_1349
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_136f:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %0 = icmp eq i64 %arg1, 0, !insn.addr !45
  br i1 %0, label %dec_label_pc_13a1, label %dec_label_pc_1386, !insn.addr !46

dec_label_pc_1386:                                ; preds = %dec_label_pc_136f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !47
  %2 = sext i32 %1 to i64, !insn.addr !47
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_13a1, !insn.addr !47

dec_label_pc_13a1:                                ; preds = %dec_label_pc_1386, %dec_label_pc_136f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13a4:
  %0 = and i64 %arg1, 4294967295, !insn.addr !49
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2018, i64 0, i64 0), i64 %0), !insn.addr !50
  %2 = sext i32 %1 to i64, !insn.addr !50
  ret i64 %2, !insn.addr !51
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13cf:
  %0 = trunc i64 %arg1 to i16, !insn.addr !52
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201c, i64 0, i64 0), i16 %0), !insn.addr !52
  %2 = sext i32 %1 to i64, !insn.addr !52
  ret i64 %2, !insn.addr !53
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_13fe:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !54
  %4 = trunc i64 %3 to i32, !insn.addr !54
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !55
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !56
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !57
  %8 = call i128 @__asm_movq.3(i64 %7), !insn.addr !58
  %9 = trunc i128 %8 to i64, !insn.addr !59
  %10 = bitcast i64 %9 to double, !insn.addr !59
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2021, i64 0, i64 0), double %10), !insn.addr !59
  %12 = sext i32 %11 to i64, !insn.addr !59
  ret i64 %12, !insn.addr !60

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1439:
  %0 = trunc i64 %arg1 to i32, !insn.addr !61
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !61
  %2 = sext i32 %1 to i64, !insn.addr !61
  ret i64 %2, !insn.addr !62
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1467:
  %0 = trunc i64 %arg1 to i32, !insn.addr !63
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !63
  %2 = sext i32 %1 to i64, !insn.addr !63
  ret i64 %2, !insn.addr !64
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1495:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i64 %arg1), !insn.addr !65
  %1 = sext i32 %0 to i64, !insn.addr !65
  ret i64 %1, !insn.addr !66
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14c3:
  %0 = trunc i64 %arg1 to i32, !insn.addr !67
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !68
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !69
  %3 = sext i32 %2 to i64, !insn.addr !69
  ret i64 %3, !insn.addr !70
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14f1:
  %rax.0.reg2mem = alloca i64, !insn.addr !71
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !72
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !73
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !73
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !74
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !75
  %4 = icmp eq i64 %0, %3, !insn.addr !75
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !76
  br i1 %4, label %dec_label_pc_154c, label %dec_label_pc_1547, !insn.addr !76

dec_label_pc_1547:                                ; preds = %dec_label_pc_14f1
  call void @__stack_chk_fail(), !insn.addr !77
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_154c, !insn.addr !77

dec_label_pc_154c:                                ; preds = %dec_label_pc_1547, %dec_label_pc_14f1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !78
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_154e:
  %0 = trunc i64 %arg1 to i32, !insn.addr !79
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203a, i64 0, i64 0), i32 %0), !insn.addr !80
  %2 = sext i32 %1 to i64, !insn.addr !80
  ret i64 %2, !insn.addr !81
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1579:
  %0 = trunc i64 %arg1 to i32, !insn.addr !82
  %1 = urem i32 %0, 256, !insn.addr !83
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !84
  %3 = sext i32 %2 to i64, !insn.addr !84
  ret i64 %3, !insn.addr !85
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_15a7:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !86
  %3 = call i128 @__asm_movq.3(i64 %2), !insn.addr !87
  %4 = trunc i128 %3 to i64, !insn.addr !88
  %5 = bitcast i64 %4 to double, !insn.addr !88
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203e, i64 0, i64 0), double %5), !insn.addr !88
  %7 = sext i32 %6 to i64, !insn.addr !88
  ret i64 %7, !insn.addr !89
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !90
  %3 = inttoptr i64 %2 to i32*, !insn.addr !90
  %4 = load i32, i32* %3, align 4, !insn.addr !90
  %5 = zext i32 %4 to i64, !insn.addr !90
  %6 = and i64 %1, 4294967295, !insn.addr !91
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !92
  %8 = sext i32 %7 to i64, !insn.addr !92
  ret i64 %8, !insn.addr !93
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_160e:
  %storemerge1.reg2mem = alloca i64, !insn.addr !94
  %0 = icmp eq i64 %arg2, 0, !insn.addr !95
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !96
  br i1 %0, label %dec_label_pc_1662, label %dec_label_pc_162c, !insn.addr !96

dec_label_pc_162c:                                ; preds = %dec_label_pc_160e, %dec_label_pc_162c
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !97
  %2 = inttoptr i64 %1 to i8*, !insn.addr !98
  %3 = load i8, i8* %2, align 1, !insn.addr !98
  %4 = zext i8 %3 to i32, !insn.addr !99
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32 %4), !insn.addr !100
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !101
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !96
  br i1 %exitcond, label %dec_label_pc_1662, label %dec_label_pc_162c, !insn.addr !96

dec_label_pc_1662:                                ; preds = %dec_label_pc_162c, %dec_label_pc_160e
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_2051 to i8*)), !insn.addr !102
  %8 = sext i32 %7 to i64, !insn.addr !102
  ret i64 %8, !insn.addr !103

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 11, 1, 8, 5, 6, 9, 7, 0, 4, 3, 2, 10, 12, 13 }
  uselistorder label %dec_label_pc_162c, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1674:
  %rax.0.reg2mem = alloca i64, !insn.addr !104
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !104
  %storemerge2.reg2mem = alloca i64, !insn.addr !104
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !105
  %1 = icmp ne i64 %arg2, 0, !insn.addr !106
  %2 = icmp eq i1 %1, false, !insn.addr !107
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !107
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !107
  br i1 %2, label %dec_label_pc_1761, label %dec_label_pc_16f4, !insn.addr !107

dec_label_pc_16a5:                                ; preds = %dec_label_pc_1727
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !108
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !109
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !110
  %6 = trunc i32 %4 to i8, !insn.addr !111
  %7 = inttoptr i64 %5 to i8*, !insn.addr !111
  store i8 %6, i8* %7, align 1, !insn.addr !111
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !112
  %9 = icmp ult i64 %8, %arg2, !insn.addr !106
  %10 = icmp eq i1 %9, false, !insn.addr !107
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !107
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !107
  br i1 %10, label %dec_label_pc_1761, label %dec_label_pc_16f4, !insn.addr !107

dec_label_pc_16f4:                                ; preds = %dec_label_pc_1674, %dec_label_pc_16a5
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !113
  %12 = load i16*, i16** %11, align 8, !insn.addr !114
  %13 = ptrtoint i16* %12 to i64, !insn.addr !114
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !115
  %15 = add i64 %14, %arg3, !insn.addr !116
  %16 = inttoptr i64 %15 to i8*, !insn.addr !117
  %17 = load i8, i8* %16, align 1, !insn.addr !117
  %18 = sext i8 %17 to i64, !insn.addr !118
  %19 = mul i64 %18, 2, !insn.addr !119
  %20 = add i64 %19, %13, !insn.addr !120
  %21 = inttoptr i64 %20 to i16*, !insn.addr !121
  %22 = load i16, i16* %21, align 2, !insn.addr !121
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !122
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !123
  br i1 %24, label %dec_label_pc_1761, label %dec_label_pc_1727, !insn.addr !123

dec_label_pc_1727:                                ; preds = %dec_label_pc_16f4
  %25 = call i16** @__ctype_b_loc(), !insn.addr !124
  %26 = load i16*, i16** %25, align 8, !insn.addr !125
  %27 = ptrtoint i16* %26 to i64, !insn.addr !125
  %28 = or i64 %14, 1, !insn.addr !126
  %29 = add i64 %28, %arg3, !insn.addr !127
  %30 = inttoptr i64 %29 to i8*, !insn.addr !128
  %31 = load i8, i8* %30, align 1, !insn.addr !128
  %32 = sext i8 %31 to i64, !insn.addr !129
  %33 = mul i64 %32, 2, !insn.addr !130
  %34 = add i64 %33, %27, !insn.addr !131
  %35 = inttoptr i64 %34 to i16*, !insn.addr !132
  %36 = load i16, i16* %35, align 2, !insn.addr !132
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !133
  %39 = icmp eq i1 %38, false, !insn.addr !134
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !134
  br i1 %39, label %dec_label_pc_16a5, label %dec_label_pc_1761, !insn.addr !134

dec_label_pc_1761:                                ; preds = %dec_label_pc_16a5, %dec_label_pc_16f4, %dec_label_pc_1727, %dec_label_pc_1674
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !135
  %41 = icmp eq i64 %0, %40, !insn.addr !135
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !136
  br i1 %41, label %dec_label_pc_1779, label %dec_label_pc_1774, !insn.addr !136

dec_label_pc_1774:                                ; preds = %dec_label_pc_1761
  call void @__stack_chk_fail(), !insn.addr !137
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !137
  br label %dec_label_pc_1779, !insn.addr !137

dec_label_pc_1779:                                ; preds = %dec_label_pc_1774, %dec_label_pc_1761
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !138

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1761, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_16f4, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_177b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !139
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !139
  %storemerge2.reg2mem = alloca i64, !insn.addr !139
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !140
  %3 = icmp ne i64 %arg2, 0, !insn.addr !141
  %4 = icmp eq i1 %3, false, !insn.addr !142
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !142
  br i1 %4, label %dec_label_pc_1843, label %dec_label_pc_17ff.lr.ph, !insn.addr !142

dec_label_pc_17ff.lr.ph:                          ; preds = %dec_label_pc_177b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_17ff

dec_label_pc_17ac:                                ; preds = %dec_label_pc_181f
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2054, i64 0, i64 0)), !insn.addr !143
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !144
  %8 = inttoptr i64 %7 to i8*, !insn.addr !145
  store i8 %5, i8* %8, align 1, !insn.addr !145
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !146
  %10 = icmp ult i64 %9, %arg2, !insn.addr !141
  %11 = icmp eq i1 %10, false, !insn.addr !142
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !142
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !142
  br i1 %11, label %dec_label_pc_1843, label %dec_label_pc_17ff, !insn.addr !142

dec_label_pc_17ff:                                ; preds = %dec_label_pc_17ff.lr.ph, %dec_label_pc_17ac
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !147
  %13 = add i64 %12, %arg3, !insn.addr !148
  %14 = inttoptr i64 %13 to i32*, !insn.addr !149
  %15 = load i32, i32* %14, align 4, !insn.addr !149
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !150
  %17 = icmp eq i32 %16, 0, !insn.addr !151
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !152
  br i1 %17, label %dec_label_pc_1843, label %dec_label_pc_181f, !insn.addr !152

dec_label_pc_181f:                                ; preds = %dec_label_pc_17ff
  %18 = or i64 %12, 4, !insn.addr !153
  %19 = add i64 %18, %arg3, !insn.addr !154
  %20 = inttoptr i64 %19 to i32*, !insn.addr !155
  %21 = load i32, i32* %20, align 4, !insn.addr !155
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !156
  %23 = icmp eq i32 %22, 0, !insn.addr !157
  %24 = icmp eq i1 %23, false, !insn.addr !158
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !158
  br i1 %24, label %dec_label_pc_17ac, label %dec_label_pc_1843, !insn.addr !158

dec_label_pc_1843:                                ; preds = %dec_label_pc_17ac, %dec_label_pc_17ff, %dec_label_pc_181f, %dec_label_pc_177b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !159
  %26 = icmp eq i64 %2, %25, !insn.addr !159
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !160
  br i1 %26, label %dec_label_pc_185b, label %dec_label_pc_1856, !insn.addr !160

dec_label_pc_1856:                                ; preds = %dec_label_pc_1843
  call void @__stack_chk_fail(), !insn.addr !161
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !161
  br label %dec_label_pc_185b, !insn.addr !161

dec_label_pc_185b:                                ; preds = %dec_label_pc_1856, %dec_label_pc_1843
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !162

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1843, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_17ff, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_185d:
  ret i64 1, !insn.addr !163
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_186c:
  ret i64 0, !insn.addr !164
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_187b:
  %0 = call i32 @rand(), !insn.addr !165
  %1 = srem i32 %0, 2, !insn.addr !166
  %2 = zext i32 %1 to i64, !insn.addr !167
  ret i64 %2, !insn.addr !168
}

define i64 @good1.1() local_unnamed_addr {
dec_label_pc_189d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !169
}

define i64 @good2.2() local_unnamed_addr {
dec_label_pc_18a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_18b3:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_18be:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_18c9:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_18d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_18df:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_18ea:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_18f5:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_1900:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_190b:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_1916:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_1921:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_192c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_1937:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_1942:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_194d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !185
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_1958:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !186
}

define i64 @staticReturnsTrue() local_unnamed_addr {
dec_label_pc_1963:
  ret i64 1, !insn.addr !187

; uselistorder directives
  uselistorder i64 1, { 0, 1, 3, 2, 4, 5 }
}

define i64 @staticReturnsFalse() local_unnamed_addr {
dec_label_pc_1972:
  ret i64 0, !insn.addr !188
}

define i64 @CWE377_Insecure_Temporary_File__char_tempnam_08_bad() local_unnamed_addr {
dec_label_pc_1981:
  %rax.0.reg2mem = alloca i64, !insn.addr !189
  %0 = call i64 @staticReturnsTrue(), !insn.addr !190
  %1 = trunc i64 %0 to i32, !insn.addr !191
  %2 = icmp eq i32 %1, 0, !insn.addr !191
  store i64 %0, i64* %rax.0.reg2mem, !insn.addr !192
  br i1 %2, label %dec_label_pc_1a14, label %dec_label_pc_199b, !insn.addr !192

dec_label_pc_199b:                                ; preds = %dec_label_pc_1981
  %3 = call i8* @tempnam(i8* null, i8* null), !insn.addr !193
  %4 = icmp eq i8* %3, null, !insn.addr !194
  %5 = icmp eq i1 %4, false, !insn.addr !195
  br i1 %5, label %dec_label_pc_19bf, label %dec_label_pc_19b5, !insn.addr !195

dec_label_pc_19b5:                                ; preds = %dec_label_pc_199b
  call void @exit(i32 1), !insn.addr !196
  unreachable, !insn.addr !196

dec_label_pc_19bf:                                ; preds = %dec_label_pc_199b
  %6 = ptrtoint i8* %3 to i64, !insn.addr !197
  %7 = call i64 @printLine(i64 %6), !insn.addr !198
  %8 = call i32 (i8*, i32, ...) @open(i8* %3, i32 66), !insn.addr !199
  %9 = icmp eq i32 %8, -1, !insn.addr !200
  br i1 %9, label %dec_label_pc_1a08, label %dec_label_pc_19ef, !insn.addr !201

dec_label_pc_19ef:                                ; preds = %dec_label_pc_19bf
  %10 = call i64 @printLine(i64 ptrtoint ([45 x i8]* @global_var_2078 to i64)), !insn.addr !202
  %11 = call i32 @close(i32 %8), !insn.addr !203
  br label %dec_label_pc_1a08, !insn.addr !203

dec_label_pc_1a08:                                ; preds = %dec_label_pc_19ef, %dec_label_pc_19bf
  %12 = bitcast i8* %3 to i64*
  call void @free(i64* %12), !insn.addr !204
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !204
  br label %dec_label_pc_1a14, !insn.addr !204

dec_label_pc_1a14:                                ; preds = %dec_label_pc_1a08, %dec_label_pc_1981
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !205

; uselistorder directives
  uselistorder i8* %3, { 0, 2, 1, 3 }
  uselistorder i1 false, { 2, 3, 4, 0, 5, 6, 1, 7 }
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_1a17:
  %rax.0.reg2mem = alloca i64, !insn.addr !206
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !207
  %1 = call i64 @staticReturnsFalse(), !insn.addr !208
  %2 = trunc i64 %1 to i32, !insn.addr !209
  %3 = icmp eq i32 %2, 0, !insn.addr !209
  br i1 %3, label %dec_label_pc_1a51, label %dec_label_pc_1a40, !insn.addr !210

dec_label_pc_1a40:                                ; preds = %dec_label_pc_1a17
  %4 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_20a5 to i64)), !insn.addr !211
  br label %dec_label_pc_1aa7, !insn.addr !212

dec_label_pc_1a51:                                ; preds = %dec_label_pc_1a17
  store i64 7811887382586553391, i64* %stack_var_-40, align 8, !insn.addr !213
  %5 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !214
  %6 = call i32 @mkstemp(i8* nonnull %5), !insn.addr !214
  %7 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !215
  %8 = call i64 @printLine(i64 %7), !insn.addr !216
  %9 = icmp eq i32 %6, -1, !insn.addr !217
  br i1 %9, label %dec_label_pc_1aa7, label %dec_label_pc_1a8e, !insn.addr !218

dec_label_pc_1a8e:                                ; preds = %dec_label_pc_1a51
  %10 = call i64 @printLine(i64 ptrtoint ([45 x i8]* @global_var_2078 to i64)), !insn.addr !219
  %11 = call i32 @close(i32 %6), !insn.addr !220
  br label %dec_label_pc_1aa7, !insn.addr !220

dec_label_pc_1aa7:                                ; preds = %dec_label_pc_1a8e, %dec_label_pc_1a51, %dec_label_pc_1a40
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !221
  %13 = icmp eq i64 %0, %12, !insn.addr !221
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !222
  br i1 %13, label %dec_label_pc_1abc, label %dec_label_pc_1ab7, !insn.addr !222

dec_label_pc_1ab7:                                ; preds = %dec_label_pc_1aa7
  call void @__stack_chk_fail(), !insn.addr !223
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !223
  br label %dec_label_pc_1abc, !insn.addr !223

dec_label_pc_1abc:                                ; preds = %dec_label_pc_1ab7, %dec_label_pc_1aa7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !224

; uselistorder directives
  uselistorder i64* %stack_var_-40, { 1, 0, 2 }
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1abe:
  %rax.0.reg2mem = alloca i64, !insn.addr !225
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !226
  %1 = call i64 @staticReturnsTrue(), !insn.addr !227
  %2 = trunc i64 %1 to i32, !insn.addr !228
  %3 = icmp eq i32 %2, 0, !insn.addr !228
  br i1 %3, label %dec_label_pc_1b3d, label %dec_label_pc_1ae7, !insn.addr !229

dec_label_pc_1ae7:                                ; preds = %dec_label_pc_1abe
  store i64 7811887382586553391, i64* %stack_var_-40, align 8, !insn.addr !230
  %4 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !231
  %5 = call i32 @mkstemp(i8* nonnull %4), !insn.addr !231
  %6 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !232
  %7 = call i64 @printLine(i64 %6), !insn.addr !233
  %8 = icmp eq i32 %5, -1, !insn.addr !234
  br i1 %8, label %dec_label_pc_1b3d, label %dec_label_pc_1b24, !insn.addr !235

dec_label_pc_1b24:                                ; preds = %dec_label_pc_1ae7
  %9 = call i64 @printLine(i64 ptrtoint ([45 x i8]* @global_var_2078 to i64)), !insn.addr !236
  %10 = call i32 @close(i32 %5), !insn.addr !237
  br label %dec_label_pc_1b3d, !insn.addr !237

dec_label_pc_1b3d:                                ; preds = %dec_label_pc_1b24, %dec_label_pc_1ae7, %dec_label_pc_1abe
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !238
  %12 = icmp eq i64 %0, %11, !insn.addr !238
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !239
  br i1 %12, label %dec_label_pc_1b52, label %dec_label_pc_1b4d, !insn.addr !239

dec_label_pc_1b4d:                                ; preds = %dec_label_pc_1b3d
  call void @__stack_chk_fail(), !insn.addr !240
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !240
  br label %dec_label_pc_1b52, !insn.addr !240

dec_label_pc_1b52:                                ; preds = %dec_label_pc_1b4d, %dec_label_pc_1b3d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !241

; uselistorder directives
  uselistorder i64* %stack_var_-40, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 1, 4, 5 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @mkstemp, { 1, 0, 2 }
  uselistorder i64 ()* @staticReturnsTrue, { 1, 0 }
}

define i64 @CWE377_Insecure_Temporary_File__char_tempnam_08_good() local_unnamed_addr {
dec_label_pc_1b54:
  %0 = call i64 @good1(), !insn.addr !242
  %1 = call i64 @good2(), !insn.addr !243
  ret i64 %1, !insn.addr !244
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1b73:
  %0 = call i32 @time(i32* null), !insn.addr !245
  call void @srand(i32 %0), !insn.addr !246
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_20ba to i64)), !insn.addr !247
  %2 = call i64 @CWE377_Insecure_Temporary_File__char_tempnam_08_good(), !insn.addr !248
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_20cc to i64)), !insn.addr !249
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20dc to i64)), !insn.addr !250
  %5 = call i64 @CWE377_Insecure_Temporary_File__char_tempnam_08_bad(), !insn.addr !251
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20ed to i64)), !insn.addr !252
  ret i64 0, !insn.addr !253

; uselistorder directives
  uselistorder i64 0, { 9, 0, 1, 10, 11, 18, 19, 3, 2, 15, 4, 5, 16, 20, 21, 6, 17, 22, 23, 24, 25, 26, 27, 7, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 12, 13, 43, 44, 45, 14, 8, 46, 42 }
  uselistorder i64 (i64)* @printLine, { 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1bf0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !254

; uselistorder directives
  uselistorder i32 1, { 22, 41, 24, 42, 25, 38, 26, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 29, 28, 27, 23, 39, 32, 31, 30, 33, 3, 1, 40, 34, 0, 35, 36, 2, 43, 37 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i8* @tempnam(i8*, i8*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @mkstemp(i8*) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

declare i16** @__ctype_b_loc() local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtss2sd(i32) local_unnamed_addr

declare i64 @__asm_movq(i128) local_unnamed_addr

declare i128 @__asm_movq.3(i64) local_unnamed_addr

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4420}
!7 = !{i64 4436}
!8 = !{i64 4452}
!9 = !{i64 4468}
!10 = !{i64 4484}
!11 = !{i64 4500}
!12 = !{i64 4516}
!13 = !{i64 4532}
!14 = !{i64 4548}
!15 = !{i64 4564}
!16 = !{i64 4580}
!17 = !{i64 4596}
!18 = !{i64 4612}
!19 = !{i64 4628}
!20 = !{i64 4644}
!21 = !{i64 4660}
!22 = !{i64 4676}
!23 = !{i64 4692}
!24 = !{i64 4735}
!25 = !{i64 4741}
!26 = !{i64 4792}
!27 = !{i64 4856}
!28 = !{i64 4868}
!29 = !{i64 4875}
!30 = !{i64 4878}
!31 = !{i64 4889}
!32 = !{i64 4891}
!33 = !{i64 4898}
!34 = !{i64 4903}
!35 = !{i64 4908}
!36 = !{i64 4916}
!37 = !{i64 4920}
!38 = !{i64 4932}
!39 = !{i64 4937}
!40 = !{i64 4953}
!41 = !{i64 4958}
!42 = !{i64 4967}
!43 = !{i64 4974}
!44 = !{i64 4975}
!45 = !{i64 4991}
!46 = !{i64 4996}
!47 = !{i64 5020}
!48 = !{i64 5027}
!49 = !{i64 5046}
!50 = !{i64 5063}
!51 = !{i64 5070}
!52 = !{i64 5110}
!53 = !{i64 5117}
!54 = !{i64 5130}
!55 = !{i64 5135}
!56 = !{i64 5139}
!57 = !{i64 5144}
!58 = !{i64 5149}
!59 = !{i64 5169}
!60 = !{i64 5176}
!61 = !{i64 5215}
!62 = !{i64 5222}
!63 = !{i64 5261}
!64 = !{i64 5268}
!65 = !{i64 5307}
!66 = !{i64 5314}
!67 = !{i64 5329}
!68 = !{i64 5336}
!69 = !{i64 5353}
!70 = !{i64 5360}
!71 = !{i64 5361}
!72 = !{i64 5376}
!73 = !{i64 5394}
!74 = !{i64 5426}
!75 = !{i64 5436}
!76 = !{i64 5445}
!77 = !{i64 5447}
!78 = !{i64 5453}
!79 = !{i64 5466}
!80 = !{i64 5489}
!81 = !{i64 5496}
!82 = !{i64 5511}
!83 = !{i64 5518}
!84 = !{i64 5535}
!85 = !{i64 5542}
!86 = !{i64 5555}
!87 = !{i64 5564}
!88 = !{i64 5584}
!89 = !{i64 5591}
!90 = !{i64 5612}
!91 = !{i64 5621}
!92 = !{i64 5638}
!93 = !{i64 5645}
!94 = !{i64 5646}
!95 = !{i64 5724}
!96 = !{i64 5728}
!97 = !{i64 5684}
!98 = !{i64 5687}
!99 = !{i64 5693}
!100 = !{i64 5710}
!101 = !{i64 5715}
!102 = !{i64 5740}
!103 = !{i64 5747}
!104 = !{i64 5748}
!105 = !{i64 5772}
!106 = !{i64 5870}
!107 = !{i64 5874}
!108 = !{i64 5838}
!109 = !{i64 5843}
!110 = !{i64 5854}
!111 = !{i64 5859}
!112 = !{i64 5861}
!113 = !{i64 5876}
!114 = !{i64 5881}
!115 = !{i64 5888}
!116 = !{i64 5896}
!117 = !{i64 5899}
!118 = !{i64 5902}
!119 = !{i64 5906}
!120 = !{i64 5909}
!121 = !{i64 5912}
!122 = !{i64 5923}
!123 = !{i64 5925}
!124 = !{i64 5927}
!125 = !{i64 5932}
!126 = !{i64 5942}
!127 = !{i64 5950}
!128 = !{i64 5953}
!129 = !{i64 5956}
!130 = !{i64 5960}
!131 = !{i64 5963}
!132 = !{i64 5966}
!133 = !{i64 5977}
!134 = !{i64 5979}
!135 = !{i64 5993}
!136 = !{i64 6002}
!137 = !{i64 6004}
!138 = !{i64 6010}
!139 = !{i64 6011}
!140 = !{i64 6035}
!141 = !{i64 6137}
!142 = !{i64 6141}
!143 = !{i64 6105}
!144 = !{i64 6121}
!145 = !{i64 6126}
!146 = !{i64 6128}
!147 = !{i64 6147}
!148 = !{i64 6159}
!149 = !{i64 6162}
!150 = !{i64 6166}
!151 = !{i64 6171}
!152 = !{i64 6173}
!153 = !{i64 6183}
!154 = !{i64 6191}
!155 = !{i64 6194}
!156 = !{i64 6198}
!157 = !{i64 6203}
!158 = !{i64 6205}
!159 = !{i64 6219}
!160 = !{i64 6228}
!161 = !{i64 6230}
!162 = !{i64 6236}
!163 = !{i64 6251}
!164 = !{i64 6266}
!165 = !{i64 6275}
!166 = !{i64 6295}
!167 = !{i64 6297}
!168 = !{i64 6300}
!169 = !{i64 6311}
!170 = !{i64 6322}
!171 = !{i64 6333}
!172 = !{i64 6344}
!173 = !{i64 6355}
!174 = !{i64 6366}
!175 = !{i64 6377}
!176 = !{i64 6388}
!177 = !{i64 6399}
!178 = !{i64 6410}
!179 = !{i64 6421}
!180 = !{i64 6432}
!181 = !{i64 6443}
!182 = !{i64 6454}
!183 = !{i64 6465}
!184 = !{i64 6476}
!185 = !{i64 6487}
!186 = !{i64 6498}
!187 = !{i64 6513}
!188 = !{i64 6528}
!189 = !{i64 6529}
!190 = !{i64 6546}
!191 = !{i64 6551}
!192 = !{i64 6553}
!193 = !{i64 6565}
!194 = !{i64 6574}
!195 = !{i64 6579}
!196 = !{i64 6586}
!197 = !{i64 6591}
!198 = !{i64 6598}
!199 = !{i64 6625}
!200 = !{i64 6633}
!201 = !{i64 6637}
!202 = !{i64 6649}
!203 = !{i64 6659}
!204 = !{i64 6671}
!205 = !{i64 6678}
!206 = !{i64 6679}
!207 = !{i64 6691}
!208 = !{i64 6711}
!209 = !{i64 6716}
!210 = !{i64 6718}
!211 = !{i64 6730}
!212 = !{i64 6735}
!213 = !{i64 6757}
!214 = !{i64 6772}
!215 = !{i64 6784}
!216 = !{i64 6787}
!217 = !{i64 6792}
!218 = !{i64 6796}
!219 = !{i64 6808}
!220 = !{i64 6818}
!221 = !{i64 6828}
!222 = !{i64 6837}
!223 = !{i64 6839}
!224 = !{i64 6845}
!225 = !{i64 6846}
!226 = !{i64 6858}
!227 = !{i64 6878}
!228 = !{i64 6883}
!229 = !{i64 6885}
!230 = !{i64 6907}
!231 = !{i64 6922}
!232 = !{i64 6934}
!233 = !{i64 6937}
!234 = !{i64 6942}
!235 = !{i64 6946}
!236 = !{i64 6958}
!237 = !{i64 6968}
!238 = !{i64 6978}
!239 = !{i64 6987}
!240 = !{i64 6989}
!241 = !{i64 6995}
!242 = !{i64 7009}
!243 = !{i64 7019}
!244 = !{i64 7026}
!245 = !{i64 7051}
!246 = !{i64 7058}
!247 = !{i64 7073}
!248 = !{i64 7083}
!249 = !{i64 7098}
!250 = !{i64 7113}
!251 = !{i64 7123}
!252 = !{i64 7138}
!253 = !{i64 7149}
!254 = !{i64 7164}
