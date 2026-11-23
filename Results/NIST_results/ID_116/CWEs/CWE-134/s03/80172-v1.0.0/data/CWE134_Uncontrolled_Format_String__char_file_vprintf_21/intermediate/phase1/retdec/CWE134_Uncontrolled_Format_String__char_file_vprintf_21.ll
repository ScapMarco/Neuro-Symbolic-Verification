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
@global_var_3093 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_30a8 = constant [3 x i8] c"%s\00"
@global_var_503c = external local_unnamed_addr global i64
@global_var_30ab = constant [18 x i8] c"Calling good()...\00"
@global_var_30bd = constant [16 x i8] c"Finished good()\00"
@global_var_30cd = constant [17 x i8] c"Calling bad()...\00"
@global_var_30de = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_3051 = external constant i8*
@global_var_5030 = local_unnamed_addr global i32 0
@2 = internal constant [2 x i8] c"r\00"
@3 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @2, i64 0, i64 0)
@global_var_5034 = local_unnamed_addr global i32 0
@global_var_5038 = local_unnamed_addr global i32 0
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
  %3 = call i32 @__libc_start_main(i64 8744, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !23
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
  uselistorder i32 (i8*, ...)* @printf, { 9, 8, 11, 10, 6, 5, 0, 1, 3, 4, 7, 12, 2, 13 }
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

define i64 @badVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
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
  %22 = load i32, i32* @global_var_5030, align 4, !insn.addr !198
  %23 = icmp eq i32 %22, 0, !insn.addr !199
  br i1 %23, label %dec_label_pc_1a02, label %dec_label_pc_19bc, !insn.addr !200

dec_label_pc_19bc:                                ; preds = %dec_label_pc_19a0
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !201
  %24 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !202
  %25 = inttoptr i64 %arg1 to i8*, !insn.addr !203
  %26 = call i32 @vprintf(i8* %25, i64 %24), !insn.addr !203
  br label %dec_label_pc_1a02, !insn.addr !203

dec_label_pc_1a02:                                ; preds = %dec_label_pc_19bc, %dec_label_pc_19a0
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !204
  %28 = icmp eq i64 %21, %27, !insn.addr !204
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !205
  br i1 %28, label %dec_label_pc_1a1a, label %dec_label_pc_1a15, !insn.addr !205

dec_label_pc_1a15:                                ; preds = %dec_label_pc_1a02
  call void @__stack_chk_fail(), !insn.addr !206
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !206
  br label %dec_label_pc_1a1a, !insn.addr !206

dec_label_pc_1a1a:                                ; preds = %dec_label_pc_1a15, %dec_label_pc_1a02
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !207

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_21_bad() local_unnamed_addr {
dec_label_pc_1a1c:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !208
  %rcx.0.reg2mem = alloca i64, !insn.addr !208
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !209
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !210
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !211
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !212
  %6 = call i32 @strlen(i8* nonnull %5), !insn.addr !212
  %7 = sext i32 %6 to i64, !insn.addr !212
  %8 = sub nsw i64 100, %7, !insn.addr !213
  %9 = icmp ult i64 %8, 2
  br i1 %9, label %dec_label_pc_1b54, label %dec_label_pc_1ad2, !insn.addr !214

dec_label_pc_1ad2:                                ; preds = %dec_label_pc_1a1c
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_3076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !215
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !216
  br i1 %11, label %dec_label_pc_1b54, label %dec_label_pc_1af6, !insn.addr !217

dec_label_pc_1af6:                                ; preds = %dec_label_pc_1ad2
  %12 = sub i32 100, %6, !insn.addr !218
  %13 = add i64 %7, %4, !insn.addr !219
  %14 = inttoptr i64 %13 to i8*, !insn.addr !220
  %15 = call i8* @fgets(i8* %14, i32 %12, %_IO_FILE* nonnull %10), !insn.addr !220
  %16 = icmp eq i8* %15, null, !insn.addr !221
  %17 = icmp eq i1 %16, false, !insn.addr !222
  br i1 %17, label %dec_label_pc_1b48, label %dec_label_pc_1b28, !insn.addr !222

dec_label_pc_1b28:                                ; preds = %dec_label_pc_1af6
  %18 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3084 to i64)), !insn.addr !223
  store i8 0, i8* %14, align 1, !insn.addr !224
  br label %dec_label_pc_1b48, !insn.addr !224

