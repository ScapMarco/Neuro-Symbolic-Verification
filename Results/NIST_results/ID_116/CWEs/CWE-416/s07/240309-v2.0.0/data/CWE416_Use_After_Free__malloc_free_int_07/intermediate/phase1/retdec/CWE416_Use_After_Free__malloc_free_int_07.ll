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
@global_var_4018 = local_unnamed_addr global i32 5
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
  %3 = call i32 @__libc_start_main(i64 7165, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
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
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 10, 7, 8, 11, 9, 12, 6, 5, 4, 3, 2, 13 }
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
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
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

define i64 @CWE416_Use_After_Free__malloc_free_int_07_bad() local_unnamed_addr {
dec_label_pc_1903:
  %rax.0.reg2mem = alloca i64, !insn.addr !184
  %stack_var_-24.0.reg2mem = alloca i32*, !insn.addr !184
  %storemerge1.reg2mem = alloca i64, !insn.addr !184
  %0 = load i32, i32* inttoptr (i64 16408 to i32*), align 8, !insn.addr !185
  %1 = icmp eq i32 %0, 5, !insn.addr !186
  %2 = icmp eq i1 %1, false, !insn.addr !187
  store i32* null, i32** %stack_var_-24.0.reg2mem, !insn.addr !187
  br i1 %2, label %dec_label_pc_197c, label %dec_label_pc_1922, !insn.addr !187

dec_label_pc_1922:                                ; preds = %dec_label_pc_1903
  %3 = call i64* @malloc(i32 400), !insn.addr !188
  %4 = ptrtoint i64* %3 to i64, !insn.addr !188
  %5 = icmp eq i64* %3, null, !insn.addr !189
  %6 = icmp eq i1 %5, false, !insn.addr !190
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !190
  br i1 %6, label %dec_label_pc_194b, label %dec_label_pc_1937, !insn.addr !190

dec_label_pc_1937:                                ; preds = %dec_label_pc_1922
  call void @exit(i32 -1), !insn.addr !191
  unreachable, !insn.addr !191

dec_label_pc_194b:                                ; preds = %dec_label_pc_1922, %dec_label_pc_194b
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %7 = mul i64 %storemerge1.reload, 4, !insn.addr !192
  %8 = add i64 %7, %4, !insn.addr !193
  %9 = inttoptr i64 %8 to i32*, !insn.addr !194
  store i32 5, i32* %9, align 4, !insn.addr !194
  %10 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !195
  %exitcond = icmp eq i64 %10, 100
  store i64 %10, i64* %storemerge1.reg2mem, !insn.addr !196
  br i1 %exitcond, label %dec_label_pc_1970, label %dec_label_pc_194b, !insn.addr !196

dec_label_pc_1970:                                ; preds = %dec_label_pc_194b
  call void @free(i64* %3), !insn.addr !197
  %phitmp = bitcast i64* %3 to i32*
  store i32* %phitmp, i32** %stack_var_-24.0.reg2mem, !insn.addr !197
  br label %dec_label_pc_197c, !insn.addr !197

dec_label_pc_197c:                                ; preds = %dec_label_pc_1970, %dec_label_pc_1903
  %11 = load i32, i32* @global_var_4018, align 4, !insn.addr !198
  %12 = zext i32 %11 to i64, !insn.addr !198
  %13 = icmp eq i32 %11, 5, !insn.addr !199
  %14 = icmp eq i1 %13, false, !insn.addr !200
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !200
  br i1 %14, label %dec_label_pc_1994, label %dec_label_pc_1987, !insn.addr !200

dec_label_pc_1987:                                ; preds = %dec_label_pc_197c
  %stack_var_-24.0.reload = load i32*, i32** %stack_var_-24.0.reg2mem
  %15 = load i32, i32* %stack_var_-24.0.reload, align 4, !insn.addr !201
  %16 = zext i32 %15 to i64, !insn.addr !202
  %17 = call i64 @printIntLine(i64 %16), !insn.addr !203
  store i64 %17, i64* %rax.0.reg2mem, !insn.addr !203
  br label %dec_label_pc_1994, !insn.addr !203

dec_label_pc_1994:                                ; preds = %dec_label_pc_1987, %dec_label_pc_197c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !204

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_194b, { 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1997:
  %rax.0.reg2mem = alloca i64, !insn.addr !205
  %.reg2mem = alloca i32, !insn.addr !205
  %storemerge1.reg2mem = alloca i64, !insn.addr !205
  %0 = load i32, i32* @global_var_4018, align 4
  %1 = icmp eq i32 %0, 5, !insn.addr !206
  %2 = icmp eq i1 %1, false, !insn.addr !207
  store i32 %0, i32* %.reg2mem, !insn.addr !207
  br i1 %2, label %dec_label_pc_1a10, label %dec_label_pc_19b6, !insn.addr !207

dec_label_pc_19b6:                                ; preds = %dec_label_pc_1997
  %3 = call i64* @malloc(i32 400), !insn.addr !208
  %4 = ptrtoint i64* %3 to i64, !insn.addr !208
  %5 = icmp eq i64* %3, null, !insn.addr !209
  %6 = icmp eq i1 %5, false, !insn.addr !210
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !210
  br i1 %6, label %dec_label_pc_19df, label %dec_label_pc_19cb, !insn.addr !210

dec_label_pc_19cb:                                ; preds = %dec_label_pc_19b6
  call void @exit(i32 -1), !insn.addr !211
  unreachable, !insn.addr !211

dec_label_pc_19df:                                ; preds = %dec_label_pc_19b6, %dec_label_pc_19df
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %7 = mul i64 %storemerge1.reload, 4, !insn.addr !212
  %8 = add i64 %7, %4, !insn.addr !213
  %9 = inttoptr i64 %8 to i32*, !insn.addr !214
  store i32 5, i32* %9, align 4, !insn.addr !214
  %10 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !215
  %exitcond = icmp eq i64 %10, 100
  store i64 %10, i64* %storemerge1.reg2mem, !insn.addr !216
  br i1 %exitcond, label %dec_label_pc_1a04, label %dec_label_pc_19df, !insn.addr !216

dec_label_pc_1a04:                                ; preds = %dec_label_pc_19df
  call void @free(i64* %3), !insn.addr !217
  %.pr = load i32, i32* @global_var_4018, align 4
  store i32 %.pr, i32* %.reg2mem, !insn.addr !217
  br label %dec_label_pc_1a10, !insn.addr !217

dec_label_pc_1a10:                                ; preds = %dec_label_pc_1a04, %dec_label_pc_1997
  %.reload = load i32, i32* %.reg2mem, !insn.addr !218
  %11 = icmp eq i32 %.reload, 5, !insn.addr !219
  store i64 5, i64* %rax.0.reg2mem, !insn.addr !220
  br i1 %11, label %dec_label_pc_1a2a, label %dec_label_pc_1a1b, !insn.addr !220

dec_label_pc_1a1b:                                ; preds = %dec_label_pc_1a10
  %12 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_2074 to i64)), !insn.addr !221
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !221
  br label %dec_label_pc_1a2a, !insn.addr !221

