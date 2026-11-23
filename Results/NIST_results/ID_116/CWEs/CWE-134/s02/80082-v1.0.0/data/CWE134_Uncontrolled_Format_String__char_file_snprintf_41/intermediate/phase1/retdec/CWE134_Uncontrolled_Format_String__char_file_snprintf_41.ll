source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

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
@global_var_2076 = constant [14 x i8] c"/tmp/file.txt\00"
@global_var_2084 = constant [15 x i8] c"fgets() failed\00"
@global_var_2093 = constant [3 x i8] c"%s\00"
@global_var_2096 = constant [18 x i8] c"Calling good()...\00"
@global_var_20a8 = constant [16 x i8] c"Finished good()\00"
@global_var_20b8 = constant [17 x i8] c"Calling bad()...\00"
@global_var_20c9 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_2051 = external constant i8*
@2 = internal constant [2 x i8] c"r\00"
@3 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @2, i64 0, i64 0)
@global_var_2004 = constant [5 x i32] %wide-string
@global_var_2074 = constant [2 x i8] c"r\00"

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

define void @function_1130(i64* %d) local_unnamed_addr {
dec_label_pc_1130:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1150(i32 %wc) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1180() local_unnamed_addr {
dec_label_pc_1180:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_11a0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define void @function_11b0(i32 %seed) local_unnamed_addr {
dec_label_pc_11b0:
  call void @srand(i32 %seed), !insn.addr !14
  ret void, !insn.addr !14
}

define i8* @function_11c0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !15
  ret i8* %0, !insn.addr !15
}

define i32 @function_11d0(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11e0(i32* %timer) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @time(i32* %timer), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11f0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1200(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define %_IO_FILE* @function_1210(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !20
  ret %_IO_FILE* %0, !insn.addr !20
}

define i32 @function_1220() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @rand(), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i16** @function_1230() local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !22
  ret i16** %0, !insn.addr !22
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1240:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !23
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !23
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !23
  %3 = call i32 @__libc_start_main(i64 7997, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !23
  %4 = call i64 @__asm_hlt(), !insn.addr !24
  unreachable, !insn.addr !24
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1270:
  ret i64 ptrtoint (i64* @global_var_4018 to i64), !insn.addr !25
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12a0:
  ret i64 0, !insn.addr !26
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !27
  %3 = icmp eq i8 %2, 0, !insn.addr !27
  %4 = icmp eq i1 %3, false, !insn.addr !28
  br i1 %4, label %dec_label_pc_1318, label %dec_label_pc_12ed, !insn.addr !28

dec_label_pc_12ed:                                ; preds = %dec_label_pc_12e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !29
  %6 = icmp eq i64 %5, 0, !insn.addr !29
  br i1 %6, label %dec_label_pc_1307, label %dec_label_pc_12fb, !insn.addr !30

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !31
  %8 = inttoptr i64 %7 to i64*, !insn.addr !32
  call void @__cxa_finalize(i64* %8), !insn.addr !32
  br label %dec_label_pc_1307, !insn.addr !32

dec_label_pc_1307:                                ; preds = %dec_label_pc_12fb, %dec_label_pc_12ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !33
  store i8 1, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !34
  ret i64 %9, !insn.addr !35

dec_label_pc_1318:                                ; preds = %dec_label_pc_12e0
  ret i64 %1, !insn.addr !36
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1320:
  %0 = call i64 @register_tm_clones(), !insn.addr !37
  ret i64 %0, !insn.addr !37
}

define i64 @printLine(i64* %arg1) local_unnamed_addr {
dec_label_pc_1329:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %0 = icmp eq i64* %arg1, null, !insn.addr !39
  br i1 %0, label %dec_label_pc_134c, label %dec_label_pc_1340, !insn.addr !40

dec_label_pc_1340:                                ; preds = %dec_label_pc_1329
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !41
  %2 = call i32 @puts(i8* %1), !insn.addr !41
  %3 = sext i32 %2 to i64, !insn.addr !41
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_134c, !insn.addr !41

dec_label_pc_134c:                                ; preds = %dec_label_pc_1340, %dec_label_pc_1329
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_134f:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %0 = icmp eq i64 %arg1, 0, !insn.addr !44
  br i1 %0, label %dec_label_pc_1381, label %dec_label_pc_1366, !insn.addr !45

dec_label_pc_1366:                                ; preds = %dec_label_pc_134f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !46
  %2 = sext i32 %1 to i64, !insn.addr !46
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1381, !insn.addr !46

dec_label_pc_1381:                                ; preds = %dec_label_pc_1366, %dec_label_pc_134f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1384:
  %0 = and i64 %arg1, 4294967295, !insn.addr !48
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2018, i64 0, i64 0), i64 %0), !insn.addr !49
  %2 = sext i32 %1 to i64, !insn.addr !49
  ret i64 %2, !insn.addr !50
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13af:
  %0 = trunc i64 %arg1 to i16, !insn.addr !51
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201c, i64 0, i64 0), i16 %0), !insn.addr !51
  %2 = sext i32 %1 to i64, !insn.addr !51
  ret i64 %2, !insn.addr !52
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_13de:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !53
  %4 = trunc i64 %3 to i32, !insn.addr !53
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !54
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !55
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !56
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !57
  %9 = trunc i128 %8 to i64, !insn.addr !58
  %10 = bitcast i64 %9 to double, !insn.addr !58
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2021, i64 0, i64 0), double %10), !insn.addr !58
  %12 = sext i32 %11 to i64, !insn.addr !58
  ret i64 %12, !insn.addr !59

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1419:
  %0 = trunc i64 %arg1 to i32, !insn.addr !60
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !60
  %2 = sext i32 %1 to i64, !insn.addr !60
  ret i64 %2, !insn.addr !61
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1447:
  %0 = trunc i64 %arg1 to i32, !insn.addr !62
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !62
  %2 = sext i32 %1 to i64, !insn.addr !62
  ret i64 %2, !insn.addr !63
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1475:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i64 %arg1), !insn.addr !64
  %1 = sext i32 %0 to i64, !insn.addr !64
  ret i64 %1, !insn.addr !65
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14a3:
  %0 = trunc i64 %arg1 to i32, !insn.addr !66
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !67
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !68
  %3 = sext i32 %2 to i64, !insn.addr !68
  ret i64 %3, !insn.addr !69
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14d1:
  %rax.0.reg2mem = alloca i64, !insn.addr !70
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !71
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !72
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !72
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !73
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !74
  %4 = icmp eq i64 %0, %3, !insn.addr !74
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %4, label %dec_label_pc_152c, label %dec_label_pc_1527, !insn.addr !75

