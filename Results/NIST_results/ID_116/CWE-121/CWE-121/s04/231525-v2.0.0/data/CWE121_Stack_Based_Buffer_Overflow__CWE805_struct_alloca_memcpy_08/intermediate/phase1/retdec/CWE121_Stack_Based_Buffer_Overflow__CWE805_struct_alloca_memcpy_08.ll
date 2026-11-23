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
@global_var_350 = local_unnamed_addr global i64 3
@global_var_328 = constant [12 x i8] c"x86-64.so.2\00"
@global_var_2074 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_2089 = constant [18 x i8] c"Calling good()...\00"
@global_var_209b = constant [16 x i8] c"Finished good()\00"
@global_var_20ab = constant [17 x i8] c"Calling bad()...\00"
@global_var_20bc = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_2051 = external constant i8*
@global_var_320 = constant i32 1768697188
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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1110(i32 %wc) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140(i32 %seed) local_unnamed_addr {
dec_label_pc_1140:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1160(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1170(i32* %timer) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @time(i32* %timer), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1180(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_1190(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11a0() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @rand(), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i16** @function_11b0() local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !18
  ret i16** %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 7806, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4018 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %0 = icmp eq i64 %arg1, 0, !insn.addr !35
  br i1 %0, label %dec_label_pc_12cc, label %dec_label_pc_12c0, !insn.addr !36

dec_label_pc_12c0:                                ; preds = %dec_label_pc_12a9
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !37
  %2 = call i32 @puts(i8* %1), !insn.addr !37
  %3 = sext i32 %2 to i64, !insn.addr !37
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_12cc, !insn.addr !37

dec_label_pc_12cc:                                ; preds = %dec_label_pc_12c0, %dec_label_pc_12a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_12cf:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %0 = icmp eq i64 %arg1, 0, !insn.addr !40
  br i1 %0, label %dec_label_pc_1301, label %dec_label_pc_12e6, !insn.addr !41

dec_label_pc_12e6:                                ; preds = %dec_label_pc_12cf
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %2 = sext i32 %1 to i64, !insn.addr !42
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_1301, !insn.addr !42

dec_label_pc_1301:                                ; preds = %dec_label_pc_12e6, %dec_label_pc_12cf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1304:
  %0 = and i64 %arg1, 4294967295, !insn.addr !44
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2018, i64 0, i64 0), i64 %0), !insn.addr !45
  %2 = sext i32 %1 to i64, !insn.addr !45
  ret i64 %2, !insn.addr !46
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_132f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !47
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201c, i64 0, i64 0), i16 %0), !insn.addr !47
  %2 = sext i32 %1 to i64, !insn.addr !47
  ret i64 %2, !insn.addr !48
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_135e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !49
  %4 = trunc i64 %3 to i32, !insn.addr !49
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !50
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !51
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !52
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !53
  %9 = trunc i128 %8 to i64, !insn.addr !54
  %10 = bitcast i64 %9 to double, !insn.addr !54
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2021, i64 0, i64 0), double %10), !insn.addr !54
  %12 = sext i32 %11 to i64, !insn.addr !54
  ret i64 %12, !insn.addr !55

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1399:
  %0 = trunc i64 %arg1 to i32, !insn.addr !56
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !56
  %2 = sext i32 %1 to i64, !insn.addr !56
  ret i64 %2, !insn.addr !57
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13c7:
  %0 = trunc i64 %arg1 to i32, !insn.addr !58
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !58
  %2 = sext i32 %1 to i64, !insn.addr !58
  ret i64 %2, !insn.addr !59
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13f5:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i64 %arg1), !insn.addr !60
  %1 = sext i32 %0 to i64, !insn.addr !60
  ret i64 %1, !insn.addr !61
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1423:
  %0 = trunc i64 %arg1 to i32, !insn.addr !62
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !63
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !64
  %3 = sext i32 %2 to i64, !insn.addr !64
  ret i64 %3, !insn.addr !65
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1451:
  %rax.0.reg2mem = alloca i64, !insn.addr !66
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !68
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !68
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !69
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !70
  %4 = icmp eq i64 %0, %3, !insn.addr !70
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !71
  br i1 %4, label %dec_label_pc_14ac, label %dec_label_pc_14a7, !insn.addr !71

dec_label_pc_14a7:                                ; preds = %dec_label_pc_1451
  call void @__stack_chk_fail(), !insn.addr !72
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !72
  br label %dec_label_pc_14ac, !insn.addr !72