dec_label_pc_1a2a:                                ; preds = %dec_label_pc_1a1b, %dec_label_pc_1a10
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !222

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_19df, { 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1a2d:
  %rax.0.reg2mem = alloca i64, !insn.addr !223
  %storemerge1.reg2mem = alloca i64, !insn.addr !223
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !224
  %1 = zext i32 %0 to i64, !insn.addr !224
  %2 = icmp eq i32 %0, 5, !insn.addr !225
  %3 = icmp eq i1 %2, false, !insn.addr !226
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !226
  br i1 %3, label %dec_label_pc_1aa6, label %dec_label_pc_1a4c, !insn.addr !226

dec_label_pc_1a4c:                                ; preds = %dec_label_pc_1a2d
  %4 = call i64* @malloc(i32 400), !insn.addr !227
  %5 = ptrtoint i64* %4 to i64, !insn.addr !227
  %6 = icmp eq i64* %4, null, !insn.addr !228
  %7 = icmp eq i1 %6, false, !insn.addr !229
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !229
  br i1 %7, label %dec_label_pc_1a75, label %dec_label_pc_1a61, !insn.addr !229

dec_label_pc_1a61:                                ; preds = %dec_label_pc_1a4c
  call void @exit(i32 -1), !insn.addr !230
  unreachable, !insn.addr !230

dec_label_pc_1a75:                                ; preds = %dec_label_pc_1a4c, %dec_label_pc_1a75
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %8 = mul i64 %storemerge1.reload, 4, !insn.addr !231
  %9 = add i64 %8, %5, !insn.addr !232
  %10 = inttoptr i64 %9 to i32*, !insn.addr !233
  store i32 5, i32* %10, align 4, !insn.addr !233
  %11 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !234
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge1.reg2mem, !insn.addr !235
  br i1 %exitcond, label %dec_label_pc_1a9a, label %dec_label_pc_1a75, !insn.addr !235

dec_label_pc_1a9a:                                ; preds = %dec_label_pc_1a75
  call void @free(i64* %4), !insn.addr !236
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !236
  br label %dec_label_pc_1aa6, !insn.addr !236

dec_label_pc_1aa6:                                ; preds = %dec_label_pc_1a9a, %dec_label_pc_1a2d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !237

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1a75, { 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_1aa9:
  %rax.0.reg2mem = alloca i64, !insn.addr !238
  %stack_var_-24.0.reg2mem = alloca i32*, !insn.addr !238
  %storemerge2.reg2mem = alloca i64, !insn.addr !238
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !239
  %1 = icmp eq i32 %0, 5, !insn.addr !240
  br i1 %1, label %dec_label_pc_1ad9, label %dec_label_pc_1ac8, !insn.addr !241

dec_label_pc_1ac8:                                ; preds = %dec_label_pc_1aa9
  %2 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_2074 to i64)), !insn.addr !242
  store i32* null, i32** %stack_var_-24.0.reg2mem, !insn.addr !243
  br label %dec_label_pc_1b27, !insn.addr !243

