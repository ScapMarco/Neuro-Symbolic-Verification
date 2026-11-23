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
@global_var_3074 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_3089 = constant [3 x i8] c"%s\00"
@global_var_308c = constant [18 x i8] c"Calling good()...\00"
@global_var_309e = constant [16 x i8] c"Finished good()\00"
@global_var_30ae = constant [17 x i8] c"Calling bad()...\00"
@global_var_30bf = constant [15 x i8] c"Finished bad()\00"
@1 = external global i32
@global_var_3051 = external constant i8*
@global_var_5018 = local_unnamed_addr global i32 1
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
  %3 = call i32 @__libc_start_main(i64 10252, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !29
  %4 = call i64 @__asm_hlt(), !insn.addr !30
  unreachable, !insn.addr !30
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1330:
  ret i64 ptrtoint (i64* @global_var_5020 to i64), !insn.addr !31
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1360:
  ret i64 0, !insn.addr !32
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_13a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5020 to i8*), align 8, !insn.addr !33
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
  store i8 1, i8* bitcast (i64* @global_var_5020 to i8*), align 8, !insn.addr !40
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
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_18e3, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_189f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_18fd:
  ret i64 1, !insn.addr !168

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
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

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_05_bad() local_unnamed_addr {
dec_label_pc_1a03:
  %rax.0.reg2mem = alloca i64, !insn.addr !192
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !193
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !194
  %1 = bitcast i64* %stack_var_-232 to i8*
  %2 = load i32, i32* inttoptr (i64 20504 to i32*), align 8, !insn.addr !195
  %3 = icmp eq i32 %2, 0, !insn.addr !196
  br i1 %3, label %dec_label_pc_1cc9, label %dec_label_pc_1ac8, !insn.addr !197

dec_label_pc_1ac8:                                ; preds = %dec_label_pc_1a03
  %4 = call i32 @strlen(i8* nonnull %1), !insn.addr !198
  %5 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !199
  %6 = icmp eq i32 %5, -1, !insn.addr !200
  br i1 %6, label %dec_label_pc_1cc9, label %dec_label_pc_1b19, !insn.addr !201

dec_label_pc_1b19:                                ; preds = %dec_label_pc_1ac8
  %7 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !202
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !203
  %8 = call i16 @htons(i16 27015), !insn.addr !204
  %9 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !205
  %10 = call i32 @bind(i32 %5, %sockaddr* nonnull %9, i32 16), !insn.addr !205
  %11 = icmp eq i32 %10, -1, !insn.addr !206
  br i1 %11, label %dec_label_pc_1cb3.thread6, label %dec_label_pc_1b7b, !insn.addr !207

dec_label_pc_1b7b:                                ; preds = %dec_label_pc_1b19
  %12 = call i32 @listen(i32 %5, i32 5), !insn.addr !208
  %13 = icmp eq i32 %12, -1, !insn.addr !209
  br i1 %13, label %dec_label_pc_1cb3.thread6, label %dec_label_pc_1b96, !insn.addr !210

dec_label_pc_1b96:                                ; preds = %dec_label_pc_1b7b
  %14 = call i32 @accept(i32 %5, %sockaddr* null, i32* null), !insn.addr !211
  %15 = icmp eq i32 %14, -1, !insn.addr !212
  br i1 %15, label %dec_label_pc_1cb3.thread6, label %dec_label_pc_1bc0, !insn.addr !213

dec_label_pc_1bc0:                                ; preds = %dec_label_pc_1b96
  %16 = sext i32 %4 to i64, !insn.addr !198
  %17 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !214
  %18 = add i64 %16, %17
  %19 = inttoptr i64 %18 to i64*, !insn.addr !215
  %20 = sub i32 99, %4, !insn.addr !215
  %21 = call i32 @recv(i32 %14, i64* %19, i32 %20, i32 0), !insn.addr !215
  %22 = add i32 %21, 1
  %23 = icmp ult i32 %22, 2
  br i1 %23, label %dec_label_pc_1cbc, label %dec_label_pc_1c13, !insn.addr !216

dec_label_pc_1c13:                                ; preds = %dec_label_pc_1bc0
  %24 = sext i32 %21 to i64, !insn.addr !217
  %25 = add i64 %18, %24, !insn.addr !218
  %26 = inttoptr i64 %25 to i8*, !insn.addr !219
  store i8 0, i8* %26, align 1, !insn.addr !219
  %27 = call i8* @strchr(i8* nonnull %1, i32 13), !insn.addr !220
  %28 = icmp eq i8* %27, null, !insn.addr !221
  br i1 %28, label %dec_label_pc_1c62, label %dec_label_pc_1c58, !insn.addr !222

dec_label_pc_1c58:                                ; preds = %dec_label_pc_1c13
  store i8 0, i8* %27, align 1, !insn.addr !223
  br label %dec_label_pc_1c62, !insn.addr !223

dec_label_pc_1c62:                                ; preds = %dec_label_pc_1c58, %dec_label_pc_1c13
  %29 = call i8* @strchr(i8* nonnull %1, i32 10), !insn.addr !224
  %30 = icmp eq i8* %29, null, !insn.addr !225
  br i1 %30, label %dec_label_pc_1cbc, label %dec_label_pc_1c87, !insn.addr !226

dec_label_pc_1c87:                                ; preds = %dec_label_pc_1c62
  store i8 0, i8* %29, align 1, !insn.addr !227
  br label %dec_label_pc_1cbc, !insn.addr !228

dec_label_pc_1cb3.thread6:                        ; preds = %dec_label_pc_1b96, %dec_label_pc_1b7b, %dec_label_pc_1b19
  %31 = call i32 @close(i32 %5), !insn.addr !229
  br label %dec_label_pc_1cc9

dec_label_pc_1cbc:                                ; preds = %dec_label_pc_1c87, %dec_label_pc_1c62, %dec_label_pc_1bc0
  %32 = call i32 @close(i32 %5), !insn.addr !229
  %33 = call i32 @close(i32 %14), !insn.addr !230
  br label %dec_label_pc_1cc9, !insn.addr !230

dec_label_pc_1cc9:                                ; preds = %dec_label_pc_1ac8, %dec_label_pc_1cb3.thread6, %dec_label_pc_1cbc, %dec_label_pc_1a03
  %34 = load i32, i32* @global_var_5018, align 4, !insn.addr !231
  %35 = icmp eq i32 %34, 0, !insn.addr !232
  br i1 %35, label %dec_label_pc_1d67, label %dec_label_pc_1cd7, !insn.addr !233

dec_label_pc_1cd7:                                ; preds = %dec_label_pc_1cc9
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !234
  %36 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !235
  %37 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %36, i32 99, i8* nonnull %1), !insn.addr !235
  %38 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !236
  br label %dec_label_pc_1d67, !insn.addr !236

