source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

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
@global_var_2074 = constant [15 x i8] c"fgets() failed\00"
@global_var_2083 = constant [18 x i8] c"Calling good()...\00"
@global_var_2095 = constant [16 x i8] c"Finished good()\00"
@global_var_20a5 = constant [17 x i8] c"Calling bad()...\00"
@global_var_20b6 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_2051 = external constant i8*
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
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

define void @function_1100(i64* %d) local_unnamed_addr {
dec_label_pc_1100:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1120(i32 %wc) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1160(i32 %seed) local_unnamed_addr {
dec_label_pc_1160:
  call void @srand(i32 %seed), !insn.addr !12
  ret void, !insn.addr !12
}

define i8* @function_1170(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i32 @function_1180(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1190(i32* %timer) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @time(i32* %timer), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11a0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11b0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11c0() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @rand(), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i16** @function_11d0() local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !19
  ret i16** %0, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 7324, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 16408, !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !24
  %3 = icmp eq i8 %2, 0, !insn.addr !24
  %4 = icmp eq i1 %3, false, !insn.addr !25
  br i1 %4, label %dec_label_pc_12b8, label %dec_label_pc_128d, !insn.addr !25

dec_label_pc_128d:                                ; preds = %dec_label_pc_1280
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !26
  br i1 %6, label %dec_label_pc_12a7, label %dec_label_pc_129b, !insn.addr !27

dec_label_pc_129b:                                ; preds = %dec_label_pc_128d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !28
  %8 = inttoptr i64 %7 to i64*, !insn.addr !29
  call void @__cxa_finalize(i64* %8), !insn.addr !29
  br label %dec_label_pc_12a7, !insn.addr !29

dec_label_pc_12a7:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !30
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %0 = icmp eq i64 %arg1, 0, !insn.addr !36
  br i1 %0, label %dec_label_pc_12ec, label %dec_label_pc_12e0, !insn.addr !37

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12c9
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %2 = call i32 @puts(i8* %1), !insn.addr !38
  %3 = sext i32 %2 to i64, !insn.addr !38
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_12ec, !insn.addr !38

dec_label_pc_12ec:                                ; preds = %dec_label_pc_12e0, %dec_label_pc_12c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ef:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %0 = icmp eq i64 %arg1, 0, !insn.addr !41
  br i1 %0, label %dec_label_pc_1321, label %dec_label_pc_1306, !insn.addr !42

dec_label_pc_1306:                                ; preds = %dec_label_pc_12ef
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !43
  %2 = sext i32 %1 to i64, !insn.addr !43
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_1321, !insn.addr !43

dec_label_pc_1321:                                ; preds = %dec_label_pc_1306, %dec_label_pc_12ef
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1324:
  %0 = and i64 %arg1, 4294967295, !insn.addr !45
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2018, i64 0, i64 0), i64 %0), !insn.addr !46
  %2 = sext i32 %1 to i64, !insn.addr !46
  ret i64 %2, !insn.addr !47
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_134f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !48
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201c, i64 0, i64 0), i16 %0), !insn.addr !48
  %2 = sext i32 %1 to i64, !insn.addr !48
  ret i64 %2, !insn.addr !49
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_137e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !50
  %4 = trunc i64 %3 to i32, !insn.addr !50
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !51
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !52
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !53
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !54
  %9 = trunc i128 %8 to i64, !insn.addr !55
  %10 = bitcast i64 %9 to double, !insn.addr !55
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2021, i64 0, i64 0), double %10), !insn.addr !55
  %12 = sext i32 %11 to i64, !insn.addr !55
  ret i64 %12, !insn.addr !56

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13b9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !57
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !57
  %2 = sext i32 %1 to i64, !insn.addr !57
  ret i64 %2, !insn.addr !58
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13e7:
  %0 = trunc i64 %arg1 to i32, !insn.addr !59
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !59
  %2 = sext i32 %1 to i64, !insn.addr !59
  ret i64 %2, !insn.addr !60
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1415:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i64 %arg1), !insn.addr !61
  %1 = sext i32 %0 to i64, !insn.addr !61
  ret i64 %1, !insn.addr !62
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1443:
  %0 = trunc i64 %arg1 to i32, !insn.addr !63
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !64
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !65
  %3 = sext i32 %2 to i64, !insn.addr !65
  ret i64 %3, !insn.addr !66
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1471:
  %rax.0.reg2mem = alloca i64, !insn.addr !67
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !69
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !69
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !70
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !71
  %4 = icmp eq i64 %0, %3, !insn.addr !71
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !72
  br i1 %4, label %dec_label_pc_14cc, label %dec_label_pc_14c7, !insn.addr !72