dec_label_pc_1527:                                ; preds = %dec_label_pc_14d1
  call void @__stack_chk_fail(), !insn.addr !76
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_152c, !insn.addr !76

dec_label_pc_152c:                                ; preds = %dec_label_pc_1527, %dec_label_pc_14d1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !77
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_152e:
  %0 = trunc i64 %arg1 to i32, !insn.addr !78
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203a, i64 0, i64 0), i32 %0), !insn.addr !79
  %2 = sext i32 %1 to i64, !insn.addr !79
  ret i64 %2, !insn.addr !80
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1559:
  %0 = trunc i64 %arg1 to i32, !insn.addr !81
  %1 = urem i32 %0, 256, !insn.addr !82
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !83
  %3 = sext i32 %2 to i64, !insn.addr !83
  ret i64 %3, !insn.addr !84
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1587:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !85
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !86
  %4 = trunc i128 %3 to i64, !insn.addr !87
  %5 = bitcast i64 %4 to double, !insn.addr !87
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203e, i64 0, i64 0), double %5), !insn.addr !87
  %7 = sext i32 %6 to i64, !insn.addr !87
  ret i64 %7, !insn.addr !88
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !89
  %3 = inttoptr i64 %2 to i32*, !insn.addr !89
  %4 = load i32, i32* %3, align 4, !insn.addr !89
  %5 = zext i32 %4 to i64, !insn.addr !89
  %6 = and i64 %1, 4294967295, !insn.addr !90
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !91
  %8 = sext i32 %7 to i64, !insn.addr !91
  ret i64 %8, !insn.addr !92
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_15ee:
  %storemerge1.reg2mem = alloca i64, !insn.addr !93
  %0 = icmp eq i64 %arg2, 0, !insn.addr !94
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !95
  br i1 %0, label %dec_label_pc_1642, label %dec_label_pc_160c, !insn.addr !95

dec_label_pc_160c:                                ; preds = %dec_label_pc_15ee, %dec_label_pc_160c
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !96
  %2 = inttoptr i64 %1 to i8*, !insn.addr !97
  %3 = load i8, i8* %2, align 1, !insn.addr !97
  %4 = zext i8 %3 to i32, !insn.addr !98
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32 %4), !insn.addr !99
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !100
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !95
  br i1 %exitcond, label %dec_label_pc_1642, label %dec_label_pc_160c, !insn.addr !95

