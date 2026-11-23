source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_5018 = global i64 0
@0 = constant [5 x i32] %wide-string
@global_var_3018 = constant [4 x i8] c"%d\0A\00"
@global_var_301c = constant [5 x i8] c"%hd\0A\00"
@global_var_3021 = constant [4 x i8] c"%f\0A\00"
@global_var_3025 = constant [5 x i8] c"%ld\0A\00"
@global_var_302a = constant [5 x i8] c"%zu\0A\00"
@global_var_302f = constant [6 x i8] c"%02x\0A\00"
@global_var_3035 = constant [5 x i8] c"%ls\0A\00"
@global_var_303a = constant [4 x i8] c"%u\0A\00"
@global_var_303e = constant [4 x i8] c"%g\0A\00"
@global_var_3042 = constant [10 x i8] c"%d -- %d\0A\00"
@global_var_304c = constant [5 x i8] c"%02x\00"
@global_var_3054 = constant [5 x i32] %wide-string
@global_var_3076 = constant [14 x i8] c"/tmp/file.txt\00"
@global_var_3084 = constant [15 x i8] c"fgets() failed\00"
@global_var_3093 = constant [3 x i8] c"%s\00"
@global_var_3096 = constant [18 x i8] c"Calling good()...\00"
@global_var_30a8 = constant [16 x i8] c"Finished good()\00"
@global_var_30b8 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30c9 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_3051 = external constant i8*
@2 = internal constant [2 x i8] c"r\00"
@3 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @2, i64 0, i64 0)
@global_var_3004 = constant [5 x i32] %wide-string
@global_var_3074 = constant [2 x i8] c"r\00"

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 20456 to i64*), align 8, !insn.addr !1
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

define void @function_11a0(i32 %seed) local_unnamed_addr {
dec_label_pc_11a0:
  call void @srand(i32 %seed), !insn.addr !13
  ret void, !insn.addr !13
}

define i8* @function_11b0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i32 @function_11c0(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11d0(i32* %timer) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @time(i32* %timer), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11e0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11f0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1200(i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @vprintf(i8* %format, i64 %arg), !insn.addr !19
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
  %3 = call i32 @__libc_start_main(i64 9090, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !23
  %4 = call i64 @__asm_hlt(), !insn.addr !24
  unreachable, !insn.addr !24
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1270:
  ret i64 ptrtoint (i64* @global_var_5018 to i64), !insn.addr !25
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12a0:
  ret i64 0, !insn.addr !26
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !27
  %3 = icmp eq i8 %2, 0, !insn.addr !27
  %4 = icmp eq i1 %3, false, !insn.addr !28
  br i1 %4, label %dec_label_pc_1318, label %dec_label_pc_12ed, !insn.addr !28

dec_label_pc_12ed:                                ; preds = %dec_label_pc_12e0
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !29
  %6 = icmp eq i64 %5, 0, !insn.addr !29
  br i1 %6, label %dec_label_pc_1307, label %dec_label_pc_12fb, !insn.addr !30

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12ed
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !31
  %8 = inttoptr i64 %7 to i64*, !insn.addr !32
  call void @__cxa_finalize(i64* %8), !insn.addr !32
  br label %dec_label_pc_1307, !insn.addr !32

dec_label_pc_1307:                                ; preds = %dec_label_pc_12fb, %dec_label_pc_12ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !33
  store i8 1, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !34
  ret i64 %9, !insn.addr !35

dec_label_pc_1318:                                ; preds = %dec_label_pc_12e0
  ret i64 %1, !insn.addr !36
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1320:
  %0 = call i64 @register_tm_clones(), !insn.addr !37
  ret i64 %0, !insn.addr !37
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1329:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %0 = icmp eq i64 %arg1, 0, !insn.addr !39
  br i1 %0, label %dec_label_pc_134c, label %dec_label_pc_1340, !insn.addr !40

dec_label_pc_1340:                                ; preds = %dec_label_pc_1329
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !41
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
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3004, i64 0, i64 0)), !insn.addr !46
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
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3018, i64 0, i64 0), i64 %0), !insn.addr !49
  %2 = sext i32 %1 to i64, !insn.addr !49
  ret i64 %2, !insn.addr !50
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13af:
  %0 = trunc i64 %arg1 to i16, !insn.addr !51
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_301c, i64 0, i64 0), i16 %0), !insn.addr !51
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
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3021, i64 0, i64 0), double %10), !insn.addr !58
  %12 = sext i32 %11 to i64, !insn.addr !58
  ret i64 %12, !insn.addr !59

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1419:
  %0 = trunc i64 %arg1 to i32, !insn.addr !60
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !60
  %2 = sext i32 %1 to i64, !insn.addr !60
  ret i64 %2, !insn.addr !61
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1447:
  %0 = trunc i64 %arg1 to i32, !insn.addr !62
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !62
  %2 = sext i32 %1 to i64, !insn.addr !62
  ret i64 %2, !insn.addr !63
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1475:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_302a, i64 0, i64 0), i64 %arg1), !insn.addr !64
  %1 = sext i32 %0 to i64, !insn.addr !64
  ret i64 %1, !insn.addr !65
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14a3:
  %0 = trunc i64 %arg1 to i32, !insn.addr !66
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !67
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !68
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
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !73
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
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303a, i64 0, i64 0), i32 %0), !insn.addr !79
  %2 = sext i32 %1 to i64, !insn.addr !79
  ret i64 %2, !insn.addr !80
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1559:
  %0 = trunc i64 %arg1 to i32, !insn.addr !81
  %1 = urem i32 %0, 256, !insn.addr !82
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !83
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
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303e, i64 0, i64 0), double %5), !insn.addr !87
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
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !91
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
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32 %4), !insn.addr !99
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !100
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !95
  br i1 %exitcond, label %dec_label_pc_1642, label %dec_label_pc_160c, !insn.addr !95

