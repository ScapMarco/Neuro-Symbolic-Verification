source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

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
@global_var_2083 = constant [12 x i8] c"Bad Sink...\00"
@global_var_208f = constant [13 x i8] c"Good Sink...\00"
@global_var_209c = constant [18 x i8] c"Calling good()...\00"
@global_var_20ae = constant [16 x i8] c"Finished good()\00"
@global_var_20be = constant [17 x i8] c"Calling bad()...\00"
@global_var_20cf = constant [15 x i8] c"Finished bad()\00"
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

define void @function_1150(i64* %d) local_unnamed_addr {
dec_label_pc_1150:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1160(i8* %s) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1170(i32 %fd, i64* %buf, i32 %n) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @write(i32 %fd, i64* %buf, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1180(i32 %wc) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1190(i8* %s) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_11a0() local_unnamed_addr {
dec_label_pc_11a0:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_11b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_11c0(i32 %fd) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define void @function_11d0(i32 %seed) local_unnamed_addr {
dec_label_pc_11d0:
  call void @srand(i32 %seed), !insn.addr !14
  ret void, !insn.addr !14
}

define i8* @function_11e0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !15
  ret i8* %0, !insn.addr !15
}

define i32 @function_11f0(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_1200(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1210(i32* %timer) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @time(i32* %timer), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1220(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1230(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1240(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define void @function_1250(i32 %status) local_unnamed_addr {
dec_label_pc_1250:
  call void @exit(i32 %status), !insn.addr !22
  ret void, !insn.addr !22
}

define i32 @function_1260() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @rand(), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i16** @function_1270() local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !24
  ret i16** %0, !insn.addr !24
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1280:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !25
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !25
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !25
  %3 = call i32 @__libc_start_main(i64 7934, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
  %4 = call i64 @__asm_hlt(), !insn.addr !26
  unreachable, !insn.addr !26
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_12b0:
  ret i64 16408, !insn.addr !27
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12e0:
  ret i64 0, !insn.addr !28
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1320:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !29
  %3 = icmp eq i8 %2, 0, !insn.addr !29
  %4 = icmp eq i1 %3, false, !insn.addr !30
  br i1 %4, label %dec_label_pc_1358, label %dec_label_pc_132d, !insn.addr !30

dec_label_pc_132d:                                ; preds = %dec_label_pc_1320
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !31
  %6 = icmp eq i64 %5, 0, !insn.addr !31
  br i1 %6, label %dec_label_pc_1347, label %dec_label_pc_133b, !insn.addr !32

dec_label_pc_133b:                                ; preds = %dec_label_pc_132d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !33
  %8 = inttoptr i64 %7 to i64*, !insn.addr !34
  call void @__cxa_finalize(i64* %8), !insn.addr !34
  br label %dec_label_pc_1347, !insn.addr !34

dec_label_pc_1347:                                ; preds = %dec_label_pc_133b, %dec_label_pc_132d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !35
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !36
  ret i64 %9, !insn.addr !37

dec_label_pc_1358:                                ; preds = %dec_label_pc_1320
  ret i64 %1, !insn.addr !38

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1360:
  %0 = call i64 @register_tm_clones(), !insn.addr !39
  ret i64 %0, !insn.addr !39
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1369:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %0 = icmp eq i64 %arg1, 0, !insn.addr !41
  br i1 %0, label %dec_label_pc_138c, label %dec_label_pc_1380, !insn.addr !42

dec_label_pc_1380:                                ; preds = %dec_label_pc_1369
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !43
  %2 = call i32 @puts(i8* %1), !insn.addr !43
  %3 = sext i32 %2 to i64, !insn.addr !43
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_138c, !insn.addr !43

dec_label_pc_138c:                                ; preds = %dec_label_pc_1380, %dec_label_pc_1369
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_138f:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %0 = icmp eq i64 %arg1, 0, !insn.addr !46
  br i1 %0, label %dec_label_pc_13c1, label %dec_label_pc_13a6, !insn.addr !47

dec_label_pc_13a6:                                ; preds = %dec_label_pc_138f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !48
  %2 = sext i32 %1 to i64, !insn.addr !48
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_13c1, !insn.addr !48

dec_label_pc_13c1:                                ; preds = %dec_label_pc_13a6, %dec_label_pc_138f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13c4:
  %0 = and i64 %arg1, 4294967295, !insn.addr !50
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2018, i64 0, i64 0), i64 %0), !insn.addr !51
  %2 = sext i32 %1 to i64, !insn.addr !51
  ret i64 %2, !insn.addr !52
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13ef:
  %0 = trunc i64 %arg1 to i16, !insn.addr !53
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201c, i64 0, i64 0), i16 %0), !insn.addr !53
  %2 = sext i32 %1 to i64, !insn.addr !53
  ret i64 %2, !insn.addr !54
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_141e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !55
  %4 = trunc i64 %3 to i32, !insn.addr !55
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !56
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !57
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !58
  %8 = call i128 @__asm_movq.2(i64 %7), !insn.addr !59
  %9 = trunc i128 %8 to i64, !insn.addr !60
  %10 = bitcast i64 %9 to double, !insn.addr !60
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2021, i64 0, i64 0), double %10), !insn.addr !60
  %12 = sext i32 %11 to i64, !insn.addr !60
  ret i64 %12, !insn.addr !61

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1459:
  %0 = trunc i64 %arg1 to i32, !insn.addr !62
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !62
  %2 = sext i32 %1 to i64, !insn.addr !62
  ret i64 %2, !insn.addr !63
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1487:
  %0 = trunc i64 %arg1 to i32, !insn.addr !64
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2025, i64 0, i64 0), i32 %0), !insn.addr !64
  %2 = sext i32 %1 to i64, !insn.addr !64
  ret i64 %2, !insn.addr !65
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14b5:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i64 %arg1), !insn.addr !66
  %1 = sext i32 %0 to i64, !insn.addr !66
  ret i64 %1, !insn.addr !67
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14e3:
  %0 = trunc i64 %arg1 to i32, !insn.addr !68
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !69
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !70
  %3 = sext i32 %2 to i64, !insn.addr !70
  ret i64 %3, !insn.addr !71
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1511:
  %rax.0.reg2mem = alloca i64, !insn.addr !72
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !74
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !74
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !75
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %4 = icmp eq i64 %0, %3, !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %4, label %dec_label_pc_156c, label %dec_label_pc_1567, !insn.addr !77