dec_label_pc_1642:                                ; preds = %dec_label_pc_160c, %dec_label_pc_15ee
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_2051 to i8*)), !insn.addr !101
  %8 = sext i32 %7 to i64, !insn.addr !101
  ret i64 %8, !insn.addr !102

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 11, 12, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 13 }
  uselistorder label %dec_label_pc_160c, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1654:
  %rax.0.reg2mem = alloca i64, !insn.addr !103
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !103
  %storemerge2.reg2mem = alloca i64, !insn.addr !103
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !104
  %1 = icmp ne i64 %arg2, 0, !insn.addr !105
  %2 = icmp eq i1 %1, false, !insn.addr !106
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !106
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !106
  br i1 %2, label %dec_label_pc_1741, label %dec_label_pc_16d4, !insn.addr !106

dec_label_pc_1685:                                ; preds = %dec_label_pc_1707
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !107
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !108
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !109
  %6 = trunc i32 %4 to i8, !insn.addr !110
  %7 = inttoptr i64 %5 to i8*, !insn.addr !110
  store i8 %6, i8* %7, align 1, !insn.addr !110
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !111
  %9 = icmp ult i64 %8, %arg2, !insn.addr !105
  %10 = icmp eq i1 %9, false, !insn.addr !106
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !106
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !106
  br i1 %10, label %dec_label_pc_1741, label %dec_label_pc_16d4, !insn.addr !106

dec_label_pc_16d4:                                ; preds = %dec_label_pc_1654, %dec_label_pc_1685
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !112
  %12 = load i16*, i16** %11, align 8, !insn.addr !113
  %13 = ptrtoint i16* %12 to i64, !insn.addr !113
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !114
  %15 = add i64 %14, %arg3, !insn.addr !115
  %16 = inttoptr i64 %15 to i8*, !insn.addr !116
  %17 = load i8, i8* %16, align 1, !insn.addr !116
  %18 = sext i8 %17 to i64, !insn.addr !117
  %19 = mul i64 %18, 2, !insn.addr !118
  %20 = add i64 %19, %13, !insn.addr !119
  %21 = inttoptr i64 %20 to i16*, !insn.addr !120
  %22 = load i16, i16* %21, align 2, !insn.addr !120
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !121
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !122
  br i1 %24, label %dec_label_pc_1741, label %dec_label_pc_1707, !insn.addr !122

dec_label_pc_1707:                                ; preds = %dec_label_pc_16d4
  %25 = call i16** @__ctype_b_loc(), !insn.addr !123
  %26 = load i16*, i16** %25, align 8, !insn.addr !124
  %27 = ptrtoint i16* %26 to i64, !insn.addr !124
  %28 = or i64 %14, 1, !insn.addr !125
  %29 = add i64 %28, %arg3, !insn.addr !126
  %30 = inttoptr i64 %29 to i8*, !insn.addr !127
  %31 = load i8, i8* %30, align 1, !insn.addr !127
  %32 = sext i8 %31 to i64, !insn.addr !128
  %33 = mul i64 %32, 2, !insn.addr !129
  %34 = add i64 %33, %27, !insn.addr !130
  %35 = inttoptr i64 %34 to i16*, !insn.addr !131
  %36 = load i16, i16* %35, align 2, !insn.addr !131
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !132
  %39 = icmp eq i1 %38, false, !insn.addr !133
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !133
  br i1 %39, label %dec_label_pc_1685, label %dec_label_pc_1741, !insn.addr !133

dec_label_pc_1741:                                ; preds = %dec_label_pc_1685, %dec_label_pc_16d4, %dec_label_pc_1707, %dec_label_pc_1654
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !134
  %41 = icmp eq i64 %0, %40, !insn.addr !134
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !135
  br i1 %41, label %dec_label_pc_1759, label %dec_label_pc_1754, !insn.addr !135

dec_label_pc_1754:                                ; preds = %dec_label_pc_1741
  call void @__stack_chk_fail(), !insn.addr !136
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !136
  br label %dec_label_pc_1759, !insn.addr !136

dec_label_pc_1759:                                ; preds = %dec_label_pc_1754, %dec_label_pc_1741
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !137

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1741, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_16d4, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_175b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !138
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !138
  %storemerge2.reg2mem = alloca i64, !insn.addr !138
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !139
  %3 = icmp ne i64 %arg2, 0, !insn.addr !140
  %4 = icmp eq i1 %3, false, !insn.addr !141
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !141
  br i1 %4, label %dec_label_pc_1823, label %dec_label_pc_17df.lr.ph, !insn.addr !141

dec_label_pc_17df.lr.ph:                          ; preds = %dec_label_pc_175b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_17df

