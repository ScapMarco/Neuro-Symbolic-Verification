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
@global_var_208f = constant [21 x i8] c"Benign, fixed string\00"
@global_var_20a4 = constant [13 x i8] c"Good Sink...\00"
@global_var_20b1 = constant [18 x i8] c"Calling good()...\00"
@global_var_20c3 = constant [16 x i8] c"Finished good()\00"
@global_var_20d3 = constant [17 x i8] c"Calling bad()...\00"
@global_var_20e4 = constant [15 x i8] c"Finished bad()\00"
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
  %3 = call i32 @__libc_start_main(i64 7734, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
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
  %8 = call i128 @__asm_movq.3(i64 %7), !insn.addr !59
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
  %3 = call i128 @__asm_movq.3(i64 %2), !insn.addr !88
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
  uselistorder i32 (i8*, ...)* @printf, { 8, 12, 9, 11, 10, 7, 6, 4, 5, 3, 2, 1, 0, 13 }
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

define i64 @good2.2() local_unnamed_addr {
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

define i64 @staticReturnsTrue() local_unnamed_addr {
dec_label_pc_1983:
  ret i64 1, !insn.addr !188

; uselistorder directives
  uselistorder i64 1, { 0, 1, 3, 2, 4, 5 }
}

define i64 @staticReturnsFalse() local_unnamed_addr {
dec_label_pc_1992:
  ret i64 0, !insn.addr !189
}

define i64 @CWE367_TOC_TOU__stat_08_bad() local_unnamed_addr {
dec_label_pc_19a1:
  %rax.0.reg2mem = alloca i64, !insn.addr !190
  %stack_var_-264 = alloca i64, align 8
  %stack_var_-120 = alloca i8, align 1
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !191
  %1 = call i64 @staticReturnsTrue(), !insn.addr !192
  %2 = trunc i64 %1 to i32, !insn.addr !193
  %3 = icmp eq i32 %2, 0, !insn.addr !193
  br i1 %3, label %dec_label_pc_1b28, label %dec_label_pc_19d1, !insn.addr !194

dec_label_pc_19d1:                                ; preds = %dec_label_pc_19a1
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !195
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !196
  %5 = call i8* @fgets(i8* nonnull %stack_var_-120, i32 100, %_IO_FILE* %4), !insn.addr !197
  %6 = icmp eq i8* %5, null, !insn.addr !198
  %7 = icmp eq i1 %6, false, !insn.addr !199
  br i1 %7, label %dec_label_pc_1a72, label %dec_label_pc_1a72.thread, !insn.addr !199

dec_label_pc_1a72.thread:                         ; preds = %dec_label_pc_19d1
  %8 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !200
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !201
  br label %dec_label_pc_1a92

dec_label_pc_1a72:                                ; preds = %dec_label_pc_19d1
  %.pr = load i8, i8* %stack_var_-120, align 1
  %9 = icmp eq i8 %.pr, 0, !insn.addr !202
  br i1 %9, label %dec_label_pc_1a92, label %dec_label_pc_1a7d, !insn.addr !203

dec_label_pc_1a7d:                                ; preds = %dec_label_pc_1a72
  %10 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !204
  %11 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !205
  %12 = sext i32 %11 to i64, !insn.addr !205
  %13 = add i64 %10, -113, !insn.addr !206
  %14 = add i64 %13, %12, !insn.addr !207
  %15 = inttoptr i64 %14 to i8*, !insn.addr !207
  store i8 0, i8* %15, align 1, !insn.addr !207
  br label %dec_label_pc_1a92, !insn.addr !207

dec_label_pc_1a92:                                ; preds = %dec_label_pc_1a72.thread, %dec_label_pc_1a7d, %dec_label_pc_1a72
  %16 = bitcast i64* %stack_var_-264 to %stat*, !insn.addr !208
  %17 = call i32 @stat(i8* nonnull %stack_var_-120, %stat* nonnull %16), !insn.addr !208
  %18 = icmp eq i32 %17, -1, !insn.addr !209
  %19 = icmp eq i1 %18, false, !insn.addr !210
  br i1 %19, label %dec_label_pc_1ab7, label %dec_label_pc_1aad, !insn.addr !210

dec_label_pc_1aad:                                ; preds = %dec_label_pc_1a92
  call void @exit(i32 1), !insn.addr !211
  unreachable, !insn.addr !211

dec_label_pc_1ab7:                                ; preds = %dec_label_pc_1a92
  %20 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !212
  %21 = icmp eq i32 %20, -1, !insn.addr !213
  %22 = icmp eq i1 %21, false, !insn.addr !214
  br i1 %22, label %dec_label_pc_1ae6, label %dec_label_pc_1adc, !insn.addr !214

dec_label_pc_1adc:                                ; preds = %dec_label_pc_1ab7
  call void @exit(i32 1), !insn.addr !215
  unreachable, !insn.addr !215

dec_label_pc_1ae6:                                ; preds = %dec_label_pc_1ab7
  %23 = call i32 @write(i32 %20, i64* bitcast ([12 x i8]* @global_var_2083 to i64*), i32 11), !insn.addr !216
  %24 = icmp eq i32 %23, -1, !insn.addr !217
  %25 = icmp eq i1 %24, false, !insn.addr !218
  br i1 %25, label %dec_label_pc_1b1b, label %dec_label_pc_1b08, !insn.addr !218

dec_label_pc_1b08:                                ; preds = %dec_label_pc_1ae6
  call void @exit(i32 1), !insn.addr !219
  unreachable, !insn.addr !219

dec_label_pc_1b1b:                                ; preds = %dec_label_pc_1ae6
  %26 = call i32 @close(i32 %20), !insn.addr !220
  br label %dec_label_pc_1b28, !insn.addr !220

dec_label_pc_1b28:                                ; preds = %dec_label_pc_1b1b, %dec_label_pc_19a1
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !221
  %28 = icmp eq i64 %0, %27, !insn.addr !221
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !222
  br i1 %28, label %dec_label_pc_1b3d, label %dec_label_pc_1b38, !insn.addr !222

dec_label_pc_1b38:                                ; preds = %dec_label_pc_1b28
  call void @__stack_chk_fail(), !insn.addr !223
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !223
  br label %dec_label_pc_1b3d, !insn.addr !223

dec_label_pc_1b3d:                                ; preds = %dec_label_pc_1b38, %dec_label_pc_1b28
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !224

; uselistorder directives
  uselistorder i8* %stack_var_-120, { 6, 5, 4, 0, 2, 3, 1 }
  uselistorder label %dec_label_pc_1a92, { 1, 2, 0 }
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_1b3f:
  %rax.0.reg2mem = alloca i64, !insn.addr !225
  %stack_var_-120 = alloca i8, align 1
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !226
  %1 = call i64 @staticReturnsFalse(), !insn.addr !227
  %2 = trunc i64 %1 to i32, !insn.addr !228
  %3 = icmp eq i32 %2, 0, !insn.addr !228
  br i1 %3, label %dec_label_pc_1b7c, label %dec_label_pc_1b68, !insn.addr !229

dec_label_pc_1b68:                                ; preds = %dec_label_pc_1b3f
  %4 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_208f to i64)), !insn.addr !230
  br label %dec_label_pc_1c9c, !insn.addr !231

dec_label_pc_1b7c:                                ; preds = %dec_label_pc_1b3f
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !232
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !233
  %6 = call i8* @fgets(i8* nonnull %stack_var_-120, i32 100, %_IO_FILE* %5), !insn.addr !234
  %7 = icmp eq i8* %6, null, !insn.addr !235
  %8 = icmp eq i1 %7, false, !insn.addr !236
  br i1 %8, label %dec_label_pc_1c1a, label %dec_label_pc_1c1a.thread, !insn.addr !236

dec_label_pc_1c1a.thread:                         ; preds = %dec_label_pc_1b7c
  %9 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !237
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !238
  br label %dec_label_pc_1c3a

dec_label_pc_1c1a:                                ; preds = %dec_label_pc_1b7c
  %.pr = load i8, i8* %stack_var_-120, align 1
  %10 = icmp eq i8 %.pr, 0, !insn.addr !239
  br i1 %10, label %dec_label_pc_1c3a, label %dec_label_pc_1c25, !insn.addr !240

dec_label_pc_1c25:                                ; preds = %dec_label_pc_1c1a
  %11 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !241
  %12 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !242
  %13 = sext i32 %12 to i64, !insn.addr !242
  %14 = add i64 %11, -113, !insn.addr !243
  %15 = add i64 %14, %13, !insn.addr !244
  %16 = inttoptr i64 %15 to i8*, !insn.addr !244
  store i8 0, i8* %16, align 1, !insn.addr !244
  br label %dec_label_pc_1c3a, !insn.addr !244

dec_label_pc_1c3a:                                ; preds = %dec_label_pc_1c1a.thread, %dec_label_pc_1c25, %dec_label_pc_1c1a
  %17 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !245
  %18 = icmp eq i32 %17, -1, !insn.addr !246
  %19 = icmp eq i1 %18, false, !insn.addr !247
  br i1 %19, label %dec_label_pc_1c63, label %dec_label_pc_1c59, !insn.addr !247

dec_label_pc_1c59:                                ; preds = %dec_label_pc_1c3a
  call void @exit(i32 1), !insn.addr !248
  unreachable, !insn.addr !248

dec_label_pc_1c63:                                ; preds = %dec_label_pc_1c3a
  %20 = call i32 @write(i32 %17, i64* bitcast ([13 x i8]* @global_var_20a4 to i64*), i32 12), !insn.addr !249
  %21 = icmp eq i32 %20, -1, !insn.addr !250
  %22 = icmp eq i1 %21, false, !insn.addr !251
  br i1 %22, label %dec_label_pc_1c92, label %dec_label_pc_1c82, !insn.addr !251

dec_label_pc_1c82:                                ; preds = %dec_label_pc_1c63
  call void @exit(i32 1), !insn.addr !252
  unreachable, !insn.addr !252

dec_label_pc_1c92:                                ; preds = %dec_label_pc_1c63
  %23 = call i32 @close(i32 %17), !insn.addr !253
  br label %dec_label_pc_1c9c, !insn.addr !253

dec_label_pc_1c9c:                                ; preds = %dec_label_pc_1c92, %dec_label_pc_1b68
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !254
  %25 = icmp eq i64 %0, %24, !insn.addr !254
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !255
  br i1 %25, label %dec_label_pc_1cb1, label %dec_label_pc_1cac, !insn.addr !255

dec_label_pc_1cac:                                ; preds = %dec_label_pc_1c9c
  call void @__stack_chk_fail(), !insn.addr !256
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !256
  br label %dec_label_pc_1cb1, !insn.addr !256

dec_label_pc_1cb1:                                ; preds = %dec_label_pc_1cac, %dec_label_pc_1c9c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !257

; uselistorder directives
  uselistorder i8* %stack_var_-120, { 5, 4, 0, 2, 3, 1 }
  uselistorder label %dec_label_pc_1c3a, { 1, 2, 0 }
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1cb3:
  %rax.0.reg2mem = alloca i64, !insn.addr !258
  %stack_var_-120 = alloca i8, align 1
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !259
  %1 = call i64 @staticReturnsTrue(), !insn.addr !260
  %2 = trunc i64 %1 to i32, !insn.addr !261
  %3 = icmp eq i32 %2, 0, !insn.addr !261
  br i1 %3, label %dec_label_pc_1e00, label %dec_label_pc_1ce0, !insn.addr !262

dec_label_pc_1ce0:                                ; preds = %dec_label_pc_1cb3
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !263
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !264
  %5 = call i8* @fgets(i8* nonnull %stack_var_-120, i32 100, %_IO_FILE* %4), !insn.addr !265
  %6 = icmp eq i8* %5, null, !insn.addr !266
  %7 = icmp eq i1 %6, false, !insn.addr !267
  br i1 %7, label %dec_label_pc_1d7e, label %dec_label_pc_1d7e.thread, !insn.addr !267

dec_label_pc_1d7e.thread:                         ; preds = %dec_label_pc_1ce0
  %8 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_2074 to i64)), !insn.addr !268
  store i8 0, i8* %stack_var_-120, align 1, !insn.addr !269
  br label %dec_label_pc_1d9e