dec_label_pc_1b48:                                ; preds = %dec_label_pc_1b28, %dec_label_pc_1af6
  %19 = call i32 @fclose(%_IO_FILE* nonnull %10), !insn.addr !225
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !225
  br label %dec_label_pc_1b54, !insn.addr !225

dec_label_pc_1b54:                                ; preds = %dec_label_pc_1b48, %dec_label_pc_1ad2, %dec_label_pc_1a1c
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  store i32 1, i32* @global_var_5030, align 4, !insn.addr !226
  %20 = call i64 @badVaSink(i64 %4, i64 %4, i64 %4, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !227
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !228
  %22 = icmp eq i64 %3, %21, !insn.addr !228
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !229
  br i1 %22, label %dec_label_pc_1b91, label %dec_label_pc_1b8c, !insn.addr !229

dec_label_pc_1b8c:                                ; preds = %dec_label_pc_1b54
  call void @__stack_chk_fail(), !insn.addr !230
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !230
  br label %dec_label_pc_1b91, !insn.addr !230

dec_label_pc_1b91:                                ; preds = %dec_label_pc_1b8c, %dec_label_pc_1b54
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !231

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i32* @global_var_5030, { 1, 0 }
}

define i64 @goodB2G1_vasink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1b93:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !232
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
  %11 = trunc i64 %2 to i8, !insn.addr !233
  %12 = icmp eq i8 %11, 0, !insn.addr !233
  br i1 %12, label %dec_label_pc_1bf0, label %dec_label_pc_1bd0, !insn.addr !234

dec_label_pc_1bd0:                                ; preds = %dec_label_pc_1b93
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !235
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !236
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !237
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !238
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !239
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !240
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !241
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !242
  br label %dec_label_pc_1bf0, !insn.addr !242

dec_label_pc_1bf0:                                ; preds = %dec_label_pc_1bd0, %dec_label_pc_1b93
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !243
  %22 = load i32, i32* @global_var_5034, align 4, !insn.addr !244
  %23 = icmp eq i32 %22, 0, !insn.addr !245
  br i1 %23, label %dec_label_pc_1c1d, label %dec_label_pc_1c0c, !insn.addr !246

dec_label_pc_1c0c:                                ; preds = %dec_label_pc_1bf0
  %24 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_3093 to i64)), !insn.addr !247
  br label %dec_label_pc_1c63, !insn.addr !248

dec_label_pc_1c1d:                                ; preds = %dec_label_pc_1bf0
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !249
  %25 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !250
  %26 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_30a8, i64 0, i64 0), i64 %25), !insn.addr !251
  br label %dec_label_pc_1c63, !insn.addr !251

dec_label_pc_1c63:                                ; preds = %dec_label_pc_1c1d, %dec_label_pc_1c0c
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !252
  %28 = icmp eq i64 %21, %27, !insn.addr !252
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !253
  br i1 %28, label %dec_label_pc_1c7b, label %dec_label_pc_1c76, !insn.addr !253

dec_label_pc_1c76:                                ; preds = %dec_label_pc_1c63
  call void @__stack_chk_fail(), !insn.addr !254
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !254
  br label %dec_label_pc_1c7b, !insn.addr !254

dec_label_pc_1c7b:                                ; preds = %dec_label_pc_1c76, %dec_label_pc_1c63
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !255

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1c7d:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !256
  %rcx.0.reg2mem = alloca i64, !insn.addr !256
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !257
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !258
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !259
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !260
  %6 = call i32 @strlen(i8* nonnull %5), !insn.addr !260
  %7 = sext i32 %6 to i64, !insn.addr !260
  %8 = sub nsw i64 100, %7, !insn.addr !261
  %9 = icmp ult i64 %8, 2
  br i1 %9, label %dec_label_pc_1db5, label %dec_label_pc_1d33, !insn.addr !262

dec_label_pc_1d33:                                ; preds = %dec_label_pc_1c7d
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_3076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !263
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !264
  br i1 %11, label %dec_label_pc_1db5, label %dec_label_pc_1d57, !insn.addr !265