dec_label_pc_178c:                                ; preds = %dec_label_pc_17ff
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2054, i64 0, i64 0)), !insn.addr !142
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !143
  %8 = inttoptr i64 %7 to i8*, !insn.addr !144
  store i8 %5, i8* %8, align 1, !insn.addr !144
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !145
  %10 = icmp ult i64 %9, %arg2, !insn.addr !140
  %11 = icmp eq i1 %10, false, !insn.addr !141
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !141
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !141
  br i1 %11, label %dec_label_pc_1823, label %dec_label_pc_17df, !insn.addr !141

dec_label_pc_17df:                                ; preds = %dec_label_pc_17df.lr.ph, %dec_label_pc_178c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !146
  %13 = add i64 %12, %arg3, !insn.addr !147
  %14 = inttoptr i64 %13 to i32*, !insn.addr !148
  %15 = load i32, i32* %14, align 4, !insn.addr !148
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !149
  %17 = icmp eq i32 %16, 0, !insn.addr !150
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !151
  br i1 %17, label %dec_label_pc_1823, label %dec_label_pc_17ff, !insn.addr !151

dec_label_pc_17ff:                                ; preds = %dec_label_pc_17df
  %18 = or i64 %12, 4, !insn.addr !152
  %19 = add i64 %18, %arg3, !insn.addr !153
  %20 = inttoptr i64 %19 to i32*, !insn.addr !154
  %21 = load i32, i32* %20, align 4, !insn.addr !154
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !155
  %23 = icmp eq i32 %22, 0, !insn.addr !156
  %24 = icmp eq i1 %23, false, !insn.addr !157
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !157
  br i1 %24, label %dec_label_pc_178c, label %dec_label_pc_1823, !insn.addr !157

dec_label_pc_1823:                                ; preds = %dec_label_pc_178c, %dec_label_pc_17df, %dec_label_pc_17ff, %dec_label_pc_175b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !158
  %26 = icmp eq i64 %2, %25, !insn.addr !158
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !159
  br i1 %26, label %dec_label_pc_183b, label %dec_label_pc_1836, !insn.addr !159

dec_label_pc_1836:                                ; preds = %dec_label_pc_1823
  call void @__stack_chk_fail(), !insn.addr !160
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !160
  br label %dec_label_pc_183b, !insn.addr !160

dec_label_pc_183b:                                ; preds = %dec_label_pc_1836, %dec_label_pc_1823
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !161

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1823, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_17df, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_183d:
  ret i64 1, !insn.addr !162

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_184c:
  ret i64 0, !insn.addr !163
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_185b:
  %0 = call i32 @rand(), !insn.addr !164
  %1 = srem i32 %0, 2, !insn.addr !165
  %2 = zext i32 %1 to i64, !insn.addr !166
  ret i64 %2, !insn.addr !167
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_187d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !168
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1888:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !169
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1893:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_189e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_18a9:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_18b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_18bf:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_18ca:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_18d5:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_18e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_18eb:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_18f6:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_1901:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_190c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_1917:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_1922:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_192d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_1938:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !185
}

define i64 @badSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1943:
  %rax.0.reg2mem = alloca i64, !insn.addr !186
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !187
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !188
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !189
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !189
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 99, i8* %2), !insn.addr !189
  %4 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !190
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !191
  %6 = icmp eq i64 %0, %5, !insn.addr !191
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !192
  br i1 %6, label %dec_label_pc_1a04, label %dec_label_pc_19ff, !insn.addr !192

dec_label_pc_19ff:                                ; preds = %dec_label_pc_1943
  call void @__stack_chk_fail(), !insn.addr !193
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !193
  br label %dec_label_pc_1a04, !insn.addr !193

dec_label_pc_1a04:                                ; preds = %dec_label_pc_19ff, %dec_label_pc_1943
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !194
}

define i64 @CWE134_Uncontrolled_Format_String__char_file_snprintf_41_bad() local_unnamed_addr {
dec_label_pc_1a06:
  %rax.0.reg2mem = alloca i64, !insn.addr !195
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !196
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !197
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !198
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !199
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !199
  %4 = sext i32 %3 to i64, !insn.addr !199
  %5 = sub nsw i64 100, %4, !insn.addr !200
  %6 = icmp ult i64 %5, 2
  br i1 %6, label %dec_label_pc_1b3e, label %dec_label_pc_1abc, !insn.addr !201

dec_label_pc_1abc:                                ; preds = %dec_label_pc_1a06
  %7 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2074, i64 0, i64 0)), !insn.addr !202
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !203
  br i1 %8, label %dec_label_pc_1b3e, label %dec_label_pc_1ae0, !insn.addr !204