dec_label_pc_14c7:                                ; preds = %dec_label_pc_1471
  call void @__stack_chk_fail(), !insn.addr !73
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !73
  br label %dec_label_pc_14cc, !insn.addr !73

dec_label_pc_14cc:                                ; preds = %dec_label_pc_14c7, %dec_label_pc_1471
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !74
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14ce:
  %0 = trunc i64 %arg1 to i32, !insn.addr !75
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203a, i64 0, i64 0), i32 %0), !insn.addr !76
  %2 = sext i32 %1 to i64, !insn.addr !76
  ret i64 %2, !insn.addr !77
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14f9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !78
  %1 = urem i32 %0, 256, !insn.addr !79
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !80
  %3 = sext i32 %2 to i64, !insn.addr !80
  ret i64 %3, !insn.addr !81
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1527:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !82
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !83
  %4 = trunc i128 %3 to i64, !insn.addr !84
  %5 = bitcast i64 %4 to double, !insn.addr !84
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203e, i64 0, i64 0), double %5), !insn.addr !84
  %7 = sext i32 %6 to i64, !insn.addr !84
  ret i64 %7, !insn.addr !85
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1558:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !86
  %3 = inttoptr i64 %2 to i32*, !insn.addr !86
  %4 = load i32, i32* %3, align 4, !insn.addr !86
  %5 = zext i32 %4 to i64, !insn.addr !86
  %6 = and i64 %1, 4294967295, !insn.addr !87
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !88
  %8 = sext i32 %7 to i64, !insn.addr !88
  ret i64 %8, !insn.addr !89
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_158e:
  %storemerge1.reg2mem = alloca i64, !insn.addr !90
  %0 = icmp eq i64 %arg2, 0, !insn.addr !91
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !92
  br i1 %0, label %dec_label_pc_15e2, label %dec_label_pc_15ac, !insn.addr !92

dec_label_pc_15ac:                                ; preds = %dec_label_pc_158e, %dec_label_pc_15ac
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !93
  %2 = inttoptr i64 %1 to i8*, !insn.addr !94
  %3 = load i8, i8* %2, align 1, !insn.addr !94
  %4 = zext i8 %3 to i32, !insn.addr !95
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32 %4), !insn.addr !96
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !97
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !92
  br i1 %exitcond, label %dec_label_pc_15e2, label %dec_label_pc_15ac, !insn.addr !92

dec_label_pc_15e2:                                ; preds = %dec_label_pc_15ac, %dec_label_pc_158e
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_2051 to i8*)), !insn.addr !98
  %8 = sext i32 %7 to i64, !insn.addr !98
  ret i64 %8, !insn.addr !99

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_15ac, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_15f4:
  %rax.0.reg2mem = alloca i64, !insn.addr !100
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !100
  %storemerge2.reg2mem = alloca i64, !insn.addr !100
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !101
  %1 = icmp ne i64 %arg2, 0, !insn.addr !102
  %2 = icmp eq i1 %1, false, !insn.addr !103
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !103
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !103
  br i1 %2, label %dec_label_pc_16e1, label %dec_label_pc_1674, !insn.addr !103

dec_label_pc_1625:                                ; preds = %dec_label_pc_16a7
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !104
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !105
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !106
  %6 = trunc i32 %4 to i8, !insn.addr !107
  %7 = inttoptr i64 %5 to i8*, !insn.addr !107
  store i8 %6, i8* %7, align 1, !insn.addr !107
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !108
  %9 = icmp ult i64 %8, %arg2, !insn.addr !102
  %10 = icmp eq i1 %9, false, !insn.addr !103
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !103
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !103
  br i1 %10, label %dec_label_pc_16e1, label %dec_label_pc_1674, !insn.addr !103

