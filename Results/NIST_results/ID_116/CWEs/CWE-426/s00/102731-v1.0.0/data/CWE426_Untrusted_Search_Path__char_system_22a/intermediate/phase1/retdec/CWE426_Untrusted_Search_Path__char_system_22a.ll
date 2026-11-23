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
@global_var_2074 = constant [26 x i8] c"command execution failed!\00"
@global_var_208e = constant [18 x i8] c"Calling good()...\00"
@global_var_20a0 = constant [16 x i8] c"Finished good()\00"
@global_var_20b0 = constant [17 x i8] c"Calling bad()...\00"
@global_var_20c1 = constant [15 x i8] c"Finished bad()\00"
@global_var_20d0 = constant [21 x i8] c"Benign, fixed string\00"
@1 = external global i32
@global_var_2051 = external constant i8*
@global_var_4030 = local_unnamed_addr global i32 0
@global_var_4034 = local_unnamed_addr global i32 0
@global_var_4038 = local_unnamed_addr global i32 0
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

define void @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1140(i8* %command) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @system(i8* %command), !insn.addr !10
  ret i32 %0, !insn.addr !10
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

define i32 @function_1170(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1180(i32* %timer) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @time(i32* %timer), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1190(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11a0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_11b0(i32 %status) local_unnamed_addr {
dec_label_pc_11b0:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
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
  %3 = call i32 @__libc_start_main(i64 7086, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 ptrtoint (i64* @global_var_4018 to i64), !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !24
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
  store i8 1, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33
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
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 7, 6, 0, 11, 8, 9, 12, 10, 5, 4, 3, 2, 1, 13 }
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
  uselistorder i16** ()* @__ctype_b_loc, { 1, 0, 2 }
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

define i64 @CWE426_Untrusted_Search_Path__char_system_22_bad() local_unnamed_addr {
dec_label_pc_18e3:
  %rax.0.reg2mem = alloca i64, !insn.addr !183
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !184
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !185
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !186
  store i32 1, i32* @global_var_4030, align 4, !insn.addr !187
  %2 = call i64 @CWE426_Untrusted_Search_Path__char_system_22_badSource(i64 %1), !insn.addr !188
  %3 = inttoptr i64 %2 to i8*, !insn.addr !189
  %4 = call i32 @system(i8* %3), !insn.addr !189
  %5 = icmp eq i32 %4, 0, !insn.addr !190
  %6 = icmp slt i32 %4, 0, !insn.addr !190
  %7 = icmp eq i1 %6, false, !insn.addr !191
  %8 = icmp eq i1 %5, false, !insn.addr !191
  %9 = icmp eq i1 %7, %8, !insn.addr !191
  br i1 %9, label %dec_label_pc_19b0, label %dec_label_pc_1997, !insn.addr !191

dec_label_pc_1997:                                ; preds = %dec_label_pc_18e3
  %10 = call i64 @printLine(i64 ptrtoint ([26 x i8]* @global_var_2074 to i64)), !insn.addr !192
  call void @exit(i32 1), !insn.addr !193
  unreachable, !insn.addr !193

dec_label_pc_19b0:                                ; preds = %dec_label_pc_18e3
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !194
  %12 = icmp eq i64 %0, %11, !insn.addr !194
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !195
  br i1 %12, label %dec_label_pc_19c5, label %dec_label_pc_19c0, !insn.addr !195

dec_label_pc_19c0:                                ; preds = %dec_label_pc_19b0
  call void @__stack_chk_fail(), !insn.addr !196
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !196
  br label %dec_label_pc_19c5, !insn.addr !196

dec_label_pc_19c5:                                ; preds = %dec_label_pc_19c0, %dec_label_pc_19b0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !197

; uselistorder directives
  uselistorder i32 %4, { 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_19c7:
  %rax.0.reg2mem = alloca i64, !insn.addr !198
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !199
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !200
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !201
  store i32 0, i32* @global_var_4034, align 4, !insn.addr !202
  %2 = call i64 @CWE426_Untrusted_Search_Path__char_system_22_goodG2B1Source(i64 %1), !insn.addr !203
  %3 = inttoptr i64 %2 to i8*, !insn.addr !204
  %4 = call i32 @system(i8* %3), !insn.addr !204
  %5 = icmp eq i32 %4, 0, !insn.addr !205
  %6 = icmp slt i32 %4, 0, !insn.addr !205
  %7 = icmp eq i1 %6, false, !insn.addr !206
  %8 = icmp eq i1 %5, false, !insn.addr !206
  %9 = icmp eq i1 %7, %8, !insn.addr !206
  br i1 %9, label %dec_label_pc_1a94, label %dec_label_pc_1a7b, !insn.addr !206

dec_label_pc_1a7b:                                ; preds = %dec_label_pc_19c7
  %10 = call i64 @printLine(i64 ptrtoint ([26 x i8]* @global_var_2074 to i64)), !insn.addr !207
  call void @exit(i32 1), !insn.addr !208
  unreachable, !insn.addr !208

dec_label_pc_1a94:                                ; preds = %dec_label_pc_19c7
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !209
  %12 = icmp eq i64 %0, %11, !insn.addr !209
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !210
  br i1 %12, label %dec_label_pc_1aa9, label %dec_label_pc_1aa4, !insn.addr !210

dec_label_pc_1aa4:                                ; preds = %dec_label_pc_1a94
  call void @__stack_chk_fail(), !insn.addr !211
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !211
  br label %dec_label_pc_1aa9, !insn.addr !211

dec_label_pc_1aa9:                                ; preds = %dec_label_pc_1aa4, %dec_label_pc_1a94
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !212

; uselistorder directives
  uselistorder i32 %4, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_1aab:
  %rax.0.reg2mem = alloca i64, !insn.addr !213
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !214
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !215
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !216
  store i32 1, i32* @global_var_4038, align 4, !insn.addr !217
  %2 = call i64 @CWE426_Untrusted_Search_Path__char_system_22_goodG2B2Source(i64 %1), !insn.addr !218
  %3 = inttoptr i64 %2 to i8*, !insn.addr !219
  %4 = call i32 @system(i8* %3), !insn.addr !219
  %5 = icmp eq i32 %4, 0, !insn.addr !220
  %6 = icmp slt i32 %4, 0, !insn.addr !220
  %7 = icmp eq i1 %6, false, !insn.addr !221
  %8 = icmp eq i1 %5, false, !insn.addr !221
  %9 = icmp eq i1 %7, %8, !insn.addr !221
  br i1 %9, label %dec_label_pc_1b78, label %dec_label_pc_1b5f, !insn.addr !221

dec_label_pc_1b5f:                                ; preds = %dec_label_pc_1aab
  %10 = call i64 @printLine(i64 ptrtoint ([26 x i8]* @global_var_2074 to i64)), !insn.addr !222
  call void @exit(i32 1), !insn.addr !223
  unreachable, !insn.addr !223

dec_label_pc_1b78:                                ; preds = %dec_label_pc_1aab
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !224
  %12 = icmp eq i64 %0, %11, !insn.addr !224
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !225
  br i1 %12, label %dec_label_pc_1b8d, label %dec_label_pc_1b88, !insn.addr !225

dec_label_pc_1b88:                                ; preds = %dec_label_pc_1b78
  call void @__stack_chk_fail(), !insn.addr !226
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !226
  br label %dec_label_pc_1b8d, !insn.addr !226

dec_label_pc_1b8d:                                ; preds = %dec_label_pc_1b88, %dec_label_pc_1b78
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !227

; uselistorder directives
  uselistorder i32 %4, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 1, 5, 6 }
  uselistorder void (i32)* @exit, { 2, 1, 0, 3 }
  uselistorder i1 false, { 5, 2, 6, 3, 7, 4, 8, 9, 0, 10, 11, 1, 12 }
}

define i64 @CWE426_Untrusted_Search_Path__char_system_22_good() local_unnamed_addr {
dec_label_pc_1b8f:
  %0 = call i64 @goodG2B1(), !insn.addr !228
  %1 = call i64 @goodG2B2(), !insn.addr !229
  ret i64 %1, !insn.addr !230
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1bae:
  %0 = call i32 @time(i32* null), !insn.addr !231
  call void @srand(i32 %0), !insn.addr !232
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_208e to i64)), !insn.addr !233
  %2 = call i64 @CWE426_Untrusted_Search_Path__char_system_22_good(), !insn.addr !234
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_20a0 to i64)), !insn.addr !235
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20b0 to i64)), !insn.addr !236
  %5 = call i64 @CWE426_Untrusted_Search_Path__char_system_22_bad(), !insn.addr !237
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20c1 to i64)), !insn.addr !238
  ret i64 0, !insn.addr !239

