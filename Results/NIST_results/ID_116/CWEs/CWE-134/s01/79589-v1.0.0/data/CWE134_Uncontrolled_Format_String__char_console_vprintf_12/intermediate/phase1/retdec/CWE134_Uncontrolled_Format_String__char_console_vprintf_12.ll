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
@global_var_3074 = constant [3 x i8] c"%s\00"
@global_var_3077 = constant [15 x i8] c"fgets() failed\00"
@global_var_3086 = constant [18 x i8] c"Calling good()...\00"
@global_var_3098 = constant [16 x i8] c"Finished good()\00"
@global_var_30a8 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30b9 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_5028 = local_unnamed_addr global i8 0
@global_var_3051 = external constant i8*
@global_var_5020 = local_unnamed_addr global %_IO_FILE* null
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

define void @function_1110(i64* %d) local_unnamed_addr {
dec_label_pc_1110:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1130(i32 %wc) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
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

define i8* @function_1180(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i32 @function_1190(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11a0(i32* %timer) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @time(i32* %timer), !insn.addr !15
  ret i32 %0, !insn.addr !15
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

define i32 @function_11d0(i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @vprintf(i8* %format, i64 %arg), !insn.addr !18
  ret i32 %0, !insn.addr !18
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
  %3 = call i32 @__libc_start_main(i64 9102, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
  %4 = call i64 @__asm_hlt(), !insn.addr !22
  unreachable, !insn.addr !22
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1230:
  ret i64 20504, !insn.addr !23
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1260:
  ret i64 0, !insn.addr !24
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_5028, align 1, !insn.addr !25
  %3 = icmp eq i8 %2, 0, !insn.addr !25
  %4 = icmp eq i1 %3, false, !insn.addr !26
  br i1 %4, label %dec_label_pc_12d8, label %dec_label_pc_12ad, !insn.addr !26

dec_label_pc_12ad:                                ; preds = %dec_label_pc_12a0
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !27
  %6 = icmp eq i64 %5, 0, !insn.addr !27
  br i1 %6, label %dec_label_pc_12c7, label %dec_label_pc_12bb, !insn.addr !28

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12ad
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !29
  %8 = inttoptr i64 %7 to i64*, !insn.addr !30
  call void @__cxa_finalize(i64* %8), !insn.addr !30
  br label %dec_label_pc_12c7, !insn.addr !30

dec_label_pc_12c7:                                ; preds = %dec_label_pc_12bb, %dec_label_pc_12ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !31
  store i8 1, i8* @global_var_5028, align 1, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a0
  ret i64 %1, !insn.addr !34

; uselistorder directives
  uselistorder i8* @global_var_5028, { 1, 0 }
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
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3004, i64 0, i64 0)), !insn.addr !44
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
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3018, i64 0, i64 0), i64 %0), !insn.addr !47
  %2 = sext i32 %1 to i64, !insn.addr !47
  ret i64 %2, !insn.addr !48
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_136f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !49
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_301c, i64 0, i64 0), i16 %0), !insn.addr !49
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
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3021, i64 0, i64 0), double %10), !insn.addr !56
  %12 = sext i32 %11 to i64, !insn.addr !56
  ret i64 %12, !insn.addr !57

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13d9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !58
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !58
  %2 = sext i32 %1 to i64, !insn.addr !58
  ret i64 %2, !insn.addr !59
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1407:
  %0 = trunc i64 %arg1 to i32, !insn.addr !60
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !60
  %2 = sext i32 %1 to i64, !insn.addr !60
  ret i64 %2, !insn.addr !61
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1435:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_302a, i64 0, i64 0), i64 %arg1), !insn.addr !62
  %1 = sext i32 %0 to i64, !insn.addr !62
  ret i64 %1, !insn.addr !63
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1463:
  %0 = trunc i64 %arg1 to i32, !insn.addr !64
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !65
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !66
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
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !71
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
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303a, i64 0, i64 0), i32 %0), !insn.addr !77
  %2 = sext i32 %1 to i64, !insn.addr !77
  ret i64 %2, !insn.addr !78
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1519:
  %0 = trunc i64 %arg1 to i32, !insn.addr !79
  %1 = urem i32 %0, 256, !insn.addr !80
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !81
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
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303e, i64 0, i64 0), double %5), !insn.addr !85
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
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !89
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
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32 %4), !insn.addr !97
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !98
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !93
  br i1 %exitcond, label %dec_label_pc_1602, label %dec_label_pc_15cc, !insn.addr !93

dec_label_pc_1602:                                ; preds = %dec_label_pc_15cc, %dec_label_pc_15ae
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_3051 to i8*)), !insn.addr !99
  %8 = sext i32 %7 to i64, !insn.addr !99
  ret i64 %8, !insn.addr !100

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 11, 0, 12, 9, 6, 7, 10, 8, 5, 4, 3, 2, 1, 13 }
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
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !105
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
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3054, i64 0, i64 0)), !insn.addr !140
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

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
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

