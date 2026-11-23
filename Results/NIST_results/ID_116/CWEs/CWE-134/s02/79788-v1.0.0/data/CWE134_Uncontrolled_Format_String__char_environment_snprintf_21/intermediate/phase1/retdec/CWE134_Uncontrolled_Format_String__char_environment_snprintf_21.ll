source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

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
@global_var_3074 = constant [4 x i8] c"ADD\00"
@global_var_3078 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_308d = constant [3 x i8] c"%s\00"
@global_var_503c = external local_unnamed_addr global i64
@global_var_3090 = constant [18 x i8] c"Calling good()...\00"
@global_var_30a2 = constant [16 x i8] c"Finished good()\00"
@global_var_30b2 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30c3 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_3051 = external constant i8*
@global_var_5030 = local_unnamed_addr global i32 0
@global_var_5034 = local_unnamed_addr global i32 0
@global_var_5038 = local_unnamed_addr global i32 0
@global_var_3004 = constant [5 x i32] %wide-string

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

define void @function_1120(i64* %d) local_unnamed_addr {
dec_label_pc_1120:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1130(i8* %name) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i8* @getenv(i8* %name), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1150(i32 %wc) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1160(i8* %s) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1190(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_11a0(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i8* @strncat(i8* %dest, i8* %src, i32 %n), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define void @function_11b0(i32 %seed) local_unnamed_addr {
dec_label_pc_11b0:
  call void @srand(i32 %seed), !insn.addr !15
  ret void, !insn.addr !15
}

define i32 @function_11c0(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11d0(i32* %timer) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @time(i32* %timer), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11e0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_11f0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1200() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @rand(), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i16** @function_1210() local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !21
  ret i16** %0, !insn.addr !21
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1220:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !22
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !22
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !22
  %3 = call i32 @__libc_start_main(i64 8396, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
  %4 = call i64 @__asm_hlt(), !insn.addr !23
  unreachable, !insn.addr !23
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 ptrtoint (i64* @global_var_5018 to i64), !insn.addr !24
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1280:
  ret i64 0, !insn.addr !25
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !26
  %3 = icmp eq i8 %2, 0, !insn.addr !26
  %4 = icmp eq i1 %3, false, !insn.addr !27
  br i1 %4, label %dec_label_pc_12f8, label %dec_label_pc_12cd, !insn.addr !27

dec_label_pc_12cd:                                ; preds = %dec_label_pc_12c0
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !28
  %6 = icmp eq i64 %5, 0, !insn.addr !28
  br i1 %6, label %dec_label_pc_12e7, label %dec_label_pc_12db, !insn.addr !29

dec_label_pc_12db:                                ; preds = %dec_label_pc_12cd
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !30
  %8 = inttoptr i64 %7 to i64*, !insn.addr !31
  call void @__cxa_finalize(i64* %8), !insn.addr !31
  br label %dec_label_pc_12e7, !insn.addr !31

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !32
  store i8 1, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64 @register_tm_clones(), !insn.addr !36
  ret i64 %0, !insn.addr !36
}

define i64 @printLine(i64* %arg1) local_unnamed_addr {
dec_label_pc_1309:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %0 = icmp eq i64* %arg1, null, !insn.addr !38
  br i1 %0, label %dec_label_pc_132c, label %dec_label_pc_1320, !insn.addr !39

dec_label_pc_1320:                                ; preds = %dec_label_pc_1309
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !40
  %2 = call i32 @puts(i8* %1), !insn.addr !40
  %3 = sext i32 %2 to i64, !insn.addr !40
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_132c, !insn.addr !40

dec_label_pc_132c:                                ; preds = %dec_label_pc_1320, %dec_label_pc_1309
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_132f:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %0 = icmp eq i64 %arg1, 0, !insn.addr !43
  br i1 %0, label %dec_label_pc_1361, label %dec_label_pc_1346, !insn.addr !44

dec_label_pc_1346:                                ; preds = %dec_label_pc_132f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3004, i64 0, i64 0)), !insn.addr !45
  %2 = sext i32 %1 to i64, !insn.addr !45
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_1361, !insn.addr !45

dec_label_pc_1361:                                ; preds = %dec_label_pc_1346, %dec_label_pc_132f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1364:
  %0 = and i64 %arg1, 4294967295, !insn.addr !47
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3018, i64 0, i64 0), i64 %0), !insn.addr !48
  %2 = sext i32 %1 to i64, !insn.addr !48
  ret i64 %2, !insn.addr !49
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_138f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !50
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_301c, i64 0, i64 0), i16 %0), !insn.addr !50
  %2 = sext i32 %1 to i64, !insn.addr !50
  ret i64 %2, !insn.addr !51
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_13be:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !52
  %4 = trunc i64 %3 to i32, !insn.addr !52
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !53
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !54
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !55
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !56
  %9 = trunc i128 %8 to i64, !insn.addr !57
  %10 = bitcast i64 %9 to double, !insn.addr !57
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3021, i64 0, i64 0), double %10), !insn.addr !57
  %12 = sext i32 %11 to i64, !insn.addr !57
  ret i64 %12, !insn.addr !58

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13f9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !59
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !59
  %2 = sext i32 %1 to i64, !insn.addr !59
  ret i64 %2, !insn.addr !60
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1427:
  %0 = trunc i64 %arg1 to i32, !insn.addr !61
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !61
  %2 = sext i32 %1 to i64, !insn.addr !61
  ret i64 %2, !insn.addr !62
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1455:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_302a, i64 0, i64 0), i64 %arg1), !insn.addr !63
  %1 = sext i32 %0 to i64, !insn.addr !63
  ret i64 %1, !insn.addr !64
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1483:
  %0 = trunc i64 %arg1 to i32, !insn.addr !65
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !66
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !67
  %3 = sext i32 %2 to i64, !insn.addr !67
  ret i64 %3, !insn.addr !68
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14b1:
  %rax.0.reg2mem = alloca i64, !insn.addr !69
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !70
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !71
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !71
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !72
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %4 = icmp eq i64 %0, %3, !insn.addr !73
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !74
  br i1 %4, label %dec_label_pc_150c, label %dec_label_pc_1507, !insn.addr !74