dec_label_pc_1d67:                                ; preds = %dec_label_pc_1cd7, %dec_label_pc_1cc9
  %39 = call i64 @__readfsqword(i64 40), !insn.addr !237
  %40 = icmp eq i64 %0, %39, !insn.addr !237
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !238
  br i1 %40, label %dec_label_pc_1d7c, label %dec_label_pc_1d77, !insn.addr !238

dec_label_pc_1d77:                                ; preds = %dec_label_pc_1d67
  call void @__stack_chk_fail(), !insn.addr !239
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !239
  br label %dec_label_pc_1d7c, !insn.addr !239

dec_label_pc_1d7c:                                ; preds = %dec_label_pc_1d77, %dec_label_pc_1d67
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !240

; uselistorder directives
  uselistorder i32 %21, { 1, 0 }
  uselistorder i32 %5, { 4, 0, 1, 2, 3, 5 }
  uselistorder i8* %1, { 3, 0, 1, 2 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1cc9, { 2, 1, 0, 3 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1d7e:
  %rax.0.reg2mem = alloca i64, !insn.addr !241
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !242
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !243
  %1 = load i32, i32* @global_var_5018, align 4, !insn.addr !244
  %2 = icmp eq i32 %1, 0, !insn.addr !245
  br i1 %2, label %dec_label_pc_2044, label %dec_label_pc_1e43, !insn.addr !246

dec_label_pc_1e43:                                ; preds = %dec_label_pc_1d7e
  %3 = bitcast i64* %stack_var_-232 to i8*
  %4 = call i32 @strlen(i8* nonnull %3), !insn.addr !247
  %5 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !248
  %6 = icmp eq i32 %5, -1, !insn.addr !249
  br i1 %6, label %dec_label_pc_2044, label %dec_label_pc_1e94, !insn.addr !250

dec_label_pc_1e94:                                ; preds = %dec_label_pc_1e43
  %7 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !251
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !252
  %8 = call i16 @htons(i16 27015), !insn.addr !253
  %9 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !254
  %10 = call i32 @bind(i32 %5, %sockaddr* nonnull %9, i32 16), !insn.addr !254
  %11 = icmp eq i32 %10, -1, !insn.addr !255
  br i1 %11, label %dec_label_pc_202e.thread6, label %dec_label_pc_1ef6, !insn.addr !256

dec_label_pc_1ef6:                                ; preds = %dec_label_pc_1e94
  %12 = call i32 @listen(i32 %5, i32 5), !insn.addr !257
  %13 = icmp eq i32 %12, -1, !insn.addr !258
  br i1 %13, label %dec_label_pc_202e.thread6, label %dec_label_pc_1f11, !insn.addr !259

dec_label_pc_1f11:                                ; preds = %dec_label_pc_1ef6
  %14 = call i32 @accept(i32 %5, %sockaddr* null, i32* null), !insn.addr !260
  %15 = icmp eq i32 %14, -1, !insn.addr !261
  br i1 %15, label %dec_label_pc_202e.thread6, label %dec_label_pc_1f3b, !insn.addr !262

dec_label_pc_1f3b:                                ; preds = %dec_label_pc_1f11
  %16 = sext i32 %4 to i64, !insn.addr !247
  %17 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !263
  %18 = add i64 %16, %17
  %19 = inttoptr i64 %18 to i64*, !insn.addr !264
  %20 = sub i32 99, %4, !insn.addr !264
  %21 = call i32 @recv(i32 %14, i64* %19, i32 %20, i32 0), !insn.addr !264
  %22 = add i32 %21, 1
  %23 = icmp ult i32 %22, 2
  br i1 %23, label %dec_label_pc_2037, label %dec_label_pc_1f8e, !insn.addr !265

dec_label_pc_1f8e:                                ; preds = %dec_label_pc_1f3b
  %24 = sext i32 %21 to i64, !insn.addr !266
  %25 = add i64 %18, %24, !insn.addr !267
  %26 = inttoptr i64 %25 to i8*, !insn.addr !268
  store i8 0, i8* %26, align 1, !insn.addr !268
  %27 = call i8* @strchr(i8* nonnull %3, i32 13), !insn.addr !269
  %28 = icmp eq i8* %27, null, !insn.addr !270
  br i1 %28, label %dec_label_pc_1fdd, label %dec_label_pc_1fd3, !insn.addr !271

dec_label_pc_1fd3:                                ; preds = %dec_label_pc_1f8e
  store i8 0, i8* %27, align 1, !insn.addr !272
  br label %dec_label_pc_1fdd, !insn.addr !272

dec_label_pc_1fdd:                                ; preds = %dec_label_pc_1fd3, %dec_label_pc_1f8e
  %29 = call i8* @strchr(i8* nonnull %3, i32 10), !insn.addr !273
  %30 = icmp eq i8* %29, null, !insn.addr !274
  br i1 %30, label %dec_label_pc_2037, label %dec_label_pc_2002, !insn.addr !275

dec_label_pc_2002:                                ; preds = %dec_label_pc_1fdd
  store i8 0, i8* %29, align 1, !insn.addr !276
  br label %dec_label_pc_2037, !insn.addr !277

dec_label_pc_202e.thread6:                        ; preds = %dec_label_pc_1f11, %dec_label_pc_1ef6, %dec_label_pc_1e94
  %31 = call i32 @close(i32 %5), !insn.addr !278
  br label %dec_label_pc_2044

dec_label_pc_2037:                                ; preds = %dec_label_pc_2002, %dec_label_pc_1fdd, %dec_label_pc_1f3b
  %32 = call i32 @close(i32 %5), !insn.addr !278
  %33 = call i32 @close(i32 %14), !insn.addr !279
  br label %dec_label_pc_2044, !insn.addr !279

dec_label_pc_2044:                                ; preds = %dec_label_pc_1e43, %dec_label_pc_202e.thread6, %dec_label_pc_2037, %dec_label_pc_1d7e
  %34 = load i32, i32* @global_var_5038, align 4, !insn.addr !280
  %35 = icmp eq i32 %34, 0, !insn.addr !281
  br i1 %35, label %dec_label_pc_2062, label %dec_label_pc_204e, !insn.addr !282

dec_label_pc_204e:                                ; preds = %dec_label_pc_2044
  %36 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_3074 to i64*)), !insn.addr !283
  br label %dec_label_pc_20fc, !insn.addr !284

