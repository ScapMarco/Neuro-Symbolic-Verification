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
@global_var_3074 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_3089 = constant [3 x i8] c"%s\00"
@global_var_308c = constant [18 x i8] c"Calling good()...\00"
@global_var_309e = constant [16 x i8] c"Finished good()\00"
@global_var_30ae = constant [17 x i8] c"Calling bad()...\00"
@global_var_30bf = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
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

define void @function_1190(i64* %d) local_unnamed_addr {
dec_label_pc_1190:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_11a0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_11b0(i8* %s) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_11c0(i32 %wc) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_11d0(i8* %s) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_11e0() local_unnamed_addr {
dec_label_pc_11e0:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i16 @function_11f0(i16 %hostshort) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !12
  ret i16 %0, !insn.addr !12
}

define i8* @function_1200(i8* %s, i32 %c) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i8* @strchr(i8* %s, i32 %c), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i32 @function_1210(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1220(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_1230(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_1240(i32 %fd) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 @close(i32 %fd), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_1250(i32 %seed) local_unnamed_addr {
dec_label_pc_1250:
  call void @srand(i32 %seed), !insn.addr !18
  ret void, !insn.addr !18
}

define i32 @function_1260(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1270(i32* %timer) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 @time(i32* %timer), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1280(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_1290(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1290:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_12a0(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i32 @function_12b0(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_12b0:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i32 @function_12c0(i32 %fd, %sockaddr* %addr, i32* %addr_len) local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i32 @accept(i32 %fd, %sockaddr* %addr, i32* %addr_len), !insn.addr !25
  ret i32 %0, !insn.addr !25
}

define i32 @function_12d0() local_unnamed_addr {
dec_label_pc_12d0:
  %0 = call i32 @rand(), !insn.addr !26
  ret i32 %0, !insn.addr !26
}

define i16** @function_12e0() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !27
  ret i16** %0, !insn.addr !27
}

define i32 @function_12f0(i32 %domain, i32 %type, i32 %protocol) local_unnamed_addr {
dec_label_pc_12f0:
  %0 = call i32 @socket(i32 %domain, i32 %type, i32 %protocol), !insn.addr !28
  ret i32 %0, !insn.addr !28
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1300:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !29
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !29
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !29
  %3 = call i32 @__libc_start_main(i64 10322, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !29
  %4 = call i64 @__asm_hlt(), !insn.addr !30
  unreachable, !insn.addr !30
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1330:
  ret i64 ptrtoint (i64* @global_var_5018 to i64), !insn.addr !31
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1360:
  ret i64 0, !insn.addr !32
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_13a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !33
  %3 = icmp eq i8 %2, 0, !insn.addr !33
  %4 = icmp eq i1 %3, false, !insn.addr !34
  br i1 %4, label %dec_label_pc_13d8, label %dec_label_pc_13ad, !insn.addr !34

dec_label_pc_13ad:                                ; preds = %dec_label_pc_13a0
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !35
  %6 = icmp eq i64 %5, 0, !insn.addr !35
  br i1 %6, label %dec_label_pc_13c7, label %dec_label_pc_13bb, !insn.addr !36

dec_label_pc_13bb:                                ; preds = %dec_label_pc_13ad
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !37
  %8 = inttoptr i64 %7 to i64*, !insn.addr !38
  call void @__cxa_finalize(i64* %8), !insn.addr !38
  br label %dec_label_pc_13c7, !insn.addr !38

dec_label_pc_13c7:                                ; preds = %dec_label_pc_13bb, %dec_label_pc_13ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !39
  store i8 1, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !40
  ret i64 %9, !insn.addr !41

dec_label_pc_13d8:                                ; preds = %dec_label_pc_13a0
  ret i64 %1, !insn.addr !42
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_13e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !43
  ret i64 %0, !insn.addr !43
}

define i64 @printLine(i64* %arg1) local_unnamed_addr {
dec_label_pc_13e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %0 = icmp eq i64* %arg1, null, !insn.addr !45
  br i1 %0, label %dec_label_pc_140c, label %dec_label_pc_1400, !insn.addr !46

dec_label_pc_1400:                                ; preds = %dec_label_pc_13e9
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !47
  %2 = call i32 @puts(i8* %1), !insn.addr !47
  %3 = sext i32 %2 to i64, !insn.addr !47
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_140c, !insn.addr !47

dec_label_pc_140c:                                ; preds = %dec_label_pc_1400, %dec_label_pc_13e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_140f:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %0 = icmp eq i64 %arg1, 0, !insn.addr !50
  br i1 %0, label %dec_label_pc_1441, label %dec_label_pc_1426, !insn.addr !51

dec_label_pc_1426:                                ; preds = %dec_label_pc_140f
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3004, i64 0, i64 0)), !insn.addr !52
  %2 = sext i32 %1 to i64, !insn.addr !52
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1441, !insn.addr !52

dec_label_pc_1441:                                ; preds = %dec_label_pc_1426, %dec_label_pc_140f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1444:
  %0 = and i64 %arg1, 4294967295, !insn.addr !54
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3018, i64 0, i64 0), i64 %0), !insn.addr !55
  %2 = sext i32 %1 to i64, !insn.addr !55
  ret i64 %2, !insn.addr !56
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_146f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !57
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_301c, i64 0, i64 0), i16 %0), !insn.addr !57
  %2 = sext i32 %1 to i64, !insn.addr !57
  ret i64 %2, !insn.addr !58
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_149e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !59
  %4 = trunc i64 %3 to i32, !insn.addr !59
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !60
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !61
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !62
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !63
  %9 = trunc i128 %8 to i64, !insn.addr !64
  %10 = bitcast i64 %9 to double, !insn.addr !64
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3021, i64 0, i64 0), double %10), !insn.addr !64
  %12 = sext i32 %11 to i64, !insn.addr !64
  ret i64 %12, !insn.addr !65

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14d9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !66
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !66
  %2 = sext i32 %1 to i64, !insn.addr !66
  ret i64 %2, !insn.addr !67
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1507:
  %0 = trunc i64 %arg1 to i32, !insn.addr !68
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !68
  %2 = sext i32 %1 to i64, !insn.addr !68
  ret i64 %2, !insn.addr !69
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1535:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_302a, i64 0, i64 0), i64 %arg1), !insn.addr !70
  %1 = sext i32 %0 to i64, !insn.addr !70
  ret i64 %1, !insn.addr !71
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1563:
  %0 = trunc i64 %arg1 to i32, !insn.addr !72
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !73
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !74
  %3 = sext i32 %2 to i64, !insn.addr !74
  ret i64 %3, !insn.addr !75
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1591:
  %rax.0.reg2mem = alloca i64, !insn.addr !76
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !77
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !78
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !78
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !79
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !80
  %4 = icmp eq i64 %0, %3, !insn.addr !80
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !81
  br i1 %4, label %dec_label_pc_15ec, label %dec_label_pc_15e7, !insn.addr !81

dec_label_pc_15e7:                                ; preds = %dec_label_pc_1591
  call void @__stack_chk_fail(), !insn.addr !82
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !82
  br label %dec_label_pc_15ec, !insn.addr !82

