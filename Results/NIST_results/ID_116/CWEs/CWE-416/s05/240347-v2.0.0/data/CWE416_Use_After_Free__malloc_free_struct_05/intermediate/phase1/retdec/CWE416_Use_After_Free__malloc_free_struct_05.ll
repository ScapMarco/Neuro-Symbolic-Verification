source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4020 = global i64 0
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
@global_var_2074 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_2089 = constant [18 x i8] c"Calling good()...\00"
@global_var_209b = constant [16 x i8] c"Finished good()\00"
@global_var_20ab = constant [17 x i8] c"Calling bad()...\00"
@global_var_20bc = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_2051 = external constant i8*
@global_var_4018 = local_unnamed_addr global i32 1
@global_var_320 = constant i32 1768697188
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

define void @function_1110(i64* %d) local_unnamed_addr {
dec_label_pc_1110:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1120(i64* %ptr) local_unnamed_addr {
dec_label_pc_1120:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1140(i32 %wc) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1170(i32 %seed) local_unnamed_addr {
dec_label_pc_1170:
  call void @srand(i32 %seed), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1180(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1190(i32* %timer) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @time(i32* %timer), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_11a0(i32 %size) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_11b0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11c0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_11d0(i32 %status) local_unnamed_addr {
dec_label_pc_11d0:
  call void @exit(i32 %status), !insn.addr !18
  ret void, !insn.addr !18
}

define i32 @function_11e0() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @rand(), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i16** @function_11f0() local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !20
  ret i16** %0, !insn.addr !20
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1200:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !21
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !21
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !21
  %3 = call i32 @__libc_start_main(i64 7283, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
  %4 = call i64 @__asm_hlt(), !insn.addr !22
  unreachable, !insn.addr !22
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1230:
  ret i64 ptrtoint (i64* @global_var_4020 to i64), !insn.addr !23
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1260:
  ret i64 0, !insn.addr !24
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4020 to i8*), align 8, !insn.addr !25
  %3 = icmp eq i8 %2, 0, !insn.addr !25
  %4 = icmp eq i1 %3, false, !insn.addr !26
  br i1 %4, label %dec_label_pc_12d8, label %dec_label_pc_12ad, !insn.addr !26

dec_label_pc_12ad:                                ; preds = %dec_label_pc_12a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !27
  %6 = icmp eq i64 %5, 0, !insn.addr !27
  br i1 %6, label %dec_label_pc_12c7, label %dec_label_pc_12bb, !insn.addr !28

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !29
  %8 = inttoptr i64 %7 to i64*, !insn.addr !30
  call void @__cxa_finalize(i64* %8), !insn.addr !30
  br label %dec_label_pc_12c7, !insn.addr !30

dec_label_pc_12c7:                                ; preds = %dec_label_pc_12bb, %dec_label_pc_12ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !31
  store i8 1, i8* bitcast (i64* @global_var_4020 to i8*), align 8, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a0
  ret i64 %1, !insn.addr !34
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !35
  ret i64 %0, !insn.addr !35
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_12e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %0 = icmp eq i64 %arg1, 0, !insn.addr !37
  br i1 %0, label %dec_label_pc_130c, label %dec_label_pc_1300, !insn.addr !38

dec_label_pc_1300:                                ; preds = %dec_label_pc_12e9
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %2 = call i32 @puts(i8* %1), !insn.addr !39
  %3 = sext i32 %2 to i64, !insn.addr !39
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_130c, !insn.addr !39

dec_label_pc_130c:                                ; preds = %dec_label_pc_1300, %dec_label_pc_12e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_130f:
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %0 = icmp eq i64 %arg1, 0, !insn.addr !42
  br i1 %0, label %dec_label_pc_1341, label %dec_label_pc_1326, !insn.addr !43

dec_label_pc_1326:                                ; preds = %dec_label_pc_130f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !44
  %2 = sext i32 %1 to i64, !insn.addr !44
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1341, !insn.addr !44

dec_label_pc_1341:                                ; preds = %dec_label_pc_1326, %dec_label_pc_130f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1344:
  %0 = and i64 %arg1, 4294967295, !insn.addr !46
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2018, i64 0, i64 0), i64 %0), !insn.addr !47
  %2 = sext i32 %1 to i64, !insn.addr !47
  ret i64 %2, !insn.addr !48
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_136f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !49
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201c, i64 0, i64 0), i16 %0), !insn.addr !49
  %2 = sext i32 %1 to i64, !insn.addr !49
  ret i64 %2, !insn.addr !50
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_139e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !51
  %4 = trunc i64 %3 to i32, !insn.addr !51
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !52
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !53
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !54
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !55
  %9 = trunc i128 %8 to i64, !insn.addr !56
  %10 = bitcast i64 %9 to double, !insn.addr !56
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2021, i64 0, i64 0), double %10), !insn.addr !56
  %12 = sext i32 %11 to i64, !insn.addr !56
  ret i64 %12, !insn.addr !57

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13d9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !58
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !58
  %2 = sext i32 %1 to i64, !insn.addr !58
  ret i64 %2, !insn.addr !59
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1407:
  %0 = trunc i64 %arg1 to i32, !insn.addr !60
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !60
  %2 = sext i32 %1 to i64, !insn.addr !60
  ret i64 %2, !insn.addr !61
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1435:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i64 %arg1), !insn.addr !62
  %1 = sext i32 %0 to i64, !insn.addr !62
  ret i64 %1, !insn.addr !63
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1463:
  %0 = trunc i64 %arg1 to i32, !insn.addr !64
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !65
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !66
  %3 = sext i32 %2 to i64, !insn.addr !66
  ret i64 %3, !insn.addr !67
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1491:
  %rax.0.reg2mem = alloca i64, !insn.addr !68
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !69
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !70
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !70
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !71
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !72
  %4 = icmp eq i64 %0, %3, !insn.addr !72
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !73
  br i1 %4, label %dec_label_pc_14ec, label %dec_label_pc_14e7, !insn.addr !73