dec_label_pc_2062:                                ; preds = %dec_label_pc_2044
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !285
  %37 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !286
  %38 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %37, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3089, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !286
  %39 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !287
  br label %dec_label_pc_20fc, !insn.addr !287

dec_label_pc_20fc:                                ; preds = %dec_label_pc_2062, %dec_label_pc_204e
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !288
  %41 = icmp eq i64 %0, %40, !insn.addr !288
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !289
  br i1 %41, label %dec_label_pc_2111, label %dec_label_pc_210c, !insn.addr !289

dec_label_pc_210c:                                ; preds = %dec_label_pc_20fc
  call void @__stack_chk_fail(), !insn.addr !290
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !290
  br label %dec_label_pc_2111, !insn.addr !290

dec_label_pc_2111:                                ; preds = %dec_label_pc_210c, %dec_label_pc_20fc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !291

; uselistorder directives
  uselistorder i32 %21, { 1, 0 }
  uselistorder i32 %5, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder label %dec_label_pc_2044, { 2, 1, 0, 3 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_2113:
  %rax.0.reg2mem = alloca i64, !insn.addr !292
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !293
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !294
  %1 = load i32, i32* @global_var_5018, align 4
  %2 = icmp eq i32 %1, 0, !insn.addr !295
  br i1 %2, label %dec_label_pc_2481, label %dec_label_pc_21d8, !insn.addr !296

dec_label_pc_21d8:                                ; preds = %dec_label_pc_2113
  %3 = bitcast i64* %stack_var_-232 to i8*
  %4 = call i32 @strlen(i8* nonnull %3), !insn.addr !297
  %5 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !298
  %6 = icmp eq i32 %5, -1, !insn.addr !299
  br i1 %6, label %dec_label_pc_23d9, label %dec_label_pc_2229, !insn.addr !300

dec_label_pc_2229:                                ; preds = %dec_label_pc_21d8
  %7 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !301
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !302
  %8 = call i16 @htons(i16 27015), !insn.addr !303
  %9 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !304
  %10 = call i32 @bind(i32 %5, %sockaddr* nonnull %9, i32 16), !insn.addr !304
  %11 = icmp eq i32 %10, -1, !insn.addr !305
  br i1 %11, label %dec_label_pc_23c3.thread6, label %dec_label_pc_228b, !insn.addr !306

dec_label_pc_228b:                                ; preds = %dec_label_pc_2229
  %12 = call i32 @listen(i32 %5, i32 5), !insn.addr !307
  %13 = icmp eq i32 %12, -1, !insn.addr !308
  br i1 %13, label %dec_label_pc_23c3.thread6, label %dec_label_pc_22a6, !insn.addr !309

dec_label_pc_22a6:                                ; preds = %dec_label_pc_228b
  %14 = call i32 @accept(i32 %5, %sockaddr* null, i32* null), !insn.addr !310
  %15 = icmp eq i32 %14, -1, !insn.addr !311
  br i1 %15, label %dec_label_pc_23c3.thread6, label %dec_label_pc_22d0, !insn.addr !312

dec_label_pc_22d0:                                ; preds = %dec_label_pc_22a6
  %16 = sext i32 %4 to i64, !insn.addr !297
  %17 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !313
  %18 = add i64 %16, %17
  %19 = inttoptr i64 %18 to i64*, !insn.addr !314
  %20 = sub i32 99, %4, !insn.addr !314
  %21 = call i32 @recv(i32 %14, i64* %19, i32 %20, i32 0), !insn.addr !314
  %22 = add i32 %21, 1
  %23 = icmp ult i32 %22, 2
  br i1 %23, label %dec_label_pc_23cc, label %dec_label_pc_2323, !insn.addr !315

dec_label_pc_2323:                                ; preds = %dec_label_pc_22d0
  %24 = sext i32 %21 to i64, !insn.addr !316
  %25 = add i64 %18, %24, !insn.addr !317
  %26 = inttoptr i64 %25 to i8*, !insn.addr !318
  store i8 0, i8* %26, align 1, !insn.addr !318
  %27 = call i8* @strchr(i8* nonnull %3, i32 13), !insn.addr !319
  %28 = icmp eq i8* %27, null, !insn.addr !320
  br i1 %28, label %dec_label_pc_2372, label %dec_label_pc_2368, !insn.addr !321

dec_label_pc_2368:                                ; preds = %dec_label_pc_2323
  store i8 0, i8* %27, align 1, !insn.addr !322
  br label %dec_label_pc_2372, !insn.addr !322

dec_label_pc_2372:                                ; preds = %dec_label_pc_2368, %dec_label_pc_2323
  %29 = call i8* @strchr(i8* nonnull %3, i32 10), !insn.addr !323
  %30 = icmp eq i8* %29, null, !insn.addr !324
  br i1 %30, label %dec_label_pc_23cc, label %dec_label_pc_2397, !insn.addr !325

dec_label_pc_2397:                                ; preds = %dec_label_pc_2372
  store i8 0, i8* %29, align 1, !insn.addr !326
  br label %dec_label_pc_23cc, !insn.addr !327

dec_label_pc_23c3.thread6:                        ; preds = %dec_label_pc_22a6, %dec_label_pc_228b, %dec_label_pc_2229
  %31 = call i32 @close(i32 %5), !insn.addr !328
  br label %dec_label_pc_23d9

dec_label_pc_23cc:                                ; preds = %dec_label_pc_2397, %dec_label_pc_2372, %dec_label_pc_22d0
  %32 = call i32 @close(i32 %5), !insn.addr !328
  %33 = call i32 @close(i32 %14), !insn.addr !329
  br label %dec_label_pc_23d9, !insn.addr !329

dec_label_pc_23d9:                                ; preds = %dec_label_pc_21d8, %dec_label_pc_23c3.thread6, %dec_label_pc_23cc
  %.pr = load i32, i32* @global_var_5018, align 4
  %34 = icmp eq i32 %.pr, 0, !insn.addr !330
  br i1 %34, label %dec_label_pc_2481, label %dec_label_pc_23e7, !insn.addr !331

dec_label_pc_23e7:                                ; preds = %dec_label_pc_23d9
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !332
  %35 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !333
  %36 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %35, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3089, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !333
  %37 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !334
  br label %dec_label_pc_2481, !insn.addr !334

dec_label_pc_2481:                                ; preds = %dec_label_pc_2113, %dec_label_pc_23e7, %dec_label_pc_23d9
  %38 = call i64 @__readfsqword(i64 40), !insn.addr !335
  %39 = icmp eq i64 %0, %38, !insn.addr !335
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !336
  br i1 %39, label %dec_label_pc_2496, label %dec_label_pc_2491, !insn.addr !336

dec_label_pc_2491:                                ; preds = %dec_label_pc_2481
  call void @__stack_chk_fail(), !insn.addr !337
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !337
  br label %dec_label_pc_2496, !insn.addr !337

dec_label_pc_2496:                                ; preds = %dec_label_pc_2491, %dec_label_pc_2481
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !338

; uselistorder directives
  uselistorder i32 %21, { 1, 0 }
  uselistorder i32 %5, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder i32 (i32)* @close, { 8, 7, 0, 6, 5, 1, 4, 3, 2, 9 }
  uselistorder i8* (i8*, i32)* @strchr, { 0, 1, 3, 2, 5, 4, 6 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32*)* @accept, { 0, 2, 1, 3 }
  uselistorder i32 (i32, i32)* @listen, { 1, 0, 2, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @bind, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 0, 1, 3 }
  uselistorder i32 (i32, i32, i32)* @socket, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_2481, { 1, 2, 0 }
  uselistorder label %dec_label_pc_23d9, { 2, 1, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_2498:
  %rax.0.reg2mem = alloca i64, !insn.addr !339
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !340
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !341
  %1 = load i32, i32* @global_var_5038, align 4, !insn.addr !342
  %2 = icmp eq i32 %1, 0, !insn.addr !343
  br i1 %2, label %dec_label_pc_256a, label %dec_label_pc_2559, !insn.addr !344

dec_label_pc_2559:                                ; preds = %dec_label_pc_2498
  %3 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_3074 to i64*)), !insn.addr !345
  br label %dec_label_pc_258c, !insn.addr !346