dec_label_pc_1ae0:                                ; preds = %dec_label_pc_1abc
  %9 = sub i32 100, %3, !insn.addr !205
  %10 = add i64 %4, %1, !insn.addr !206
  %11 = inttoptr i64 %10 to i8*, !insn.addr !207
  %12 = call i8* @fgets(i8* %11, i32 %9, %_IO_FILE* nonnull %7), !insn.addr !207
  %13 = icmp eq i8* %12, null, !insn.addr !208
  %14 = icmp eq i1 %13, false, !insn.addr !209
  br i1 %14, label %dec_label_pc_1b32, label %dec_label_pc_1b12, !insn.addr !209

dec_label_pc_1b12:                                ; preds = %dec_label_pc_1ae0
  %15 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_2084 to i64*)), !insn.addr !210
  store i8 0, i8* %11, align 1, !insn.addr !211
  br label %dec_label_pc_1b32, !insn.addr !211

dec_label_pc_1b32:                                ; preds = %dec_label_pc_1b12, %dec_label_pc_1ae0
  %16 = call i32 @fclose(%_IO_FILE* nonnull %7), !insn.addr !212
  br label %dec_label_pc_1b3e, !insn.addr !212

dec_label_pc_1b3e:                                ; preds = %dec_label_pc_1b32, %dec_label_pc_1abc, %dec_label_pc_1a06
  %17 = call i64 @badSink(i64 %1), !insn.addr !213
  %18 = call i64 @__readfsqword(i64 40), !insn.addr !214
  %19 = icmp eq i64 %0, %18, !insn.addr !214
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !215
  br i1 %19, label %dec_label_pc_1b62, label %dec_label_pc_1b5d, !insn.addr !215

dec_label_pc_1b5d:                                ; preds = %dec_label_pc_1b3e
  call void @__stack_chk_fail(), !insn.addr !216
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !216
  br label %dec_label_pc_1b62, !insn.addr !216

dec_label_pc_1b62:                                ; preds = %dec_label_pc_1b5d, %dec_label_pc_1b3e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !217

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
}

define i64 @goodG2BSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1b64:
  %rax.0.reg2mem = alloca i64, !insn.addr !218
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !219
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !220
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !221
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !221
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 99, i8* %2), !insn.addr !221
  %4 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !222
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !223
  %6 = icmp eq i64 %0, %5, !insn.addr !223
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !224
  br i1 %6, label %dec_label_pc_1c25, label %dec_label_pc_1c20, !insn.addr !224

dec_label_pc_1c20:                                ; preds = %dec_label_pc_1b64
  call void @__stack_chk_fail(), !insn.addr !225
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !225
  br label %dec_label_pc_1c25, !insn.addr !225

dec_label_pc_1c25:                                ; preds = %dec_label_pc_1c20, %dec_label_pc_1b64
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !226
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_1c27:
  %rax.0.reg2mem = alloca i64, !insn.addr !227
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !228
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !229
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !230
  %2 = add i64 %1, 8, !insn.addr !231
  %3 = inttoptr i64 %2 to i64*, !insn.addr !231
  store i64 32777976880262761, i64* %3, align 8, !insn.addr !231
  %4 = call i64 @goodG2BSink(i64 %1), !insn.addr !232
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !233
  %6 = icmp eq i64 %0, %5, !insn.addr !233
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !234
  br i1 %6, label %dec_label_pc_1cf1, label %dec_label_pc_1cec, !insn.addr !234

dec_label_pc_1cec:                                ; preds = %dec_label_pc_1c27
  call void @__stack_chk_fail(), !insn.addr !235
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !235
  br label %dec_label_pc_1cf1, !insn.addr !235

dec_label_pc_1cf1:                                ; preds = %dec_label_pc_1cec, %dec_label_pc_1c27
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !236

; uselistorder directives
  uselistorder i64 8, { 1, 0 }
}

define i64 @goodB2GSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1cf3:
  %rax.0.reg2mem = alloca i64, !insn.addr !237
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !238
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !239
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !240
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !240
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2093, i64 0, i64 0), i8* %2), !insn.addr !240
  %4 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !241
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !242
  %6 = icmp eq i64 %0, %5, !insn.addr !242
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !243
  br i1 %6, label %dec_label_pc_1dbe, label %dec_label_pc_1db9, !insn.addr !243

dec_label_pc_1db9:                                ; preds = %dec_label_pc_1cf3
  call void @__stack_chk_fail(), !insn.addr !244
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !244
  br label %dec_label_pc_1dbe, !insn.addr !244

dec_label_pc_1dbe:                                ; preds = %dec_label_pc_1db9, %dec_label_pc_1cf3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !245

; uselistorder directives
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 1, 0, 2, 3 }
}

