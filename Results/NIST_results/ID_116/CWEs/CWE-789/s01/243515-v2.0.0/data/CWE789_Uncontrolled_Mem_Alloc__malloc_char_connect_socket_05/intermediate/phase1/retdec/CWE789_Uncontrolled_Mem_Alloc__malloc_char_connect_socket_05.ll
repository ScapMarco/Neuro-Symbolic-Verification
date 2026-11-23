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
  %3 = call i32 @__libc_start_main(i64 8263, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !29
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
  uselistorder i32 (i8*, ...)* @printf, { 0, 7, 11, 8, 9, 12, 10, 6, 5, 4, 3, 2, 1, 13 }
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

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_05_bad() local_unnamed_addr {
dec_label_pc_1a03:
  %rax.0.reg2mem = alloca i64, !insn.addr !192
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !192
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !192
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !193
  %1 = load i32, i32* inttoptr (i64 20504 to i32*), align 8, !insn.addr !194
  %2 = icmp eq i32 %1, 0, !insn.addr !195
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !196
  br i1 %2, label %dec_label_pc_1b14, label %dec_label_pc_1a34, !insn.addr !196

dec_label_pc_1a34:                                ; preds = %dec_label_pc_1a03
  %3 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !197
  %4 = icmp eq i32 %3, -1, !insn.addr !198
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !199
  br i1 %4, label %dec_label_pc_1b14, label %dec_label_pc_1a5c, !insn.addr !199

dec_label_pc_1a5c:                                ; preds = %dec_label_pc_1a34
  %5 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !200
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !201
  %6 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3078, i64 0, i64 0)), !insn.addr !202
  %7 = call i16 @htons(i16 27015), !insn.addr !203
  %8 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !204
  %9 = call i32 @connect(i32 %3, %sockaddr* nonnull %8, i32 16), !insn.addr !204
  %10 = icmp eq i32 %9, -1, !insn.addr !205
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !206
  br i1 %10, label %dec_label_pc_1b0a, label %dec_label_pc_1ab3, !insn.addr !206

dec_label_pc_1ab3:                                ; preds = %dec_label_pc_1a5c
  %11 = call i32 @recv(i32 %3, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !207
  %12 = add i32 %11, 1
  %13 = icmp ult i32 %12, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !208
  br i1 %13, label %dec_label_pc_1b0a, label %dec_label_pc_1ada, !insn.addr !208

dec_label_pc_1ada:                                ; preds = %dec_label_pc_1ab3
  %14 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !209
  %15 = sext i32 %11 to i64, !insn.addr !210
  %16 = add i64 %14, -48, !insn.addr !211
  %17 = add i64 %16, %15, !insn.addr !211
  %18 = inttoptr i64 %17 to i8*, !insn.addr !211
  store i8 0, i8* %18, align 1, !insn.addr !211
  %19 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !212
  %20 = call i32 @strtoul(i8* nonnull %19, i8** null, i32 0), !insn.addr !212
  store i32 %20, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !213
  br label %dec_label_pc_1b0a, !insn.addr !213

dec_label_pc_1b0a:                                ; preds = %dec_label_pc_1a5c, %dec_label_pc_1ada, %dec_label_pc_1ab3
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %21 = call i32 @close(i32 %3), !insn.addr !214
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !214
  br label %dec_label_pc_1b14, !insn.addr !214

dec_label_pc_1b14:                                ; preds = %dec_label_pc_1a34, %dec_label_pc_1b0a, %dec_label_pc_1a03
  %22 = load i32, i32* @global_var_5018, align 4, !insn.addr !215
  %23 = icmp eq i32 %22, 0, !insn.addr !216
  br i1 %23, label %dec_label_pc_1b7f, label %dec_label_pc_1b1e, !insn.addr !217

dec_label_pc_1b1e:                                ; preds = %dec_label_pc_1b14
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %24 = icmp ult i32 %stack_var_-88.1.reload, 6
  br i1 %24, label %dec_label_pc_1b70, label %dec_label_pc_1b25, !insn.addr !218

dec_label_pc_1b25:                                ; preds = %dec_label_pc_1b1e
  %25 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !219
  %26 = icmp eq i64* %25, null, !insn.addr !220
  %27 = icmp eq i1 %26, false, !insn.addr !221
  br i1 %27, label %dec_label_pc_1b46, label %dec_label_pc_1b3c, !insn.addr !221

dec_label_pc_1b3c:                                ; preds = %dec_label_pc_1b25
  call void @exit(i32 -1), !insn.addr !222
  unreachable, !insn.addr !222

dec_label_pc_1b46:                                ; preds = %dec_label_pc_1b25
  %28 = ptrtoint i64* %25 to i64, !insn.addr !219
  %29 = bitcast i64* %25 to i32*, !insn.addr !223
  store i32 1819043176, i32* %29, align 4, !insn.addr !223
  %30 = add i64 %28, 4, !insn.addr !224
  %31 = inttoptr i64 %30 to i16*, !insn.addr !224
  store i16 111, i16* %31, align 2, !insn.addr !224
  %32 = call i64 @printLine(i64 %28), !insn.addr !225
  call void @free(i64* %25), !insn.addr !226
  br label %dec_label_pc_1b7f, !insn.addr !227

dec_label_pc_1b70:                                ; preds = %dec_label_pc_1b1e
  %33 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3088 to i64)), !insn.addr !228
  br label %dec_label_pc_1b7f, !insn.addr !228