dec_label_pc_256a:                                ; preds = %dec_label_pc_2498
  %4 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !347
  store i64 8247343692658534758, i64* %stack_var_-232, align 8, !insn.addr !348
  %5 = add i64 %4, 8, !insn.addr !349
  %6 = inttoptr i64 %5 to i64*, !insn.addr !349
  store i64 32777976880262761, i64* %6, align 8, !insn.addr !349
  br label %dec_label_pc_258c, !insn.addr !349

dec_label_pc_258c:                                ; preds = %dec_label_pc_256a, %dec_label_pc_2559
  %7 = load i32, i32* @global_var_5018, align 4, !insn.addr !350
  %8 = icmp eq i32 %7, 0, !insn.addr !351
  br i1 %8, label %dec_label_pc_262a, label %dec_label_pc_259a, !insn.addr !352

dec_label_pc_259a:                                ; preds = %dec_label_pc_258c
  %9 = bitcast i64* %stack_var_-232 to i8*
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !353
  %10 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !354
  %11 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %10, i32 99, i8* nonnull %9), !insn.addr !354
  %12 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !355
  br label %dec_label_pc_262a, !insn.addr !355

dec_label_pc_262a:                                ; preds = %dec_label_pc_259a, %dec_label_pc_258c
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !356
  %14 = icmp eq i64 %0, %13, !insn.addr !356
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !357
  br i1 %14, label %dec_label_pc_263f, label %dec_label_pc_263a, !insn.addr !357