dec_label_pc_15ec:                                ; preds = %dec_label_pc_15e7, %dec_label_pc_1591
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !83
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15ee:
  %0 = trunc i64 %arg1 to i32, !insn.addr !84
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303a, i64 0, i64 0), i32 %0), !insn.addr !85
  %2 = sext i32 %1 to i64, !insn.addr !85
  ret i64 %2, !insn.addr !86
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1619:
  %0 = trunc i64 %arg1 to i32, !insn.addr !87
  %1 = urem i32 %0, 256, !insn.addr !88
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !89
  %3 = sext i32 %2 to i64, !insn.addr !89
  ret i64 %3, !insn.addr !90
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1647:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !91
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !92
  %4 = trunc i128 %3 to i64, !insn.addr !93
  %5 = bitcast i64 %4 to double, !insn.addr !93
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303e, i64 0, i64 0), double %5), !insn.addr !93
  %7 = sext i32 %6 to i64, !insn.addr !93
  ret i64 %7, !insn.addr !94
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1678:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !95
  %3 = inttoptr i64 %2 to i32*, !insn.addr !95
  %4 = load i32, i32* %3, align 4, !insn.addr !95
  %5 = zext i32 %4 to i64, !insn.addr !95
  %6 = and i64 %1, 4294967295, !insn.addr !96
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !97
  %8 = sext i32 %7 to i64, !insn.addr !97
  ret i64 %8, !insn.addr !98
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_16ae:
  %storemerge1.reg2mem = alloca i64, !insn.addr !99
  %0 = icmp eq i64 %arg2, 0, !insn.addr !100
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !101
  br i1 %0, label %dec_label_pc_1702, label %dec_label_pc_16cc, !insn.addr !101

dec_label_pc_16cc:                                ; preds = %dec_label_pc_16ae, %dec_label_pc_16cc
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !102
  %2 = inttoptr i64 %1 to i8*, !insn.addr !103
  %3 = load i8, i8* %2, align 1, !insn.addr !103
  %4 = zext i8 %3 to i32, !insn.addr !104
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32 %4), !insn.addr !105
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !106
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !101
  br i1 %exitcond, label %dec_label_pc_1702, label %dec_label_pc_16cc, !insn.addr !101

dec_label_pc_1702:                                ; preds = %dec_label_pc_16cc, %dec_label_pc_16ae
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_3051 to i8*)), !insn.addr !107
  %8 = sext i32 %7 to i64, !insn.addr !107
  ret i64 %8, !insn.addr !108

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 13 }
  uselistorder label %dec_label_pc_16cc, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1714:
  %rax.0.reg2mem = alloca i64, !insn.addr !109
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !109
  %storemerge2.reg2mem = alloca i64, !insn.addr !109
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !110
  %1 = icmp ne i64 %arg2, 0, !insn.addr !111
  %2 = icmp eq i1 %1, false, !insn.addr !112
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !112
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !112
  br i1 %2, label %dec_label_pc_1801, label %dec_label_pc_1794, !insn.addr !112

dec_label_pc_1745:                                ; preds = %dec_label_pc_17c7
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !113
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !114
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !115
  %6 = trunc i32 %4 to i8, !insn.addr !116
  %7 = inttoptr i64 %5 to i8*, !insn.addr !116
  store i8 %6, i8* %7, align 1, !insn.addr !116
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !117
  %9 = icmp ult i64 %8, %arg2, !insn.addr !111
  %10 = icmp eq i1 %9, false, !insn.addr !112
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !112
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !112
  br i1 %10, label %dec_label_pc_1801, label %dec_label_pc_1794, !insn.addr !112

dec_label_pc_1794:                                ; preds = %dec_label_pc_1714, %dec_label_pc_1745
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !118
  %12 = load i16*, i16** %11, align 8, !insn.addr !119
  %13 = ptrtoint i16* %12 to i64, !insn.addr !119
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !120
  %15 = add i64 %14, %arg3, !insn.addr !121
  %16 = inttoptr i64 %15 to i8*, !insn.addr !122
  %17 = load i8, i8* %16, align 1, !insn.addr !122
  %18 = sext i8 %17 to i64, !insn.addr !123
  %19 = mul i64 %18, 2, !insn.addr !124
  %20 = add i64 %19, %13, !insn.addr !125
  %21 = inttoptr i64 %20 to i16*, !insn.addr !126
  %22 = load i16, i16* %21, align 2, !insn.addr !126
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !127
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !128
  br i1 %24, label %dec_label_pc_1801, label %dec_label_pc_17c7, !insn.addr !128

dec_label_pc_17c7:                                ; preds = %dec_label_pc_1794
  %25 = call i16** @__ctype_b_loc(), !insn.addr !129
  %26 = load i16*, i16** %25, align 8, !insn.addr !130
  %27 = ptrtoint i16* %26 to i64, !insn.addr !130
  %28 = or i64 %14, 1, !insn.addr !131
  %29 = add i64 %28, %arg3, !insn.addr !132
  %30 = inttoptr i64 %29 to i8*, !insn.addr !133
  %31 = load i8, i8* %30, align 1, !insn.addr !133
  %32 = sext i8 %31 to i64, !insn.addr !134
  %33 = mul i64 %32, 2, !insn.addr !135
  %34 = add i64 %33, %27, !insn.addr !136
  %35 = inttoptr i64 %34 to i16*, !insn.addr !137
  %36 = load i16, i16* %35, align 2, !insn.addr !137
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !138
  %39 = icmp eq i1 %38, false, !insn.addr !139
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !139
  br i1 %39, label %dec_label_pc_1745, label %dec_label_pc_1801, !insn.addr !139

dec_label_pc_1801:                                ; preds = %dec_label_pc_1745, %dec_label_pc_1794, %dec_label_pc_17c7, %dec_label_pc_1714
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !140
  %41 = icmp eq i64 %0, %40, !insn.addr !140
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !141
  br i1 %41, label %dec_label_pc_1819, label %dec_label_pc_1814, !insn.addr !141

dec_label_pc_1814:                                ; preds = %dec_label_pc_1801
  call void @__stack_chk_fail(), !insn.addr !142
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !142
  br label %dec_label_pc_1819, !insn.addr !142

dec_label_pc_1819:                                ; preds = %dec_label_pc_1814, %dec_label_pc_1801
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !143

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1801, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1794, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_181b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !144
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !144
  %storemerge2.reg2mem = alloca i64, !insn.addr !144
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !145
  %3 = icmp ne i64 %arg2, 0, !insn.addr !146
  %4 = icmp eq i1 %3, false, !insn.addr !147
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !147
  br i1 %4, label %dec_label_pc_18e3, label %dec_label_pc_189f.lr.ph, !insn.addr !147

dec_label_pc_189f.lr.ph:                          ; preds = %dec_label_pc_181b
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_189f

