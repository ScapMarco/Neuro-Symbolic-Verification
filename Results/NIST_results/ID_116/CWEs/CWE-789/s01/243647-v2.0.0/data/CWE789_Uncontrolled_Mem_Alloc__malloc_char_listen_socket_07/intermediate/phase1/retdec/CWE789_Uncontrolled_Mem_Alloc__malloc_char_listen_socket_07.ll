source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%sockaddr = type { i64, [14 x i8] }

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
@global_var_3078 = constant [51 x i8] c"Input is less than the length of the source string\00"
@global_var_30ab = constant [21 x i8] c"Benign, fixed string\00"
@global_var_30c0 = constant [64 x i8] c"Input is less than the length of the source string or too large\00"
@global_var_3100 = constant [18 x i8] c"Calling good()...\00"
@global_var_3112 = constant [16 x i8] c"Finished good()\00"
@global_var_3122 = constant [17 x i8] c"Calling bad()...\00"
@global_var_3133 = constant [15 x i8] c"Finished bad()\00"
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
  %3 = call i32 @__libc_start_main(i64 8518, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !30
  %4 = call i64 @__asm_hlt(), !insn.addr !31
  unreachable, !insn.addr !31
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1350:
  ret i64 ptrtoint (i64* @global_var_5020 to i64), !insn.addr !32
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1380:
  ret i64 0, !insn.addr !33
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5020 to i8*), align 8, !insn.addr !34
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
  store i8 1, i8* bitcast (i64* @global_var_5020 to i8*), align 8, !insn.addr !41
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
  uselistorder i32 (i8*, ...)* @printf, { 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 13 }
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

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_07_bad() local_unnamed_addr {
dec_label_pc_1a23:
  %rax.0.reg2mem = alloca i64, !insn.addr !193
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !193
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !193
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !194
  %1 = load i32, i32* inttoptr (i64 20504 to i32*), align 8, !insn.addr !195
  %2 = icmp eq i32 %1, 5, !insn.addr !196
  %3 = icmp eq i1 %2, false, !insn.addr !197
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !197
  br i1 %3, label %dec_label_pc_1b7c, label %dec_label_pc_1a55, !insn.addr !197

dec_label_pc_1a55:                                ; preds = %dec_label_pc_1a23
  %4 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !198
  %5 = icmp eq i32 %4, -1, !insn.addr !199
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !200
  br i1 %5, label %dec_label_pc_1b7c, label %dec_label_pc_1a84, !insn.addr !200

dec_label_pc_1a84:                                ; preds = %dec_label_pc_1a55
  %6 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !201
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !202
  %7 = call i16 @htons(i16 27015), !insn.addr !203
  %8 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !204
  %9 = call i32 @bind(i32 %4, %sockaddr* nonnull %8, i32 16), !insn.addr !204
  %10 = icmp eq i32 %9, -1, !insn.addr !205
  br i1 %10, label %dec_label_pc_1b6c.thread7, label %dec_label_pc_1ad4, !insn.addr !206

dec_label_pc_1ad4:                                ; preds = %dec_label_pc_1a84
  %11 = call i32 @listen(i32 %4, i32 5), !insn.addr !207
  %12 = icmp eq i32 %11, -1, !insn.addr !208
  br i1 %12, label %dec_label_pc_1b6c.thread7, label %dec_label_pc_1ae8, !insn.addr !209

dec_label_pc_1ae8:                                ; preds = %dec_label_pc_1ad4
  %13 = call i32 @accept(i32 %4, %sockaddr* null, i32* null), !insn.addr !210
  %14 = icmp eq i32 %13, -1, !insn.addr !211
  br i1 %14, label %dec_label_pc_1b6c.thread7, label %dec_label_pc_1b05, !insn.addr !212

dec_label_pc_1b05:                                ; preds = %dec_label_pc_1ae8
  %15 = call i32 @recv(i32 %13, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !213
  %16 = add i32 %15, 1
  %17 = icmp ult i32 %16, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !214
  br i1 %17, label %dec_label_pc_1b72, label %dec_label_pc_1b2c, !insn.addr !214

dec_label_pc_1b2c:                                ; preds = %dec_label_pc_1b05
  %18 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !215
  %19 = sext i32 %15 to i64, !insn.addr !216
  %20 = add i64 %18, -48, !insn.addr !217
  %21 = add i64 %20, %19, !insn.addr !217
  %22 = inttoptr i64 %21 to i8*, !insn.addr !217
  store i8 0, i8* %22, align 1, !insn.addr !217
  %23 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !218
  %24 = call i32 @strtoul(i8* nonnull %23, i8** null, i32 0), !insn.addr !218
  store i32 %24, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !219
  br label %dec_label_pc_1b72, !insn.addr !219

dec_label_pc_1b6c.thread7:                        ; preds = %dec_label_pc_1ae8, %dec_label_pc_1ad4, %dec_label_pc_1a84
  %25 = call i32 @close(i32 %4), !insn.addr !220
  store i32 0, i32* %stack_var_-88.1.reg2mem
  br label %dec_label_pc_1b7c

dec_label_pc_1b72:                                ; preds = %dec_label_pc_1b2c, %dec_label_pc_1b05
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %26 = call i32 @close(i32 %4), !insn.addr !220
  %27 = call i32 @close(i32 %13), !insn.addr !221
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !221
  br label %dec_label_pc_1b7c, !insn.addr !221

dec_label_pc_1b7c:                                ; preds = %dec_label_pc_1a55, %dec_label_pc_1b6c.thread7, %dec_label_pc_1b72, %dec_label_pc_1a23
  %28 = load i32, i32* @global_var_5018, align 4, !insn.addr !222
  %29 = icmp eq i32 %28, 5, !insn.addr !223
  %30 = icmp eq i1 %29, false, !insn.addr !224
  br i1 %30, label %dec_label_pc_1be8, label %dec_label_pc_1b87, !insn.addr !224

dec_label_pc_1b87:                                ; preds = %dec_label_pc_1b7c
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %31 = icmp ult i32 %stack_var_-88.1.reload, 6
  br i1 %31, label %dec_label_pc_1bd9, label %dec_label_pc_1b8e, !insn.addr !225

dec_label_pc_1b8e:                                ; preds = %dec_label_pc_1b87
  %32 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !226
  %33 = icmp eq i64* %32, null, !insn.addr !227
  %34 = icmp eq i1 %33, false, !insn.addr !228
  br i1 %34, label %dec_label_pc_1baf, label %dec_label_pc_1ba5, !insn.addr !228

dec_label_pc_1ba5:                                ; preds = %dec_label_pc_1b8e
  call void @exit(i32 -1), !insn.addr !229
  unreachable, !insn.addr !229

dec_label_pc_1baf:                                ; preds = %dec_label_pc_1b8e
  %35 = ptrtoint i64* %32 to i64, !insn.addr !226
  %36 = bitcast i64* %32 to i32*, !insn.addr !230
  store i32 1819043176, i32* %36, align 4, !insn.addr !230
  %37 = add i64 %35, 4, !insn.addr !231
  %38 = inttoptr i64 %37 to i16*, !insn.addr !231
  store i16 111, i16* %38, align 2, !insn.addr !231
  %39 = call i64 @printLine(i64 %35), !insn.addr !232
  call void @free(i64* %32), !insn.addr !233
  br label %dec_label_pc_1be8, !insn.addr !234

dec_label_pc_1bd9:                                ; preds = %dec_label_pc_1b87
  %40 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3078 to i64)), !insn.addr !235
  br label %dec_label_pc_1be8, !insn.addr !235

