source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_5020 = global i64 0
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
@global_var_3078 = constant [3 x i8] c"%s\00"
@global_var_307b = constant [21 x i8] c"Benign, fixed string\00"
@global_var_3090 = constant [18 x i8] c"Calling good()...\00"
@global_var_30a2 = constant [16 x i8] c"Finished good()\00"
@global_var_30b2 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30c3 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_3051 = external constant i8*
@global_var_5018 = local_unnamed_addr global i32 5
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

define i8* @function_1190(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i8* @strncat(i8* %dest, i8* %src, i32 %n), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define void @function_11a0(i32 %seed) local_unnamed_addr {
dec_label_pc_11a0:
  call void @srand(i32 %seed), !insn.addr !14
  ret void, !insn.addr !14
}

define i32 @function_11b0(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11c0(i32* %timer) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @time(i32* %timer), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11d0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11e0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_11f0(i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @vprintf(i8* %format, i64 %arg), !insn.addr !19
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
  %3 = call i32 @__libc_start_main(i64 8946, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
  %4 = call i64 @__asm_hlt(), !insn.addr !23
  unreachable, !insn.addr !23
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 ptrtoint (i64* @global_var_5020 to i64), !insn.addr !24
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1280:
  ret i64 0, !insn.addr !25
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5020 to i8*), align 8, !insn.addr !26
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
  store i8 1, i8* bitcast (i64* @global_var_5020 to i8*), align 8, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64 @register_tm_clones(), !insn.addr !36
  ret i64 %0, !insn.addr !36
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1309:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %0 = icmp eq i64 %arg1, 0, !insn.addr !38
  br i1 %0, label %dec_label_pc_132c, label %dec_label_pc_1320, !insn.addr !39

dec_label_pc_1320:                                ; preds = %dec_label_pc_1309
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !40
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
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2, 11, 8, 9, 12, 10, 7, 6, 5, 4, 3, 13 }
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
  uselistorder i16** ()* @__ctype_b_loc, { 1, 0, 2 }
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

define i64 @badVaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1923:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !185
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
  %11 = trunc i64 %2 to i8, !insn.addr !186
  %12 = icmp eq i8 %11, 0, !insn.addr !186
  br i1 %12, label %dec_label_pc_1980, label %dec_label_pc_1960, !insn.addr !187

dec_label_pc_1960:                                ; preds = %dec_label_pc_1923
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !188
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !189
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !190
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !191
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !192
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !193
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !194
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !195
  br label %dec_label_pc_1980, !insn.addr !195

dec_label_pc_1980:                                ; preds = %dec_label_pc_1960, %dec_label_pc_1923
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !196
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !197
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !198
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !199
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !199
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !200
  %26 = icmp eq i64 %21, %25, !insn.addr !200
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !201
  br i1 %26, label %dec_label_pc_19f0, label %dec_label_pc_19eb, !insn.addr !201

dec_label_pc_19eb:                                ; preds = %dec_label_pc_1980
  call void @__stack_chk_fail(), !insn.addr !202
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !202
  br label %dec_label_pc_19f0, !insn.addr !202

dec_label_pc_19f0:                                ; preds = %dec_label_pc_19eb, %dec_label_pc_1980
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !203

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_environment_vprintf_07_bad() local_unnamed_addr {
dec_label_pc_19f2:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !204
  %rcx.0.reg2mem = alloca i64, !insn.addr !204
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !205
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !206
  %4 = load i32, i32* inttoptr (i64 20504 to i32*), align 8, !insn.addr !207
  %5 = icmp eq i32 %4, 5, !insn.addr !208
  %6 = icmp eq i1 %5, false, !insn.addr !209
  br i1 %6, label %dec_label_pc_1ae3, label %dec_label_pc_1a8d, !insn.addr !209

dec_label_pc_1a8d:                                ; preds = %dec_label_pc_19f2
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !210
  %9 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !211
  %10 = icmp eq i8* %9, null, !insn.addr !212
  br i1 %10, label %dec_label_pc_1ae3, label %dec_label_pc_1aba, !insn.addr !213

dec_label_pc_1aba:                                ; preds = %dec_label_pc_1a8d
  %11 = sext i32 %8 to i64, !insn.addr !210
  %12 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !214
  %13 = add i64 %11, %12, !insn.addr !215
  %14 = inttoptr i64 %13 to i8*, !insn.addr !216
  %15 = sub i32 99, %8, !insn.addr !216
  %16 = call i8* @strncat(i8* %14, i8* nonnull %9, i32 %15), !insn.addr !216
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !216
  br label %dec_label_pc_1ae3, !insn.addr !216

dec_label_pc_1ae3:                                ; preds = %dec_label_pc_1aba, %dec_label_pc_1a8d, %dec_label_pc_19f2
  %17 = load i32, i32* @global_var_5018, align 4, !insn.addr !217
  %18 = icmp eq i32 %17, 5, !insn.addr !218
  %19 = icmp eq i1 %18, false, !insn.addr !219
  br i1 %19, label %dec_label_pc_1b0c, label %dec_label_pc_1aee, !insn.addr !219

dec_label_pc_1aee:                                ; preds = %dec_label_pc_1ae3
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !220
  %21 = call i64 @badVaSinkB(i64 %20, i64 %20, i64 %20, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !221
  br label %dec_label_pc_1b0c, !insn.addr !221

dec_label_pc_1b0c:                                ; preds = %dec_label_pc_1aee, %dec_label_pc_1ae3
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !222
  %23 = icmp eq i64 %3, %22, !insn.addr !222
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !223
  br i1 %23, label %dec_label_pc_1b21, label %dec_label_pc_1b1c, !insn.addr !223

dec_label_pc_1b1c:                                ; preds = %dec_label_pc_1b0c
  call void @__stack_chk_fail(), !insn.addr !224
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !224
  br label %dec_label_pc_1b21, !insn.addr !224

dec_label_pc_1b21:                                ; preds = %dec_label_pc_1b1c, %dec_label_pc_1b0c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !225

; uselistorder directives
  uselistorder i64 %20, { 1, 0, 2 }
  uselistorder i64* %0, { 1, 0 }
}

define i64 @goodB2G1VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1b23:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !226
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
  %11 = trunc i64 %2 to i8, !insn.addr !227
  %12 = icmp eq i8 %11, 0, !insn.addr !227
  br i1 %12, label %dec_label_pc_1b80, label %dec_label_pc_1b60, !insn.addr !228

dec_label_pc_1b60:                                ; preds = %dec_label_pc_1b23
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !229
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !230
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !231
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !232
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !233
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !234
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !235
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !236
  br label %dec_label_pc_1b80, !insn.addr !236

dec_label_pc_1b80:                                ; preds = %dec_label_pc_1b60, %dec_label_pc_1b23
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !237
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !238
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !239
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3078, i64 0, i64 0), i64 %22), !insn.addr !240
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !241
  %25 = icmp eq i64 %21, %24, !insn.addr !241
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !242
  br i1 %25, label %dec_label_pc_1bf0, label %dec_label_pc_1beb, !insn.addr !242

dec_label_pc_1beb:                                ; preds = %dec_label_pc_1b80
  call void @__stack_chk_fail(), !insn.addr !243
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !243
  br label %dec_label_pc_1bf0, !insn.addr !243

dec_label_pc_1bf0:                                ; preds = %dec_label_pc_1beb, %dec_label_pc_1b80
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !244

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1bf2:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !245
  %rcx.0.reg2mem = alloca i64, !insn.addr !245
  %.reg2mem = alloca i32, !insn.addr !245
  %rcx.0.ph.reg2mem = alloca i64, !insn.addr !245
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !246
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !247
  %4 = load i32, i32* @global_var_5018, align 4
  %5 = icmp eq i32 %4, 5, !insn.addr !248
  %6 = icmp eq i1 %5, false, !insn.addr !249
  store i32 %4, i32* %.reg2mem, !insn.addr !249
  br i1 %6, label %dec_label_pc_1ce3, label %dec_label_pc_1c8d, !insn.addr !249

dec_label_pc_1c8d:                                ; preds = %dec_label_pc_1bf2
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !250
  %9 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !251
  %10 = icmp eq i8* %9, null, !insn.addr !252
  br i1 %10, label %dec_label_pc_1ce3thread-pre-split, label %dec_label_pc_1cba, !insn.addr !253

dec_label_pc_1cba:                                ; preds = %dec_label_pc_1c8d
  %11 = sext i32 %8 to i64, !insn.addr !250
  %12 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !254
  %13 = add i64 %11, %12, !insn.addr !255
  %14 = inttoptr i64 %13 to i8*, !insn.addr !256
  %15 = sub i32 99, %8, !insn.addr !256
  %16 = call i8* @strncat(i8* %14, i8* nonnull %9, i32 %15), !insn.addr !256
  store i64 %13, i64* %rcx.0.ph.reg2mem, !insn.addr !256
  br label %dec_label_pc_1ce3thread-pre-split, !insn.addr !256

dec_label_pc_1ce3thread-pre-split:                ; preds = %dec_label_pc_1c8d, %dec_label_pc_1cba
  %rcx.0.ph.reload = load i64, i64* %rcx.0.ph.reg2mem
  %.pr = load i32, i32* @global_var_5018, align 4
  store i32 %.pr, i32* %.reg2mem
  store i64 %rcx.0.ph.reload, i64* %rcx.0.reg2mem
  br label %dec_label_pc_1ce3

dec_label_pc_1ce3:                                ; preds = %dec_label_pc_1ce3thread-pre-split, %dec_label_pc_1bf2
  %.reload = load i32, i32* %.reg2mem, !insn.addr !257
  %17 = icmp eq i32 %.reload, 5, !insn.addr !258
  br i1 %17, label %dec_label_pc_1cff, label %dec_label_pc_1cee, !insn.addr !259

dec_label_pc_1cee:                                ; preds = %dec_label_pc_1ce3
  %18 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_307b to i64)), !insn.addr !260
  br label %dec_label_pc_1d1d, !insn.addr !261