dec_label_pc_1567:                                ; preds = %dec_label_pc_1511
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_156c, !insn.addr !78

dec_label_pc_156c:                                ; preds = %dec_label_pc_1567, %dec_label_pc_1511
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_156e:
  %0 = trunc i64 %arg1 to i32, !insn.addr !80
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203a, i64 0, i64 0), i32 %0), !insn.addr !81
  %2 = sext i32 %1 to i64, !insn.addr !81
  ret i64 %2, !insn.addr !82
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1599:
  %0 = trunc i64 %arg1 to i32, !insn.addr !83
  %1 = urem i32 %0, 256, !insn.addr !84
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202f, i64 0, i64 0), i32 %1), !insn.addr !85
  %3 = sext i32 %2 to i64, !insn.addr !85
  ret i64 %3, !insn.addr !86
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_15c7:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !87
  %3 = call i128 @__asm_movq.2(i64 %2), !insn.addr !88
  %4 = trunc i128 %3 to i64, !insn.addr !89
  %5 = bitcast i64 %4 to double, !insn.addr !89
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_203e, i64 0, i64 0), double %5), !insn.addr !89
  %7 = sext i32 %6 to i64, !insn.addr !89
  ret i64 %7, !insn.addr !90
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15f8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !91
  %3 = inttoptr i64 %2 to i32*, !insn.addr !91
  %4 = load i32, i32* %3, align 4, !insn.addr !91
  %5 = zext i32 %4 to i64, !insn.addr !91
  %6 = and i64 %1, 4294967295, !insn.addr !92
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !93
  %8 = sext i32 %7 to i64, !insn.addr !93
  ret i64 %8, !insn.addr !94
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_162e:
  %storemerge1.reg2mem = alloca i64, !insn.addr !95
  %0 = icmp eq i64 %arg2, 0, !insn.addr !96
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !97
  br i1 %0, label %dec_label_pc_1682, label %dec_label_pc_164c, !insn.addr !97

dec_label_pc_164c:                                ; preds = %dec_label_pc_162e, %dec_label_pc_164c
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !98
  %2 = inttoptr i64 %1 to i8*, !insn.addr !99
  %3 = load i8, i8* %2, align 1, !insn.addr !99
  %4 = zext i8 %3 to i32, !insn.addr !100
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32 %4), !insn.addr !101
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !102
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !97
  br i1 %exitcond, label %dec_label_pc_1682, label %dec_label_pc_164c, !insn.addr !97

dec_label_pc_1682:                                ; preds = %dec_label_pc_164c, %dec_label_pc_162e
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_2051 to i8*)), !insn.addr !103
  %8 = sext i32 %7 to i64, !insn.addr !103
  ret i64 %8, !insn.addr !104

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 6, 1, 7, 9, 8, 12, 3, 4, 0, 5, 2, 10, 11, 13 }
  uselistorder label %dec_label_pc_164c, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1694:
  %rax.0.reg2mem = alloca i64, !insn.addr !105
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !105
  %storemerge2.reg2mem = alloca i64, !insn.addr !105
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !106
  %1 = icmp ne i64 %arg2, 0, !insn.addr !107
  %2 = icmp eq i1 %1, false, !insn.addr !108
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !108
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !108
  br i1 %2, label %dec_label_pc_1781, label %dec_label_pc_1714, !insn.addr !108

dec_label_pc_16c5:                                ; preds = %dec_label_pc_1747
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_204c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !109
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !110
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !111
  %6 = trunc i32 %4 to i8, !insn.addr !112
  %7 = inttoptr i64 %5 to i8*, !insn.addr !112
  store i8 %6, i8* %7, align 1, !insn.addr !112
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !113
  %9 = icmp ult i64 %8, %arg2, !insn.addr !107
  %10 = icmp eq i1 %9, false, !insn.addr !108
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !108
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !108
  br i1 %10, label %dec_label_pc_1781, label %dec_label_pc_1714, !insn.addr !108

dec_label_pc_1714:                                ; preds = %dec_label_pc_1694, %dec_label_pc_16c5
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !114
  %12 = load i16*, i16** %11, align 8, !insn.addr !115
  %13 = ptrtoint i16* %12 to i64, !insn.addr !115
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !116
  %15 = add i64 %14, %arg3, !insn.addr !117
  %16 = inttoptr i64 %15 to i8*, !insn.addr !118
  %17 = load i8, i8* %16, align 1, !insn.addr !118
  %18 = sext i8 %17 to i64, !insn.addr !119
  %19 = mul i64 %18, 2, !insn.addr !120
  %20 = add i64 %19, %13, !insn.addr !121
  %21 = inttoptr i64 %20 to i16*, !insn.addr !122
  %22 = load i16, i16* %21, align 2, !insn.addr !122
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !123
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !124
  br i1 %24, label %dec_label_pc_1781, label %dec_label_pc_1747, !insn.addr !124