define i64 @badVaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1903:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !184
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
  %11 = trunc i64 %2 to i8, !insn.addr !185
  %12 = icmp eq i8 %11, 0, !insn.addr !185
  br i1 %12, label %dec_label_pc_1960, label %dec_label_pc_1940, !insn.addr !186

dec_label_pc_1940:                                ; preds = %dec_label_pc_1903
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !187
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !188
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !189
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !190
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !191
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !192
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !193
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !194
  br label %dec_label_pc_1960, !insn.addr !194

dec_label_pc_1960:                                ; preds = %dec_label_pc_1940, %dec_label_pc_1903
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !195
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !196
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !197
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !198
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !198
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !199
  %26 = icmp eq i64 %21, %25, !insn.addr !199
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !200
  br i1 %26, label %dec_label_pc_19d0, label %dec_label_pc_19cb, !insn.addr !200

dec_label_pc_19cb:                                ; preds = %dec_label_pc_1960
  call void @__stack_chk_fail(), !insn.addr !201
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !201
  br label %dec_label_pc_19d0, !insn.addr !201

dec_label_pc_19d0:                                ; preds = %dec_label_pc_19cb, %dec_label_pc_1960
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !202

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @badVaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_19d2:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !203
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
  %11 = trunc i64 %2 to i8, !insn.addr !204
  %12 = icmp eq i8 %11, 0, !insn.addr !204
  br i1 %12, label %dec_label_pc_1a2f, label %dec_label_pc_1a0f, !insn.addr !205

dec_label_pc_1a0f:                                ; preds = %dec_label_pc_19d2
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !206
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !207
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !208
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !209
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !210
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !211
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !212
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !213
  br label %dec_label_pc_1a2f, !insn.addr !213

dec_label_pc_1a2f:                                ; preds = %dec_label_pc_1a0f, %dec_label_pc_19d2
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !214
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !215
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !216
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3074, i64 0, i64 0), i64 %22), !insn.addr !217
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !218
  %25 = icmp eq i64 %21, %24, !insn.addr !218
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !219
  br i1 %25, label %dec_label_pc_1a9f, label %dec_label_pc_1a9a, !insn.addr !219

dec_label_pc_1a9a:                                ; preds = %dec_label_pc_1a2f
  call void @__stack_chk_fail(), !insn.addr !220
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !220
  br label %dec_label_pc_1a9f, !insn.addr !220

dec_label_pc_1a9f:                                ; preds = %dec_label_pc_1a9a, %dec_label_pc_1a2f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !221

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_console_vprintf_12_bad() local_unnamed_addr {
dec_label_pc_1aa1:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !222
  %rcx.0.reg2mem = alloca i64, !insn.addr !222
  %.pre-phi.reg2mem = alloca i64, !insn.addr !222
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !223
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !224
  %4 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !225
  %5 = trunc i64 %4 to i32, !insn.addr !226
  %6 = icmp eq i32 %5, 0, !insn.addr !226
  br i1 %6, label %dec_label_pc_1bf1, label %dec_label_pc_1b3d, !insn.addr !227

dec_label_pc_1b3d:                                ; preds = %dec_label_pc_1aa1
  %7 = bitcast i64* %stack_var_-120 to i8*
  %8 = call i32 @strlen(i8* nonnull %7), !insn.addr !228
  %9 = sext i32 %8 to i64, !insn.addr !228
  %10 = sub nsw i64 100, %9, !insn.addr !229
  %11 = icmp ult i64 %10, 2
  br i1 %11, label %dec_label_pc_1b3d.dec_label_pc_1c10_crit_edge, label %dec_label_pc_1b60, !insn.addr !230

dec_label_pc_1b3d.dec_label_pc_1c10_crit_edge:    ; preds = %dec_label_pc_1b3d
  %.pre = ptrtoint i64* %stack_var_-120 to i64
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1c10

dec_label_pc_1b60:                                ; preds = %dec_label_pc_1b3d
  %12 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !231
  %13 = sub i32 100, %8, !insn.addr !232
  %14 = ptrtoint i64* %stack_var_-120 to i64
  %15 = add i64 %9, %14, !insn.addr !233
  %16 = inttoptr i64 %15 to i8*, !insn.addr !234
  %17 = call i8* @fgets(i8* %16, i32 %13, %_IO_FILE* %12), !insn.addr !234
  %18 = icmp eq i8* %17, null, !insn.addr !235
  br i1 %18, label %dec_label_pc_1bd2, label %dec_label_pc_1b91, !insn.addr !236

dec_label_pc_1b91:                                ; preds = %dec_label_pc_1b60
  %19 = call i32 @strlen(i8* nonnull %7), !insn.addr !237
  %20 = icmp eq i32 %19, 0, !insn.addr !238
  store i64 %14, i64* %.pre-phi.reg2mem, !insn.addr !239
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !239
  br i1 %20, label %dec_label_pc_1c10, label %dec_label_pc_1ba8, !insn.addr !239

dec_label_pc_1ba8:                                ; preds = %dec_label_pc_1b91
  %21 = sext i32 %19 to i64, !insn.addr !240
  %22 = add i64 %14, -1, !insn.addr !241
  %23 = add i64 %22, %21, !insn.addr !242
  %24 = inttoptr i64 %23 to i8*, !insn.addr !243
  %25 = load i8, i8* %24, align 1, !insn.addr !243
  %26 = icmp eq i8 %25, 10, !insn.addr !244
  %27 = icmp eq i1 %26, false, !insn.addr !245
  store i64 %14, i64* %.pre-phi.reg2mem, !insn.addr !245
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !245
  br i1 %27, label %dec_label_pc_1c10, label %dec_label_pc_1bbe, !insn.addr !245

dec_label_pc_1bbe:                                ; preds = %dec_label_pc_1ba8
  store i8 0, i8* %24, align 1, !insn.addr !246
  store i64 %14, i64* %.pre-phi.reg2mem, !insn.addr !247
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !247
  br label %dec_label_pc_1c10, !insn.addr !247

dec_label_pc_1bd2:                                ; preds = %dec_label_pc_1b60
  %28 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3077 to i64)), !insn.addr !248
  store i8 0, i8* %16, align 1, !insn.addr !249
  store i64 %14, i64* %.pre-phi.reg2mem, !insn.addr !250
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !250
  br label %dec_label_pc_1c10, !insn.addr !250