dec_label_pc_14ac:                                ; preds = %dec_label_pc_14a7, %dec_label_pc_1451
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !73
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14ae:
  %0 = trunc i64 %arg1 to i32, !insn.addr !74
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203a, i64 0, i64 0), i32 %0), !insn.addr !75
  %2 = sext i32 %1 to i64, !insn.addr !75
  ret i64 %2, !insn.addr !76
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14d9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !77
  %1 = urem i32 %0, 256, !insn.addr !78
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !79
  %3 = sext i32 %2 to i64, !insn.addr !79
  ret i64 %3, !insn.addr !80
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1507:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !81
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !82
  %4 = trunc i128 %3 to i64, !insn.addr !83
  %5 = bitcast i64 %4 to double, !insn.addr !83
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203e, i64 0, i64 0), double %5), !insn.addr !83
  %7 = sext i32 %6 to i64, !insn.addr !83
  ret i64 %7, !insn.addr !84
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1538:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !85
  %3 = inttoptr i64 %2 to i32*, !insn.addr !85
  %4 = load i32, i32* %3, align 4, !insn.addr !85
  %5 = zext i32 %4 to i64, !insn.addr !85
  %6 = and i64 %1, 4294967295, !insn.addr !86
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !87
  %8 = sext i32 %7 to i64, !insn.addr !87
  ret i64 %8, !insn.addr !88
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_156e:
  %storemerge1.reg2mem = alloca i64, !insn.addr !89
  %0 = icmp eq i64 %arg2, 0, !insn.addr !90
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !91
  br i1 %0, label %dec_label_pc_15c2, label %dec_label_pc_158c, !insn.addr !91

dec_label_pc_158c:                                ; preds = %dec_label_pc_156e, %dec_label_pc_158c
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !92
  %2 = inttoptr i64 %1 to i8*, !insn.addr !93
  %3 = load i8, i8* %2, align 1, !insn.addr !93
  %4 = zext i8 %3 to i32, !insn.addr !94
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32 %4), !insn.addr !95
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !96
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !91
  br i1 %exitcond, label %dec_label_pc_15c2, label %dec_label_pc_158c, !insn.addr !91

dec_label_pc_15c2:                                ; preds = %dec_label_pc_158c, %dec_label_pc_156e
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_2051 to i8*)), !insn.addr !97
  %8 = sext i32 %7 to i64, !insn.addr !97
  ret i64 %8, !insn.addr !98

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 6, 7, 0, 11, 8, 9, 12, 10, 5, 4, 3, 2, 1, 13 }
  uselistorder label %dec_label_pc_158c, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_15d4:
  %rax.0.reg2mem = alloca i64, !insn.addr !99
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !99
  %storemerge2.reg2mem = alloca i64, !insn.addr !99
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !100
  %1 = icmp ne i64 %arg2, 0, !insn.addr !101
  %2 = icmp eq i1 %1, false, !insn.addr !102
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !102
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !102
  br i1 %2, label %dec_label_pc_16c1, label %dec_label_pc_1654, !insn.addr !102

dec_label_pc_1605:                                ; preds = %dec_label_pc_1687
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !103
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !104
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !105
  %6 = trunc i32 %4 to i8, !insn.addr !106
  %7 = inttoptr i64 %5 to i8*, !insn.addr !106
  store i8 %6, i8* %7, align 1, !insn.addr !106
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !107
  %9 = icmp ult i64 %8, %arg2, !insn.addr !101
  %10 = icmp eq i1 %9, false, !insn.addr !102
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !102
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !102
  br i1 %10, label %dec_label_pc_16c1, label %dec_label_pc_1654, !insn.addr !102

dec_label_pc_1654:                                ; preds = %dec_label_pc_15d4, %dec_label_pc_1605
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !108
  %12 = load i16*, i16** %11, align 8, !insn.addr !109
  %13 = ptrtoint i16* %12 to i64, !insn.addr !109
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !110
  %15 = add i64 %14, %arg3, !insn.addr !111
  %16 = inttoptr i64 %15 to i8*, !insn.addr !112
  %17 = load i8, i8* %16, align 1, !insn.addr !112
  %18 = sext i8 %17 to i64, !insn.addr !113
  %19 = mul i64 %18, 2, !insn.addr !114
  %20 = add i64 %19, %13, !insn.addr !115
  %21 = inttoptr i64 %20 to i16*, !insn.addr !116
  %22 = load i16, i16* %21, align 2, !insn.addr !116
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !117
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !118
  br i1 %24, label %dec_label_pc_16c1, label %dec_label_pc_1687, !insn.addr !118