dec_label_pc_1b7f:                                ; preds = %dec_label_pc_1b70, %dec_label_pc_1b46, %dec_label_pc_1b14
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !229
  %35 = icmp eq i64 %0, %34, !insn.addr !229
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !230
  br i1 %35, label %dec_label_pc_1b94, label %dec_label_pc_1b8f, !insn.addr !230

dec_label_pc_1b8f:                                ; preds = %dec_label_pc_1b7f
  call void @__stack_chk_fail(), !insn.addr !231
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !231
  br label %dec_label_pc_1b94, !insn.addr !231

dec_label_pc_1b94:                                ; preds = %dec_label_pc_1b8f, %dec_label_pc_1b7f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !232

; uselistorder directives
  uselistorder i64* %25, { 0, 1, 3, 2 }
  uselistorder i32 %11, { 1, 0 }
  uselistorder i32 %3, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1b14, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1b0a, { 1, 2, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1b96:
  %rax.0.reg2mem = alloca i64, !insn.addr !233
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !233
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !233
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !234
  %1 = load i32, i32* @global_var_5018, align 4, !insn.addr !235
  %2 = icmp eq i32 %1, 0, !insn.addr !236
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !237
  br i1 %2, label %dec_label_pc_1ca7, label %dec_label_pc_1bc7, !insn.addr !237

dec_label_pc_1bc7:                                ; preds = %dec_label_pc_1b96
  %3 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !238
  %4 = icmp eq i32 %3, -1, !insn.addr !239
  store i32 0, i32* %stack_var_-88.1.reg2mem, !insn.addr !240
  br i1 %4, label %dec_label_pc_1ca7, label %dec_label_pc_1bef, !insn.addr !240

dec_label_pc_1bef:                                ; preds = %dec_label_pc_1bc7
  %5 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !241
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !242
  %6 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3078, i64 0, i64 0)), !insn.addr !243
  %7 = call i16 @htons(i16 27015), !insn.addr !244
  %8 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !245
  %9 = call i32 @connect(i32 %3, %sockaddr* nonnull %8, i32 16), !insn.addr !245
  %10 = icmp eq i32 %9, -1, !insn.addr !246
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !247
  br i1 %10, label %dec_label_pc_1c9d, label %dec_label_pc_1c46, !insn.addr !247