dec_label_pc_1507:                                ; preds = %dec_label_pc_14b1
  call void @__stack_chk_fail(), !insn.addr !75
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !75
  br label %dec_label_pc_150c, !insn.addr !75

dec_label_pc_150c:                                ; preds = %dec_label_pc_1507, %dec_label_pc_14b1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !76
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_150e:
  %0 = trunc i64 %arg1 to i32, !insn.addr !77
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303a, i64 0, i64 0), i32 %0), !insn.addr !78
  %2 = sext i32 %1 to i64, !insn.addr !78
  ret i64 %2, !insn.addr !79
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1539:
  %0 = trunc i64 %arg1 to i32, !insn.addr !80
  %1 = urem i32 %0, 256, !insn.addr !81
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !82
  %3 = sext i32 %2 to i64, !insn.addr !82
  ret i64 %3, !insn.addr !83
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1567:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !84
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !85
  %4 = trunc i128 %3 to i64, !insn.addr !86
  %5 = bitcast i64 %4 to double, !insn.addr !86
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303e, i64 0, i64 0), double %5), !insn.addr !86
  %7 = sext i32 %6 to i64, !insn.addr !86
  ret i64 %7, !insn.addr !87
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1598:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !88
  %3 = inttoptr i64 %2 to i32*, !insn.addr !88
  %4 = load i32, i32* %3, align 4, !insn.addr !88
  %5 = zext i32 %4 to i64, !insn.addr !88
  %6 = and i64 %1, 4294967295, !insn.addr !89
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !90
  %8 = sext i32 %7 to i64, !insn.addr !90
  ret i64 %8, !insn.addr !91
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_15ce:
  %storemerge1.reg2mem = alloca i64, !insn.addr !92
  %0 = icmp eq i64 %arg2, 0, !insn.addr !93
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !94
  br i1 %0, label %dec_label_pc_1622, label %dec_label_pc_15ec, !insn.addr !94

dec_label_pc_15ec:                                ; preds = %dec_label_pc_15ce, %dec_label_pc_15ec
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !95
  %2 = inttoptr i64 %1 to i8*, !insn.addr !96
  %3 = load i8, i8* %2, align 1, !insn.addr !96
  %4 = zext i8 %3 to i32, !insn.addr !97
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32 %4), !insn.addr !98
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !99
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !94
  br i1 %exitcond, label %dec_label_pc_1622, label %dec_label_pc_15ec, !insn.addr !94

dec_label_pc_1622:                                ; preds = %dec_label_pc_15ec, %dec_label_pc_15ce
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_3051 to i8*)), !insn.addr !100
  %8 = sext i32 %7 to i64, !insn.addr !100
  ret i64 %8, !insn.addr !101

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 10, 0, 9, 12, 11, 8, 7, 6, 5, 4, 3, 2, 1, 13 }
  uselistorder label %dec_label_pc_15ec, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1634:
  %rax.0.reg2mem = alloca i64, !insn.addr !102
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !102
  %storemerge2.reg2mem = alloca i64, !insn.addr !102
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !103
  %1 = icmp ne i64 %arg2, 0, !insn.addr !104
  %2 = icmp eq i1 %1, false, !insn.addr !105
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !105
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !105
  br i1 %2, label %dec_label_pc_1721, label %dec_label_pc_16b4, !insn.addr !105

dec_label_pc_1665:                                ; preds = %dec_label_pc_16e7
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !106
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !107
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !108
  %6 = trunc i32 %4 to i8, !insn.addr !109
  %7 = inttoptr i64 %5 to i8*, !insn.addr !109
  store i8 %6, i8* %7, align 1, !insn.addr !109
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !110
  %9 = icmp ult i64 %8, %arg2, !insn.addr !104
  %10 = icmp eq i1 %9, false, !insn.addr !105
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !105
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !105
  br i1 %10, label %dec_label_pc_1721, label %dec_label_pc_16b4, !insn.addr !105