dec_label_pc_1642:                                ; preds = %dec_label_pc_160c, %dec_label_pc_15ee
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_3051 to i8*)), !insn.addr !101
  %8 = sext i32 %7 to i64, !insn.addr !101
  ret i64 %8, !insn.addr !102

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 12, 0, 10, 11, 9, 1, 8, 7, 6, 5, 4, 3, 2, 13 }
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
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !107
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
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3054, i64 0, i64 0)), !insn.addr !142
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

define i64 @badVaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1943:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !186
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !187
  %12 = icmp eq i8 %11, 0, !insn.addr !187
  br i1 %12, label %dec_label_pc_19a0, label %dec_label_pc_1980, !insn.addr !188

dec_label_pc_1980:                                ; preds = %dec_label_pc_1943
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !189
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !190
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !191
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !192
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !193
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !194
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !195
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !196
  br label %dec_label_pc_19a0, !insn.addr !196

dec_label_pc_19a0:                                ; preds = %dec_label_pc_1980, %dec_label_pc_1943
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !197
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !198
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !199
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !200
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !200
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !201
  %26 = icmp eq i64 %21, %25, !insn.addr !201
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !202
  br i1 %26, label %dec_label_pc_1a10, label %dec_label_pc_1a0b, !insn.addr !202

dec_label_pc_1a0b:                                ; preds = %dec_label_pc_19a0
  call void @__stack_chk_fail(), !insn.addr !203
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !203
  br label %dec_label_pc_1a10, !insn.addr !203

