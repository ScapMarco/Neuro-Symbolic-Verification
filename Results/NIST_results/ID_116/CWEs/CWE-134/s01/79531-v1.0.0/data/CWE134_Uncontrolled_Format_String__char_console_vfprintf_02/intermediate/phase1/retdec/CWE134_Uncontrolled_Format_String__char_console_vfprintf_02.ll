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
@global_var_3074 = constant [15 x i8] c"fgets() failed\00"
@global_var_3083 = constant [3 x i8] c"%s\00"
@global_var_3086 = constant [18 x i8] c"Calling good()...\00"
@global_var_3098 = constant [16 x i8] c"Finished good()\00"
@global_var_30a8 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30b9 = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_5038 = local_unnamed_addr global i8 0
@global_var_3051 = external constant i8*
@global_var_5020 = local_unnamed_addr global %_IO_FILE* null
@global_var_5030 = local_unnamed_addr global %_IO_FILE* null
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

define i32 @function_11d0(%_IO_FILE* %s, i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @vfprintf(%_IO_FILE* %s, i8* %format, i64 %arg), !insn.addr !18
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
  %3 = call i32 @__libc_start_main(i64 9045, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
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
  %2 = load i8, i8* @global_var_5038, align 1, !insn.addr !25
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
  store i8 1, i8* @global_var_5038, align 1, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a0
  ret i64 %1, !insn.addr !34

; uselistorder directives
  uselistorder i8* @global_var_5038, { 1, 0 }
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
  uselistorder i32 (i8*, ...)* @printf, { 6, 1, 0, 11, 8, 9, 12, 10, 5, 4, 3, 2, 7, 13 }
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
  uselistorder i16** ()* @__ctype_b_loc, { 1, 0, 2 }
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
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !197
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !198
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !199
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !199
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !200
  %27 = icmp eq i64 %21, %26, !insn.addr !200
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !201
  br i1 %27, label %dec_label_pc_19d7, label %dec_label_pc_19d2, !insn.addr !201

dec_label_pc_19d2:                                ; preds = %dec_label_pc_1960
  call void @__stack_chk_fail(), !insn.addr !202
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !202
  br label %dec_label_pc_19d7, !insn.addr !202

dec_label_pc_19d7:                                ; preds = %dec_label_pc_19d2, %dec_label_pc_1960
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !203

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_console_vfprintf_02_bad() local_unnamed_addr {
dec_label_pc_19d9:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !204
  %rcx.0.reg2mem = alloca i64, !insn.addr !204
  %.pre-phi.reg2mem = alloca i64, !insn.addr !204
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !205
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !206
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !207
  %6 = sext i32 %5 to i64, !insn.addr !207
  %7 = sub nsw i64 100, %6, !insn.addr !208
  %8 = icmp ult i64 %7, 2
  br i1 %8, label %dec_label_pc_19d9.dec_label_pc_1b15_crit_edge, label %dec_label_pc_1a86, !insn.addr !209

dec_label_pc_19d9.dec_label_pc_1b15_crit_edge:    ; preds = %dec_label_pc_19d9
  %.pre = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !210
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1b15

dec_label_pc_1a86:                                ; preds = %dec_label_pc_19d9
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_5030, align 8, !insn.addr !211
  %10 = sub i32 100, %5, !insn.addr !212
  %11 = ptrtoint i64* %stack_var_-120 to i64
  %12 = add i64 %6, %11, !insn.addr !213
  %13 = inttoptr i64 %12 to i8*, !insn.addr !214
  %14 = call i8* @fgets(i8* %13, i32 %10, %_IO_FILE* %9), !insn.addr !214
  %15 = icmp eq i8* %14, null, !insn.addr !215
  br i1 %15, label %dec_label_pc_1af8, label %dec_label_pc_1ab7, !insn.addr !216

dec_label_pc_1ab7:                                ; preds = %dec_label_pc_1a86
  %16 = call i32 @strlen(i8* nonnull %4), !insn.addr !217
  %17 = icmp eq i32 %16, 0, !insn.addr !218
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !219
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !219
  br i1 %17, label %dec_label_pc_1b15, label %dec_label_pc_1ace, !insn.addr !219

dec_label_pc_1ace:                                ; preds = %dec_label_pc_1ab7
  %18 = sext i32 %16 to i64, !insn.addr !220
  %19 = add i64 %11, -1, !insn.addr !221
  %20 = add i64 %19, %18, !insn.addr !222
  %21 = inttoptr i64 %20 to i8*, !insn.addr !223
  %22 = load i8, i8* %21, align 1, !insn.addr !223
  %23 = icmp eq i8 %22, 10, !insn.addr !224
  %24 = icmp eq i1 %23, false, !insn.addr !225
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !225
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !225
  br i1 %24, label %dec_label_pc_1b15, label %dec_label_pc_1ae4, !insn.addr !225

dec_label_pc_1ae4:                                ; preds = %dec_label_pc_1ace
  store i8 0, i8* %21, align 1, !insn.addr !226
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !227
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !227
  br label %dec_label_pc_1b15, !insn.addr !227

dec_label_pc_1af8:                                ; preds = %dec_label_pc_1a86
  %25 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3074 to i64)), !insn.addr !228
  store i8 0, i8* %13, align 1, !insn.addr !229
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !229
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !229
  br label %dec_label_pc_1b15, !insn.addr !229

dec_label_pc_1b15:                                ; preds = %dec_label_pc_19d9.dec_label_pc_1b15_crit_edge, %dec_label_pc_1af8, %dec_label_pc_1ae4, %dec_label_pc_1ace, %dec_label_pc_1ab7
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %26 = call i64 @badVaSinkB(i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !230
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !231
  %28 = icmp eq i64 %3, %27, !insn.addr !231
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !232
  br i1 %28, label %dec_label_pc_1b42, label %dec_label_pc_1b3d, !insn.addr !232

dec_label_pc_1b3d:                                ; preds = %dec_label_pc_1b15
  call void @__stack_chk_fail(), !insn.addr !233
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !233
  br label %dec_label_pc_1b42, !insn.addr !233

dec_label_pc_1b42:                                ; preds = %dec_label_pc_1b3d, %dec_label_pc_1b15
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !234

; uselistorder directives
  uselistorder i64 %.pre-phi.reload, { 1, 0, 2 }
  uselistorder i64 %12, { 3, 2, 1, 0, 4 }
  uselistorder i64 %11, { 3, 2, 1, 5, 0, 4 }
  uselistorder i64* %stack_var_-120, { 1, 0, 2, 3 }
  uselistorder i64* %.pre-phi.reg2mem, { 0, 4, 3, 2, 1, 5 }
  uselistorder i64* %rcx.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder label %dec_label_pc_1b15, { 1, 2, 3, 4, 0 }
}

define i64 @goodB2G1VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1b44:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !235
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
  %11 = trunc i64 %2 to i8, !insn.addr !236
  %12 = icmp eq i8 %11, 0, !insn.addr !236
  br i1 %12, label %dec_label_pc_1ba1, label %dec_label_pc_1b81, !insn.addr !237

dec_label_pc_1b81:                                ; preds = %dec_label_pc_1b44
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !238
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !239
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !240
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !241
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !242
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !243
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !244
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !245
  br label %dec_label_pc_1ba1, !insn.addr !245

dec_label_pc_1ba1:                                ; preds = %dec_label_pc_1b81, %dec_label_pc_1b44
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !246
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !247
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !248
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !249
  %24 = call i32 @vfprintf(%_IO_FILE* %22, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3083, i64 0, i64 0), i64 %23), !insn.addr !250
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !251
  %26 = icmp eq i64 %21, %25, !insn.addr !251
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !252
  br i1 %26, label %dec_label_pc_1c18, label %dec_label_pc_1c13, !insn.addr !252