dec_label_pc_1ad9:                                ; preds = %dec_label_pc_1aa9
  %3 = call i64* @malloc(i32 400), !insn.addr !244
  %4 = icmp eq i64* %3, null, !insn.addr !245
  %5 = icmp eq i1 %4, false, !insn.addr !246
  br i1 %5, label %dec_label_pc_1b20.preheader, label %dec_label_pc_1aee, !insn.addr !246

dec_label_pc_1b20.preheader:                      ; preds = %dec_label_pc_1ad9
  %6 = bitcast i64* %3 to i32*
  %7 = ptrtoint i64* %3 to i64, !insn.addr !247
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_1b02

dec_label_pc_1aee:                                ; preds = %dec_label_pc_1ad9
  call void @exit(i32 -1), !insn.addr !248
  unreachable, !insn.addr !248

dec_label_pc_1b02:                                ; preds = %dec_label_pc_1b02, %dec_label_pc_1b20.preheader
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %8 = mul i64 %storemerge2.reload, 4, !insn.addr !249
  %9 = add i64 %8, %7, !insn.addr !250
  %10 = inttoptr i64 %9 to i32*, !insn.addr !251
  store i32 5, i32* %10, align 4, !insn.addr !251
  %11 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !252
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge2.reg2mem, !insn.addr !253
  store i32* %6, i32** %stack_var_-24.0.reg2mem, !insn.addr !253
  br i1 %exitcond, label %dec_label_pc_1b27, label %dec_label_pc_1b02, !insn.addr !253

dec_label_pc_1b27:                                ; preds = %dec_label_pc_1b02, %dec_label_pc_1ac8
  %12 = load i32, i32* @global_var_4018, align 4, !insn.addr !254
  %13 = zext i32 %12 to i64, !insn.addr !254
  %14 = icmp eq i32 %12, 5, !insn.addr !255
  %15 = icmp eq i1 %14, false, !insn.addr !256
  store i64 %13, i64* %rax.0.reg2mem, !insn.addr !256
  br i1 %15, label %dec_label_pc_1b3f, label %dec_label_pc_1b32, !insn.addr !256

dec_label_pc_1b32:                                ; preds = %dec_label_pc_1b27
  %stack_var_-24.0.reload = load i32*, i32** %stack_var_-24.0.reg2mem
  %16 = load i32, i32* %stack_var_-24.0.reload, align 4, !insn.addr !257
  %17 = zext i32 %16 to i64, !insn.addr !258
  %18 = call i64 @printIntLine(i64 %17), !insn.addr !259
  store i64 %18, i64* %rax.0.reg2mem, !insn.addr !259
  br label %dec_label_pc_1b3f, !insn.addr !259

dec_label_pc_1b3f:                                ; preds = %dec_label_pc_1b32, %dec_label_pc_1b27
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !260

; uselistorder directives
  uselistorder i64* %3, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_1b42:
  %rax.0.reg2mem = alloca i64, !insn.addr !261
  %stack_var_-24.0.reg2mem = alloca i32*, !insn.addr !261
  %.reg2mem = alloca i32, !insn.addr !261
  %storemerge2.reg2mem = alloca i64, !insn.addr !261
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !262
  %1 = icmp eq i32 %0, 5, !insn.addr !263
  %2 = icmp eq i1 %1, false, !insn.addr !264
  store i32 %0, i32* %.reg2mem, !insn.addr !264
  store i32* null, i32** %stack_var_-24.0.reg2mem, !insn.addr !264
  br i1 %2, label %dec_label_pc_1baf, label %dec_label_pc_1b61, !insn.addr !264