dec_label_pc_1be8:                                ; preds = %dec_label_pc_1bd9, %dec_label_pc_1baf, %dec_label_pc_1b7c
  %41 = call i64 @__readfsqword(i64 40), !insn.addr !236
  %42 = icmp eq i64 %0, %41, !insn.addr !236
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !237
  br i1 %42, label %dec_label_pc_1bfd, label %dec_label_pc_1bf8, !insn.addr !237

dec_label_pc_1bf8:                                ; preds = %dec_label_pc_1be8
  call void @__stack_chk_fail(), !insn.addr !238
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !238
  br label %dec_label_pc_1bfd, !insn.addr !238

dec_label_pc_1bfd:                                ; preds = %dec_label_pc_1bf8, %dec_label_pc_1be8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !239

; uselistorder directives
  uselistorder i64* %32, { 0, 1, 3, 2 }
  uselistorder i32 %15, { 1, 0 }
  uselistorder i32 %4, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 3, 2, 1, 4 }
  uselistorder label %dec_label_pc_1b7c, { 2, 1, 0, 3 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1bff:
  %rax.0.reg2mem = alloca i64, !insn.addr !240
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !240
  %.reg2mem = alloca i32, !insn.addr !240
  %stack_var_-88.1.ph.reg2mem = alloca i32, !insn.addr !240
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !240
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !241
  %1 = load i32, i32* @global_var_5018, align 4
  %2 = icmp eq i32 %1, 5, !insn.addr !242
  %3 = icmp eq i1 %2, false, !insn.addr !243
  store i32 %1, i32* %.reg2mem, !insn.addr !243
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !243
  br i1 %3, label %dec_label_pc_1d58, label %dec_label_pc_1c31, !insn.addr !243

dec_label_pc_1c31:                                ; preds = %dec_label_pc_1bff
  %4 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !244
  %5 = icmp eq i32 %4, -1, !insn.addr !245
  store i32 0, i32* %stack_var_-88.1.ph.reg2mem, !insn.addr !246
  br i1 %5, label %dec_label_pc_1d58thread-pre-split, label %dec_label_pc_1c60, !insn.addr !246

dec_label_pc_1c60:                                ; preds = %dec_label_pc_1c31
  %6 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !247
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !248
  %7 = call i16 @htons(i16 27015), !insn.addr !249
  %8 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !250
  %9 = call i32 @bind(i32 %4, %sockaddr* nonnull %8, i32 16), !insn.addr !250
  %10 = icmp eq i32 %9, -1, !insn.addr !251
  br i1 %10, label %dec_label_pc_1d48.thread9, label %dec_label_pc_1cb0, !insn.addr !252

dec_label_pc_1cb0:                                ; preds = %dec_label_pc_1c60
  %11 = call i32 @listen(i32 %4, i32 5), !insn.addr !253
  %12 = icmp eq i32 %11, -1, !insn.addr !254
  br i1 %12, label %dec_label_pc_1d48.thread9, label %dec_label_pc_1cc4, !insn.addr !255

dec_label_pc_1cc4:                                ; preds = %dec_label_pc_1cb0
  %13 = call i32 @accept(i32 %4, %sockaddr* null, i32* null), !insn.addr !256
  %14 = icmp eq i32 %13, -1, !insn.addr !257
  br i1 %14, label %dec_label_pc_1d48.thread9, label %dec_label_pc_1ce1, !insn.addr !258

dec_label_pc_1ce1:                                ; preds = %dec_label_pc_1cc4
  %15 = call i32 @recv(i32 %13, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !259
  %16 = add i32 %15, 1
  %17 = icmp ult i32 %16, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !260
  br i1 %17, label %dec_label_pc_1d4e, label %dec_label_pc_1d08, !insn.addr !260

dec_label_pc_1d08:                                ; preds = %dec_label_pc_1ce1
  %18 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !261
  %19 = sext i32 %15 to i64, !insn.addr !262
  %20 = add i64 %18, -48, !insn.addr !263
  %21 = add i64 %20, %19, !insn.addr !263
  %22 = inttoptr i64 %21 to i8*, !insn.addr !263
  store i8 0, i8* %22, align 1, !insn.addr !263
  %23 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !264
  %24 = call i32 @strtoul(i8* nonnull %23, i8** null, i32 0), !insn.addr !264
  store i32 %24, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !265
  br label %dec_label_pc_1d4e, !insn.addr !265

dec_label_pc_1d48.thread9:                        ; preds = %dec_label_pc_1cc4, %dec_label_pc_1cb0, %dec_label_pc_1c60
  %25 = call i32 @close(i32 %4), !insn.addr !266
  store i32 0, i32* %stack_var_-88.1.ph.reg2mem
  br label %dec_label_pc_1d58thread-pre-split

dec_label_pc_1d4e:                                ; preds = %dec_label_pc_1d08, %dec_label_pc_1ce1
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %26 = call i32 @close(i32 %4), !insn.addr !266
  %27 = call i32 @close(i32 %13), !insn.addr !267
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.ph.reg2mem, !insn.addr !267
  br label %dec_label_pc_1d58thread-pre-split, !insn.addr !267

dec_label_pc_1d58thread-pre-split:                ; preds = %dec_label_pc_1c31, %dec_label_pc_1d4e, %dec_label_pc_1d48.thread9
  %stack_var_-88.1.ph.reload = load i32, i32* %stack_var_-88.1.ph.reg2mem
  %.pr = load i32, i32* @global_var_5018, align 4
  store i32 %.pr, i32* %.reg2mem
  store i32 %stack_var_-88.1.ph.reload, i32* %stack_var_-88.1.reg2mem
  br label %dec_label_pc_1d58

dec_label_pc_1d58:                                ; preds = %dec_label_pc_1d58thread-pre-split, %dec_label_pc_1bff
  %.reload = load i32, i32* %.reg2mem, !insn.addr !268
  %28 = icmp eq i32 %.reload, 5, !insn.addr !269
  br i1 %28, label %dec_label_pc_1d74, label %dec_label_pc_1d63, !insn.addr !270

dec_label_pc_1d63:                                ; preds = %dec_label_pc_1d58
  %29 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30ab to i64)), !insn.addr !271
  br label %dec_label_pc_1ddc, !insn.addr !272