dec_label_pc_263a:                                ; preds = %dec_label_pc_262a
  call void @__stack_chk_fail(), !insn.addr !358
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !358
  br label %dec_label_pc_263f, !insn.addr !358

dec_label_pc_263f:                                ; preds = %dec_label_pc_263a, %dec_label_pc_262a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !359

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 2, 1, 0, 3 }
  uselistorder i32* @global_var_5038, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_2641:
  %rax.0.reg2mem = alloca i64, !insn.addr !360
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !361
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !362
  %1 = load i32, i32* @global_var_5018, align 4
  %2 = icmp eq i32 %1, 0, !insn.addr !363
  br i1 %2, label %dec_label_pc_27c2, label %dec_label_pc_2732, !insn.addr !364

dec_label_pc_2732:                                ; preds = %dec_label_pc_2641
  %3 = bitcast i64* %stack_var_-232 to i8*
  %4 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !365
  store i64 8247343692658534758, i64* %stack_var_-232, align 8, !insn.addr !366
  %5 = add i64 %4, 8, !insn.addr !367
  %6 = inttoptr i64 %5 to i64*, !insn.addr !367
  store i64 32777976880262761, i64* %6, align 8, !insn.addr !367
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !368
  %7 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !369
  %8 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %7, i32 99, i8* nonnull %3), !insn.addr !369
  %9 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !370
  br label %dec_label_pc_27c2, !insn.addr !370