dec_label_pc_1b61:                                ; preds = %dec_label_pc_1b42
  %3 = call i64* @malloc(i32 400), !insn.addr !265
  %4 = icmp eq i64* %3, null, !insn.addr !266
  %5 = icmp eq i1 %4, false, !insn.addr !267
  br i1 %5, label %dec_label_pc_1ba8.preheader, label %dec_label_pc_1b76, !insn.addr !267

dec_label_pc_1ba8.preheader:                      ; preds = %dec_label_pc_1b61
  %6 = bitcast i64* %3 to i32*
  %7 = ptrtoint i64* %3 to i64, !insn.addr !268
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_1b8a

dec_label_pc_1b76:                                ; preds = %dec_label_pc_1b61
  call void @exit(i32 -1), !insn.addr !269
  unreachable, !insn.addr !269

dec_label_pc_1b8a:                                ; preds = %dec_label_pc_1b8a, %dec_label_pc_1ba8.preheader
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %8 = mul i64 %storemerge2.reload, 4, !insn.addr !270
  %9 = add i64 %8, %7, !insn.addr !271
  %10 = inttoptr i64 %9 to i32*, !insn.addr !272
  store i32 5, i32* %10, align 4, !insn.addr !272
  %11 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !273
  %exitcond = icmp eq i64 %11, 100
  store i64 %11, i64* %storemerge2.reg2mem, !insn.addr !274
  br i1 %exitcond, label %dec_label_pc_1baf.loopexit, label %dec_label_pc_1b8a, !insn.addr !274

dec_label_pc_1baf.loopexit:                       ; preds = %dec_label_pc_1b8a
  %.pre = load i32, i32* @global_var_4018, align 4
  store i32 %.pre, i32* %.reg2mem
  store i32* %6, i32** %stack_var_-24.0.reg2mem
  br label %dec_label_pc_1baf

dec_label_pc_1baf:                                ; preds = %dec_label_pc_1baf.loopexit, %dec_label_pc_1b42
  %.reload = load i32, i32* %.reg2mem, !insn.addr !275
  %12 = zext i32 %.reload to i64, !insn.addr !275
  %13 = icmp eq i32 %.reload, 5, !insn.addr !276
  %14 = icmp eq i1 %13, false, !insn.addr !277
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !277
  br i1 %14, label %dec_label_pc_1bc7, label %dec_label_pc_1bba, !insn.addr !277

dec_label_pc_1bba:                                ; preds = %dec_label_pc_1baf
  %stack_var_-24.0.reload = load i32*, i32** %stack_var_-24.0.reg2mem
  %15 = load i32, i32* %stack_var_-24.0.reload, align 4, !insn.addr !278
  %16 = zext i32 %15 to i64, !insn.addr !279
  %17 = call i64 @printIntLine(i64 %16), !insn.addr !280
  store i64 %17, i64* %rax.0.reg2mem, !insn.addr !280
  br label %dec_label_pc_1bc7, !insn.addr !280

dec_label_pc_1bc7:                                ; preds = %dec_label_pc_1bba, %dec_label_pc_1baf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !281

; uselistorder directives
  uselistorder i64* %3, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i64 (i64)* @printIntLine, { 2, 1, 0 }
  uselistorder i64 1, { 2, 3, 4, 5, 6, 0, 7, 1, 8, 9 }
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0, 16, 17, 1, 18 }
  uselistorder i32 5, { 0, 10, 1, 2, 11, 3, 12, 4, 5, 13, 6, 7, 14, 8, 9 }
  uselistorder i32* @global_var_4018, { 0, 7, 6, 5, 4, 1, 3, 2 }
}

define i64 @CWE416_Use_After_Free__malloc_free_int_07_good() local_unnamed_addr {
dec_label_pc_1bca:
  %0 = call i64 @goodB2G1(), !insn.addr !282
  %1 = call i64 @goodB2G2(), !insn.addr !283
  %2 = call i64 @goodG2B1(), !insn.addr !284
  %3 = call i64 @goodG2B2(), !insn.addr !285
  ret i64 %3, !insn.addr !286
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1bfd:
  %0 = call i32 @time(i32* null), !insn.addr !287
  call void @srand(i32 %0), !insn.addr !288
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_2089 to i64)), !insn.addr !289
  %2 = call i64 @CWE416_Use_After_Free__malloc_free_int_07_good(), !insn.addr !290
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_209b to i64)), !insn.addr !291
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20ab to i64)), !insn.addr !292
  %5 = call i64 @CWE416_Use_After_Free__malloc_free_int_07_bad(), !insn.addr !293
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20bc to i64)), !insn.addr !294
  ret i64 0, !insn.addr !295