dec_label_pc_1d74:                                ; preds = %dec_label_pc_1d58
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %stack_var_-88.1.off = add i32 %stack_var_-88.1.reload, -6
  %30 = icmp ult i32 %stack_var_-88.1.off, 94
  br i1 %30, label %dec_label_pc_1d82, label %dec_label_pc_1dcd, !insn.addr !273

dec_label_pc_1d82:                                ; preds = %dec_label_pc_1d74
  %31 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !274
  %32 = icmp eq i64* %31, null, !insn.addr !275
  %33 = icmp eq i1 %32, false, !insn.addr !276
  br i1 %33, label %dec_label_pc_1da3, label %dec_label_pc_1d99, !insn.addr !276

dec_label_pc_1d99:                                ; preds = %dec_label_pc_1d82
  call void @exit(i32 -1), !insn.addr !277
  unreachable, !insn.addr !277

dec_label_pc_1da3:                                ; preds = %dec_label_pc_1d82
  %34 = ptrtoint i64* %31 to i64, !insn.addr !274
  %35 = bitcast i64* %31 to i32*, !insn.addr !278
  store i32 1819043176, i32* %35, align 4, !insn.addr !278
  %36 = add i64 %34, 4, !insn.addr !279
  %37 = inttoptr i64 %36 to i16*, !insn.addr !279
  store i16 111, i16* %37, align 2, !insn.addr !279
  %38 = call i64 @printLine(i64 %34), !insn.addr !280
  call void @free(i64* %31), !insn.addr !281
  br label %dec_label_pc_1ddc, !insn.addr !282