dec_label_pc_1674:                                ; preds = %dec_label_pc_15f4, %dec_label_pc_1625
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !109
  %12 = load i16*, i16** %11, align 8, !insn.addr !110
  %13 = ptrtoint i16* %12 to i64, !insn.addr !110
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !111
  %15 = add i64 %14, %arg3, !insn.addr !112
  %16 = inttoptr i64 %15 to i8*, !insn.addr !113
  %17 = load i8, i8* %16, align 1, !insn.addr !113
  %18 = sext i8 %17 to i64, !insn.addr !114
  %19 = mul i64 %18, 2, !insn.addr !115
  %20 = add i64 %19, %13, !insn.addr !116
  %21 = inttoptr i64 %20 to i16*, !insn.addr !117
  %22 = load i16, i16* %21, align 2, !insn.addr !117
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !118
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !119
  br i1 %24, label %dec_label_pc_16e1, label %dec_label_pc_16a7, !insn.addr !119

dec_label_pc_16a7:                                ; preds = %dec_label_pc_1674
  %25 = call i16** @__ctype_b_loc(), !insn.addr !120
  %26 = load i16*, i16** %25, align 8, !insn.addr !121
  %27 = ptrtoint i16* %26 to i64, !insn.addr !121
  %28 = or i64 %14, 1, !insn.addr !122
  %29 = add i64 %28, %arg3, !insn.addr !123
  %30 = inttoptr i64 %29 to i8*, !insn.addr !124
  %31 = load i8, i8* %30, align 1, !insn.addr !124
  %32 = sext i8 %31 to i64, !insn.addr !125
  %33 = mul i64 %32, 2, !insn.addr !126
  %34 = add i64 %33, %27, !insn.addr !127
  %35 = inttoptr i64 %34 to i16*, !insn.addr !128
  %36 = load i16, i16* %35, align 2, !insn.addr !128
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !129
  %39 = icmp eq i1 %38, false, !insn.addr !130
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !130
  br i1 %39, label %dec_label_pc_1625, label %dec_label_pc_16e1, !insn.addr !130

dec_label_pc_16e1:                                ; preds = %dec_label_pc_1625, %dec_label_pc_1674, %dec_label_pc_16a7, %dec_label_pc_15f4
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !131
  %41 = icmp eq i64 %0, %40, !insn.addr !131
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !132
  br i1 %41, label %dec_label_pc_16f9, label %dec_label_pc_16f4, !insn.addr !132

dec_label_pc_16f4:                                ; preds = %dec_label_pc_16e1
  call void @__stack_chk_fail(), !insn.addr !133
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !133
  br label %dec_label_pc_16f9, !insn.addr !133

dec_label_pc_16f9:                                ; preds = %dec_label_pc_16f4, %dec_label_pc_16e1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !134

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_16e1, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1674, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_16fb:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !135
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !135
  %storemerge2.reg2mem = alloca i64, !insn.addr !135
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !136
  %3 = icmp ne i64 %arg2, 0, !insn.addr !137
  %4 = icmp eq i1 %3, false, !insn.addr !138
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !138
  br i1 %4, label %dec_label_pc_17c3, label %dec_label_pc_177f.lr.ph, !insn.addr !138

dec_label_pc_177f.lr.ph:                          ; preds = %dec_label_pc_16fb
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_177f

dec_label_pc_172c:                                ; preds = %dec_label_pc_179f
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2054, i64 0, i64 0)), !insn.addr !139
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !140
  %8 = inttoptr i64 %7 to i8*, !insn.addr !141
  store i8 %5, i8* %8, align 1, !insn.addr !141
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !142
  %10 = icmp ult i64 %9, %arg2, !insn.addr !137
  %11 = icmp eq i1 %10, false, !insn.addr !138
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !138
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !138
  br i1 %11, label %dec_label_pc_17c3, label %dec_label_pc_177f, !insn.addr !138

dec_label_pc_177f:                                ; preds = %dec_label_pc_177f.lr.ph, %dec_label_pc_172c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !143
  %13 = add i64 %12, %arg3, !insn.addr !144
  %14 = inttoptr i64 %13 to i32*, !insn.addr !145
  %15 = load i32, i32* %14, align 4, !insn.addr !145
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !146
  %17 = icmp eq i32 %16, 0, !insn.addr !147
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !148
  br i1 %17, label %dec_label_pc_17c3, label %dec_label_pc_179f, !insn.addr !148