dec_label_pc_1bf1:                                ; preds = %dec_label_pc_1aa1
  %29 = ptrtoint i64* %stack_var_-120 to i64
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !251
  %30 = add i64 %29, 8, !insn.addr !252
  %31 = inttoptr i64 %30 to i64*, !insn.addr !252
  store i64 32777976880262761, i64* %31, align 8, !insn.addr !252
  store i64 %29, i64* %.pre-phi.reg2mem, !insn.addr !252
  br label %dec_label_pc_1c10, !insn.addr !252

dec_label_pc_1c10:                                ; preds = %dec_label_pc_1b3d.dec_label_pc_1c10_crit_edge, %dec_label_pc_1bf1, %dec_label_pc_1bd2, %dec_label_pc_1bbe, %dec_label_pc_1ba8, %dec_label_pc_1b91
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %32 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !253
  %33 = trunc i64 %32 to i32, !insn.addr !254
  %34 = icmp eq i32 %33, 0, !insn.addr !254
  br i1 %34, label %dec_label_pc_1c38, label %dec_label_pc_1c1e, !insn.addr !255

dec_label_pc_1c1e:                                ; preds = %dec_label_pc_1c10
  %35 = call i64 @badVaSinkB(i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !256
  br label %dec_label_pc_1c50, !insn.addr !257

dec_label_pc_1c38:                                ; preds = %dec_label_pc_1c10
  %36 = call i64 @badVaSinkG(i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !258
  br label %dec_label_pc_1c50, !insn.addr !258

dec_label_pc_1c50:                                ; preds = %dec_label_pc_1c38, %dec_label_pc_1c1e
  %37 = call i64 @__readfsqword(i64 40), !insn.addr !259
  %38 = icmp eq i64 %3, %37, !insn.addr !259
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !260
  br i1 %38, label %dec_label_pc_1c65, label %dec_label_pc_1c60, !insn.addr !260

dec_label_pc_1c60:                                ; preds = %dec_label_pc_1c50
  call void @__stack_chk_fail(), !insn.addr !261
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !261
  br label %dec_label_pc_1c65, !insn.addr !261

dec_label_pc_1c65:                                ; preds = %dec_label_pc_1c60, %dec_label_pc_1c50
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !262

; uselistorder directives
  uselistorder i64 %.pre-phi.reload, { 1, 0, 5, 2, 3, 4 }
  uselistorder i64 %rcx.0.reload, { 1, 0 }
  uselistorder i64 %15, { 3, 2, 1, 0, 4 }
  uselistorder i64 %14, { 3, 2, 1, 5, 0, 4 }
  uselistorder i64* %stack_var_-120, { 1, 2, 3, 0, 4, 5 }
  uselistorder i64 %2, { 1, 0 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %.pre-phi.reg2mem, { 0, 5, 4, 3, 2, 1, 6 }
  uselistorder i64* %rcx.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder label %dec_label_pc_1c10, { 1, 2, 3, 4, 5, 0 }
}

define i64 @goodB2GVaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1c67:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !263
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
  %11 = trunc i64 %2 to i8, !insn.addr !264
  %12 = icmp eq i8 %11, 0, !insn.addr !264
  br i1 %12, label %dec_label_pc_1cc4, label %dec_label_pc_1ca4, !insn.addr !265

dec_label_pc_1ca4:                                ; preds = %dec_label_pc_1c67
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !266
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !267
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !268
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !269
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !270
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !271
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !272
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !273
  br label %dec_label_pc_1cc4, !insn.addr !273

dec_label_pc_1cc4:                                ; preds = %dec_label_pc_1ca4, %dec_label_pc_1c67
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !274
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !275
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !276
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !277
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !277
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !278
  %26 = icmp eq i64 %21, %25, !insn.addr !278
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !279
  br i1 %26, label %dec_label_pc_1d34, label %dec_label_pc_1d2f, !insn.addr !279

dec_label_pc_1d2f:                                ; preds = %dec_label_pc_1cc4
  call void @__stack_chk_fail(), !insn.addr !280
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !280
  br label %dec_label_pc_1d34, !insn.addr !280

dec_label_pc_1d34:                                ; preds = %dec_label_pc_1d2f, %dec_label_pc_1cc4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !281

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2GVaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1d36:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !282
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
  %11 = trunc i64 %2 to i8, !insn.addr !283
  %12 = icmp eq i8 %11, 0, !insn.addr !283
  br i1 %12, label %dec_label_pc_1d93, label %dec_label_pc_1d73, !insn.addr !284

dec_label_pc_1d73:                                ; preds = %dec_label_pc_1d36
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !285
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !286
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !287
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !288
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !289
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !290
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !291
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !292
  br label %dec_label_pc_1d93, !insn.addr !292

dec_label_pc_1d93:                                ; preds = %dec_label_pc_1d73, %dec_label_pc_1d36
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !293
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !294
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !295
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3074, i64 0, i64 0), i64 %22), !insn.addr !296
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !297
  %25 = icmp eq i64 %21, %24, !insn.addr !297
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !298
  br i1 %25, label %dec_label_pc_1e03, label %dec_label_pc_1dfe, !insn.addr !298