dec_label_pc_184c:                                ; preds = %dec_label_pc_18bf
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3054, i64 0, i64 0)), !insn.addr !148
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !149
  %8 = inttoptr i64 %7 to i8*, !insn.addr !150
  store i8 %5, i8* %8, align 1, !insn.addr !150
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !151
  %10 = icmp ult i64 %9, %arg2, !insn.addr !146
  %11 = icmp eq i1 %10, false, !insn.addr !147
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !147
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !147
  br i1 %11, label %dec_label_pc_18e3, label %dec_label_pc_189f, !insn.addr !147

dec_label_pc_189f:                                ; preds = %dec_label_pc_189f.lr.ph, %dec_label_pc_184c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !152
  %13 = add i64 %12, %arg3, !insn.addr !153
  %14 = inttoptr i64 %13 to i32*, !insn.addr !154
  %15 = load i32, i32* %14, align 4, !insn.addr !154
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !155
  %17 = icmp eq i32 %16, 0, !insn.addr !156
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !157
  br i1 %17, label %dec_label_pc_18e3, label %dec_label_pc_18bf, !insn.addr !157

dec_label_pc_18bf:                                ; preds = %dec_label_pc_189f
  %18 = or i64 %12, 4, !insn.addr !158
  %19 = add i64 %18, %arg3, !insn.addr !159
  %20 = inttoptr i64 %19 to i32*, !insn.addr !160
  %21 = load i32, i32* %20, align 4, !insn.addr !160
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !161
  %23 = icmp eq i32 %22, 0, !insn.addr !162
  %24 = icmp eq i1 %23, false, !insn.addr !163
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !163
  br i1 %24, label %dec_label_pc_184c, label %dec_label_pc_18e3, !insn.addr !163

dec_label_pc_18e3:                                ; preds = %dec_label_pc_184c, %dec_label_pc_189f, %dec_label_pc_18bf, %dec_label_pc_181b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !164
  %26 = icmp eq i64 %2, %25, !insn.addr !164
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !165
  br i1 %26, label %dec_label_pc_18fb, label %dec_label_pc_18f6, !insn.addr !165

dec_label_pc_18f6:                                ; preds = %dec_label_pc_18e3
  call void @__stack_chk_fail(), !insn.addr !166
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !166
  br label %dec_label_pc_18fb, !insn.addr !166

dec_label_pc_18fb:                                ; preds = %dec_label_pc_18f6, %dec_label_pc_18e3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !167

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i1 false, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_18e3, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_189f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_18fd:
  ret i64 1, !insn.addr !168
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_190c:
  ret i64 0, !insn.addr !169
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_191b:
  %0 = call i32 @rand(), !insn.addr !170
  %1 = srem i32 %0, 2, !insn.addr !171
  %2 = zext i32 %1 to i64, !insn.addr !172
  ret i64 %2, !insn.addr !173
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_193d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1948:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1953:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_195e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1969:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1974:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_197f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_198a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_1995:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_19a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_19ab:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_19b6:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !185
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_19c1:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !186
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_19cc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !187
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_19d7:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !188
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_19e2:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !189
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_19ed:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !190
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_19f8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !191
}

define i64 @staticReturnsTrue() local_unnamed_addr {
dec_label_pc_1a03:
  ret i64 1, !insn.addr !192

; uselistorder directives
  uselistorder i64 1, { 0, 1, 3, 2, 4, 5 }
}