dec_label_pc_179f:                                ; preds = %dec_label_pc_177f
  %18 = or i64 %12, 4, !insn.addr !149
  %19 = add i64 %18, %arg3, !insn.addr !150
  %20 = inttoptr i64 %19 to i32*, !insn.addr !151
  %21 = load i32, i32* %20, align 4, !insn.addr !151
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !152
  %23 = icmp eq i32 %22, 0, !insn.addr !153
  %24 = icmp eq i1 %23, false, !insn.addr !154
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !154
  br i1 %24, label %dec_label_pc_172c, label %dec_label_pc_17c3, !insn.addr !154

dec_label_pc_17c3:                                ; preds = %dec_label_pc_172c, %dec_label_pc_177f, %dec_label_pc_179f, %dec_label_pc_16fb
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !155
  %26 = icmp eq i64 %2, %25, !insn.addr !155
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !156
  br i1 %26, label %dec_label_pc_17db, label %dec_label_pc_17d6, !insn.addr !156

dec_label_pc_17d6:                                ; preds = %dec_label_pc_17c3
  call void @__stack_chk_fail(), !insn.addr !157
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !157
  br label %dec_label_pc_17db, !insn.addr !157

dec_label_pc_17db:                                ; preds = %dec_label_pc_17d6, %dec_label_pc_17c3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !158

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_17c3, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_177f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_17dd:
  ret i64 1, !insn.addr !159

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_17ec:
  ret i64 0, !insn.addr !160
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_17fb:
  %0 = call i32 @rand(), !insn.addr !161
  %1 = srem i32 %0, 2, !insn.addr !162
  %2 = zext i32 %1 to i64, !insn.addr !163
  ret i64 %2, !insn.addr !164
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_181d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !165
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1828:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !166
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1833:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !167
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_183e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !168
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1849:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !169
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1854:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_185f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_186a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_1875:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_1880:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_188b:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_1896:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_18a1:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_18ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_18b7:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_18c2:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_18cd:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_18d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @CWE134_Uncontrolled_Format_String__char_console_printf_18_bad() local_unnamed_addr {
dec_label_pc_18e3:
  %rax.0.reg2mem = alloca i64, !insn.addr !183
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !184
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !185
  %1 = bitcast i64* %stack_var_-120 to i8*
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !186
  %3 = sext i32 %2 to i64, !insn.addr !186
  %4 = sub nsw i64 100, %3, !insn.addr !187
  %5 = icmp ult i64 %4, 2
  br i1 %5, label %dec_label_pc_1a20, label %dec_label_pc_1991, !insn.addr !188

dec_label_pc_1991:                                ; preds = %dec_label_pc_18e3
  %6 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !189
  %7 = sub i32 100, %2, !insn.addr !190
  %8 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !191
  %9 = add i64 %3, %8, !insn.addr !192
  %10 = inttoptr i64 %9 to i8*, !insn.addr !193
  %11 = call i8* @fgets(i8* %10, i32 %7, %_IO_FILE* %6), !insn.addr !193
  %12 = icmp eq i8* %11, null, !insn.addr !194
  br i1 %12, label %dec_label_pc_1a03, label %dec_label_pc_19c2, !insn.addr !195

dec_label_pc_19c2:                                ; preds = %dec_label_pc_1991
  %13 = call i32 @strlen(i8* nonnull %1), !insn.addr !196
  %14 = icmp eq i32 %13, 0, !insn.addr !197
  br i1 %14, label %dec_label_pc_1a20, label %dec_label_pc_19d9, !insn.addr !198

dec_label_pc_19d9:                                ; preds = %dec_label_pc_19c2
  %15 = sext i32 %13 to i64, !insn.addr !199
  %16 = add i64 %8, -1, !insn.addr !200
  %17 = add i64 %16, %15, !insn.addr !201
  %18 = inttoptr i64 %17 to i8*, !insn.addr !202
  %19 = load i8, i8* %18, align 1, !insn.addr !202
  %20 = icmp eq i8 %19, 10, !insn.addr !203
  %21 = icmp eq i1 %20, false, !insn.addr !204
  br i1 %21, label %dec_label_pc_1a20, label %dec_label_pc_19ef, !insn.addr !204

dec_label_pc_19ef:                                ; preds = %dec_label_pc_19d9
  store i8 0, i8* %18, align 1, !insn.addr !205
  br label %dec_label_pc_1a20, !insn.addr !206

dec_label_pc_1a03:                                ; preds = %dec_label_pc_1991
  %22 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !207
  store i8 0, i8* %10, align 1, !insn.addr !208
  br label %dec_label_pc_1a20, !insn.addr !208

dec_label_pc_1a20:                                ; preds = %dec_label_pc_1a03, %dec_label_pc_19ef, %dec_label_pc_19d9, %dec_label_pc_19c2, %dec_label_pc_18e3
  %23 = call i32 (i8*, ...) @printf(i8* nonnull %1), !insn.addr !209
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !210
  %25 = icmp eq i64 %0, %24, !insn.addr !210
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !211
  br i1 %25, label %dec_label_pc_1a47, label %dec_label_pc_1a42, !insn.addr !211

dec_label_pc_1a42:                                ; preds = %dec_label_pc_1a20
  call void @__stack_chk_fail(), !insn.addr !212
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !212
  br label %dec_label_pc_1a47, !insn.addr !212

dec_label_pc_1a47:                                ; preds = %dec_label_pc_1a42, %dec_label_pc_1a20
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !213

; uselistorder directives
  uselistorder i64 %8, { 1, 0 }
  uselistorder i8* %1, { 1, 0, 2 }
}