dec_label_pc_1c13:                                ; preds = %dec_label_pc_1ba1
  call void @__stack_chk_fail(), !insn.addr !253
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !253
  br label %dec_label_pc_1c18, !insn.addr !253

dec_label_pc_1c18:                                ; preds = %dec_label_pc_1c13, %dec_label_pc_1ba1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !254

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1c1a:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !255
  %rcx.0.reg2mem = alloca i64, !insn.addr !255
  %.pre-phi.reg2mem = alloca i64, !insn.addr !255
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !256
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !257
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !258
  %6 = sext i32 %5 to i64, !insn.addr !258
  %7 = sub nsw i64 100, %6, !insn.addr !259
  %8 = icmp ult i64 %7, 2
  br i1 %8, label %dec_label_pc_1c1a.dec_label_pc_1d56_crit_edge, label %dec_label_pc_1cc7, !insn.addr !260

dec_label_pc_1c1a.dec_label_pc_1d56_crit_edge:    ; preds = %dec_label_pc_1c1a
  %.pre = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !261
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1d56

dec_label_pc_1cc7:                                ; preds = %dec_label_pc_1c1a
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_5030, align 8, !insn.addr !262
  %10 = sub i32 100, %5, !insn.addr !263
  %11 = ptrtoint i64* %stack_var_-120 to i64
  %12 = add i64 %6, %11, !insn.addr !264
  %13 = inttoptr i64 %12 to i8*, !insn.addr !265
  %14 = call i8* @fgets(i8* %13, i32 %10, %_IO_FILE* %9), !insn.addr !265
  %15 = icmp eq i8* %14, null, !insn.addr !266
  br i1 %15, label %dec_label_pc_1d39, label %dec_label_pc_1cf8, !insn.addr !267

