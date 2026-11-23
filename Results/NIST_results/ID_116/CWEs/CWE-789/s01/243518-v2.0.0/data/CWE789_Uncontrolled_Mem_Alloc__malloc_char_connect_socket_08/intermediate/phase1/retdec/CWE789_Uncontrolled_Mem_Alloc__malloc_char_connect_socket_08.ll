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
@global_var_3078 = constant [10 x i8] c"127.0.0.1\00"
@global_var_3088 = constant [51 x i8] c"Input is less than the length of the source string\00"
@global_var_30bb = constant [21 x i8] c"Benign, fixed string\00"
@global_var_30d0 = constant [64 x i8] c"Input is less than the length of the source string or too large\00"
@global_var_3110 = constant [18 x i8] c"Calling good()...\00"
@global_var_3122 = constant [16 x i8] c"Finished good()\00"
@global_var_3132 = constant [17 x i8] c"Calling bad()...\00"
@global_var_3143 = constant [15 x i8] c"Finished bad()\00"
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

define void @function_11a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_11a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_11b0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_11c0(i8* %s) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_11d0(i32 %wc) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !10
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

define i32 @function_1200(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1210(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1220(i32 %fd) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @close(i32 %fd), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define void @function_1230(i32 %seed) local_unnamed_addr {
dec_label_pc_1230:
  call void @srand(i32 %seed), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_1240(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1250(i8* %cp) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @inet_addr(i8* %cp), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1260(i32* %timer) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @time(i32* %timer), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i64* @function_1270(i32 %size) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i64* @malloc(i32 %size), !insn.addr !20
  ret i64* %0, !insn.addr !20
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

define i32 @function_12a0(i8* %nptr, i8** %endptr, i32 %base) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @strtoul(i8* %nptr, i8** %endptr, i32 %base), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define void @function_12b0(i32 %status) local_unnamed_addr {
dec_label_pc_12b0:
  call void @exit(i32 %status), !insn.addr !24
  ret void, !insn.addr !24
}

define i32 @function_12c0(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i32 @connect(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !25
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
  %3 = call i32 @__libc_start_main(i64 8333, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !29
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

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %0 = icmp eq i64 %arg1, 0, !insn.addr !45
  br i1 %0, label %dec_label_pc_140c, label %dec_label_pc_1400, !insn.addr !46

dec_label_pc_1400:                                ; preds = %dec_label_pc_13e9
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !47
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
  uselistorder i32 (i8*, ...)* @printf, { 1, 7, 0, 11, 8, 9, 12, 10, 6, 5, 4, 3, 2, 13 }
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

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_08_bad() local_unnamed_addr {
dec_label_pc_1a21:
  %rax.0.reg2mem = alloca i64, !insn.addr !194
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !194
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !194
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !195
  %1 = call i64 @staticReturnsTrue(), !insn.addr !196
  %2 = trunc i64 %1 to i32, !insn.addr !197
  %3 = icmp eq i32 %2, 0, !insn.addr !197
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !198
  br i1 %3, label %dec_label_pc_1b36, label %dec_label_pc_1a56, !insn.addr !198

dec_label_pc_1a56:                                ; preds = %dec_label_pc_1a21
  %4 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !199
  %5 = icmp eq i32 %4, -1, !insn.addr !200
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !201
  br i1 %5, label %dec_label_pc_1b36, label %dec_label_pc_1a7e, !insn.addr !201

dec_label_pc_1a7e:                                ; preds = %dec_label_pc_1a56
  %6 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !202
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !203
  %7 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3078, i64 0, i64 0)), !insn.addr !204
  %8 = call i16 @htons(i16 27015), !insn.addr !205
  %9 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !206
  %10 = call i32 @connect(i32 %4, %sockaddr* nonnull %9, i32 16), !insn.addr !206
  %11 = icmp eq i32 %10, -1, !insn.addr !207
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !208
  br i1 %11, label %dec_label_pc_1b2c, label %dec_label_pc_1ad5, !insn.addr !208

dec_label_pc_1ad5:                                ; preds = %dec_label_pc_1a7e
  %12 = call i32 @recv(i32 %4, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !209
  %13 = add i32 %12, 1
  %14 = icmp ult i32 %13, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !210
  br i1 %14, label %dec_label_pc_1b2c, label %dec_label_pc_1afc, !insn.addr !210

dec_label_pc_1afc:                                ; preds = %dec_label_pc_1ad5
  %15 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !211
  %16 = sext i32 %12 to i64, !insn.addr !212
  %17 = add i64 %15, -48, !insn.addr !213
  %18 = add i64 %17, %16, !insn.addr !213
  %19 = inttoptr i64 %18 to i8*, !insn.addr !213
  store i8 0, i8* %19, align 1, !insn.addr !213
  %20 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !214
  %21 = call i32 @strtoul(i8* nonnull %20, i8** null, i32 0), !insn.addr !214
  store i32 %21, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !215
  br label %dec_label_pc_1b2c, !insn.addr !215

dec_label_pc_1b2c:                                ; preds = %dec_label_pc_1a7e, %dec_label_pc_1afc, %dec_label_pc_1ad5
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %22 = call i32 @close(i32 %4), !insn.addr !216
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !216
  br label %dec_label_pc_1b36, !insn.addr !216

dec_label_pc_1b36:                                ; preds = %dec_label_pc_1a56, %dec_label_pc_1b2c, %dec_label_pc_1a21
  %23 = call i64 @staticReturnsTrue(), !insn.addr !217
  %24 = trunc i64 %23 to i32, !insn.addr !218
  %25 = icmp eq i32 %24, 0, !insn.addr !218
  br i1 %25, label %dec_label_pc_1ba5, label %dec_label_pc_1b44, !insn.addr !219

dec_label_pc_1b44:                                ; preds = %dec_label_pc_1b36
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %26 = icmp ult i32 %stack_var_-88.1.reload, 6
  br i1 %26, label %dec_label_pc_1b96, label %dec_label_pc_1b4b, !insn.addr !220

dec_label_pc_1b4b:                                ; preds = %dec_label_pc_1b44
  %27 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !221
  %28 = icmp eq i64* %27, null, !insn.addr !222
  %29 = icmp eq i1 %28, false, !insn.addr !223
  br i1 %29, label %dec_label_pc_1b6c, label %dec_label_pc_1b62, !insn.addr !223

dec_label_pc_1b62:                                ; preds = %dec_label_pc_1b4b
  call void @exit(i32 -1), !insn.addr !224
  unreachable, !insn.addr !224

dec_label_pc_1b6c:                                ; preds = %dec_label_pc_1b4b
  %30 = ptrtoint i64* %27 to i64, !insn.addr !221
  %31 = bitcast i64* %27 to i32*, !insn.addr !225
  store i32 1819043176, i32* %31, align 4, !insn.addr !225
  %32 = add i64 %30, 4, !insn.addr !226
  %33 = inttoptr i64 %32 to i16*, !insn.addr !226
  store i16 111, i16* %33, align 2, !insn.addr !226
  %34 = call i64 @printLine(i64 %30), !insn.addr !227
  call void @free(i64* %27), !insn.addr !228
  br label %dec_label_pc_1ba5, !insn.addr !229

dec_label_pc_1b96:                                ; preds = %dec_label_pc_1b44
  %35 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3088 to i64)), !insn.addr !230
  br label %dec_label_pc_1ba5, !insn.addr !230

dec_label_pc_1ba5:                                ; preds = %dec_label_pc_1b96, %dec_label_pc_1b6c, %dec_label_pc_1b36
  %36 = call i64 @__readfsqword(i64 40), !insn.addr !231
  %37 = icmp eq i64 %0, %36, !insn.addr !231
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !232
  br i1 %37, label %dec_label_pc_1bba, label %dec_label_pc_1bb5, !insn.addr !232

dec_label_pc_1bb5:                                ; preds = %dec_label_pc_1ba5
  call void @__stack_chk_fail(), !insn.addr !233
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !233
  br label %dec_label_pc_1bba, !insn.addr !233

dec_label_pc_1bba:                                ; preds = %dec_label_pc_1bb5, %dec_label_pc_1ba5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !234

; uselistorder directives
  uselistorder i64* %27, { 0, 1, 3, 2 }
  uselistorder i32 %12, { 1, 0 }
  uselistorder i32 %4, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1b36, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1b2c, { 1, 2, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1bbc:
  %rax.0.reg2mem = alloca i64, !insn.addr !235
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !235
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !235
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !236
  %1 = call i64 @staticReturnsTrue(), !insn.addr !237
  %2 = trunc i64 %1 to i32, !insn.addr !238
  %3 = icmp eq i32 %2, 0, !insn.addr !238
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !239
  br i1 %3, label %dec_label_pc_1cd1, label %dec_label_pc_1bf1, !insn.addr !239

dec_label_pc_1bf1:                                ; preds = %dec_label_pc_1bbc
  %4 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !240
  %5 = icmp eq i32 %4, -1, !insn.addr !241
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !242
  br i1 %5, label %dec_label_pc_1cd1, label %dec_label_pc_1c19, !insn.addr !242

dec_label_pc_1c19:                                ; preds = %dec_label_pc_1bf1
  %6 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !243
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !244
  %7 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3078, i64 0, i64 0)), !insn.addr !245
  %8 = call i16 @htons(i16 27015), !insn.addr !246
  %9 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !247
  %10 = call i32 @connect(i32 %4, %sockaddr* nonnull %9, i32 16), !insn.addr !247
  %11 = icmp eq i32 %10, -1, !insn.addr !248
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !249
  br i1 %11, label %dec_label_pc_1cc7, label %dec_label_pc_1c70, !insn.addr !249

dec_label_pc_1c70:                                ; preds = %dec_label_pc_1c19
  %12 = call i32 @recv(i32 %4, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !250
  %13 = add i32 %12, 1
  %14 = icmp ult i32 %13, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !251
  br i1 %14, label %dec_label_pc_1cc7, label %dec_label_pc_1c97, !insn.addr !251

dec_label_pc_1c97:                                ; preds = %dec_label_pc_1c70
  %15 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !252
  %16 = sext i32 %12 to i64, !insn.addr !253
  %17 = add i64 %15, -48, !insn.addr !254
  %18 = add i64 %17, %16, !insn.addr !254
  %19 = inttoptr i64 %18 to i8*, !insn.addr !254
  store i8 0, i8* %19, align 1, !insn.addr !254
  %20 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !255
  %21 = call i32 @strtoul(i8* nonnull %20, i8** null, i32 0), !insn.addr !255
  store i32 %21, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !256
  br label %dec_label_pc_1cc7, !insn.addr !256

dec_label_pc_1cc7:                                ; preds = %dec_label_pc_1c19, %dec_label_pc_1c97, %dec_label_pc_1c70
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %22 = call i32 @close(i32 %4), !insn.addr !257
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !257
  br label %dec_label_pc_1cd1, !insn.addr !257

dec_label_pc_1cd1:                                ; preds = %dec_label_pc_1bf1, %dec_label_pc_1cc7, %dec_label_pc_1bbc
  %23 = call i64 @staticReturnsFalse(), !insn.addr !258
  %24 = trunc i64 %23 to i32, !insn.addr !259
  %25 = icmp eq i32 %24, 0, !insn.addr !259
  br i1 %25, label %dec_label_pc_1cf0, label %dec_label_pc_1cdf, !insn.addr !260

dec_label_pc_1cdf:                                ; preds = %dec_label_pc_1cd1
  %26 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30bb to i64)), !insn.addr !261
  br label %dec_label_pc_1d58, !insn.addr !262

dec_label_pc_1cf0:                                ; preds = %dec_label_pc_1cd1
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %stack_var_-88.1.off = add i32 %stack_var_-88.1.reload, -6
  %27 = icmp ult i32 %stack_var_-88.1.off, 94
  br i1 %27, label %dec_label_pc_1cfe, label %dec_label_pc_1d49, !insn.addr !263

dec_label_pc_1cfe:                                ; preds = %dec_label_pc_1cf0
  %28 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !264
  %29 = icmp eq i64* %28, null, !insn.addr !265
  %30 = icmp eq i1 %29, false, !insn.addr !266
  br i1 %30, label %dec_label_pc_1d1f, label %dec_label_pc_1d15, !insn.addr !266

dec_label_pc_1d15:                                ; preds = %dec_label_pc_1cfe
  call void @exit(i32 -1), !insn.addr !267
  unreachable, !insn.addr !267

dec_label_pc_1d1f:                                ; preds = %dec_label_pc_1cfe
  %31 = ptrtoint i64* %28 to i64, !insn.addr !264
  %32 = bitcast i64* %28 to i32*, !insn.addr !268
  store i32 1819043176, i32* %32, align 4, !insn.addr !268
  %33 = add i64 %31, 4, !insn.addr !269
  %34 = inttoptr i64 %33 to i16*, !insn.addr !269
  store i16 111, i16* %34, align 2, !insn.addr !269
  %35 = call i64 @printLine(i64 %31), !insn.addr !270
  call void @free(i64* %28), !insn.addr !271
  br label %dec_label_pc_1d58, !insn.addr !272

dec_label_pc_1d49:                                ; preds = %dec_label_pc_1cf0
  %36 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_30d0 to i64)), !insn.addr !273
  br label %dec_label_pc_1d58, !insn.addr !273

dec_label_pc_1d58:                                ; preds = %dec_label_pc_1d49, %dec_label_pc_1d1f, %dec_label_pc_1cdf
  %37 = call i64 @__readfsqword(i64 40), !insn.addr !274
  %38 = icmp eq i64 %0, %37, !insn.addr !274
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !275
  br i1 %38, label %dec_label_pc_1d6d, label %dec_label_pc_1d68, !insn.addr !275

dec_label_pc_1d68:                                ; preds = %dec_label_pc_1d58
  call void @__stack_chk_fail(), !insn.addr !276
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !276
  br label %dec_label_pc_1d6d, !insn.addr !276

dec_label_pc_1d6d:                                ; preds = %dec_label_pc_1d68, %dec_label_pc_1d58
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !277

; uselistorder directives
  uselistorder i64* %28, { 0, 1, 3, 2 }
  uselistorder i32 %12, { 1, 0 }
  uselistorder i32 %4, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1cd1, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1cc7, { 1, 2, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1d6f:
  %rax.0.reg2mem = alloca i64, !insn.addr !278
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !278
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !278
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !279
  %1 = call i64 @staticReturnsTrue(), !insn.addr !280
  %2 = trunc i64 %1 to i32, !insn.addr !281
  %3 = icmp eq i32 %2, 0, !insn.addr !281
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !282
  br i1 %3, label %dec_label_pc_1e84, label %dec_label_pc_1da4, !insn.addr !282

dec_label_pc_1da4:                                ; preds = %dec_label_pc_1d6f
  %4 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !283
  %5 = icmp eq i32 %4, -1, !insn.addr !284
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !285
  br i1 %5, label %dec_label_pc_1e84, label %dec_label_pc_1dcc, !insn.addr !285

dec_label_pc_1dcc:                                ; preds = %dec_label_pc_1da4
  %6 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !286
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !287
  %7 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3078, i64 0, i64 0)), !insn.addr !288
  %8 = call i16 @htons(i16 27015), !insn.addr !289
  %9 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !290
  %10 = call i32 @connect(i32 %4, %sockaddr* nonnull %9, i32 16), !insn.addr !290
  %11 = icmp eq i32 %10, -1, !insn.addr !291
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !292
  br i1 %11, label %dec_label_pc_1e7a, label %dec_label_pc_1e23, !insn.addr !292