dec_label_pc_1d57:                                ; preds = %dec_label_pc_1d33
  %12 = sub i32 100, %6, !insn.addr !266
  %13 = add i64 %7, %4, !insn.addr !267
  %14 = inttoptr i64 %13 to i8*, !insn.addr !268
  %15 = call i8* @fgets(i8* %14, i32 %12, %_IO_FILE* nonnull %10), !insn.addr !268
  %16 = icmp eq i8* %15, null, !insn.addr !269
  %17 = icmp eq i1 %16, false, !insn.addr !270
  br i1 %17, label %dec_label_pc_1da9, label %dec_label_pc_1d89, !insn.addr !270

dec_label_pc_1d89:                                ; preds = %dec_label_pc_1d57
  %18 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3084 to i64)), !insn.addr !271
  store i8 0, i8* %14, align 1, !insn.addr !272
  br label %dec_label_pc_1da9, !insn.addr !272

dec_label_pc_1da9:                                ; preds = %dec_label_pc_1d89, %dec_label_pc_1d57
  %19 = call i32 @fclose(%_IO_FILE* nonnull %10), !insn.addr !273
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !273
  br label %dec_label_pc_1db5, !insn.addr !273

dec_label_pc_1db5:                                ; preds = %dec_label_pc_1da9, %dec_label_pc_1d33, %dec_label_pc_1c7d
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  store i32 0, i32* @global_var_5034, align 4, !insn.addr !274
  %20 = call i64 @goodB2G1_vasink(i64 %4, i64 %4, i64 %4, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !275
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !276
  %22 = icmp eq i64 %3, %21, !insn.addr !276
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !277
  br i1 %22, label %dec_label_pc_1df2, label %dec_label_pc_1ded, !insn.addr !277

dec_label_pc_1ded:                                ; preds = %dec_label_pc_1db5
  call void @__stack_chk_fail(), !insn.addr !278
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !278
  br label %dec_label_pc_1df2, !insn.addr !278

dec_label_pc_1df2:                                ; preds = %dec_label_pc_1ded, %dec_label_pc_1db5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !279

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i32* @global_var_5034, { 1, 0 }
}

define i64 @goodB2G2_vasink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1df4:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !280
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
  %11 = trunc i64 %2 to i8, !insn.addr !281
  %12 = icmp eq i8 %11, 0, !insn.addr !281
  br i1 %12, label %dec_label_pc_1e51, label %dec_label_pc_1e31, !insn.addr !282

dec_label_pc_1e31:                                ; preds = %dec_label_pc_1df4
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !283
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !284
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !285
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !286
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !287
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !288
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !289
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !290
  br label %dec_label_pc_1e51, !insn.addr !290

dec_label_pc_1e51:                                ; preds = %dec_label_pc_1e31, %dec_label_pc_1df4
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !291
  %22 = load i32, i32* @global_var_5038, align 4, !insn.addr !292
  %23 = icmp eq i32 %22, 0, !insn.addr !293
  br i1 %23, label %dec_label_pc_1eb3, label %dec_label_pc_1e6d, !insn.addr !294

dec_label_pc_1e6d:                                ; preds = %dec_label_pc_1e51
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !295
  %24 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !296
  %25 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_30a8, i64 0, i64 0), i64 %24), !insn.addr !297
  br label %dec_label_pc_1eb3, !insn.addr !297

dec_label_pc_1eb3:                                ; preds = %dec_label_pc_1e6d, %dec_label_pc_1e51
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !298
  %27 = icmp eq i64 %21, %26, !insn.addr !298
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !299
  br i1 %27, label %dec_label_pc_1ecb, label %dec_label_pc_1ec6, !insn.addr !299

dec_label_pc_1ec6:                                ; preds = %dec_label_pc_1eb3
  call void @__stack_chk_fail(), !insn.addr !300
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !300
  br label %dec_label_pc_1ecb, !insn.addr !300

dec_label_pc_1ecb:                                ; preds = %dec_label_pc_1ec6, %dec_label_pc_1eb3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !301

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1ecd:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !302
  %rcx.0.reg2mem = alloca i64, !insn.addr !302
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !303
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !304
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !305
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !306
  %6 = call i32 @strlen(i8* nonnull %5), !insn.addr !306
  %7 = sext i32 %6 to i64, !insn.addr !306
  %8 = sub nsw i64 100, %7, !insn.addr !307
  %9 = icmp ult i64 %8, 2
  br i1 %9, label %dec_label_pc_2005, label %dec_label_pc_1f83, !insn.addr !308