dec_label_pc_14e7:                                ; preds = %dec_label_pc_1491
  call void @__stack_chk_fail(), !insn.addr !74
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_14ec, !insn.addr !74

dec_label_pc_14ec:                                ; preds = %dec_label_pc_14e7, %dec_label_pc_1491
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !75
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14ee:
  %0 = trunc i64 %arg1 to i32, !insn.addr !76
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203a, i64 0, i64 0), i32 %0), !insn.addr !77
  %2 = sext i32 %1 to i64, !insn.addr !77
  ret i64 %2, !insn.addr !78
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1519:
  %0 = trunc i64 %arg1 to i32, !insn.addr !79
  %1 = urem i32 %0, 256, !insn.addr !80
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !81
  %3 = sext i32 %2 to i64, !insn.addr !81
  ret i64 %3, !insn.addr !82
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1547:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !83
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !84
  %4 = trunc i128 %3 to i64, !insn.addr !85
  %5 = bitcast i64 %4 to double, !insn.addr !85
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203e, i64 0, i64 0), double %5), !insn.addr !85
  %7 = sext i32 %6 to i64, !insn.addr !85
  ret i64 %7, !insn.addr !86
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1578:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !87
  %3 = inttoptr i64 %2 to i32*, !insn.addr !87
  %4 = load i32, i32* %3, align 4, !insn.addr !87
  %5 = zext i32 %4 to i64, !insn.addr !87
  %6 = and i64 %1, 4294967295, !insn.addr !88
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !89
  %8 = sext i32 %7 to i64, !insn.addr !89
  ret i64 %8, !insn.addr !90
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_15ae:
  %storemerge1.reg2mem = alloca i64, !insn.addr !91
  %0 = icmp eq i64 %arg2, 0, !insn.addr !92
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !93
  br i1 %0, label %dec_label_pc_1602, label %dec_label_pc_15cc, !insn.addr !93

dec_label_pc_15cc:                                ; preds = %dec_label_pc_15ae, %dec_label_pc_15cc
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !94
  %2 = inttoptr i64 %1 to i8*, !insn.addr !95
  %3 = load i8, i8* %2, align 1, !insn.addr !95
  %4 = zext i8 %3 to i32, !insn.addr !96
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32 %4), !insn.addr !97
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !98
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !93
  br i1 %exitcond, label %dec_label_pc_1602, label %dec_label_pc_15cc, !insn.addr !93

dec_label_pc_1602:                                ; preds = %dec_label_pc_15cc, %dec_label_pc_15ae
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_2051 to i8*)), !insn.addr !99
  %8 = sext i32 %7 to i64, !insn.addr !99
  ret i64 %8, !insn.addr !100

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 8, 12, 9, 11, 10, 6, 5, 7, 4, 3, 2, 1, 0, 13 }
  uselistorder label %dec_label_pc_15cc, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1614:
  %rax.0.reg2mem = alloca i64, !insn.addr !101
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !101
  %storemerge2.reg2mem = alloca i64, !insn.addr !101
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !102
  %1 = icmp ne i64 %arg2, 0, !insn.addr !103
  %2 = icmp eq i1 %1, false, !insn.addr !104
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !104
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !104
  br i1 %2, label %dec_label_pc_1701, label %dec_label_pc_1694, !insn.addr !104

dec_label_pc_1645:                                ; preds = %dec_label_pc_16c7
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !105
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !106
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !107
  %6 = trunc i32 %4 to i8, !insn.addr !108
  %7 = inttoptr i64 %5 to i8*, !insn.addr !108
  store i8 %6, i8* %7, align 1, !insn.addr !108
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !109
  %9 = icmp ult i64 %8, %arg2, !insn.addr !103
  %10 = icmp eq i1 %9, false, !insn.addr !104
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !104
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !104
  br i1 %10, label %dec_label_pc_1701, label %dec_label_pc_1694, !insn.addr !104

dec_label_pc_1694:                                ; preds = %dec_label_pc_1614, %dec_label_pc_1645
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !110
  %12 = load i16*, i16** %11, align 8, !insn.addr !111
  %13 = ptrtoint i16* %12 to i64, !insn.addr !111
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !112
  %15 = add i64 %14, %arg3, !insn.addr !113
  %16 = inttoptr i64 %15 to i8*, !insn.addr !114
  %17 = load i8, i8* %16, align 1, !insn.addr !114
  %18 = sext i8 %17 to i64, !insn.addr !115
  %19 = mul i64 %18, 2, !insn.addr !116
  %20 = add i64 %19, %13, !insn.addr !117
  %21 = inttoptr i64 %20 to i16*, !insn.addr !118
  %22 = load i16, i16* %21, align 2, !insn.addr !118
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !119
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !120
  br i1 %24, label %dec_label_pc_1701, label %dec_label_pc_16c7, !insn.addr !120