dec_label_pc_1e23:                                ; preds = %dec_label_pc_1dcc
  %12 = call i32 @recv(i32 %4, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !293
  %13 = add i32 %12, 1
  %14 = icmp ult i32 %13, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !294
  br i1 %14, label %dec_label_pc_1e7a, label %dec_label_pc_1e4a, !insn.addr !294

dec_label_pc_1e4a:                                ; preds = %dec_label_pc_1e23
  %15 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !295
  %16 = sext i32 %12 to i64, !insn.addr !296
  %17 = add i64 %15, -48, !insn.addr !297
  %18 = add i64 %17, %16, !insn.addr !297
  %19 = inttoptr i64 %18 to i8*, !insn.addr !297
  store i8 0, i8* %19, align 1, !insn.addr !297
  %20 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !298
  %21 = call i32 @strtoul(i8* nonnull %20, i8** null, i32 0), !insn.addr !298
  store i32 %21, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !299
  br label %dec_label_pc_1e7a, !insn.addr !299

dec_label_pc_1e7a:                                ; preds = %dec_label_pc_1dcc, %dec_label_pc_1e4a, %dec_label_pc_1e23
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %22 = call i32 @close(i32 %4), !insn.addr !300
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !300
  br label %dec_label_pc_1e84, !insn.addr !300

dec_label_pc_1e84:                                ; preds = %dec_label_pc_1da4, %dec_label_pc_1e7a, %dec_label_pc_1d6f
  %23 = call i64 @staticReturnsTrue(), !insn.addr !301
  %24 = trunc i64 %23 to i32, !insn.addr !302
  %25 = icmp eq i32 %24, 0, !insn.addr !302
  br i1 %25, label %dec_label_pc_1efa, label %dec_label_pc_1e92, !insn.addr !303

dec_label_pc_1e92:                                ; preds = %dec_label_pc_1e84
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %stack_var_-88.1.off = add i32 %stack_var_-88.1.reload, -6
  %26 = icmp ult i32 %stack_var_-88.1.off, 94
  br i1 %26, label %dec_label_pc_1ea0, label %dec_label_pc_1eeb, !insn.addr !304

dec_label_pc_1ea0:                                ; preds = %dec_label_pc_1e92
  %27 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !305
  %28 = icmp eq i64* %27, null, !insn.addr !306
  %29 = icmp eq i1 %28, false, !insn.addr !307
  br i1 %29, label %dec_label_pc_1ec1, label %dec_label_pc_1eb7, !insn.addr !307

dec_label_pc_1eb7:                                ; preds = %dec_label_pc_1ea0
  call void @exit(i32 -1), !insn.addr !308
  unreachable, !insn.addr !308

dec_label_pc_1ec1:                                ; preds = %dec_label_pc_1ea0
  %30 = ptrtoint i64* %27 to i64, !insn.addr !305
  %31 = bitcast i64* %27 to i32*, !insn.addr !309
  store i32 1819043176, i32* %31, align 4, !insn.addr !309
  %32 = add i64 %30, 4, !insn.addr !310
  %33 = inttoptr i64 %32 to i16*, !insn.addr !310
  store i16 111, i16* %33, align 2, !insn.addr !310
  %34 = call i64 @printLine(i64 %30), !insn.addr !311
  call void @free(i64* %27), !insn.addr !312
  br label %dec_label_pc_1efa, !insn.addr !313

dec_label_pc_1eeb:                                ; preds = %dec_label_pc_1e92
  %35 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_30d0 to i64)), !insn.addr !314
  br label %dec_label_pc_1efa, !insn.addr !314