dec_label_pc_1d7e:                                ; preds = %dec_label_pc_1ce0
  %.pr = load i8, i8* %stack_var_-120, align 1
  %9 = icmp eq i8 %.pr, 0, !insn.addr !270
  br i1 %9, label %dec_label_pc_1d9e, label %dec_label_pc_1d89, !insn.addr !271

dec_label_pc_1d89:                                ; preds = %dec_label_pc_1d7e
  %10 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !272
  %11 = call i32 @strlen(i8* nonnull %stack_var_-120), !insn.addr !273
  %12 = sext i32 %11 to i64, !insn.addr !273
  %13 = add i64 %10, -113, !insn.addr !274
  %14 = add i64 %13, %12, !insn.addr !275
  %15 = inttoptr i64 %14 to i8*, !insn.addr !275
  store i8 0, i8* %15, align 1, !insn.addr !275
  br label %dec_label_pc_1d9e, !insn.addr !275

dec_label_pc_1d9e:                                ; preds = %dec_label_pc_1d7e.thread, %dec_label_pc_1d89, %dec_label_pc_1d7e
  %16 = call i32 (i8*, i32, ...) @open(i8* nonnull %stack_var_-120, i32 2), !insn.addr !276
  %17 = icmp eq i32 %16, -1, !insn.addr !277
  %18 = icmp eq i1 %17, false, !insn.addr !278
  br i1 %18, label %dec_label_pc_1dc7, label %dec_label_pc_1dbd, !insn.addr !278