dec_label_pc_1a10:                                ; preds = %dec_label_pc_1a0b, %dec_label_pc_19a0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !204

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_15_bad() local_unnamed_addr {
dec_label_pc_1a12:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !205
  %rcx.0.reg2mem = alloca i64, !insn.addr !205
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !206
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !207
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !208
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !209
  %6 = call i32 @strlen(i8* nonnull %5), !insn.addr !209
  %7 = sext i32 %6 to i64, !insn.addr !209
  %8 = sub nsw i64 100, %7, !insn.addr !210
  %9 = icmp ult i64 %8, 2
  br i1 %9, label %dec_label_pc_1b4a, label %dec_label_pc_1ac8, !insn.addr !211

dec_label_pc_1ac8:                                ; preds = %dec_label_pc_1a12
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_3076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !212
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !213
  br i1 %11, label %dec_label_pc_1b4a, label %dec_label_pc_1aec, !insn.addr !214

dec_label_pc_1aec:                                ; preds = %dec_label_pc_1ac8
  %12 = sub i32 100, %6, !insn.addr !215
  %13 = add i64 %7, %4, !insn.addr !216
  %14 = inttoptr i64 %13 to i8*, !insn.addr !217
  %15 = call i8* @fgets(i8* %14, i32 %12, %_IO_FILE* nonnull %10), !insn.addr !217
  %16 = icmp eq i8* %15, null, !insn.addr !218
  %17 = icmp eq i1 %16, false, !insn.addr !219
  br i1 %17, label %dec_label_pc_1b3e, label %dec_label_pc_1b1e, !insn.addr !219

dec_label_pc_1b1e:                                ; preds = %dec_label_pc_1aec
  %18 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3084 to i64)), !insn.addr !220
  store i8 0, i8* %14, align 1, !insn.addr !221
  br label %dec_label_pc_1b3e, !insn.addr !221

dec_label_pc_1b3e:                                ; preds = %dec_label_pc_1b1e, %dec_label_pc_1aec
  %19 = call i32 @fclose(%_IO_FILE* nonnull %10), !insn.addr !222
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !222
  br label %dec_label_pc_1b4a, !insn.addr !222

dec_label_pc_1b4a:                                ; preds = %dec_label_pc_1b3e, %dec_label_pc_1ac8, %dec_label_pc_1a12
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = call i64 @badVaSinkB(i64 %4, i64 %4, i64 %4, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !223
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !224
  %22 = icmp eq i64 %3, %21, !insn.addr !224
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !225
  br i1 %22, label %dec_label_pc_1b7f, label %dec_label_pc_1b7a, !insn.addr !225

dec_label_pc_1b7a:                                ; preds = %dec_label_pc_1b4a
  call void @__stack_chk_fail(), !insn.addr !226
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !226
  br label %dec_label_pc_1b7f, !insn.addr !226

dec_label_pc_1b7f:                                ; preds = %dec_label_pc_1b7a, %dec_label_pc_1b4a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !227

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 1, 0 }
}

define i64 @goodB2G1VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1b81:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !228
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !229
  %12 = icmp eq i8 %11, 0, !insn.addr !229
  br i1 %12, label %dec_label_pc_1bde, label %dec_label_pc_1bbe, !insn.addr !230

dec_label_pc_1bbe:                                ; preds = %dec_label_pc_1b81
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !231
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !232
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !233
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !234
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !235
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !236
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !237
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !238
  br label %dec_label_pc_1bde, !insn.addr !238

dec_label_pc_1bde:                                ; preds = %dec_label_pc_1bbe, %dec_label_pc_1b81
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !239
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !240
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !241
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3093, i64 0, i64 0), i64 %22), !insn.addr !242
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !243
  %25 = icmp eq i64 %21, %24, !insn.addr !243
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !244
  br i1 %25, label %dec_label_pc_1c4e, label %dec_label_pc_1c49, !insn.addr !244

dec_label_pc_1c49:                                ; preds = %dec_label_pc_1bde
  call void @__stack_chk_fail(), !insn.addr !245
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !245
  br label %dec_label_pc_1c4e, !insn.addr !245