dec_label_pc_1c46:                                ; preds = %dec_label_pc_1bef
  %11 = call i32 @recv(i32 %3, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !248
  %12 = add i32 %11, 1
  %13 = icmp ult i32 %12, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !249
  br i1 %13, label %dec_label_pc_1c9d, label %dec_label_pc_1c6d, !insn.addr !249

dec_label_pc_1c6d:                                ; preds = %dec_label_pc_1c46
  %14 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !250
  %15 = sext i32 %11 to i64, !insn.addr !251
  %16 = add i64 %14, -48, !insn.addr !252
  %17 = add i64 %16, %15, !insn.addr !252
  %18 = inttoptr i64 %17 to i8*, !insn.addr !252
  store i8 0, i8* %18, align 1, !insn.addr !252
  %19 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !253
  %20 = call i32 @strtoul(i8* nonnull %19, i8** null, i32 0), !insn.addr !253
  store i32 %20, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !254
  br label %dec_label_pc_1c9d, !insn.addr !254

dec_label_pc_1c9d:                                ; preds = %dec_label_pc_1bef, %dec_label_pc_1c6d, %dec_label_pc_1c46
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %21 = call i32 @close(i32 %3), !insn.addr !255
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !255
  br label %dec_label_pc_1ca7, !insn.addr !255

dec_label_pc_1ca7:                                ; preds = %dec_label_pc_1bc7, %dec_label_pc_1c9d, %dec_label_pc_1b96
  %22 = load i32, i32* @global_var_5038, align 4, !insn.addr !256
  %23 = icmp eq i32 %22, 0, !insn.addr !257
  br i1 %23, label %dec_label_pc_1cc2, label %dec_label_pc_1cb1, !insn.addr !258

dec_label_pc_1cb1:                                ; preds = %dec_label_pc_1ca7
  %24 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30bb to i64)), !insn.addr !259
  br label %dec_label_pc_1d2a, !insn.addr !260

dec_label_pc_1cc2:                                ; preds = %dec_label_pc_1ca7
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %stack_var_-88.1.off = add i32 %stack_var_-88.1.reload, -6
  %25 = icmp ult i32 %stack_var_-88.1.off, 94
  br i1 %25, label %dec_label_pc_1cd0, label %dec_label_pc_1d1b, !insn.addr !261

dec_label_pc_1cd0:                                ; preds = %dec_label_pc_1cc2
  %26 = call i64* @malloc(i32 %stack_var_-88.1.reload), !insn.addr !262
  %27 = icmp eq i64* %26, null, !insn.addr !263
  %28 = icmp eq i1 %27, false, !insn.addr !264
  br i1 %28, label %dec_label_pc_1cf1, label %dec_label_pc_1ce7, !insn.addr !264

dec_label_pc_1ce7:                                ; preds = %dec_label_pc_1cd0
  call void @exit(i32 -1), !insn.addr !265
  unreachable, !insn.addr !265

dec_label_pc_1cf1:                                ; preds = %dec_label_pc_1cd0
  %29 = ptrtoint i64* %26 to i64, !insn.addr !262
  %30 = bitcast i64* %26 to i32*, !insn.addr !266
  store i32 1819043176, i32* %30, align 4, !insn.addr !266
  %31 = add i64 %29, 4, !insn.addr !267
  %32 = inttoptr i64 %31 to i16*, !insn.addr !267
  store i16 111, i16* %32, align 2, !insn.addr !267
  %33 = call i64 @printLine(i64 %29), !insn.addr !268
  call void @free(i64* %26), !insn.addr !269
  br label %dec_label_pc_1d2a, !insn.addr !270

dec_label_pc_1d1b:                                ; preds = %dec_label_pc_1cc2
  %34 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_30d0 to i64)), !insn.addr !271
  br label %dec_label_pc_1d2a, !insn.addr !271

dec_label_pc_1d2a:                                ; preds = %dec_label_pc_1d1b, %dec_label_pc_1cf1, %dec_label_pc_1cb1
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !272
  %36 = icmp eq i64 %0, %35, !insn.addr !272
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !273
  br i1 %36, label %dec_label_pc_1d3f, label %dec_label_pc_1d3a, !insn.addr !273

dec_label_pc_1d3a:                                ; preds = %dec_label_pc_1d2a
  call void @__stack_chk_fail(), !insn.addr !274
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !274
  br label %dec_label_pc_1d3f, !insn.addr !274

dec_label_pc_1d3f:                                ; preds = %dec_label_pc_1d3a, %dec_label_pc_1d2a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !275