define i64 @staticReturnsFalse() local_unnamed_addr {
dec_label_pc_1a12:
  ret i64 0, !insn.addr !193
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_08_bad() local_unnamed_addr {
dec_label_pc_1a21:
  %rax.0.reg2mem = alloca i64, !insn.addr !194
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !195
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !196
  %1 = bitcast i64* %stack_var_-232 to i8*
  %2 = call i64 @staticReturnsTrue(), !insn.addr !197
  %3 = trunc i64 %2 to i32, !insn.addr !198
  %4 = icmp eq i32 %3, 0, !insn.addr !198
  br i1 %4, label %dec_label_pc_1ceb, label %dec_label_pc_1aea, !insn.addr !199

dec_label_pc_1aea:                                ; preds = %dec_label_pc_1a21
  %5 = call i32 @strlen(i8* nonnull %1), !insn.addr !200
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !201
  %7 = icmp eq i32 %6, -1, !insn.addr !202
  br i1 %7, label %dec_label_pc_1ceb, label %dec_label_pc_1b3b, !insn.addr !203

dec_label_pc_1b3b:                                ; preds = %dec_label_pc_1aea
  %8 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !204
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !205
  %9 = call i16 @htons(i16 27015), !insn.addr !206
  %10 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !207
  %11 = call i32 @bind(i32 %6, %sockaddr* nonnull %10, i32 16), !insn.addr !207
  %12 = icmp eq i32 %11, -1, !insn.addr !208
  br i1 %12, label %dec_label_pc_1cd5.thread6, label %dec_label_pc_1b9d, !insn.addr !209

dec_label_pc_1b9d:                                ; preds = %dec_label_pc_1b3b
  %13 = call i32 @listen(i32 %6, i32 5), !insn.addr !210
  %14 = icmp eq i32 %13, -1, !insn.addr !211
  br i1 %14, label %dec_label_pc_1cd5.thread6, label %dec_label_pc_1bb8, !insn.addr !212

dec_label_pc_1bb8:                                ; preds = %dec_label_pc_1b9d
  %15 = call i32 @accept(i32 %6, %sockaddr* null, i32* null), !insn.addr !213
  %16 = icmp eq i32 %15, -1, !insn.addr !214
  br i1 %16, label %dec_label_pc_1cd5.thread6, label %dec_label_pc_1be2, !insn.addr !215

dec_label_pc_1be2:                                ; preds = %dec_label_pc_1bb8
  %17 = sext i32 %5 to i64, !insn.addr !200
  %18 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !216
  %19 = add i64 %17, %18
  %20 = inttoptr i64 %19 to i64*, !insn.addr !217
  %21 = sub i32 99, %5, !insn.addr !217
  %22 = call i32 @recv(i32 %15, i64* %20, i32 %21, i32 0), !insn.addr !217
  %23 = add i32 %22, 1
  %24 = icmp ult i32 %23, 2
  br i1 %24, label %dec_label_pc_1cde, label %dec_label_pc_1c35, !insn.addr !218

dec_label_pc_1c35:                                ; preds = %dec_label_pc_1be2
  %25 = sext i32 %22 to i64, !insn.addr !219
  %26 = add i64 %19, %25, !insn.addr !220
  %27 = inttoptr i64 %26 to i8*, !insn.addr !221
  store i8 0, i8* %27, align 1, !insn.addr !221
  %28 = call i8* @strchr(i8* nonnull %1, i32 13), !insn.addr !222
  %29 = icmp eq i8* %28, null, !insn.addr !223
  br i1 %29, label %dec_label_pc_1c84, label %dec_label_pc_1c7a, !insn.addr !224

dec_label_pc_1c7a:                                ; preds = %dec_label_pc_1c35
  store i8 0, i8* %28, align 1, !insn.addr !225
  br label %dec_label_pc_1c84, !insn.addr !225

dec_label_pc_1c84:                                ; preds = %dec_label_pc_1c7a, %dec_label_pc_1c35
  %30 = call i8* @strchr(i8* nonnull %1, i32 10), !insn.addr !226
  %31 = icmp eq i8* %30, null, !insn.addr !227
  br i1 %31, label %dec_label_pc_1cde, label %dec_label_pc_1ca9, !insn.addr !228

dec_label_pc_1ca9:                                ; preds = %dec_label_pc_1c84
  store i8 0, i8* %30, align 1, !insn.addr !229
  br label %dec_label_pc_1cde, !insn.addr !230

dec_label_pc_1cd5.thread6:                        ; preds = %dec_label_pc_1bb8, %dec_label_pc_1b9d, %dec_label_pc_1b3b
  %32 = call i32 @close(i32 %6), !insn.addr !231
  br label %dec_label_pc_1ceb

dec_label_pc_1cde:                                ; preds = %dec_label_pc_1ca9, %dec_label_pc_1c84, %dec_label_pc_1be2
  %33 = call i32 @close(i32 %6), !insn.addr !231
  %34 = call i32 @close(i32 %15), !insn.addr !232
  br label %dec_label_pc_1ceb, !insn.addr !232

dec_label_pc_1ceb:                                ; preds = %dec_label_pc_1aea, %dec_label_pc_1cd5.thread6, %dec_label_pc_1cde, %dec_label_pc_1a21
  %35 = call i64 @staticReturnsTrue(), !insn.addr !233
  %36 = trunc i64 %35 to i32, !insn.addr !234
  %37 = icmp eq i32 %36, 0, !insn.addr !234
  br i1 %37, label %dec_label_pc_1d8d, label %dec_label_pc_1cfd, !insn.addr !235

dec_label_pc_1cfd:                                ; preds = %dec_label_pc_1ceb
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !236
  %38 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !237
  %39 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %38, i32 99, i8* nonnull %1), !insn.addr !237
  %40 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !238
  br label %dec_label_pc_1d8d, !insn.addr !238

dec_label_pc_1d8d:                                ; preds = %dec_label_pc_1cfd, %dec_label_pc_1ceb
  %41 = call i64 @__readfsqword(i64 40), !insn.addr !239
  %42 = icmp eq i64 %0, %41, !insn.addr !239
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !240
  br i1 %42, label %dec_label_pc_1da2, label %dec_label_pc_1d9d, !insn.addr !240

dec_label_pc_1d9d:                                ; preds = %dec_label_pc_1d8d
  call void @__stack_chk_fail(), !insn.addr !241
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !241
  br label %dec_label_pc_1da2, !insn.addr !241

dec_label_pc_1da2:                                ; preds = %dec_label_pc_1d9d, %dec_label_pc_1d8d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !242

; uselistorder directives
  uselistorder i32 %22, { 1, 0 }
  uselistorder i32 %6, { 4, 0, 1, 2, 3, 5 }
  uselistorder i8* %1, { 3, 0, 1, 2 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1ceb, { 2, 1, 0, 3 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1da4:
  %rax.0.reg2mem = alloca i64, !insn.addr !243
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !244
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !245
  %1 = call i64 @staticReturnsTrue(), !insn.addr !246
  %2 = trunc i64 %1 to i32, !insn.addr !247
  %3 = icmp eq i32 %2, 0, !insn.addr !247
  br i1 %3, label %dec_label_pc_206e, label %dec_label_pc_1e6d, !insn.addr !248

dec_label_pc_1e6d:                                ; preds = %dec_label_pc_1da4
  %4 = bitcast i64* %stack_var_-232 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !249
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !250
  %7 = icmp eq i32 %6, -1, !insn.addr !251
  br i1 %7, label %dec_label_pc_206e, label %dec_label_pc_1ebe, !insn.addr !252

dec_label_pc_1ebe:                                ; preds = %dec_label_pc_1e6d
  %8 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !253
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !254
  %9 = call i16 @htons(i16 27015), !insn.addr !255
  %10 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !256
  %11 = call i32 @bind(i32 %6, %sockaddr* nonnull %10, i32 16), !insn.addr !256
  %12 = icmp eq i32 %11, -1, !insn.addr !257
  br i1 %12, label %dec_label_pc_2058.thread6, label %dec_label_pc_1f20, !insn.addr !258

dec_label_pc_1f20:                                ; preds = %dec_label_pc_1ebe
  %13 = call i32 @listen(i32 %6, i32 5), !insn.addr !259
  %14 = icmp eq i32 %13, -1, !insn.addr !260
  br i1 %14, label %dec_label_pc_2058.thread6, label %dec_label_pc_1f3b, !insn.addr !261

dec_label_pc_1f3b:                                ; preds = %dec_label_pc_1f20
  %15 = call i32 @accept(i32 %6, %sockaddr* null, i32* null), !insn.addr !262
  %16 = icmp eq i32 %15, -1, !insn.addr !263
  br i1 %16, label %dec_label_pc_2058.thread6, label %dec_label_pc_1f65, !insn.addr !264

dec_label_pc_1f65:                                ; preds = %dec_label_pc_1f3b
  %17 = sext i32 %5 to i64, !insn.addr !249
  %18 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !265
  %19 = add i64 %17, %18
  %20 = inttoptr i64 %19 to i64*, !insn.addr !266
  %21 = sub i32 99, %5, !insn.addr !266
  %22 = call i32 @recv(i32 %15, i64* %20, i32 %21, i32 0), !insn.addr !266
  %23 = add i32 %22, 1
  %24 = icmp ult i32 %23, 2
  br i1 %24, label %dec_label_pc_2061, label %dec_label_pc_1fb8, !insn.addr !267

dec_label_pc_1fb8:                                ; preds = %dec_label_pc_1f65
  %25 = sext i32 %22 to i64, !insn.addr !268
  %26 = add i64 %19, %25, !insn.addr !269
  %27 = inttoptr i64 %26 to i8*, !insn.addr !270
  store i8 0, i8* %27, align 1, !insn.addr !270
  %28 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !271
  %29 = icmp eq i8* %28, null, !insn.addr !272
  br i1 %29, label %dec_label_pc_2007, label %dec_label_pc_1ffd, !insn.addr !273

dec_label_pc_1ffd:                                ; preds = %dec_label_pc_1fb8
  store i8 0, i8* %28, align 1, !insn.addr !274
  br label %dec_label_pc_2007, !insn.addr !274

dec_label_pc_2007:                                ; preds = %dec_label_pc_1ffd, %dec_label_pc_1fb8
  %30 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !275
  %31 = icmp eq i8* %30, null, !insn.addr !276
  br i1 %31, label %dec_label_pc_2061, label %dec_label_pc_202c, !insn.addr !277

dec_label_pc_202c:                                ; preds = %dec_label_pc_2007
  store i8 0, i8* %30, align 1, !insn.addr !278
  br label %dec_label_pc_2061, !insn.addr !279

dec_label_pc_2058.thread6:                        ; preds = %dec_label_pc_1f3b, %dec_label_pc_1f20, %dec_label_pc_1ebe
  %32 = call i32 @close(i32 %6), !insn.addr !280
  br label %dec_label_pc_206e

dec_label_pc_2061:                                ; preds = %dec_label_pc_202c, %dec_label_pc_2007, %dec_label_pc_1f65
  %33 = call i32 @close(i32 %6), !insn.addr !280
  %34 = call i32 @close(i32 %15), !insn.addr !281
  br label %dec_label_pc_206e, !insn.addr !281

dec_label_pc_206e:                                ; preds = %dec_label_pc_1e6d, %dec_label_pc_2058.thread6, %dec_label_pc_2061, %dec_label_pc_1da4
  %35 = call i64 @staticReturnsFalse(), !insn.addr !282
  %36 = trunc i64 %35 to i32, !insn.addr !283
  %37 = icmp eq i32 %36, 0, !insn.addr !283
  br i1 %37, label %dec_label_pc_2090, label %dec_label_pc_207c, !insn.addr !284

dec_label_pc_207c:                                ; preds = %dec_label_pc_206e
  %38 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_3074 to i64*)), !insn.addr !285
  br label %dec_label_pc_212a, !insn.addr !286

dec_label_pc_2090:                                ; preds = %dec_label_pc_206e
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !287
  %39 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !288
  %40 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %39, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3089, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !288
  %41 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !289
  br label %dec_label_pc_212a, !insn.addr !289

dec_label_pc_212a:                                ; preds = %dec_label_pc_2090, %dec_label_pc_207c
  %42 = call i64 @__readfsqword(i64 40), !insn.addr !290
  %43 = icmp eq i64 %0, %42, !insn.addr !290
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !291
  br i1 %43, label %dec_label_pc_213f, label %dec_label_pc_213a, !insn.addr !291

dec_label_pc_213a:                                ; preds = %dec_label_pc_212a
  call void @__stack_chk_fail(), !insn.addr !292
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !292
  br label %dec_label_pc_213f, !insn.addr !292

dec_label_pc_213f:                                ; preds = %dec_label_pc_213a, %dec_label_pc_212a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !293

; uselistorder directives
  uselistorder i32 %22, { 1, 0 }
  uselistorder i32 %6, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder label %dec_label_pc_206e, { 2, 1, 0, 3 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_2141:
  %rax.0.reg2mem = alloca i64, !insn.addr !294
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !295
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !296
  %1 = call i64 @staticReturnsTrue(), !insn.addr !297
  %2 = trunc i64 %1 to i32, !insn.addr !298
  %3 = icmp eq i32 %2, 0, !insn.addr !298
  br i1 %3, label %dec_label_pc_240b, label %dec_label_pc_220a, !insn.addr !299

dec_label_pc_220a:                                ; preds = %dec_label_pc_2141
  %4 = bitcast i64* %stack_var_-232 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !300
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !301
  %7 = icmp eq i32 %6, -1, !insn.addr !302
  br i1 %7, label %dec_label_pc_240b, label %dec_label_pc_225b, !insn.addr !303

dec_label_pc_225b:                                ; preds = %dec_label_pc_220a
  %8 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !304
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !305
  %9 = call i16 @htons(i16 27015), !insn.addr !306
  %10 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !307
  %11 = call i32 @bind(i32 %6, %sockaddr* nonnull %10, i32 16), !insn.addr !307
  %12 = icmp eq i32 %11, -1, !insn.addr !308
  br i1 %12, label %dec_label_pc_23f5.thread6, label %dec_label_pc_22bd, !insn.addr !309

dec_label_pc_22bd:                                ; preds = %dec_label_pc_225b
  %13 = call i32 @listen(i32 %6, i32 5), !insn.addr !310
  %14 = icmp eq i32 %13, -1, !insn.addr !311
  br i1 %14, label %dec_label_pc_23f5.thread6, label %dec_label_pc_22d8, !insn.addr !312

dec_label_pc_22d8:                                ; preds = %dec_label_pc_22bd
  %15 = call i32 @accept(i32 %6, %sockaddr* null, i32* null), !insn.addr !313
  %16 = icmp eq i32 %15, -1, !insn.addr !314
  br i1 %16, label %dec_label_pc_23f5.thread6, label %dec_label_pc_2302, !insn.addr !315

dec_label_pc_2302:                                ; preds = %dec_label_pc_22d8
  %17 = sext i32 %5 to i64, !insn.addr !300
  %18 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !316
  %19 = add i64 %17, %18
  %20 = inttoptr i64 %19 to i64*, !insn.addr !317
  %21 = sub i32 99, %5, !insn.addr !317
  %22 = call i32 @recv(i32 %15, i64* %20, i32 %21, i32 0), !insn.addr !317
  %23 = add i32 %22, 1
  %24 = icmp ult i32 %23, 2
  br i1 %24, label %dec_label_pc_23fe, label %dec_label_pc_2355, !insn.addr !318

dec_label_pc_2355:                                ; preds = %dec_label_pc_2302
  %25 = sext i32 %22 to i64, !insn.addr !319
  %26 = add i64 %19, %25, !insn.addr !320
  %27 = inttoptr i64 %26 to i8*, !insn.addr !321
  store i8 0, i8* %27, align 1, !insn.addr !321
  %28 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !322
  %29 = icmp eq i8* %28, null, !insn.addr !323
  br i1 %29, label %dec_label_pc_23a4, label %dec_label_pc_239a, !insn.addr !324

dec_label_pc_239a:                                ; preds = %dec_label_pc_2355
  store i8 0, i8* %28, align 1, !insn.addr !325
  br label %dec_label_pc_23a4, !insn.addr !325

dec_label_pc_23a4:                                ; preds = %dec_label_pc_239a, %dec_label_pc_2355
  %30 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !326
  %31 = icmp eq i8* %30, null, !insn.addr !327
  br i1 %31, label %dec_label_pc_23fe, label %dec_label_pc_23c9, !insn.addr !328

dec_label_pc_23c9:                                ; preds = %dec_label_pc_23a4
  store i8 0, i8* %30, align 1, !insn.addr !329
  br label %dec_label_pc_23fe, !insn.addr !330

dec_label_pc_23f5.thread6:                        ; preds = %dec_label_pc_22d8, %dec_label_pc_22bd, %dec_label_pc_225b
  %32 = call i32 @close(i32 %6), !insn.addr !331
  br label %dec_label_pc_240b

dec_label_pc_23fe:                                ; preds = %dec_label_pc_23c9, %dec_label_pc_23a4, %dec_label_pc_2302
  %33 = call i32 @close(i32 %6), !insn.addr !331
  %34 = call i32 @close(i32 %15), !insn.addr !332
  br label %dec_label_pc_240b, !insn.addr !332

dec_label_pc_240b:                                ; preds = %dec_label_pc_220a, %dec_label_pc_23f5.thread6, %dec_label_pc_23fe, %dec_label_pc_2141
  %35 = call i64 @staticReturnsTrue(), !insn.addr !333
  %36 = trunc i64 %35 to i32, !insn.addr !334
  %37 = icmp eq i32 %36, 0, !insn.addr !334
  br i1 %37, label %dec_label_pc_24b7, label %dec_label_pc_241d, !insn.addr !335

dec_label_pc_241d:                                ; preds = %dec_label_pc_240b
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !336
  %38 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !337
  %39 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %38, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3089, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !337
  %40 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !338
  br label %dec_label_pc_24b7, !insn.addr !338

dec_label_pc_24b7:                                ; preds = %dec_label_pc_241d, %dec_label_pc_240b
  %41 = call i64 @__readfsqword(i64 40), !insn.addr !339
  %42 = icmp eq i64 %0, %41, !insn.addr !339
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !340
  br i1 %42, label %dec_label_pc_24cc, label %dec_label_pc_24c7, !insn.addr !340

dec_label_pc_24c7:                                ; preds = %dec_label_pc_24b7
  call void @__stack_chk_fail(), !insn.addr !341
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !341
  br label %dec_label_pc_24cc, !insn.addr !341

dec_label_pc_24cc:                                ; preds = %dec_label_pc_24c7, %dec_label_pc_24b7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !342

; uselistorder directives
  uselistorder i32 %22, { 1, 0 }
  uselistorder i32 %6, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder i32 (i32)* @close, { 8, 7, 0, 6, 5, 1, 4, 3, 2, 9 }
  uselistorder i8* (i8*, i32)* @strchr, { 2, 3, 5, 4, 1, 0, 6 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32*)* @accept, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32)* @listen, { 2, 0, 1, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @bind, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32, i32)* @socket, { 0, 2, 1, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_240b, { 2, 1, 0, 3 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_24ce:
  %rax.0.reg2mem = alloca i64, !insn.addr !343
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !344
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !345
  %1 = call i64 @staticReturnsFalse(), !insn.addr !346
  %2 = trunc i64 %1 to i32, !insn.addr !347
  %3 = icmp eq i32 %2, 0, !insn.addr !347
  br i1 %3, label %dec_label_pc_25a4, label %dec_label_pc_2593, !insn.addr !348

dec_label_pc_2593:                                ; preds = %dec_label_pc_24ce
  %4 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_3074 to i64*)), !insn.addr !349
  br label %dec_label_pc_25c6, !insn.addr !350

dec_label_pc_25a4:                                ; preds = %dec_label_pc_24ce
  %5 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !351
  store i64 8247343692658534758, i64* %stack_var_-232, align 8, !insn.addr !352
  %6 = add i64 %5, 8, !insn.addr !353
  %7 = inttoptr i64 %6 to i64*, !insn.addr !353
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !353
  br label %dec_label_pc_25c6, !insn.addr !353

dec_label_pc_25c6:                                ; preds = %dec_label_pc_25a4, %dec_label_pc_2593
  %8 = call i64 @staticReturnsTrue(), !insn.addr !354
  %9 = trunc i64 %8 to i32, !insn.addr !355
  %10 = icmp eq i32 %9, 0, !insn.addr !355
  br i1 %10, label %dec_label_pc_2668, label %dec_label_pc_25d8, !insn.addr !356

dec_label_pc_25d8:                                ; preds = %dec_label_pc_25c6
  %11 = bitcast i64* %stack_var_-232 to i8*
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !357
  %12 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !358
  %13 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %12, i32 99, i8* nonnull %11), !insn.addr !358
  %14 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !359
  br label %dec_label_pc_2668, !insn.addr !359