dec_label_pc_1cf8:                                ; preds = %dec_label_pc_1cc7
  %16 = call i32 @strlen(i8* nonnull %4), !insn.addr !268
  %17 = icmp eq i32 %16, 0, !insn.addr !269
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !270
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !270
  br i1 %17, label %dec_label_pc_1d56, label %dec_label_pc_1d0f, !insn.addr !270

dec_label_pc_1d0f:                                ; preds = %dec_label_pc_1cf8
  %18 = sext i32 %16 to i64, !insn.addr !271
  %19 = add i64 %11, -1, !insn.addr !272
  %20 = add i64 %19, %18, !insn.addr !273
  %21 = inttoptr i64 %20 to i8*, !insn.addr !274
  %22 = load i8, i8* %21, align 1, !insn.addr !274
  %23 = icmp eq i8 %22, 10, !insn.addr !275
  %24 = icmp eq i1 %23, false, !insn.addr !276
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !276
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !276
  br i1 %24, label %dec_label_pc_1d56, label %dec_label_pc_1d25, !insn.addr !276

dec_label_pc_1d25:                                ; preds = %dec_label_pc_1d0f
  store i8 0, i8* %21, align 1, !insn.addr !277
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !278
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !278
  br label %dec_label_pc_1d56, !insn.addr !278

dec_label_pc_1d39:                                ; preds = %dec_label_pc_1cc7
  %25 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3074 to i64)), !insn.addr !279
  store i8 0, i8* %13, align 1, !insn.addr !280
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !280
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !280
  br label %dec_label_pc_1d56, !insn.addr !280

dec_label_pc_1d56:                                ; preds = %dec_label_pc_1c1a.dec_label_pc_1d56_crit_edge, %dec_label_pc_1d39, %dec_label_pc_1d25, %dec_label_pc_1d0f, %dec_label_pc_1cf8
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %26 = call i64 @goodB2G1VaSinkG(i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !281
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !282
  %28 = icmp eq i64 %3, %27, !insn.addr !282
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !283
  br i1 %28, label %dec_label_pc_1d83, label %dec_label_pc_1d7e, !insn.addr !283

dec_label_pc_1d7e:                                ; preds = %dec_label_pc_1d56
  call void @__stack_chk_fail(), !insn.addr !284
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !284
  br label %dec_label_pc_1d83, !insn.addr !284

dec_label_pc_1d83:                                ; preds = %dec_label_pc_1d7e, %dec_label_pc_1d56
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !285

; uselistorder directives
  uselistorder i64 %.pre-phi.reload, { 1, 0, 2 }
  uselistorder i64 %12, { 3, 2, 1, 0, 4 }
  uselistorder i64 %11, { 3, 2, 1, 5, 0, 4 }
  uselistorder i64* %stack_var_-120, { 1, 0, 2, 3 }
  uselistorder i64* %.pre-phi.reg2mem, { 0, 4, 3, 2, 1, 5 }
  uselistorder i64* %rcx.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder label %dec_label_pc_1d56, { 1, 2, 3, 4, 0 }
}