dec_label_pc_1dcd:                                ; preds = %dec_label_pc_1d74
  %39 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_30c0 to i64)), !insn.addr !283
  br label %dec_label_pc_1ddc, !insn.addr !283

dec_label_pc_1ddc:                                ; preds = %dec_label_pc_1dcd, %dec_label_pc_1da3, %dec_label_pc_1d63
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !284
  %41 = icmp eq i64 %0, %40, !insn.addr !284
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !285
  br i1 %41, label %dec_label_pc_1df1, label %dec_label_pc_1dec, !insn.addr !285

dec_label_pc_1dec:                                ; preds = %dec_label_pc_1ddc
  call void @__stack_chk_fail(), !insn.addr !286
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !286
  br label %dec_label_pc_1df1, !insn.addr !286

dec_label_pc_1df1:                                ; preds = %dec_label_pc_1dec, %dec_label_pc_1ddc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !287

; uselistorder directives
  uselistorder i64* %31, { 0, 1, 3, 2 }
  uselistorder i32 %15, { 1, 0 }
  uselistorder i32 %4, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.1.ph.reg2mem, { 0, 2, 3, 1 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1d58thread-pre-split, { 1, 2, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1df3:
  %rax.0.reg2mem = alloca i64, !insn.addr !288
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !288
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !288
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !289
  %1 = load i32, i32* @global_var_5018, align 4, !insn.addr !290
  %2 = icmp eq i32 %1, 5, !insn.addr !291
  %3 = icmp eq i1 %2, false, !insn.addr !292
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !292
  br i1 %3, label %dec_label_pc_1f4c, label %dec_label_pc_1e25, !insn.addr !292

dec_label_pc_1e25:                                ; preds = %dec_label_pc_1df3
  %4 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !293
  %5 = icmp eq i32 %4, -1, !insn.addr !294
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !295
  br i1 %5, label %dec_label_pc_1f4c, label %dec_label_pc_1e54, !insn.addr !295

dec_label_pc_1e54:                                ; preds = %dec_label_pc_1e25
  %6 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !296
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !297
  %7 = call i16 @htons(i16 27015), !insn.addr !298
  %8 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !299
  %9 = call i32 @bind(i32 %4, %sockaddr* nonnull %8, i32 16), !insn.addr !299
  %10 = icmp eq i32 %9, -1, !insn.addr !300
  br i1 %10, label %dec_label_pc_1f3c.thread9, label %dec_label_pc_1ea4, !insn.addr !301

dec_label_pc_1ea4:                                ; preds = %dec_label_pc_1e54
  %11 = call i32 @listen(i32 %4, i32 5), !insn.addr !302
  %12 = icmp eq i32 %11, -1, !insn.addr !303
  br i1 %12, label %dec_label_pc_1f3c.thread9, label %dec_label_pc_1eb8, !insn.addr !304

dec_label_pc_1eb8:                                ; preds = %dec_label_pc_1ea4
  %13 = call i32 @accept(i32 %4, %sockaddr* null, i32* null), !insn.addr !305
  %14 = icmp eq i32 %13, -1, !insn.addr !306
  br i1 %14, label %dec_label_pc_1f3c.thread9, label %dec_label_pc_1ed5, !insn.addr !307

dec_label_pc_1ed5:                                ; preds = %dec_label_pc_1eb8
  %15 = call i32 @recv(i32 %13, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !308
  %16 = add i32 %15, 1
  %17 = icmp ult i32 %16, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !309
  br i1 %17, label %dec_label_pc_1f42, label %dec_label_pc_1efc, !insn.addr !309

dec_label_pc_1efc:                                ; preds = %dec_label_pc_1ed5
  %18 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !310
  %19 = sext i32 %15 to i64, !insn.addr !311
  %20 = add i64 %18, -48, !insn.addr !312
  %21 = add i64 %20, %19, !insn.addr !312
  %22 = inttoptr i64 %21 to i8*, !insn.addr !312
  store i8 0, i8* %22, align 1, !insn.addr !312
  %23 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !313
  %24 = call i32 @strtoul(i8* nonnull %23, i8** null, i32 0), !insn.addr !313
  store i32 %24, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !314
  br label %dec_label_pc_1f42, !insn.addr !314

dec_label_pc_1f3c.thread9:                        ; preds = %dec_label_pc_1eb8, %dec_label_pc_1ea4, %dec_label_pc_1e54
  %25 = call i32 @close(i32 %4), !insn.addr !315
  store i32 0, i32* %stack_var_-88.1.reg2mem
  br label %dec_label_pc_1f4c

dec_label_pc_1f42:                                ; preds = %dec_label_pc_1efc, %dec_label_pc_1ed5
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %26 = call i32 @close(i32 %4), !insn.addr !315
  %27 = call i32 @close(i32 %13), !insn.addr !316
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !316
  br label %dec_label_pc_1f4c, !insn.addr !316

dec_label_pc_1f4c:                                ; preds = %dec_label_pc_1e25, %dec_label_pc_1f3c.thread9, %dec_label_pc_1f42, %dec_label_pc_1df3
  %28 = load i32, i32* @global_var_5018, align 4, !insn.addr !317
  %29 = icmp eq i32 %28, 5, !insn.addr !318
  %30 = icmp eq i1 %29, false, !insn.addr !319
  br i1 %30, label %dec_label_pc_1fbf, label %dec_label_pc_1f57, !insn.addr !319

dec_label_pc_1f57:                                ; preds = %dec_label_pc_1f4c
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %stack_var_-88.1.off = add i32 %stack_var_-88.1.reload, -6
  %31 = icmp ult i32 %stack_var_-88.1.off, 94
  br i1 %31, label %dec_label_pc_1f65, label %dec_label_pc_1fb0, !insn.addr !320

dec_label_pc_1f65:                                ; preds = %dec_label_pc_1f57
  %32 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !321
  %33 = icmp eq i64* %32, null, !insn.addr !322
  %34 = icmp eq i1 %33, false, !insn.addr !323
  br i1 %34, label %dec_label_pc_1f86, label %dec_label_pc_1f7c, !insn.addr !323

dec_label_pc_1f7c:                                ; preds = %dec_label_pc_1f65
  call void @exit(i32 -1), !insn.addr !324
  unreachable, !insn.addr !324

dec_label_pc_1f86:                                ; preds = %dec_label_pc_1f65
  %35 = ptrtoint i64* %32 to i64, !insn.addr !321
  %36 = bitcast i64* %32 to i32*, !insn.addr !325
  store i32 1819043176, i32* %36, align 4, !insn.addr !325
  %37 = add i64 %35, 4, !insn.addr !326
  %38 = inttoptr i64 %37 to i16*, !insn.addr !326
  store i16 111, i16* %38, align 2, !insn.addr !326
  %39 = call i64 @printLine(i64 %35), !insn.addr !327
  call void @free(i64* %32), !insn.addr !328
  br label %dec_label_pc_1fbf, !insn.addr !329

dec_label_pc_1fb0:                                ; preds = %dec_label_pc_1f57
  %40 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_30c0 to i64)), !insn.addr !330
  br label %dec_label_pc_1fbf, !insn.addr !330

dec_label_pc_1fbf:                                ; preds = %dec_label_pc_1fb0, %dec_label_pc_1f86, %dec_label_pc_1f4c
  %41 = call i64 @__readfsqword(i64 40), !insn.addr !331
  %42 = icmp eq i64 %0, %41, !insn.addr !331
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !332
  br i1 %42, label %dec_label_pc_1fd4, label %dec_label_pc_1fcf, !insn.addr !332

dec_label_pc_1fcf:                                ; preds = %dec_label_pc_1fbf
  call void @__stack_chk_fail(), !insn.addr !333
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !333
  br label %dec_label_pc_1fd4, !insn.addr !333

dec_label_pc_1fd4:                                ; preds = %dec_label_pc_1fcf, %dec_label_pc_1fbf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !334

; uselistorder directives
  uselistorder i64* %32, { 0, 1, 3, 2 }
  uselistorder i32 %15, { 1, 0 }
  uselistorder i32 %4, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 3, 2, 1, 4 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 1, 5, 6 }
  uselistorder i32 (i32)* @close, { 8, 7, 0, 6, 5, 1, 4, 3, 2, 9 }
  uselistorder i32 (i8*, i8**, i32)* @strtoul, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32*)* @accept, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @bind, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder i32 0, { 1, 12, 3, 13, 14, 0, 2, 6, 15, 7, 16, 17, 5, 4, 9, 18, 11, 19, 20, 8, 10, 21, 22 }
  uselistorder label %dec_label_pc_1f4c, { 2, 1, 0, 3 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_1fd6:
  %rax.0.reg2mem = alloca i64, !insn.addr !335
  %0 = load i32, i32* @global_var_5018, align 4, !insn.addr !336
  %1 = icmp eq i32 %0, 5, !insn.addr !337
  br i1 %1, label %dec_label_pc_2020, label %dec_label_pc_200e, !insn.addr !338

dec_label_pc_200e:                                ; preds = %dec_label_pc_1fd6
  %2 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30ab to i64)), !insn.addr !339
  %.pre = load i32, i32* @global_var_5018, align 4
  %3 = zext i32 %.pre to i64, !insn.addr !340
  %4 = icmp eq i32 %.pre, 5, !insn.addr !341
  %5 = icmp eq i1 %4, false, !insn.addr !342
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !342
  br i1 %5, label %dec_label_pc_207a, label %dec_label_pc_206b, !insn.addr !342