dec_label_pc_16b4:                                ; preds = %dec_label_pc_1634, %dec_label_pc_1665
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !111
  %12 = load i16*, i16** %11, align 8, !insn.addr !112
  %13 = ptrtoint i16* %12 to i64, !insn.addr !112
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !113
  %15 = add i64 %14, %arg3, !insn.addr !114
  %16 = inttoptr i64 %15 to i8*, !insn.addr !115
  %17 = load i8, i8* %16, align 1, !insn.addr !115
  %18 = sext i8 %17 to i64, !insn.addr !116
  %19 = mul i64 %18, 2, !insn.addr !117
  %20 = add i64 %19, %13, !insn.addr !118
  %21 = inttoptr i64 %20 to i16*, !insn.addr !119
  %22 = load i16, i16* %21, align 2, !insn.addr !119
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !120
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !121
  br i1 %24, label %dec_label_pc_1721, label %dec_label_pc_16e7, !insn.addr !121

dec_label_pc_16e7:                                ; preds = %dec_label_pc_16b4
  %25 = call i16** @__ctype_b_loc(), !insn.addr !122
  %26 = load i16*, i16** %25, align 8, !insn.addr !123
  %27 = ptrtoint i16* %26 to i64, !insn.addr !123
  %28 = or i64 %14, 1, !insn.addr !124
  %29 = add i64 %28, %arg3, !insn.addr !125
  %30 = inttoptr i64 %29 to i8*, !insn.addr !126
  %31 = load i8, i8* %30, align 1, !insn.addr !126
  %32 = sext i8 %31 to i64, !insn.addr !127
  %33 = mul i64 %32, 2, !insn.addr !128
  %34 = add i64 %33, %27, !insn.addr !129
  %35 = inttoptr i64 %34 to i16*, !insn.addr !130
  %36 = load i16, i16* %35, align 2, !insn.addr !130
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !131
  %39 = icmp eq i1 %38, false, !insn.addr !132
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !132
  br i1 %39, label %dec_label_pc_1665, label %dec_label_pc_1721, !insn.addr !132

dec_label_pc_1721:                                ; preds = %dec_label_pc_1665, %dec_label_pc_16b4, %dec_label_pc_16e7, %dec_label_pc_1634
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !133
  %41 = icmp eq i64 %0, %40, !insn.addr !133
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !134
  br i1 %41, label %dec_label_pc_1739, label %dec_label_pc_1734, !insn.addr !134

dec_label_pc_1734:                                ; preds = %dec_label_pc_1721
  call void @__stack_chk_fail(), !insn.addr !135
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !135
  br label %dec_label_pc_1739, !insn.addr !135

dec_label_pc_1739:                                ; preds = %dec_label_pc_1734, %dec_label_pc_1721
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !136

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1721, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_16b4, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_173b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !137
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !137
  %storemerge2.reg2mem = alloca i64, !insn.addr !137
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !138
  %3 = icmp ne i64 %arg2, 0, !insn.addr !139
  %4 = icmp eq i1 %3, false, !insn.addr !140
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !140
  br i1 %4, label %dec_label_pc_1803, label %dec_label_pc_17bf.lr.ph, !insn.addr !140

dec_label_pc_17bf.lr.ph:                          ; preds = %dec_label_pc_173b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_17bf

dec_label_pc_176c:                                ; preds = %dec_label_pc_17df
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3054, i64 0, i64 0)), !insn.addr !141
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !142
  %8 = inttoptr i64 %7 to i8*, !insn.addr !143
  store i8 %5, i8* %8, align 1, !insn.addr !143
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !144
  %10 = icmp ult i64 %9, %arg2, !insn.addr !139
  %11 = icmp eq i1 %10, false, !insn.addr !140
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !140
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !140
  br i1 %11, label %dec_label_pc_1803, label %dec_label_pc_17bf, !insn.addr !140

dec_label_pc_17bf:                                ; preds = %dec_label_pc_17bf.lr.ph, %dec_label_pc_176c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !145
  %13 = add i64 %12, %arg3, !insn.addr !146
  %14 = inttoptr i64 %13 to i32*, !insn.addr !147
  %15 = load i32, i32* %14, align 4, !insn.addr !147
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !148
  %17 = icmp eq i32 %16, 0, !insn.addr !149
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !150
  br i1 %17, label %dec_label_pc_1803, label %dec_label_pc_17df, !insn.addr !150

dec_label_pc_17df:                                ; preds = %dec_label_pc_17bf
  %18 = or i64 %12, 4, !insn.addr !151
  %19 = add i64 %18, %arg3, !insn.addr !152
  %20 = inttoptr i64 %19 to i32*, !insn.addr !153
  %21 = load i32, i32* %20, align 4, !insn.addr !153
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !154
  %23 = icmp eq i32 %22, 0, !insn.addr !155
  %24 = icmp eq i1 %23, false, !insn.addr !156
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !156
  br i1 %24, label %dec_label_pc_176c, label %dec_label_pc_1803, !insn.addr !156

dec_label_pc_1803:                                ; preds = %dec_label_pc_176c, %dec_label_pc_17bf, %dec_label_pc_17df, %dec_label_pc_173b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !157
  %26 = icmp eq i64 %2, %25, !insn.addr !157
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !158
  br i1 %26, label %dec_label_pc_181b, label %dec_label_pc_1816, !insn.addr !158