define i64 @goodB2G2VaSinkG(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1d85:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !286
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
  %11 = trunc i64 %2 to i8, !insn.addr !287
  %12 = icmp eq i8 %11, 0, !insn.addr !287
  br i1 %12, label %dec_label_pc_1de2, label %dec_label_pc_1dc2, !insn.addr !288

dec_label_pc_1dc2:                                ; preds = %dec_label_pc_1d85
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !289
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !290
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !291
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !292
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !293
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !294
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !295
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !296
  br label %dec_label_pc_1de2, !insn.addr !296

dec_label_pc_1de2:                                ; preds = %dec_label_pc_1dc2, %dec_label_pc_1d85
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !297
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !298
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !299
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !300
  %24 = call i32 @vfprintf(%_IO_FILE* %22, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3083, i64 0, i64 0), i64 %23), !insn.addr !301
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !302
  %26 = icmp eq i64 %21, %25, !insn.addr !302
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !303
  br i1 %26, label %dec_label_pc_1e59, label %dec_label_pc_1e54, !insn.addr !303

dec_label_pc_1e54:                                ; preds = %dec_label_pc_1de2
  call void @__stack_chk_fail(), !insn.addr !304
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !304
  br label %dec_label_pc_1e59, !insn.addr !304

dec_label_pc_1e59:                                ; preds = %dec_label_pc_1e54, %dec_label_pc_1de2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !305

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1e5b:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !306
  %rcx.0.reg2mem = alloca i64, !insn.addr !306
  %.pre-phi.reg2mem = alloca i64, !insn.addr !306
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !307
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !308
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !309
  %6 = sext i32 %5 to i64, !insn.addr !309
  %7 = sub nsw i64 100, %6, !insn.addr !310
  %8 = icmp ult i64 %7, 2
  br i1 %8, label %dec_label_pc_1e5b.dec_label_pc_1f97_crit_edge, label %dec_label_pc_1f08, !insn.addr !311

dec_label_pc_1e5b.dec_label_pc_1f97_crit_edge:    ; preds = %dec_label_pc_1e5b
  %.pre = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !312
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1f97

dec_label_pc_1f08:                                ; preds = %dec_label_pc_1e5b
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_5030, align 8, !insn.addr !313
  %10 = sub i32 100, %5, !insn.addr !314
  %11 = ptrtoint i64* %stack_var_-120 to i64
  %12 = add i64 %6, %11, !insn.addr !315
  %13 = inttoptr i64 %12 to i8*, !insn.addr !316
  %14 = call i8* @fgets(i8* %13, i32 %10, %_IO_FILE* %9), !insn.addr !316
  %15 = icmp eq i8* %14, null, !insn.addr !317
  br i1 %15, label %dec_label_pc_1f7a, label %dec_label_pc_1f39, !insn.addr !318

dec_label_pc_1f39:                                ; preds = %dec_label_pc_1f08
  %16 = call i32 @strlen(i8* nonnull %4), !insn.addr !319
  %17 = icmp eq i32 %16, 0, !insn.addr !320
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !321
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !321
  br i1 %17, label %dec_label_pc_1f97, label %dec_label_pc_1f50, !insn.addr !321

dec_label_pc_1f50:                                ; preds = %dec_label_pc_1f39
  %18 = sext i32 %16 to i64, !insn.addr !322
  %19 = add i64 %11, -1, !insn.addr !323
  %20 = add i64 %19, %18, !insn.addr !324
  %21 = inttoptr i64 %20 to i8*, !insn.addr !325
  %22 = load i8, i8* %21, align 1, !insn.addr !325
  %23 = icmp eq i8 %22, 10, !insn.addr !326
  %24 = icmp eq i1 %23, false, !insn.addr !327
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !327
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !327
  br i1 %24, label %dec_label_pc_1f97, label %dec_label_pc_1f66, !insn.addr !327