dec_label_pc_1687:                                ; preds = %dec_label_pc_1654
  %25 = call i16** @__ctype_b_loc(), !insn.addr !119
  %26 = load i16*, i16** %25, align 8, !insn.addr !120
  %27 = ptrtoint i16* %26 to i64, !insn.addr !120
  %28 = or i64 %14, 1, !insn.addr !121
  %29 = add i64 %28, %arg3, !insn.addr !122
  %30 = inttoptr i64 %29 to i8*, !insn.addr !123
  %31 = load i8, i8* %30, align 1, !insn.addr !123
  %32 = sext i8 %31 to i64, !insn.addr !124
  %33 = mul i64 %32, 2, !insn.addr !125
  %34 = add i64 %33, %27, !insn.addr !126
  %35 = inttoptr i64 %34 to i16*, !insn.addr !127
  %36 = load i16, i16* %35, align 2, !insn.addr !127
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !128
  %39 = icmp eq i1 %38, false, !insn.addr !129
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !129
  br i1 %39, label %dec_label_pc_1605, label %dec_label_pc_16c1, !insn.addr !129

dec_label_pc_16c1:                                ; preds = %dec_label_pc_1605, %dec_label_pc_1654, %dec_label_pc_1687, %dec_label_pc_15d4
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !130
  %41 = icmp eq i64 %0, %40, !insn.addr !130
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !131
  br i1 %41, label %dec_label_pc_16d9, label %dec_label_pc_16d4, !insn.addr !131

dec_label_pc_16d4:                                ; preds = %dec_label_pc_16c1
  call void @__stack_chk_fail(), !insn.addr !132
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !132
  br label %dec_label_pc_16d9, !insn.addr !132

dec_label_pc_16d9:                                ; preds = %dec_label_pc_16d4, %dec_label_pc_16c1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !133

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_16c1, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1654, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_16db:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !134
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !134
  %storemerge2.reg2mem = alloca i64, !insn.addr !134
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !135
  %3 = icmp ne i64 %arg2, 0, !insn.addr !136
  %4 = icmp eq i1 %3, false, !insn.addr !137
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !137
  br i1 %4, label %dec_label_pc_17a3, label %dec_label_pc_175f.lr.ph, !insn.addr !137

dec_label_pc_175f.lr.ph:                          ; preds = %dec_label_pc_16db
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_175f

dec_label_pc_170c:                                ; preds = %dec_label_pc_177f
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2054, i64 0, i64 0)), !insn.addr !138
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !139
  %8 = inttoptr i64 %7 to i8*, !insn.addr !140
  store i8 %5, i8* %8, align 1, !insn.addr !140
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !141
  %10 = icmp ult i64 %9, %arg2, !insn.addr !136
  %11 = icmp eq i1 %10, false, !insn.addr !137
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !137
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !137
  br i1 %11, label %dec_label_pc_17a3, label %dec_label_pc_175f, !insn.addr !137

dec_label_pc_175f:                                ; preds = %dec_label_pc_175f.lr.ph, %dec_label_pc_170c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !142
  %13 = add i64 %12, %arg3, !insn.addr !143
  %14 = inttoptr i64 %13 to i32*, !insn.addr !144
  %15 = load i32, i32* %14, align 4, !insn.addr !144
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !145
  %17 = icmp eq i32 %16, 0, !insn.addr !146
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !147
  br i1 %17, label %dec_label_pc_17a3, label %dec_label_pc_177f, !insn.addr !147

dec_label_pc_177f:                                ; preds = %dec_label_pc_175f
  %18 = or i64 %12, 4, !insn.addr !148
  %19 = add i64 %18, %arg3, !insn.addr !149
  %20 = inttoptr i64 %19 to i32*, !insn.addr !150
  %21 = load i32, i32* %20, align 4, !insn.addr !150
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !151
  %23 = icmp eq i32 %22, 0, !insn.addr !152
  %24 = icmp eq i1 %23, false, !insn.addr !153
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !153
  br i1 %24, label %dec_label_pc_170c, label %dec_label_pc_17a3, !insn.addr !153

dec_label_pc_17a3:                                ; preds = %dec_label_pc_170c, %dec_label_pc_175f, %dec_label_pc_177f, %dec_label_pc_16db
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !154
  %26 = icmp eq i64 %2, %25, !insn.addr !154
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !155
  br i1 %26, label %dec_label_pc_17bb, label %dec_label_pc_17b6, !insn.addr !155

dec_label_pc_17b6:                                ; preds = %dec_label_pc_17a3
  call void @__stack_chk_fail(), !insn.addr !156
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !156
  br label %dec_label_pc_17bb, !insn.addr !156