dec_label_pc_1efa:                                ; preds = %dec_label_pc_1eeb, %dec_label_pc_1ec1, %dec_label_pc_1e84
  %36 = call i64 @__readfsqword(i64 40), !insn.addr !315
  %37 = icmp eq i64 %0, %36, !insn.addr !315
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !316
  br i1 %37, label %dec_label_pc_1f0f, label %dec_label_pc_1f0a, !insn.addr !316

dec_label_pc_1f0a:                                ; preds = %dec_label_pc_1efa
  call void @__stack_chk_fail(), !insn.addr !317
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !317
  br label %dec_label_pc_1f0f, !insn.addr !317

dec_label_pc_1f0f:                                ; preds = %dec_label_pc_1f0a, %dec_label_pc_1efa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !318

; uselistorder directives
  uselistorder i64* %27, { 0, 1, 3, 2 }
  uselistorder i32 %12, { 1, 0 }
  uselistorder i32 %4, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 2, 1, 3 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, i8**, i32)* @strtoul, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @connect, { 1, 0, 2, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @inet_addr, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32, i32)* @socket, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder label %dec_label_pc_1e84, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1e7a, { 1, 2, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_1f11:
  %rax.0.reg2mem = alloca i64, !insn.addr !319
  %stack_var_-24.0.reg2mem = alloca i32, !insn.addr !319
  %0 = call i64 @staticReturnsFalse(), !insn.addr !320
  %1 = trunc i64 %0 to i32, !insn.addr !321
  %2 = icmp eq i32 %1, 0, !insn.addr !321
  store i32 20, i32* %stack_var_-24.0.reg2mem, !insn.addr !322
  br i1 %2, label %dec_label_pc_1f4c, label %dec_label_pc_1f33, !insn.addr !322

dec_label_pc_1f33:                                ; preds = %dec_label_pc_1f11
  %3 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30bb to i64)), !insn.addr !323
  store i32 0, i32* %stack_var_-24.0.reg2mem, !insn.addr !324
  br label %dec_label_pc_1f4c, !insn.addr !324