dec_label_pc_1c4e:                                ; preds = %dec_label_pc_1c49, %dec_label_pc_1bde
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !246

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1c50:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !247
  %rcx.0.reg2mem = alloca i64, !insn.addr !247
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !248
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !249
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !250
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !251
  %6 = call i32 @strlen(i8* nonnull %5), !insn.addr !251
  %7 = sext i32 %6 to i64, !insn.addr !251
  %8 = sub nsw i64 100, %7, !insn.addr !252
  %9 = icmp ult i64 %8, 2
  br i1 %9, label %dec_label_pc_1d88, label %dec_label_pc_1d06, !insn.addr !253

dec_label_pc_1d06:                                ; preds = %dec_label_pc_1c50
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_3076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !254
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !255
  br i1 %11, label %dec_label_pc_1d88, label %dec_label_pc_1d2a, !insn.addr !256

dec_label_pc_1d2a:                                ; preds = %dec_label_pc_1d06
  %12 = sub i32 100, %6, !insn.addr !257
  %13 = add i64 %7, %4, !insn.addr !258
  %14 = inttoptr i64 %13 to i8*, !insn.addr !259
  %15 = call i8* @fgets(i8* %14, i32 %12, %_IO_FILE* nonnull %10), !insn.addr !259
  %16 = icmp eq i8* %15, null, !insn.addr !260
  %17 = icmp eq i1 %16, false, !insn.addr !261
  br i1 %17, label %dec_label_pc_1d7c, label %dec_label_pc_1d5c, !insn.addr !261

dec_label_pc_1d5c:                                ; preds = %dec_label_pc_1d2a
  %18 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3084 to i64)), !insn.addr !262
  store i8 0, i8* %14, align 1, !insn.addr !263
  br label %dec_label_pc_1d7c, !insn.addr !263

dec_label_pc_1d7c:                                ; preds = %dec_label_pc_1d5c, %dec_label_pc_1d2a
  %19 = call i32 @fclose(%_IO_FILE* nonnull %10), !insn.addr !264
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !264
  br label %dec_label_pc_1d88, !insn.addr !264

dec_label_pc_1d88:                                ; preds = %dec_label_pc_1d7c, %dec_label_pc_1d06, %dec_label_pc_1c50
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = call i64 @goodB2G1VaSinkG(i64 %4, i64 %4, i64 %4, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !265
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !266
  %22 = icmp eq i64 %3, %21, !insn.addr !266
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !267
  br i1 %22, label %dec_label_pc_1dbd, label %dec_label_pc_1db8, !insn.addr !267

dec_label_pc_1db8:                                ; preds = %dec_label_pc_1d88
  call void @__stack_chk_fail(), !insn.addr !268
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !268
  br label %dec_label_pc_1dbd, !insn.addr !268

dec_label_pc_1dbd:                                ; preds = %dec_label_pc_1db8, %dec_label_pc_1d88
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !269

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 1, 0 }
}

define i64 @goodB2G2VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1dbf:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !270
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !271
  %12 = icmp eq i8 %11, 0, !insn.addr !271
  br i1 %12, label %dec_label_pc_1e1c, label %dec_label_pc_1dfc, !insn.addr !272

dec_label_pc_1dfc:                                ; preds = %dec_label_pc_1dbf
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !273
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !274
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !275
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !276
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !277
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !278
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !279
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !280
  br label %dec_label_pc_1e1c, !insn.addr !280

dec_label_pc_1e1c:                                ; preds = %dec_label_pc_1dfc, %dec_label_pc_1dbf
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !281
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !282
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !283
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3093, i64 0, i64 0), i64 %22), !insn.addr !284
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !285
  %25 = icmp eq i64 %21, %24, !insn.addr !285
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !286
  br i1 %25, label %dec_label_pc_1e8c, label %dec_label_pc_1e87, !insn.addr !286

dec_label_pc_1e87:                                ; preds = %dec_label_pc_1e1c
  call void @__stack_chk_fail(), !insn.addr !287
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !287
  br label %dec_label_pc_1e8c, !insn.addr !287