dec_label_pc_17bb:                                ; preds = %dec_label_pc_17b6, %dec_label_pc_17a3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !157

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_17a3, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_175f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_17bd:
  ret i64 1, !insn.addr !158
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_17cc:
  ret i64 0, !insn.addr !159
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_17db:
  %0 = call i32 @rand(), !insn.addr !160
  %1 = srem i32 %0, 2, !insn.addr !161
  %2 = zext i32 %1 to i64, !insn.addr !162
  ret i64 %2, !insn.addr !163
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_17fd:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !164
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1808:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !165
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1813:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !166
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_181e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !167
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1829:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !168
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1834:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !169
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_183f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_184a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_1855:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_1860:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_186b:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_1876:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_1881:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_188c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_1897:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_18a2:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_18ad:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_18b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @staticReturnsTrue() local_unnamed_addr {
dec_label_pc_18c3:
  ret i64 1, !insn.addr !182
}

define i64 @staticReturnsFalse() local_unnamed_addr {
dec_label_pc_18d2:
  ret i64 0, !insn.addr !183
}

define i64 @CWE121_Stack_Based_Buffer_Overflow__CWE805_struct_alloca_memcpy_08_bad() local_unnamed_addr {
dec_label_pc_18e1:
  %rax.0.reg2mem = alloca i64, !insn.addr !184
  %storemerge1.reg2mem = alloca i64, !insn.addr !184
  %stack_var_-824 = alloca i64, align 8
  %stack_var_-856 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !185
  %1 = call i64 @staticReturnsTrue(), !insn.addr !186
  %2 = trunc i64 %1 to i32, !insn.addr !187
  %3 = icmp eq i32 %2, 0, !insn.addr !187
  br i1 %3, label %dec_label_pc_1a29, label %dec_label_pc_1a1b, !insn.addr !188

dec_label_pc_1a1b:                                ; preds = %dec_label_pc_18e1
  %4 = ptrtoint i64* %stack_var_-856 to i64, !insn.addr !189
  %5 = add i64 %4, -401, !insn.addr !190
  %6 = and i64 %5, -16, !insn.addr !191
  store i64 %6, i64* %stack_var_-856, align 8, !insn.addr !192
  br label %dec_label_pc_1a29, !insn.addr !192

dec_label_pc_1a29:                                ; preds = %dec_label_pc_1a1b, %dec_label_pc_18e1
  %7 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !193
  store i64 0, i64* %storemerge1.reg2mem
  br label %dec_label_pc_1a36

dec_label_pc_1a36:                                ; preds = %dec_label_pc_1a36, %dec_label_pc_1a29
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %8 = mul i64 %storemerge1.reload, 8, !insn.addr !194
  %9 = add i64 %8, %7
  %10 = add i64 %9, -816, !insn.addr !194
  %11 = inttoptr i64 %10 to i32*, !insn.addr !194
  store i32 0, i32* %11, align 8, !insn.addr !194
  %12 = add i64 %9, -812, !insn.addr !195
  %13 = inttoptr i64 %12 to i32*, !insn.addr !195
  store i32 0, i32* %13, align 4, !insn.addr !195
  %14 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !196
  %exitcond = icmp eq i64 %14, 100
  store i64 %14, i64* %storemerge1.reg2mem, !insn.addr !197
  br i1 %exitcond, label %dec_label_pc_1a6c, label %dec_label_pc_1a36, !insn.addr !197

dec_label_pc_1a6c:                                ; preds = %dec_label_pc_1a36
  %15 = load i64, i64* %stack_var_-856, align 8, !insn.addr !198
  %16 = inttoptr i64 %15 to i64*, !insn.addr !199
  %17 = call i64* @memcpy(i64* %16, i64* nonnull %stack_var_-824, i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !199
  %18 = load i64, i64* %stack_var_-856, align 8, !insn.addr !200
  %19 = call i64 @printStructLine(i64 %18), !insn.addr !201
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !202
  %21 = icmp eq i64 %0, %20, !insn.addr !202
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !203
  br i1 %21, label %dec_label_pc_1aae, label %dec_label_pc_1aa9, !insn.addr !203

dec_label_pc_1aa9:                                ; preds = %dec_label_pc_1a6c
  call void @__stack_chk_fail(), !insn.addr !204
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !204
  br label %dec_label_pc_1aae, !insn.addr !204

dec_label_pc_1aae:                                ; preds = %dec_label_pc_1aa9, %dec_label_pc_1a6c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !205

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 1, 0, 2 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_1ab0:
  %rax.0.reg2mem = alloca i64, !insn.addr !206
  %storemerge1.reg2mem = alloca i64, !insn.addr !206
  %stack_var_-824 = alloca i64, align 8
  %stack_var_-856 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !207
  %1 = call i64 @staticReturnsFalse(), !insn.addr !208
  %2 = trunc i64 %1 to i32, !insn.addr !209
  %3 = icmp eq i32 %2, 0, !insn.addr !209
  br i1 %3, label %dec_label_pc_1bfb, label %dec_label_pc_1bea, !insn.addr !210

dec_label_pc_1bea:                                ; preds = %dec_label_pc_1ab0
  %4 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_2074 to i64)), !insn.addr !211
  br label %dec_label_pc_1c09, !insn.addr !212