dec_label_pc_1f4c:                                ; preds = %dec_label_pc_1f11, %dec_label_pc_1f33
  %4 = call i64 @staticReturnsTrue(), !insn.addr !325
  %5 = trunc i64 %4 to i32, !insn.addr !326
  %6 = icmp eq i32 %5, 0, !insn.addr !326
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !327
  br i1 %6, label %dec_label_pc_1fbb, label %dec_label_pc_1f5a, !insn.addr !327

dec_label_pc_1f5a:                                ; preds = %dec_label_pc_1f4c
  %stack_var_-24.0.reload = load i32, i32* %stack_var_-24.0.reg2mem
  %7 = icmp ult i32 %stack_var_-24.0.reload, 6
  br i1 %7, label %dec_label_pc_1fac, label %dec_label_pc_1f61, !insn.addr !328

dec_label_pc_1f61:                                ; preds = %dec_label_pc_1f5a
  %8 = call i64* @malloc(i32 %stack_var_-24.0.reload), !insn.addr !329
  %9 = icmp eq i64* %8, null, !insn.addr !330
  %10 = icmp eq i1 %9, false, !insn.addr !331
  br i1 %10, label %dec_label_pc_1f82, label %dec_label_pc_1f78, !insn.addr !331

dec_label_pc_1f78:                                ; preds = %dec_label_pc_1f61
  call void @exit(i32 -1), !insn.addr !332
  unreachable, !insn.addr !332