; uselistorder directives
  uselistorder i64* %26, { 0, 1, 3, 2 }
  uselistorder i32 %11, { 1, 0 }
  uselistorder i32 %3, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %stack_var_-88.1.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1ca7, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1c9d, { 1, 2, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1d41:
  %rax.0.reg2mem = alloca i64, !insn.addr !276
  %stack_var_-88.1.ph.reg2mem = alloca i32, !insn.addr !276
  %stack_var_-88.0.ph.reg2mem = alloca i32, !insn.addr !276
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !277
  %1 = load i32, i32* @global_var_5018, align 4
  %2 = icmp eq i32 %1, 0, !insn.addr !278
  br i1 %2, label %dec_label_pc_1ec4, label %dec_label_pc_1d72, !insn.addr !279

dec_label_pc_1d72:                                ; preds = %dec_label_pc_1d41
  %3 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !280
  %4 = icmp eq i32 %3, -1, !insn.addr !281
  store i32 0, i32* %stack_var_-88.1.ph.reg2mem, !insn.addr !282
  br i1 %4, label %dec_label_pc_1e52, label %dec_label_pc_1d9a, !insn.addr !282

dec_label_pc_1d9a:                                ; preds = %dec_label_pc_1d72
  %5 = call i64* @memset(i64* nonnull %stack_var_-72, i32 0, i32 16), !insn.addr !283
  store i64 2, i64* %stack_var_-72, align 8, !insn.addr !284
  %6 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3078, i64 0, i64 0)), !insn.addr !285
  %7 = call i16 @htons(i16 27015), !insn.addr !286
  %8 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !287
  %9 = call i32 @connect(i32 %3, %sockaddr* nonnull %8, i32 16), !insn.addr !287
  %10 = icmp eq i32 %9, -1, !insn.addr !288
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !289
  br i1 %10, label %dec_label_pc_1e48, label %dec_label_pc_1df1, !insn.addr !289

dec_label_pc_1df1:                                ; preds = %dec_label_pc_1d9a
  %11 = call i32 @recv(i32 %3, i64* nonnull %stack_var_-56, i32 25, i32 0), !insn.addr !290
  %12 = add i32 %11, 1
  %13 = icmp ult i32 %12, 2
  store i32 0, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !291
  br i1 %13, label %dec_label_pc_1e48, label %dec_label_pc_1e18, !insn.addr !291

dec_label_pc_1e18:                                ; preds = %dec_label_pc_1df1
  %14 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !292
  %15 = sext i32 %11 to i64, !insn.addr !293
  %16 = add i64 %14, -48, !insn.addr !294
  %17 = add i64 %16, %15, !insn.addr !294
  %18 = inttoptr i64 %17 to i8*, !insn.addr !294
  store i8 0, i8* %18, align 1, !insn.addr !294
  %19 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !295
  %20 = call i32 @strtoul(i8* nonnull %19, i8** null, i32 0), !insn.addr !295
  store i32 %20, i32* %stack_var_-88.0.ph.reg2mem, !insn.addr !296
  br label %dec_label_pc_1e48, !insn.addr !296

dec_label_pc_1e48:                                ; preds = %dec_label_pc_1d9a, %dec_label_pc_1e18, %dec_label_pc_1df1
  %stack_var_-88.0.ph.reload = load i32, i32* %stack_var_-88.0.ph.reg2mem
  %21 = call i32 @close(i32 %3), !insn.addr !297
  store i32 %stack_var_-88.0.ph.reload, i32* %stack_var_-88.1.ph.reg2mem, !insn.addr !297
  br label %dec_label_pc_1e52, !insn.addr !297

dec_label_pc_1e52:                                ; preds = %dec_label_pc_1d72, %dec_label_pc_1e48
  %.pr = load i32, i32* @global_var_5018, align 4
  %22 = icmp eq i32 %.pr, 0, !insn.addr !298
  br i1 %22, label %dec_label_pc_1ec4, label %dec_label_pc_1e5c, !insn.addr !299

dec_label_pc_1e5c:                                ; preds = %dec_label_pc_1e52
  %stack_var_-88.1.ph.reload = load i32, i32* %stack_var_-88.1.ph.reg2mem
  %stack_var_-88.1.off = add i32 %stack_var_-88.1.ph.reload, -6
  %23 = icmp ult i32 %stack_var_-88.1.off, 94
  br i1 %23, label %dec_label_pc_1e6a, label %dec_label_pc_1eb5, !insn.addr !300

