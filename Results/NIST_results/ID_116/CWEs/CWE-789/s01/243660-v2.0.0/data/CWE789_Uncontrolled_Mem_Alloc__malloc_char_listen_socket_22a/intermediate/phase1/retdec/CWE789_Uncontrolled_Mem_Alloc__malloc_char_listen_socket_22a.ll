source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%sockaddr = type { i64, [14 x i8] }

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
@global_var_3074 = constant [18 x i8] c"Calling good()...\00"
@global_var_3086 = constant [16 x i8] c"Finished good()\00"
@global_var_3096 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30a7 = constant [15 x i8] c"Finished bad()\00"
@global_var_30b8 = constant [51 x i8] c"Input is less than the length of the source string\00"
@global_var_30eb = constant [21 x i8] c"Benign, fixed string\00"
@global_var_3100 = constant [64 x i8] c"Input is less than the length of the source string or too large\00"
@1 = external global i32
@global_var_3051 = external constant i8*
@global_var_5030 = local_unnamed_addr global i32 0
@global_var_5034 = local_unnamed_addr global i32 0
@global_var_5038 = local_unnamed_addr global i32 0
@global_var_503c = local_unnamed_addr global i32 0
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

define void @function_11a0(i64* %d) local_unnamed_addr {
dec_label_pc_11a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_11b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_11b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_11c0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_11d0(i8* %s) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_11e0(i32 %wc) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_11f0() local_unnamed_addr {
dec_label_pc_11f0:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i16 @function_1200(i16 %hostshort) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !12
  ret i16 %0, !insn.addr !12
}

define i32 @function_1210(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1220(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1230(i32 %fd) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @close(i32 %fd), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define void @function_1240(i32 %seed) local_unnamed_addr {
dec_label_pc_1240:
  call void @srand(i32 %seed), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_1250(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1260(i32* %timer) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @time(i32* %timer), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64* @function_1270(i32 %size) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i64* @malloc(i32 %size), !insn.addr !19
  ret i64* %0, !insn.addr !19
}

define i32 @function_1280(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1290(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1290:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_12a0(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_12b0(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_12b0:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i32 @function_12c0(i32 %fd, %sockaddr* %addr, i32* %addr_len) local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i32 @accept(i32 %fd, %sockaddr* %addr, i32* %addr_len), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i32 @function_12d0(i8* %nptr, i8** %endptr, i32 %base) local_unnamed_addr {
dec_label_pc_12d0:
  %0 = call i32 @strtoul(i8* %nptr, i8** %endptr, i32 %base), !insn.addr !25
  ret i32 %0, !insn.addr !25
}

define void @function_12e0(i32 %status) local_unnamed_addr {
dec_label_pc_12e0:
  call void @exit(i32 %status), !insn.addr !26
  ret void, !insn.addr !26
}

define i32 @function_12f0() local_unnamed_addr {
dec_label_pc_12f0:
  %0 = call i32 @rand(), !insn.addr !27
  ret i32 %0, !insn.addr !27
}

define i16** @function_1300() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !28
  ret i16** %0, !insn.addr !28
}

define i32 @function_1310(i32 %domain, i32 %type, i32 %protocol) local_unnamed_addr {
dec_label_pc_1310:
  %0 = call i32 @socket(i32 %domain, i32 %type, i32 %protocol), !insn.addr !29
  ret i32 %0, !insn.addr !29
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1320:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !30
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !30
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !30
  %3 = call i32 @__libc_start_main(i64 7910, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !30
  %4 = call i64 @__asm_hlt(), !insn.addr !31
  unreachable, !insn.addr !31
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1350:
  ret i64 ptrtoint (i64* @global_var_5018 to i64), !insn.addr !32
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1380:
  ret i64 0, !insn.addr !33
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !34
  %3 = icmp eq i8 %2, 0, !insn.addr !34
  %4 = icmp eq i1 %3, false, !insn.addr !35
  br i1 %4, label %dec_label_pc_13f8, label %dec_label_pc_13cd, !insn.addr !35

dec_label_pc_13cd:                                ; preds = %dec_label_pc_13c0
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !36
  %6 = icmp eq i64 %5, 0, !insn.addr !36
  br i1 %6, label %dec_label_pc_13e7, label %dec_label_pc_13db, !insn.addr !37

dec_label_pc_13db:                                ; preds = %dec_label_pc_13cd
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !38
  %8 = inttoptr i64 %7 to i64*, !insn.addr !39
  call void @__cxa_finalize(i64* %8), !insn.addr !39
  br label %dec_label_pc_13e7, !insn.addr !39

dec_label_pc_13e7:                                ; preds = %dec_label_pc_13db, %dec_label_pc_13cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !40
  store i8 1, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !41
  ret i64 %9, !insn.addr !42

dec_label_pc_13f8:                                ; preds = %dec_label_pc_13c0
  ret i64 %1, !insn.addr !43
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1400:
  %0 = call i64 @register_tm_clones(), !insn.addr !44
  ret i64 %0, !insn.addr !44
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1409:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %0 = icmp eq i64 %arg1, 0, !insn.addr !46
  br i1 %0, label %dec_label_pc_142c, label %dec_label_pc_1420, !insn.addr !47

dec_label_pc_1420:                                ; preds = %dec_label_pc_1409
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !48
  %2 = call i32 @puts(i8* %1), !insn.addr !48
  %3 = sext i32 %2 to i64, !insn.addr !48
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_142c, !insn.addr !48

dec_label_pc_142c:                                ; preds = %dec_label_pc_1420, %dec_label_pc_1409
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_142f:
  %rax.0.reg2mem = alloca i64, !insn.addr !50
  %0 = icmp eq i64 %arg1, 0, !insn.addr !51
  br i1 %0, label %dec_label_pc_1461, label %dec_label_pc_1446, !insn.addr !52

dec_label_pc_1446:                                ; preds = %dec_label_pc_142f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3004, i64 0, i64 0)), !insn.addr !53
  %2 = sext i32 %1 to i64, !insn.addr !53
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_1461, !insn.addr !53

dec_label_pc_1461:                                ; preds = %dec_label_pc_1446, %dec_label_pc_142f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1464:
  %0 = and i64 %arg1, 4294967295, !insn.addr !55
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3018, i64 0, i64 0), i64 %0), !insn.addr !56
  %2 = sext i32 %1 to i64, !insn.addr !56
  ret i64 %2, !insn.addr !57
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_148f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !58
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_301c, i64 0, i64 0), i16 %0), !insn.addr !58
  %2 = sext i32 %1 to i64, !insn.addr !58
  ret i64 %2, !insn.addr !59
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_14be:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !60
  %4 = trunc i64 %3 to i32, !insn.addr !60
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !61
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !62
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !63
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !64
  %9 = trunc i128 %8 to i64, !insn.addr !65
  %10 = bitcast i64 %9 to double, !insn.addr !65
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3021, i64 0, i64 0), double %10), !insn.addr !65
  %12 = sext i32 %11 to i64, !insn.addr !65
  ret i64 %12, !insn.addr !66

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14f9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !67
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !67
  %2 = sext i32 %1 to i64, !insn.addr !67
  ret i64 %2, !insn.addr !68
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1527:
  %0 = trunc i64 %arg1 to i32, !insn.addr !69
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !69
  %2 = sext i32 %1 to i64, !insn.addr !69
  ret i64 %2, !insn.addr !70
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1555:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_302a, i64 0, i64 0), i64 %arg1), !insn.addr !71
  %1 = sext i32 %0 to i64, !insn.addr !71
  ret i64 %1, !insn.addr !72
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1583:
  %0 = trunc i64 %arg1 to i32, !insn.addr !73
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !74
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !75
  %3 = sext i32 %2 to i64, !insn.addr !75
  ret i64 %3, !insn.addr !76
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15b1:
  %rax.0.reg2mem = alloca i64, !insn.addr !77
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !78
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !79
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !79
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !80
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !81
  %4 = icmp eq i64 %0, %3, !insn.addr !81
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !82
  br i1 %4, label %dec_label_pc_160c, label %dec_label_pc_1607, !insn.addr !82