dec_label_pc_1cff:                                ; preds = %dec_label_pc_1ce3
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %19 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !262
  %20 = call i64 @goodB2G1VaSinkG(i64 %19, i64 %19, i64 %19, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !263
  br label %dec_label_pc_1d1d, !insn.addr !263

dec_label_pc_1d1d:                                ; preds = %dec_label_pc_1cff, %dec_label_pc_1cee
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !264
  %22 = icmp eq i64 %3, %21, !insn.addr !264
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !265
  br i1 %22, label %dec_label_pc_1d32, label %dec_label_pc_1d2d, !insn.addr !265

dec_label_pc_1d2d:                                ; preds = %dec_label_pc_1d1d
  call void @__stack_chk_fail(), !insn.addr !266
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !266
  br label %dec_label_pc_1d32, !insn.addr !266

dec_label_pc_1d32:                                ; preds = %dec_label_pc_1d2d, %dec_label_pc_1d1d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !267

; uselistorder directives
  uselistorder i64 %19, { 1, 0, 2 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder label %dec_label_pc_1ce3thread-pre-split, { 1, 0 }
}

define i64 @goodB2G2VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1d34:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !268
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
  %11 = trunc i64 %2 to i8, !insn.addr !269
  %12 = icmp eq i8 %11, 0, !insn.addr !269
  br i1 %12, label %dec_label_pc_1d91, label %dec_label_pc_1d71, !insn.addr !270

dec_label_pc_1d71:                                ; preds = %dec_label_pc_1d34
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !271
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !272
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !273
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !274
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !275
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !276
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !277
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !278
  br label %dec_label_pc_1d91, !insn.addr !278

dec_label_pc_1d91:                                ; preds = %dec_label_pc_1d71, %dec_label_pc_1d34
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !279
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !280
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !281
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3078, i64 0, i64 0), i64 %22), !insn.addr !282
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !283
  %25 = icmp eq i64 %21, %24, !insn.addr !283
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !284
  br i1 %25, label %dec_label_pc_1e01, label %dec_label_pc_1dfc, !insn.addr !284