define i64 @goodB2G() local_unnamed_addr {
dec_label_pc_1a49:
  %rax.0.reg2mem = alloca i64, !insn.addr !214
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !215
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !216
  %1 = bitcast i64* %stack_var_-120 to i8*
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !217
  %3 = sext i32 %2 to i64, !insn.addr !217
  %4 = sub nsw i64 100, %3, !insn.addr !218
  %5 = icmp ult i64 %4, 2
  br i1 %5, label %dec_label_pc_1b86, label %dec_label_pc_1af7, !insn.addr !219

dec_label_pc_1af7:                                ; preds = %dec_label_pc_1a49
  %6 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !220
  %7 = sub i32 100, %2, !insn.addr !221
  %8 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !222
  %9 = add i64 %3, %8, !insn.addr !223
  %10 = inttoptr i64 %9 to i8*, !insn.addr !224
  %11 = call i8* @fgets(i8* %10, i32 %7, %_IO_FILE* %6), !insn.addr !224
  %12 = icmp eq i8* %11, null, !insn.addr !225
  br i1 %12, label %dec_label_pc_1b69, label %dec_label_pc_1b28, !insn.addr !226

dec_label_pc_1b28:                                ; preds = %dec_label_pc_1af7
  %13 = call i32 @strlen(i8* nonnull %1), !insn.addr !227
  %14 = icmp eq i32 %13, 0, !insn.addr !228
  br i1 %14, label %dec_label_pc_1b86, label %dec_label_pc_1b3f, !insn.addr !229

dec_label_pc_1b3f:                                ; preds = %dec_label_pc_1b28
  %15 = sext i32 %13 to i64, !insn.addr !230
  %16 = add i64 %8, -1, !insn.addr !231
  %17 = add i64 %16, %15, !insn.addr !232
  %18 = inttoptr i64 %17 to i8*, !insn.addr !233
  %19 = load i8, i8* %18, align 1, !insn.addr !233
  %20 = icmp eq i8 %19, 10, !insn.addr !234
  %21 = icmp eq i1 %20, false, !insn.addr !235
  br i1 %21, label %dec_label_pc_1b86, label %dec_label_pc_1b55, !insn.addr !235

dec_label_pc_1b55:                                ; preds = %dec_label_pc_1b3f
  store i8 0, i8* %18, align 1, !insn.addr !236
  br label %dec_label_pc_1b86, !insn.addr !237

dec_label_pc_1b69:                                ; preds = %dec_label_pc_1af7
  %22 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !238
  store i8 0, i8* %10, align 1, !insn.addr !239
  br label %dec_label_pc_1b86, !insn.addr !239

dec_label_pc_1b86:                                ; preds = %dec_label_pc_1b69, %dec_label_pc_1b55, %dec_label_pc_1b3f, %dec_label_pc_1b28, %dec_label_pc_1a49
  %23 = call i32 @puts(i8* nonnull %1), !insn.addr !240
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !241
  %25 = icmp eq i64 %0, %24, !insn.addr !241
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !242
  br i1 %25, label %dec_label_pc_1ba8, label %dec_label_pc_1ba3, !insn.addr !242

dec_label_pc_1ba3:                                ; preds = %dec_label_pc_1b86
  call void @__stack_chk_fail(), !insn.addr !243
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !243
  br label %dec_label_pc_1ba8, !insn.addr !243

dec_label_pc_1ba8:                                ; preds = %dec_label_pc_1ba3, %dec_label_pc_1b86
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !244

; uselistorder directives
  uselistorder i64 %8, { 1, 0 }
  uselistorder i8* %1, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 0, 2, 1, 3 }
  uselistorder i8 0, { 1, 2, 3, 4, 5, 0 }
  uselistorder i1 false, { 2, 3, 4, 5, 0, 6, 7, 1, 8 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i64 2, { 3, 4, 0, 1, 2 }
  uselistorder i32 (i8*)* @strlen, { 3, 2, 1, 0, 4 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_1baa:
  %rax.0.reg2mem = alloca i64, !insn.addr !245
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !246
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !247
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !248
  %2 = add i64 %1, 8, !insn.addr !249
  %3 = inttoptr i64 %2 to i64*, !insn.addr !249
  store i64 32777976880262761, i64* %3, align 8, !insn.addr !249
  %4 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !250
  %5 = call i32 (i8*, ...) @printf(i8* nonnull %4), !insn.addr !250
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !251
  %7 = icmp eq i64 %0, %6, !insn.addr !251
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !252
  br i1 %7, label %dec_label_pc_1c7b, label %dec_label_pc_1c76, !insn.addr !252

dec_label_pc_1c76:                                ; preds = %dec_label_pc_1baa
  call void @__stack_chk_fail(), !insn.addr !253
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !253
  br label %dec_label_pc_1c7b, !insn.addr !253

dec_label_pc_1c7b:                                ; preds = %dec_label_pc_1c76, %dec_label_pc_1baa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !254

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 1, 5, 6 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 1, 8, 14, 12, 9, 10, 13, 11, 7, 6, 5, 4, 3, 2, 15 }
  uselistorder i64 8, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_console_printf_18_good() local_unnamed_addr {
dec_label_pc_1c7d:
  %0 = call i64 @goodB2G(), !insn.addr !255
  %1 = call i64 @goodG2B(), !insn.addr !256
  ret i64 %1, !insn.addr !257
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1c9c:
  %0 = call i32 @time(i32* null), !insn.addr !258
  call void @srand(i32 %0), !insn.addr !259
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_2083 to i64)), !insn.addr !260
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_console_printf_18_good(), !insn.addr !261
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_2095 to i64)), !insn.addr !262
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20a5 to i64)), !insn.addr !263
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_console_printf_18_bad(), !insn.addr !264
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20b6 to i64)), !insn.addr !265
  ret i64 0, !insn.addr !266