define i64 @goodB2G() local_unnamed_addr {
dec_label_pc_1dc0:
  %rax.0.reg2mem = alloca i64, !insn.addr !246
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !247
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !248
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !249
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !250
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !250
  %4 = sext i32 %3 to i64, !insn.addr !250
  %5 = sub nsw i64 100, %4, !insn.addr !251
  %6 = icmp ult i64 %5, 2
  br i1 %6, label %dec_label_pc_1ef8, label %dec_label_pc_1e76, !insn.addr !252

dec_label_pc_1e76:                                ; preds = %dec_label_pc_1dc0
  %7 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2074, i64 0, i64 0)), !insn.addr !253
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !254
  br i1 %8, label %dec_label_pc_1ef8, label %dec_label_pc_1e9a, !insn.addr !255

dec_label_pc_1e9a:                                ; preds = %dec_label_pc_1e76
  %9 = sub i32 100, %3, !insn.addr !256
  %10 = add i64 %4, %1, !insn.addr !257
  %11 = inttoptr i64 %10 to i8*, !insn.addr !258
  %12 = call i8* @fgets(i8* %11, i32 %9, %_IO_FILE* nonnull %7), !insn.addr !258
  %13 = icmp eq i8* %12, null, !insn.addr !259
  %14 = icmp eq i1 %13, false, !insn.addr !260
  br i1 %14, label %dec_label_pc_1eec, label %dec_label_pc_1ecc, !insn.addr !260

dec_label_pc_1ecc:                                ; preds = %dec_label_pc_1e9a
  %15 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_2084 to i64*)), !insn.addr !261
  store i8 0, i8* %11, align 1, !insn.addr !262
  br label %dec_label_pc_1eec, !insn.addr !262

dec_label_pc_1eec:                                ; preds = %dec_label_pc_1ecc, %dec_label_pc_1e9a
  %16 = call i32 @fclose(%_IO_FILE* nonnull %7), !insn.addr !263
  br label %dec_label_pc_1ef8, !insn.addr !263

dec_label_pc_1ef8:                                ; preds = %dec_label_pc_1eec, %dec_label_pc_1e76, %dec_label_pc_1dc0
  %17 = call i64 @goodB2GSink(i64 %1), !insn.addr !264
  %18 = call i64 @__readfsqword(i64 40), !insn.addr !265
  %19 = icmp eq i64 %0, %18, !insn.addr !265
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !266
  br i1 %19, label %dec_label_pc_1f1c, label %dec_label_pc_1f17, !insn.addr !266

dec_label_pc_1f17:                                ; preds = %dec_label_pc_1ef8
  call void @__stack_chk_fail(), !insn.addr !267
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !267
  br label %dec_label_pc_1f1c, !insn.addr !267

dec_label_pc_1f1c:                                ; preds = %dec_label_pc_1f17, %dec_label_pc_1ef8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !268

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 5, 6, 7, 1, 8, 9 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 4, 5, 0, 6, 7, 1, 8 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder i64 2, { 3, 4, 0, 1, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_file_snprintf_41_good() local_unnamed_addr {
dec_label_pc_1f1e:
  %0 = call i64 @goodB2G(), !insn.addr !269
  %1 = call i64 @goodG2B(), !insn.addr !270
  ret i64 %1, !insn.addr !271
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1f3d:
  %0 = call i32 @time(i32* null), !insn.addr !272
  call void @srand(i32 %0), !insn.addr !273
  %1 = call i64 @printLine(i64* bitcast ([18 x i8]* @global_var_2096 to i64*)), !insn.addr !274
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_file_snprintf_41_good(), !insn.addr !275
  %3 = call i64 @printLine(i64* bitcast ([16 x i8]* @global_var_20a8 to i64*)), !insn.addr !276
  %4 = call i64 @printLine(i64* bitcast ([17 x i8]* @global_var_20b8 to i64*)), !insn.addr !277
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_file_snprintf_41_bad(), !insn.addr !278
  %6 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_20c9 to i64*)), !insn.addr !279
  ret i64 0, !insn.addr !280