dec_label_pc_2020:                                ; preds = %dec_label_pc_1fd6
  %6 = call i64* @malloc(i32 20), !insn.addr !343
  %7 = icmp eq i64* %6, null, !insn.addr !344
  %8 = icmp eq i1 %7, false, !insn.addr !345
  br i1 %8, label %dec_label_pc_2041, label %dec_label_pc_2037, !insn.addr !345

dec_label_pc_2037:                                ; preds = %dec_label_pc_2020
  call void @exit(i32 -1), !insn.addr !346
  unreachable, !insn.addr !346

dec_label_pc_2041:                                ; preds = %dec_label_pc_2020
  %9 = ptrtoint i64* %6 to i64, !insn.addr !343
  %10 = bitcast i64* %6 to i32*, !insn.addr !347
  store i32 1819043176, i32* %10, align 4, !insn.addr !347
  %11 = add i64 %9, 4, !insn.addr !348
  %12 = inttoptr i64 %11 to i16*, !insn.addr !348
  store i16 111, i16* %12, align 2, !insn.addr !348
  %13 = call i64 @printLine(i64 %9), !insn.addr !349
  call void @free(i64* %6), !insn.addr !350
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !351
  br label %dec_label_pc_207a, !insn.addr !351

dec_label_pc_206b:                                ; preds = %dec_label_pc_200e
  %14 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3078 to i64)), !insn.addr !352
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !352
  br label %dec_label_pc_207a, !insn.addr !352