dec_label_pc_1747:                                ; preds = %dec_label_pc_1714
  %25 = call i16** @__ctype_b_loc(), !insn.addr !125
  %26 = load i16*, i16** %25, align 8, !insn.addr !126
  %27 = ptrtoint i16* %26 to i64, !insn.addr !126
  %28 = or i64 %14, 1, !insn.addr !127
  %29 = add i64 %28, %arg3, !insn.addr !128
  %30 = inttoptr i64 %29 to i8*, !insn.addr !129
  %31 = load i8, i8* %30, align 1, !insn.addr !129
  %32 = sext i8 %31 to i64, !insn.addr !130
  %33 = mul i64 %32, 2, !insn.addr !131
  %34 = add i64 %33, %27, !insn.addr !132
  %35 = inttoptr i64 %34 to i16*, !insn.addr !133
  %36 = load i16, i16* %35, align 2, !insn.addr !133
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !134
  %39 = icmp eq i1 %38, false, !insn.addr !135
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !135
  br i1 %39, label %dec_label_pc_16c5, label %dec_label_pc_1781, !insn.addr !135

dec_label_pc_1781:                                ; preds = %dec_label_pc_16c5, %dec_label_pc_1714, %dec_label_pc_1747, %dec_label_pc_1694
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !136
  %41 = icmp eq i64 %0, %40, !insn.addr !136
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !137
  br i1 %41, label %dec_label_pc_1799, label %dec_label_pc_1794, !insn.addr !137

dec_label_pc_1794:                                ; preds = %dec_label_pc_1781
  call void @__stack_chk_fail(), !insn.addr !138
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !138
  br label %dec_label_pc_1799, !insn.addr !138

dec_label_pc_1799:                                ; preds = %dec_label_pc_1794, %dec_label_pc_1781
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !139

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1781, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1714, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_179b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !140
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !140
  %storemerge2.reg2mem = alloca i64, !insn.addr !140
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !141
  %3 = icmp ne i64 %arg2, 0, !insn.addr !142
  %4 = icmp eq i1 %3, false, !insn.addr !143
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !143
  br i1 %4, label %dec_label_pc_1863, label %dec_label_pc_181f.lr.ph, !insn.addr !143

dec_label_pc_181f.lr.ph:                          ; preds = %dec_label_pc_179b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_181f

dec_label_pc_17cc:                                ; preds = %dec_label_pc_183f
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2054, i64 0, i64 0)), !insn.addr !144
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !145
  %8 = inttoptr i64 %7 to i8*, !insn.addr !146
  store i8 %5, i8* %8, align 1, !insn.addr !146
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !147
  %10 = icmp ult i64 %9, %arg2, !insn.addr !142
  %11 = icmp eq i1 %10, false, !insn.addr !143
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !143
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !143
  br i1 %11, label %dec_label_pc_1863, label %dec_label_pc_181f, !insn.addr !143

dec_label_pc_181f:                                ; preds = %dec_label_pc_181f.lr.ph, %dec_label_pc_17cc
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !148
  %13 = add i64 %12, %arg3, !insn.addr !149
  %14 = inttoptr i64 %13 to i32*, !insn.addr !150
  %15 = load i32, i32* %14, align 4, !insn.addr !150
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !151
  %17 = icmp eq i32 %16, 0, !insn.addr !152
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !153
  br i1 %17, label %dec_label_pc_1863, label %dec_label_pc_183f, !insn.addr !153

dec_label_pc_183f:                                ; preds = %dec_label_pc_181f
  %18 = or i64 %12, 4, !insn.addr !154
  %19 = add i64 %18, %arg3, !insn.addr !155
  %20 = inttoptr i64 %19 to i32*, !insn.addr !156
  %21 = load i32, i32* %20, align 4, !insn.addr !156
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !157
  %23 = icmp eq i32 %22, 0, !insn.addr !158
  %24 = icmp eq i1 %23, false, !insn.addr !159
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !159
  br i1 %24, label %dec_label_pc_17cc, label %dec_label_pc_1863, !insn.addr !159

dec_label_pc_1863:                                ; preds = %dec_label_pc_17cc, %dec_label_pc_181f, %dec_label_pc_183f, %dec_label_pc_179b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !160
  %26 = icmp eq i64 %2, %25, !insn.addr !160
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !161
  br i1 %26, label %dec_label_pc_187b, label %dec_label_pc_1876, !insn.addr !161

dec_label_pc_1876:                                ; preds = %dec_label_pc_1863
  call void @__stack_chk_fail(), !insn.addr !162
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !162
  br label %dec_label_pc_187b, !insn.addr !162

dec_label_pc_187b:                                ; preds = %dec_label_pc_1876, %dec_label_pc_1863
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !163

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1863, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_181f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_187d:
  ret i64 1, !insn.addr !164

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_188c:
  ret i64 0, !insn.addr !165
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_189b:
  %0 = call i32 @rand(), !insn.addr !166
  %1 = srem i32 %0, 2, !insn.addr !167
  %2 = zext i32 %1 to i64, !insn.addr !168
  ret i64 %2, !insn.addr !169
}