dec_label_pc_1dfe:                                ; preds = %dec_label_pc_1d93
  call void @__stack_chk_fail(), !insn.addr !299
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !299
  br label %dec_label_pc_1e03, !insn.addr !299

dec_label_pc_1e03:                                ; preds = %dec_label_pc_1dfe, %dec_label_pc_1d93
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !300

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G() local_unnamed_addr {
dec_label_pc_1e05:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !301
  %rcx.0.reg2mem = alloca i64, !insn.addr !301
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !302
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !303
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !304
  %6 = trunc i64 %5 to i32, !insn.addr !305
  %7 = icmp eq i32 %6, 0, !insn.addr !305
  %8 = call i32 @strlen(i8* nonnull %4)
  %9 = sext i32 %8 to i64
  %10 = sub nsw i64 100, %9
  %11 = icmp ult i64 %10, 2
  br i1 %7, label %dec_label_pc_1f7b, label %dec_label_pc_1ea7, !insn.addr !306

dec_label_pc_1ea7:                                ; preds = %dec_label_pc_1e05
  br i1 %11, label %dec_label_pc_203f, label %dec_label_pc_1ecd, !insn.addr !307

dec_label_pc_1ecd:                                ; preds = %dec_label_pc_1ea7
  %12 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !308
  %13 = sub i32 100, %8, !insn.addr !309
  %14 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !310
  %15 = add i64 %9, %14, !insn.addr !311
  %16 = inttoptr i64 %15 to i8*, !insn.addr !312
  %17 = call i8* @fgets(i8* %16, i32 %13, %_IO_FILE* %12), !insn.addr !312
  %18 = icmp eq i8* %17, null, !insn.addr !313
  br i1 %18, label %dec_label_pc_1f56, label %dec_label_pc_1f01, !insn.addr !314

dec_label_pc_1f01:                                ; preds = %dec_label_pc_1ecd
  %19 = call i32 @strlen(i8* nonnull %4), !insn.addr !315
  %20 = icmp eq i32 %19, 0, !insn.addr !316
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !317
  br i1 %20, label %dec_label_pc_203f, label %dec_label_pc_1f1f, !insn.addr !317

dec_label_pc_1f1f:                                ; preds = %dec_label_pc_1f01
  %21 = sext i32 %19 to i64, !insn.addr !318
  %22 = add i64 %14, -1, !insn.addr !319
  %23 = add i64 %22, %21, !insn.addr !320
  %24 = inttoptr i64 %23 to i8*, !insn.addr !321
  %25 = load i8, i8* %24, align 1, !insn.addr !321
  %26 = icmp eq i8 %25, 10, !insn.addr !322
  %27 = icmp eq i1 %26, false, !insn.addr !323
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !323
  br i1 %27, label %dec_label_pc_203f, label %dec_label_pc_1f3c, !insn.addr !323

dec_label_pc_1f3c:                                ; preds = %dec_label_pc_1f1f
  store i8 0, i8* %24, align 1, !insn.addr !324
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !325
  br label %dec_label_pc_203f, !insn.addr !325

dec_label_pc_1f56:                                ; preds = %dec_label_pc_1ecd
  %28 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3077 to i64)), !insn.addr !326
  store i8 0, i8* %16, align 1, !insn.addr !327
  store i64 %15, i64* %rcx.0.reg2mem, !insn.addr !328
  br label %dec_label_pc_203f, !insn.addr !328