; uselistorder directives
  uselistorder i64 0, { 10, 0, 1, 42, 2, 43, 11, 18, 19, 4, 3, 15, 5, 6, 16, 20, 21, 7, 17, 22, 23, 24, 25, 26, 27, 8, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 12, 13, 44, 45, 46, 14, 9, 47 }
  uselistorder i64 (i64)* @printLine, { 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1d18:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !267

; uselistorder directives
  uselistorder i32 1, { 22, 40, 24, 41, 25, 42, 26, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 29, 28, 27, 23, 38, 32, 31, 30, 33, 3, 1, 39, 34, 0, 35, 36, 2, 43, 37 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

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
!6 = !{i64 4356}
!7 = !{i64 4372}
!8 = !{i64 4388}
!9 = !{i64 4404}
!10 = !{i64 4420}
!11 = !{i64 4436}
!12 = !{i64 4452}
!13 = !{i64 4468}
!14 = !{i64 4484}
!15 = !{i64 4500}
!16 = !{i64 4516}
!17 = !{i64 4532}
!18 = !{i64 4548}
!19 = !{i64 4564}
!20 = !{i64 4607}
!21 = !{i64 4613}
!22 = !{i64 4664}
!23 = !{i64 4728}
!24 = !{i64 4740}
!25 = !{i64 4747}
!26 = !{i64 4750}
!27 = !{i64 4761}
!28 = !{i64 4763}
!29 = !{i64 4770}
!30 = !{i64 4775}
!31 = !{i64 4780}
!32 = !{i64 4788}
!33 = !{i64 4792}
!34 = !{i64 4804}
!35 = !{i64 4809}
!36 = !{i64 4825}
!37 = !{i64 4830}
!38 = !{i64 4839}
!39 = !{i64 4846}
!40 = !{i64 4847}
!41 = !{i64 4863}
!42 = !{i64 4868}
!43 = !{i64 4892}
!44 = !{i64 4899}
!45 = !{i64 4918}
!46 = !{i64 4935}
!47 = !{i64 4942}
!48 = !{i64 4982}
!49 = !{i64 4989}
!50 = !{i64 5002}
!51 = !{i64 5007}
!52 = !{i64 5011}
!53 = !{i64 5016}
!54 = !{i64 5021}
!55 = !{i64 5041}
!56 = !{i64 5048}
!57 = !{i64 5087}
!58 = !{i64 5094}
!59 = !{i64 5133}
!60 = !{i64 5140}
!61 = !{i64 5179}
!62 = !{i64 5186}
!63 = !{i64 5201}
!64 = !{i64 5208}
!65 = !{i64 5225}
!66 = !{i64 5232}
!67 = !{i64 5233}
!68 = !{i64 5248}
!69 = !{i64 5266}
!70 = !{i64 5298}
!71 = !{i64 5308}
!72 = !{i64 5317}
!73 = !{i64 5319}
!74 = !{i64 5325}
!75 = !{i64 5338}
!76 = !{i64 5361}
!77 = !{i64 5368}
!78 = !{i64 5383}
!79 = !{i64 5390}
!80 = !{i64 5407}
!81 = !{i64 5414}
!82 = !{i64 5427}
!83 = !{i64 5436}
!84 = !{i64 5456}
!85 = !{i64 5463}
!86 = !{i64 5484}
!87 = !{i64 5493}
!88 = !{i64 5510}
!89 = !{i64 5517}
!90 = !{i64 5518}
!91 = !{i64 5596}
!92 = !{i64 5600}
!93 = !{i64 5556}
!94 = !{i64 5559}
!95 = !{i64 5565}
!96 = !{i64 5582}
!97 = !{i64 5587}
!98 = !{i64 5612}
!99 = !{i64 5619}
!100 = !{i64 5620}
!101 = !{i64 5644}
!102 = !{i64 5742}
!103 = !{i64 5746}
!104 = !{i64 5710}
!105 = !{i64 5715}
!106 = !{i64 5726}
!107 = !{i64 5731}
!108 = !{i64 5733}
!109 = !{i64 5748}
!110 = !{i64 5753}
!111 = !{i64 5760}
!112 = !{i64 5768}
!113 = !{i64 5771}
!114 = !{i64 5774}
!115 = !{i64 5778}
!116 = !{i64 5781}
!117 = !{i64 5784}
!118 = !{i64 5795}
!119 = !{i64 5797}
!120 = !{i64 5799}
!121 = !{i64 5804}
!122 = !{i64 5814}
!123 = !{i64 5822}
!124 = !{i64 5825}
!125 = !{i64 5828}
!126 = !{i64 5832}
!127 = !{i64 5835}
!128 = !{i64 5838}
!129 = !{i64 5849}
!130 = !{i64 5851}
!131 = !{i64 5865}
!132 = !{i64 5874}
!133 = !{i64 5876}
!134 = !{i64 5882}
!135 = !{i64 5883}
!136 = !{i64 5907}
!137 = !{i64 6009}
!138 = !{i64 6013}
!139 = !{i64 5977}
!140 = !{i64 5993}
!141 = !{i64 5998}
!142 = !{i64 6000}
!143 = !{i64 6019}
!144 = !{i64 6031}
!145 = !{i64 6034}
!146 = !{i64 6038}
!147 = !{i64 6043}
!148 = !{i64 6045}
!149 = !{i64 6055}
!150 = !{i64 6063}
!151 = !{i64 6066}
!152 = !{i64 6070}
!153 = !{i64 6075}
!154 = !{i64 6077}
!155 = !{i64 6091}
!156 = !{i64 6100}
!157 = !{i64 6102}
!158 = !{i64 6108}
!159 = !{i64 6123}
!160 = !{i64 6138}
!161 = !{i64 6147}
!162 = !{i64 6167}
!163 = !{i64 6169}
!164 = !{i64 6172}
!165 = !{i64 6183}
!166 = !{i64 6194}
!167 = !{i64 6205}
!168 = !{i64 6216}
!169 = !{i64 6227}
!170 = !{i64 6238}
!171 = !{i64 6249}
!172 = !{i64 6260}
!173 = !{i64 6271}
!174 = !{i64 6282}
!175 = !{i64 6293}
!176 = !{i64 6304}
!177 = !{i64 6315}
!178 = !{i64 6326}
!179 = !{i64 6337}
!180 = !{i64 6348}
!181 = !{i64 6359}
!182 = !{i64 6370}
!183 = !{i64 6371}
!184 = !{i64 6383}
!185 = !{i64 6398}
!186 = !{i64 6517}
!187 = !{i64 6531}
!188 = !{i64 6539}
!189 = !{i64 6545}
!190 = !{i64 6563}
!191 = !{i64 6567}
!192 = !{i64 6575}
!193 = !{i64 6584}
!194 = !{i64 6589}
!195 = !{i64 6592}
!196 = !{i64 6601}
!197 = !{i64 6610}
!198 = !{i64 6615}
!199 = !{i64 6617}
!200 = !{i64 6621}
!201 = !{i64 6629}
!202 = !{i64 6632}
!203 = !{i64 6635}
!204 = !{i64 6637}
!205 = !{i64 6654}
!206 = !{i64 6657}
!207 = !{i64 6669}
!208 = !{i64 6685}
!209 = !{i64 6701}
!210 = !{i64 6711}
!211 = !{i64 6720}
!212 = !{i64 6722}
!213 = !{i64 6728}
!214 = !{i64 6729}
!215 = !{i64 6741}
!216 = !{i64 6756}
!217 = !{i64 6875}
!218 = !{i64 6889}
!219 = !{i64 6897}
!220 = !{i64 6903}
!221 = !{i64 6921}
!222 = !{i64 6925}
!223 = !{i64 6933}
!224 = !{i64 6942}
!225 = !{i64 6947}
!226 = !{i64 6950}
!227 = !{i64 6959}
!228 = !{i64 6968}
!229 = !{i64 6973}
!230 = !{i64 6975}
!231 = !{i64 6979}
!232 = !{i64 6987}
!233 = !{i64 6990}
!234 = !{i64 6993}
!235 = !{i64 6995}
!236 = !{i64 7012}
!237 = !{i64 7015}
!238 = !{i64 7027}
!239 = !{i64 7043}
!240 = !{i64 7054}
!241 = !{i64 7064}
!242 = !{i64 7073}
!243 = !{i64 7075}
!244 = !{i64 7081}
!245 = !{i64 7082}
!246 = !{i64 7094}
!247 = !{i64 7216}
!248 = !{i64 7245}
!249 = !{i64 7248}
!250 = !{i64 7265}
!251 = !{i64 7275}
!252 = !{i64 7284}
!253 = !{i64 7286}
!254 = !{i64 7292}
!255 = !{i64 7306}
!256 = !{i64 7316}
!257 = !{i64 7323}
!258 = !{i64 7348}
!259 = !{i64 7355}
!260 = !{i64 7370}
!261 = !{i64 7380}
!262 = !{i64 7395}
!263 = !{i64 7410}
!264 = !{i64 7420}
!265 = !{i64 7435}
!266 = !{i64 7446}
!267 = !{i64 7460}