dec_label_pc_1e8c:                                ; preds = %dec_label_pc_1e87, %dec_label_pc_1e1c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !288

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1e8e:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !289
  %rcx.0.reg2mem = alloca i64, !insn.addr !289
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !290
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !291
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !292
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !293
  %6 = call i32 @strlen(i8* nonnull %5), !insn.addr !293
  %7 = sext i32 %6 to i64, !insn.addr !293
  %8 = sub nsw i64 100, %7, !insn.addr !294
  %9 = icmp ult i64 %8, 2
  br i1 %9, label %dec_label_pc_1fc6, label %dec_label_pc_1f44, !insn.addr !295

dec_label_pc_1f44:                                ; preds = %dec_label_pc_1e8e
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_3076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !296
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !297
  br i1 %11, label %dec_label_pc_1fc6, label %dec_label_pc_1f68, !insn.addr !298

dec_label_pc_1f68:                                ; preds = %dec_label_pc_1f44
  %12 = sub i32 100, %6, !insn.addr !299
  %13 = add i64 %7, %4, !insn.addr !300
  %14 = inttoptr i64 %13 to i8*, !insn.addr !301
  %15 = call i8* @fgets(i8* %14, i32 %12, %_IO_FILE* nonnull %10), !insn.addr !301
  %16 = icmp eq i8* %15, null, !insn.addr !302
  %17 = icmp eq i1 %16, false, !insn.addr !303
  br i1 %17, label %dec_label_pc_1fba, label %dec_label_pc_1f9a, !insn.addr !303

dec_label_pc_1f9a:                                ; preds = %dec_label_pc_1f68
  %18 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3084 to i64)), !insn.addr !304
  store i8 0, i8* %14, align 1, !insn.addr !305
  br label %dec_label_pc_1fba, !insn.addr !305

dec_label_pc_1fba:                                ; preds = %dec_label_pc_1f9a, %dec_label_pc_1f68
  %19 = call i32 @fclose(%_IO_FILE* nonnull %10), !insn.addr !306
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !306
  br label %dec_label_pc_1fc6, !insn.addr !306

dec_label_pc_1fc6:                                ; preds = %dec_label_pc_1fba, %dec_label_pc_1f44, %dec_label_pc_1e8e
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = call i64 @goodB2G2VaSinkG(i64 %4, i64 %4, i64 %4, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !307
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !308
  %22 = icmp eq i64 %3, %21, !insn.addr !308
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !309
  br i1 %22, label %dec_label_pc_1ffb, label %dec_label_pc_1ff6, !insn.addr !309

dec_label_pc_1ff6:                                ; preds = %dec_label_pc_1fc6
  call void @__stack_chk_fail(), !insn.addr !310
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !310
  br label %dec_label_pc_1ffb, !insn.addr !310

dec_label_pc_1ffb:                                ; preds = %dec_label_pc_1ff6, %dec_label_pc_1fc6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !311

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 0, 7, 8, 1, 9 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 0, 2, 1, 3 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
}

define i64 @goodG2B1VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1ffd:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !312
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !313
  %12 = icmp eq i8 %11, 0, !insn.addr !313
  br i1 %12, label %dec_label_pc_205a, label %dec_label_pc_203a, !insn.addr !314

dec_label_pc_203a:                                ; preds = %dec_label_pc_1ffd
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !315
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !316
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !317
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !318
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !319
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !320
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !321
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !322
  br label %dec_label_pc_205a, !insn.addr !322

dec_label_pc_205a:                                ; preds = %dec_label_pc_203a, %dec_label_pc_1ffd
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !323
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !324
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !325
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !326
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !326
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !327
  %26 = icmp eq i64 %21, %25, !insn.addr !327
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !328
  br i1 %26, label %dec_label_pc_20ca, label %dec_label_pc_20c5, !insn.addr !328

dec_label_pc_20c5:                                ; preds = %dec_label_pc_205a
  call void @__stack_chk_fail(), !insn.addr !329
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !329
  br label %dec_label_pc_20ca, !insn.addr !329