dec_label_pc_1e6a:                                ; preds = %dec_label_pc_1e5c
  %24 = call i64* @malloc(i32 %stack_var_-88.1.ph.reload), !insn.addr !301
  %25 = icmp eq i64* %24, null, !insn.addr !302
  %26 = icmp eq i1 %25, false, !insn.addr !303
  br i1 %26, label %dec_label_pc_1e8b, label %dec_label_pc_1e81, !insn.addr !303

dec_label_pc_1e81:                                ; preds = %dec_label_pc_1e6a
  call void @exit(i32 -1), !insn.addr !304
  unreachable, !insn.addr !304

dec_label_pc_1e8b:                                ; preds = %dec_label_pc_1e6a
  %27 = ptrtoint i64* %24 to i64, !insn.addr !301
  %28 = bitcast i64* %24 to i32*, !insn.addr !305
  store i32 1819043176, i32* %28, align 4, !insn.addr !305
  %29 = add i64 %27, 4, !insn.addr !306
  %30 = inttoptr i64 %29 to i16*, !insn.addr !306
  store i16 111, i16* %30, align 2, !insn.addr !306
  %31 = call i64 @printLine(i64 %27), !insn.addr !307
  call void @free(i64* %24), !insn.addr !308
  br label %dec_label_pc_1ec4, !insn.addr !309

dec_label_pc_1eb5:                                ; preds = %dec_label_pc_1e5c
  %32 = call i64 @printLine(i64 ptrtoint ([64 x i8]* @global_var_30d0 to i64)), !insn.addr !310
  br label %dec_label_pc_1ec4, !insn.addr !310

dec_label_pc_1ec4:                                ; preds = %dec_label_pc_1d41, %dec_label_pc_1eb5, %dec_label_pc_1e8b, %dec_label_pc_1e52
  %33 = call i64 @__readfsqword(i64 40), !insn.addr !311
  %34 = icmp eq i64 %0, %33, !insn.addr !311
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !312
  br i1 %34, label %dec_label_pc_1ed9, label %dec_label_pc_1ed4, !insn.addr !312

dec_label_pc_1ed4:                                ; preds = %dec_label_pc_1ec4
  call void @__stack_chk_fail(), !insn.addr !313
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !313
  br label %dec_label_pc_1ed9, !insn.addr !313

dec_label_pc_1ed9:                                ; preds = %dec_label_pc_1ed4, %dec_label_pc_1ec4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !314

; uselistorder directives
  uselistorder i64* %24, { 0, 1, 3, 2 }
  uselistorder i32 %stack_var_-88.1.ph.reload, { 1, 0 }
  uselistorder i32 %11, { 1, 0 }
  uselistorder i32 %3, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-72, { 0, 2, 1 }
  uselistorder i32* %stack_var_-88.0.ph.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, i8**, i32)* @strtoul, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @connect, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @inet_addr, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32, i32)* @socket, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder label %dec_label_pc_1ec4, { 1, 2, 3, 0 }
  uselistorder label %dec_label_pc_1e52, { 1, 0 }
  uselistorder label %dec_label_pc_1e48, { 1, 2, 0 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_1edb:
  %rax.0.reg2mem = alloca i64, !insn.addr !315
  %stack_var_-24.0.reg2mem = alloca i32, !insn.addr !315
  %0 = load i32, i32* @global_var_5038, align 4, !insn.addr !316
  %1 = icmp eq i32 %0, 0, !insn.addr !317
  store i32 20, i32* %stack_var_-24.0.reg2mem, !insn.addr !318
  br i1 %1, label %dec_label_pc_1f12, label %dec_label_pc_1ef9, !insn.addr !318

dec_label_pc_1ef9:                                ; preds = %dec_label_pc_1edb
  %2 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30bb to i64)), !insn.addr !319
  store i32 0, i32* %stack_var_-24.0.reg2mem, !insn.addr !320
  br label %dec_label_pc_1f12, !insn.addr !320

dec_label_pc_1f12:                                ; preds = %dec_label_pc_1edb, %dec_label_pc_1ef9
  %3 = load i32, i32* @global_var_5018, align 4, !insn.addr !321
  %4 = icmp eq i32 %3, 0, !insn.addr !322
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !323
  br i1 %4, label %dec_label_pc_1f7d, label %dec_label_pc_1f1c, !insn.addr !323