dec_label_pc_1f82:                                ; preds = %dec_label_pc_1f61
  %11 = ptrtoint i64* %8 to i64, !insn.addr !329
  %12 = bitcast i64* %8 to i32*, !insn.addr !333
  store i32 1819043176, i32* %12, align 4, !insn.addr !333
  %13 = add i64 %11, 4, !insn.addr !334
  %14 = inttoptr i64 %13 to i16*, !insn.addr !334
  store i16 111, i16* %14, align 2, !insn.addr !334
  %15 = call i64 @printLine(i64 %11), !insn.addr !335
  call void @free(i64* %8), !insn.addr !336
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !337
  br label %dec_label_pc_1fbb, !insn.addr !337

dec_label_pc_1fac:                                ; preds = %dec_label_pc_1f5a
  %16 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3088 to i64)), !insn.addr !338
  store i64 %16, i64* %rax.0.reg2mem, !insn.addr !338
  br label %dec_label_pc_1fbb, !insn.addr !338

dec_label_pc_1fbb:                                ; preds = %dec_label_pc_1fac, %dec_label_pc_1f82, %dec_label_pc_1f4c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !339

; uselistorder directives
  uselistorder i64* %8, { 0, 1, 3, 2 }
  uselistorder i32* %stack_var_-24.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64 ()* @staticReturnsFalse, { 1, 0 }
  uselistorder label %dec_label_pc_1f4c, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_1fbe:
  %rax.0.reg2mem = alloca i64, !insn.addr !340
  %0 = call i64 @staticReturnsTrue(), !insn.addr !341
  %1 = call i64 @staticReturnsTrue(), !insn.addr !342
  %2 = trunc i64 %1 to i32, !insn.addr !343
  %3 = icmp eq i32 %2, 0, !insn.addr !343
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !344
  br i1 %3, label %dec_label_pc_2057, label %dec_label_pc_1ff6, !insn.addr !344