dec_label_pc_207a:                                ; preds = %dec_label_pc_206b, %dec_label_pc_2041, %dec_label_pc_200e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !353

; uselistorder directives
  uselistorder i64* %6, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_207d:
  %rax.0.reg2mem = alloca i64, !insn.addr !354
  %0 = load i32, i32* @global_var_5018, align 4
  %1 = icmp eq i32 %0, 5, !insn.addr !355
  %2 = icmp eq i1 %1, false, !insn.addr !356
  %3 = zext i32 %0 to i64, !insn.addr !357
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !358
  br i1 %2, label %dec_label_pc_2110, label %dec_label_pc_20b6, !insn.addr !358

dec_label_pc_20b6:                                ; preds = %dec_label_pc_207d
  %4 = call i64* @malloc(i32 20), !insn.addr !359
  %5 = icmp eq i64* %4, null, !insn.addr !360
  %6 = icmp eq i1 %5, false, !insn.addr !361
  br i1 %6, label %dec_label_pc_20d7, label %dec_label_pc_20cd, !insn.addr !361

dec_label_pc_20cd:                                ; preds = %dec_label_pc_20b6
  call void @exit(i32 -1), !insn.addr !362
  unreachable, !insn.addr !362

dec_label_pc_20d7:                                ; preds = %dec_label_pc_20b6
  %7 = ptrtoint i64* %4 to i64, !insn.addr !359
  %8 = bitcast i64* %4 to i32*, !insn.addr !363
  store i32 1819043176, i32* %8, align 4, !insn.addr !363
  %9 = add i64 %7, 4, !insn.addr !364
  %10 = inttoptr i64 %9 to i16*, !insn.addr !364
  store i16 111, i16* %10, align 2, !insn.addr !364
  %11 = call i64 @printLine(i64 %7), !insn.addr !365
  call void @free(i64* %4), !insn.addr !366
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !367
  br label %dec_label_pc_2110, !insn.addr !367