dec_label_pc_27c2:                                ; preds = %dec_label_pc_2641, %dec_label_pc_2732
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !371
  %11 = icmp eq i64 %0, %10, !insn.addr !371
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !372
  br i1 %11, label %dec_label_pc_27d7, label %dec_label_pc_27d2, !insn.addr !372

dec_label_pc_27d2:                                ; preds = %dec_label_pc_27c2
  call void @__stack_chk_fail(), !insn.addr !373
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !373
  br label %dec_label_pc_27d7, !insn.addr !373

dec_label_pc_27d7:                                ; preds = %dec_label_pc_27d2, %dec_label_pc_27c2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !374

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 1, 0, 2, 3 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 3, 4, 5, 6, 1, 7, 8 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 3, 2, 4, 1, 0, 5 }
  uselistorder i32 99, { 0, 1, 3, 2, 5, 4, 7, 6 }
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i32 0, { 7, 8, 9, 10, 0, 1, 11, 12, 2, 3, 13, 14, 4, 5, 15, 16, 17, 6 }
  uselistorder i32* @global_var_5018, { 5, 4, 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_27c2, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_05_good() local_unnamed_addr {
dec_label_pc_27d9:
  %0 = call i64 @goodB2G1(), !insn.addr !375
  %1 = call i64 @goodB2G2(), !insn.addr !376
  %2 = call i64 @goodG2B1(), !insn.addr !377
  %3 = call i64 @goodG2B2(), !insn.addr !378
  ret i64 %3, !insn.addr !379
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_280c:
  %0 = call i32 @time(i32* null), !insn.addr !380
  call void @srand(i32 %0), !insn.addr !381
  %1 = call i64 @printLine(i64* bitcast ([18 x i8]* @global_var_308c to i64*)), !insn.addr !382
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_05_good(), !insn.addr !383
  %3 = call i64 @printLine(i64* bitcast ([16 x i8]* @global_var_309e to i64*)), !insn.addr !384
  %4 = call i64 @printLine(i64* bitcast ([17 x i8]* @global_var_30ae to i64*)), !insn.addr !385
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_snprintf_05_bad(), !insn.addr !386
  %6 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_30bf to i64*)), !insn.addr !387
  ret i64 0, !insn.addr !388