dec_label_pc_20ca:                                ; preds = %dec_label_pc_20c5, %dec_label_pc_205a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !330

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_20cc:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !331
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !332
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !333
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !334
  %6 = add i64 %5, 8, !insn.addr !335
  %7 = inttoptr i64 %6 to i64*, !insn.addr !335
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !335
  %8 = call i64 @goodG2B1VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !336
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !337
  %10 = icmp eq i64 %4, %9, !insn.addr !337
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !338
  br i1 %10, label %dec_label_pc_21a4, label %dec_label_pc_219f, !insn.addr !338

dec_label_pc_219f:                                ; preds = %dec_label_pc_20cc
  call void @__stack_chk_fail(), !insn.addr !339
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !339
  br label %dec_label_pc_21a4, !insn.addr !339

dec_label_pc_21a4:                                ; preds = %dec_label_pc_219f, %dec_label_pc_20cc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !340

; uselistorder directives
  uselistorder i64 %5, { 2, 1, 0, 3 }
  uselistorder i64* %0, { 2, 1, 0 }
}

define i64 @goodG2B2VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_21a6:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !341
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !342
  %12 = icmp eq i8 %11, 0, !insn.addr !342
  br i1 %12, label %dec_label_pc_2203, label %dec_label_pc_21e3, !insn.addr !343

dec_label_pc_21e3:                                ; preds = %dec_label_pc_21a6
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !344
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !345
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !346
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !347
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !348
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !349
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !350
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !351
  br label %dec_label_pc_2203, !insn.addr !351

dec_label_pc_2203:                                ; preds = %dec_label_pc_21e3, %dec_label_pc_21a6
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !352
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !353
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !354
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !355
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !355
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !356
  %26 = icmp eq i64 %21, %25, !insn.addr !356
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !357
  br i1 %26, label %dec_label_pc_2273, label %dec_label_pc_226e, !insn.addr !357

dec_label_pc_226e:                                ; preds = %dec_label_pc_2203
  call void @__stack_chk_fail(), !insn.addr !358
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !358
  br label %dec_label_pc_2273, !insn.addr !358

dec_label_pc_2273:                                ; preds = %dec_label_pc_226e, %dec_label_pc_2203
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !359

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (i8*, i64)* @vprintf, { 1, 0, 4, 2, 3, 5 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_2275:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !360
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !361
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !362
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !363
  %6 = add i64 %5, 8, !insn.addr !364
  %7 = inttoptr i64 %6 to i64*, !insn.addr !364
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !364
  %8 = call i64 @goodG2B2VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !365
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !366
  %10 = icmp eq i64 %4, %9, !insn.addr !366
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !367
  br i1 %10, label %dec_label_pc_234d, label %dec_label_pc_2348, !insn.addr !367

dec_label_pc_2348:                                ; preds = %dec_label_pc_2275
  call void @__stack_chk_fail(), !insn.addr !368
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !368
  br label %dec_label_pc_234d, !insn.addr !368

dec_label_pc_234d:                                ; preds = %dec_label_pc_2348, %dec_label_pc_2275
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !369

; uselistorder directives
  uselistorder i64 %5, { 2, 1, 0, 3 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 1, 12, 13 }
  uselistorder i64 8, { 1, 2, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_15_good() local_unnamed_addr {
dec_label_pc_234f:
  %0 = call i64 @goodG2B1(), !insn.addr !370
  %1 = call i64 @goodG2B2(), !insn.addr !371
  %2 = call i64 @goodB2G1(), !insn.addr !372
  %3 = call i64 @goodB2G2(), !insn.addr !373
  ret i64 %3, !insn.addr !374
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2382:
  %0 = call i32 @time(i32* null), !insn.addr !375
  call void @srand(i32 %0), !insn.addr !376
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3096 to i64)), !insn.addr !377
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_15_good(), !insn.addr !378
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_30a8 to i64)), !insn.addr !379
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30b8 to i64)), !insn.addr !380
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_15_bad(), !insn.addr !381
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30c9 to i64)), !insn.addr !382
  ret i64 0, !insn.addr !383

