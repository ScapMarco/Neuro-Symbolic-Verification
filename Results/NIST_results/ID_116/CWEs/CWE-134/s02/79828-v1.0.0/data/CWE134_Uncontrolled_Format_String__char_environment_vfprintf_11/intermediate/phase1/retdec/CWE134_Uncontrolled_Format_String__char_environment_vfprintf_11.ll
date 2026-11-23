source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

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
@global_var_5018 = global %_IO_FILE* null
@global_var_5020 = local_unnamed_addr global i8 0
@global_var_3051 = external constant i8*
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

define i32 @function_11f0(%_IO_FILE* %s, i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @vfprintf(%_IO_FILE* %s, i8* %format, i64 %arg), !insn.addr !19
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
  %3 = call i32 @__libc_start_main(i64 9011, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
  %4 = call i64 @__asm_hlt(), !insn.addr !23
  unreachable, !insn.addr !23
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 ptrtoint (%_IO_FILE** @global_var_5018 to i64), !insn.addr !24
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1280:
  ret i64 0, !insn.addr !25
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_5020, align 1, !insn.addr !26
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
  store i8 1, i8* @global_var_5020, align 1, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35

; uselistorder directives
  uselistorder i8* @global_var_5020, { 1, 0 }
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
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 7, 1, 11, 8, 9, 12, 10, 6, 5, 4, 3, 2, 13 }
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
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !198
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !199
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !200
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !200
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !201
  %27 = icmp eq i64 %21, %26, !insn.addr !201
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !202
  br i1 %27, label %dec_label_pc_19f7, label %dec_label_pc_19f2, !insn.addr !202

dec_label_pc_19f2:                                ; preds = %dec_label_pc_1980
  call void @__stack_chk_fail(), !insn.addr !203
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !203
  br label %dec_label_pc_19f7, !insn.addr !203

dec_label_pc_19f7:                                ; preds = %dec_label_pc_19f2, %dec_label_pc_1980
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !204

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_environment_vfprintf_11_bad() local_unnamed_addr {
dec_label_pc_19f9:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !205
  %rcx.0.reg2mem = alloca i64, !insn.addr !205
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !206
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !207
  %4 = call i64 @globalReturnsTrue(), !insn.addr !208
  %5 = trunc i64 %4 to i32, !insn.addr !209
  %6 = icmp eq i32 %5, 0, !insn.addr !209
  br i1 %6, label %dec_label_pc_1aed, label %dec_label_pc_1a97, !insn.addr !210

dec_label_pc_1a97:                                ; preds = %dec_label_pc_19f9
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !211
  %9 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !212
  %10 = icmp eq i8* %9, null, !insn.addr !213
  br i1 %10, label %dec_label_pc_1aed, label %dec_label_pc_1ac4, !insn.addr !214

dec_label_pc_1ac4:                                ; preds = %dec_label_pc_1a97
  %11 = sext i32 %8 to i64, !insn.addr !211
  %12 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !215
  %13 = add i64 %11, %12, !insn.addr !216
  %14 = inttoptr i64 %13 to i8*, !insn.addr !217
  %15 = sub i32 99, %8, !insn.addr !217
  %16 = call i8* @strncat(i8* %14, i8* nonnull %9, i32 %15), !insn.addr !217
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !217
  br label %dec_label_pc_1aed, !insn.addr !217

dec_label_pc_1aed:                                ; preds = %dec_label_pc_1ac4, %dec_label_pc_1a97, %dec_label_pc_19f9
  %17 = call i64 @globalReturnsTrue(), !insn.addr !218
  %18 = trunc i64 %17 to i32, !insn.addr !219
  %19 = icmp eq i32 %18, 0, !insn.addr !219
  br i1 %19, label %dec_label_pc_1b19, label %dec_label_pc_1afb, !insn.addr !220

dec_label_pc_1afb:                                ; preds = %dec_label_pc_1aed
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !221
  %21 = call i64 @badVaSinkB(i64 %20, i64 %20, i64 %20, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !222
  br label %dec_label_pc_1b19, !insn.addr !222

dec_label_pc_1b19:                                ; preds = %dec_label_pc_1afb, %dec_label_pc_1aed
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !223
  %23 = icmp eq i64 %3, %22, !insn.addr !223
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !224
  br i1 %23, label %dec_label_pc_1b2e, label %dec_label_pc_1b29, !insn.addr !224

dec_label_pc_1b29:                                ; preds = %dec_label_pc_1b19
  call void @__stack_chk_fail(), !insn.addr !225
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !225
  br label %dec_label_pc_1b2e, !insn.addr !225

dec_label_pc_1b2e:                                ; preds = %dec_label_pc_1b29, %dec_label_pc_1b19
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !226

; uselistorder directives
  uselistorder i64 %20, { 1, 0, 2 }
  uselistorder i64* %0, { 1, 0 }
}

define i64 @goodB2G1VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1b30:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !227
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
  %11 = trunc i64 %2 to i8, !insn.addr !228
  %12 = icmp eq i8 %11, 0, !insn.addr !228
  br i1 %12, label %dec_label_pc_1b8d, label %dec_label_pc_1b6d, !insn.addr !229

dec_label_pc_1b6d:                                ; preds = %dec_label_pc_1b30
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !230
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !231
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !232
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !233
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !234
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !235
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !236
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !237
  br label %dec_label_pc_1b8d, !insn.addr !237

dec_label_pc_1b8d:                                ; preds = %dec_label_pc_1b6d, %dec_label_pc_1b30
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !238
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !239
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !240
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !241
  %24 = call i32 @vfprintf(%_IO_FILE* %22, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3078, i64 0, i64 0), i64 %23), !insn.addr !242
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !243
  %26 = icmp eq i64 %21, %25, !insn.addr !243
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !244
  br i1 %26, label %dec_label_pc_1c04, label %dec_label_pc_1bff, !insn.addr !244

dec_label_pc_1bff:                                ; preds = %dec_label_pc_1b8d
  call void @__stack_chk_fail(), !insn.addr !245
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !245
  br label %dec_label_pc_1c04, !insn.addr !245

dec_label_pc_1c04:                                ; preds = %dec_label_pc_1bff, %dec_label_pc_1b8d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !246

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1c06:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !247
  %rcx.0.reg2mem = alloca i64, !insn.addr !247
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !248
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !249
  %4 = call i64 @globalReturnsTrue(), !insn.addr !250
  %5 = trunc i64 %4 to i32, !insn.addr !251
  %6 = icmp eq i32 %5, 0, !insn.addr !251
  br i1 %6, label %dec_label_pc_1cfa, label %dec_label_pc_1ca4, !insn.addr !252

dec_label_pc_1ca4:                                ; preds = %dec_label_pc_1c06
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !253
  %9 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !254
  %10 = icmp eq i8* %9, null, !insn.addr !255
  br i1 %10, label %dec_label_pc_1cfa, label %dec_label_pc_1cd1, !insn.addr !256

dec_label_pc_1cd1:                                ; preds = %dec_label_pc_1ca4
  %11 = sext i32 %8 to i64, !insn.addr !253
  %12 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !257
  %13 = add i64 %11, %12, !insn.addr !258
  %14 = inttoptr i64 %13 to i8*, !insn.addr !259
  %15 = sub i32 99, %8, !insn.addr !259
  %16 = call i8* @strncat(i8* %14, i8* nonnull %9, i32 %15), !insn.addr !259
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !259
  br label %dec_label_pc_1cfa, !insn.addr !259

dec_label_pc_1cfa:                                ; preds = %dec_label_pc_1cd1, %dec_label_pc_1ca4, %dec_label_pc_1c06
  %17 = call i64 @globalReturnsFalse(), !insn.addr !260
  %18 = trunc i64 %17 to i32, !insn.addr !261
  %19 = icmp eq i32 %18, 0, !insn.addr !261
  br i1 %19, label %dec_label_pc_1d19, label %dec_label_pc_1d08, !insn.addr !262

dec_label_pc_1d08:                                ; preds = %dec_label_pc_1cfa
  %20 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_307b to i64)), !insn.addr !263
  br label %dec_label_pc_1d37, !insn.addr !264