dec_label_pc_1607:                                ; preds = %dec_label_pc_15b1
  call void @__stack_chk_fail(), !insn.addr !83
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !83
  br label %dec_label_pc_160c, !insn.addr !83

dec_label_pc_160c:                                ; preds = %dec_label_pc_1607, %dec_label_pc_15b1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !84
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_160e:
  %0 = trunc i64 %arg1 to i32, !insn.addr !85
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303a, i64 0, i64 0), i32 %0), !insn.addr !86
  %2 = sext i32 %1 to i64, !insn.addr !86
  ret i64 %2, !insn.addr !87
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1639:
  %0 = trunc i64 %arg1 to i32, !insn.addr !88
  %1 = urem i32 %0, 256, !insn.addr !89
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !90
  %3 = sext i32 %2 to i64, !insn.addr !90
  ret i64 %3, !insn.addr !91
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1667:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !92
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !93
  %4 = trunc i128 %3 to i64, !insn.addr !94
  %5 = bitcast i64 %4 to double, !insn.addr !94
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303e, i64 0, i64 0), double %5), !insn.addr !94
  %7 = sext i32 %6 to i64, !insn.addr !94
  ret i64 %7, !insn.addr !95
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1698:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !96
  %3 = inttoptr i64 %2 to i32*, !insn.addr !96
  %4 = load i32, i32* %3, align 4, !insn.addr !96
  %5 = zext i32 %4 to i64, !insn.addr !96
  %6 = and i64 %1, 4294967295, !insn.addr !97
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !98
  %8 = sext i32 %7 to i64, !insn.addr !98
  ret i64 %8, !insn.addr !99
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_16ce:
  %storemerge1.reg2mem = alloca i64, !insn.addr !100
  %0 = icmp eq i64 %arg2, 0, !insn.addr !101
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !102
  br i1 %0, label %dec_label_pc_1722, label %dec_label_pc_16ec, !insn.addr !102

dec_label_pc_16ec:                                ; preds = %dec_label_pc_16ce, %dec_label_pc_16ec
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !103
  %2 = inttoptr i64 %1 to i8*, !insn.addr !104
  %3 = load i8, i8* %2, align 1, !insn.addr !104
  %4 = zext i8 %3 to i32, !insn.addr !105
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32 %4), !insn.addr !106
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !107
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !102
  br i1 %exitcond, label %dec_label_pc_1722, label %dec_label_pc_16ec, !insn.addr !102

dec_label_pc_1722:                                ; preds = %dec_label_pc_16ec, %dec_label_pc_16ce
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_3051 to i8*)), !insn.addr !108
  %8 = sext i32 %7 to i64, !insn.addr !108
  ret i64 %8, !insn.addr !109

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 10, 9, 12, 11, 8, 7, 6, 5, 4, 3, 2, 1, 0, 13 }
  uselistorder label %dec_label_pc_16ec, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1734:
  %rax.0.reg2mem = alloca i64, !insn.addr !110
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !110
  %storemerge2.reg2mem = alloca i64, !insn.addr !110
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !111
  %1 = icmp ne i64 %arg2, 0, !insn.addr !112
  %2 = icmp eq i1 %1, false, !insn.addr !113
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !113
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !113
  br i1 %2, label %dec_label_pc_1821, label %dec_label_pc_17b4, !insn.addr !113

dec_label_pc_1765:                                ; preds = %dec_label_pc_17e7
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !114
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !115
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !116
  %6 = trunc i32 %4 to i8, !insn.addr !117
  %7 = inttoptr i64 %5 to i8*, !insn.addr !117
  store i8 %6, i8* %7, align 1, !insn.addr !117
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !118
  %9 = icmp ult i64 %8, %arg2, !insn.addr !112
  %10 = icmp eq i1 %9, false, !insn.addr !113
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !113
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !113
  br i1 %10, label %dec_label_pc_1821, label %dec_label_pc_17b4, !insn.addr !113

dec_label_pc_17b4:                                ; preds = %dec_label_pc_1734, %dec_label_pc_1765
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !119
  %12 = load i16*, i16** %11, align 8, !insn.addr !120
  %13 = ptrtoint i16* %12 to i64, !insn.addr !120
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !121
  %15 = add i64 %14, %arg3, !insn.addr !122
  %16 = inttoptr i64 %15 to i8*, !insn.addr !123
  %17 = load i8, i8* %16, align 1, !insn.addr !123
  %18 = sext i8 %17 to i64, !insn.addr !124
  %19 = mul i64 %18, 2, !insn.addr !125
  %20 = add i64 %19, %13, !insn.addr !126
  %21 = inttoptr i64 %20 to i16*, !insn.addr !127
  %22 = load i16, i16* %21, align 2, !insn.addr !127
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !128
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !129
  br i1 %24, label %dec_label_pc_1821, label %dec_label_pc_17e7, !insn.addr !129

dec_label_pc_17e7:                                ; preds = %dec_label_pc_17b4
  %25 = call i16** @__ctype_b_loc(), !insn.addr !130
  %26 = load i16*, i16** %25, align 8, !insn.addr !131
  %27 = ptrtoint i16* %26 to i64, !insn.addr !131
  %28 = or i64 %14, 1, !insn.addr !132
  %29 = add i64 %28, %arg3, !insn.addr !133
  %30 = inttoptr i64 %29 to i8*, !insn.addr !134
  %31 = load i8, i8* %30, align 1, !insn.addr !134
  %32 = sext i8 %31 to i64, !insn.addr !135
  %33 = mul i64 %32, 2, !insn.addr !136
  %34 = add i64 %33, %27, !insn.addr !137
  %35 = inttoptr i64 %34 to i16*, !insn.addr !138
  %36 = load i16, i16* %35, align 2, !insn.addr !138
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !139
  %39 = icmp eq i1 %38, false, !insn.addr !140
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !140
  br i1 %39, label %dec_label_pc_1765, label %dec_label_pc_1821, !insn.addr !140

dec_label_pc_1821:                                ; preds = %dec_label_pc_1765, %dec_label_pc_17b4, %dec_label_pc_17e7, %dec_label_pc_1734
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !141
  %41 = icmp eq i64 %0, %40, !insn.addr !141
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !142
  br i1 %41, label %dec_label_pc_1839, label %dec_label_pc_1834, !insn.addr !142

dec_label_pc_1834:                                ; preds = %dec_label_pc_1821
  call void @__stack_chk_fail(), !insn.addr !143
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !143
  br label %dec_label_pc_1839, !insn.addr !143