dec_label_pc_2110:                                ; preds = %dec_label_pc_20d7, %dec_label_pc_207d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !368

; uselistorder directives
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder void (i64*)* @free, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 4, { 1, 2, 3, 4, 5, 0, 6 }
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 -1, { 0, 1, 6, 2, 3, 4, 5, 11, 7, 8, 9, 10, 16, 12, 13, 14, 15 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 20, { 1, 0 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0, 16, 17, 1, 18 }
  uselistorder i32 5, { 0, 1, 2, 3, 5, 4, 6, 8, 7, 9, 11, 10, 12 }
  uselistorder i32* @global_var_5018, { 7, 0, 6, 5, 4, 1, 3, 2 }
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_07_good() local_unnamed_addr {
dec_label_pc_2113:
  %0 = call i64 @goodB2G1(), !insn.addr !369
  %1 = call i64 @goodB2G2(), !insn.addr !370
  %2 = call i64 @goodG2B1(), !insn.addr !371
  %3 = call i64 @goodG2B2(), !insn.addr !372
  ret i64 %3, !insn.addr !373
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2146:
  %0 = call i32 @time(i32* null), !insn.addr !374
  call void @srand(i32 %0), !insn.addr !375
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3100 to i64)), !insn.addr !376
  %2 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_07_good(), !insn.addr !377
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3112 to i64)), !insn.addr !378
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_3122 to i64)), !insn.addr !379
  %5 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_listen_socket_07_bad(), !insn.addr !380
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3133 to i64)), !insn.addr !381
  ret i64 0, !insn.addr !382