dec_label_pc_1816:                                ; preds = %dec_label_pc_1803
  call void @__stack_chk_fail(), !insn.addr !159
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !159
  br label %dec_label_pc_181b, !insn.addr !159

dec_label_pc_181b:                                ; preds = %dec_label_pc_1816, %dec_label_pc_1803
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !160

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1803, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_17bf, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_181d:
  ret i64 1, !insn.addr !161

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_182c:
  ret i64 0, !insn.addr !162
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_183b:
  %0 = call i32 @rand(), !insn.addr !163
  %1 = srem i32 %0, 2, !insn.addr !164
  %2 = zext i32 %1 to i64, !insn.addr !165
  ret i64 %2, !insn.addr !166
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_185d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !167
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1868:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !168
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1873:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !169
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_187e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1889:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1894:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_189f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_18aa:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_18b5:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_18c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_18cb:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_18d6:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_18e1:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_18ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_18f7:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_1902:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_190d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_1918:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @badSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1923:
  %rax.0.reg2mem = alloca i64, !insn.addr !185
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !186
  %1 = load i32, i32* @global_var_5030, align 4, !insn.addr !187
  %2 = icmp eq i32 %1, 0, !insn.addr !188
  br i1 %2, label %dec_label_pc_19dd, label %dec_label_pc_1950, !insn.addr !189

dec_label_pc_1950:                                ; preds = %dec_label_pc_1923
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !190
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !191
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !191
  %5 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %3, i32 99, i8* %4), !insn.addr !191
  %6 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !192
  br label %dec_label_pc_19dd, !insn.addr !192

dec_label_pc_19dd:                                ; preds = %dec_label_pc_1950, %dec_label_pc_1923
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !193
  %8 = icmp eq i64 %0, %7, !insn.addr !193
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !194
  br i1 %8, label %dec_label_pc_19f2, label %dec_label_pc_19ed, !insn.addr !194

dec_label_pc_19ed:                                ; preds = %dec_label_pc_19dd
  call void @__stack_chk_fail(), !insn.addr !195
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !195
  br label %dec_label_pc_19f2, !insn.addr !195

dec_label_pc_19f2:                                ; preds = %dec_label_pc_19ed, %dec_label_pc_19dd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !196
}

define i64 @CWE134_Uncontrolled_Format_String__char_environment_snprintf_21_bad() local_unnamed_addr {
dec_label_pc_19f4:
  %rax.0.reg2mem = alloca i64, !insn.addr !197
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !198
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !199
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !200
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !201
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !201
  %4 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !202
  %5 = icmp eq i8* %4, null, !insn.addr !203
  br i1 %5, label %dec_label_pc_1ada, label %dec_label_pc_1ab1, !insn.addr !204

dec_label_pc_1ab1:                                ; preds = %dec_label_pc_19f4
  %6 = sext i32 %3 to i64, !insn.addr !201
  %7 = add i64 %6, %1, !insn.addr !205
  %8 = inttoptr i64 %7 to i8*, !insn.addr !206
  %9 = sub i32 99, %3, !insn.addr !206
  %10 = call i8* @strncat(i8* %8, i8* nonnull %4, i32 %9), !insn.addr !206
  br label %dec_label_pc_1ada, !insn.addr !206

dec_label_pc_1ada:                                ; preds = %dec_label_pc_1ab1, %dec_label_pc_19f4
  store i32 1, i32* @global_var_5030, align 4, !insn.addr !207
  %11 = call i64 @badSink(i64 %1), !insn.addr !208
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !209
  %13 = icmp eq i64 %0, %12, !insn.addr !209
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !210
  br i1 %13, label %dec_label_pc_1b08, label %dec_label_pc_1b03, !insn.addr !210

dec_label_pc_1b03:                                ; preds = %dec_label_pc_1ada
  call void @__stack_chk_fail(), !insn.addr !211
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !211
  br label %dec_label_pc_1b08, !insn.addr !211

dec_label_pc_1b08:                                ; preds = %dec_label_pc_1b03, %dec_label_pc_1ada
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !212

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i32* @global_var_5030, { 1, 0 }
}

define i64 @goodB2G1Sink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1b0a:
  %rax.0.reg2mem = alloca i64, !insn.addr !213
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !214
  %1 = load i32, i32* @global_var_5034, align 4, !insn.addr !215
  %2 = icmp eq i32 %1, 0, !insn.addr !216
  br i1 %2, label %dec_label_pc_1b47, label %dec_label_pc_1b33, !insn.addr !217

dec_label_pc_1b33:                                ; preds = %dec_label_pc_1b0a
  %3 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_3078 to i64*)), !insn.addr !218
  br label %dec_label_pc_1bde, !insn.addr !219

dec_label_pc_1b47:                                ; preds = %dec_label_pc_1b0a
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !220
  %4 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !221
  %5 = inttoptr i64 %arg1 to i8*, !insn.addr !221
  %6 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %4, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_308d, i64 0, i64 0), i8* %5), !insn.addr !221
  %7 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !222
  br label %dec_label_pc_1bde, !insn.addr !222