dec_label_pc_1ff6:                                ; preds = %dec_label_pc_1fbe
  %4 = trunc i64 %0 to i32, !insn.addr !345
  %5 = icmp eq i32 %4, 0, !insn.addr !345
  br i1 %5, label %dec_label_pc_2048, label %dec_label_pc_1ffd, !insn.addr !346

dec_label_pc_1ffd:                                ; preds = %dec_label_pc_1ff6
  %spec.select = select i1 %5, i32 0, i32 20
  %6 = call i64* @malloc(i32 %spec.select), !insn.addr !347
  %7 = icmp eq i64* %6, null, !insn.addr !348
  %8 = icmp eq i1 %7, false, !insn.addr !349
  br i1 %8, label %dec_label_pc_201e, label %dec_label_pc_2014, !insn.addr !349

dec_label_pc_2014:                                ; preds = %dec_label_pc_1ffd
  call void @exit(i32 -1), !insn.addr !350
  unreachable, !insn.addr !350

dec_label_pc_201e:                                ; preds = %dec_label_pc_1ffd
  %9 = ptrtoint i64* %6 to i64, !insn.addr !347
  %10 = bitcast i64* %6 to i32*, !insn.addr !351
  store i32 1819043176, i32* %10, align 4, !insn.addr !351
  %11 = add i64 %9, 4, !insn.addr !352
  %12 = inttoptr i64 %11 to i16*, !insn.addr !352
  store i16 111, i16* %12, align 2, !insn.addr !352
  %13 = call i64 @printLine(i64 %9), !insn.addr !353
  call void @free(i64* %6), !insn.addr !354
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !355
  br label %dec_label_pc_2057, !insn.addr !355