dec_label_pc_1839:                                ; preds = %dec_label_pc_1834, %dec_label_pc_1821
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !144

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1821, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_17b4, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_183b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !145
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !145
  %storemerge2.reg2mem = alloca i64, !insn.addr !145
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !146
  %3 = icmp ne i64 %arg2, 0, !insn.addr !147
  %4 = icmp eq i1 %3, false, !insn.addr !148
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !148
  br i1 %4, label %dec_label_pc_1903, label %dec_label_pc_18bf.lr.ph, !insn.addr !148

dec_label_pc_18bf.lr.ph:                          ; preds = %dec_label_pc_183b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_18bf

dec_label_pc_186c:                                ; preds = %dec_label_pc_18df
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3054, i64 0, i64 0)), !insn.addr !149
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !150
  %8 = inttoptr i64 %7 to i8*, !insn.addr !151
  store i8 %5, i8* %8, align 1, !insn.addr !151
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !152
  %10 = icmp ult i64 %9, %arg2, !insn.addr !147
  %11 = icmp eq i1 %10, false, !insn.addr !148
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !148
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !148
  br i1 %11, label %dec_label_pc_1903, label %dec_label_pc_18bf, !insn.addr !148

dec_label_pc_18bf:                                ; preds = %dec_label_pc_18bf.lr.ph, %dec_label_pc_186c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !153
  %13 = add i64 %12, %arg3, !insn.addr !154
  %14 = inttoptr i64 %13 to i32*, !insn.addr !155
  %15 = load i32, i32* %14, align 4, !insn.addr !155
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !156
  %17 = icmp eq i32 %16, 0, !insn.addr !157
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !158
  br i1 %17, label %dec_label_pc_1903, label %dec_label_pc_18df, !insn.addr !158

dec_label_pc_18df:                                ; preds = %dec_label_pc_18bf
  %18 = or i64 %12, 4, !insn.addr !159
  %19 = add i64 %18, %arg3, !insn.addr !160
  %20 = inttoptr i64 %19 to i32*, !insn.addr !161
  %21 = load i32, i32* %20, align 4, !insn.addr !161
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !162
  %23 = icmp eq i32 %22, 0, !insn.addr !163
  %24 = icmp eq i1 %23, false, !insn.addr !164
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !164
  br i1 %24, label %dec_label_pc_186c, label %dec_label_pc_1903, !insn.addr !164

dec_label_pc_1903:                                ; preds = %dec_label_pc_186c, %dec_label_pc_18bf, %dec_label_pc_18df, %dec_label_pc_183b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !165
  %26 = icmp eq i64 %2, %25, !insn.addr !165
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !166
  br i1 %26, label %dec_label_pc_191b, label %dec_label_pc_1916, !insn.addr !166

dec_label_pc_1916:                                ; preds = %dec_label_pc_1903
  call void @__stack_chk_fail(), !insn.addr !167
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !167
  br label %dec_label_pc_191b, !insn.addr !167