dec_label_pc_1f7b:                                ; preds = %dec_label_pc_1e05
  br i1 %11, label %dec_label_pc_203f, label %dec_label_pc_1fa1, !insn.addr !329

dec_label_pc_1fa1:                                ; preds = %dec_label_pc_1f7b
  %29 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !330
  %30 = sub i32 100, %8, !insn.addr !331
  %31 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !332
  %32 = add i64 %9, %31, !insn.addr !333
  %33 = inttoptr i64 %32 to i8*, !insn.addr !334
  %34 = call i8* @fgets(i8* %33, i32 %30, %_IO_FILE* %29), !insn.addr !334
  %35 = icmp eq i8* %34, null, !insn.addr !335
  br i1 %35, label %dec_label_pc_201f, label %dec_label_pc_1fd5, !insn.addr !336

dec_label_pc_1fd5:                                ; preds = %dec_label_pc_1fa1
  %36 = call i32 @strlen(i8* nonnull %4), !insn.addr !337
  %37 = icmp eq i32 %36, 0, !insn.addr !338
  store i64 %32, i64* %rcx.0.reg2mem, !insn.addr !339
  br i1 %37, label %dec_label_pc_203f, label %dec_label_pc_1fef, !insn.addr !339

dec_label_pc_1fef:                                ; preds = %dec_label_pc_1fd5
  %38 = sext i32 %36 to i64, !insn.addr !340
  %39 = add i64 %31, -1, !insn.addr !341
  %40 = add i64 %39, %38, !insn.addr !342
  %41 = inttoptr i64 %40 to i8*, !insn.addr !343
  %42 = load i8, i8* %41, align 1, !insn.addr !343
  %43 = icmp eq i8 %42, 10, !insn.addr !344
  %44 = icmp eq i1 %43, false, !insn.addr !345
  store i64 %32, i64* %rcx.0.reg2mem, !insn.addr !345
  br i1 %44, label %dec_label_pc_203f, label %dec_label_pc_2008, !insn.addr !345

dec_label_pc_2008:                                ; preds = %dec_label_pc_1fef
  store i8 0, i8* %41, align 1, !insn.addr !346
  store i64 %32, i64* %rcx.0.reg2mem, !insn.addr !347
  br label %dec_label_pc_203f, !insn.addr !347

dec_label_pc_201f:                                ; preds = %dec_label_pc_1fa1
  %45 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3077 to i64)), !insn.addr !348
  store i8 0, i8* %33, align 1, !insn.addr !349
  store i64 %32, i64* %rcx.0.reg2mem, !insn.addr !349
  br label %dec_label_pc_203f, !insn.addr !349

dec_label_pc_203f:                                ; preds = %dec_label_pc_201f, %dec_label_pc_2008, %dec_label_pc_1fef, %dec_label_pc_1fd5, %dec_label_pc_1f7b, %dec_label_pc_1f56, %dec_label_pc_1f3c, %dec_label_pc_1f1f, %dec_label_pc_1f01, %dec_label_pc_1ea7
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %46 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !350
  %47 = ptrtoint i64* %stack_var_-120 to i64
  %48 = call i64 @goodB2GVaSinkG(i64 %47, i64 %47, i64 %47, i64 %rcx.0.reload, i64 %2, i64 %1)
  %49 = call i64 @__readfsqword(i64 40), !insn.addr !351
  %50 = icmp eq i64 %3, %49, !insn.addr !351
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !352
  br i1 %50, label %dec_label_pc_20a0, label %dec_label_pc_209b, !insn.addr !352

dec_label_pc_209b:                                ; preds = %dec_label_pc_203f
  call void @__stack_chk_fail(), !insn.addr !353
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !353
  br label %dec_label_pc_20a0, !insn.addr !353

dec_label_pc_20a0:                                ; preds = %dec_label_pc_209b, %dec_label_pc_203f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !354