dec_label_pc_1d19:                                ; preds = %dec_label_pc_1cfa
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %21 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !265
  %22 = call i64 @goodB2G1VaSinkG(i64 %21, i64 %21, i64 %21, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !266
  br label %dec_label_pc_1d37, !insn.addr !266

dec_label_pc_1d37:                                ; preds = %dec_label_pc_1d19, %dec_label_pc_1d08
  %23 = call i64 @__readfsqword(i64 40), !insn.addr !267
  %24 = icmp eq i64 %3, %23, !insn.addr !267
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !268
  br i1 %24, label %dec_label_pc_1d4c, label %dec_label_pc_1d47, !insn.addr !268

dec_label_pc_1d47:                                ; preds = %dec_label_pc_1d37
  call void @__stack_chk_fail(), !insn.addr !269
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !269
  br label %dec_label_pc_1d4c, !insn.addr !269

dec_label_pc_1d4c:                                ; preds = %dec_label_pc_1d47, %dec_label_pc_1d37
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !270

; uselistorder directives
  uselistorder i64 %21, { 1, 0, 2 }
  uselistorder i64* %0, { 1, 0 }
}

define i64 @goodB2G2VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1d4e:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !271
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
  %11 = trunc i64 %2 to i8, !insn.addr !272
  %12 = icmp eq i8 %11, 0, !insn.addr !272
  br i1 %12, label %dec_label_pc_1dab, label %dec_label_pc_1d8b, !insn.addr !273