dec_label_pc_191b:                                ; preds = %dec_label_pc_1916, %dec_label_pc_1903
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !168

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1903, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_18bf, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_191d:
  ret i64 1, !insn.addr !169

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_192c:
  ret i64 0, !insn.addr !170
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_193b:
  %0 = call i32 @rand(), !insn.addr !171
  %1 = srem i32 %0, 2, !insn.addr !172
  %2 = zext i32 %1 to i64, !insn.addr !173
  ret i64 %2, !insn.addr !174
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_195d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1968:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1973:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_197e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1989:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1994:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_199f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_19aa:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_19b5:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_19c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_19cb:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !185
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_19d6:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !186
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_19e1:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !187
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_19ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !188
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_19f7:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !189
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_1a02:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !190
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_1a0d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !191
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_1a18:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !192
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_bad() local_unnamed_addr {
dec_label_pc_1a23:
  %rax.0.reg2mem = alloca i64, !insn.addr !193
  %stack_var_-80.036.reg2mem = alloca i64, !insn.addr !193
  %stack_var_-80.0.ph.reg2mem = alloca i64, !insn.addr !193
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !194
  %1 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !195
  %2 = icmp eq i32 %1, -1, !insn.addr !196
  store i64 0, i64* %stack_var_-80.036.reg2mem, !insn.addr !197
  br i1 %2, label %dec_label_pc_1b6d, label %dec_label_pc_1a75, !insn.addr !197

dec_label_pc_1a75:                                ; preds = %dec_label_pc_1a23
  %3 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !198
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !199
  %4 = call i16 @htons(i16 27015), !insn.addr !200
  %5 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !201
  %6 = call i32 @bind(i32 %1, %sockaddr* nonnull %5, i32 16), !insn.addr !201
  %7 = icmp eq i32 %6, -1, !insn.addr !202
  br i1 %7, label %dec_label_pc_1b5d.thread7, label %dec_label_pc_1ac5, !insn.addr !203

dec_label_pc_1ac5:                                ; preds = %dec_label_pc_1a75
  %8 = call i32 @listen(i32 %1, i32 5), !insn.addr !204
  %9 = icmp eq i32 %8, -1, !insn.addr !205
  br i1 %9, label %dec_label_pc_1b5d.thread7, label %dec_label_pc_1ad9, !insn.addr !206

dec_label_pc_1ad9:                                ; preds = %dec_label_pc_1ac5
  %10 = call i32 @accept(i32 %1, %sockaddr* null, i32* null), !insn.addr !207
  %11 = icmp eq i32 %10, -1, !insn.addr !208
  br i1 %11, label %dec_label_pc_1b5d.thread7, label %dec_label_pc_1af6, !insn.addr !209

dec_label_pc_1af6:                                ; preds = %dec_label_pc_1ad9
  %12 = call i32 @recv(i32 %10, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !210
  %13 = add i32 %12, 1
  %14 = icmp ult i32 %13, 2
  store i64 0, i64* %stack_var_-80.0.ph.reg2mem, !insn.addr !211
  br i1 %14, label %dec_label_pc_1b63, label %dec_label_pc_1b1d, !insn.addr !211

dec_label_pc_1b1d:                                ; preds = %dec_label_pc_1af6
  %15 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !212
  %16 = sext i32 %12 to i64, !insn.addr !213
  %17 = add i64 %15, -48, !insn.addr !214
  %18 = add i64 %17, %16, !insn.addr !214
  %19 = inttoptr i64 %18 to i8*, !insn.addr !214
  store i8 0, i8* %19, align 1, !insn.addr !214
  %20 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !215
  %21 = call i32 @strtoul(i8* nonnull %20, i8** null, i32 0), !insn.addr !215
  %22 = sext i32 %21 to i64, !insn.addr !215
  store i64 %22, i64* %stack_var_-80.0.ph.reg2mem, !insn.addr !216
  br label %dec_label_pc_1b63, !insn.addr !216

dec_label_pc_1b5d.thread7:                        ; preds = %dec_label_pc_1ad9, %dec_label_pc_1ac5, %dec_label_pc_1a75
  %23 = call i32 @close(i32 %1), !insn.addr !217
  store i64 0, i64* %stack_var_-80.036.reg2mem
  br label %dec_label_pc_1b6d

dec_label_pc_1b63:                                ; preds = %dec_label_pc_1b1d, %dec_label_pc_1af6
  %stack_var_-80.0.ph.reload = load i64, i64* %stack_var_-80.0.ph.reg2mem
  %24 = call i32 @close(i32 %1), !insn.addr !217
  %25 = call i32 @close(i32 %10), !insn.addr !218
  store i64 %stack_var_-80.0.ph.reload, i64* %stack_var_-80.036.reg2mem, !insn.addr !218
  br label %dec_label_pc_1b6d, !insn.addr !218

dec_label_pc_1b6d:                                ; preds = %dec_label_pc_1a23, %dec_label_pc_1b5d.thread7, %dec_label_pc_1b63
  %stack_var_-80.036.reload = load i64, i64* %stack_var_-80.036.reg2mem
  store i32 1, i32* @global_var_5030, align 4, !insn.addr !219
  %26 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_badSink(i64 %stack_var_-80.036.reload), !insn.addr !220
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !221
  %28 = icmp eq i64 %0, %27, !insn.addr !221
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !222
  br i1 %28, label %dec_label_pc_1b98, label %dec_label_pc_1b93, !insn.addr !222

dec_label_pc_1b93:                                ; preds = %dec_label_pc_1b6d
  call void @__stack_chk_fail(), !insn.addr !223
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !223
  br label %dec_label_pc_1b98, !insn.addr !223

dec_label_pc_1b98:                                ; preds = %dec_label_pc_1b93, %dec_label_pc_1b6d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !224

; uselistorder directives
  uselistorder i32 %12, { 1, 0 }
  uselistorder i32 %1, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i64* %stack_var_-80.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-80.036.reg2mem, { 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_1b6d, { 2, 1, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1b9a:
  %rax.0.reg2mem = alloca i64, !insn.addr !225
  %stack_var_-80.036.reg2mem = alloca i64, !insn.addr !225
  %stack_var_-80.0.ph.reg2mem = alloca i64, !insn.addr !225
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !226
  %1 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !227
  %2 = icmp eq i32 %1, -1, !insn.addr !228
  store i64 0, i64* %stack_var_-80.036.reg2mem, !insn.addr !229
  br i1 %2, label %dec_label_pc_1ce4, label %dec_label_pc_1bec, !insn.addr !229

dec_label_pc_1bec:                                ; preds = %dec_label_pc_1b9a
  %3 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !230
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !231
  %4 = call i16 @htons(i16 27015), !insn.addr !232
  %5 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !233
  %6 = call i32 @bind(i32 %1, %sockaddr* nonnull %5, i32 16), !insn.addr !233
  %7 = icmp eq i32 %6, -1, !insn.addr !234
  br i1 %7, label %dec_label_pc_1cd4.thread7, label %dec_label_pc_1c3c, !insn.addr !235

dec_label_pc_1c3c:                                ; preds = %dec_label_pc_1bec
  %8 = call i32 @listen(i32 %1, i32 5), !insn.addr !236
  %9 = icmp eq i32 %8, -1, !insn.addr !237
  br i1 %9, label %dec_label_pc_1cd4.thread7, label %dec_label_pc_1c50, !insn.addr !238

dec_label_pc_1c50:                                ; preds = %dec_label_pc_1c3c
  %10 = call i32 @accept(i32 %1, %sockaddr* null, i32* null), !insn.addr !239
  %11 = icmp eq i32 %10, -1, !insn.addr !240
  br i1 %11, label %dec_label_pc_1cd4.thread7, label %dec_label_pc_1c6d, !insn.addr !241

dec_label_pc_1c6d:                                ; preds = %dec_label_pc_1c50
  %12 = call i32 @recv(i32 %10, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !242
  %13 = add i32 %12, 1
  %14 = icmp ult i32 %13, 2
  store i64 0, i64* %stack_var_-80.0.ph.reg2mem, !insn.addr !243
  br i1 %14, label %dec_label_pc_1cda, label %dec_label_pc_1c94, !insn.addr !243

dec_label_pc_1c94:                                ; preds = %dec_label_pc_1c6d
  %15 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !244
  %16 = sext i32 %12 to i64, !insn.addr !245
  %17 = add i64 %15, -48, !insn.addr !246
  %18 = add i64 %17, %16, !insn.addr !246
  %19 = inttoptr i64 %18 to i8*, !insn.addr !246
  store i8 0, i8* %19, align 1, !insn.addr !246
  %20 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !247
  %21 = call i32 @strtoul(i8* nonnull %20, i8** null, i32 0), !insn.addr !247
  %22 = sext i32 %21 to i64, !insn.addr !247
  store i64 %22, i64* %stack_var_-80.0.ph.reg2mem, !insn.addr !248
  br label %dec_label_pc_1cda, !insn.addr !248

dec_label_pc_1cd4.thread7:                        ; preds = %dec_label_pc_1c50, %dec_label_pc_1c3c, %dec_label_pc_1bec
  %23 = call i32 @close(i32 %1), !insn.addr !249
  store i64 0, i64* %stack_var_-80.036.reg2mem
  br label %dec_label_pc_1ce4

dec_label_pc_1cda:                                ; preds = %dec_label_pc_1c94, %dec_label_pc_1c6d
  %stack_var_-80.0.ph.reload = load i64, i64* %stack_var_-80.0.ph.reg2mem
  %24 = call i32 @close(i32 %1), !insn.addr !249
  %25 = call i32 @close(i32 %10), !insn.addr !250
  store i64 %stack_var_-80.0.ph.reload, i64* %stack_var_-80.036.reg2mem, !insn.addr !250
  br label %dec_label_pc_1ce4, !insn.addr !250

dec_label_pc_1ce4:                                ; preds = %dec_label_pc_1b9a, %dec_label_pc_1cd4.thread7, %dec_label_pc_1cda
  %stack_var_-80.036.reload = load i64, i64* %stack_var_-80.036.reg2mem
  store i32 0, i32* @global_var_5034, align 4, !insn.addr !251
  %26 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_goodB2G1Sink(i64 %stack_var_-80.036.reload), !insn.addr !252
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !253
  %28 = icmp eq i64 %0, %27, !insn.addr !253
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !254
  br i1 %28, label %dec_label_pc_1d0f, label %dec_label_pc_1d0a, !insn.addr !254

dec_label_pc_1d0a:                                ; preds = %dec_label_pc_1ce4
  call void @__stack_chk_fail(), !insn.addr !255
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !255
  br label %dec_label_pc_1d0f, !insn.addr !255

dec_label_pc_1d0f:                                ; preds = %dec_label_pc_1d0a, %dec_label_pc_1ce4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !256

; uselistorder directives
  uselistorder i32 %12, { 1, 0 }
  uselistorder i32 %1, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i64* %stack_var_-80.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-80.036.reg2mem, { 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_1ce4, { 2, 1, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1d11:
  %rax.0.reg2mem = alloca i64, !insn.addr !257
  %stack_var_-80.036.reg2mem = alloca i64, !insn.addr !257
  %stack_var_-80.0.ph.reg2mem = alloca i64, !insn.addr !257
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !258
  %1 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !259
  %2 = icmp eq i32 %1, -1, !insn.addr !260
  store i64 0, i64* %stack_var_-80.036.reg2mem, !insn.addr !261
  br i1 %2, label %dec_label_pc_1e5b, label %dec_label_pc_1d63, !insn.addr !261

dec_label_pc_1d63:                                ; preds = %dec_label_pc_1d11
  %3 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !262
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !263
  %4 = call i16 @htons(i16 27015), !insn.addr !264
  %5 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !265
  %6 = call i32 @bind(i32 %1, %sockaddr* nonnull %5, i32 16), !insn.addr !265
  %7 = icmp eq i32 %6, -1, !insn.addr !266
  br i1 %7, label %dec_label_pc_1e4b.thread7, label %dec_label_pc_1db3, !insn.addr !267

dec_label_pc_1db3:                                ; preds = %dec_label_pc_1d63
  %8 = call i32 @listen(i32 %1, i32 5), !insn.addr !268
  %9 = icmp eq i32 %8, -1, !insn.addr !269
  br i1 %9, label %dec_label_pc_1e4b.thread7, label %dec_label_pc_1dc7, !insn.addr !270

dec_label_pc_1dc7:                                ; preds = %dec_label_pc_1db3
  %10 = call i32 @accept(i32 %1, %sockaddr* null, i32* null), !insn.addr !271
  %11 = icmp eq i32 %10, -1, !insn.addr !272
  br i1 %11, label %dec_label_pc_1e4b.thread7, label %dec_label_pc_1de4, !insn.addr !273

dec_label_pc_1de4:                                ; preds = %dec_label_pc_1dc7
  %12 = call i32 @recv(i32 %10, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !274
  %13 = add i32 %12, 1
  %14 = icmp ult i32 %13, 2
  store i64 0, i64* %stack_var_-80.0.ph.reg2mem, !insn.addr !275
  br i1 %14, label %dec_label_pc_1e51, label %dec_label_pc_1e0b, !insn.addr !275

dec_label_pc_1e0b:                                ; preds = %dec_label_pc_1de4
  %15 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !276
  %16 = sext i32 %12 to i64, !insn.addr !277
  %17 = add i64 %15, -48, !insn.addr !278
  %18 = add i64 %17, %16, !insn.addr !278
  %19 = inttoptr i64 %18 to i8*, !insn.addr !278
  store i8 0, i8* %19, align 1, !insn.addr !278
  %20 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !279
  %21 = call i32 @strtoul(i8* nonnull %20, i8** null, i32 0), !insn.addr !279
  %22 = sext i32 %21 to i64, !insn.addr !279
  store i64 %22, i64* %stack_var_-80.0.ph.reg2mem, !insn.addr !280
  br label %dec_label_pc_1e51, !insn.addr !280

dec_label_pc_1e4b.thread7:                        ; preds = %dec_label_pc_1dc7, %dec_label_pc_1db3, %dec_label_pc_1d63
  %23 = call i32 @close(i32 %1), !insn.addr !281
  store i64 0, i64* %stack_var_-80.036.reg2mem
  br label %dec_label_pc_1e5b

dec_label_pc_1e51:                                ; preds = %dec_label_pc_1e0b, %dec_label_pc_1de4
  %stack_var_-80.0.ph.reload = load i64, i64* %stack_var_-80.0.ph.reg2mem
  %24 = call i32 @close(i32 %1), !insn.addr !281
  %25 = call i32 @close(i32 %10), !insn.addr !282
  store i64 %stack_var_-80.0.ph.reload, i64* %stack_var_-80.036.reg2mem, !insn.addr !282
  br label %dec_label_pc_1e5b, !insn.addr !282

dec_label_pc_1e5b:                                ; preds = %dec_label_pc_1d11, %dec_label_pc_1e4b.thread7, %dec_label_pc_1e51
  %stack_var_-80.036.reload = load i64, i64* %stack_var_-80.036.reg2mem
  store i32 1, i32* @global_var_5038, align 4, !insn.addr !283
  %26 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_goodB2G2Sink(i64 %stack_var_-80.036.reload), !insn.addr !284
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !285
  %28 = icmp eq i64 %0, %27, !insn.addr !285
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !286
  br i1 %28, label %dec_label_pc_1e86, label %dec_label_pc_1e81, !insn.addr !286

dec_label_pc_1e81:                                ; preds = %dec_label_pc_1e5b
  call void @__stack_chk_fail(), !insn.addr !287
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !287
  br label %dec_label_pc_1e86, !insn.addr !287

dec_label_pc_1e86:                                ; preds = %dec_label_pc_1e81, %dec_label_pc_1e5b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !288

; uselistorder directives
  uselistorder i32 %12, { 1, 0 }
  uselistorder i32 %1, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i64* %stack_var_-80.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-80.036.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32 (i32)* @close, { 8, 7, 0, 6, 5, 1, 4, 3, 2, 9 }
  uselistorder i32 (i8*, i8**, i32)* @strtoul, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32*)* @accept, { 1, 2, 0, 3 }
  uselistorder i32 (i32, i32)* @listen, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @bind, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32, i32)* @socket, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder label %dec_label_pc_1e5b, { 2, 1, 0 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_1e88:
  store i32 1, i32* inttoptr (i64 20540 to i32*), align 4, !insn.addr !289
  %0 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_goodG2BSink(i64 20), !insn.addr !290
  ret i64 %0, !insn.addr !291
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_good() local_unnamed_addr {
dec_label_pc_1ebd:
  %0 = call i64 @goodB2G1(), !insn.addr !292
  %1 = call i64 @goodB2G2(), !insn.addr !293
  %2 = call i64 @goodG2B(), !insn.addr !294
  ret i64 %2, !insn.addr !295
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1ee6:
  %0 = call i32 @time(i32* null), !insn.addr !296
  call void @srand(i32 %0), !insn.addr !297
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3074 to i64)), !insn.addr !298
  %2 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_good(), !insn.addr !299
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3086 to i64)), !insn.addr !300
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_3096 to i64)), !insn.addr !301
  %5 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_bad(), !insn.addr !302
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30a7 to i64)), !insn.addr !303
  ret i64 0, !insn.addr !304
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_badSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1f61:
  %rax.0.reg2mem = alloca i64, !insn.addr !305
  %0 = load i32, i32* @global_var_5030, align 4, !insn.addr !306
  %1 = icmp eq i32 %0, 0, !insn.addr !307
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !308
  br i1 %1, label %dec_label_pc_1fdc, label %dec_label_pc_1f7b, !insn.addr !308