dec_label_pc_16c7:                                ; preds = %dec_label_pc_1694
  %25 = call i16** @__ctype_b_loc(), !insn.addr !121
  %26 = load i16*, i16** %25, align 8, !insn.addr !122
  %27 = ptrtoint i16* %26 to i64, !insn.addr !122
  %28 = or i64 %14, 1, !insn.addr !123
  %29 = add i64 %28, %arg3, !insn.addr !124
  %30 = inttoptr i64 %29 to i8*, !insn.addr !125
  %31 = load i8, i8* %30, align 1, !insn.addr !125
  %32 = sext i8 %31 to i64, !insn.addr !126
  %33 = mul i64 %32, 2, !insn.addr !127
  %34 = add i64 %33, %27, !insn.addr !128
  %35 = inttoptr i64 %34 to i16*, !insn.addr !129
  %36 = load i16, i16* %35, align 2, !insn.addr !129
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !130
  %39 = icmp eq i1 %38, false, !insn.addr !131
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !131
  br i1 %39, label %dec_label_pc_1645, label %dec_label_pc_1701, !insn.addr !131

dec_label_pc_1701:                                ; preds = %dec_label_pc_1645, %dec_label_pc_1694, %dec_label_pc_16c7, %dec_label_pc_1614
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !132
  %41 = icmp eq i64 %0, %40, !insn.addr !132
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !133
  br i1 %41, label %dec_label_pc_1719, label %dec_label_pc_1714, !insn.addr !133

dec_label_pc_1714:                                ; preds = %dec_label_pc_1701
  call void @__stack_chk_fail(), !insn.addr !134
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !134
  br label %dec_label_pc_1719, !insn.addr !134

dec_label_pc_1719:                                ; preds = %dec_label_pc_1714, %dec_label_pc_1701
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !135

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1701, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1694, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_171b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !136
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !136
  %storemerge2.reg2mem = alloca i64, !insn.addr !136
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !137
  %3 = icmp ne i64 %arg2, 0, !insn.addr !138
  %4 = icmp eq i1 %3, false, !insn.addr !139
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !139
  br i1 %4, label %dec_label_pc_17e3, label %dec_label_pc_179f.lr.ph, !insn.addr !139

dec_label_pc_179f.lr.ph:                          ; preds = %dec_label_pc_171b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_179f

dec_label_pc_174c:                                ; preds = %dec_label_pc_17bf
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2054, i64 0, i64 0)), !insn.addr !140
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !141
  %8 = inttoptr i64 %7 to i8*, !insn.addr !142
  store i8 %5, i8* %8, align 1, !insn.addr !142
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !143
  %10 = icmp ult i64 %9, %arg2, !insn.addr !138
  %11 = icmp eq i1 %10, false, !insn.addr !139
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !139
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !139
  br i1 %11, label %dec_label_pc_17e3, label %dec_label_pc_179f, !insn.addr !139

dec_label_pc_179f:                                ; preds = %dec_label_pc_179f.lr.ph, %dec_label_pc_174c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !144
  %13 = add i64 %12, %arg3, !insn.addr !145
  %14 = inttoptr i64 %13 to i32*, !insn.addr !146
  %15 = load i32, i32* %14, align 4, !insn.addr !146
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !147
  %17 = icmp eq i32 %16, 0, !insn.addr !148
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !149
  br i1 %17, label %dec_label_pc_17e3, label %dec_label_pc_17bf, !insn.addr !149

dec_label_pc_17bf:                                ; preds = %dec_label_pc_179f
  %18 = or i64 %12, 4, !insn.addr !150
  %19 = add i64 %18, %arg3, !insn.addr !151
  %20 = inttoptr i64 %19 to i32*, !insn.addr !152
  %21 = load i32, i32* %20, align 4, !insn.addr !152
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !153
  %23 = icmp eq i32 %22, 0, !insn.addr !154
  %24 = icmp eq i1 %23, false, !insn.addr !155
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !155
  br i1 %24, label %dec_label_pc_174c, label %dec_label_pc_17e3, !insn.addr !155

dec_label_pc_17e3:                                ; preds = %dec_label_pc_174c, %dec_label_pc_179f, %dec_label_pc_17bf, %dec_label_pc_171b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !156
  %26 = icmp eq i64 %2, %25, !insn.addr !156
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !157
  br i1 %26, label %dec_label_pc_17fb, label %dec_label_pc_17f6, !insn.addr !157

dec_label_pc_17f6:                                ; preds = %dec_label_pc_17e3
  call void @__stack_chk_fail(), !insn.addr !158
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !158
  br label %dec_label_pc_17fb, !insn.addr !158