dec_label_pc_1f66:                                ; preds = %dec_label_pc_1f50
  store i8 0, i8* %21, align 1, !insn.addr !328
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !329
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !329
  br label %dec_label_pc_1f97, !insn.addr !329

dec_label_pc_1f7a:                                ; preds = %dec_label_pc_1f08
  %25 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3074 to i64)), !insn.addr !330
  store i8 0, i8* %13, align 1, !insn.addr !331
  store i64 %11, i64* %.pre-phi.reg2mem, !insn.addr !331
  store i64 %12, i64* %rcx.0.reg2mem, !insn.addr !331
  br label %dec_label_pc_1f97, !insn.addr !331

dec_label_pc_1f97:                                ; preds = %dec_label_pc_1e5b.dec_label_pc_1f97_crit_edge, %dec_label_pc_1f7a, %dec_label_pc_1f66, %dec_label_pc_1f50, %dec_label_pc_1f39
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %26 = call i64 @goodB2G2VaSinkG(i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %.pre-phi.reload, i64 %rcx.0.reload, i64 %2, i64 %1), !insn.addr !332
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !333
  %28 = icmp eq i64 %3, %27, !insn.addr !333
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !334
  br i1 %28, label %dec_label_pc_1fc4, label %dec_label_pc_1fbf, !insn.addr !334

dec_label_pc_1fbf:                                ; preds = %dec_label_pc_1f97
  call void @__stack_chk_fail(), !insn.addr !335
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !335
  br label %dec_label_pc_1fc4, !insn.addr !335

dec_label_pc_1fc4:                                ; preds = %dec_label_pc_1fbf, %dec_label_pc_1f97
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !336

; uselistorder directives
  uselistorder i64 %.pre-phi.reload, { 1, 0, 2 }
  uselistorder i64 %12, { 3, 2, 1, 0, 4 }
  uselistorder i64 %11, { 3, 2, 1, 5, 0, 4 }
  uselistorder i64* %stack_var_-120, { 1, 0, 2, 3 }
  uselistorder i64* %.pre-phi.reg2mem, { 0, 4, 3, 2, 1, 5 }
  uselistorder i64* %rcx.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 0, 7, 8, 1, 9 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 2, 0, 1, 3 }
  uselistorder %_IO_FILE** @global_var_5030, { 2, 1, 0 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i32 (i8*)* @strlen, { 5, 4, 3, 2, 1, 0, 6 }
  uselistorder label %dec_label_pc_1f97, { 1, 2, 3, 4, 0 }
}

define i64 @goodG2B1VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1fc6:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !337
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
  %11 = trunc i64 %2 to i8, !insn.addr !338
  %12 = icmp eq i8 %11, 0, !insn.addr !338
  br i1 %12, label %dec_label_pc_2023, label %dec_label_pc_2003, !insn.addr !339

dec_label_pc_2003:                                ; preds = %dec_label_pc_1fc6
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !340
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !341
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !342
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !343
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !344
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !345
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !346
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !347
  br label %dec_label_pc_2023, !insn.addr !347

dec_label_pc_2023:                                ; preds = %dec_label_pc_2003, %dec_label_pc_1fc6
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !348
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !349
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !350
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !351
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !352
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !352
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !353
  %27 = icmp eq i64 %21, %26, !insn.addr !353
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !354
  br i1 %27, label %dec_label_pc_209a, label %dec_label_pc_2095, !insn.addr !354

dec_label_pc_2095:                                ; preds = %dec_label_pc_2023
  call void @__stack_chk_fail(), !insn.addr !355
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !355
  br label %dec_label_pc_209a, !insn.addr !355