dec_label_pc_1f7b:                                ; preds = %dec_label_pc_1f61
  %2 = icmp ult i64 %arg1, 6
  br i1 %2, label %dec_label_pc_1fcd, label %dec_label_pc_1f82, !insn.addr !309

dec_label_pc_1f82:                                ; preds = %dec_label_pc_1f7b
  %3 = trunc i64 %arg1 to i32, !insn.addr !310
  %4 = call i64* @malloc(i32 %3), !insn.addr !310
  %5 = icmp eq i64* %4, null, !insn.addr !311
  %6 = icmp eq i1 %5, false, !insn.addr !312
  br i1 %6, label %dec_label_pc_1fa3, label %dec_label_pc_1f99, !insn.addr !312

dec_label_pc_1f99:                                ; preds = %dec_label_pc_1f82
  call void @exit(i32 -1), !insn.addr !313
  unreachable, !insn.addr !313

dec_label_pc_1fa3:                                ; preds = %dec_label_pc_1f82
  %7 = ptrtoint i64* %4 to i64, !insn.addr !310
  %8 = bitcast i64* %4 to i32*, !insn.addr !314
  store i32 1819043176, i32* %8, align 4, !insn.addr !314
  %9 = add i64 %7, 4, !insn.addr !315
  %10 = inttoptr i64 %9 to i16*, !insn.addr !315
  store i16 111, i16* %10, align 2, !insn.addr !315
  %11 = call i64 @printLine(i64 %7), !insn.addr !316
  call void @free(i64* %4), !insn.addr !317
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !318
  br label %dec_label_pc_1fdc, !insn.addr !318