dec_label_pc_1d8b:                                ; preds = %dec_label_pc_1d4e
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !274
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !275
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !276
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !277
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !278
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !279
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !280
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !281
  br label %dec_label_pc_1dab, !insn.addr !281

dec_label_pc_1dab:                                ; preds = %dec_label_pc_1d8b, %dec_label_pc_1d4e
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !282
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !283
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !284
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !285
  %24 = call i32 @vfprintf(%_IO_FILE* %22, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3078, i64 0, i64 0), i64 %23), !insn.addr !286
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !287
  %26 = icmp eq i64 %21, %25, !insn.addr !287
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !288
  br i1 %26, label %dec_label_pc_1e22, label %dec_label_pc_1e1d, !insn.addr !288

dec_label_pc_1e1d:                                ; preds = %dec_label_pc_1dab
  call void @__stack_chk_fail(), !insn.addr !289
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !289
  br label %dec_label_pc_1e22, !insn.addr !289

dec_label_pc_1e22:                                ; preds = %dec_label_pc_1e1d, %dec_label_pc_1dab
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !290

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1e24:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !291
  %rcx.0.reg2mem = alloca i64, !insn.addr !291
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !292
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !293
  %4 = call i64 @globalReturnsTrue(), !insn.addr !294
  %5 = trunc i64 %4 to i32, !insn.addr !295
  %6 = icmp eq i32 %5, 0, !insn.addr !295
  br i1 %6, label %dec_label_pc_1f18, label %dec_label_pc_1ec2, !insn.addr !296