dec_label_pc_1dbd:                                ; preds = %dec_label_pc_1d9e
  call void @exit(i32 1), !insn.addr !279
  unreachable, !insn.addr !279

dec_label_pc_1dc7:                                ; preds = %dec_label_pc_1d9e
  %19 = call i32 @write(i32 %16, i64* bitcast ([13 x i8]* @global_var_20a4 to i64*), i32 12), !insn.addr !280
  %20 = icmp eq i32 %19, -1, !insn.addr !281
  %21 = icmp eq i1 %20, false, !insn.addr !282
  br i1 %21, label %dec_label_pc_1df6, label %dec_label_pc_1de6, !insn.addr !282

dec_label_pc_1de6:                                ; preds = %dec_label_pc_1dc7
  call void @exit(i32 1), !insn.addr !283
  unreachable, !insn.addr !283

dec_label_pc_1df6:                                ; preds = %dec_label_pc_1dc7
  %22 = call i32 @close(i32 %16), !insn.addr !284
  br label %dec_label_pc_1e00, !insn.addr !284

dec_label_pc_1e00:                                ; preds = %dec_label_pc_1df6, %dec_label_pc_1cb3
  %23 = call i64 @__readfsqword(i64 40), !insn.addr !285
  %24 = icmp eq i64 %0, %23, !insn.addr !285
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !286
  br i1 %24, label %dec_label_pc_1e15, label %dec_label_pc_1e10, !insn.addr !286