dec_label_pc_1dfc:                                ; preds = %dec_label_pc_1d91
  call void @__stack_chk_fail(), !insn.addr !285
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !285
  br label %dec_label_pc_1e01, !insn.addr !285

dec_label_pc_1e01:                                ; preds = %dec_label_pc_1dfc, %dec_label_pc_1d91
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !286

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1e03:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !287
  %rcx.0.reg2mem = alloca i64, !insn.addr !287
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !288
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !289
  %4 = load i32, i32* @global_var_5018, align 4, !insn.addr !290
  %5 = icmp eq i32 %4, 5, !insn.addr !291
  %6 = icmp eq i1 %5, false, !insn.addr !292
  br i1 %6, label %dec_label_pc_1ef4, label %dec_label_pc_1e9e, !insn.addr !292

dec_label_pc_1e9e:                                ; preds = %dec_label_pc_1e03
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !293
  %9 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !294
  %10 = icmp eq i8* %9, null, !insn.addr !295
  br i1 %10, label %dec_label_pc_1ef4, label %dec_label_pc_1ecb, !insn.addr !296

dec_label_pc_1ecb:                                ; preds = %dec_label_pc_1e9e
  %11 = sext i32 %8 to i64, !insn.addr !293
  %12 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !297
  %13 = add i64 %11, %12, !insn.addr !298
  %14 = inttoptr i64 %13 to i8*, !insn.addr !299
  %15 = sub i32 99, %8, !insn.addr !299
  %16 = call i8* @strncat(i8* %14, i8* nonnull %9, i32 %15), !insn.addr !299
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !299
  br label %dec_label_pc_1ef4, !insn.addr !299