dec_label_pc_209a:                                ; preds = %dec_label_pc_2095, %dec_label_pc_2023
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !356

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_209c:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !357
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !358
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !359
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !360
  %6 = add i64 %5, 8, !insn.addr !361
  %7 = inttoptr i64 %6 to i64*, !insn.addr !361
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !361
  %8 = call i64 @goodG2B1VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !362
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !363
  %10 = icmp eq i64 %4, %9, !insn.addr !363
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !364
  br i1 %10, label %dec_label_pc_2172, label %dec_label_pc_216d, !insn.addr !364

dec_label_pc_216d:                                ; preds = %dec_label_pc_209c
  call void @__stack_chk_fail(), !insn.addr !365
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !365
  br label %dec_label_pc_2172, !insn.addr !365

dec_label_pc_2172:                                ; preds = %dec_label_pc_216d, %dec_label_pc_209c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !366

; uselistorder directives
  uselistorder i64 %5, { 2, 1, 0, 3 }
  uselistorder i64* %0, { 2, 1, 0 }
}

define i64 @goodG2B2VaSinkB(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2174:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !367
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
  %11 = trunc i64 %2 to i8, !insn.addr !368
  %12 = icmp eq i8 %11, 0, !insn.addr !368
  br i1 %12, label %dec_label_pc_21d1, label %dec_label_pc_21b1, !insn.addr !369

dec_label_pc_21b1:                                ; preds = %dec_label_pc_2174
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !370
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !371
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !372
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !373
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !374
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !375
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !376
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !377
  br label %dec_label_pc_21d1, !insn.addr !377

dec_label_pc_21d1:                                ; preds = %dec_label_pc_21b1, %dec_label_pc_2174
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !378
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !379
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5020, align 8, !insn.addr !380
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !381
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !382
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !382
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !383
  %27 = icmp eq i64 %21, %26, !insn.addr !383
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !384
  br i1 %27, label %dec_label_pc_2248, label %dec_label_pc_2243, !insn.addr !384

dec_label_pc_2243:                                ; preds = %dec_label_pc_21d1
  call void @__stack_chk_fail(), !insn.addr !385
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !385
  br label %dec_label_pc_2248, !insn.addr !385

dec_label_pc_2248:                                ; preds = %dec_label_pc_2243, %dec_label_pc_21d1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !386

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, i64)* @vfprintf, { 4, 3, 2, 1, 0, 5 }
  uselistorder %_IO_FILE** @global_var_5020, { 4, 3, 2, 1, 0 }
  uselistorder i8 0, { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_224a:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !387
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !388
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !389
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !390
  %6 = add i64 %5, 8, !insn.addr !391
  %7 = inttoptr i64 %6 to i64*, !insn.addr !391
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !391
  %8 = call i64 @goodG2B2VaSinkB(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !392
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !393
  %10 = icmp eq i64 %4, %9, !insn.addr !393
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !394
  br i1 %10, label %dec_label_pc_2320, label %dec_label_pc_231b, !insn.addr !394

dec_label_pc_231b:                                ; preds = %dec_label_pc_224a
  call void @__stack_chk_fail(), !insn.addr !395
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !395
  br label %dec_label_pc_2320, !insn.addr !395

dec_label_pc_2320:                                ; preds = %dec_label_pc_231b, %dec_label_pc_224a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !396

; uselistorder directives
  uselistorder i64 %5, { 2, 1, 0, 3 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 6, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 0, 12, 13 }
  uselistorder i64 8, { 1, 2, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_console_vfprintf_02_good() local_unnamed_addr {
dec_label_pc_2322:
  %0 = call i64 @goodG2B1(), !insn.addr !397
  %1 = call i64 @goodG2B2(), !insn.addr !398
  %2 = call i64 @goodB2G1(), !insn.addr !399
  %3 = call i64 @goodB2G2(), !insn.addr !400
  ret i64 %3, !insn.addr !401
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2355:
  %0 = call i32 @time(i32* null), !insn.addr !402
  call void @srand(i32 %0), !insn.addr !403
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3086 to i64)), !insn.addr !404
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_console_vfprintf_02_good(), !insn.addr !405
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3098 to i64)), !insn.addr !406
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30a8 to i64)), !insn.addr !407
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_console_vfprintf_02_bad(), !insn.addr !408
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30b9 to i64)), !insn.addr !409
  ret i64 0, !insn.addr !410