; uselistorder directives
  uselistorder i64 0, { 10, 0, 43, 1, 44, 2, 45, 11, 18, 19, 4, 3, 15, 5, 6, 16, 20, 21, 7, 17, 22, 23, 24, 25, 26, 27, 8, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 12, 13, 46, 47, 48, 14, 9, 49, 42 }
}

define i64 @CWE426_Untrusted_Search_Path__char_system_22_badSource(i64 %arg1) local_unnamed_addr {
dec_label_pc_1c29:
  %0 = load i32, i32* @global_var_4030, align 4, !insn.addr !240
  %1 = icmp eq i32 %0, 0, !insn.addr !241
  br i1 %1, label %dec_label_pc_1c50, label %dec_label_pc_1c3f, !insn.addr !242

dec_label_pc_1c3f:                                ; preds = %dec_label_pc_1c29
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !243
  store i32 757101420, i32* %2, align 4, !insn.addr !243
  %3 = add i64 %arg1, 3, !insn.addr !244
  %4 = inttoptr i64 %3 to i32*, !insn.addr !244
  store i32 6384685, i32* %4, align 4, !insn.addr !244
  br label %dec_label_pc_1c50, !insn.addr !244

dec_label_pc_1c50:                                ; preds = %dec_label_pc_1c3f, %dec_label_pc_1c29
  ret i64 %arg1, !insn.addr !245

; uselistorder directives
  uselistorder i32* @global_var_4030, { 1, 0 }
}