dec_label_pc_2048:                                ; preds = %dec_label_pc_1ff6
  %14 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3088 to i64)), !insn.addr !356
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !356
  br label %dec_label_pc_2057, !insn.addr !356

dec_label_pc_2057:                                ; preds = %dec_label_pc_2048, %dec_label_pc_201e, %dec_label_pc_1fbe
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !357

; uselistorder directives
  uselistorder i64* %6, { 0, 1, 3, 2 }
  uselistorder i1 %5, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder void (i64*)* @free, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 4, { 1, 2, 3, 4, 5, 0, 6 }
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 -1, { 0, 1, 4, 2, 3, 7, 5, 6, 10, 8, 9 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 8, 0, 9, 10, 1, 11 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 20, { 1, 0 }
  uselistorder i32 0, { 13, 24, 23, 25, 0, 26, 27, 14, 4, 15, 3, 16, 1, 2, 28, 29, 17, 8, 18, 7, 19, 5, 6, 30, 31, 20, 12, 21, 11, 22, 9, 10, 32, 33, 34 }
  uselistorder i64 ()* @staticReturnsTrue, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_08_good() local_unnamed_addr {
dec_label_pc_205a:
  %0 = call i64 @goodB2G1(), !insn.addr !358
  %1 = call i64 @goodB2G2(), !insn.addr !359
  %2 = call i64 @goodG2B1(), !insn.addr !360
  %3 = call i64 @goodG2B2(), !insn.addr !361
  ret i64 %3, !insn.addr !362
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_208d:
  %0 = call i32 @time(i32* null), !insn.addr !363
  call void @srand(i32 %0), !insn.addr !364
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3110 to i64)), !insn.addr !365
  %2 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_08_good(), !insn.addr !366
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3122 to i64)), !insn.addr !367
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_3132 to i64)), !insn.addr !368
  %5 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_08_bad(), !insn.addr !369
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3143 to i64)), !insn.addr !370
  ret i64 0, !insn.addr !371