; uselistorder directives
  uselistorder i64 0, { 12, 0, 1, 2, 3, 4, 13, 20, 21, 6, 5, 17, 7, 8, 18, 22, 23, 9, 19, 24, 25, 26, 27, 28, 29, 10, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 14, 15, 45, 46, 47, 16, 11, 48, 44 }
  uselistorder i64 (i64)* @printLine, { 5, 4, 3, 2, 1, 0 }
  uselistorder i32* null, { 3, 0, 1, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1c78:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !296

; uselistorder directives
  uselistorder i32 1, { 22, 27, 26, 25, 24, 30, 29, 28, 32, 31, 35, 34, 33, 38, 37, 36, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 41, 40, 39, 23, 50, 44, 43, 42, 45, 3, 1, 51, 46, 0, 47, 48, 2, 52, 49 }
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
!187 = !{i64 6432}
!188 = !{i64 6439}
!189 = !{i64 6448}
!190 = !{i64 6453}
!191 = !{i64 6460}
!192 = !{i64 6479}
!193 = !{i64 6491}
!194 = !{i64 6494}
!195 = !{i64 6500}
!196 = !{i64 6510}
!197 = !{i64 6519}
!198 = !{i64 6524}
!199 = !{i64 6530}
!200 = !{i64 6533}
!201 = !{i64 6539}
!202 = !{i64 6541}
!203 = !{i64 6543}
!204 = !{i64 6550}
!205 = !{i64 6551}
!206 = !{i64 6577}
!207 = !{i64 6580}
!208 = !{i64 6587}
!209 = !{i64 6596}
!210 = !{i64 6601}
!211 = !{i64 6608}
!212 = !{i64 6627}
!213 = !{i64 6639}
!214 = !{i64 6642}
!215 = !{i64 6648}
!216 = !{i64 6658}
!217 = !{i64 6667}
!218 = !{i64 6672}
!219 = !{i64 6678}
!220 = !{i64 6681}
!221 = !{i64 6693}
!222 = !{i64 6700}
!223 = !{i64 6701}
!224 = !{i64 6721}
!225 = !{i64 6727}
!226 = !{i64 6730}
!227 = !{i64 6737}
!228 = !{i64 6746}
!229 = !{i64 6751}
!230 = !{i64 6758}
!231 = !{i64 6777}
!232 = !{i64 6789}
!233 = !{i64 6792}
!234 = !{i64 6798}
!235 = !{i64 6808}
!236 = !{i64 6817}
!237 = !{i64 6824}
!238 = !{i64 6825}
!239 = !{i64 6845}
!240 = !{i64 6851}
!241 = !{i64 6854}
!242 = !{i64 6866}
!243 = !{i64 6871}
!244 = !{i64 6878}
!245 = !{i64 6887}
!246 = !{i64 6892}
!247 = !{i64 6926}
!248 = !{i64 6899}
!249 = !{i64 6918}
!250 = !{i64 6930}
!251 = !{i64 6933}
!252 = !{i64 6939}
!253 = !{i64 6949}
!254 = !{i64 6951}
!255 = !{i64 6957}
!256 = !{i64 6960}
!257 = !{i64 6966}
!258 = !{i64 6968}
!259 = !{i64 6970}
!260 = !{i64 6977}
!261 = !{i64 6978}
!262 = !{i64 6998}
!263 = !{i64 7004}
!264 = !{i64 7007}
!265 = !{i64 7014}
!266 = !{i64 7023}
!267 = !{i64 7028}
!268 = !{i64 7062}
!269 = !{i64 7035}
!270 = !{i64 7054}
!271 = !{i64 7066}
!272 = !{i64 7069}
!273 = !{i64 7075}
!274 = !{i64 7085}
!275 = !{i64 7087}
!276 = !{i64 7093}
!277 = !{i64 7096}
!278 = !{i64 7102}
!279 = !{i64 7104}
!280 = !{i64 7106}
!281 = !{i64 7113}
!282 = !{i64 7127}
!283 = !{i64 7137}
!284 = !{i64 7147}
!285 = !{i64 7157}
!286 = !{i64 7164}
!287 = !{i64 7189}
!288 = !{i64 7196}
!289 = !{i64 7211}
!290 = !{i64 7221}
!291 = !{i64 7236}
!292 = !{i64 7251}
!293 = !{i64 7261}
!294 = !{i64 7276}
!295 = !{i64 7287}
!296 = !{i64 7300}