dec_label_pc_1bde:                                ; preds = %dec_label_pc_1b47, %dec_label_pc_1b33
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !223
  %9 = icmp eq i64 %0, %8, !insn.addr !223
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !224
  br i1 %9, label %dec_label_pc_1bf3, label %dec_label_pc_1bee, !insn.addr !224

dec_label_pc_1bee:                                ; preds = %dec_label_pc_1bde
  call void @__stack_chk_fail(), !insn.addr !225
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !225
  br label %dec_label_pc_1bf3, !insn.addr !225

dec_label_pc_1bf3:                                ; preds = %dec_label_pc_1bee, %dec_label_pc_1bde
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !226
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1bf5:
  %rax.0.reg2mem = alloca i64, !insn.addr !227
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !228
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !229
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !230
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !231
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !231
  %4 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !232
  %5 = icmp eq i8* %4, null, !insn.addr !233
  br i1 %5, label %dec_label_pc_1cdb, label %dec_label_pc_1cb2, !insn.addr !234

dec_label_pc_1cb2:                                ; preds = %dec_label_pc_1bf5
  %6 = sext i32 %3 to i64, !insn.addr !231
  %7 = add i64 %6, %1, !insn.addr !235
  %8 = inttoptr i64 %7 to i8*, !insn.addr !236
  %9 = sub i32 99, %3, !insn.addr !236
  %10 = call i8* @strncat(i8* %8, i8* nonnull %4, i32 %9), !insn.addr !236
  br label %dec_label_pc_1cdb, !insn.addr !236

dec_label_pc_1cdb:                                ; preds = %dec_label_pc_1cb2, %dec_label_pc_1bf5
  store i32 0, i32* @global_var_5034, align 4, !insn.addr !237
  %11 = call i64 @goodB2G1Sink(i64 %1), !insn.addr !238
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !239
  %13 = icmp eq i64 %0, %12, !insn.addr !239
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !240
  br i1 %13, label %dec_label_pc_1d09, label %dec_label_pc_1d04, !insn.addr !240

dec_label_pc_1d04:                                ; preds = %dec_label_pc_1cdb
  call void @__stack_chk_fail(), !insn.addr !241
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !241
  br label %dec_label_pc_1d09, !insn.addr !241

dec_label_pc_1d09:                                ; preds = %dec_label_pc_1d04, %dec_label_pc_1cdb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !242

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i32* @global_var_5034, { 1, 0 }
}

define i64 @goodB2G2Sink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1d0b:
  %rax.0.reg2mem = alloca i64, !insn.addr !243
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !244
  %1 = load i32, i32* @global_var_5038, align 4, !insn.addr !245
  %2 = icmp eq i32 %1, 0, !insn.addr !246
  br i1 %2, label %dec_label_pc_1dcf, label %dec_label_pc_1d38, !insn.addr !247

dec_label_pc_1d38:                                ; preds = %dec_label_pc_1d0b
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !248
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !249
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !249
  %5 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %3, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_308d, i64 0, i64 0), i8* %4), !insn.addr !249
  %6 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !250
  br label %dec_label_pc_1dcf, !insn.addr !250

dec_label_pc_1dcf:                                ; preds = %dec_label_pc_1d38, %dec_label_pc_1d0b
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !251
  %8 = icmp eq i64 %0, %7, !insn.addr !251
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !252
  br i1 %8, label %dec_label_pc_1de4, label %dec_label_pc_1ddf, !insn.addr !252

dec_label_pc_1ddf:                                ; preds = %dec_label_pc_1dcf
  call void @__stack_chk_fail(), !insn.addr !253
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !253
  br label %dec_label_pc_1de4, !insn.addr !253

dec_label_pc_1de4:                                ; preds = %dec_label_pc_1ddf, %dec_label_pc_1dcf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !254
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1de6:
  %rax.0.reg2mem = alloca i64, !insn.addr !255
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !256
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !257
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !258
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !259
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !259
  %4 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !260
  %5 = icmp eq i8* %4, null, !insn.addr !261
  br i1 %5, label %dec_label_pc_1ecc, label %dec_label_pc_1ea3, !insn.addr !262

dec_label_pc_1ea3:                                ; preds = %dec_label_pc_1de6
  %6 = sext i32 %3 to i64, !insn.addr !259
  %7 = add i64 %6, %1, !insn.addr !263
  %8 = inttoptr i64 %7 to i8*, !insn.addr !264
  %9 = sub i32 99, %3, !insn.addr !264
  %10 = call i8* @strncat(i8* %8, i8* nonnull %4, i32 %9), !insn.addr !264
  br label %dec_label_pc_1ecc, !insn.addr !264

dec_label_pc_1ecc:                                ; preds = %dec_label_pc_1ea3, %dec_label_pc_1de6
  store i32 1, i32* @global_var_5038, align 4, !insn.addr !265
  %11 = call i64 @goodB2G2Sink(i64 %1), !insn.addr !266
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !267
  %13 = icmp eq i64 %0, %12, !insn.addr !267
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !268
  br i1 %13, label %dec_label_pc_1efa, label %dec_label_pc_1ef5, !insn.addr !268