; uselistorder directives
  uselistorder i64 0, { 17, 0, 1, 2, 3, 4, 58, 5, 6, 59, 7, 29, 30, 8, 18, 19, 31, 32, 60, 9, 20, 33, 34, 11, 10, 24, 12, 13, 25, 35, 36, 14, 26, 37, 38, 39, 40, 41, 42, 15, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 21, 22, 61, 62, 63, 23, 16, 64, 27, 28, 57 }
  uselistorder i64 (i64)* @printLine, { 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2400:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !384

; uselistorder directives
  uselistorder i32 1, { 37, 65, 39, 36, 66, 40, 35, 6, 67, 41, 34, 68, 42, 33, 5, 69, 44, 43, 32, 70, 45, 31, 4, 71, 47, 46, 30, 72, 48, 29, 3, 73, 50, 49, 28, 74, 51, 27, 2, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 54, 53, 52, 38, 63, 57, 56, 55, 58, 8, 1, 64, 59, 0, 60, 61, 7, 75, 62 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @vprintf(i8*, i64) local_unnamed_addr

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

declare i64 @__asm_movaps(i128) local_unnamed_addr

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
!187 = !{i64 6524}
!188 = !{i64 6526}
!189 = !{i64 6528}
!190 = !{i64 6532}
!191 = !{i64 6536}
!192 = !{i64 6540}
!193 = !{i64 6544}
!194 = !{i64 6548}
!195 = !{i64 6552}
!196 = !{i64 6556}
!197 = !{i64 6560}
!198 = !{i64 6578}
!199 = !{i64 6637}
!200 = !{i64 6643}
!201 = !{i64 6656}
!202 = !{i64 6665}
!203 = !{i64 6667}
!204 = !{i64 6673}
!205 = !{i64 6674}
!206 = !{i64 6689}
!207 = !{i64 6704}
!208 = !{i64 6811}
!209 = !{i64 6828}
!210 = !{i64 6842}
!211 = !{i64 6850}
!212 = !{i64 6876}
!213 = !{i64 6885}
!214 = !{i64 6890}
!215 = !{i64 6903}
!216 = !{i64 6918}
!217 = !{i64 6932}
!218 = !{i64 6937}
!219 = !{i64 6940}
!220 = !{i64 6952}
!221 = !{i64 6971}
!222 = !{i64 6981}
!223 = !{i64 7012}
!224 = !{i64 7023}
!225 = !{i64 7032}
!226 = !{i64 7034}
!227 = !{i64 7040}
!228 = !{i64 7041}
!229 = !{i64 7098}
!230 = !{i64 7100}
!231 = !{i64 7102}
!232 = !{i64 7106}
!233 = !{i64 7110}
!234 = !{i64 7114}
!235 = !{i64 7118}
!236 = !{i64 7122}
!237 = !{i64 7126}
!238 = !{i64 7130}
!239 = !{i64 7134}
!240 = !{i64 7152}
!241 = !{i64 7204}
!242 = !{i64 7217}
!243 = !{i64 7230}
!244 = !{i64 7239}
!245 = !{i64 7241}
!246 = !{i64 7247}
!247 = !{i64 7248}
!248 = !{i64 7263}
!249 = !{i64 7278}
!250 = !{i64 7385}
!251 = !{i64 7402}
!252 = !{i64 7416}
!253 = !{i64 7424}
!254 = !{i64 7450}
!255 = !{i64 7459}
!256 = !{i64 7464}
!257 = !{i64 7477}
!258 = !{i64 7492}
!259 = !{i64 7506}
!260 = !{i64 7511}
!261 = !{i64 7514}
!262 = !{i64 7526}
!263 = !{i64 7545}
!264 = !{i64 7555}
!265 = !{i64 7586}
!266 = !{i64 7597}
!267 = !{i64 7606}
!268 = !{i64 7608}
!269 = !{i64 7614}
!270 = !{i64 7615}
!271 = !{i64 7672}
!272 = !{i64 7674}
!273 = !{i64 7676}
!274 = !{i64 7680}
!275 = !{i64 7684}
!276 = !{i64 7688}
!277 = !{i64 7692}
!278 = !{i64 7696}
!279 = !{i64 7700}
!280 = !{i64 7704}
!281 = !{i64 7708}
!282 = !{i64 7726}
!283 = !{i64 7778}
!284 = !{i64 7791}
!285 = !{i64 7804}
!286 = !{i64 7813}
!287 = !{i64 7815}
!288 = !{i64 7821}
!289 = !{i64 7822}
!290 = !{i64 7837}
!291 = !{i64 7852}
!292 = !{i64 7959}
!293 = !{i64 7976}
!294 = !{i64 7990}
!295 = !{i64 7998}
!296 = !{i64 8024}
!297 = !{i64 8033}
!298 = !{i64 8038}
!299 = !{i64 8051}
!300 = !{i64 8066}
!301 = !{i64 8080}
!302 = !{i64 8085}
!303 = !{i64 8088}
!304 = !{i64 8100}
!305 = !{i64 8119}
!306 = !{i64 8129}
!307 = !{i64 8160}
!308 = !{i64 8171}
!309 = !{i64 8180}
!310 = !{i64 8182}
!311 = !{i64 8188}
!312 = !{i64 8189}
!313 = !{i64 8246}
!314 = !{i64 8248}
!315 = !{i64 8250}
!316 = !{i64 8254}
!317 = !{i64 8258}
!318 = !{i64 8262}
!319 = !{i64 8266}
!320 = !{i64 8270}
!321 = !{i64 8274}
!322 = !{i64 8278}
!323 = !{i64 8282}
!324 = !{i64 8300}
!325 = !{i64 8359}
!326 = !{i64 8365}
!327 = !{i64 8378}
!328 = !{i64 8387}
!329 = !{i64 8389}
!330 = !{i64 8395}
!331 = !{i64 8396}
!332 = !{i64 8408}
!333 = !{i64 8530}
!334 = !{i64 8558}
!335 = !{i64 8561}
!336 = !{i64 8585}
!337 = !{i64 8596}
!338 = !{i64 8605}
!339 = !{i64 8607}
!340 = !{i64 8613}
!341 = !{i64 8614}
!342 = !{i64 8671}
!343 = !{i64 8673}
!344 = !{i64 8675}
!345 = !{i64 8679}
!346 = !{i64 8683}
!347 = !{i64 8687}
!348 = !{i64 8691}
!349 = !{i64 8695}
!350 = !{i64 8699}
!351 = !{i64 8703}
!352 = !{i64 8707}
!353 = !{i64 8725}
!354 = !{i64 8784}
!355 = !{i64 8790}
!356 = !{i64 8803}
!357 = !{i64 8812}
!358 = !{i64 8814}
!359 = !{i64 8820}
!360 = !{i64 8821}
!361 = !{i64 8833}
!362 = !{i64 8955}
!363 = !{i64 8983}
!364 = !{i64 8986}
!365 = !{i64 9010}
!366 = !{i64 9021}
!367 = !{i64 9030}
!368 = !{i64 9032}
!369 = !{i64 9038}
!370 = !{i64 9052}
!371 = !{i64 9062}
!372 = !{i64 9072}
!373 = !{i64 9082}
!374 = !{i64 9089}
!375 = !{i64 9114}
!376 = !{i64 9121}
!377 = !{i64 9136}
!378 = !{i64 9146}
!379 = !{i64 9161}
!380 = !{i64 9176}
!381 = !{i64 9186}
!382 = !{i64 9201}
!383 = !{i64 9212}
!384 = !{i64 9228}