dec_label_pc_1ec2:                                ; preds = %dec_label_pc_1e24
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !297
  %9 = call i8* @getenv(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !298
  %10 = icmp eq i8* %9, null, !insn.addr !299
  br i1 %10, label %dec_label_pc_1f18, label %dec_label_pc_1eef, !insn.addr !300

dec_label_pc_1eef:                                ; preds = %dec_label_pc_1ec2
  %11 = sext i32 %8 to i64, !insn.addr !297
  %12 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !301
  %13 = add i64 %11, %12, !insn.addr !302
  %14 = inttoptr i64 %13 to i8*, !insn.addr !303
  %15 = sub i32 99, %8, !insn.addr !303
  %16 = call i8* @strncat(i8* %14, i8* nonnull %9, i32 %15), !insn.addr !303
  store i64 %13, i64* %rcx.0.reg2mem, !insn.addr !303
  br label %dec_label_pc_1f18, !insn.addr !303

dec_label_pc_1f18:                                ; preds = %dec_label_pc_1eef, %dec_label_pc_1ec2, %dec_label_pc_1e24
  %17 = call i64 @globalReturnsTrue(), !insn.addr !304
  %18 = trunc i64 %17 to i32, !insn.addr !305
  %19 = icmp eq i32 %18, 0, !insn.addr !305
  br i1 %19, label %dec_label_pc_1f44, label %dec_label_pc_1f26, !insn.addr !306

dec_label_pc_1f26:                                ; preds = %dec_label_pc_1f18
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %20 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !307
  %21 = call i64 @goodB2G2VaSinkG(i64 %20, i64 %20, i64 %20, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !308
  br label %dec_label_pc_1f44, !insn.addr !308

dec_label_pc_1f44:                                ; preds = %dec_label_pc_1f26, %dec_label_pc_1f18
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !309
  %23 = icmp eq i64 %3, %22, !insn.addr !309
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !310
  br i1 %23, label %dec_label_pc_1f59, label %dec_label_pc_1f54, !insn.addr !310

dec_label_pc_1f54:                                ; preds = %dec_label_pc_1f44
  call void @__stack_chk_fail(), !insn.addr !311
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !311
  br label %dec_label_pc_1f59, !insn.addr !311

dec_label_pc_1f59:                                ; preds = %dec_label_pc_1f54, %dec_label_pc_1f44
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !312

; uselistorder directives
  uselistorder i64 %20, { 1, 0, 2 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i8* (i8*, i8*, i32)* @strncat, { 2, 1, 0, 3 }
  uselistorder i8* (i8*)* @getenv, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
}

define i64 @goodG2B1VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1f5b:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !313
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
  %11 = trunc i64 %2 to i8, !insn.addr !314
  %12 = icmp eq i8 %11, 0, !insn.addr !314
  br i1 %12, label %dec_label_pc_1fb8, label %dec_label_pc_1f98, !insn.addr !315

dec_label_pc_1f98:                                ; preds = %dec_label_pc_1f5b
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !316
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !317
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !318
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !319
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !320
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !321
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !322
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !323
  br label %dec_label_pc_1fb8, !insn.addr !323

dec_label_pc_1fb8:                                ; preds = %dec_label_pc_1f98, %dec_label_pc_1f5b
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !324
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !325
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !326
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !327
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !328
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !328
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !329
  %27 = icmp eq i64 %21, %26, !insn.addr !329
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !330
  br i1 %27, label %dec_label_pc_202f, label %dec_label_pc_202a, !insn.addr !330

dec_label_pc_202a:                                ; preds = %dec_label_pc_1fb8
  call void @__stack_chk_fail(), !insn.addr !331
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !331
  br label %dec_label_pc_202f, !insn.addr !331

dec_label_pc_202f:                                ; preds = %dec_label_pc_202a, %dec_label_pc_1fb8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !332

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_2031:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !333
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !334
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !335
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !336
  %6 = call i64 @globalReturnsFalse(), !insn.addr !337
  %7 = trunc i64 %6 to i32, !insn.addr !338
  %8 = icmp eq i32 %7, 0, !insn.addr !338
  br i1 %8, label %dec_label_pc_20da, label %dec_label_pc_20c9, !insn.addr !339

dec_label_pc_20c9:                                ; preds = %dec_label_pc_2031
  %9 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_307b to i64)), !insn.addr !340
  br label %dec_label_pc_20f9, !insn.addr !341

dec_label_pc_20da:                                ; preds = %dec_label_pc_2031
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !342
  %10 = add i64 %5, 8, !insn.addr !343
  %11 = inttoptr i64 %10 to i64*, !insn.addr !343
  store i64 32777976880262761, i64* %11, align 8, !insn.addr !343
  br label %dec_label_pc_20f9, !insn.addr !343

dec_label_pc_20f9:                                ; preds = %dec_label_pc_20da, %dec_label_pc_20c9
  %12 = call i64 @globalReturnsTrue(), !insn.addr !344
  %13 = trunc i64 %12 to i32, !insn.addr !345
  %14 = icmp eq i32 %13, 0, !insn.addr !345
  br i1 %14, label %dec_label_pc_211f, label %dec_label_pc_2107, !insn.addr !346

dec_label_pc_2107:                                ; preds = %dec_label_pc_20f9
  %15 = call i64 @goodG2B1VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !347
  br label %dec_label_pc_211f, !insn.addr !347

dec_label_pc_211f:                                ; preds = %dec_label_pc_2107, %dec_label_pc_20f9
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !348
  %17 = icmp eq i64 %4, %16, !insn.addr !348
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !349
  br i1 %17, label %dec_label_pc_2134, label %dec_label_pc_212f, !insn.addr !349