; uselistorder directives
  uselistorder i64 0, { 10, 0, 1, 2, 19, 20, 11, 12, 21, 22, 4, 3, 16, 5, 6, 17, 23, 24, 7, 18, 25, 26, 27, 28, 29, 30, 8, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 13, 14, 46, 47, 48, 15, 9, 49, 45 }
  uselistorder i64 (i64)* @printLine, { 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2108:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !372

; uselistorder directives
  uselistorder i32 1, { 22, 24, 26, 25, 47, 50, 57, 56, 55, 29, 28, 27, 48, 51, 60, 59, 58, 32, 31, 30, 49, 52, 63, 62, 61, 35, 34, 33, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 38, 37, 36, 23, 53, 41, 40, 39, 42, 3, 1, 54, 43, 0, 44, 45, 2, 64, 46 }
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

declare i32 @inet_addr(i8*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @strtoul(i8*, i8**, i32) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @connect(i32, %sockaddr*, i32) local_unnamed_addr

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
!195 = !{i64 6701}
!196 = !{i64 6729}
!197 = !{i64 6734}
!198 = !{i64 6736}
!199 = !{i64 6764}
!200 = !{i64 6772}
!201 = !{i64 6776}
!202 = !{i64 6799}
!203 = !{i64 6804}
!204 = !{i64 6820}
!205 = !{i64 6833}
!206 = !{i64 6859}
!207 = !{i64 6864}
!208 = !{i64 6867}
!209 = !{i64 6888}
!210 = !{i64 6900}
!211 = !{i64 6694}
!212 = !{i64 6911}
!213 = !{i64 6913}
!214 = !{i64 6935}
!215 = !{i64 6944}
!216 = !{i64 6961}
!217 = !{i64 6971}
!218 = !{i64 6976}
!219 = !{i64 6978}
!220 = !{i64 6985}
!221 = !{i64 6994}
!222 = !{i64 7003}
!223 = !{i64 7008}
!224 = !{i64 7015}
!225 = !{i64 7024}
!226 = !{i64 7030}
!227 = !{i64 7043}
!228 = !{i64 7055}
!229 = !{i64 7060}
!230 = !{i64 7072}
!231 = !{i64 7082}
!232 = !{i64 7091}
!233 = !{i64 7093}
!234 = !{i64 7099}
!235 = !{i64 7100}
!236 = !{i64 7112}
!237 = !{i64 7140}
!238 = !{i64 7145}
!239 = !{i64 7147}
!240 = !{i64 7175}
!241 = !{i64 7183}
!242 = !{i64 7187}
!243 = !{i64 7210}
!244 = !{i64 7215}
!245 = !{i64 7231}
!246 = !{i64 7244}
!247 = !{i64 7270}
!248 = !{i64 7275}
!249 = !{i64 7278}
!250 = !{i64 7299}
!251 = !{i64 7311}
!252 = !{i64 7105}
!253 = !{i64 7322}
!254 = !{i64 7324}
!255 = !{i64 7346}
!256 = !{i64 7355}
!257 = !{i64 7372}
!258 = !{i64 7382}
!259 = !{i64 7387}
!260 = !{i64 7389}
!261 = !{i64 7401}
!262 = !{i64 7406}
!263 = !{i64 7413}
!264 = !{i64 7429}
!265 = !{i64 7438}
!266 = !{i64 7443}
!267 = !{i64 7450}
!268 = !{i64 7459}
!269 = !{i64 7465}
!270 = !{i64 7478}
!271 = !{i64 7490}
!272 = !{i64 7495}
!273 = !{i64 7507}
!274 = !{i64 7517}
!275 = !{i64 7526}
!276 = !{i64 7528}
!277 = !{i64 7534}
!278 = !{i64 7535}
!279 = !{i64 7547}
!280 = !{i64 7575}
!281 = !{i64 7580}
!282 = !{i64 7582}
!283 = !{i64 7610}
!284 = !{i64 7618}
!285 = !{i64 7622}
!286 = !{i64 7645}
!287 = !{i64 7650}
!288 = !{i64 7666}
!289 = !{i64 7679}
!290 = !{i64 7705}
!291 = !{i64 7710}
!292 = !{i64 7713}
!293 = !{i64 7734}
!294 = !{i64 7746}
!295 = !{i64 7540}
!296 = !{i64 7757}
!297 = !{i64 7759}
!298 = !{i64 7781}
!299 = !{i64 7790}
!300 = !{i64 7807}
!301 = !{i64 7817}
!302 = !{i64 7822}
!303 = !{i64 7824}
!304 = !{i64 7831}
!305 = !{i64 7847}
!306 = !{i64 7856}
!307 = !{i64 7861}
!308 = !{i64 7868}
!309 = !{i64 7877}
!310 = !{i64 7883}
!311 = !{i64 7896}
!312 = !{i64 7908}
!313 = !{i64 7913}
!314 = !{i64 7925}
!315 = !{i64 7935}
!316 = !{i64 7944}
!317 = !{i64 7946}
!318 = !{i64 7952}
!319 = !{i64 7953}
!320 = !{i64 7978}
!321 = !{i64 7983}
!322 = !{i64 7985}
!323 = !{i64 7997}
!324 = !{i64 8002}
!325 = !{i64 8017}
!326 = !{i64 8022}
!327 = !{i64 8024}
!328 = !{i64 8031}
!329 = !{i64 8040}
!330 = !{i64 8049}
!331 = !{i64 8054}
!332 = !{i64 8061}
!333 = !{i64 8070}
!334 = !{i64 8076}
!335 = !{i64 8089}
!336 = !{i64 8101}
!337 = !{i64 8106}
!338 = !{i64 8118}
!339 = !{i64 8125}
!340 = !{i64 8126}
!341 = !{i64 8151}
!342 = !{i64 8173}
!343 = !{i64 8178}
!344 = !{i64 8180}
!345 = !{i64 8156}
!346 = !{i64 8187}
!347 = !{i64 8196}
!348 = !{i64 8205}
!349 = !{i64 8210}
!350 = !{i64 8217}
!351 = !{i64 8226}
!352 = !{i64 8232}
!353 = !{i64 8245}
!354 = !{i64 8257}
!355 = !{i64 8262}
!356 = !{i64 8274}
!357 = !{i64 8281}
!358 = !{i64 8295}
!359 = !{i64 8305}
!360 = !{i64 8315}
!361 = !{i64 8325}
!362 = !{i64 8332}
!363 = !{i64 8357}
!364 = !{i64 8364}
!365 = !{i64 8379}
!366 = !{i64 8389}
!367 = !{i64 8404}
!368 = !{i64 8419}
!369 = !{i64 8429}
!370 = !{i64 8444}
!371 = !{i64 8455}
!372 = !{i64 8468}