; uselistorder directives
  uselistorder i64 %47, { 1, 0, 2 }
  uselistorder i64 %32, { 3, 0, 1, 2, 4 }
  uselistorder i64 %31, { 1, 0 }
  uselistorder i64 %15, { 3, 0, 1, 2, 4 }
  uselistorder i64 %14, { 1, 0 }
  uselistorder i1 %11, { 1, 0 }
  uselistorder i32 %8, { 1, 0, 2 }
  uselistorder i8* %4, { 1, 0, 2 }
  uselistorder i64* %stack_var_-120, { 1, 0, 2, 3, 4 }
  uselistorder i64* %rcx.0.reg2mem, { 0, 8, 5, 6, 7, 4, 1, 2, 3 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 0, 7, 8, 1, 9 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 0, 2, 1, 3 }
  uselistorder %_IO_FILE** @global_var_5020, { 2, 1, 0 }
  uselistorder i64 2, { 3, 4, 0, 1, 2 }
  uselistorder i32 (i8*)* @strlen, { 4, 2, 3, 1, 0, 5 }
}

define i64 @goodG2BVaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_20a2:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !355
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
  %11 = trunc i64 %2 to i8, !insn.addr !356
  %12 = icmp eq i8 %11, 0, !insn.addr !356
  br i1 %12, label %dec_label_pc_20ff, label %dec_label_pc_20df, !insn.addr !357

dec_label_pc_20df:                                ; preds = %dec_label_pc_20a2
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !358
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !359
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !360
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !361
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !362
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !363
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !364
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !365
  br label %dec_label_pc_20ff, !insn.addr !365

dec_label_pc_20ff:                                ; preds = %dec_label_pc_20df, %dec_label_pc_20a2
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !366
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !367
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !368
  %23 = call i32 @vprintf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3074, i64 0, i64 0), i64 %22), !insn.addr !369
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !370
  %25 = icmp eq i64 %21, %24, !insn.addr !370
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !371
  br i1 %25, label %dec_label_pc_216f, label %dec_label_pc_216a, !insn.addr !371

dec_label_pc_216a:                                ; preds = %dec_label_pc_20ff
  call void @__stack_chk_fail(), !insn.addr !372
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !372
  br label %dec_label_pc_216f, !insn.addr !372

dec_label_pc_216f:                                ; preds = %dec_label_pc_216a, %dec_label_pc_20ff
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !373

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodG2BVaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2171:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !374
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
  %11 = trunc i64 %2 to i8, !insn.addr !375
  %12 = icmp eq i8 %11, 0, !insn.addr !375
  br i1 %12, label %dec_label_pc_21ce, label %dec_label_pc_21ae, !insn.addr !376

dec_label_pc_21ae:                                ; preds = %dec_label_pc_2171
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !377
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !378
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !379
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !380
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !381
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !382
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !383
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !384
  br label %dec_label_pc_21ce, !insn.addr !384

dec_label_pc_21ce:                                ; preds = %dec_label_pc_21ae, %dec_label_pc_2171
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !385
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !386
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !387
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !388
  %24 = call i32 @vprintf(i8* %23, i64 %22), !insn.addr !388
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !389
  %26 = icmp eq i64 %21, %25, !insn.addr !389
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !390
  br i1 %26, label %dec_label_pc_223e, label %dec_label_pc_2239, !insn.addr !390

dec_label_pc_2239:                                ; preds = %dec_label_pc_21ce
  call void @__stack_chk_fail(), !insn.addr !391
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !391
  br label %dec_label_pc_223e, !insn.addr !391

dec_label_pc_223e:                                ; preds = %dec_label_pc_2239, %dec_label_pc_21ce
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !392

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (i8*, i64)* @vprintf, { 2, 1, 0, 5, 4, 3, 6 }
  uselistorder i8 0, { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 0 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_2240:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !393
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !394
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !395
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !396
  %6 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !397
  %7 = trunc i64 %6 to i32, !insn.addr !398
  %8 = icmp eq i32 %7, 0, !insn.addr !398
  store i64 8247343692658534758, i64* %stack_var_-120, align 8
  %9 = add i64 %5, 8
  %10 = inttoptr i64 %9 to i64*
  store i64 32777976880262761, i64* %10, align 8
  %. = select i1 %8, i64 32777976880262761, i64 %3
  %11 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !399
  %12 = call i64 @goodG2BVaSinkB(i64 %5, i64 %5, i64 %5, i64 %., i64 %2, i64 %1)
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !400
  %14 = icmp eq i64 %4, %13, !insn.addr !400
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !401
  br i1 %14, label %dec_label_pc_236d, label %dec_label_pc_2368, !insn.addr !401

dec_label_pc_2368:                                ; preds = %dec_label_pc_2240
  call void @__stack_chk_fail(), !insn.addr !402
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !402
  br label %dec_label_pc_236d, !insn.addr !402

dec_label_pc_236d:                                ; preds = %dec_label_pc_2368, %dec_label_pc_2240
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !403

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 1, 11, 12 }
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i32 0, { 3, 0, 1, 4, 5, 2, 6, 7, 8 }
  uselistorder i64 ()* @globalReturnsTrueOrFalse, { 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_console_vprintf_12_good() local_unnamed_addr {
dec_label_pc_236f:
  %0 = call i64 @goodG2B(), !insn.addr !404
  %1 = call i64 @goodB2G(), !insn.addr !405
  ret i64 %1, !insn.addr !406
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_238e:
  %0 = call i32 @time(i32* null), !insn.addr !407
  call void @srand(i32 %0), !insn.addr !408
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3086 to i64)), !insn.addr !409
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_console_vprintf_12_good(), !insn.addr !410
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3098 to i64)), !insn.addr !411
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30a8 to i64)), !insn.addr !412
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_console_vprintf_12_bad(), !insn.addr !413
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30b9 to i64)), !insn.addr !414
  ret i64 0, !insn.addr !415