; uselistorder directives
  uselistorder i64 0, { 13, 0, 54, 1, 25, 26, 55, 2, 3, 56, 4, 14, 15, 27, 28, 57, 5, 58, 16, 29, 30, 7, 6, 20, 8, 9, 21, 31, 32, 10, 22, 33, 34, 35, 36, 37, 38, 11, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 17, 18, 59, 60, 19, 12, 61, 23, 24, 53 }
  uselistorder i64 (i64*)* @printLine, { 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1fb8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !281

; uselistorder directives
  uselistorder i32 1, { 22, 43, 24, 44, 25, 45, 26, 46, 27, 47, 28, 48, 29, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 32, 31, 30, 23, 41, 35, 34, 33, 36, 3, 1, 42, 37, 0, 38, 39, 2, 49, 40 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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

declare i128 @__asm_movq.1(i64) local_unnamed_addr

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4404}
!7 = !{i64 4420}
!8 = !{i64 4436}
!9 = !{i64 4452}
!10 = !{i64 4468}
!11 = !{i64 4484}
!12 = !{i64 4500}
!13 = !{i64 4516}
!14 = !{i64 4532}
!15 = !{i64 4548}
!16 = !{i64 4564}
!17 = !{i64 4580}
!18 = !{i64 4596}
!19 = !{i64 4612}
!20 = !{i64 4628}
!21 = !{i64 4644}
!22 = !{i64 4660}
!23 = !{i64 4703}
!24 = !{i64 4709}
!25 = !{i64 4760}
!26 = !{i64 4824}
!27 = !{i64 4836}
!28 = !{i64 4843}
!29 = !{i64 4846}
!30 = !{i64 4857}
!31 = !{i64 4859}
!32 = !{i64 4866}
!33 = !{i64 4871}
!34 = !{i64 4876}
!35 = !{i64 4884}
!36 = !{i64 4888}
!37 = !{i64 4900}
!38 = !{i64 4905}
!39 = !{i64 4921}
!40 = !{i64 4926}
!41 = !{i64 4935}
!42 = !{i64 4942}
!43 = !{i64 4943}
!44 = !{i64 4959}
!45 = !{i64 4964}
!46 = !{i64 4988}
!47 = !{i64 4995}
!48 = !{i64 5014}
!49 = !{i64 5031}
!50 = !{i64 5038}
!51 = !{i64 5078}
!52 = !{i64 5085}
!53 = !{i64 5098}
!54 = !{i64 5103}
!55 = !{i64 5107}
!56 = !{i64 5112}
!57 = !{i64 5117}
!58 = !{i64 5137}
!59 = !{i64 5144}
!60 = !{i64 5183}
!61 = !{i64 5190}
!62 = !{i64 5229}
!63 = !{i64 5236}
!64 = !{i64 5275}
!65 = !{i64 5282}
!66 = !{i64 5297}
!67 = !{i64 5304}
!68 = !{i64 5321}
!69 = !{i64 5328}
!70 = !{i64 5329}
!71 = !{i64 5344}
!72 = !{i64 5362}
!73 = !{i64 5394}
!74 = !{i64 5404}
!75 = !{i64 5413}
!76 = !{i64 5415}
!77 = !{i64 5421}
!78 = !{i64 5434}
!79 = !{i64 5457}
!80 = !{i64 5464}
!81 = !{i64 5479}
!82 = !{i64 5486}
!83 = !{i64 5503}
!84 = !{i64 5510}
!85 = !{i64 5523}
!86 = !{i64 5532}
!87 = !{i64 5552}
!88 = !{i64 5559}
!89 = !{i64 5580}
!90 = !{i64 5589}
!91 = !{i64 5606}
!92 = !{i64 5613}
!93 = !{i64 5614}
!94 = !{i64 5692}
!95 = !{i64 5696}
!96 = !{i64 5652}
!97 = !{i64 5655}
!98 = !{i64 5661}
!99 = !{i64 5678}
!100 = !{i64 5683}
!101 = !{i64 5708}
!102 = !{i64 5715}
!103 = !{i64 5716}
!104 = !{i64 5740}
!105 = !{i64 5838}
!106 = !{i64 5842}
!107 = !{i64 5806}
!108 = !{i64 5811}
!109 = !{i64 5822}
!110 = !{i64 5827}
!111 = !{i64 5829}
!112 = !{i64 5844}
!113 = !{i64 5849}
!114 = !{i64 5856}
!115 = !{i64 5864}
!116 = !{i64 5867}
!117 = !{i64 5870}
!118 = !{i64 5874}
!119 = !{i64 5877}
!120 = !{i64 5880}
!121 = !{i64 5891}
!122 = !{i64 5893}
!123 = !{i64 5895}
!124 = !{i64 5900}
!125 = !{i64 5910}
!126 = !{i64 5918}
!127 = !{i64 5921}
!128 = !{i64 5924}
!129 = !{i64 5928}
!130 = !{i64 5931}
!131 = !{i64 5934}
!132 = !{i64 5945}
!133 = !{i64 5947}
!134 = !{i64 5961}
!135 = !{i64 5970}
!136 = !{i64 5972}
!137 = !{i64 5978}
!138 = !{i64 5979}
!139 = !{i64 6003}
!140 = !{i64 6105}
!141 = !{i64 6109}
!142 = !{i64 6073}
!143 = !{i64 6089}
!144 = !{i64 6094}
!145 = !{i64 6096}
!146 = !{i64 6115}
!147 = !{i64 6127}
!148 = !{i64 6130}
!149 = !{i64 6134}
!150 = !{i64 6139}
!151 = !{i64 6141}
!152 = !{i64 6151}
!153 = !{i64 6159}
!154 = !{i64 6162}
!155 = !{i64 6166}
!156 = !{i64 6171}
!157 = !{i64 6173}
!158 = !{i64 6187}
!159 = !{i64 6196}
!160 = !{i64 6198}
!161 = !{i64 6204}
!162 = !{i64 6219}
!163 = !{i64 6234}
!164 = !{i64 6243}
!165 = !{i64 6263}
!166 = !{i64 6265}
!167 = !{i64 6268}
!168 = !{i64 6279}
!169 = !{i64 6290}
!170 = !{i64 6301}
!171 = !{i64 6312}
!172 = !{i64 6323}
!173 = !{i64 6334}
!174 = !{i64 6345}
!175 = !{i64 6356}
!176 = !{i64 6367}
!177 = !{i64 6378}
!178 = !{i64 6389}
!179 = !{i64 6400}
!180 = !{i64 6411}
!181 = !{i64 6422}
!182 = !{i64 6433}
!183 = !{i64 6444}
!184 = !{i64 6455}
!185 = !{i64 6466}
!186 = !{i64 6467}
!187 = !{i64 6483}
!188 = !{i64 6498}
!189 = !{i64 6622}
!190 = !{i64 6634}
!191 = !{i64 6644}
!192 = !{i64 6653}
!193 = !{i64 6655}
!194 = !{i64 6661}
!195 = !{i64 6662}
!196 = !{i64 6677}
!197 = !{i64 6692}
!198 = !{i64 6799}
!199 = !{i64 6816}
!200 = !{i64 6830}
!201 = !{i64 6838}
!202 = !{i64 6864}
!203 = !{i64 6873}
!204 = !{i64 6878}
!205 = !{i64 6891}
!206 = !{i64 6906}
!207 = !{i64 6920}
!208 = !{i64 6925}
!209 = !{i64 6928}
!210 = !{i64 6940}
!211 = !{i64 6959}
!212 = !{i64 6969}
!213 = !{i64 6984}
!214 = !{i64 6994}
!215 = !{i64 7003}
!216 = !{i64 7005}
!217 = !{i64 7011}
!218 = !{i64 7012}
!219 = !{i64 7028}
!220 = !{i64 7043}
!221 = !{i64 7167}
!222 = !{i64 7179}
!223 = !{i64 7189}
!224 = !{i64 7198}
!225 = !{i64 7200}
!226 = !{i64 7206}
!227 = !{i64 7207}
!228 = !{i64 7219}
!229 = !{i64 7341}
!230 = !{i64 7369}
!231 = !{i64 7372}
!232 = !{i64 7383}
!233 = !{i64 7393}
!234 = !{i64 7402}
!235 = !{i64 7404}
!236 = !{i64 7410}
!237 = !{i64 7411}
!238 = !{i64 7427}
!239 = !{i64 7442}
!240 = !{i64 7576}
!241 = !{i64 7588}
!242 = !{i64 7598}
!243 = !{i64 7607}
!244 = !{i64 7609}
!245 = !{i64 7615}
!246 = !{i64 7616}
!247 = !{i64 7631}
!248 = !{i64 7646}
!249 = !{i64 7753}
!250 = !{i64 7770}
!251 = !{i64 7784}
!252 = !{i64 7792}
!253 = !{i64 7818}
!254 = !{i64 7827}
!255 = !{i64 7832}
!256 = !{i64 7845}
!257 = !{i64 7860}
!258 = !{i64 7874}
!259 = !{i64 7879}
!260 = !{i64 7882}
!261 = !{i64 7894}
!262 = !{i64 7913}
!263 = !{i64 7923}
!264 = !{i64 7938}
!265 = !{i64 7948}
!266 = !{i64 7957}
!267 = !{i64 7959}
!268 = !{i64 7965}
!269 = !{i64 7979}
!270 = !{i64 7989}
!271 = !{i64 7996}
!272 = !{i64 8021}
!273 = !{i64 8028}
!274 = !{i64 8043}
!275 = !{i64 8053}
!276 = !{i64 8068}
!277 = !{i64 8083}
!278 = !{i64 8093}
!279 = !{i64 8108}
!280 = !{i64 8119}
!281 = !{i64 8132}