dec_label_pc_1f83:                                ; preds = %dec_label_pc_1ecd
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_3076, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !309
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !310
  br i1 %11, label %dec_label_pc_2005, label %dec_label_pc_1fa7, !insn.addr !311

dec_label_pc_1fa7:                                ; preds = %dec_label_pc_1f83
  %12 = sub i32 100, %6, !insn.addr !312
  %13 = add i64 %7, %4, !insn.addr !313
  %14 = inttoptr i64 %13 to i8*, !insn.addr !314
  %15 = call i8* @fgets(i8* %14, i32 %12, %_IO_FILE* nonnull %10), !insn.addr !314
  %16 = icmp eq i8* %15, null, !insn.addr !315
  %17 = icmp eq i1 %16, false, !insn.addr !316
  br i1 %17, label %dec_label_pc_1ff9, label %dec_label_pc_1fd9, !insn.addr !316

dec_label_pc_1fd9:                                ; preds = %dec_label_pc_1fa7
  %18 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3084 to i64)), !insn.addr !317
  store i8 0, i8* %14, align 1, !insn.addr !318
  br label %dec_label_pc_1ff9, !insn.addr !318

dec_label_pc_1ff9:                                ; preds = %dec_label_pc_1fd9, %dec_label_pc_1fa7
  %19 = call i32 @fclose(%_IO_FILE* nonnull %10), !insn.addr !319
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !319
  br label %dec_label_pc_2005, !insn.addr !319

dec_label_pc_2005:                                ; preds = %dec_label_pc_1ff9, %dec_label_pc_1f83, %dec_label_pc_1ecd
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  store i32 1, i32* @global_var_5038, align 4, !insn.addr !320
  %20 = call i64 @goodB2G2_vasink(i64 %4, i64 %4, i64 %4, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !321
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !322
  %22 = icmp eq i64 %3, %21, !insn.addr !322
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !323
  br i1 %22, label %dec_label_pc_2042, label %dec_label_pc_203d, !insn.addr !323

dec_label_pc_203d:                                ; preds = %dec_label_pc_2005
  call void @__stack_chk_fail(), !insn.addr !324
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !324
  br label %dec_label_pc_2042, !insn.addr !324

dec_label_pc_2042:                                ; preds = %dec_label_pc_203d, %dec_label_pc_2005
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !325

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i32* @global_var_5038, { 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 0, 7, 8, 1, 9 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 2, 1, 0, 3 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 2, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
}

define i64 @goodG2BVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2044:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !326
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
  %11 = trunc i64 %2 to i8, !insn.addr !327
  %12 = icmp eq i8 %11, 0, !insn.addr !327
  br i1 %12, label %dec_label_pc_20a1, label %dec_label_pc_2081, !insn.addr !328

dec_label_pc_2081:                                ; preds = %dec_label_pc_2044
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !329
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !330
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !331
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !332
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !333
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !334
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !335
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !336
  br label %dec_label_pc_20a1, !insn.addr !336

dec_label_pc_20a1:                                ; preds = %dec_label_pc_2081, %dec_label_pc_2044
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !337
  %22 = load i32, i32* inttoptr (i64 20540 to i32*), align 4, !insn.addr !338
  %23 = icmp eq i32 %22, 0, !insn.addr !339
  br i1 %23, label %dec_label_pc_2103, label %dec_label_pc_20bd, !insn.addr !340

dec_label_pc_20bd:                                ; preds = %dec_label_pc_20a1
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !341
  %24 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !342
  %25 = inttoptr i64 %arg1 to i8*, !insn.addr !343
  %26 = call i32 @vprintf(i8* %25, i64 %24), !insn.addr !343
  br label %dec_label_pc_2103, !insn.addr !343

dec_label_pc_2103:                                ; preds = %dec_label_pc_20bd, %dec_label_pc_20a1
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !344
  %28 = icmp eq i64 %21, %27, !insn.addr !344
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !345
  br i1 %28, label %dec_label_pc_211b, label %dec_label_pc_2116, !insn.addr !345

dec_label_pc_2116:                                ; preds = %dec_label_pc_2103
  call void @__stack_chk_fail(), !insn.addr !346
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !346
  br label %dec_label_pc_211b, !insn.addr !346

dec_label_pc_211b:                                ; preds = %dec_label_pc_2116, %dec_label_pc_2103
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !347

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (i8*, i64)* @vprintf, { 1, 0, 3, 2, 4 }
  uselistorder i32 0, { 3, 4, 5, 6, 7, 8, 9, 0, 1, 2 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_211d:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !348
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !349
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !350
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !351
  %6 = add i64 %5, 8, !insn.addr !352
  %7 = inttoptr i64 %6 to i64*, !insn.addr !352
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !352
  store i32 1, i32* bitcast (i64* @global_var_503c to i32*), align 8, !insn.addr !353
  %8 = call i64 @goodG2BVaSink(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !354
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !355
  %10 = icmp eq i64 %4, %9, !insn.addr !355
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !356
  br i1 %10, label %dec_label_pc_21fd, label %dec_label_pc_21f8, !insn.addr !356

dec_label_pc_21f8:                                ; preds = %dec_label_pc_211d
  call void @__stack_chk_fail(), !insn.addr !357
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !357
  br label %dec_label_pc_21fd, !insn.addr !357

dec_label_pc_21fd:                                ; preds = %dec_label_pc_21f8, %dec_label_pc_211d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !358

; uselistorder directives
  uselistorder i64 %5, { 2, 1, 0, 3 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 5, 6, 7, 8, 9, 1, 10, 11 }
  uselistorder i64 8, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_21_good() local_unnamed_addr {
dec_label_pc_21ff:
  %0 = call i64 @goodB2G1(), !insn.addr !359
  %1 = call i64 @goodB2G2(), !insn.addr !360
  %2 = call i64 @goodG2B(), !insn.addr !361
  ret i64 %2, !insn.addr !362
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2228:
  %0 = call i32 @time(i32* null), !insn.addr !363
  call void @srand(i32 %0), !insn.addr !364
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_30ab to i64)), !insn.addr !365
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_21_good(), !insn.addr !366
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_30bd to i64)), !insn.addr !367
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30cd to i64)), !insn.addr !368
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_file_vprintf_21_bad(), !insn.addr !369
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30de to i64)), !insn.addr !370
  ret i64 0, !insn.addr !371