define i64 @good1.1() local_unnamed_addr {
dec_label_pc_18bd:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !170
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_18c8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !171
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_18d3:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !172
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_18de:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_18e9:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_18f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_18ff:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_190a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_1915:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_1920:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_192b:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_1936:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_1941:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_194c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_1957:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_1962:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !185
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_196d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !186
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_1978:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !187
}

define i64 @CWE367_TOC_TOU__stat_12_bad() local_unnamed_addr {
dec_label_pc_1983:
  %rax.0.reg2mem = alloca i64, !insn.addr !188
  %stack_var_-264 = alloca i64, align 8
  %stack_var_-120 = alloca i8, align 1
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !189
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !190
  %2 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !191
  %3 = trunc i64 %2 to i32, !insn.addr !192
  %4 = icmp eq i32 %3, 0, !insn.addr !192
  store i8 0, i8* %stack_var_-120, align 1
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8
  %6 = call i8* @fgets(i8* nonnull %stack_var_-120, i32 100, %_IO_FILE* %5)
  %7 = icmp eq i8* %6, null
  %8 = icmp eq i1 %7, false
  br i1 %4, label %dec_label_pc_1b13, label %dec_label_pc_19b3, !insn.addr !193

dec_label_pc_19b3:                                ; preds = %dec_label_pc_1983
  br i1 %8, label %dec_label_pc_1a54, label %dec_label_pc_1a54.thread, !insn.addr !194

dec_label_pc_1a54.thread:                         ; preds = %dec_label_pc_19b3
  %9 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !195
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !196
  br label %dec_label_pc_1a74

dec_label_pc_1a54:                                ; preds = %dec_label_pc_19b3
  %.pr = load i8, i8* %stack_var_-120, align 1
  %10 = icmp eq i8 %.pr, 0, !insn.addr !197
  br i1 %10, label %dec_label_pc_1a74, label %dec_label_pc_1a5f, !insn.addr !198

dec_label_pc_1a5f:                                ; preds = %dec_label_pc_1a54
  %11 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !199
  %12 = sext i32 %11 to i64, !insn.addr !199
  %13 = add i64 %0, -113, !insn.addr !200
  %14 = add i64 %13, %12, !insn.addr !201
  %15 = inttoptr i64 %14 to i8*, !insn.addr !201
  store i8 0, i8* %15, align 1, !insn.addr !201
  br label %dec_label_pc_1a74, !insn.addr !201

dec_label_pc_1a74:                                ; preds = %dec_label_pc_1a54.thread, %dec_label_pc_1a5f, %dec_label_pc_1a54
  %16 = bitcast i64* %stack_var_-264 to %stat*, !insn.addr !202
  %17 = call i32 @stat(i8* nonnull %stack_var_-120, %stat* nonnull %16), !insn.addr !202
  %18 = icmp eq i32 %17, -1, !insn.addr !203
  %19 = icmp eq i1 %18, false, !insn.addr !204
  br i1 %19, label %dec_label_pc_1a99, label %dec_label_pc_1a8f, !insn.addr !204

dec_label_pc_1a8f:                                ; preds = %dec_label_pc_1a74
  call void @exit(i32 1), !insn.addr !205
  unreachable, !insn.addr !205

dec_label_pc_1a99:                                ; preds = %dec_label_pc_1a74
  %20 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !206
  %21 = icmp eq i32 %20, -1, !insn.addr !207
  %22 = icmp eq i1 %21, false, !insn.addr !208
  br i1 %22, label %dec_label_pc_1ac8, label %dec_label_pc_1abe, !insn.addr !208

dec_label_pc_1abe:                                ; preds = %dec_label_pc_1a99
  call void @exit(i32 1), !insn.addr !209
  unreachable, !insn.addr !209

dec_label_pc_1ac8:                                ; preds = %dec_label_pc_1a99
  %23 = call i32 @write(i32 %20, i64* bitcast ([12 x i8]* @global_var_2083 to i64*), i32 11), !insn.addr !210
  %24 = icmp eq i32 %23, -1, !insn.addr !211
  %25 = icmp eq i1 %24, false, !insn.addr !212
  br i1 %25, label %dec_label_pc_1b01, label %dec_label_pc_1aea, !insn.addr !212

dec_label_pc_1aea:                                ; preds = %dec_label_pc_1ac8
  call void @exit(i32 1), !insn.addr !213
  unreachable, !insn.addr !213

dec_label_pc_1b01:                                ; preds = %dec_label_pc_1ac8
  %26 = call i32 @close(i32 %20), !insn.addr !214
  br label %dec_label_pc_1c45, !insn.addr !215

dec_label_pc_1b13:                                ; preds = %dec_label_pc_1983
  br i1 %8, label %dec_label_pc_1bb4, label %dec_label_pc_1bb4.thread, !insn.addr !216

dec_label_pc_1bb4.thread:                         ; preds = %dec_label_pc_1b13
  %27 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !217
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !218
  br label %dec_label_pc_1bd4

dec_label_pc_1bb4:                                ; preds = %dec_label_pc_1b13
  %.pr2 = load i8, i8* %stack_var_-120, align 1
  %28 = icmp eq i8 %.pr2, 0, !insn.addr !219
  br i1 %28, label %dec_label_pc_1bd4, label %dec_label_pc_1bbf, !insn.addr !220

dec_label_pc_1bbf:                                ; preds = %dec_label_pc_1bb4
  %29 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !221
  %30 = sext i32 %29 to i64, !insn.addr !221
  %31 = add i64 %0, -113, !insn.addr !222
  %32 = add i64 %31, %30, !insn.addr !223
  %33 = inttoptr i64 %32 to i8*, !insn.addr !223
  store i8 0, i8* %33, align 1, !insn.addr !223
  br label %dec_label_pc_1bd4, !insn.addr !223

dec_label_pc_1bd4:                                ; preds = %dec_label_pc_1bb4.thread, %dec_label_pc_1bbf, %dec_label_pc_1bb4
  %34 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !224
  %35 = icmp eq i32 %34, -1, !insn.addr !225
  %36 = icmp eq i1 %35, false, !insn.addr !226
  br i1 %36, label %dec_label_pc_1c03, label %dec_label_pc_1bf9, !insn.addr !226

dec_label_pc_1bf9:                                ; preds = %dec_label_pc_1bd4
  call void @exit(i32 1), !insn.addr !227
  unreachable, !insn.addr !227

dec_label_pc_1c03:                                ; preds = %dec_label_pc_1bd4
  %37 = call i32 @write(i32 %34, i64* bitcast ([13 x i8]* @global_var_208f to i64*), i32 12), !insn.addr !228
  %38 = icmp eq i32 %37, -1, !insn.addr !229
  %39 = icmp eq i1 %38, false, !insn.addr !230
  br i1 %39, label %dec_label_pc_1c38, label %dec_label_pc_1c25, !insn.addr !230

dec_label_pc_1c25:                                ; preds = %dec_label_pc_1c03
  call void @exit(i32 1), !insn.addr !231
  unreachable, !insn.addr !231

dec_label_pc_1c38:                                ; preds = %dec_label_pc_1c03
  %40 = call i32 @close(i32 %34), !insn.addr !232
  br label %dec_label_pc_1c45, !insn.addr !232

dec_label_pc_1c45:                                ; preds = %dec_label_pc_1c38, %dec_label_pc_1b01
  %41 = call i64 @__readfsqword(i64 40), !insn.addr !233
  %42 = icmp eq i64 %1, %41, !insn.addr !233
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !234
  br i1 %42, label %dec_label_pc_1c5a, label %dec_label_pc_1c55, !insn.addr !234

dec_label_pc_1c55:                                ; preds = %dec_label_pc_1c45
  call void @__stack_chk_fail(), !insn.addr !235
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !235
  br label %dec_label_pc_1c5a, !insn.addr !235

dec_label_pc_1c5a:                                ; preds = %dec_label_pc_1c55, %dec_label_pc_1c45
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !236

; uselistorder directives
  uselistorder i1 %8, { 1, 0 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i8* %stack_var_-120, { 10, 9, 0, 4, 7, 6, 5, 1, 2, 8, 3 }
  uselistorder label %dec_label_pc_1bd4, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1a74, { 1, 2, 0 }
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_1c5c:
  %rax.0.reg2mem = alloca i64, !insn.addr !237
  %stack_var_-120 = alloca i8, align 1
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !238
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !239
  %2 = call i64 @globalReturnsTrueOrFalse(), !insn.addr !240
  %3 = trunc i64 %2 to i32, !insn.addr !241
  %4 = icmp eq i32 %3, 0, !insn.addr !241
  store i8 0, i8* %stack_var_-120, align 1
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8
  %6 = call i8* @fgets(i8* nonnull %stack_var_-120, i32 100, %_IO_FILE* %5)
  %7 = icmp eq i8* %6, null
  %8 = icmp eq i1 %7, false
  br i1 %4, label %dec_label_pc_1db2, label %dec_label_pc_1c89, !insn.addr !242

dec_label_pc_1c89:                                ; preds = %dec_label_pc_1c5c
  br i1 %8, label %dec_label_pc_1d27, label %dec_label_pc_1d27.thread, !insn.addr !243

dec_label_pc_1d27.thread:                         ; preds = %dec_label_pc_1c89
  %9 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !244
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !245
  br label %dec_label_pc_1d47

dec_label_pc_1d27:                                ; preds = %dec_label_pc_1c89
  %.pr = load i8, i8* %stack_var_-120, align 1
  %10 = icmp eq i8 %.pr, 0, !insn.addr !246
  br i1 %10, label %dec_label_pc_1d47, label %dec_label_pc_1d32, !insn.addr !247

dec_label_pc_1d32:                                ; preds = %dec_label_pc_1d27
  %11 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !248
  %12 = sext i32 %11 to i64, !insn.addr !248
  %13 = add i64 %0, -113, !insn.addr !249
  %14 = add i64 %13, %12, !insn.addr !250
  %15 = inttoptr i64 %14 to i8*, !insn.addr !250
  store i8 0, i8* %15, align 1, !insn.addr !250
  br label %dec_label_pc_1d47, !insn.addr !250

dec_label_pc_1d47:                                ; preds = %dec_label_pc_1d27.thread, %dec_label_pc_1d32, %dec_label_pc_1d27
  %16 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !251
  %17 = icmp eq i32 %16, -1, !insn.addr !252
  %18 = icmp eq i1 %17, false, !insn.addr !253
  br i1 %18, label %dec_label_pc_1d70, label %dec_label_pc_1d66, !insn.addr !253

dec_label_pc_1d66:                                ; preds = %dec_label_pc_1d47
  call void @exit(i32 1), !insn.addr !254
  unreachable, !insn.addr !254

dec_label_pc_1d70:                                ; preds = %dec_label_pc_1d47
  %19 = call i32 @write(i32 %16, i64* bitcast ([13 x i8]* @global_var_208f to i64*), i32 12), !insn.addr !255
  %20 = icmp eq i32 %19, -1, !insn.addr !256
  %21 = icmp eq i1 %20, false, !insn.addr !257
  br i1 %21, label %dec_label_pc_1da3, label %dec_label_pc_1d8f, !insn.addr !257

dec_label_pc_1d8f:                                ; preds = %dec_label_pc_1d70
  call void @exit(i32 1), !insn.addr !258
  unreachable, !insn.addr !258

dec_label_pc_1da3:                                ; preds = %dec_label_pc_1d70
  %22 = call i32 @close(i32 %16), !insn.addr !259
  br label %dec_label_pc_1ed2, !insn.addr !260

dec_label_pc_1db2:                                ; preds = %dec_label_pc_1c5c
  br i1 %8, label %dec_label_pc_1e50, label %dec_label_pc_1e50.thread, !insn.addr !261

dec_label_pc_1e50.thread:                         ; preds = %dec_label_pc_1db2
  %23 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !262
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !263
  br label %dec_label_pc_1e70

dec_label_pc_1e50:                                ; preds = %dec_label_pc_1db2
  %.pr2 = load i8, i8* %stack_var_-120, align 1
  %24 = icmp eq i8 %.pr2, 0, !insn.addr !264
  br i1 %24, label %dec_label_pc_1e70, label %dec_label_pc_1e5b, !insn.addr !265

dec_label_pc_1e5b:                                ; preds = %dec_label_pc_1e50
  %25 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !266
  %26 = sext i32 %25 to i64, !insn.addr !266
  %27 = add i64 %0, -113, !insn.addr !267
  %28 = add i64 %27, %26, !insn.addr !268
  %29 = inttoptr i64 %28 to i8*, !insn.addr !268
  store i8 0, i8* %29, align 1, !insn.addr !268
  br label %dec_label_pc_1e70, !insn.addr !268

dec_label_pc_1e70:                                ; preds = %dec_label_pc_1e50.thread, %dec_label_pc_1e5b, %dec_label_pc_1e50
  %30 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !269
  %31 = icmp eq i32 %30, -1, !insn.addr !270
  %32 = icmp eq i1 %31, false, !insn.addr !271
  br i1 %32, label %dec_label_pc_1e99, label %dec_label_pc_1e8f, !insn.addr !271

dec_label_pc_1e8f:                                ; preds = %dec_label_pc_1e70
  call void @exit(i32 1), !insn.addr !272
  unreachable, !insn.addr !272

dec_label_pc_1e99:                                ; preds = %dec_label_pc_1e70
  %33 = call i32 @write(i32 %30, i64* bitcast ([13 x i8]* @global_var_208f to i64*), i32 12), !insn.addr !273
  %34 = icmp eq i32 %33, -1, !insn.addr !274
  %35 = icmp eq i1 %34, false, !insn.addr !275
  br i1 %35, label %dec_label_pc_1ec8, label %dec_label_pc_1eb8, !insn.addr !275

dec_label_pc_1eb8:                                ; preds = %dec_label_pc_1e99
  call void @exit(i32 1), !insn.addr !276
  unreachable, !insn.addr !276

dec_label_pc_1ec8:                                ; preds = %dec_label_pc_1e99
  %36 = call i32 @close(i32 %30), !insn.addr !277
  br label %dec_label_pc_1ed2, !insn.addr !277

dec_label_pc_1ed2:                                ; preds = %dec_label_pc_1ec8, %dec_label_pc_1da3
  %37 = call i64 @__readfsqword(i64 40), !insn.addr !278
  %38 = icmp eq i64 %1, %37, !insn.addr !278
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !279
  br i1 %38, label %dec_label_pc_1ee7, label %dec_label_pc_1ee2, !insn.addr !279

dec_label_pc_1ee2:                                ; preds = %dec_label_pc_1ed2
  call void @__stack_chk_fail(), !insn.addr !280
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !280
  br label %dec_label_pc_1ee7, !insn.addr !280

dec_label_pc_1ee7:                                ; preds = %dec_label_pc_1ee2, %dec_label_pc_1ed2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !281

; uselistorder directives
  uselistorder i1 %8, { 1, 0 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i8* %stack_var_-120, { 9, 8, 0, 4, 6, 5, 1, 2, 7, 3 }
  uselistorder void ()* @__stack_chk_fail, { 1, 2, 3, 0, 4, 5 }
  uselistorder i32 (i32)* @close, { 3, 2, 1, 0, 4 }
  uselistorder i32 (i32, i64*, i32)* @write, { 3, 2, 1, 0, 4 }
  uselistorder void (i32)* @exit, { 0, 1, 4, 6, 5, 3, 2, 7, 8, 9 }
  uselistorder i32 (i8*, i32, ...)* @open, { 3, 2, 1, 0, 4 }
  uselistorder i32 2, { 1, 2, 3, 4, 0 }
  uselistorder i32 (i8*)* @strlen, { 3, 0, 2, 1, 4 }
  uselistorder i1 false, { 2, 3, 5, 6, 4, 7, 8, 10, 11, 12, 9, 13, 14, 0, 15, 16, 1, 17 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8 0, { 7, 8, 0, 9, 10, 2, 1, 11, 12, 3, 13, 14, 5, 4, 15, 6 }
  uselistorder i64 ()* @globalReturnsTrueOrFalse, { 1, 0 }
  uselistorder label %dec_label_pc_1e70, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1d47, { 1, 2, 0 }
}

define i64 @CWE367_TOC_TOU__stat_12_good() local_unnamed_addr {
dec_label_pc_1ee9:
  %0 = call i64 @good1(), !insn.addr !282
  ret i64 %0, !insn.addr !283
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1efe:
  %0 = call i32 @time(i32* null), !insn.addr !284
  call void @srand(i32 %0), !insn.addr !285
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_209c to i64)), !insn.addr !286
  %2 = call i64 @CWE367_TOC_TOU__stat_12_good(), !insn.addr !287
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_20ae to i64)), !insn.addr !288
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20be to i64)), !insn.addr !289
  %5 = call i64 @CWE367_TOC_TOU__stat_12_bad(), !insn.addr !290
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20cf to i64)), !insn.addr !291
  ret i64 0, !insn.addr !292