; uselistorder directives
  uselistorder i64 0, { 10, 0, 1, 2, 11, 18, 19, 4, 3, 15, 5, 6, 16, 20, 21, 7, 17, 22, 23, 24, 25, 26, 27, 8, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 12, 13, 43, 44, 45, 14, 9, 46, 42 }
  uselistorder i64 (i64)* @printLine, { 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_21c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !383

; uselistorder directives
  uselistorder i32 1, { 22, 24, 25, 48, 51, 58, 57, 56, 28, 27, 26, 49, 52, 61, 60, 59, 33, 32, 31, 30, 29, 50, 53, 64, 63, 62, 36, 35, 34, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 39, 38, 37, 23, 54, 42, 41, 40, 43, 3, 1, 55, 44, 0, 45, 46, 2, 65, 47 }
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
!195 = !{i64 6726}
!196 = !{i64 6732}
!197 = !{i64 6735}
!198 = !{i64 6770}
!199 = !{i64 6778}
!200 = !{i64 6782}
!201 = !{i64 6805}
!202 = !{i64 6810}
!203 = !{i64 6828}
!204 = !{i64 6854}
!205 = !{i64 6859}
!206 = !{i64 6862}
!207 = !{i64 6878}
!208 = !{i64 6883}
!209 = !{i64 6886}
!210 = !{i64 6903}
!211 = !{i64 6911}
!212 = !{i64 6915}
!213 = !{i64 6936}
!214 = !{i64 6948}
!215 = !{i64 6696}
!216 = !{i64 6959}
!217 = !{i64 6961}
!218 = !{i64 6983}
!219 = !{i64 6992}
!220 = !{i64 7015}
!221 = !{i64 7031}
!222 = !{i64 7036}
!223 = !{i64 7042}
!224 = !{i64 7045}
!225 = !{i64 7052}
!226 = !{i64 7061}
!227 = !{i64 7070}
!228 = !{i64 7075}
!229 = !{i64 7082}
!230 = !{i64 7091}
!231 = !{i64 7097}
!232 = !{i64 7110}
!233 = !{i64 7122}
!234 = !{i64 7127}
!235 = !{i64 7139}
!236 = !{i64 7149}
!237 = !{i64 7158}
!238 = !{i64 7160}
!239 = !{i64 7166}
!240 = !{i64 7167}
!241 = !{i64 7179}
!242 = !{i64 7208}
!243 = !{i64 7211}
!244 = !{i64 7246}
!245 = !{i64 7254}
!246 = !{i64 7258}
!247 = !{i64 7281}
!248 = !{i64 7286}
!249 = !{i64 7304}
!250 = !{i64 7330}
!251 = !{i64 7335}
!252 = !{i64 7338}
!253 = !{i64 7354}
!254 = !{i64 7359}
!255 = !{i64 7362}
!256 = !{i64 7379}
!257 = !{i64 7387}
!258 = !{i64 7391}
!259 = !{i64 7412}
!260 = !{i64 7424}
!261 = !{i64 7172}
!262 = !{i64 7435}
!263 = !{i64 7437}
!264 = !{i64 7459}
!265 = !{i64 7468}
!266 = !{i64 7491}
!267 = !{i64 7507}
!268 = !{i64 7512}
!269 = !{i64 7518}
!270 = !{i64 7521}
!271 = !{i64 7533}
!272 = !{i64 7538}
!273 = !{i64 7545}
!274 = !{i64 7561}
!275 = !{i64 7570}
!276 = !{i64 7575}
!277 = !{i64 7582}
!278 = !{i64 7591}
!279 = !{i64 7597}
!280 = !{i64 7610}
!281 = !{i64 7622}
!282 = !{i64 7627}
!283 = !{i64 7639}
!284 = !{i64 7649}
!285 = !{i64 7658}
!286 = !{i64 7660}
!287 = !{i64 7666}
!288 = !{i64 7667}
!289 = !{i64 7679}
!290 = !{i64 7702}
!291 = !{i64 7708}
!292 = !{i64 7711}
!293 = !{i64 7746}
!294 = !{i64 7754}
!295 = !{i64 7758}
!296 = !{i64 7781}
!297 = !{i64 7786}
!298 = !{i64 7804}
!299 = !{i64 7830}
!300 = !{i64 7835}
!301 = !{i64 7838}
!302 = !{i64 7854}
!303 = !{i64 7859}
!304 = !{i64 7862}
!305 = !{i64 7879}
!306 = !{i64 7887}
!307 = !{i64 7891}
!308 = !{i64 7912}
!309 = !{i64 7924}
!310 = !{i64 7672}
!311 = !{i64 7935}
!312 = !{i64 7937}
!313 = !{i64 7959}
!314 = !{i64 7968}
!315 = !{i64 7991}
!316 = !{i64 8007}
!317 = !{i64 8012}
!318 = !{i64 8018}
!319 = !{i64 8021}
!320 = !{i64 8028}
!321 = !{i64 8044}
!322 = !{i64 8053}
!323 = !{i64 8058}
!324 = !{i64 8065}
!325 = !{i64 8074}
!326 = !{i64 8080}
!327 = !{i64 8093}
!328 = !{i64 8105}
!329 = !{i64 8110}
!330 = !{i64 8122}
!331 = !{i64 8132}
!332 = !{i64 8141}
!333 = !{i64 8143}
!334 = !{i64 8149}
!335 = !{i64 8150}
!336 = !{i64 8170}
!337 = !{i64 8176}
!338 = !{i64 8179}
!339 = !{i64 8191}
!340 = !{i64 8206}
!341 = !{i64 8212}
!342 = !{i64 8215}
!343 = !{i64 8231}
!344 = !{i64 8240}
!345 = !{i64 8245}
!346 = !{i64 8252}
!347 = !{i64 8261}
!348 = !{i64 8267}
!349 = !{i64 8280}
!350 = !{i64 8292}
!351 = !{i64 8297}
!352 = !{i64 8309}
!353 = !{i64 8316}
!354 = !{i64 8317}
!355 = !{i64 8343}
!356 = !{i64 8346}
!357 = !{i64 8356}
!358 = !{i64 8365}
!359 = !{i64 8381}
!360 = !{i64 8390}
!361 = !{i64 8395}
!362 = !{i64 8402}
!363 = !{i64 8411}
!364 = !{i64 8417}
!365 = !{i64 8430}
!366 = !{i64 8442}
!367 = !{i64 8447}
!368 = !{i64 8466}
!369 = !{i64 8480}
!370 = !{i64 8490}
!371 = !{i64 8500}
!372 = !{i64 8510}
!373 = !{i64 8517}
!374 = !{i64 8542}
!375 = !{i64 8549}
!376 = !{i64 8564}
!377 = !{i64 8574}
!378 = !{i64 8589}
!379 = !{i64 8604}
!380 = !{i64 8614}
!381 = !{i64 8629}
!382 = !{i64 8640}
!383 = !{i64 8656}