dec_label_pc_1fcd:                                ; preds = %dec_label_pc_1f7b
  %12 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_30b8 to i64)), !insn.addr !319
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !319
  br label %dec_label_pc_1fdc, !insn.addr !319

dec_label_pc_1fdc:                                ; preds = %dec_label_pc_1fcd, %dec_label_pc_1fa3, %dec_label_pc_1f61
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !320

; uselistorder directives
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i32* @global_var_5030, { 1, 0 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_goodB2G1Sink(i64 %arg1) local_unnamed_addr {
dec_label_pc_1fdf:
  %rax.0.reg2mem = alloca i64, !insn.addr !321
  %0 = load i32, i32* @global_var_5034, align 4, !insn.addr !322
  %1 = icmp eq i32 %0, 0, !insn.addr !323
  br i1 %1, label %dec_label_pc_200a, label %dec_label_pc_1ff9, !insn.addr !324

dec_label_pc_1ff9:                                ; preds = %dec_label_pc_1fdf
  %2 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30eb to i64)), !insn.addr !325
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !326
  br label %dec_label_pc_2072, !insn.addr !326

dec_label_pc_200a:                                ; preds = %dec_label_pc_1fdf
  %arg1.off = add i64 %arg1, -6
  %3 = icmp ult i64 %arg1.off, 94
  br i1 %3, label %dec_label_pc_2018, label %dec_label_pc_2063, !insn.addr !327

dec_label_pc_2018:                                ; preds = %dec_label_pc_200a
  %4 = trunc i64 %arg1 to i32, !insn.addr !328
  %5 = call i64* @malloc(i32 %4), !insn.addr !328
  %6 = icmp eq i64* %5, null, !insn.addr !329
  %7 = icmp eq i1 %6, false, !insn.addr !330
  br i1 %7, label %dec_label_pc_2039, label %dec_label_pc_202f, !insn.addr !330

dec_label_pc_202f:                                ; preds = %dec_label_pc_2018
  call void @exit(i32 -1), !insn.addr !331
  unreachable, !insn.addr !331

dec_label_pc_2039:                                ; preds = %dec_label_pc_2018
  %8 = ptrtoint i64* %5 to i64, !insn.addr !328
  %9 = bitcast i64* %5 to i32*, !insn.addr !332
  store i32 1819043176, i32* %9, align 4, !insn.addr !332
  %10 = add i64 %8, 4, !insn.addr !333
  %11 = inttoptr i64 %10 to i16*, !insn.addr !333
  store i16 111, i16* %11, align 2, !insn.addr !333
  %12 = call i64 @printLine(i64 %8), !insn.addr !334
  call void @free(i64* %5), !insn.addr !335
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !336
  br label %dec_label_pc_2072, !insn.addr !336

dec_label_pc_2063:                                ; preds = %dec_label_pc_200a
  %13 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_3100 to i64)), !insn.addr !337
  store i64 %13, i64* %rax.0.reg2mem, !insn.addr !337
  br label %dec_label_pc_2072, !insn.addr !337

dec_label_pc_2072:                                ; preds = %dec_label_pc_2063, %dec_label_pc_2039, %dec_label_pc_1ff9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !338

; uselistorder directives
  uselistorder i64* %5, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 3, 1 }
  uselistorder i32* @global_var_5034, { 1, 0 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_goodB2G2Sink(i64 %arg1) local_unnamed_addr {
dec_label_pc_2075:
  %rax.0.reg2mem = alloca i64, !insn.addr !339
  %0 = load i32, i32* @global_var_5038, align 4, !insn.addr !340
  %1 = icmp eq i32 %0, 0, !insn.addr !341
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !342
  br i1 %1, label %dec_label_pc_20f7, label %dec_label_pc_208f, !insn.addr !342

dec_label_pc_208f:                                ; preds = %dec_label_pc_2075
  %arg1.off = add i64 %arg1, -6
  %2 = icmp ult i64 %arg1.off, 94
  br i1 %2, label %dec_label_pc_209d, label %dec_label_pc_20e8, !insn.addr !343

dec_label_pc_209d:                                ; preds = %dec_label_pc_208f
  %3 = trunc i64 %arg1 to i32, !insn.addr !344
  %4 = call i64* @malloc(i32 %3), !insn.addr !344
  %5 = icmp eq i64* %4, null, !insn.addr !345
  %6 = icmp eq i1 %5, false, !insn.addr !346
  br i1 %6, label %dec_label_pc_20be, label %dec_label_pc_20b4, !insn.addr !346

dec_label_pc_20b4:                                ; preds = %dec_label_pc_209d
  call void @exit(i32 -1), !insn.addr !347
  unreachable, !insn.addr !347

dec_label_pc_20be:                                ; preds = %dec_label_pc_209d
  %7 = ptrtoint i64* %4 to i64, !insn.addr !344
  %8 = bitcast i64* %4 to i32*, !insn.addr !348
  store i32 1819043176, i32* %8, align 4, !insn.addr !348
  %9 = add i64 %7, 4, !insn.addr !349
  %10 = inttoptr i64 %9 to i16*, !insn.addr !349
  store i16 111, i16* %10, align 2, !insn.addr !349
  %11 = call i64 @printLine(i64 %7), !insn.addr !350
  call void @free(i64* %4), !insn.addr !351
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !352
  br label %dec_label_pc_20f7, !insn.addr !352

dec_label_pc_20e8:                                ; preds = %dec_label_pc_208f
  %12 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_3100 to i64)), !insn.addr !353
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !353
  br label %dec_label_pc_20f7, !insn.addr !353

dec_label_pc_20f7:                                ; preds = %dec_label_pc_20e8, %dec_label_pc_20be, %dec_label_pc_2075
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !354

; uselistorder directives
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder i32* @global_var_5038, { 1, 0 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_22_goodG2BSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_20fa:
  %rax.0.reg2mem = alloca i64, !insn.addr !355
  %0 = load i32, i32* @global_var_503c, align 4, !insn.addr !356
  %1 = icmp eq i32 %0, 0, !insn.addr !357
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !358
  br i1 %1, label %dec_label_pc_2175, label %dec_label_pc_2114, !insn.addr !358

dec_label_pc_2114:                                ; preds = %dec_label_pc_20fa
  %2 = icmp ult i64 %arg1, 6
  br i1 %2, label %dec_label_pc_2166, label %dec_label_pc_211b, !insn.addr !359

dec_label_pc_211b:                                ; preds = %dec_label_pc_2114
  %3 = trunc i64 %arg1 to i32, !insn.addr !360
  %4 = call i64* @malloc(i32 %3), !insn.addr !360
  %5 = icmp eq i64* %4, null, !insn.addr !361
  %6 = icmp eq i1 %5, false, !insn.addr !362
  br i1 %6, label %dec_label_pc_213c, label %dec_label_pc_2132, !insn.addr !362

dec_label_pc_2132:                                ; preds = %dec_label_pc_211b
  call void @exit(i32 -1), !insn.addr !363
  unreachable, !insn.addr !363

dec_label_pc_213c:                                ; preds = %dec_label_pc_211b
  %7 = ptrtoint i64* %4 to i64, !insn.addr !360
  %8 = bitcast i64* %4 to i32*, !insn.addr !364
  store i32 1819043176, i32* %8, align 4, !insn.addr !364
  %9 = add i64 %7, 4, !insn.addr !365
  %10 = inttoptr i64 %9 to i16*, !insn.addr !365
  store i16 111, i16* %10, align 2, !insn.addr !365
  %11 = call i64 @printLine(i64 %7), !insn.addr !366
  call void @free(i64* %4), !insn.addr !367
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !368
  br label %dec_label_pc_2175, !insn.addr !368

dec_label_pc_2166:                                ; preds = %dec_label_pc_2114
  %12 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_30b8 to i64)), !insn.addr !369
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !369
  br label %dec_label_pc_2175, !insn.addr !369