; uselistorder directives
  uselistorder i64 0, { 9, 0, 1, 10, 17, 18, 3, 2, 14, 4, 5, 15, 19, 20, 6, 16, 21, 22, 23, 24, 25, 26, 7, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 11, 12, 41, 42, 43, 13, 8, 44 }
  uselistorder i64 (i64)* @printLine, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1f7c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !293

; uselistorder directives
  uselistorder i32 1, { 22, 37, 38, 39, 40, 50, 46, 24, 41, 42, 43, 44, 45, 52, 47, 51, 25, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 28, 27, 26, 23, 48, 31, 30, 29, 32, 3, 1, 49, 33, 0, 34, 35, 2, 53, 36 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @write(i32, i64*, i32) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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

declare i128 @__asm_movq.2(i64) local_unnamed_addr

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4436}
!7 = !{i64 4452}
!8 = !{i64 4468}
!9 = !{i64 4484}
!10 = !{i64 4500}
!11 = !{i64 4516}
!12 = !{i64 4532}
!13 = !{i64 4548}
!14 = !{i64 4564}
!15 = !{i64 4580}
!16 = !{i64 4596}
!17 = !{i64 4612}
!18 = !{i64 4628}
!19 = !{i64 4644}
!20 = !{i64 4660}
!21 = !{i64 4676}
!22 = !{i64 4692}
!23 = !{i64 4708}
!24 = !{i64 4724}
!25 = !{i64 4767}
!26 = !{i64 4773}
!27 = !{i64 4824}
!28 = !{i64 4888}
!29 = !{i64 4900}
!30 = !{i64 4907}
!31 = !{i64 4910}
!32 = !{i64 4921}
!33 = !{i64 4923}
!34 = !{i64 4930}
!35 = !{i64 4935}
!36 = !{i64 4940}
!37 = !{i64 4948}
!38 = !{i64 4952}
!39 = !{i64 4964}
!40 = !{i64 4969}
!41 = !{i64 4985}
!42 = !{i64 4990}
!43 = !{i64 4999}
!44 = !{i64 5006}
!45 = !{i64 5007}
!46 = !{i64 5023}
!47 = !{i64 5028}
!48 = !{i64 5052}
!49 = !{i64 5059}
!50 = !{i64 5078}
!51 = !{i64 5095}
!52 = !{i64 5102}
!53 = !{i64 5142}
!54 = !{i64 5149}
!55 = !{i64 5162}
!56 = !{i64 5167}
!57 = !{i64 5171}
!58 = !{i64 5176}
!59 = !{i64 5181}
!60 = !{i64 5201}
!61 = !{i64 5208}
!62 = !{i64 5247}
!63 = !{i64 5254}
!64 = !{i64 5293}
!65 = !{i64 5300}
!66 = !{i64 5339}
!67 = !{i64 5346}
!68 = !{i64 5361}
!69 = !{i64 5368}
!70 = !{i64 5385}
!71 = !{i64 5392}
!72 = !{i64 5393}
!73 = !{i64 5408}
!74 = !{i64 5426}
!75 = !{i64 5458}
!76 = !{i64 5468}
!77 = !{i64 5477}
!78 = !{i64 5479}
!79 = !{i64 5485}
!80 = !{i64 5498}
!81 = !{i64 5521}
!82 = !{i64 5528}
!83 = !{i64 5543}
!84 = !{i64 5550}
!85 = !{i64 5567}
!86 = !{i64 5574}
!87 = !{i64 5587}
!88 = !{i64 5596}
!89 = !{i64 5616}
!90 = !{i64 5623}
!91 = !{i64 5644}
!92 = !{i64 5653}
!93 = !{i64 5670}
!94 = !{i64 5677}
!95 = !{i64 5678}
!96 = !{i64 5756}
!97 = !{i64 5760}
!98 = !{i64 5716}
!99 = !{i64 5719}
!100 = !{i64 5725}
!101 = !{i64 5742}
!102 = !{i64 5747}
!103 = !{i64 5772}
!104 = !{i64 5779}
!105 = !{i64 5780}
!106 = !{i64 5804}
!107 = !{i64 5902}
!108 = !{i64 5906}
!109 = !{i64 5870}
!110 = !{i64 5875}
!111 = !{i64 5886}
!112 = !{i64 5891}
!113 = !{i64 5893}
!114 = !{i64 5908}
!115 = !{i64 5913}
!116 = !{i64 5920}
!117 = !{i64 5928}
!118 = !{i64 5931}
!119 = !{i64 5934}
!120 = !{i64 5938}
!121 = !{i64 5941}
!122 = !{i64 5944}
!123 = !{i64 5955}
!124 = !{i64 5957}
!125 = !{i64 5959}
!126 = !{i64 5964}
!127 = !{i64 5974}
!128 = !{i64 5982}
!129 = !{i64 5985}
!130 = !{i64 5988}
!131 = !{i64 5992}
!132 = !{i64 5995}
!133 = !{i64 5998}
!134 = !{i64 6009}
!135 = !{i64 6011}
!136 = !{i64 6025}
!137 = !{i64 6034}
!138 = !{i64 6036}
!139 = !{i64 6042}
!140 = !{i64 6043}
!141 = !{i64 6067}
!142 = !{i64 6169}
!143 = !{i64 6173}
!144 = !{i64 6137}
!145 = !{i64 6153}
!146 = !{i64 6158}
!147 = !{i64 6160}
!148 = !{i64 6179}
!149 = !{i64 6191}
!150 = !{i64 6194}
!151 = !{i64 6198}
!152 = !{i64 6203}
!153 = !{i64 6205}
!154 = !{i64 6215}
!155 = !{i64 6223}
!156 = !{i64 6226}
!157 = !{i64 6230}
!158 = !{i64 6235}
!159 = !{i64 6237}
!160 = !{i64 6251}
!161 = !{i64 6260}
!162 = !{i64 6262}
!163 = !{i64 6268}
!164 = !{i64 6283}
!165 = !{i64 6298}
!166 = !{i64 6307}
!167 = !{i64 6327}
!168 = !{i64 6329}
!169 = !{i64 6332}
!170 = !{i64 6343}
!171 = !{i64 6354}
!172 = !{i64 6365}
!173 = !{i64 6376}
!174 = !{i64 6387}
!175 = !{i64 6398}
!176 = !{i64 6409}
!177 = !{i64 6420}
!178 = !{i64 6431}
!179 = !{i64 6442}
!180 = !{i64 6453}
!181 = !{i64 6464}
!182 = !{i64 6475}
!183 = !{i64 6486}
!184 = !{i64 6497}
!185 = !{i64 6508}
!186 = !{i64 6519}
!187 = !{i64 6530}
!188 = !{i64 6531}
!189 = !{i64 6536}
!190 = !{i64 6546}
!191 = !{i64 6566}
!192 = !{i64 6571}
!193 = !{i64 6573}
!194 = !{i64 6719}
!195 = !{i64 6731}
!196 = !{i64 6736}
!197 = !{i64 6747}
!198 = !{i64 6749}
!199 = !{i64 6758}
!200 = !{i64 6763}
!201 = !{i64 6767}
!202 = !{i64 6789}
!203 = !{i64 6794}
!204 = !{i64 6797}
!205 = !{i64 6804}
!206 = !{i64 6826}
!207 = !{i64 6837}
!208 = !{i64 6844}
!209 = !{i64 6851}
!210 = !{i64 6879}
!211 = !{i64 6884}
!212 = !{i64 6888}
!213 = !{i64 6895}
!214 = !{i64 6921}
!215 = !{i64 6926}
!216 = !{i64 7071}
!217 = !{i64 7083}
!218 = !{i64 7088}
!219 = !{i64 7099}
!220 = !{i64 7101}
!221 = !{i64 7110}
!222 = !{i64 7115}
!223 = !{i64 7119}
!224 = !{i64 7141}
!225 = !{i64 7152}
!226 = !{i64 7159}
!227 = !{i64 7166}
!228 = !{i64 7194}
!229 = !{i64 7199}
!230 = !{i64 7203}
!231 = !{i64 7210}
!232 = !{i64 7232}
!233 = !{i64 7242}
!234 = !{i64 7251}
!235 = !{i64 7253}
!236 = !{i64 7259}
!237 = !{i64 7260}
!238 = !{i64 7265}
!239 = !{i64 7272}
!240 = !{i64 7292}
!241 = !{i64 7297}
!242 = !{i64 7299}
!243 = !{i64 7442}
!244 = !{i64 7454}
!245 = !{i64 7459}
!246 = !{i64 7470}
!247 = !{i64 7472}
!248 = !{i64 7481}
!249 = !{i64 7486}
!250 = !{i64 7490}
!251 = !{i64 7512}
!252 = !{i64 7520}
!253 = !{i64 7524}
!254 = !{i64 7531}
!255 = !{i64 7556}
!256 = !{i64 7561}
!257 = !{i64 7565}
!258 = !{i64 7572}
!259 = !{i64 7592}
!260 = !{i64 7597}
!261 = !{i64 7739}
!262 = !{i64 7751}
!263 = !{i64 7756}
!264 = !{i64 7767}
!265 = !{i64 7769}
!266 = !{i64 7778}
!267 = !{i64 7783}
!268 = !{i64 7787}
!269 = !{i64 7809}
!270 = !{i64 7817}
!271 = !{i64 7821}
!272 = !{i64 7828}
!273 = !{i64 7853}
!274 = !{i64 7858}
!275 = !{i64 7862}
!276 = !{i64 7869}
!277 = !{i64 7885}
!278 = !{i64 7895}
!279 = !{i64 7904}
!280 = !{i64 7906}
!281 = !{i64 7912}
!282 = !{i64 7926}
!283 = !{i64 7933}
!284 = !{i64 7958}
!285 = !{i64 7965}
!286 = !{i64 7980}
!287 = !{i64 7990}
!288 = !{i64 8005}
!289 = !{i64 8020}
!290 = !{i64 8030}
!291 = !{i64 8045}
!292 = !{i64 8056}
!293 = !{i64 8072}