dec_label_pc_1ef4:                                ; preds = %dec_label_pc_1ecb, %dec_label_pc_1e9e, %dec_label_pc_1e03
  %17 = load i32, i32* @global_var_5018, align 4, !insn.addr !300
  %18 = icmp eq i32 %17, 5, !insn.addr !301
  %19 = icmp eq i1 %18, false, !insn.addr !302
  br i1 %19, label %dec_label_pc_1f1d, label %dec_label_pc_1eff, !insn.addr !302

dec_label_pc_1eff:                                ; preds = %dec_label_pc_1ef4
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !303
  %21 = call i64 @goodB2G2VaSinkG(i64 %20, i64 %20, i64 %20, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !304
  br label %dec_label_pc_1f1d, !insn.addr !304

dec_label_pc_1f1d:                                ; preds = %dec_label_pc_1eff, %dec_label_pc_1ef4
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !305
  %23 = icmp eq i64 %3, %22, !insn.addr !305
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !306
  br i1 %23, label %dec_label_pc_1f32, label %dec_label_pc_1f2d, !insn.addr !306

dec_label_pc_1f2d:                                ; preds = %dec_label_pc_1f1d
  call void @__stack_chk_fail(), !insn.addr !307
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !307
  br label %dec_label_pc_1f32, !insn.addr !307

dec_label_pc_1f32:                                ; preds = %dec_label_pc_1f2d, %dec_label_pc_1f1d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !308

; uselistorder directives
  uselistorder i64 %20, { 1, 0, 2 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i8* (i8*, i8*, i32)* @strncat, { 0, 2, 1, 3 }
  uselistorder i8* (i8*)* @getenv, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
}

define i64 @goodG2B1VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1f34:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !309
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
  %11 = trunc i64 %2 to i8, !insn.addr !310
  %12 = icmp eq i8 %11, 0, !insn.addr !310
  br i1 %12, label %dec_label_pc_1f91, label %dec_label_pc_1f71, !insn.addr !311

dec_label_pc_1f71:                                ; preds = %dec_label_pc_1f34
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !312
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !313
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !314
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !315
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !316
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !317
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !318
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !319
  br label %dec_label_pc_1f91, !insn.addr !319

dec_label_pc_1f91:                                ; preds = %dec_label_pc_1f71, %dec_label_pc_1f34
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !320
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !321
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !322
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !323
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !323
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !324
  %26 = icmp eq i64 %21, %25, !insn.addr !324
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !325
  br i1 %26, label %dec_label_pc_2001, label %dec_label_pc_1ffc, !insn.addr !325

dec_label_pc_1ffc:                                ; preds = %dec_label_pc_1f91
  call void @__stack_chk_fail(), !insn.addr !326
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !326
  br label %dec_label_pc_2001, !insn.addr !326

dec_label_pc_2001:                                ; preds = %dec_label_pc_1ffc, %dec_label_pc_1f91
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !327

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_2003:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !328
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !329
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !330
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !331
  %6 = load i32, i32* @global_var_5018, align 4, !insn.addr !332
  %7 = icmp eq i32 %6, 5, !insn.addr !333
  br i1 %7, label %dec_label_pc_20c8.thread, label %dec_label_pc_20c8, !insn.addr !334

dec_label_pc_20c8.thread:                         ; preds = %dec_label_pc_2003
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !335
  %8 = add i64 %5, 8, !insn.addr !336
  %9 = inttoptr i64 %8 to i64*, !insn.addr !336
  store i64 32777976880262761, i64* %9, align 8, !insn.addr !336
  br label %dec_label_pc_20d3

dec_label_pc_20c8:                                ; preds = %dec_label_pc_2003
  %10 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_307b to i64)), !insn.addr !337
  %.pre = load i32, i32* @global_var_5018, align 4
  %phitmp = icmp eq i32 %.pre, 5
  %phitmp1 = icmp eq i1 %phitmp, false
  br i1 %phitmp1, label %dec_label_pc_20eb, label %dec_label_pc_20d3, !insn.addr !338