dec_label_pc_2668:                                ; preds = %dec_label_pc_25d8, %dec_label_pc_25c6
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !360
  %16 = icmp eq i64 %0, %15, !insn.addr !360
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !361
  br i1 %16, label %dec_label_pc_267d, label %dec_label_pc_2678, !insn.addr !361

dec_label_pc_2678:                                ; preds = %dec_label_pc_2668
  call void @__stack_chk_fail(), !insn.addr !362
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !362
  br label %dec_label_pc_267d, !insn.addr !362

dec_label_pc_267d:                                ; preds = %dec_label_pc_2678, %dec_label_pc_2668
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !363

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 2, 0, 1, 3 }
  uselistorder i64 ()* @staticReturnsFalse, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_267f:
  %rax.0.reg2mem = alloca i64, !insn.addr !364
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !365
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !366
  %1 = call i64 @staticReturnsTrue(), !insn.addr !367
  %2 = trunc i64 %1 to i32, !insn.addr !368
  %3 = icmp eq i32 %2, 0, !insn.addr !368
  br i1 %3, label %dec_label_pc_2766, label %dec_label_pc_2744, !insn.addr !369

dec_label_pc_2744:                                ; preds = %dec_label_pc_267f
  %4 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !370
  store i64 8247343692658534758, i64* %stack_var_-232, align 8, !insn.addr !371
  %5 = add i64 %4, 8, !insn.addr !372
  %6 = inttoptr i64 %5 to i64*, !insn.addr !372
  store i64 32777976880262761, i64* %6, align 8, !insn.addr !372
  br label %dec_label_pc_2766, !insn.addr !372