dec_label_pc_212f:                                ; preds = %dec_label_pc_211f
  call void @__stack_chk_fail(), !insn.addr !350
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !350
  br label %dec_label_pc_2134, !insn.addr !350

dec_label_pc_2134:                                ; preds = %dec_label_pc_212f, %dec_label_pc_211f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !351

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 ()* @globalReturnsFalse, { 1, 0 }
}

define i64 @goodG2B2VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2136:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !352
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
  %11 = trunc i64 %2 to i8, !insn.addr !353
  %12 = icmp eq i8 %11, 0, !insn.addr !353
  br i1 %12, label %dec_label_pc_2193, label %dec_label_pc_2173, !insn.addr !354

dec_label_pc_2173:                                ; preds = %dec_label_pc_2136
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !355
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !356
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !357
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !358
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !359
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !360
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !361
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !362
  br label %dec_label_pc_2193, !insn.addr !362

dec_label_pc_2193:                                ; preds = %dec_label_pc_2173, %dec_label_pc_2136
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !363
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !364
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !365
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !366
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !367
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !367
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !368
  %27 = icmp eq i64 %21, %26, !insn.addr !368
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !369
  br i1 %27, label %dec_label_pc_220a, label %dec_label_pc_2205, !insn.addr !369

dec_label_pc_2205:                                ; preds = %dec_label_pc_2193
  call void @__stack_chk_fail(), !insn.addr !370
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !370
  br label %dec_label_pc_220a, !insn.addr !370

dec_label_pc_220a:                                ; preds = %dec_label_pc_2205, %dec_label_pc_2193
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !371

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, i64)* @vfprintf, { 0, 1, 2, 4, 3, 5 }
  uselistorder %_IO_FILE** @global_var_5018, { 5, 4, 3, 2, 1, 0 }
  uselistorder i8 0, { 1, 2, 3, 4, 5, 6, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_220c:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !372
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !373
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !374
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !375
  %6 = call i64 @globalReturnsTrue(), !insn.addr !376
  %7 = trunc i64 %6 to i32, !insn.addr !377
  %8 = icmp eq i32 %7, 0, !insn.addr !377
  br i1 %8, label %dec_label_pc_22c3, label %dec_label_pc_22a4, !insn.addr !378

dec_label_pc_22a4:                                ; preds = %dec_label_pc_220c
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !379
  %9 = add i64 %5, 8, !insn.addr !380
  %10 = inttoptr i64 %9 to i64*, !insn.addr !380
  store i64 32777976880262761, i64* %10, align 8, !insn.addr !380
  br label %dec_label_pc_22c3, !insn.addr !380

dec_label_pc_22c3:                                ; preds = %dec_label_pc_22a4, %dec_label_pc_220c
  %11 = call i64 @globalReturnsTrue(), !insn.addr !381
  %12 = trunc i64 %11 to i32, !insn.addr !382
  %13 = icmp eq i32 %12, 0, !insn.addr !382
  br i1 %13, label %dec_label_pc_22e9, label %dec_label_pc_22d1, !insn.addr !383

dec_label_pc_22d1:                                ; preds = %dec_label_pc_22c3
  %14 = call i64 @goodG2B2VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !384
  br label %dec_label_pc_22e9, !insn.addr !384

dec_label_pc_22e9:                                ; preds = %dec_label_pc_22d1, %dec_label_pc_22c3
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !385
  %16 = icmp eq i64 %4, %15, !insn.addr !385
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !386
  br i1 %16, label %dec_label_pc_22fe, label %dec_label_pc_22f9, !insn.addr !386

dec_label_pc_22f9:                                ; preds = %dec_label_pc_22e9
  call void @__stack_chk_fail(), !insn.addr !387
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !387
  br label %dec_label_pc_22fe, !insn.addr !387

dec_label_pc_22fe:                                ; preds = %dec_label_pc_22f9, %dec_label_pc_22e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !388

; uselistorder directives
  uselistorder i64 %5, { 1, 2, 3, 0 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 1, 12, 13 }
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i64 ()* @globalReturnsTrue, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_environment_vfprintf_11_good() local_unnamed_addr {
dec_label_pc_2300:
  %0 = call i64 @goodG2B1(), !insn.addr !389
  %1 = call i64 @goodG2B2(), !insn.addr !390
  %2 = call i64 @goodB2G1(), !insn.addr !391
  %3 = call i64 @goodB2G2(), !insn.addr !392
  ret i64 %3, !insn.addr !393
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2333:
  %0 = call i32 @time(i32* null), !insn.addr !394
  call void @srand(i32 %0), !insn.addr !395
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3090 to i64)), !insn.addr !396
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_environment_vfprintf_11_good(), !insn.addr !397
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_30a2 to i64)), !insn.addr !398
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30b2 to i64)), !insn.addr !399
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_environment_vfprintf_11_bad(), !insn.addr !400
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30c3 to i64)), !insn.addr !401
  ret i64 0, !insn.addr !402