dec_label_pc_17fb:                                ; preds = %dec_label_pc_17f6, %dec_label_pc_17e3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !159

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_17e3, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_179f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_17fd:
  ret i64 1, !insn.addr !160
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_180c:
  ret i64 0, !insn.addr !161
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_181b:
  %0 = call i32 @rand(), !insn.addr !162
  %1 = srem i32 %0, 2, !insn.addr !163
  %2 = zext i32 %1 to i64, !insn.addr !164
  ret i64 %2, !insn.addr !165
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_183d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !166
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1848:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !167
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1853:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !168
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_185e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !169
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1869:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1874:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_187f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_188a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_1895:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_18a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_18ab:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_18b6:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_18c1:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_18cc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_18d7:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_18e2:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_18ed:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_18f8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @CWE416_Use_After_Free__malloc_free_struct_05_bad() local_unnamed_addr {
dec_label_pc_1903:
  %rax.0.reg2mem = alloca i64, !insn.addr !184
  %stack_var_-24.0.reg2mem = alloca i64, !insn.addr !184
  %storemerge1.reg2mem = alloca i64, !insn.addr !184
  %0 = load i32, i32* inttoptr (i64 16408 to i32*), align 8, !insn.addr !185
  %1 = icmp eq i32 %0, 0, !insn.addr !186
  store i64 0, i64* %stack_var_-24.0.reg2mem, !insn.addr !187
  br i1 %1, label %dec_label_pc_1995, label %dec_label_pc_1921, !insn.addr !187

dec_label_pc_1921:                                ; preds = %dec_label_pc_1903
  %2 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !188
  %3 = ptrtoint i64* %2 to i64, !insn.addr !188
  %4 = icmp eq i64* %2, null, !insn.addr !189
  %5 = icmp eq i1 %4, false, !insn.addr !190
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !190
  br i1 %5, label %dec_label_pc_194a, label %dec_label_pc_1936, !insn.addr !190

dec_label_pc_1936:                                ; preds = %dec_label_pc_1921
  call void @exit(i32 -1), !insn.addr !191
  unreachable, !insn.addr !191

dec_label_pc_194a:                                ; preds = %dec_label_pc_1921, %dec_label_pc_194a
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %6 = mul i64 %storemerge1.reload, 8, !insn.addr !192
  %7 = add i64 %6, %3, !insn.addr !193
  %8 = inttoptr i64 %7 to i32*, !insn.addr !194
  store i32 1, i32* %8, align 4, !insn.addr !194
  %9 = add i64 %7, 4, !insn.addr !195
  %10 = inttoptr i64 %9 to i32*, !insn.addr !195
  store i32 2, i32* %10, align 4, !insn.addr !195
  %11 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !196
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge1.reg2mem, !insn.addr !197
  br i1 %exitcond, label %dec_label_pc_1989, label %dec_label_pc_194a, !insn.addr !197

dec_label_pc_1989:                                ; preds = %dec_label_pc_194a
  call void @free(i64* %2), !insn.addr !198
  store i64 %3, i64* %stack_var_-24.0.reg2mem, !insn.addr !198
  br label %dec_label_pc_1995, !insn.addr !198

dec_label_pc_1995:                                ; preds = %dec_label_pc_1989, %dec_label_pc_1903
  %12 = load i32, i32* @global_var_4018, align 4, !insn.addr !199
  %13 = icmp eq i32 %12, 0, !insn.addr !200
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !201
  br i1 %13, label %dec_label_pc_19ab, label %dec_label_pc_199f, !insn.addr !201

dec_label_pc_199f:                                ; preds = %dec_label_pc_1995
  %stack_var_-24.0.reload = load i64, i64* %stack_var_-24.0.reg2mem
  %14 = call i64 @printStructLine(i64 %stack_var_-24.0.reload), !insn.addr !202
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !202
  br label %dec_label_pc_19ab, !insn.addr !202

dec_label_pc_19ab:                                ; preds = %dec_label_pc_199f, %dec_label_pc_1995
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !203

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_194a, { 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_19ae:
  %rax.0.reg2mem = alloca i64, !insn.addr !204
  %storemerge1.reg2mem = alloca i64, !insn.addr !204
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !205
  %1 = icmp eq i32 %0, 0, !insn.addr !206
  br i1 %1, label %dec_label_pc_1a40, label %dec_label_pc_19cc, !insn.addr !207

dec_label_pc_19cc:                                ; preds = %dec_label_pc_19ae
  %2 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !208
  %3 = ptrtoint i64* %2 to i64, !insn.addr !208
  %4 = icmp eq i64* %2, null, !insn.addr !209
  %5 = icmp eq i1 %4, false, !insn.addr !210
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !210
  br i1 %5, label %dec_label_pc_19f5, label %dec_label_pc_19e1, !insn.addr !210

dec_label_pc_19e1:                                ; preds = %dec_label_pc_19cc
  call void @exit(i32 -1), !insn.addr !211
  unreachable, !insn.addr !211

dec_label_pc_19f5:                                ; preds = %dec_label_pc_19cc, %dec_label_pc_19f5
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %6 = mul i64 %storemerge1.reload, 8, !insn.addr !212
  %7 = add i64 %6, %3, !insn.addr !213
  %8 = inttoptr i64 %7 to i32*, !insn.addr !214
  store i32 1, i32* %8, align 4, !insn.addr !214
  %9 = add i64 %7, 4, !insn.addr !215
  %10 = inttoptr i64 %9 to i32*, !insn.addr !215
  store i32 2, i32* %10, align 4, !insn.addr !215
  %11 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !216
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge1.reg2mem, !insn.addr !217
  br i1 %exitcond, label %dec_label_pc_1a34, label %dec_label_pc_19f5, !insn.addr !217

dec_label_pc_1a34:                                ; preds = %dec_label_pc_19f5
  call void @free(i64* %2), !insn.addr !218
  br label %dec_label_pc_1a40, !insn.addr !218

dec_label_pc_1a40:                                ; preds = %dec_label_pc_1a34, %dec_label_pc_19ae
  %12 = load i32, i32* @global_var_4038, align 4, !insn.addr !219
  %13 = icmp eq i32 %12, 0, !insn.addr !220
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !221
  br i1 %13, label %dec_label_pc_1a59, label %dec_label_pc_1a4a, !insn.addr !221

dec_label_pc_1a4a:                                ; preds = %dec_label_pc_1a40
  %14 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_2074 to i64)), !insn.addr !222
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !222
  br label %dec_label_pc_1a59, !insn.addr !222