define i64 @CWE426_Untrusted_Search_Path__char_system_22_goodG2B1Source(i64 %arg1) local_unnamed_addr {
dec_label_pc_1c56:
  %0 = load i32, i32* @global_var_4034, align 4, !insn.addr !246
  %1 = icmp eq i32 %0, 0, !insn.addr !247
  br i1 %1, label %dec_label_pc_1c81, label %dec_label_pc_1c70, !insn.addr !248

dec_label_pc_1c70:                                ; preds = %dec_label_pc_1c56
  %2 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_20d0 to i64)), !insn.addr !249
  br label %dec_label_pc_1ca0, !insn.addr !250

dec_label_pc_1c81:                                ; preds = %dec_label_pc_1c56
  %3 = inttoptr i64 %arg1 to i64*, !insn.addr !251
  store i64 7955998172649846063, i64* %3, align 8, !insn.addr !251
  %4 = add i64 %arg1, 8, !insn.addr !252
  %5 = inttoptr i64 %4 to i64*, !insn.addr !252
  store i64 27422013814697007, i64* %5, align 8, !insn.addr !252
  br label %dec_label_pc_1ca0, !insn.addr !252

dec_label_pc_1ca0:                                ; preds = %dec_label_pc_1c81, %dec_label_pc_1c70
  ret i64 %arg1, !insn.addr !253

; uselistorder directives
  uselistorder i64 (i64)* @printLine, { 2, 7, 6, 5, 4, 3, 1, 0 }
  uselistorder i32* @global_var_4034, { 1, 0 }
}