; uselistorder directives
  uselistorder i64 0, { 17, 0, 53, 1, 2, 54, 3, 4, 55, 5, 6, 56, 7, 25, 26, 8, 27, 28, 57, 9, 18, 29, 30, 11, 10, 22, 12, 13, 23, 31, 32, 14, 24, 33, 34, 35, 36, 37, 38, 15, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 19, 20, 58, 59, 60, 21, 16, 61 }
  uselistorder i64 (i64)* @printLine, { 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_23b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !403

; uselistorder directives
  uselistorder i32 1, { 37, 65, 39, 36, 66, 40, 35, 6, 67, 41, 34, 68, 42, 33, 5, 69, 44, 43, 32, 70, 45, 31, 4, 71, 47, 46, 30, 72, 48, 29, 3, 73, 50, 49, 28, 74, 51, 27, 2, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 54, 53, 52, 38, 63, 57, 56, 55, 58, 8, 1, 64, 59, 0, 60, 61, 7, 75, 62 }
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

declare i32 @vfprintf(%_IO_FILE*, i8*, i64) local_unnamed_addr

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
!198 = !{i64 6591}
!199 = !{i64 6598}
!200 = !{i64 6618}
!201 = !{i64 6631}
!202 = !{i64 6640}
!203 = !{i64 6642}
!204 = !{i64 6648}
!205 = !{i64 6649}
!206 = !{i64 6664}
!207 = !{i64 6679}
!208 = !{i64 6798}
!209 = !{i64 6803}
!210 = !{i64 6805}
!211 = !{i64 6817}
!212 = !{i64 6836}
!213 = !{i64 6845}
!214 = !{i64 6850}
!215 = !{i64 6864}
!216 = !{i64 6875}
!217 = !{i64 6888}
!218 = !{i64 6898}
!219 = !{i64 6903}
!220 = !{i64 6905}
!221 = !{i64 6907}
!222 = !{i64 6932}
!223 = !{i64 6942}
!224 = !{i64 6951}
!225 = !{i64 6953}
!226 = !{i64 6959}
!227 = !{i64 6960}
!228 = !{i64 7017}
!229 = !{i64 7019}
!230 = !{i64 7021}
!231 = !{i64 7025}
!232 = !{i64 7029}
!233 = !{i64 7033}
!234 = !{i64 7037}
!235 = !{i64 7041}
!236 = !{i64 7045}
!237 = !{i64 7049}
!238 = !{i64 7053}
!239 = !{i64 7071}
!240 = !{i64 7116}
!241 = !{i64 7123}
!242 = !{i64 7143}
!243 = !{i64 7156}
!244 = !{i64 7165}
!245 = !{i64 7167}
!246 = !{i64 7173}
!247 = !{i64 7174}
!248 = !{i64 7189}
!249 = !{i64 7204}
!250 = !{i64 7323}
!251 = !{i64 7328}
!252 = !{i64 7330}
!253 = !{i64 7342}
!254 = !{i64 7361}
!255 = !{i64 7370}
!256 = !{i64 7375}
!257 = !{i64 7389}
!258 = !{i64 7400}
!259 = !{i64 7413}
!260 = !{i64 7423}
!261 = !{i64 7428}
!262 = !{i64 7430}
!263 = !{i64 7442}
!264 = !{i64 7447}
!265 = !{i64 7449}
!266 = !{i64 7474}
!267 = !{i64 7484}
!268 = !{i64 7493}
!269 = !{i64 7495}
!270 = !{i64 7501}
!271 = !{i64 7502}
!272 = !{i64 7559}
!273 = !{i64 7561}
!274 = !{i64 7563}
!275 = !{i64 7567}
!276 = !{i64 7571}
!277 = !{i64 7575}
!278 = !{i64 7579}
!279 = !{i64 7583}
!280 = !{i64 7587}
!281 = !{i64 7591}
!282 = !{i64 7595}
!283 = !{i64 7613}
!284 = !{i64 7658}
!285 = !{i64 7665}
!286 = !{i64 7685}
!287 = !{i64 7698}
!288 = !{i64 7707}
!289 = !{i64 7709}
!290 = !{i64 7715}
!291 = !{i64 7716}
!292 = !{i64 7731}
!293 = !{i64 7746}
!294 = !{i64 7865}
!295 = !{i64 7870}
!296 = !{i64 7872}
!297 = !{i64 7884}
!298 = !{i64 7903}
!299 = !{i64 7912}
!300 = !{i64 7917}
!301 = !{i64 7931}
!302 = !{i64 7942}
!303 = !{i64 7955}
!304 = !{i64 7965}
!305 = !{i64 7970}
!306 = !{i64 7972}
!307 = !{i64 7974}
!308 = !{i64 7999}
!309 = !{i64 8009}
!310 = !{i64 8018}
!311 = !{i64 8020}
!312 = !{i64 8026}
!313 = !{i64 8027}
!314 = !{i64 8084}
!315 = !{i64 8086}
!316 = !{i64 8088}
!317 = !{i64 8092}
!318 = !{i64 8096}
!319 = !{i64 8100}
!320 = !{i64 8104}
!321 = !{i64 8108}
!322 = !{i64 8112}
!323 = !{i64 8116}
!324 = !{i64 8120}
!325 = !{i64 8138}
!326 = !{i64 8183}
!327 = !{i64 8190}
!328 = !{i64 8210}
!329 = !{i64 8223}
!330 = !{i64 8232}
!331 = !{i64 8234}
!332 = !{i64 8240}
!333 = !{i64 8241}
!334 = !{i64 8253}
!335 = !{i64 8268}
!336 = !{i64 8375}
!337 = !{i64 8384}
!338 = !{i64 8389}
!339 = !{i64 8391}
!340 = !{i64 8403}
!341 = !{i64 8408}
!342 = !{i64 8434}
!343 = !{i64 8437}
!344 = !{i64 8446}
!345 = !{i64 8451}
!346 = !{i64 8453}
!347 = !{i64 8474}
!348 = !{i64 8484}
!349 = !{i64 8493}
!350 = !{i64 8495}
!351 = !{i64 8501}
!352 = !{i64 8502}
!353 = !{i64 8559}
!354 = !{i64 8561}
!355 = !{i64 8563}
!356 = !{i64 8567}
!357 = !{i64 8571}
!358 = !{i64 8575}
!359 = !{i64 8579}
!360 = !{i64 8583}
!361 = !{i64 8587}
!362 = !{i64 8591}
!363 = !{i64 8595}
!364 = !{i64 8613}
!365 = !{i64 8658}
!366 = !{i64 8665}
!367 = !{i64 8685}
!368 = !{i64 8698}
!369 = !{i64 8707}
!370 = !{i64 8709}
!371 = !{i64 8715}
!372 = !{i64 8716}
!373 = !{i64 8728}
!374 = !{i64 8743}
!375 = !{i64 8850}
!376 = !{i64 8859}
!377 = !{i64 8864}
!378 = !{i64 8866}
!379 = !{i64 8892}
!380 = !{i64 8895}
!381 = !{i64 8904}
!382 = !{i64 8909}
!383 = !{i64 8911}
!384 = !{i64 8932}
!385 = !{i64 8942}
!386 = !{i64 8951}
!387 = !{i64 8953}
!388 = !{i64 8959}
!389 = !{i64 8973}
!390 = !{i64 8983}
!391 = !{i64 8993}
!392 = !{i64 9003}
!393 = !{i64 9010}
!394 = !{i64 9035}
!395 = !{i64 9042}
!396 = !{i64 9057}
!397 = !{i64 9067}
!398 = !{i64 9082}
!399 = !{i64 9097}
!400 = !{i64 9107}
!401 = !{i64 9122}
!402 = !{i64 9133}
!403 = !{i64 9148}