dec_label_pc_1a59:                                ; preds = %dec_label_pc_1a4a, %dec_label_pc_1a40
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !223

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_19f5, { 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1a5c:
  %rax.0.reg2mem = alloca i64, !insn.addr !224
  %storemerge1.reg2mem = alloca i64, !insn.addr !224
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !225
  %1 = icmp eq i32 %0, 0, !insn.addr !226
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !227
  br i1 %1, label %dec_label_pc_1aee, label %dec_label_pc_1a7a, !insn.addr !227

dec_label_pc_1a7a:                                ; preds = %dec_label_pc_1a5c
  %2 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !228
  %3 = ptrtoint i64* %2 to i64, !insn.addr !228
  %4 = icmp eq i64* %2, null, !insn.addr !229
  %5 = icmp eq i1 %4, false, !insn.addr !230
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !230
  br i1 %5, label %dec_label_pc_1aa3, label %dec_label_pc_1a8f, !insn.addr !230

dec_label_pc_1a8f:                                ; preds = %dec_label_pc_1a7a
  call void @exit(i32 -1), !insn.addr !231
  unreachable, !insn.addr !231

dec_label_pc_1aa3:                                ; preds = %dec_label_pc_1a7a, %dec_label_pc_1aa3
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %6 = mul i64 %storemerge1.reload, 8, !insn.addr !232
  %7 = add i64 %6, %3, !insn.addr !233
  %8 = inttoptr i64 %7 to i32*, !insn.addr !234
  store i32 1, i32* %8, align 4, !insn.addr !234
  %9 = add i64 %7, 4, !insn.addr !235
  %10 = inttoptr i64 %9 to i32*, !insn.addr !235
  store i32 2, i32* %10, align 4, !insn.addr !235
  %11 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !236
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge1.reg2mem, !insn.addr !237
  br i1 %exitcond, label %dec_label_pc_1ae2, label %dec_label_pc_1aa3, !insn.addr !237

dec_label_pc_1ae2:                                ; preds = %dec_label_pc_1aa3
  call void @free(i64* %2), !insn.addr !238
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !238
  br label %dec_label_pc_1aee, !insn.addr !238

dec_label_pc_1aee:                                ; preds = %dec_label_pc_1ae2, %dec_label_pc_1a5c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !239

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1aa3, { 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_1af1:
  %rax.0.reg2mem = alloca i64, !insn.addr !240
  %stack_var_-24.0.reg2mem = alloca i64, !insn.addr !240
  %storemerge1.reg2mem = alloca i64, !insn.addr !240
  %0 = load i32, i32* @global_var_4038, align 4, !insn.addr !241
  %1 = icmp eq i32 %0, 0, !insn.addr !242
  br i1 %1, label %dec_label_pc_1b20, label %dec_label_pc_1b0f, !insn.addr !243

dec_label_pc_1b0f:                                ; preds = %dec_label_pc_1af1
  %2 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_2074 to i64)), !insn.addr !244
  store i64 0, i64* %stack_var_-24.0.reg2mem, !insn.addr !245
  br label %dec_label_pc_1b88, !insn.addr !245

dec_label_pc_1b20:                                ; preds = %dec_label_pc_1af1
  %3 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !246
  %4 = ptrtoint i64* %3 to i64, !insn.addr !246
  %5 = icmp eq i64* %3, null, !insn.addr !247
  %6 = icmp eq i1 %5, false, !insn.addr !248
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !248
  br i1 %6, label %dec_label_pc_1b49, label %dec_label_pc_1b35, !insn.addr !248

dec_label_pc_1b35:                                ; preds = %dec_label_pc_1b20
  call void @exit(i32 -1), !insn.addr !249
  unreachable, !insn.addr !249

dec_label_pc_1b49:                                ; preds = %dec_label_pc_1b20, %dec_label_pc_1b49
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %7 = mul i64 %storemerge1.reload, 8, !insn.addr !250
  %8 = add i64 %7, %4, !insn.addr !251
  %9 = inttoptr i64 %8 to i32*, !insn.addr !252
  store i32 1, i32* %9, align 4, !insn.addr !252
  %10 = add i64 %8, 4, !insn.addr !253
  %11 = inttoptr i64 %10 to i32*, !insn.addr !253
  store i32 2, i32* %11, align 4, !insn.addr !253
  %12 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !254
  %exitcond = icmp eq i64 %12, 100
  store i64 %12, i64* %storemerge1.reg2mem, !insn.addr !255
  store i64 %4, i64* %stack_var_-24.0.reg2mem, !insn.addr !255
  br i1 %exitcond, label %dec_label_pc_1b88, label %dec_label_pc_1b49, !insn.addr !255