dec_label_pc_2766:                                ; preds = %dec_label_pc_2744, %dec_label_pc_267f
  %7 = call i64 @staticReturnsTrue(), !insn.addr !373
  %8 = trunc i64 %7 to i32, !insn.addr !374
  %9 = icmp eq i32 %8, 0, !insn.addr !374
  br i1 %9, label %dec_label_pc_2808, label %dec_label_pc_2778, !insn.addr !375

dec_label_pc_2778:                                ; preds = %dec_label_pc_2766
  %10 = bitcast i64* %stack_var_-232 to i8*
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !376
  %11 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !377
  %12 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %11, i32 99, i8* nonnull %10), !insn.addr !377
  %13 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !378
  br label %dec_label_pc_2808, !insn.addr !378

dec_label_pc_2808:                                ; preds = %dec_label_pc_2778, %dec_label_pc_2766
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !379
  %15 = icmp eq i64 %0, %14, !insn.addr !379
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !380
  br i1 %15, label %dec_label_pc_281d, label %dec_label_pc_2818, !insn.addr !380

dec_label_pc_2818:                                ; preds = %dec_label_pc_2808
  call void @__stack_chk_fail(), !insn.addr !381
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !381
  br label %dec_label_pc_281d, !insn.addr !381

dec_label_pc_281d:                                ; preds = %dec_label_pc_2818, %dec_label_pc_2808
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !382

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 2, 0, 1, 3 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 3, 2, 4, 1, 0, 5 }
  uselistorder i32 99, { 0, 1, 3, 2, 5, 4, 7, 6 }
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i32 0, { 6, 7, 8, 9, 10, 0, 1, 11, 12, 2, 3, 13, 14, 4, 5, 15, 16, 17 }
  uselistorder i64 ()* @staticReturnsTrue, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_08_good() local_unnamed_addr {
dec_label_pc_281f:
  %0 = call i64 @goodB2G1(), !insn.addr !383
  %1 = call i64 @goodB2G2(), !insn.addr !384
  %2 = call i64 @goodG2B1(), !insn.addr !385
  %3 = call i64 @goodG2B2(), !insn.addr !386
  ret i64 %3, !insn.addr !387
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2852:
  %0 = call i32 @time(i32* null), !insn.addr !388
  call void @srand(i32 %0), !insn.addr !389
  %1 = call i64 @printLine(i64* bitcast ([18 x i8]* @global_var_308c to i64*)), !insn.addr !390
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_08_good(), !insn.addr !391
  %3 = call i64 @printLine(i64* bitcast ([16 x i8]* @global_var_309e to i64*)), !insn.addr !392
  %4 = call i64 @printLine(i64* bitcast ([17 x i8]* @global_var_30ae to i64*)), !insn.addr !393
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_08_bad(), !insn.addr !394
  %6 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_30bf to i64*)), !insn.addr !395
  ret i64 0, !insn.addr !396