; uselistorder directives
  uselistorder i64 0, { 12, 0, 47, 48, 1, 49, 50, 2, 51, 52, 3, 20, 21, 53, 54, 4, 55, 56, 13, 22, 23, 6, 5, 17, 7, 8, 18, 24, 25, 9, 19, 26, 27, 28, 29, 30, 31, 10, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 14, 15, 57, 58, 16, 11, 59, 46 }
  uselistorder i64 (i64*)* @printLine, { 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2888:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !389

; uselistorder directives
  uselistorder i32 1, { 22, 50, 49, 24, 52, 51, 25, 40, 43, 55, 54, 53, 26, 41, 44, 58, 57, 56, 27, 42, 45, 61, 60, 59, 28, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 31, 30, 29, 23, 46, 34, 33, 32, 35, 3, 1, 47, 36, 0, 37, 38, 2, 62, 39, 48 }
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
!192 = !{i64 6659}
!193 = !{i64 6674}
!194 = !{i64 6689}
!195 = !{i64 6842}
!196 = !{i64 6848}
!197 = !{i64 6850}
!198 = !{i64 6886}
!199 = !{i64 6913}
!200 = !{i64 6924}
!201 = !{i64 6931}
!202 = !{i64 6957}
!203 = !{i64 6962}
!204 = !{i64 6986}
!205 = !{i64 7021}
!206 = !{i64 7026}
!207 = !{i64 7029}
!208 = !{i64 7048}
!209 = !{i64 7053}
!210 = !{i64 7056}
!211 = !{i64 7080}
!212 = !{i64 7091}
!213 = !{i64 7098}
!214 = !{i64 7119}
!215 = !{i64 7150}
!216 = !{i64 7168}
!217 = !{i64 7193}
!218 = !{i64 7213}
!219 = !{i64 7216}
!220 = !{i64 7234}
!221 = !{i64 7246}
!222 = !{i64 7254}
!223 = !{i64 7263}
!224 = !{i64 7281}
!225 = !{i64 7293}
!226 = !{i64 7301}
!227 = !{i64 7310}
!228 = !{i64 7313}
!229 = !{i64 7342}
!230 = !{i64 7364}
!231 = !{i64 7369}
!232 = !{i64 7375}
!233 = !{i64 7377}
!234 = !{i64 7383}
!235 = !{i64 7510}
!236 = !{i64 7522}
!237 = !{i64 7532}
!238 = !{i64 7541}
!239 = !{i64 7543}
!240 = !{i64 7549}
!241 = !{i64 7550}
!242 = !{i64 7565}
!243 = !{i64 7580}
!244 = !{i64 7733}
!245 = !{i64 7739}
!246 = !{i64 7741}
!247 = !{i64 7777}
!248 = !{i64 7804}
!249 = !{i64 7815}
!250 = !{i64 7822}
!251 = !{i64 7848}
!252 = !{i64 7853}
!253 = !{i64 7877}
!254 = !{i64 7912}
!255 = !{i64 7917}
!256 = !{i64 7920}
!257 = !{i64 7939}
!258 = !{i64 7944}
!259 = !{i64 7947}
!260 = !{i64 7971}
!261 = !{i64 7982}
!262 = !{i64 7989}
!263 = !{i64 8010}
!264 = !{i64 8041}
!265 = !{i64 8059}
!266 = !{i64 8084}
!267 = !{i64 8104}
!268 = !{i64 8107}
!269 = !{i64 8125}
!270 = !{i64 8137}
!271 = !{i64 8145}
!272 = !{i64 8154}
!273 = !{i64 8172}
!274 = !{i64 8184}
!275 = !{i64 8192}
!276 = !{i64 8201}
!277 = !{i64 8204}
!278 = !{i64 8233}
!279 = !{i64 8255}
!280 = !{i64 8260}
!281 = !{i64 8266}
!282 = !{i64 8268}
!283 = !{i64 8280}
!284 = !{i64 8285}
!285 = !{i64 8290}
!286 = !{i64 8427}
!287 = !{i64 8439}
!288 = !{i64 8449}
!289 = !{i64 8458}
!290 = !{i64 8460}
!291 = !{i64 8466}
!292 = !{i64 8467}
!293 = !{i64 8482}
!294 = !{i64 8497}
!295 = !{i64 8656}
!296 = !{i64 8658}
!297 = !{i64 8694}
!298 = !{i64 8721}
!299 = !{i64 8732}
!300 = !{i64 8739}
!301 = !{i64 8765}
!302 = !{i64 8770}
!303 = !{i64 8794}
!304 = !{i64 8829}
!305 = !{i64 8834}
!306 = !{i64 8837}
!307 = !{i64 8856}
!308 = !{i64 8861}
!309 = !{i64 8864}
!310 = !{i64 8888}
!311 = !{i64 8899}
!312 = !{i64 8906}
!313 = !{i64 8927}
!314 = !{i64 8958}
!315 = !{i64 8976}
!316 = !{i64 9001}
!317 = !{i64 9021}
!318 = !{i64 9024}
!319 = !{i64 9042}
!320 = !{i64 9054}
!321 = !{i64 9062}
!322 = !{i64 9071}
!323 = !{i64 9089}
!324 = !{i64 9101}
!325 = !{i64 9109}
!326 = !{i64 9118}
!327 = !{i64 9121}
!328 = !{i64 9150}
!329 = !{i64 9172}
!330 = !{i64 9183}
!331 = !{i64 9185}
!332 = !{i64 9191}
!333 = !{i64 9328}
!334 = !{i64 9340}
!335 = !{i64 9350}
!336 = !{i64 9359}
!337 = !{i64 9361}
!338 = !{i64 9367}
!339 = !{i64 9368}
!340 = !{i64 9383}
!341 = !{i64 9398}
!342 = !{i64 9551}
!343 = !{i64 9557}
!344 = !{i64 9559}
!345 = !{i64 9571}
!346 = !{i64 9576}
!347 = !{i64 9578}
!348 = !{i64 9605}
!349 = !{i64 9608}
!350 = !{i64 9612}
!351 = !{i64 9618}
!352 = !{i64 9620}
!353 = !{i64 9626}
!354 = !{i64 9753}
!355 = !{i64 9765}
!356 = !{i64 9775}
!357 = !{i64 9784}
!358 = !{i64 9786}
!359 = !{i64 9792}
!360 = !{i64 9793}
!361 = !{i64 9808}
!362 = !{i64 9823}
!363 = !{i64 9982}
!364 = !{i64 9984}
!365 = !{i64 9986}
!366 = !{i64 10013}
!367 = !{i64 10016}
!368 = !{i64 10034}
!369 = !{i64 10161}
!370 = !{i64 10173}
!371 = !{i64 10183}
!372 = !{i64 10192}
!373 = !{i64 10194}
!374 = !{i64 10200}
!375 = !{i64 10214}
!376 = !{i64 10224}
!377 = !{i64 10234}
!378 = !{i64 10244}
!379 = !{i64 10251}
!380 = !{i64 10276}
!381 = !{i64 10283}
!382 = !{i64 10298}
!383 = !{i64 10308}
!384 = !{i64 10323}
!385 = !{i64 10338}
!386 = !{i64 10348}
!387 = !{i64 10363}
!388 = !{i64 10374}
!389 = !{i64 10388}