dec_label_pc_1f1c:                                ; preds = %dec_label_pc_1f12
  %stack_var_-24.0.reload = load i32, i32* %stack_var_-24.0.reg2mem
  %5 = icmp ult i32 %stack_var_-24.0.reload, 6
  br i1 %5, label %dec_label_pc_1f6e, label %dec_label_pc_1f23, !insn.addr !324

dec_label_pc_1f23:                                ; preds = %dec_label_pc_1f1c
  %6 = call i64* @malloc(i32 %stack_var_-24.0.reload), !insn.addr !325
  %7 = icmp eq i64* %6, null, !insn.addr !326
  %8 = icmp eq i1 %7, false, !insn.addr !327
  br i1 %8, label %dec_label_pc_1f44, label %dec_label_pc_1f3a, !insn.addr !327

dec_label_pc_1f3a:                                ; preds = %dec_label_pc_1f23
  call void @exit(i32 -1), !insn.addr !328
  unreachable, !insn.addr !328

dec_label_pc_1f44:                                ; preds = %dec_label_pc_1f23
  %9 = ptrtoint i64* %6 to i64, !insn.addr !325
  %10 = bitcast i64* %6 to i32*, !insn.addr !329
  store i32 1819043176, i32* %10, align 4, !insn.addr !329
  %11 = add i64 %9, 4, !insn.addr !330
  %12 = inttoptr i64 %11 to i16*, !insn.addr !330
  store i16 111, i16* %12, align 2, !insn.addr !330
  %13 = call i64 @printLine(i64 %9), !insn.addr !331
  call void @free(i64* %6), !insn.addr !332
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !333
  br label %dec_label_pc_1f7d, !insn.addr !333

dec_label_pc_1f6e:                                ; preds = %dec_label_pc_1f1c
  %14 = call i64 @printLine(i64 ptrtoint ([51 x i8]* @global_var_3088 to i64)), !insn.addr !334
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !334
  br label %dec_label_pc_1f7d, !insn.addr !334

dec_label_pc_1f7d:                                ; preds = %dec_label_pc_1f6e, %dec_label_pc_1f44, %dec_label_pc_1f12
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !335

; uselistorder directives
  uselistorder i64* %6, { 0, 1, 3, 2 }
  uselistorder i32* %stack_var_-24.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i32* @global_var_5038, { 1, 0 }
  uselistorder label %dec_label_pc_1f12, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_1f80:
  %rax.0.reg2mem = alloca i64, !insn.addr !336
  %0 = load i32, i32* @global_var_5018, align 4
  %1 = icmp eq i32 %0, 0, !insn.addr !337
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !338
  br i1 %1, label %dec_label_pc_2011, label %dec_label_pc_1fb7, !insn.addr !338

dec_label_pc_1fb7:                                ; preds = %dec_label_pc_1f80
  %2 = call i64* @malloc(i32 20), !insn.addr !339
  %3 = icmp eq i64* %2, null, !insn.addr !340
  %4 = icmp eq i1 %3, false, !insn.addr !341
  br i1 %4, label %dec_label_pc_1fd8, label %dec_label_pc_1fce, !insn.addr !341

dec_label_pc_1fce:                                ; preds = %dec_label_pc_1fb7
  call void @exit(i32 -1), !insn.addr !342
  unreachable, !insn.addr !342

dec_label_pc_1fd8:                                ; preds = %dec_label_pc_1fb7
  %5 = ptrtoint i64* %2 to i64, !insn.addr !339
  %6 = bitcast i64* %2 to i32*, !insn.addr !343
  store i32 1819043176, i32* %6, align 4, !insn.addr !343
  %7 = add i64 %5, 4, !insn.addr !344
  %8 = inttoptr i64 %7 to i16*, !insn.addr !344
  store i16 111, i16* %8, align 2, !insn.addr !344
  %9 = call i64 @printLine(i64 %5), !insn.addr !345
  call void @free(i64* %2), !insn.addr !346
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !347
  br label %dec_label_pc_2011, !insn.addr !347