; uselistorder directives
  uselistorder i64 0, { 17, 0, 1, 2, 3, 4, 51, 5, 6, 52, 7, 25, 26, 8, 53, 9, 18, 27, 28, 11, 10, 22, 12, 13, 23, 29, 30, 14, 24, 31, 32, 33, 34, 35, 36, 15, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 19, 20, 54, 55, 56, 21, 16, 57 }
  uselistorder i64 (i64)* @printLine, { 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_23d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !411

; uselistorder directives
  uselistorder i32 1, { 37, 68, 39, 36, 69, 40, 35, 6, 70, 41, 34, 71, 42, 33, 5, 72, 45, 44, 43, 32, 73, 46, 31, 4, 74, 49, 48, 47, 30, 75, 50, 29, 3, 76, 53, 52, 51, 28, 77, 54, 27, 2, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 57, 56, 55, 38, 66, 60, 59, 58, 61, 8, 1, 67, 62, 0, 63, 64, 7, 78, 65 }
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
!197 = !{i64 6559}
!198 = !{i64 6566}
!199 = !{i64 6586}
!200 = !{i64 6599}
!201 = !{i64 6608}
!202 = !{i64 6610}
!203 = !{i64 6616}
!204 = !{i64 6617}
!205 = !{i64 6629}
!206 = !{i64 6644}
!207 = !{i64 6762}
!208 = !{i64 6776}
!209 = !{i64 6784}
!210 = !{i64 6933}
!211 = !{i64 6790}
!212 = !{i64 6808}
!213 = !{i64 6820}
!214 = !{i64 6829}
!215 = !{i64 6834}
!216 = !{i64 6837}
!217 = !{i64 6846}
!218 = !{i64 6855}
!219 = !{i64 6860}
!220 = !{i64 6862}
!221 = !{i64 6866}
!222 = !{i64 6874}
!223 = !{i64 6877}
!224 = !{i64 6880}
!225 = !{i64 6882}
!226 = !{i64 6899}
!227 = !{i64 6902}
!228 = !{i64 6914}
!229 = !{i64 6930}
!230 = !{i64 6952}
!231 = !{i64 6962}
!232 = !{i64 6971}
!233 = !{i64 6973}
!234 = !{i64 6979}
!235 = !{i64 6980}
!236 = !{i64 7037}
!237 = !{i64 7039}
!238 = !{i64 7041}
!239 = !{i64 7045}
!240 = !{i64 7049}
!241 = !{i64 7053}
!242 = !{i64 7057}
!243 = !{i64 7061}
!244 = !{i64 7065}
!245 = !{i64 7069}
!246 = !{i64 7073}
!247 = !{i64 7091}
!248 = !{i64 7136}
!249 = !{i64 7143}
!250 = !{i64 7163}
!251 = !{i64 7176}
!252 = !{i64 7185}
!253 = !{i64 7187}
!254 = !{i64 7193}
!255 = !{i64 7194}
!256 = !{i64 7206}
!257 = !{i64 7221}
!258 = !{i64 7339}
!259 = !{i64 7353}
!260 = !{i64 7361}
!261 = !{i64 7510}
!262 = !{i64 7367}
!263 = !{i64 7385}
!264 = !{i64 7397}
!265 = !{i64 7406}
!266 = !{i64 7411}
!267 = !{i64 7414}
!268 = !{i64 7423}
!269 = !{i64 7432}
!270 = !{i64 7437}
!271 = !{i64 7439}
!272 = !{i64 7443}
!273 = !{i64 7451}
!274 = !{i64 7454}
!275 = !{i64 7457}
!276 = !{i64 7459}
!277 = !{i64 7476}
!278 = !{i64 7479}
!279 = !{i64 7491}
!280 = !{i64 7507}
!281 = !{i64 7529}
!282 = !{i64 7539}
!283 = !{i64 7548}
!284 = !{i64 7550}
!285 = !{i64 7556}
!286 = !{i64 7557}
!287 = !{i64 7614}
!288 = !{i64 7616}
!289 = !{i64 7618}
!290 = !{i64 7622}
!291 = !{i64 7626}
!292 = !{i64 7630}
!293 = !{i64 7634}
!294 = !{i64 7638}
!295 = !{i64 7642}
!296 = !{i64 7646}
!297 = !{i64 7650}
!298 = !{i64 7668}
!299 = !{i64 7713}
!300 = !{i64 7720}
!301 = !{i64 7740}
!302 = !{i64 7753}
!303 = !{i64 7762}
!304 = !{i64 7764}
!305 = !{i64 7770}
!306 = !{i64 7771}
!307 = !{i64 7783}
!308 = !{i64 7798}
!309 = !{i64 7916}
!310 = !{i64 7930}
!311 = !{i64 7938}
!312 = !{i64 8087}
!313 = !{i64 7944}
!314 = !{i64 7962}
!315 = !{i64 7974}
!316 = !{i64 7983}
!317 = !{i64 7988}
!318 = !{i64 7991}
!319 = !{i64 8000}
!320 = !{i64 8009}
!321 = !{i64 8014}
!322 = !{i64 8016}
!323 = !{i64 8020}
!324 = !{i64 8028}
!325 = !{i64 8031}
!326 = !{i64 8034}
!327 = !{i64 8036}
!328 = !{i64 8053}
!329 = !{i64 8056}
!330 = !{i64 8068}
!331 = !{i64 8084}
!332 = !{i64 8106}
!333 = !{i64 8116}
!334 = !{i64 8125}
!335 = !{i64 8127}
!336 = !{i64 8133}
!337 = !{i64 8134}
!338 = !{i64 8191}
!339 = !{i64 8193}
!340 = !{i64 8195}
!341 = !{i64 8199}
!342 = !{i64 8203}
!343 = !{i64 8207}
!344 = !{i64 8211}
!345 = !{i64 8215}
!346 = !{i64 8219}
!347 = !{i64 8223}
!348 = !{i64 8227}
!349 = !{i64 8245}
!350 = !{i64 8290}
!351 = !{i64 8297}
!352 = !{i64 8317}
!353 = !{i64 8330}
!354 = !{i64 8339}
!355 = !{i64 8341}
!356 = !{i64 8347}
!357 = !{i64 8348}
!358 = !{i64 8360}
!359 = !{i64 8482}
!360 = !{i64 8510}
!361 = !{i64 8513}
!362 = !{i64 8536}
!363 = !{i64 8546}
!364 = !{i64 8555}
!365 = !{i64 8557}
!366 = !{i64 8563}
!367 = !{i64 8564}
!368 = !{i64 8621}
!369 = !{i64 8623}
!370 = !{i64 8625}
!371 = !{i64 8629}
!372 = !{i64 8633}
!373 = !{i64 8637}
!374 = !{i64 8641}
!375 = !{i64 8645}
!376 = !{i64 8649}
!377 = !{i64 8653}
!378 = !{i64 8657}
!379 = !{i64 8675}
!380 = !{i64 8720}
!381 = !{i64 8727}
!382 = !{i64 8747}
!383 = !{i64 8760}
!384 = !{i64 8769}
!385 = !{i64 8771}
!386 = !{i64 8777}
!387 = !{i64 8778}
!388 = !{i64 8790}
!389 = !{i64 8912}
!390 = !{i64 8940}
!391 = !{i64 8943}
!392 = !{i64 8966}
!393 = !{i64 8976}
!394 = !{i64 8985}
!395 = !{i64 8987}
!396 = !{i64 8993}
!397 = !{i64 9007}
!398 = !{i64 9017}
!399 = !{i64 9027}
!400 = !{i64 9037}
!401 = !{i64 9044}
!402 = !{i64 9069}
!403 = !{i64 9076}
!404 = !{i64 9091}
!405 = !{i64 9101}
!406 = !{i64 9116}
!407 = !{i64 9131}
!408 = !{i64 9141}
!409 = !{i64 9156}
!410 = !{i64 9167}
!411 = !{i64 9180}