dec_label_pc_1ef5:                                ; preds = %dec_label_pc_1ecc
  call void @__stack_chk_fail(), !insn.addr !269
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !269
  br label %dec_label_pc_1efa, !insn.addr !269

dec_label_pc_1efa:                                ; preds = %dec_label_pc_1ef5, %dec_label_pc_1ecc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !270

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i32* @global_var_5038, { 1, 0 }
  uselistorder i8* (i8*, i8*, i32)* @strncat, { 2, 1, 0, 3 }
  uselistorder i8* (i8*)* @getenv, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
}

define i64 @goodG2BSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1efc:
  %rax.0.reg2mem = alloca i64, !insn.addr !271
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !272
  %1 = load i32, i32* inttoptr (i64 20540 to i32*), align 4, !insn.addr !273
  %2 = icmp eq i32 %1, 0, !insn.addr !274
  br i1 %2, label %dec_label_pc_1fb6, label %dec_label_pc_1f29, !insn.addr !275

dec_label_pc_1f29:                                ; preds = %dec_label_pc_1efc
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !276
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !277
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !277
  %5 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %3, i32 99, i8* %4), !insn.addr !277
  %6 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !278
  br label %dec_label_pc_1fb6, !insn.addr !278

dec_label_pc_1fb6:                                ; preds = %dec_label_pc_1f29, %dec_label_pc_1efc
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !279
  %8 = icmp eq i64 %0, %7, !insn.addr !279
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !280
  br i1 %8, label %dec_label_pc_1fcb, label %dec_label_pc_1fc6, !insn.addr !280

dec_label_pc_1fc6:                                ; preds = %dec_label_pc_1fb6
  call void @__stack_chk_fail(), !insn.addr !281
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !281
  br label %dec_label_pc_1fcb, !insn.addr !281

dec_label_pc_1fcb:                                ; preds = %dec_label_pc_1fc6, %dec_label_pc_1fb6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !282

; uselistorder directives
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 0, 1, 3, 2, 4 }
  uselistorder i32 0, { 3, 4, 5, 6, 7, 8, 9, 0, 1, 2 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_1fcd:
  %rax.0.reg2mem = alloca i64, !insn.addr !283
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !284
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !285
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !286
  %2 = add i64 %1, 8, !insn.addr !287
  %3 = inttoptr i64 %2 to i64*, !insn.addr !287
  store i64 32777976880262761, i64* %3, align 8, !insn.addr !287
  store i32 1, i32* bitcast (i64* @global_var_503c to i32*), align 8, !insn.addr !288
  %4 = call i64 @goodG2BSink(i64 %1), !insn.addr !289
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !290
  %6 = icmp eq i64 %0, %5, !insn.addr !290
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !291
  br i1 %6, label %dec_label_pc_20a1, label %dec_label_pc_209c, !insn.addr !291

dec_label_pc_209c:                                ; preds = %dec_label_pc_1fcd
  call void @__stack_chk_fail(), !insn.addr !292
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !292
  br label %dec_label_pc_20a1, !insn.addr !292

dec_label_pc_20a1:                                ; preds = %dec_label_pc_209c, %dec_label_pc_1fcd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !293

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 2, 3, 4, 5, 6, 7, 8, 0, 9, 10, 11 }
  uselistorder i64 8, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_environment_snprintf_21_good() local_unnamed_addr {
dec_label_pc_20a3:
  %0 = call i64 @goodB2G1(), !insn.addr !294
  %1 = call i64 @goodB2G2(), !insn.addr !295
  %2 = call i64 @goodG2B(), !insn.addr !296
  ret i64 %2, !insn.addr !297
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_20cc:
  %0 = call i32 @time(i32* null), !insn.addr !298
  call void @srand(i32 %0), !insn.addr !299
  %1 = call i64 @printLine(i64* bitcast ([18 x i8]* @global_var_3090 to i64*)), !insn.addr !300
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_environment_snprintf_21_good(), !insn.addr !301
  %3 = call i64 @printLine(i64* bitcast ([16 x i8]* @global_var_30a2 to i64*)), !insn.addr !302
  %4 = call i64 @printLine(i64* bitcast ([17 x i8]* @global_var_30b2 to i64*)), !insn.addr !303
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_environment_snprintf_21_bad(), !insn.addr !304
  %6 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_30c3 to i64*)), !insn.addr !305
  ret i64 0, !insn.addr !306

; uselistorder directives
  uselistorder i64 0, { 15, 0, 1, 52, 2, 53, 3, 54, 4, 55, 5, 23, 24, 56, 6, 25, 26, 57, 7, 58, 16, 27, 28, 9, 8, 20, 10, 11, 21, 29, 30, 12, 22, 31, 32, 33, 34, 35, 36, 13, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 17, 18, 59, 60, 19, 14, 61, 51 }
  uselistorder i64 (i64*)* @printLine, { 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2148:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !307

; uselistorder directives
  uselistorder i32 1, { 22, 54, 45, 24, 46, 25, 55, 47, 26, 48, 27, 49, 28, 50, 29, 56, 51, 30, 52, 31, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 34, 33, 32, 23, 43, 37, 36, 35, 38, 3, 1, 44, 39, 0, 40, 41, 2, 53, 42 }
}