dec_label_pc_1bfb:                                ; preds = %dec_label_pc_1ab0
  %5 = ptrtoint i64* %stack_var_-856 to i64, !insn.addr !213
  %6 = add i64 %5, add (i64 add (i64 sub (i64 0, i64 and (i64 trunc (i128 mul (i128 sext (i64 trunc (i128 udiv (i128 zext (i64 add (i64 ptrtoint ([12 x i8]* @global_var_328 to i64), i64 15) to i128), i128 16) to i64) to i128), i128 16) to i64), i64 4095)), i64 15), i64 add (i64 sub (i64 0, i64 and (i64 trunc (i128 mul (i128 sext (i64 trunc (i128 udiv (i128 zext (i64 add (i64 ptrtoint ([12 x i8]* @global_var_328 to i64), i64 15) to i128), i128 16) to i64) to i128), i128 16) to i64), i64 -4096)), i64 -416)), !insn.addr !214
  %7 = and i64 %6, -16, !insn.addr !215
  store i64 %7, i64* %stack_var_-856, align 8, !insn.addr !216
  br label %dec_label_pc_1c09, !insn.addr !216

dec_label_pc_1c09:                                ; preds = %dec_label_pc_1bfb, %dec_label_pc_1bea
  %8 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !217
  store i64 0, i64* %storemerge1.reg2mem
  br label %dec_label_pc_1c16

dec_label_pc_1c16:                                ; preds = %dec_label_pc_1c16, %dec_label_pc_1c09
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %9 = mul i64 %storemerge1.reload, 8, !insn.addr !218
  %10 = add i64 %9, %8
  %11 = add i64 %10, -816, !insn.addr !218
  %12 = inttoptr i64 %11 to i32*, !insn.addr !218
  store i32 0, i32* %12, align 8, !insn.addr !218
  %13 = add i64 %10, -812, !insn.addr !219
  %14 = inttoptr i64 %13 to i32*, !insn.addr !219
  store i32 0, i32* %14, align 4, !insn.addr !219
  %15 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !220
  %exitcond = icmp eq i64 %15, 100
  store i64 %15, i64* %storemerge1.reg2mem, !insn.addr !221
  br i1 %exitcond, label %dec_label_pc_1c4c, label %dec_label_pc_1c16, !insn.addr !221