dec_label_pc_2011:                                ; preds = %dec_label_pc_1fd8, %dec_label_pc_1f80
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !348

; uselistorder directives
  uselistorder i64* %2, { 0, 1, 3, 2 }
  uselistorder void (i64*)* @free, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 4, { 1, 2, 3, 4, 5, 0, 6 }
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 -1, { 0, 1, 4, 2, 3, 7, 5, 6, 10, 8, 9 }
  uselistorder i1 false, { 2, 3, 4, 5, 6, 7, 8, 0, 9, 10, 1, 11 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 20, { 1, 0 }
  uselistorder i32 0, { 22, 23, 0, 24, 25, 12, 3, 13, 2, 14, 1, 26, 27, 15, 7, 16, 6, 17, 4, 5, 28, 29, 18, 11, 19, 10, 20, 8, 9, 30, 31, 32, 21 }
  uselistorder i32* @global_var_5018, { 5, 4, 0, 3, 2, 1 }
}

define i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_05_good() local_unnamed_addr {
dec_label_pc_2014:
  %0 = call i64 @goodB2G1(), !insn.addr !349
  %1 = call i64 @goodB2G2(), !insn.addr !350
  %2 = call i64 @goodG2B1(), !insn.addr !351
  %3 = call i64 @goodG2B2(), !insn.addr !352
  ret i64 %3, !insn.addr !353
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2047:
  %0 = call i32 @time(i32* null), !insn.addr !354
  call void @srand(i32 %0), !insn.addr !355
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3110 to i64)), !insn.addr !356
  %2 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_05_good(), !insn.addr !357
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3122 to i64)), !insn.addr !358
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_3132 to i64)), !insn.addr !359
  %5 = call i64 @CWE789_Uncontrolled_Mem_Alloc__malloc_char_connect_socket_05_bad(), !insn.addr !360
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_3143 to i64)), !insn.addr !361
  ret i64 0, !insn.addr !362