declare i8* @getenv(i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i8* @strncat(i8*, i8*, i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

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
!6 = !{i64 4388}
!7 = !{i64 4404}
!8 = !{i64 4420}
!9 = !{i64 4436}
!10 = !{i64 4452}
!11 = !{i64 4468}
!12 = !{i64 4484}
!13 = !{i64 4500}
!14 = !{i64 4516}
!15 = !{i64 4532}
!16 = !{i64 4548}
!17 = !{i64 4564}
!18 = !{i64 4580}
!19 = !{i64 4596}
!20 = !{i64 4612}
!21 = !{i64 4628}
!22 = !{i64 4671}
!23 = !{i64 4677}
!24 = !{i64 4728}
!25 = !{i64 4792}
!26 = !{i64 4804}
!27 = !{i64 4811}
!28 = !{i64 4814}
!29 = !{i64 4825}
!30 = !{i64 4827}
!31 = !{i64 4834}
!32 = !{i64 4839}
!33 = !{i64 4844}
!34 = !{i64 4852}
!35 = !{i64 4856}
!36 = !{i64 4868}
!37 = !{i64 4873}
!38 = !{i64 4889}
!39 = !{i64 4894}
!40 = !{i64 4903}
!41 = !{i64 4910}
!42 = !{i64 4911}
!43 = !{i64 4927}
!44 = !{i64 4932}
!45 = !{i64 4956}
!46 = !{i64 4963}
!47 = !{i64 4982}
!48 = !{i64 4999}
!49 = !{i64 5006}
!50 = !{i64 5046}
!51 = !{i64 5053}
!52 = !{i64 5066}
!53 = !{i64 5071}
!54 = !{i64 5075}
!55 = !{i64 5080}
!56 = !{i64 5085}
!57 = !{i64 5105}
!58 = !{i64 5112}
!59 = !{i64 5151}
!60 = !{i64 5158}
!61 = !{i64 5197}
!62 = !{i64 5204}
!63 = !{i64 5243}
!64 = !{i64 5250}
!65 = !{i64 5265}
!66 = !{i64 5272}
!67 = !{i64 5289}
!68 = !{i64 5296}
!69 = !{i64 5297}
!70 = !{i64 5312}
!71 = !{i64 5330}
!72 = !{i64 5362}
!73 = !{i64 5372}
!74 = !{i64 5381}
!75 = !{i64 5383}
!76 = !{i64 5389}
!77 = !{i64 5402}
!78 = !{i64 5425}
!79 = !{i64 5432}
!80 = !{i64 5447}
!81 = !{i64 5454}
!82 = !{i64 5471}
!83 = !{i64 5478}
!84 = !{i64 5491}
!85 = !{i64 5500}
!86 = !{i64 5520}
!87 = !{i64 5527}
!88 = !{i64 5548}
!89 = !{i64 5557}
!90 = !{i64 5574}
!91 = !{i64 5581}
!92 = !{i64 5582}
!93 = !{i64 5660}
!94 = !{i64 5664}
!95 = !{i64 5620}
!96 = !{i64 5623}
!97 = !{i64 5629}
!98 = !{i64 5646}
!99 = !{i64 5651}
!100 = !{i64 5676}
!101 = !{i64 5683}
!102 = !{i64 5684}
!103 = !{i64 5708}
!104 = !{i64 5806}
!105 = !{i64 5810}
!106 = !{i64 5774}
!107 = !{i64 5779}
!108 = !{i64 5790}
!109 = !{i64 5795}
!110 = !{i64 5797}
!111 = !{i64 5812}
!112 = !{i64 5817}
!113 = !{i64 5824}
!114 = !{i64 5832}
!115 = !{i64 5835}
!116 = !{i64 5838}
!117 = !{i64 5842}
!118 = !{i64 5845}
!119 = !{i64 5848}
!120 = !{i64 5859}
!121 = !{i64 5861}
!122 = !{i64 5863}
!123 = !{i64 5868}
!124 = !{i64 5878}
!125 = !{i64 5886}
!126 = !{i64 5889}
!127 = !{i64 5892}
!128 = !{i64 5896}
!129 = !{i64 5899}
!130 = !{i64 5902}
!131 = !{i64 5913}
!132 = !{i64 5915}
!133 = !{i64 5929}
!134 = !{i64 5938}
!135 = !{i64 5940}
!136 = !{i64 5946}
!137 = !{i64 5947}
!138 = !{i64 5971}
!139 = !{i64 6073}
!140 = !{i64 6077}
!141 = !{i64 6041}
!142 = !{i64 6057}
!143 = !{i64 6062}
!144 = !{i64 6064}
!145 = !{i64 6083}
!146 = !{i64 6095}
!147 = !{i64 6098}
!148 = !{i64 6102}
!149 = !{i64 6107}
!150 = !{i64 6109}
!151 = !{i64 6119}
!152 = !{i64 6127}
!153 = !{i64 6130}
!154 = !{i64 6134}
!155 = !{i64 6139}
!156 = !{i64 6141}
!157 = !{i64 6155}
!158 = !{i64 6164}
!159 = !{i64 6166}
!160 = !{i64 6172}
!161 = !{i64 6187}
!162 = !{i64 6202}
!163 = !{i64 6211}
!164 = !{i64 6231}
!165 = !{i64 6233}
!166 = !{i64 6236}
!167 = !{i64 6247}
!168 = !{i64 6258}
!169 = !{i64 6269}
!170 = !{i64 6280}
!171 = !{i64 6291}
!172 = !{i64 6302}
!173 = !{i64 6313}
!174 = !{i64 6324}
!175 = !{i64 6335}
!176 = !{i64 6346}
!177 = !{i64 6357}
!178 = !{i64 6368}
!179 = !{i64 6379}
!180 = !{i64 6390}
!181 = !{i64 6401}
!182 = !{i64 6412}
!183 = !{i64 6423}
!184 = !{i64 6434}
!185 = !{i64 6435}
!186 = !{i64 6451}
!187 = !{i64 6466}
!188 = !{i64 6472}
!189 = !{i64 6474}
!190 = !{i64 6480}
!191 = !{i64 6604}
!192 = !{i64 6616}
!193 = !{i64 6626}
!194 = !{i64 6635}
!195 = !{i64 6637}
!196 = !{i64 6643}
!197 = !{i64 6644}
!198 = !{i64 6659}
!199 = !{i64 6674}
!200 = !{i64 6781}
!201 = !{i64 6798}
!202 = !{i64 6817}
!203 = !{i64 6826}
!204 = !{i64 6831}
!205 = !{i64 6856}
!206 = !{i64 6869}
!207 = !{i64 6874}
!208 = !{i64 6894}
!209 = !{i64 6904}
!210 = !{i64 6913}
!211 = !{i64 6915}
!212 = !{i64 6921}
!213 = !{i64 6922}
!214 = !{i64 6938}
!215 = !{i64 6953}
!216 = !{i64 6959}
!217 = !{i64 6961}
!218 = !{i64 6973}
!219 = !{i64 6978}
!220 = !{i64 6983}
!221 = !{i64 7117}
!222 = !{i64 7129}
!223 = !{i64 7139}
!224 = !{i64 7148}
!225 = !{i64 7150}
!226 = !{i64 7156}
!227 = !{i64 7157}
!228 = !{i64 7172}
!229 = !{i64 7187}
!230 = !{i64 7294}
!231 = !{i64 7311}
!232 = !{i64 7330}
!233 = !{i64 7339}
!234 = !{i64 7344}
!235 = !{i64 7369}
!236 = !{i64 7382}
!237 = !{i64 7387}
!238 = !{i64 7407}
!239 = !{i64 7417}
!240 = !{i64 7426}
!241 = !{i64 7428}
!242 = !{i64 7434}
!243 = !{i64 7435}
!244 = !{i64 7451}
!245 = !{i64 7466}
!246 = !{i64 7472}
!247 = !{i64 7474}
!248 = !{i64 7480}
!249 = !{i64 7614}
!250 = !{i64 7626}
!251 = !{i64 7636}
!252 = !{i64 7645}
!253 = !{i64 7647}
!254 = !{i64 7653}
!255 = !{i64 7654}
!256 = !{i64 7669}
!257 = !{i64 7684}
!258 = !{i64 7791}
!259 = !{i64 7808}
!260 = !{i64 7827}
!261 = !{i64 7836}
!262 = !{i64 7841}
!263 = !{i64 7866}
!264 = !{i64 7879}
!265 = !{i64 7884}
!266 = !{i64 7904}
!267 = !{i64 7914}
!268 = !{i64 7923}
!269 = !{i64 7925}
!270 = !{i64 7931}
!271 = !{i64 7932}
!272 = !{i64 7948}
!273 = !{i64 7963}
!274 = !{i64 7969}
!275 = !{i64 7971}
!276 = !{i64 7977}
!277 = !{i64 8101}
!278 = !{i64 8113}
!279 = !{i64 8123}
!280 = !{i64 8132}
!281 = !{i64 8134}
!282 = !{i64 8140}
!283 = !{i64 8141}
!284 = !{i64 8153}
!285 = !{i64 8275}
!286 = !{i64 8303}
!287 = !{i64 8306}
!288 = !{i64 8310}
!289 = !{i64 8327}
!290 = !{i64 8337}
!291 = !{i64 8346}
!292 = !{i64 8348}
!293 = !{i64 8354}
!294 = !{i64 8368}
!295 = !{i64 8378}
!296 = !{i64 8388}
!297 = !{i64 8395}
!298 = !{i64 8420}
!299 = !{i64 8427}
!300 = !{i64 8442}
!301 = !{i64 8452}
!302 = !{i64 8467}
!303 = !{i64 8482}
!304 = !{i64 8492}
!305 = !{i64 8507}
!306 = !{i64 8518}
!307 = !{i64 8532}