dec_label_pc_20d3:                                ; preds = %dec_label_pc_20c8.thread, %dec_label_pc_20c8
  %11 = call i64 @goodG2B1VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !339
  br label %dec_label_pc_20eb, !insn.addr !339

dec_label_pc_20eb:                                ; preds = %dec_label_pc_20d3, %dec_label_pc_20c8
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !340
  %13 = icmp eq i64 %4, %12, !insn.addr !340
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !341
  br i1 %13, label %dec_label_pc_2100, label %dec_label_pc_20fb, !insn.addr !341

dec_label_pc_20fb:                                ; preds = %dec_label_pc_20eb
  call void @__stack_chk_fail(), !insn.addr !342
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !342
  br label %dec_label_pc_2100, !insn.addr !342

dec_label_pc_2100:                                ; preds = %dec_label_pc_20fb, %dec_label_pc_20eb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !343

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder label %dec_label_pc_20d3, { 1, 0 }
}

define i64 @goodG2B2VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2102:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !344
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
  %11 = trunc i64 %2 to i8, !insn.addr !345
  %12 = icmp eq i8 %11, 0, !insn.addr !345
  br i1 %12, label %dec_label_pc_215f, label %dec_label_pc_213f, !insn.addr !346

dec_label_pc_213f:                                ; preds = %dec_label_pc_2102
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !347
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !348
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !349
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !350
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !351
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !352
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !353
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !354
  br label %dec_label_pc_215f, !insn.addr !354

dec_label_pc_215f:                                ; preds = %dec_label_pc_213f, %dec_label_pc_2102
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !355
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !356
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !357
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !358
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !358
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !359
  %26 = icmp eq i64 %21, %25, !insn.addr !359
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !360
  br i1 %26, label %dec_label_pc_21cf, label %dec_label_pc_21ca, !insn.addr !360

dec_label_pc_21ca:                                ; preds = %dec_label_pc_215f
  call void @__stack_chk_fail(), !insn.addr !361
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !361
  br label %dec_label_pc_21cf, !insn.addr !361

dec_label_pc_21cf:                                ; preds = %dec_label_pc_21ca, %dec_label_pc_215f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !362

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (i8*, i64)* @vprintf, { 4, 3, 2, 1, 0, 5 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_21d1:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !363
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !364
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !365
  %5 = load i32, i32* @global_var_5018, align 4, !insn.addr !366
  %6 = icmp eq i32 %5, 5
  %7 = icmp eq i1 %6, false
  br i1 %7, label %dec_label_pc_22a8, label %dec_label_pc_2290, !insn.addr !367

dec_label_pc_2290:                                ; preds = %dec_label_pc_21d1
  %8 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !368
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !369
  %9 = add i64 %8, 8, !insn.addr !370
  %10 = inttoptr i64 %9 to i64*, !insn.addr !370
  store i64 32777976880262761, i64* %10, align 8, !insn.addr !370
  %11 = call i64 @goodG2B2VaSinkB(i64 %8, i64 %8, i64 %8, i64 %3, i64 %2, i64 %1), !insn.addr !371
  br label %dec_label_pc_22a8, !insn.addr !371

dec_label_pc_22a8:                                ; preds = %dec_label_pc_21d1, %dec_label_pc_2290
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !372
  %13 = icmp eq i64 %4, %12, !insn.addr !372
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !373
  br i1 %13, label %dec_label_pc_22bd, label %dec_label_pc_22b8, !insn.addr !373

dec_label_pc_22b8:                                ; preds = %dec_label_pc_22a8
  call void @__stack_chk_fail(), !insn.addr !374
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !374
  br label %dec_label_pc_22bd, !insn.addr !374

dec_label_pc_22bd:                                ; preds = %dec_label_pc_22b8, %dec_label_pc_22a8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !375

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 10, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 0, 12, 13 }
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i1 false, { 3, 0, 4, 5, 6, 7, 8, 9, 10, 1, 11, 12, 2, 13 }
  uselistorder i32 5, { 1, 0, 2, 3, 4, 5, 6, 7, 8, 9 }
  uselistorder i32* @global_var_5018, { 7, 0, 6, 5, 4, 1, 3, 2 }
  uselistorder label %dec_label_pc_22a8, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_environment_vprintf_07_good() local_unnamed_addr {
dec_label_pc_22bf:
  %0 = call i64 @goodG2B1(), !insn.addr !376
  %1 = call i64 @goodG2B2(), !insn.addr !377
  %2 = call i64 @goodB2G1(), !insn.addr !378
  %3 = call i64 @goodB2G2(), !insn.addr !379
  ret i64 %3, !insn.addr !380
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_22f2:
  %0 = call i32 @time(i32* null), !insn.addr !381
  call void @srand(i32 %0), !insn.addr !382
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3090 to i64)), !insn.addr !383
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_environment_vprintf_07_good(), !insn.addr !384
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_30a2 to i64)), !insn.addr !385
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30b2 to i64)), !insn.addr !386
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_environment_vprintf_07_bad(), !insn.addr !387
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30c3 to i64)), !insn.addr !388
  ret i64 0, !insn.addr !389