dec_label_pc_1e10:                                ; preds = %dec_label_pc_1e00
  call void @__stack_chk_fail(), !insn.addr !287
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !287
  br label %dec_label_pc_1e15, !insn.addr !287

dec_label_pc_1e15:                                ; preds = %dec_label_pc_1e10, %dec_label_pc_1e00
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !288

; uselistorder directives
  uselistorder i8* %stack_var_-120, { 5, 4, 0, 2, 3, 1 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i64*, i32)* @write, { 2, 1, 0, 3 }
  uselistorder void (i32)* @exit, { 6, 5, 4, 3, 2, 1, 0, 7 }
  uselistorder i32 (i8*, i32, ...)* @open, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 2, 3, 0 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 0, 14, 15, 1, 16 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 2, 1, 0, 3 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder i8 0, { 7, 8, 0, 1, 9, 10, 2, 3, 11, 12, 4, 5, 13, 6 }
  uselistorder i64 ()* @staticReturnsTrue, { 1, 0 }
  uselistorder label %dec_label_pc_1d9e, { 1, 2, 0 }
}

define i64 @CWE367_TOC_TOU__stat_08_good() local_unnamed_addr {
dec_label_pc_1e17:
  %0 = call i64 @good1(), !insn.addr !289
  %1 = call i64 @good2(), !insn.addr !290
  ret i64 %1, !insn.addr !291
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1e36:
  %0 = call i32 @time(i32* null), !insn.addr !292
  call void @srand(i32 %0), !insn.addr !293
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_20b1 to i64)), !insn.addr !294
  %2 = call i64 @CWE367_TOC_TOU__stat_08_good(), !insn.addr !295
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_20c3 to i64)), !insn.addr !296
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_20d3 to i64)), !insn.addr !297
  %5 = call i64 @CWE367_TOC_TOU__stat_08_bad(), !insn.addr !298
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_20e4 to i64)), !insn.addr !299
  ret i64 0, !insn.addr !300