; uselistorder directives
  uselistorder i64 0, { 12, 0, 48, 49, 1, 50, 51, 2, 52, 53, 3, 21, 22, 54, 55, 4, 56, 57, 13, 14, 23, 24, 6, 5, 18, 7, 8, 19, 25, 26, 9, 20, 27, 28, 29, 30, 31, 32, 10, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 15, 16, 58, 59, 17, 11, 60, 47 }
  uselistorder i64 (i64*)* @printLine, { 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_28d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !397

; uselistorder directives
  uselistorder i32 1, { 22, 49, 48, 24, 51, 50, 25, 40, 43, 54, 53, 52, 26, 41, 44, 57, 56, 55, 27, 42, 45, 60, 59, 58, 28, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 31, 30, 29, 23, 46, 34, 33, 32, 35, 3, 1, 47, 36, 0, 37, 38, 2, 61, 39 }
}

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i8* @strchr(i8*, i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare i32 @accept(i32, %sockaddr*, i32*) local_unnamed_addr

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
!6 = !{i64 4500}
!7 = !{i64 4516}
!8 = !{i64 4532}
!9 = !{i64 4548}
!10 = !{i64 4564}
!11 = !{i64 4580}
!12 = !{i64 4596}
!13 = !{i64 4612}
!14 = !{i64 4628}
!15 = !{i64 4644}
!16 = !{i64 4660}
!17 = !{i64 4676}
!18 = !{i64 4692}
!19 = !{i64 4708}
!20 = !{i64 4724}
!21 = !{i64 4740}
!22 = !{i64 4756}
!23 = !{i64 4772}
!24 = !{i64 4788}
!25 = !{i64 4804}
!26 = !{i64 4820}
!27 = !{i64 4836}
!28 = !{i64 4852}
!29 = !{i64 4895}
!30 = !{i64 4901}
!31 = !{i64 4952}
!32 = !{i64 5016}
!33 = !{i64 5028}
!34 = !{i64 5035}
!35 = !{i64 5038}
!36 = !{i64 5049}
!37 = !{i64 5051}
!38 = !{i64 5058}
!39 = !{i64 5063}
!40 = !{i64 5068}
!41 = !{i64 5076}
!42 = !{i64 5080}
!43 = !{i64 5092}
!44 = !{i64 5097}
!45 = !{i64 5113}
!46 = !{i64 5118}
!47 = !{i64 5127}
!48 = !{i64 5134}
!49 = !{i64 5135}
!50 = !{i64 5151}
!51 = !{i64 5156}
!52 = !{i64 5180}
!53 = !{i64 5187}
!54 = !{i64 5206}
!55 = !{i64 5223}
!56 = !{i64 5230}
!57 = !{i64 5270}
!58 = !{i64 5277}
!59 = !{i64 5290}
!60 = !{i64 5295}
!61 = !{i64 5299}
!62 = !{i64 5304}
!63 = !{i64 5309}
!64 = !{i64 5329}
!65 = !{i64 5336}
!66 = !{i64 5375}
!67 = !{i64 5382}
!68 = !{i64 5421}
!69 = !{i64 5428}
!70 = !{i64 5467}
!71 = !{i64 5474}
!72 = !{i64 5489}
!73 = !{i64 5496}
!74 = !{i64 5513}
!75 = !{i64 5520}
!76 = !{i64 5521}
!77 = !{i64 5536}
!78 = !{i64 5554}
!79 = !{i64 5586}
!80 = !{i64 5596}
!81 = !{i64 5605}
!82 = !{i64 5607}
!83 = !{i64 5613}
!84 = !{i64 5626}
!85 = !{i64 5649}
!86 = !{i64 5656}
!87 = !{i64 5671}
!88 = !{i64 5678}
!89 = !{i64 5695}
!90 = !{i64 5702}
!91 = !{i64 5715}
!92 = !{i64 5724}
!93 = !{i64 5744}
!94 = !{i64 5751}
!95 = !{i64 5772}
!96 = !{i64 5781}
!97 = !{i64 5798}
!98 = !{i64 5805}
!99 = !{i64 5806}
!100 = !{i64 5884}
!101 = !{i64 5888}
!102 = !{i64 5844}
!103 = !{i64 5847}
!104 = !{i64 5853}
!105 = !{i64 5870}
!106 = !{i64 5875}
!107 = !{i64 5900}
!108 = !{i64 5907}
!109 = !{i64 5908}
!110 = !{i64 5932}
!111 = !{i64 6030}
!112 = !{i64 6034}
!113 = !{i64 5998}
!114 = !{i64 6003}
!115 = !{i64 6014}
!116 = !{i64 6019}
!117 = !{i64 6021}
!118 = !{i64 6036}
!119 = !{i64 6041}
!120 = !{i64 6048}
!121 = !{i64 6056}
!122 = !{i64 6059}
!123 = !{i64 6062}
!124 = !{i64 6066}
!125 = !{i64 6069}
!126 = !{i64 6072}
!127 = !{i64 6083}
!128 = !{i64 6085}
!129 = !{i64 6087}
!130 = !{i64 6092}
!131 = !{i64 6102}
!132 = !{i64 6110}
!133 = !{i64 6113}
!134 = !{i64 6116}
!135 = !{i64 6120}
!136 = !{i64 6123}
!137 = !{i64 6126}
!138 = !{i64 6137}
!139 = !{i64 6139}
!140 = !{i64 6153}
!141 = !{i64 6162}
!142 = !{i64 6164}
!143 = !{i64 6170}
!144 = !{i64 6171}
!145 = !{i64 6195}
!146 = !{i64 6297}
!147 = !{i64 6301}
!148 = !{i64 6265}
!149 = !{i64 6281}
!150 = !{i64 6286}
!151 = !{i64 6288}
!152 = !{i64 6307}
!153 = !{i64 6319}
!154 = !{i64 6322}
!155 = !{i64 6326}
!156 = !{i64 6331}
!157 = !{i64 6333}
!158 = !{i64 6343}
!159 = !{i64 6351}
!160 = !{i64 6354}
!161 = !{i64 6358}
!162 = !{i64 6363}
!163 = !{i64 6365}
!164 = !{i64 6379}
!165 = !{i64 6388}
!166 = !{i64 6390}
!167 = !{i64 6396}
!168 = !{i64 6411}
!169 = !{i64 6426}
!170 = !{i64 6435}
!171 = !{i64 6455}
!172 = !{i64 6457}
!173 = !{i64 6460}
!174 = !{i64 6471}
!175 = !{i64 6482}
!176 = !{i64 6493}
!177 = !{i64 6504}
!178 = !{i64 6515}
!179 = !{i64 6526}
!180 = !{i64 6537}
!181 = !{i64 6548}
!182 = !{i64 6559}
!183 = !{i64 6570}
!184 = !{i64 6581}
!185 = !{i64 6592}
!186 = !{i64 6603}
!187 = !{i64 6614}
!188 = !{i64 6625}
!189 = !{i64 6636}
!190 = !{i64 6647}
!191 = !{i64 6658}
!192 = !{i64 6673}
!193 = !{i64 6688}
!194 = !{i64 6689}
!195 = !{i64 6704}
!196 = !{i64 6719}
!197 = !{i64 6877}
!198 = !{i64 6882}
!199 = !{i64 6884}
!200 = !{i64 6920}
!201 = !{i64 6947}
!202 = !{i64 6958}
!203 = !{i64 6965}
!204 = !{i64 6991}
!205 = !{i64 6996}
!206 = !{i64 7020}
!207 = !{i64 7055}
!208 = !{i64 7060}
!209 = !{i64 7063}
!210 = !{i64 7082}
!211 = !{i64 7087}
!212 = !{i64 7090}
!213 = !{i64 7114}
!214 = !{i64 7125}
!215 = !{i64 7132}
!216 = !{i64 7153}
!217 = !{i64 7184}
!218 = !{i64 7202}
!219 = !{i64 7227}
!220 = !{i64 7247}
!221 = !{i64 7250}
!222 = !{i64 7268}
!223 = !{i64 7280}
!224 = !{i64 7288}
!225 = !{i64 7297}
!226 = !{i64 7315}
!227 = !{i64 7327}
!228 = !{i64 7335}
!229 = !{i64 7344}
!230 = !{i64 7347}
!231 = !{i64 7376}
!232 = !{i64 7398}
!233 = !{i64 7408}
!234 = !{i64 7413}
!235 = !{i64 7415}
!236 = !{i64 7421}
!237 = !{i64 7548}
!238 = !{i64 7560}
!239 = !{i64 7570}
!240 = !{i64 7579}
!241 = !{i64 7581}
!242 = !{i64 7587}
!243 = !{i64 7588}
!244 = !{i64 7603}
!245 = !{i64 7618}
!246 = !{i64 7776}
!247 = !{i64 7781}
!248 = !{i64 7783}
!249 = !{i64 7819}
!250 = !{i64 7846}
!251 = !{i64 7857}
!252 = !{i64 7864}
!253 = !{i64 7890}
!254 = !{i64 7895}
!255 = !{i64 7919}
!256 = !{i64 7954}
!257 = !{i64 7959}
!258 = !{i64 7962}
!259 = !{i64 7981}
!260 = !{i64 7986}
!261 = !{i64 7989}
!262 = !{i64 8013}
!263 = !{i64 8024}
!264 = !{i64 8031}
!265 = !{i64 8052}
!266 = !{i64 8083}
!267 = !{i64 8101}
!268 = !{i64 8126}
!269 = !{i64 8146}
!270 = !{i64 8149}
!271 = !{i64 8167}
!272 = !{i64 8179}
!273 = !{i64 8187}
!274 = !{i64 8196}
!275 = !{i64 8214}
!276 = !{i64 8226}
!277 = !{i64 8234}
!278 = !{i64 8243}
!279 = !{i64 8246}
!280 = !{i64 8275}
!281 = !{i64 8297}
!282 = !{i64 8307}
!283 = !{i64 8312}
!284 = !{i64 8314}
!285 = !{i64 8326}
!286 = !{i64 8331}
!287 = !{i64 8336}
!288 = !{i64 8473}
!289 = !{i64 8485}
!290 = !{i64 8495}
!291 = !{i64 8504}
!292 = !{i64 8506}
!293 = !{i64 8512}
!294 = !{i64 8513}
!295 = !{i64 8528}
!296 = !{i64 8543}
!297 = !{i64 8701}
!298 = !{i64 8706}
!299 = !{i64 8708}
!300 = !{i64 8744}
!301 = !{i64 8771}
!302 = !{i64 8782}
!303 = !{i64 8789}
!304 = !{i64 8815}
!305 = !{i64 8820}
!306 = !{i64 8844}
!307 = !{i64 8879}
!308 = !{i64 8884}
!309 = !{i64 8887}
!310 = !{i64 8906}
!311 = !{i64 8911}
!312 = !{i64 8914}
!313 = !{i64 8938}
!314 = !{i64 8949}
!315 = !{i64 8956}
!316 = !{i64 8977}
!317 = !{i64 9008}
!318 = !{i64 9026}
!319 = !{i64 9051}
!320 = !{i64 9071}
!321 = !{i64 9074}
!322 = !{i64 9092}
!323 = !{i64 9104}
!324 = !{i64 9112}
!325 = !{i64 9121}
!326 = !{i64 9139}
!327 = !{i64 9151}
!328 = !{i64 9159}
!329 = !{i64 9168}
!330 = !{i64 9171}
!331 = !{i64 9200}
!332 = !{i64 9222}
!333 = !{i64 9232}
!334 = !{i64 9237}
!335 = !{i64 9239}
!336 = !{i64 9245}
!337 = !{i64 9382}
!338 = !{i64 9394}
!339 = !{i64 9404}
!340 = !{i64 9413}
!341 = !{i64 9415}
!342 = !{i64 9421}
!343 = !{i64 9422}
!344 = !{i64 9437}
!345 = !{i64 9452}
!346 = !{i64 9610}
!347 = !{i64 9615}
!348 = !{i64 9617}
!349 = !{i64 9629}
!350 = !{i64 9634}
!351 = !{i64 9636}
!352 = !{i64 9663}
!353 = !{i64 9666}
!354 = !{i64 9675}
!355 = !{i64 9680}
!356 = !{i64 9682}
!357 = !{i64 9688}
!358 = !{i64 9815}
!359 = !{i64 9827}
!360 = !{i64 9837}
!361 = !{i64 9846}
!362 = !{i64 9848}
!363 = !{i64 9854}
!364 = !{i64 9855}
!365 = !{i64 9870}
!366 = !{i64 9885}
!367 = !{i64 10043}
!368 = !{i64 10048}
!369 = !{i64 10050}
!370 = !{i64 10052}
!371 = !{i64 10079}
!372 = !{i64 10082}
!373 = !{i64 10091}
!374 = !{i64 10096}
!375 = !{i64 10098}
!376 = !{i64 10104}
!377 = !{i64 10231}
!378 = !{i64 10243}
!379 = !{i64 10253}
!380 = !{i64 10262}
!381 = !{i64 10264}
!382 = !{i64 10270}
!383 = !{i64 10284}
!384 = !{i64 10294}
!385 = !{i64 10304}
!386 = !{i64 10314}
!387 = !{i64 10321}
!388 = !{i64 10346}
!389 = !{i64 10353}
!390 = !{i64 10368}
!391 = !{i64 10378}
!392 = !{i64 10393}
!393 = !{i64 10408}
!394 = !{i64 10418}
!395 = !{i64 10433}
!396 = !{i64 10444}
!397 = !{i64 10460}