; uselistorder directives
  uselistorder i64 0, { 12, 0, 1, 2, 3, 4, 20, 21, 13, 22, 23, 6, 5, 17, 7, 8, 18, 24, 25, 9, 19, 26, 27, 28, 29, 30, 31, 10, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 14, 15, 47, 48, 49, 16, 11, 50, 46 }
  uselistorder i64 (i64)* @printLine, { 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_20c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !363

; uselistorder directives
  uselistorder i32 1, { 22, 24, 26, 25, 47, 50, 58, 57, 56, 29, 28, 27, 48, 51, 61, 60, 59, 32, 31, 30, 49, 52, 64, 63, 62, 35, 34, 33, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 38, 37, 36, 23, 53, 41, 40, 39, 42, 3, 1, 54, 43, 0, 44, 45, 2, 65, 46, 55 }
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
!192 = !{i64 6659}
!193 = !{i64 6671}
!194 = !{i64 6694}
!195 = !{i64 6700}
!196 = !{i64 6702}
!197 = !{i64 6730}
!198 = !{i64 6738}
!199 = !{i64 6742}
!200 = !{i64 6765}
!201 = !{i64 6770}
!202 = !{i64 6786}
!203 = !{i64 6799}
!204 = !{i64 6825}
!205 = !{i64 6830}
!206 = !{i64 6833}
!207 = !{i64 6854}
!208 = !{i64 6866}
!209 = !{i64 6664}
!210 = !{i64 6877}
!211 = !{i64 6879}
!212 = !{i64 6901}
!213 = !{i64 6910}
!214 = !{i64 6927}
!215 = !{i64 6932}
!216 = !{i64 6938}
!217 = !{i64 6940}
!218 = !{i64 6947}
!219 = !{i64 6956}
!220 = !{i64 6965}
!221 = !{i64 6970}
!222 = !{i64 6977}
!223 = !{i64 6986}
!224 = !{i64 6992}
!225 = !{i64 7005}
!226 = !{i64 7017}
!227 = !{i64 7022}
!228 = !{i64 7034}
!229 = !{i64 7044}
!230 = !{i64 7053}
!231 = !{i64 7055}
!232 = !{i64 7061}
!233 = !{i64 7062}
!234 = !{i64 7074}
!235 = !{i64 7097}
!236 = !{i64 7103}
!237 = !{i64 7105}
!238 = !{i64 7133}
!239 = !{i64 7141}
!240 = !{i64 7145}
!241 = !{i64 7168}
!242 = !{i64 7173}
!243 = !{i64 7189}
!244 = !{i64 7202}
!245 = !{i64 7228}
!246 = !{i64 7233}
!247 = !{i64 7236}
!248 = !{i64 7257}
!249 = !{i64 7269}
!250 = !{i64 7067}
!251 = !{i64 7280}
!252 = !{i64 7282}
!253 = !{i64 7304}
!254 = !{i64 7313}
!255 = !{i64 7330}
!256 = !{i64 7335}
!257 = !{i64 7341}
!258 = !{i64 7343}
!259 = !{i64 7355}
!260 = !{i64 7360}
!261 = !{i64 7367}
!262 = !{i64 7383}
!263 = !{i64 7392}
!264 = !{i64 7397}
!265 = !{i64 7404}
!266 = !{i64 7413}
!267 = !{i64 7419}
!268 = !{i64 7432}
!269 = !{i64 7444}
!270 = !{i64 7449}
!271 = !{i64 7461}
!272 = !{i64 7471}
!273 = !{i64 7480}
!274 = !{i64 7482}
!275 = !{i64 7488}
!276 = !{i64 7489}
!277 = !{i64 7501}
!278 = !{i64 7530}
!279 = !{i64 7532}
!280 = !{i64 7560}
!281 = !{i64 7568}
!282 = !{i64 7572}
!283 = !{i64 7595}
!284 = !{i64 7600}
!285 = !{i64 7616}
!286 = !{i64 7629}
!287 = !{i64 7655}
!288 = !{i64 7660}
!289 = !{i64 7663}
!290 = !{i64 7684}
!291 = !{i64 7696}
!292 = !{i64 7494}
!293 = !{i64 7707}
!294 = !{i64 7709}
!295 = !{i64 7731}
!296 = !{i64 7740}
!297 = !{i64 7757}
!298 = !{i64 7768}
!299 = !{i64 7770}
!300 = !{i64 7777}
!301 = !{i64 7793}
!302 = !{i64 7802}
!303 = !{i64 7807}
!304 = !{i64 7814}
!305 = !{i64 7823}
!306 = !{i64 7829}
!307 = !{i64 7842}
!308 = !{i64 7854}
!309 = !{i64 7859}
!310 = !{i64 7871}
!311 = !{i64 7881}
!312 = !{i64 7890}
!313 = !{i64 7892}
!314 = !{i64 7898}
!315 = !{i64 7899}
!316 = !{i64 7919}
!317 = !{i64 7925}
!318 = !{i64 7927}
!319 = !{i64 7939}
!320 = !{i64 7944}
!321 = !{i64 7954}
!322 = !{i64 7960}
!323 = !{i64 7962}
!324 = !{i64 7969}
!325 = !{i64 7978}
!326 = !{i64 7987}
!327 = !{i64 7992}
!328 = !{i64 7999}
!329 = !{i64 8008}
!330 = !{i64 8014}
!331 = !{i64 8027}
!332 = !{i64 8039}
!333 = !{i64 8044}
!334 = !{i64 8056}
!335 = !{i64 8063}
!336 = !{i64 8064}
!337 = !{i64 8090}
!338 = !{i64 8110}
!339 = !{i64 8126}
!340 = !{i64 8135}
!341 = !{i64 8140}
!342 = !{i64 8147}
!343 = !{i64 8156}
!344 = !{i64 8162}
!345 = !{i64 8175}
!346 = !{i64 8187}
!347 = !{i64 8192}
!348 = !{i64 8211}
!349 = !{i64 8225}
!350 = !{i64 8235}
!351 = !{i64 8245}
!352 = !{i64 8255}
!353 = !{i64 8262}
!354 = !{i64 8287}
!355 = !{i64 8294}
!356 = !{i64 8309}
!357 = !{i64 8319}
!358 = !{i64 8334}
!359 = !{i64 8349}
!360 = !{i64 8359}
!361 = !{i64 8374}
!362 = !{i64 8385}
!363 = !{i64 8400}