; uselistorder directives
  uselistorder i64 0, { 10, 0, 1, 2, 11, 12, 19, 20, 4, 3, 16, 5, 6, 17, 21, 22, 7, 18, 23, 24, 25, 26, 27, 28, 8, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 13, 14, 43, 44, 45, 15, 9, 46 }
  uselistorder i64 (i64)* @printLine, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1eb4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !301

; uselistorder directives
  uselistorder i32 1, { 22, 38, 39, 50, 45, 24, 40, 41, 51, 46, 25, 42, 43, 44, 53, 47, 52, 26, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 29, 28, 27, 23, 48, 32, 31, 30, 33, 3, 1, 49, 34, 0, 35, 36, 2, 54, 37 }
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

declare i128 @__asm_movq.3(i64) local_unnamed_addr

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
!188 = !{i64 6545}
!189 = !{i64 6560}
!190 = !{i64 6561}
!191 = !{i64 6576}
!192 = !{i64 6596}
!193 = !{i64 6601}
!194 = !{i64 6603}
!195 = !{i64 6609}
!196 = !{i64 6722}
!197 = !{i64 6741}
!198 = !{i64 6746}
!199 = !{i64 6749}
!200 = !{i64 6761}
!201 = !{i64 6766}
!202 = !{i64 6777}
!203 = !{i64 6779}
!204 = !{i64 6566}
!205 = !{i64 6788}
!206 = !{i64 6793}
!207 = !{i64 6797}
!208 = !{i64 6819}
!209 = !{i64 6824}
!210 = !{i64 6827}
!211 = !{i64 6834}
!212 = !{i64 6856}
!213 = !{i64 6867}
!214 = !{i64 6874}
!215 = !{i64 6881}
!216 = !{i64 6909}
!217 = !{i64 6914}
!218 = !{i64 6918}
!219 = !{i64 6925}
!220 = !{i64 6947}
!221 = !{i64 6957}
!222 = !{i64 6966}
!223 = !{i64 6968}
!224 = !{i64 6974}
!225 = !{i64 6975}
!226 = !{i64 6987}
!227 = !{i64 7007}
!228 = !{i64 7012}
!229 = !{i64 7014}
!230 = !{i64 7026}
!231 = !{i64 7031}
!232 = !{i64 7036}
!233 = !{i64 7146}
!234 = !{i64 7165}
!235 = !{i64 7170}
!236 = !{i64 7173}
!237 = !{i64 7185}
!238 = !{i64 7190}
!239 = !{i64 7201}
!240 = !{i64 7203}
!241 = !{i64 6980}
!242 = !{i64 7212}
!243 = !{i64 7217}
!244 = !{i64 7221}
!245 = !{i64 7243}
!246 = !{i64 7251}
!247 = !{i64 7255}
!248 = !{i64 7262}
!249 = !{i64 7287}
!250 = !{i64 7292}
!251 = !{i64 7296}
!252 = !{i64 7303}
!253 = !{i64 7319}
!254 = !{i64 7329}
!255 = !{i64 7338}
!256 = !{i64 7340}
!257 = !{i64 7346}
!258 = !{i64 7347}
!259 = !{i64 7359}
!260 = !{i64 7379}
!261 = !{i64 7384}
!262 = !{i64 7386}
!263 = !{i64 7392}
!264 = !{i64 7502}
!265 = !{i64 7521}
!266 = !{i64 7526}
!267 = !{i64 7529}
!268 = !{i64 7541}
!269 = !{i64 7546}
!270 = !{i64 7557}
!271 = !{i64 7559}
!272 = !{i64 7352}
!273 = !{i64 7568}
!274 = !{i64 7573}
!275 = !{i64 7577}
!276 = !{i64 7599}
!277 = !{i64 7607}
!278 = !{i64 7611}
!279 = !{i64 7618}
!280 = !{i64 7643}
!281 = !{i64 7648}
!282 = !{i64 7652}
!283 = !{i64 7659}
!284 = !{i64 7675}
!285 = !{i64 7685}
!286 = !{i64 7694}
!287 = !{i64 7696}
!288 = !{i64 7702}
!289 = !{i64 7716}
!290 = !{i64 7726}
!291 = !{i64 7733}
!292 = !{i64 7758}
!293 = !{i64 7765}
!294 = !{i64 7780}
!295 = !{i64 7790}
!296 = !{i64 7805}
!297 = !{i64 7820}
!298 = !{i64 7830}
!299 = !{i64 7845}
!300 = !{i64 7856}
!301 = !{i64 7872}