dec_label_pc_1b88:                                ; preds = %dec_label_pc_1b49, %dec_label_pc_1b0f
  %13 = load i32, i32* @global_var_4018, align 4, !insn.addr !256
  %14 = icmp eq i32 %13, 0, !insn.addr !257
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !258
  br i1 %14, label %dec_label_pc_1b9e, label %dec_label_pc_1b92, !insn.addr !258

dec_label_pc_1b92:                                ; preds = %dec_label_pc_1b88
  %stack_var_-24.0.reload = load i64, i64* %stack_var_-24.0.reg2mem
  %15 = call i64 @printStructLine(i64 %stack_var_-24.0.reload), !insn.addr !259
  store i64 %15, i64* %rax.0.reg2mem, !insn.addr !259
  br label %dec_label_pc_1b9e, !insn.addr !259

dec_label_pc_1b9e:                                ; preds = %dec_label_pc_1b92, %dec_label_pc_1b88
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !260

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32* @global_var_4038, { 1, 0 }
  uselistorder label %dec_label_pc_1b49, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_1ba1:
  %rax.0.reg2mem = alloca i64, !insn.addr !261
  %storemerge1.reg2mem = alloca i64, !insn.addr !261
  %0 = load i32, i32* @global_var_4018, align 4
  %1 = icmp eq i32 %0, 0, !insn.addr !262
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !263
  br i1 %1, label %dec_label_pc_1c3d, label %dec_label_pc_1bbf, !insn.addr !263

dec_label_pc_1bbf:                                ; preds = %dec_label_pc_1ba1
  %2 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !264
  %3 = ptrtoint i64* %2 to i64, !insn.addr !264
  %4 = icmp eq i64* %2, null, !insn.addr !265
  %5 = icmp eq i1 %4, false, !insn.addr !266
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !266
  br i1 %5, label %dec_label_pc_1be8, label %dec_label_pc_1bd4, !insn.addr !266

dec_label_pc_1bd4:                                ; preds = %dec_label_pc_1bbf
  call void @exit(i32 -1), !insn.addr !267
  unreachable, !insn.addr !267

dec_label_pc_1be8:                                ; preds = %dec_label_pc_1bbf, %dec_label_pc_1be8
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %6 = mul i64 %storemerge1.reload, 8, !insn.addr !268
  %7 = add i64 %6, %3, !insn.addr !269
  %8 = inttoptr i64 %7 to i32*, !insn.addr !270
  store i32 1, i32* %8, align 4, !insn.addr !270
  %9 = add i64 %7, 4, !insn.addr !271
  %10 = inttoptr i64 %9 to i32*, !insn.addr !271
  store i32 2, i32* %10, align 4, !insn.addr !271
  %11 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !272
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge1.reg2mem, !insn.addr !273
  br i1 %exitcond, label %dec_label_pc_1c27, label %dec_label_pc_1be8, !insn.addr !273

dec_label_pc_1c27:                                ; preds = %dec_label_pc_1be8
  %.pr = load i32, i32* @global_var_4018, align 4
  %12 = icmp eq i32 %.pr, 0, !insn.addr !274
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !275
  br i1 %12, label %dec_label_pc_1c3d, label %dec_label_pc_1c31, !insn.addr !275

dec_label_pc_1c31:                                ; preds = %dec_label_pc_1c27
  %13 = call i64 @printStructLine(i64 %3), !insn.addr !276
  store i64 %13, i64* %rax.0.reg2mem, !insn.addr !276
  br label %dec_label_pc_1c3d, !insn.addr !276

dec_label_pc_1c3d:                                ; preds = %dec_label_pc_1ba1, %dec_label_pc_1c31, %dec_label_pc_1c27
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !277

; uselistorder directives
  uselistorder i64 %3, { 1, 0 }
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 3, 1 }
  uselistorder i64 (i64)* @printStructLine, { 2, 1, 0 }
  uselistorder i64 1, { 2, 3, 4, 5, 6, 0, 7, 1, 8, 9 }
  uselistorder i32 2, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64 4, { 1, 2, 3, 4, 5, 0, 6 }
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 8, 0, 9, 10, 1, 11 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 0, { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 0 }
  uselistorder i32* @global_var_4018, { 0, 5, 4, 3, 2, 1 }
  uselistorder label %dec_label_pc_1c3d, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1be8, { 1, 0 }
}

define i64 @CWE416_Use_After_Free__malloc_free_struct_05_good() local_unnamed_addr {
dec_label_pc_1c40:
  %0 = call i64 @goodB2G1(), !insn.addr !278
  %1 = call i64 @goodB2G2(), !insn.addr !279
  %2 = call i64 @goodG2B1(), !insn.addr !280
  %3 = call i64 @goodG2B2(), !insn.addr !281
  ret i64 %3, !insn.addr !282
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1c73:
  %0 = call i32 @time(i32* null), !insn.addr !283
  call void @srand(i32 %0), !insn.addr !284
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_2089 to i64)), !insn.addr !285
  %2 = call i64 @CWE416_Use_After_Free__malloc_free_struct_05_good(), !insn.addr !286
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_209b to i64)), !insn.addr !287
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20ab to i64)), !insn.addr !288
  %5 = call i64 @CWE416_Use_After_Free__malloc_free_struct_05_bad(), !insn.addr !289
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20bc to i64)), !insn.addr !290
  ret i64 0, !insn.addr !291