; uselistorder directives
  uselistorder i64 0, { 16, 0, 50, 1, 2, 3, 51, 4, 5, 6, 52, 7, 24, 25, 8, 17, 26, 27, 10, 9, 21, 11, 12, 22, 28, 29, 13, 23, 30, 31, 32, 33, 34, 35, 14, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 18, 19, 53, 54, 55, 20, 15, 56 }
  uselistorder i64 (i64)* @printLine, { 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_240c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !416

; uselistorder directives
  uselistorder i32 1, { 37, 64, 39, 36, 65, 40, 35, 7, 66, 41, 34, 6, 67, 43, 42, 33, 68, 44, 32, 5, 69, 45, 31, 4, 70, 48, 47, 46, 30, 71, 49, 29, 3, 72, 50, 28, 2, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 53, 52, 51, 38, 62, 56, 55, 54, 57, 9, 1, 63, 58, 0, 59, 60, 8, 73, 61 }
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
!185 = !{i64 6460}
!186 = !{i64 6462}
!187 = !{i64 6464}
!188 = !{i64 6468}
!189 = !{i64 6472}
!190 = !{i64 6476}
!191 = !{i64 6480}
!192 = !{i64 6484}
!193 = !{i64 6488}
!194 = !{i64 6492}
!195 = !{i64 6496}
!196 = !{i64 6514}
!197 = !{i64 6573}
!198 = !{i64 6579}
!199 = !{i64 6592}
!200 = !{i64 6601}
!201 = !{i64 6603}
!202 = !{i64 6609}
!203 = !{i64 6610}
!204 = !{i64 6667}
!205 = !{i64 6669}
!206 = !{i64 6671}
!207 = !{i64 6675}
!208 = !{i64 6679}
!209 = !{i64 6683}
!210 = !{i64 6687}
!211 = !{i64 6691}
!212 = !{i64 6695}
!213 = !{i64 6699}
!214 = !{i64 6703}
!215 = !{i64 6721}
!216 = !{i64 6773}
!217 = !{i64 6786}
!218 = !{i64 6799}
!219 = !{i64 6808}
!220 = !{i64 6810}
!221 = !{i64 6816}
!222 = !{i64 6817}
!223 = !{i64 6829}
!224 = !{i64 6844}
!225 = !{i64 6960}
!226 = !{i64 6965}
!227 = !{i64 6967}
!228 = !{i64 6980}
!229 = !{i64 6994}
!230 = !{i64 7002}
!231 = !{i64 7008}
!232 = !{i64 7026}
!233 = !{i64 7038}
!234 = !{i64 7047}
!235 = !{i64 7052}
!236 = !{i64 7055}
!237 = !{i64 7064}
!238 = !{i64 7073}
!239 = !{i64 7078}
!240 = !{i64 7080}
!241 = !{i64 7084}
!242 = !{i64 7092}
!243 = !{i64 7095}
!244 = !{i64 7098}
!245 = !{i64 7100}
!246 = !{i64 7117}
!247 = !{i64 7120}
!248 = !{i64 7132}
!249 = !{i64 7148}
!250 = !{i64 7151}
!251 = !{i64 7177}
!252 = !{i64 7180}
!253 = !{i64 7189}
!254 = !{i64 7194}
!255 = !{i64 7196}
!256 = !{i64 7217}
!257 = !{i64 7222}
!258 = !{i64 7243}
!259 = !{i64 7253}
!260 = !{i64 7262}
!261 = !{i64 7264}
!262 = !{i64 7270}
!263 = !{i64 7271}
!264 = !{i64 7328}
!265 = !{i64 7330}
!266 = !{i64 7332}
!267 = !{i64 7336}
!268 = !{i64 7340}
!269 = !{i64 7344}
!270 = !{i64 7348}
!271 = !{i64 7352}
!272 = !{i64 7356}
!273 = !{i64 7360}
!274 = !{i64 7364}
!275 = !{i64 7382}
!276 = !{i64 7441}
!277 = !{i64 7447}
!278 = !{i64 7460}
!279 = !{i64 7469}
!280 = !{i64 7471}
!281 = !{i64 7477}
!282 = !{i64 7478}
!283 = !{i64 7535}
!284 = !{i64 7537}
!285 = !{i64 7539}
!286 = !{i64 7543}
!287 = !{i64 7547}
!288 = !{i64 7551}
!289 = !{i64 7555}
!290 = !{i64 7559}
!291 = !{i64 7563}
!292 = !{i64 7567}
!293 = !{i64 7571}
!294 = !{i64 7589}
!295 = !{i64 7641}
!296 = !{i64 7654}
!297 = !{i64 7667}
!298 = !{i64 7676}
!299 = !{i64 7678}
!300 = !{i64 7684}
!301 = !{i64 7685}
!302 = !{i64 7700}
!303 = !{i64 7715}
!304 = !{i64 7834}
!305 = !{i64 7839}
!306 = !{i64 7841}
!307 = !{i64 7879}
!308 = !{i64 7885}
!309 = !{i64 7903}
!310 = !{i64 7907}
!311 = !{i64 7918}
!312 = !{i64 7927}
!313 = !{i64 7932}
!314 = !{i64 7935}
!315 = !{i64 7947}
!316 = !{i64 7956}
!317 = !{i64 7961}
!318 = !{i64 7967}
!319 = !{i64 7971}
!320 = !{i64 7982}
!321 = !{i64 7985}
!322 = !{i64 7988}
!323 = !{i64 7990}
!324 = !{i64 8014}
!325 = !{i64 8017}
!326 = !{i64 8032}
!327 = !{i64 8051}
!328 = !{i64 8054}
!329 = !{i64 8091}
!330 = !{i64 8097}
!331 = !{i64 8115}
!332 = !{i64 8119}
!333 = !{i64 8130}
!334 = !{i64 8139}
!335 = !{i64 8144}
!336 = !{i64 8147}
!337 = !{i64 8159}
!338 = !{i64 8168}
!339 = !{i64 8173}
!340 = !{i64 8175}
!341 = !{i64 8179}
!342 = !{i64 8190}
!343 = !{i64 8193}
!344 = !{i64 8196}
!345 = !{i64 8198}
!346 = !{i64 8218}
!347 = !{i64 8221}
!348 = !{i64 8233}
!349 = !{i64 8252}
!350 = !{i64 8260}
!351 = !{i64 8336}
!352 = !{i64 8345}
!353 = !{i64 8347}
!354 = !{i64 8353}
!355 = !{i64 8354}
!356 = !{i64 8411}
!357 = !{i64 8413}
!358 = !{i64 8415}
!359 = !{i64 8419}
!360 = !{i64 8423}
!361 = !{i64 8427}
!362 = !{i64 8431}
!363 = !{i64 8435}
!364 = !{i64 8439}
!365 = !{i64 8443}
!366 = !{i64 8447}
!367 = !{i64 8465}
!368 = !{i64 8517}
!369 = !{i64 8530}
!370 = !{i64 8543}
!371 = !{i64 8552}
!372 = !{i64 8554}
!373 = !{i64 8560}
!374 = !{i64 8561}
!375 = !{i64 8618}
!376 = !{i64 8620}
!377 = !{i64 8622}
!378 = !{i64 8626}
!379 = !{i64 8630}
!380 = !{i64 8634}
!381 = !{i64 8638}
!382 = !{i64 8642}
!383 = !{i64 8646}
!384 = !{i64 8650}
!385 = !{i64 8654}
!386 = !{i64 8672}
!387 = !{i64 8731}
!388 = !{i64 8737}
!389 = !{i64 8750}
!390 = !{i64 8759}
!391 = !{i64 8761}
!392 = !{i64 8767}
!393 = !{i64 8768}
!394 = !{i64 8780}
!395 = !{i64 8795}
!396 = !{i64 8902}
!397 = !{i64 8911}
!398 = !{i64 8916}
!399 = !{i64 8989}
!400 = !{i64 9053}
!401 = !{i64 9062}
!402 = !{i64 9064}
!403 = !{i64 9070}
!404 = !{i64 9084}
!405 = !{i64 9094}
!406 = !{i64 9101}
!407 = !{i64 9126}
!408 = !{i64 9133}
!409 = !{i64 9148}
!410 = !{i64 9158}
!411 = !{i64 9173}
!412 = !{i64 9188}
!413 = !{i64 9198}
!414 = !{i64 9213}
!415 = !{i64 9224}
!416 = !{i64 9240}