; uselistorder directives
  uselistorder i64 0, { 17, 0, 54, 1, 2, 55, 3, 4, 56, 5, 6, 57, 7, 25, 26, 8, 27, 28, 58, 9, 18, 29, 30, 11, 10, 22, 12, 13, 23, 31, 32, 14, 24, 33, 34, 35, 36, 37, 38, 15, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 19, 20, 59, 60, 61, 21, 16, 62, 53 }
  uselistorder i64 (i64)* @printLine, { 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2370:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !390

; uselistorder directives
  uselistorder i32 1, { 37, 67, 39, 36, 68, 40, 35, 6, 69, 41, 34, 70, 42, 33, 5, 71, 44, 43, 32, 72, 45, 31, 4, 73, 49, 48, 47, 46, 30, 74, 50, 29, 3, 75, 52, 51, 28, 76, 53, 27, 2, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 56, 55, 54, 38, 65, 59, 58, 57, 60, 8, 1, 66, 61, 0, 62, 63, 7, 77, 64 }
}

declare i8* @getenv(i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @strncat(i8*, i8*, i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @vprintf(i8*, i64) local_unnamed_addr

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
!186 = !{i64 6492}
!187 = !{i64 6494}
!188 = !{i64 6496}
!189 = !{i64 6500}
!190 = !{i64 6504}
!191 = !{i64 6508}
!192 = !{i64 6512}
!193 = !{i64 6516}
!194 = !{i64 6520}
!195 = !{i64 6524}
!196 = !{i64 6528}
!197 = !{i64 6546}
!198 = !{i64 6605}
!199 = !{i64 6611}
!200 = !{i64 6624}
!201 = !{i64 6633}
!202 = !{i64 6635}
!203 = !{i64 6641}
!204 = !{i64 6642}
!205 = !{i64 6657}
!206 = !{i64 6672}
!207 = !{i64 6786}
!208 = !{i64 6792}
!209 = !{i64 6795}
!210 = !{i64 6807}
!211 = !{i64 6826}
!212 = !{i64 6835}
!213 = !{i64 6840}
!214 = !{i64 6854}
!215 = !{i64 6865}
!216 = !{i64 6878}
!217 = !{i64 6883}
!218 = !{i64 6889}
!219 = !{i64 6892}
!220 = !{i64 6894}
!221 = !{i64 6919}
!222 = !{i64 6929}
!223 = !{i64 6938}
!224 = !{i64 6940}
!225 = !{i64 6946}
!226 = !{i64 6947}
!227 = !{i64 7004}
!228 = !{i64 7006}
!229 = !{i64 7008}
!230 = !{i64 7012}
!231 = !{i64 7016}
!232 = !{i64 7020}
!233 = !{i64 7024}
!234 = !{i64 7028}
!235 = !{i64 7032}
!236 = !{i64 7036}
!237 = !{i64 7040}
!238 = !{i64 7058}
!239 = !{i64 7110}
!240 = !{i64 7123}
!241 = !{i64 7136}
!242 = !{i64 7145}
!243 = !{i64 7147}
!244 = !{i64 7153}
!245 = !{i64 7154}
!246 = !{i64 7169}
!247 = !{i64 7184}
!248 = !{i64 7304}
!249 = !{i64 7307}
!250 = !{i64 7319}
!251 = !{i64 7338}
!252 = !{i64 7347}
!253 = !{i64 7352}
!254 = !{i64 7366}
!255 = !{i64 7377}
!256 = !{i64 7390}
!257 = !{i64 7395}
!258 = !{i64 7401}
!259 = !{i64 7404}
!260 = !{i64 7416}
!261 = !{i64 7421}
!262 = !{i64 7423}
!263 = !{i64 7448}
!264 = !{i64 7458}
!265 = !{i64 7467}
!266 = !{i64 7469}
!267 = !{i64 7475}
!268 = !{i64 7476}
!269 = !{i64 7533}
!270 = !{i64 7535}
!271 = !{i64 7537}
!272 = !{i64 7541}
!273 = !{i64 7545}
!274 = !{i64 7549}
!275 = !{i64 7553}
!276 = !{i64 7557}
!277 = !{i64 7561}
!278 = !{i64 7565}
!279 = !{i64 7569}
!280 = !{i64 7587}
!281 = !{i64 7639}
!282 = !{i64 7652}
!283 = !{i64 7665}
!284 = !{i64 7674}
!285 = !{i64 7676}
!286 = !{i64 7682}
!287 = !{i64 7683}
!288 = !{i64 7698}
!289 = !{i64 7713}
!290 = !{i64 7827}
!291 = !{i64 7833}
!292 = !{i64 7836}
!293 = !{i64 7848}
!294 = !{i64 7867}
!295 = !{i64 7876}
!296 = !{i64 7881}
!297 = !{i64 7895}
!298 = !{i64 7906}
!299 = !{i64 7919}
!300 = !{i64 7924}
!301 = !{i64 7930}
!302 = !{i64 7933}
!303 = !{i64 7935}
!304 = !{i64 7960}
!305 = !{i64 7970}
!306 = !{i64 7979}
!307 = !{i64 7981}
!308 = !{i64 7987}
!309 = !{i64 7988}
!310 = !{i64 8045}
!311 = !{i64 8047}
!312 = !{i64 8049}
!313 = !{i64 8053}
!314 = !{i64 8057}
!315 = !{i64 8061}
!316 = !{i64 8065}
!317 = !{i64 8069}
!318 = !{i64 8073}
!319 = !{i64 8077}
!320 = !{i64 8081}
!321 = !{i64 8099}
!322 = !{i64 8158}
!323 = !{i64 8164}
!324 = !{i64 8177}
!325 = !{i64 8186}
!326 = !{i64 8188}
!327 = !{i64 8194}
!328 = !{i64 8195}
!329 = !{i64 8207}
!330 = !{i64 8222}
!331 = !{i64 8329}
!332 = !{i64 8333}
!333 = !{i64 8339}
!334 = !{i64 8342}
!335 = !{i64 8385}
!336 = !{i64 8388}
!337 = !{i64 8354}
!338 = !{i64 8401}
!339 = !{i64 8422}
!340 = !{i64 8432}
!341 = !{i64 8441}
!342 = !{i64 8443}
!343 = !{i64 8449}
!344 = !{i64 8450}
!345 = !{i64 8507}
!346 = !{i64 8509}
!347 = !{i64 8511}
!348 = !{i64 8515}
!349 = !{i64 8519}
!350 = !{i64 8523}
!351 = !{i64 8527}
!352 = !{i64 8531}
!353 = !{i64 8535}
!354 = !{i64 8539}
!355 = !{i64 8543}
!356 = !{i64 8561}
!357 = !{i64 8620}
!358 = !{i64 8626}
!359 = !{i64 8639}
!360 = !{i64 8648}
!361 = !{i64 8650}
!362 = !{i64 8656}
!363 = !{i64 8657}
!364 = !{i64 8669}
!365 = !{i64 8684}
!366 = !{i64 8795}
!367 = !{i64 8804}
!368 = !{i64 8791}
!369 = !{i64 8830}
!370 = !{i64 8833}
!371 = !{i64 8867}
!372 = !{i64 8877}
!373 = !{i64 8886}
!374 = !{i64 8888}
!375 = !{i64 8894}
!376 = !{i64 8908}
!377 = !{i64 8918}
!378 = !{i64 8928}
!379 = !{i64 8938}
!380 = !{i64 8945}
!381 = !{i64 8970}
!382 = !{i64 8977}
!383 = !{i64 8992}
!384 = !{i64 9002}
!385 = !{i64 9017}
!386 = !{i64 9032}
!387 = !{i64 9042}
!388 = !{i64 9057}
!389 = !{i64 9068}
!390 = !{i64 9084}