dec_label_pc_2175:                                ; preds = %dec_label_pc_2166, %dec_label_pc_213c, %dec_label_pc_20fa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !370

; uselistorder directives
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder void (i64*)* @free, { 3, 2, 1, 0, 4 }
  uselistorder i64 (i64)* @printLine, { 8, 7, 6, 5, 4, 3, 2, 1, 0, 12, 11, 10, 9 }
  uselistorder i64 4, { 1, 2, 3, 4, 0, 5 }
  uselistorder void (i32)* @exit, { 3, 2, 1, 0, 4 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 0, 8, 9, 1, 10 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 1, 2, 22, 3, 5, 6, 4, 7, 9, 10, 8, 11, 13, 14, 12, 23, 30, 31, 16, 15, 27, 17, 18, 28, 32, 33, 19, 29, 34, 35, 36, 37, 38, 39, 20, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 24, 25, 55, 56, 57, 26, 21, 58, 54 }
  uselistorder i32 0, { 13, 14, 15, 17, 0, 1, 2, 16, 3, 4, 5, 6, 7, 8, 18, 19, 9, 10, 11, 12 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2178:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !371

; uselistorder directives
  uselistorder i32 1, { 22, 24, 25, 26, 27, 66, 67, 48, 51, 58, 57, 56, 30, 29, 28, 49, 52, 61, 60, 59, 33, 32, 31, 68, 50, 53, 64, 63, 62, 36, 35, 34, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 39, 38, 37, 23, 54, 42, 41, 40, 43, 3, 1, 55, 44, 0, 45, 46, 2, 65, 47 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare i32 @accept(i32, %sockaddr*, i32*) local_unnamed_addr

declare i32 @strtoul(i8*, i8**, i32) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

declare i16** @__ctype_b_loc() local_unnamed_addr

declare i32 @socket(i32, i32, i32) local_unnamed_addr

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
!6 = !{i64 4516}
!7 = !{i64 4532}
!8 = !{i64 4548}
!9 = !{i64 4564}
!10 = !{i64 4580}
!11 = !{i64 4596}
!12 = !{i64 4612}
!13 = !{i64 4628}
!14 = !{i64 4644}
!15 = !{i64 4660}
!16 = !{i64 4676}
!17 = !{i64 4692}
!18 = !{i64 4708}
!19 = !{i64 4724}
!20 = !{i64 4740}
!21 = !{i64 4756}
!22 = !{i64 4772}
!23 = !{i64 4788}
!24 = !{i64 4804}
!25 = !{i64 4820}
!26 = !{i64 4836}
!27 = !{i64 4852}
!28 = !{i64 4868}
!29 = !{i64 4884}
!30 = !{i64 4927}
!31 = !{i64 4933}
!32 = !{i64 4984}
!33 = !{i64 5048}
!34 = !{i64 5060}
!35 = !{i64 5067}
!36 = !{i64 5070}
!37 = !{i64 5081}
!38 = !{i64 5083}
!39 = !{i64 5090}
!40 = !{i64 5095}
!41 = !{i64 5100}
!42 = !{i64 5108}
!43 = !{i64 5112}
!44 = !{i64 5124}
!45 = !{i64 5129}
!46 = !{i64 5145}
!47 = !{i64 5150}
!48 = !{i64 5159}
!49 = !{i64 5166}
!50 = !{i64 5167}
!51 = !{i64 5183}
!52 = !{i64 5188}
!53 = !{i64 5212}
!54 = !{i64 5219}
!55 = !{i64 5238}
!56 = !{i64 5255}
!57 = !{i64 5262}
!58 = !{i64 5302}
!59 = !{i64 5309}
!60 = !{i64 5322}
!61 = !{i64 5327}
!62 = !{i64 5331}
!63 = !{i64 5336}
!64 = !{i64 5341}
!65 = !{i64 5361}
!66 = !{i64 5368}
!67 = !{i64 5407}
!68 = !{i64 5414}
!69 = !{i64 5453}
!70 = !{i64 5460}
!71 = !{i64 5499}
!72 = !{i64 5506}
!73 = !{i64 5521}
!74 = !{i64 5528}
!75 = !{i64 5545}
!76 = !{i64 5552}
!77 = !{i64 5553}
!78 = !{i64 5568}
!79 = !{i64 5586}
!80 = !{i64 5618}
!81 = !{i64 5628}
!82 = !{i64 5637}
!83 = !{i64 5639}
!84 = !{i64 5645}
!85 = !{i64 5658}
!86 = !{i64 5681}
!87 = !{i64 5688}
!88 = !{i64 5703}
!89 = !{i64 5710}
!90 = !{i64 5727}
!91 = !{i64 5734}
!92 = !{i64 5747}
!93 = !{i64 5756}
!94 = !{i64 5776}
!95 = !{i64 5783}
!96 = !{i64 5804}
!97 = !{i64 5813}
!98 = !{i64 5830}
!99 = !{i64 5837}
!100 = !{i64 5838}
!101 = !{i64 5916}
!102 = !{i64 5920}
!103 = !{i64 5876}
!104 = !{i64 5879}
!105 = !{i64 5885}
!106 = !{i64 5902}
!107 = !{i64 5907}
!108 = !{i64 5932}
!109 = !{i64 5939}
!110 = !{i64 5940}
!111 = !{i64 5964}
!112 = !{i64 6062}
!113 = !{i64 6066}
!114 = !{i64 6030}
!115 = !{i64 6035}
!116 = !{i64 6046}
!117 = !{i64 6051}
!118 = !{i64 6053}
!119 = !{i64 6068}
!120 = !{i64 6073}
!121 = !{i64 6080}
!122 = !{i64 6088}
!123 = !{i64 6091}
!124 = !{i64 6094}
!125 = !{i64 6098}
!126 = !{i64 6101}
!127 = !{i64 6104}
!128 = !{i64 6115}
!129 = !{i64 6117}
!130 = !{i64 6119}
!131 = !{i64 6124}
!132 = !{i64 6134}
!133 = !{i64 6142}
!134 = !{i64 6145}
!135 = !{i64 6148}
!136 = !{i64 6152}
!137 = !{i64 6155}
!138 = !{i64 6158}
!139 = !{i64 6169}
!140 = !{i64 6171}
!141 = !{i64 6185}
!142 = !{i64 6194}
!143 = !{i64 6196}
!144 = !{i64 6202}
!145 = !{i64 6203}
!146 = !{i64 6227}
!147 = !{i64 6329}
!148 = !{i64 6333}
!149 = !{i64 6297}
!150 = !{i64 6313}
!151 = !{i64 6318}
!152 = !{i64 6320}
!153 = !{i64 6339}
!154 = !{i64 6351}
!155 = !{i64 6354}
!156 = !{i64 6358}
!157 = !{i64 6363}
!158 = !{i64 6365}
!159 = !{i64 6375}
!160 = !{i64 6383}
!161 = !{i64 6386}
!162 = !{i64 6390}
!163 = !{i64 6395}
!164 = !{i64 6397}
!165 = !{i64 6411}
!166 = !{i64 6420}
!167 = !{i64 6422}
!168 = !{i64 6428}
!169 = !{i64 6443}
!170 = !{i64 6458}
!171 = !{i64 6467}
!172 = !{i64 6487}
!173 = !{i64 6489}
!174 = !{i64 6492}
!175 = !{i64 6503}
!176 = !{i64 6514}
!177 = !{i64 6525}
!178 = !{i64 6536}
!179 = !{i64 6547}
!180 = !{i64 6558}
!181 = !{i64 6569}
!182 = !{i64 6580}
!183 = !{i64 6591}
!184 = !{i64 6602}
!185 = !{i64 6613}
!186 = !{i64 6624}
!187 = !{i64 6635}
!188 = !{i64 6646}
!189 = !{i64 6657}
!190 = !{i64 6668}
!191 = !{i64 6679}
!192 = !{i64 6690}
!193 = !{i64 6691}
!194 = !{i64 6703}
!195 = !{i64 6755}
!196 = !{i64 6763}
!197 = !{i64 6767}
!198 = !{i64 6790}
!199 = !{i64 6795}
!200 = !{i64 6813}
!201 = !{i64 6839}
!202 = !{i64 6844}
!203 = !{i64 6847}
!204 = !{i64 6863}
!205 = !{i64 6868}
!206 = !{i64 6871}
!207 = !{i64 6888}
!208 = !{i64 6896}
!209 = !{i64 6900}
!210 = !{i64 6921}
!211 = !{i64 6933}
!212 = !{i64 6696}
!213 = !{i64 6944}
!214 = !{i64 6946}
!215 = !{i64 6968}
!216 = !{i64 6977}
!217 = !{i64 7000}
!218 = !{i64 7016}
!219 = !{i64 7021}
!220 = !{i64 7038}
!221 = !{i64 7048}
!222 = !{i64 7057}
!223 = !{i64 7059}
!224 = !{i64 7065}
!225 = !{i64 7066}
!226 = !{i64 7078}
!227 = !{i64 7130}
!228 = !{i64 7138}
!229 = !{i64 7142}
!230 = !{i64 7165}
!231 = !{i64 7170}
!232 = !{i64 7188}
!233 = !{i64 7214}
!234 = !{i64 7219}
!235 = !{i64 7222}
!236 = !{i64 7238}
!237 = !{i64 7243}
!238 = !{i64 7246}
!239 = !{i64 7263}
!240 = !{i64 7271}
!241 = !{i64 7275}
!242 = !{i64 7296}
!243 = !{i64 7308}
!244 = !{i64 7071}
!245 = !{i64 7319}
!246 = !{i64 7321}
!247 = !{i64 7343}
!248 = !{i64 7352}
!249 = !{i64 7375}
!250 = !{i64 7391}
!251 = !{i64 7396}
!252 = !{i64 7413}
!253 = !{i64 7423}
!254 = !{i64 7432}
!255 = !{i64 7434}
!256 = !{i64 7440}
!257 = !{i64 7441}
!258 = !{i64 7453}
!259 = !{i64 7505}
!260 = !{i64 7513}
!261 = !{i64 7517}
!262 = !{i64 7540}
!263 = !{i64 7545}
!264 = !{i64 7563}
!265 = !{i64 7589}
!266 = !{i64 7594}
!267 = !{i64 7597}
!268 = !{i64 7613}
!269 = !{i64 7618}
!270 = !{i64 7621}
!271 = !{i64 7638}
!272 = !{i64 7646}
!273 = !{i64 7650}
!274 = !{i64 7671}
!275 = !{i64 7683}
!276 = !{i64 7446}
!277 = !{i64 7694}
!278 = !{i64 7696}
!279 = !{i64 7718}
!280 = !{i64 7727}
!281 = !{i64 7750}
!282 = !{i64 7766}
!283 = !{i64 7771}
!284 = !{i64 7788}
!285 = !{i64 7798}
!286 = !{i64 7807}
!287 = !{i64 7809}
!288 = !{i64 7815}
!289 = !{i64 7844}
!290 = !{i64 7861}
!291 = !{i64 7868}
!292 = !{i64 7882}
!293 = !{i64 7892}
!294 = !{i64 7902}
!295 = !{i64 7909}
!296 = !{i64 7934}
!297 = !{i64 7941}
!298 = !{i64 7956}
!299 = !{i64 7966}
!300 = !{i64 7981}
!301 = !{i64 7996}
!302 = !{i64 8006}
!303 = !{i64 8021}
!304 = !{i64 8032}
!305 = !{i64 8033}
!306 = !{i64 8049}
!307 = !{i64 8055}
!308 = !{i64 8057}
!309 = !{i64 8064}
!310 = !{i64 8073}
!311 = !{i64 8082}
!312 = !{i64 8087}
!313 = !{i64 8094}
!314 = !{i64 8103}
!315 = !{i64 8109}
!316 = !{i64 8122}
!317 = !{i64 8134}
!318 = !{i64 8139}
!319 = !{i64 8151}
!320 = !{i64 8158}
!321 = !{i64 8159}
!322 = !{i64 8175}
!323 = !{i64 8181}
!324 = !{i64 8183}
!325 = !{i64 8195}
!326 = !{i64 8200}
!327 = !{i64 8207}
!328 = !{i64 8223}
!329 = !{i64 8232}
!330 = !{i64 8237}
!331 = !{i64 8244}
!332 = !{i64 8253}
!333 = !{i64 8259}
!334 = !{i64 8272}
!335 = !{i64 8284}
!336 = !{i64 8289}
!337 = !{i64 8301}
!338 = !{i64 8308}
!339 = !{i64 8309}
!340 = !{i64 8325}
!341 = !{i64 8331}
!342 = !{i64 8333}
!343 = !{i64 8340}
!344 = !{i64 8356}
!345 = !{i64 8365}
!346 = !{i64 8370}
!347 = !{i64 8377}
!348 = !{i64 8386}
!349 = !{i64 8392}
!350 = !{i64 8405}
!351 = !{i64 8417}
!352 = !{i64 8422}
!353 = !{i64 8434}
!354 = !{i64 8441}
!355 = !{i64 8442}
!356 = !{i64 8458}
!357 = !{i64 8464}
!358 = !{i64 8466}
!359 = !{i64 8473}
!360 = !{i64 8482}
!361 = !{i64 8491}
!362 = !{i64 8496}
!363 = !{i64 8503}
!364 = !{i64 8512}
!365 = !{i64 8518}
!366 = !{i64 8531}
!367 = !{i64 8543}
!368 = !{i64 8548}
!369 = !{i64 8560}
!370 = !{i64 8567}
!371 = !{i64 8580}