; uselistorder directives
  uselistorder i64 0, { 15, 0, 1, 2, 56, 3, 4, 57, 5, 27, 28, 6, 16, 17, 29, 30, 58, 7, 18, 31, 32, 9, 8, 22, 10, 11, 23, 33, 34, 12, 24, 35, 36, 37, 38, 39, 40, 13, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 19, 20, 59, 60, 61, 21, 14, 62, 25, 26, 55 }
  uselistorder i64 (i64)* @printLine, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_22a4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !372

; uselistorder directives
  uselistorder i32 1, { 34, 69, 60, 36, 33, 61, 37, 32, 5, 70, 62, 39, 38, 31, 63, 40, 30, 4, 64, 42, 41, 29, 65, 43, 28, 3, 71, 66, 45, 44, 27, 67, 46, 26, 2, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 49, 48, 47, 35, 58, 52, 51, 50, 53, 7, 1, 59, 54, 0, 55, 56, 6, 68, 57 }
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
!199 = !{i64 6584}
!200 = !{i64 6586}
!201 = !{i64 6588}
!202 = !{i64 6647}
!203 = !{i64 6653}
!204 = !{i64 6666}
!205 = !{i64 6675}
!206 = !{i64 6677}
!207 = !{i64 6683}
!208 = !{i64 6684}
!209 = !{i64 6699}
!210 = !{i64 6714}
!211 = !{i64 6821}
!212 = !{i64 6838}
!213 = !{i64 6852}
!214 = !{i64 6860}
!215 = !{i64 6886}
!216 = !{i64 6895}
!217 = !{i64 6900}
!218 = !{i64 6913}
!219 = !{i64 6928}
!220 = !{i64 6942}
!221 = !{i64 6947}
!222 = !{i64 6950}
!223 = !{i64 6962}
!224 = !{i64 6981}
!225 = !{i64 6991}
!226 = !{i64 6996}
!227 = !{i64 7031}
!228 = !{i64 7041}
!229 = !{i64 7050}
!230 = !{i64 7052}
!231 = !{i64 7058}
!232 = !{i64 7059}
!233 = !{i64 7116}
!234 = !{i64 7118}
!235 = !{i64 7120}
!236 = !{i64 7124}
!237 = !{i64 7128}
!238 = !{i64 7132}
!239 = !{i64 7136}
!240 = !{i64 7140}
!241 = !{i64 7144}
!242 = !{i64 7148}
!243 = !{i64 7152}
!244 = !{i64 7170}
!245 = !{i64 7176}
!246 = !{i64 7178}
!247 = !{i64 7190}
!248 = !{i64 7195}
!249 = !{i64 7197}
!250 = !{i64 7249}
!251 = !{i64 7262}
!252 = !{i64 7275}
!253 = !{i64 7284}
!254 = !{i64 7286}
!255 = !{i64 7292}
!256 = !{i64 7293}
!257 = !{i64 7308}
!258 = !{i64 7323}
!259 = !{i64 7430}
!260 = !{i64 7447}
!261 = !{i64 7461}
!262 = !{i64 7469}
!263 = !{i64 7495}
!264 = !{i64 7504}
!265 = !{i64 7509}
!266 = !{i64 7522}
!267 = !{i64 7537}
!268 = !{i64 7551}
!269 = !{i64 7556}
!270 = !{i64 7559}
!271 = !{i64 7571}
!272 = !{i64 7590}
!273 = !{i64 7600}
!274 = !{i64 7605}
!275 = !{i64 7640}
!276 = !{i64 7650}
!277 = !{i64 7659}
!278 = !{i64 7661}
!279 = !{i64 7667}
!280 = !{i64 7668}
!281 = !{i64 7725}
!282 = !{i64 7727}
!283 = !{i64 7729}
!284 = !{i64 7733}
!285 = !{i64 7737}
!286 = !{i64 7741}
!287 = !{i64 7745}
!288 = !{i64 7749}
!289 = !{i64 7753}
!290 = !{i64 7757}
!291 = !{i64 7761}
!292 = !{i64 7779}
!293 = !{i64 7785}
!294 = !{i64 7787}
!295 = !{i64 7789}
!296 = !{i64 7841}
!297 = !{i64 7854}
!298 = !{i64 7867}
!299 = !{i64 7876}
!300 = !{i64 7878}
!301 = !{i64 7884}
!302 = !{i64 7885}
!303 = !{i64 7900}
!304 = !{i64 7915}
!305 = !{i64 8022}
!306 = !{i64 8039}
!307 = !{i64 8053}
!308 = !{i64 8061}
!309 = !{i64 8087}
!310 = !{i64 8096}
!311 = !{i64 8101}
!312 = !{i64 8114}
!313 = !{i64 8129}
!314 = !{i64 8143}
!315 = !{i64 8148}
!316 = !{i64 8151}
!317 = !{i64 8163}
!318 = !{i64 8182}
!319 = !{i64 8192}
!320 = !{i64 8197}
!321 = !{i64 8232}
!322 = !{i64 8242}
!323 = !{i64 8251}
!324 = !{i64 8253}
!325 = !{i64 8259}
!326 = !{i64 8260}
!327 = !{i64 8317}
!328 = !{i64 8319}
!329 = !{i64 8321}
!330 = !{i64 8325}
!331 = !{i64 8329}
!332 = !{i64 8333}
!333 = !{i64 8337}
!334 = !{i64 8341}
!335 = !{i64 8345}
!336 = !{i64 8349}
!337 = !{i64 8353}
!338 = !{i64 8371}
!339 = !{i64 8377}
!340 = !{i64 8379}
!341 = !{i64 8381}
!342 = !{i64 8440}
!343 = !{i64 8446}
!344 = !{i64 8459}
!345 = !{i64 8468}
!346 = !{i64 8470}
!347 = !{i64 8476}
!348 = !{i64 8477}
!349 = !{i64 8489}
!350 = !{i64 8611}
!351 = !{i64 8639}
!352 = !{i64 8642}
!353 = !{i64 8646}
!354 = !{i64 8675}
!355 = !{i64 8685}
!356 = !{i64 8694}
!357 = !{i64 8696}
!358 = !{i64 8702}
!359 = !{i64 8716}
!360 = !{i64 8726}
!361 = !{i64 8736}
!362 = !{i64 8743}
!363 = !{i64 8768}
!364 = !{i64 8775}
!365 = !{i64 8790}
!366 = !{i64 8800}
!367 = !{i64 8815}
!368 = !{i64 8830}
!369 = !{i64 8840}
!370 = !{i64 8855}
!371 = !{i64 8866}
!372 = !{i64 8880}