dec_label_pc_1c4c:                                ; preds = %dec_label_pc_1c16
  %16 = load i64, i64* %stack_var_-856, align 8, !insn.addr !222
  %17 = inttoptr i64 %16 to i64*, !insn.addr !223
  %18 = call i64* @memcpy(i64* %17, i64* nonnull %stack_var_-824, i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !223
  %19 = load i64, i64* %stack_var_-856, align 8, !insn.addr !224
  %20 = call i64 @printStructLine(i64 %19), !insn.addr !225
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !226
  %22 = icmp eq i64 %0, %21, !insn.addr !226
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !227
  br i1 %22, label %dec_label_pc_1c8e, label %dec_label_pc_1c89, !insn.addr !227

dec_label_pc_1c89:                                ; preds = %dec_label_pc_1c4c
  call void @__stack_chk_fail(), !insn.addr !228
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !228
  br label %dec_label_pc_1c8e, !insn.addr !228

dec_label_pc_1c8e:                                ; preds = %dec_label_pc_1c89, %dec_label_pc_1c4c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !229

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 1, 0, 2 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_1c90:
  %rax.0.reg2mem = alloca i64, !insn.addr !230
  %storemerge1.reg2mem = alloca i64, !insn.addr !230
  %stack_var_-824 = alloca i64, align 8
  %stack_var_-856 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !231
  %1 = call i64 @staticReturnsTrue(), !insn.addr !232
  %2 = trunc i64 %1 to i32, !insn.addr !233
  %3 = icmp eq i32 %2, 0, !insn.addr !233
  br i1 %3, label %dec_label_pc_1dd8, label %dec_label_pc_1dca, !insn.addr !234

dec_label_pc_1dca:                                ; preds = %dec_label_pc_1c90
  %4 = ptrtoint i64* %stack_var_-856 to i64, !insn.addr !235
  %5 = add i64 %4, add (i64 add (i64 sub (i64 0, i64 and (i64 trunc (i128 mul (i128 sext (i64 trunc (i128 udiv (i128 zext (i64 add (i64 ptrtoint ([12 x i8]* @global_var_328 to i64), i64 15) to i128), i128 16) to i64) to i128), i128 16) to i64), i64 4095)), i64 15), i64 add (i64 sub (i64 0, i64 and (i64 trunc (i128 mul (i128 sext (i64 trunc (i128 udiv (i128 zext (i64 add (i64 ptrtoint ([12 x i8]* @global_var_328 to i64), i64 15) to i128), i128 16) to i64) to i128), i128 16) to i64), i64 -4096)), i64 -416)), !insn.addr !236
  %6 = and i64 %5, -16, !insn.addr !237
  store i64 %6, i64* %stack_var_-856, align 8, !insn.addr !238
  br label %dec_label_pc_1dd8, !insn.addr !238

dec_label_pc_1dd8:                                ; preds = %dec_label_pc_1dca, %dec_label_pc_1c90
  %7 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !239
  store i64 0, i64* %storemerge1.reg2mem
  br label %dec_label_pc_1de5

dec_label_pc_1de5:                                ; preds = %dec_label_pc_1de5, %dec_label_pc_1dd8
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %8 = mul i64 %storemerge1.reload, 8, !insn.addr !240
  %9 = add i64 %8, %7
  %10 = add i64 %9, -816, !insn.addr !240
  %11 = inttoptr i64 %10 to i32*, !insn.addr !240
  store i32 0, i32* %11, align 8, !insn.addr !240
  %12 = add i64 %9, -812, !insn.addr !241
  %13 = inttoptr i64 %12 to i32*, !insn.addr !241
  store i32 0, i32* %13, align 4, !insn.addr !241
  %14 = add nuw nsw i64 %storemerge1.reload, 1, !insn.addr !242
  %exitcond = icmp eq i64 %14, 100
  store i64 %14, i64* %storemerge1.reg2mem, !insn.addr !243
  br i1 %exitcond, label %dec_label_pc_1e1b, label %dec_label_pc_1de5, !insn.addr !243

dec_label_pc_1e1b:                                ; preds = %dec_label_pc_1de5
  %15 = load i64, i64* %stack_var_-856, align 8, !insn.addr !244
  %16 = inttoptr i64 %15 to i64*, !insn.addr !245
  %17 = call i64* @memcpy(i64* %16, i64* nonnull %stack_var_-824, i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !245
  %18 = load i64, i64* %stack_var_-856, align 8, !insn.addr !246
  %19 = call i64 @printStructLine(i64 %18), !insn.addr !247
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !248
  %21 = icmp eq i64 %0, %20, !insn.addr !248
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !249
  br i1 %21, label %dec_label_pc_1e5d, label %dec_label_pc_1e58, !insn.addr !249

dec_label_pc_1e58:                                ; preds = %dec_label_pc_1e1b
  call void @__stack_chk_fail(), !insn.addr !250
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !250
  br label %dec_label_pc_1e5d, !insn.addr !250

dec_label_pc_1e5d:                                ; preds = %dec_label_pc_1e58, %dec_label_pc_1e1b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !251

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 1, 5, 6 }
  uselistorder i64 (i64)* @printStructLine, { 2, 1, 0 }
  uselistorder i64* (i64*, i64*, i32)* @memcpy, { 2, 1, 0, 3 }
  uselistorder i64 1, { 3, 4, 5, 0, 1, 6, 2, 7, 8 }
  uselistorder i64 trunc (i128 mul (i128 sext (i64 trunc (i128 udiv (i128 zext (i64 add (i64 ptrtoint ([12 x i8]* @global_var_328 to i64), i64 15) to i128), i128 16) to i64) to i128), i128 16) to i64), { 1, 0 }
  uselistorder i64 ()* @staticReturnsTrue, { 1, 0 }
}