define i64 @CWE426_Untrusted_Search_Path__char_system_22_goodG2B2Source(i64 %arg1) local_unnamed_addr {
dec_label_pc_1ca6:
  %0 = load i32, i32* @global_var_4038, align 4, !insn.addr !254
  %1 = icmp eq i32 %0, 0, !insn.addr !255
  br i1 %1, label %dec_label_pc_1cdb, label %dec_label_pc_1cbc, !insn.addr !256

dec_label_pc_1cbc:                                ; preds = %dec_label_pc_1ca6
  %2 = inttoptr i64 %arg1 to i64*, !insn.addr !257
  store i64 7955998172649846063, i64* %2, align 8, !insn.addr !257
  %3 = add i64 %arg1, 8, !insn.addr !258
  %4 = inttoptr i64 %3 to i64*, !insn.addr !258
  store i64 27422013814697007, i64* %4, align 8, !insn.addr !258
  br label %dec_label_pc_1cdb, !insn.addr !258

dec_label_pc_1cdb:                                ; preds = %dec_label_pc_1cbc, %dec_label_pc_1ca6
  ret i64 %arg1, !insn.addr !259

; uselistorder directives
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i32 0, { 3, 6, 10, 4, 5, 7, 8, 9, 11, 12, 13, 14, 0, 1, 2 }
  uselistorder i32* @global_var_4038, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1ce4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !260

; uselistorder directives
  uselistorder i32 1, { 22, 38, 47, 43, 24, 39, 44, 25, 40, 48, 45, 26, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 29, 28, 27, 23, 41, 32, 31, 30, 33, 3, 1, 42, 34, 0, 35, 36, 2, 46, 37 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @system(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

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
!186 = !{i64 6505}
!187 = !{i64 6509}
!188 = !{i64 6526}
!189 = !{i64 6542}
!190 = !{i64 6547}
!191 = !{i64 6549}
!192 = !{i64 6561}
!193 = !{i64 6571}
!194 = !{i64 6581}
!195 = !{i64 6590}
!196 = !{i64 6592}
!197 = !{i64 6598}
!198 = !{i64 6599}
!199 = !{i64 6611}
!200 = !{i64 6626}
!201 = !{i64 6733}
!202 = !{i64 6737}
!203 = !{i64 6754}
!204 = !{i64 6770}
!205 = !{i64 6775}
!206 = !{i64 6777}
!207 = !{i64 6789}
!208 = !{i64 6799}
!209 = !{i64 6809}
!210 = !{i64 6818}
!211 = !{i64 6820}
!212 = !{i64 6826}
!213 = !{i64 6827}
!214 = !{i64 6839}
!215 = !{i64 6854}
!216 = !{i64 6961}
!217 = !{i64 6965}
!218 = !{i64 6982}
!219 = !{i64 6998}
!220 = !{i64 7003}
!221 = !{i64 7005}
!222 = !{i64 7017}
!223 = !{i64 7027}
!224 = !{i64 7037}
!225 = !{i64 7046}
!226 = !{i64 7048}
!227 = !{i64 7054}
!228 = !{i64 7068}
!229 = !{i64 7078}
!230 = !{i64 7085}
!231 = !{i64 7110}
!232 = !{i64 7117}
!233 = !{i64 7132}
!234 = !{i64 7142}
!235 = !{i64 7157}
!236 = !{i64 7172}
!237 = !{i64 7182}
!238 = !{i64 7197}
!239 = !{i64 7208}
!240 = !{i64 7221}
!241 = !{i64 7227}
!242 = !{i64 7229}
!243 = !{i64 7235}
!244 = !{i64 7241}
!245 = !{i64 7253}
!246 = !{i64 7270}
!247 = !{i64 7276}
!248 = !{i64 7278}
!249 = !{i64 7290}
!250 = !{i64 7295}
!251 = !{i64 7321}
!252 = !{i64 7324}
!253 = !{i64 7333}
!254 = !{i64 7346}
!255 = !{i64 7352}
!256 = !{i64 7354}
!257 = !{i64 7380}
!258 = !{i64 7383}
!259 = !{i64 7392}
!260 = !{i64 7408}