; uselistorder directives
  uselistorder i64 0, { 20, 1, 2, 0, 3, 5, 4, 7, 6, 8, 9, 10, 12, 11, 21, 28, 29, 14, 13, 25, 15, 16, 26, 30, 31, 17, 27, 32, 33, 34, 35, 36, 37, 18, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 22, 23, 53, 54, 55, 24, 19, 56, 52 }
  uselistorder i64 (i64)* @printLine, { 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1cf0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !292

; uselistorder directives
  uselistorder i32 1, { 22, 51, 25, 24, 52, 28, 27, 26, 53, 30, 29, 54, 32, 31, 55, 35, 34, 33, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 38, 37, 36, 23, 47, 41, 40, 39, 42, 3, 1, 48, 43, 0, 44, 45, 2, 50, 46, 49 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4372}
!7 = !{i64 4388}
!8 = !{i64 4404}
!9 = !{i64 4420}
!10 = !{i64 4436}
!11 = !{i64 4452}
!12 = !{i64 4468}
!13 = !{i64 4484}
!14 = !{i64 4500}
!15 = !{i64 4516}
!16 = !{i64 4532}
!17 = !{i64 4548}
!18 = !{i64 4564}
!19 = !{i64 4580}
!20 = !{i64 4596}
!21 = !{i64 4639}
!22 = !{i64 4645}
!23 = !{i64 4696}
!24 = !{i64 4760}
!25 = !{i64 4772}
!26 = !{i64 4779}
!27 = !{i64 4782}
!28 = !{i64 4793}
!29 = !{i64 4795}
!30 = !{i64 4802}
!31 = !{i64 4807}
!32 = !{i64 4812}
!33 = !{i64 4820}
!34 = !{i64 4824}
!35 = !{i64 4836}
!36 = !{i64 4841}
!37 = !{i64 4857}
!38 = !{i64 4862}
!39 = !{i64 4871}
!40 = !{i64 4878}
!41 = !{i64 4879}
!42 = !{i64 4895}
!43 = !{i64 4900}
!44 = !{i64 4924}
!45 = !{i64 4931}
!46 = !{i64 4950}
!47 = !{i64 4967}
!48 = !{i64 4974}
!49 = !{i64 5014}
!50 = !{i64 5021}
!51 = !{i64 5034}
!52 = !{i64 5039}
!53 = !{i64 5043}
!54 = !{i64 5048}
!55 = !{i64 5053}
!56 = !{i64 5073}
!57 = !{i64 5080}
!58 = !{i64 5119}
!59 = !{i64 5126}
!60 = !{i64 5165}
!61 = !{i64 5172}
!62 = !{i64 5211}
!63 = !{i64 5218}
!64 = !{i64 5233}
!65 = !{i64 5240}
!66 = !{i64 5257}
!67 = !{i64 5264}
!68 = !{i64 5265}
!69 = !{i64 5280}
!70 = !{i64 5298}
!71 = !{i64 5330}
!72 = !{i64 5340}
!73 = !{i64 5349}
!74 = !{i64 5351}
!75 = !{i64 5357}
!76 = !{i64 5370}
!77 = !{i64 5393}
!78 = !{i64 5400}
!79 = !{i64 5415}
!80 = !{i64 5422}
!81 = !{i64 5439}
!82 = !{i64 5446}
!83 = !{i64 5459}
!84 = !{i64 5468}
!85 = !{i64 5488}
!86 = !{i64 5495}
!87 = !{i64 5516}
!88 = !{i64 5525}
!89 = !{i64 5542}
!90 = !{i64 5549}
!91 = !{i64 5550}
!92 = !{i64 5628}
!93 = !{i64 5632}
!94 = !{i64 5588}
!95 = !{i64 5591}
!96 = !{i64 5597}
!97 = !{i64 5614}
!98 = !{i64 5619}
!99 = !{i64 5644}
!100 = !{i64 5651}
!101 = !{i64 5652}
!102 = !{i64 5676}
!103 = !{i64 5774}
!104 = !{i64 5778}
!105 = !{i64 5742}
!106 = !{i64 5747}
!107 = !{i64 5758}
!108 = !{i64 5763}
!109 = !{i64 5765}
!110 = !{i64 5780}
!111 = !{i64 5785}
!112 = !{i64 5792}
!113 = !{i64 5800}
!114 = !{i64 5803}
!115 = !{i64 5806}
!116 = !{i64 5810}
!117 = !{i64 5813}
!118 = !{i64 5816}
!119 = !{i64 5827}
!120 = !{i64 5829}
!121 = !{i64 5831}
!122 = !{i64 5836}
!123 = !{i64 5846}
!124 = !{i64 5854}
!125 = !{i64 5857}
!126 = !{i64 5860}
!127 = !{i64 5864}
!128 = !{i64 5867}
!129 = !{i64 5870}
!130 = !{i64 5881}
!131 = !{i64 5883}
!132 = !{i64 5897}
!133 = !{i64 5906}
!134 = !{i64 5908}
!135 = !{i64 5914}
!136 = !{i64 5915}
!137 = !{i64 5939}
!138 = !{i64 6041}
!139 = !{i64 6045}
!140 = !{i64 6009}
!141 = !{i64 6025}
!142 = !{i64 6030}
!143 = !{i64 6032}
!144 = !{i64 6051}
!145 = !{i64 6063}
!146 = !{i64 6066}
!147 = !{i64 6070}
!148 = !{i64 6075}
!149 = !{i64 6077}
!150 = !{i64 6087}
!151 = !{i64 6095}
!152 = !{i64 6098}
!153 = !{i64 6102}
!154 = !{i64 6107}
!155 = !{i64 6109}
!156 = !{i64 6123}
!157 = !{i64 6132}
!158 = !{i64 6134}
!159 = !{i64 6140}
!160 = !{i64 6155}
!161 = !{i64 6170}
!162 = !{i64 6179}
!163 = !{i64 6199}
!164 = !{i64 6201}
!165 = !{i64 6204}
!166 = !{i64 6215}
!167 = !{i64 6226}
!168 = !{i64 6237}
!169 = !{i64 6248}
!170 = !{i64 6259}
!171 = !{i64 6270}
!172 = !{i64 6281}
!173 = !{i64 6292}
!174 = !{i64 6303}
!175 = !{i64 6314}
!176 = !{i64 6325}
!177 = !{i64 6336}
!178 = !{i64 6347}
!179 = !{i64 6358}
!180 = !{i64 6369}
!181 = !{i64 6380}
!182 = !{i64 6391}
!183 = !{i64 6402}
!184 = !{i64 6403}
!185 = !{i64 6423}
!186 = !{i64 6429}
!187 = !{i64 6431}
!188 = !{i64 6438}
!189 = !{i64 6447}
!190 = !{i64 6452}
!191 = !{i64 6459}
!192 = !{i64 6478}
!193 = !{i64 6490}
!194 = !{i64 6493}
!195 = !{i64 6518}
!196 = !{i64 6525}
!197 = !{i64 6535}
!198 = !{i64 6544}
!199 = !{i64 6549}
!200 = !{i64 6555}
!201 = !{i64 6557}
!202 = !{i64 6566}
!203 = !{i64 6573}
!204 = !{i64 6574}
!205 = !{i64 6594}
!206 = !{i64 6600}
!207 = !{i64 6602}
!208 = !{i64 6609}
!209 = !{i64 6618}
!210 = !{i64 6623}
!211 = !{i64 6630}
!212 = !{i64 6649}
!213 = !{i64 6661}
!214 = !{i64 6664}
!215 = !{i64 6689}
!216 = !{i64 6696}
!217 = !{i64 6706}
!218 = !{i64 6715}
!219 = !{i64 6720}
!220 = !{i64 6726}
!221 = !{i64 6728}
!222 = !{i64 6740}
!223 = !{i64 6747}
!224 = !{i64 6748}
!225 = !{i64 6768}
!226 = !{i64 6774}
!227 = !{i64 6776}
!228 = !{i64 6783}
!229 = !{i64 6792}
!230 = !{i64 6797}
!231 = !{i64 6804}
!232 = !{i64 6823}
!233 = !{i64 6835}
!234 = !{i64 6838}
!235 = !{i64 6863}
!236 = !{i64 6870}
!237 = !{i64 6880}
!238 = !{i64 6889}
!239 = !{i64 6896}
!240 = !{i64 6897}
!241 = !{i64 6917}
!242 = !{i64 6923}
!243 = !{i64 6925}
!244 = !{i64 6937}
!245 = !{i64 6942}
!246 = !{i64 6949}
!247 = !{i64 6958}
!248 = !{i64 6963}
!249 = !{i64 6970}
!250 = !{i64 6989}
!251 = !{i64 7001}
!252 = !{i64 7004}
!253 = !{i64 7029}
!254 = !{i64 7036}
!255 = !{i64 7046}
!256 = !{i64 7048}
!257 = !{i64 7054}
!258 = !{i64 7056}
!259 = !{i64 7065}
!260 = !{i64 7072}
!261 = !{i64 7073}
!262 = !{i64 7099}
!263 = !{i64 7101}
!264 = !{i64 7108}
!265 = !{i64 7117}
!266 = !{i64 7122}
!267 = !{i64 7129}
!268 = !{i64 7148}
!269 = !{i64 7160}
!270 = !{i64 7163}
!271 = !{i64 7188}
!272 = !{i64 7195}
!273 = !{i64 7205}
!274 = !{i64 7213}
!275 = !{i64 7215}
!276 = !{i64 7224}
!277 = !{i64 7231}
!278 = !{i64 7245}
!279 = !{i64 7255}
!280 = !{i64 7265}
!281 = !{i64 7275}
!282 = !{i64 7282}
!283 = !{i64 7307}
!284 = !{i64 7314}
!285 = !{i64 7329}
!286 = !{i64 7339}
!287 = !{i64 7354}
!288 = !{i64 7369}
!289 = !{i64 7379}
!290 = !{i64 7394}
!291 = !{i64 7405}
!292 = !{i64 7420}