define i64 @CWE121_Stack_Based_Buffer_Overflow__CWE805_struct_alloca_memcpy_08_good() local_unnamed_addr {
dec_label_pc_1e5f:
  %0 = call i64 @goodG2B1(), !insn.addr !252
  %1 = call i64 @goodG2B2(), !insn.addr !253
  ret i64 %1, !insn.addr !254
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1e7e:
  %0 = call i32 @time(i32* null), !insn.addr !255
  call void @srand(i32 %0), !insn.addr !256
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_2089 to i64)), !insn.addr !257
  %2 = call i64 @CWE121_Stack_Based_Buffer_Overflow__CWE805_struct_alloca_memcpy_08_good(), !insn.addr !258
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_209b to i64)), !insn.addr !259
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20ab to i64)), !insn.addr !260
  %5 = call i64 @CWE121_Stack_Based_Buffer_Overflow__CWE805_struct_alloca_memcpy_08_bad(), !insn.addr !261
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20bc to i64)), !insn.addr !262
  ret i64 0, !insn.addr !263

; uselistorder directives
  uselistorder i64 0, { 13, 0, 1, 2, 3, 19, 23, 4, 5, 14, 15, 24, 25, 7, 6, 20, 8, 9, 21, 26, 27, 10, 22, 28, 29, 30, 31, 32, 33, 11, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 16, 17, 49, 50, 51, 18, 12, 52, 48 }
  uselistorder i64 (i64)* @printLine, { 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1efc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !264

; uselistorder directives
  uselistorder i32 1, { 22, 45, 44, 43, 25, 24, 48, 47, 46, 27, 26, 51, 50, 49, 29, 28, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 32, 31, 30, 23, 41, 35, 34, 33, 36, 3, 1, 42, 37, 0, 38, 39, 2, 52, 40 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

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
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 4793}
!36 = !{i64 4798}
!37 = !{i64 4807}
!38 = !{i64 4814}
!39 = !{i64 4815}
!40 = !{i64 4831}
!41 = !{i64 4836}
!42 = !{i64 4860}
!43 = !{i64 4867}
!44 = !{i64 4886}
!45 = !{i64 4903}
!46 = !{i64 4910}
!47 = !{i64 4950}
!48 = !{i64 4957}
!49 = !{i64 4970}
!50 = !{i64 4975}
!51 = !{i64 4979}
!52 = !{i64 4984}
!53 = !{i64 4989}
!54 = !{i64 5009}
!55 = !{i64 5016}
!56 = !{i64 5055}
!57 = !{i64 5062}
!58 = !{i64 5101}
!59 = !{i64 5108}
!60 = !{i64 5147}
!61 = !{i64 5154}
!62 = !{i64 5169}
!63 = !{i64 5176}
!64 = !{i64 5193}
!65 = !{i64 5200}
!66 = !{i64 5201}
!67 = !{i64 5216}
!68 = !{i64 5234}
!69 = !{i64 5266}
!70 = !{i64 5276}
!71 = !{i64 5285}
!72 = !{i64 5287}
!73 = !{i64 5293}
!74 = !{i64 5306}
!75 = !{i64 5329}
!76 = !{i64 5336}
!77 = !{i64 5351}
!78 = !{i64 5358}
!79 = !{i64 5375}
!80 = !{i64 5382}
!81 = !{i64 5395}
!82 = !{i64 5404}
!83 = !{i64 5424}
!84 = !{i64 5431}
!85 = !{i64 5452}
!86 = !{i64 5461}
!87 = !{i64 5478}
!88 = !{i64 5485}
!89 = !{i64 5486}
!90 = !{i64 5564}
!91 = !{i64 5568}
!92 = !{i64 5524}
!93 = !{i64 5527}
!94 = !{i64 5533}
!95 = !{i64 5550}
!96 = !{i64 5555}
!97 = !{i64 5580}
!98 = !{i64 5587}
!99 = !{i64 5588}
!100 = !{i64 5612}
!101 = !{i64 5710}
!102 = !{i64 5714}
!103 = !{i64 5678}
!104 = !{i64 5683}
!105 = !{i64 5694}
!106 = !{i64 5699}
!107 = !{i64 5701}
!108 = !{i64 5716}
!109 = !{i64 5721}
!110 = !{i64 5728}
!111 = !{i64 5736}
!112 = !{i64 5739}
!113 = !{i64 5742}
!114 = !{i64 5746}
!115 = !{i64 5749}
!116 = !{i64 5752}
!117 = !{i64 5763}
!118 = !{i64 5765}
!119 = !{i64 5767}
!120 = !{i64 5772}
!121 = !{i64 5782}
!122 = !{i64 5790}
!123 = !{i64 5793}
!124 = !{i64 5796}
!125 = !{i64 5800}
!126 = !{i64 5803}
!127 = !{i64 5806}
!128 = !{i64 5817}
!129 = !{i64 5819}
!130 = !{i64 5833}
!131 = !{i64 5842}
!132 = !{i64 5844}
!133 = !{i64 5850}
!134 = !{i64 5851}
!135 = !{i64 5875}
!136 = !{i64 5977}
!137 = !{i64 5981}
!138 = !{i64 5945}
!139 = !{i64 5961}
!140 = !{i64 5966}
!141 = !{i64 5968}
!142 = !{i64 5987}
!143 = !{i64 5999}
!144 = !{i64 6002}
!145 = !{i64 6006}
!146 = !{i64 6011}
!147 = !{i64 6013}
!148 = !{i64 6023}
!149 = !{i64 6031}
!150 = !{i64 6034}
!151 = !{i64 6038}
!152 = !{i64 6043}
!153 = !{i64 6045}
!154 = !{i64 6059}
!155 = !{i64 6068}
!156 = !{i64 6070}
!157 = !{i64 6076}
!158 = !{i64 6091}
!159 = !{i64 6106}
!160 = !{i64 6115}
!161 = !{i64 6135}
!162 = !{i64 6137}
!163 = !{i64 6140}
!164 = !{i64 6151}
!165 = !{i64 6162}
!166 = !{i64 6173}
!167 = !{i64 6184}
!168 = !{i64 6195}
!169 = !{i64 6206}
!170 = !{i64 6217}
!171 = !{i64 6228}
!172 = !{i64 6239}
!173 = !{i64 6250}
!174 = !{i64 6261}
!175 = !{i64 6272}
!176 = !{i64 6283}
!177 = !{i64 6294}
!178 = !{i64 6305}
!179 = !{i64 6316}
!180 = !{i64 6327}
!181 = !{i64 6338}
!182 = !{i64 6353}
!183 = !{i64 6368}
!184 = !{i64 6369}
!185 = !{i64 6384}
!186 = !{i64 6674}
!187 = !{i64 6679}
!188 = !{i64 6681}
!189 = !{i64 6377}
!190 = !{i64 6515}
!191 = !{i64 6519}
!192 = !{i64 6690}
!193 = !{i64 6374}
!194 = !{i64 6717}
!195 = !{i64 6735}
!196 = !{i64 6746}
!197 = !{i64 6762}
!198 = !{i64 6771}
!199 = !{i64 6789}
!200 = !{i64 6794}
!201 = !{i64 6804}
!202 = !{i64 6814}
!203 = !{i64 6823}
!204 = !{i64 6825}
!205 = !{i64 6831}
!206 = !{i64 6832}
!207 = !{i64 6847}
!208 = !{i64 7137}
!209 = !{i64 7142}
!210 = !{i64 7144}
!211 = !{i64 7156}
!212 = !{i64 7161}
!213 = !{i64 6840}
!214 = !{i64 7113}
!215 = !{i64 7117}
!216 = !{i64 7170}
!217 = !{i64 6837}
!218 = !{i64 7197}
!219 = !{i64 7215}
!220 = !{i64 7226}
!221 = !{i64 7242}
!222 = !{i64 7251}
!223 = !{i64 7269}
!224 = !{i64 7274}
!225 = !{i64 7284}
!226 = !{i64 7294}
!227 = !{i64 7303}
!228 = !{i64 7305}
!229 = !{i64 7311}
!230 = !{i64 7312}
!231 = !{i64 7327}
!232 = !{i64 7617}
!233 = !{i64 7622}
!234 = !{i64 7624}
!235 = !{i64 7320}
!236 = !{i64 7593}
!237 = !{i64 7597}
!238 = !{i64 7633}
!239 = !{i64 7317}
!240 = !{i64 7660}
!241 = !{i64 7678}
!242 = !{i64 7689}
!243 = !{i64 7705}
!244 = !{i64 7714}
!245 = !{i64 7732}
!246 = !{i64 7737}
!247 = !{i64 7747}
!248 = !{i64 7757}
!249 = !{i64 7766}
!250 = !{i64 7768}
!251 = !{i64 7774}
!252 = !{i64 7788}
!253 = !{i64 7798}
!254 = !{i64 7805}
!255 = !{i64 7830}
!256 = !{i64 7837}
!257 = !{i64 7852}
!258 = !{i64 7862}
!259 = !{i64 7877}
!260 = !{i64 7892}
!261 = !{i64 7902}
!262 = !{i64 7917}
!263 = !{i64 7928}
!264 = !{i64 7944}
