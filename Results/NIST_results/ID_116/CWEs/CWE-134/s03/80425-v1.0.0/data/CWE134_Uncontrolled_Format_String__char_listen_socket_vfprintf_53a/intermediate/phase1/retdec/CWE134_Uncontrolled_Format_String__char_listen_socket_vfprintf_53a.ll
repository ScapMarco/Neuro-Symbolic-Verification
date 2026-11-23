source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%sockaddr = type { i64, [14 x i8] }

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
@global_var_30b6 = constant [3 x i8] c"%s\00"
@1 = external global i32
@global_var_5018 = global %_IO_FILE* null
@global_var_5020 = local_unnamed_addr global i8 0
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

define i64* @function_1220(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1230(i32 %fd) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @close(i32 %fd), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_1240(i32 %seed) local_unnamed_addr {
dec_label_pc_1240:
  call void @srand(i32 %seed), !insn.addr !17
  ret void, !insn.addr !17
}

define i32 @function_1250(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1260(i32* %timer) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @time(i32* %timer), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1270(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1280(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_1290(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_1290:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_12a0(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i32 @function_12b0(%_IO_FILE* %s, i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_12b0:
  %0 = call i32 @vfprintf(%_IO_FILE* %s, i8* %format, i64 %arg), !insn.addr !24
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
  %3 = call i32 @__libc_start_main(i64 8254, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !29
  %4 = call i64 @__asm_hlt(), !insn.addr !30
  unreachable, !insn.addr !30
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1330:
  ret i64 ptrtoint (%_IO_FILE** @global_var_5018 to i64), !insn.addr !31
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1360:
  ret i64 0, !insn.addr !32
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_13a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_5020, align 1, !insn.addr !33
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
  store i8 1, i8* @global_var_5020, align 1, !insn.addr !40
  ret i64 %9, !insn.addr !41

dec_label_pc_13d8:                                ; preds = %dec_label_pc_13a0
  ret i64 %1, !insn.addr !42

; uselistorder directives
  uselistorder i8* @global_var_5020, { 1, 0 }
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

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53_bad() local_unnamed_addr {
dec_label_pc_1a03:
  %rax.0.reg2mem = alloca i64, !insn.addr !192
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !193
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !194
  %1 = bitcast i64* %stack_var_-120 to i8*
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !195
  %3 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !196
  %4 = icmp eq i32 %3, -1, !insn.addr !197
  br i1 %4, label %dec_label_pc_1c85, label %dec_label_pc_1ae4, !insn.addr !198

dec_label_pc_1ae4:                                ; preds = %dec_label_pc_1a03
  %5 = call i64* @memset(i64* nonnull %stack_var_-136, i32 0, i32 16), !insn.addr !199
  store i64 2, i64* %stack_var_-136, align 8, !insn.addr !200
  %6 = call i16 @htons(i16 27015), !insn.addr !201
  %7 = bitcast i64* %stack_var_-136 to %sockaddr*, !insn.addr !202
  %8 = call i32 @bind(i32 %3, %sockaddr* nonnull %7, i32 16), !insn.addr !202
  %9 = icmp eq i32 %8, -1, !insn.addr !203
  br i1 %9, label %dec_label_pc_1c6f.thread6, label %dec_label_pc_1b37, !insn.addr !204

dec_label_pc_1b37:                                ; preds = %dec_label_pc_1ae4
  %10 = call i32 @listen(i32 %3, i32 5), !insn.addr !205
  %11 = icmp eq i32 %10, -1, !insn.addr !206
  br i1 %11, label %dec_label_pc_1c6f.thread6, label %dec_label_pc_1b52, !insn.addr !207

dec_label_pc_1b52:                                ; preds = %dec_label_pc_1b37
  %12 = call i32 @accept(i32 %3, %sockaddr* null, i32* null), !insn.addr !208
  %13 = icmp eq i32 %12, -1, !insn.addr !209
  br i1 %13, label %dec_label_pc_1c6f.thread6, label %dec_label_pc_1b7c, !insn.addr !210

dec_label_pc_1b7c:                                ; preds = %dec_label_pc_1b52
  %14 = sext i32 %2 to i64, !insn.addr !195
  %15 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !211
  %16 = add i64 %14, %15
  %17 = inttoptr i64 %16 to i64*, !insn.addr !212
  %18 = sub i32 99, %2, !insn.addr !212
  %19 = call i32 @recv(i32 %12, i64* %17, i32 %18, i32 0), !insn.addr !212
  %20 = add i32 %19, 1
  %21 = icmp ult i32 %20, 2
  br i1 %21, label %dec_label_pc_1c78, label %dec_label_pc_1bcf, !insn.addr !213

dec_label_pc_1bcf:                                ; preds = %dec_label_pc_1b7c
  %22 = sext i32 %19 to i64, !insn.addr !214
  %23 = add i64 %16, %22, !insn.addr !215
  %24 = inttoptr i64 %23 to i8*, !insn.addr !216
  store i8 0, i8* %24, align 1, !insn.addr !216
  %25 = call i8* @strchr(i8* nonnull %1, i32 13), !insn.addr !217
  %26 = icmp eq i8* %25, null, !insn.addr !218
  br i1 %26, label %dec_label_pc_1c1e, label %dec_label_pc_1c14, !insn.addr !219

dec_label_pc_1c14:                                ; preds = %dec_label_pc_1bcf
  store i8 0, i8* %25, align 1, !insn.addr !220
  br label %dec_label_pc_1c1e, !insn.addr !220

dec_label_pc_1c1e:                                ; preds = %dec_label_pc_1c14, %dec_label_pc_1bcf
  %27 = call i8* @strchr(i8* nonnull %1, i32 10), !insn.addr !221
  %28 = icmp eq i8* %27, null, !insn.addr !222
  br i1 %28, label %dec_label_pc_1c78, label %dec_label_pc_1c43, !insn.addr !223

dec_label_pc_1c43:                                ; preds = %dec_label_pc_1c1e
  store i8 0, i8* %27, align 1, !insn.addr !224
  br label %dec_label_pc_1c78, !insn.addr !225

dec_label_pc_1c6f.thread6:                        ; preds = %dec_label_pc_1b52, %dec_label_pc_1b37, %dec_label_pc_1ae4
  %29 = call i32 @close(i32 %3), !insn.addr !226
  br label %dec_label_pc_1c85

dec_label_pc_1c78:                                ; preds = %dec_label_pc_1c43, %dec_label_pc_1c1e, %dec_label_pc_1b7c
  %30 = call i32 @close(i32 %3), !insn.addr !226
  %31 = call i32 @close(i32 %12), !insn.addr !227
  br label %dec_label_pc_1c85, !insn.addr !227

dec_label_pc_1c85:                                ; preds = %dec_label_pc_1a03, %dec_label_pc_1c6f.thread6, %dec_label_pc_1c78
  %32 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !228
  %33 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53b_badSink(i64 %32), !insn.addr !229
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !230
  %35 = icmp eq i64 %0, %34, !insn.addr !230
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !231
  br i1 %35, label %dec_label_pc_1ca9, label %dec_label_pc_1ca4, !insn.addr !231

dec_label_pc_1ca4:                                ; preds = %dec_label_pc_1c85
  call void @__stack_chk_fail(), !insn.addr !232
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !232
  br label %dec_label_pc_1ca9, !insn.addr !232

dec_label_pc_1ca9:                                ; preds = %dec_label_pc_1ca4, %dec_label_pc_1c85
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !233

; uselistorder directives
  uselistorder i32 %19, { 1, 0 }
  uselistorder i32 %3, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-136, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1c85, { 2, 1, 0 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_1cab:
  %rax.0.reg2mem = alloca i64, !insn.addr !234
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !235
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !236
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !237
  %2 = add i64 %1, 8, !insn.addr !238
  %3 = inttoptr i64 %2 to i64*, !insn.addr !238
  store i64 32777976880262761, i64* %3, align 8, !insn.addr !238
  %4 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53b_goodG2BSink(i64 %1), !insn.addr !239
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !240
  %6 = icmp eq i64 %0, %5, !insn.addr !240
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !241
  br i1 %6, label %dec_label_pc_1d75, label %dec_label_pc_1d70, !insn.addr !241

dec_label_pc_1d70:                                ; preds = %dec_label_pc_1cab
  call void @__stack_chk_fail(), !insn.addr !242
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !242
  br label %dec_label_pc_1d75, !insn.addr !242

dec_label_pc_1d75:                                ; preds = %dec_label_pc_1d70, %dec_label_pc_1cab
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !243

; uselistorder directives
  uselistorder i64 8, { 1, 0 }
}

define i64 @goodB2G() local_unnamed_addr {
dec_label_pc_1d77:
  %rax.0.reg2mem = alloca i64, !insn.addr !244
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !245
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !246
  %1 = bitcast i64* %stack_var_-120 to i8*
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !247
  %3 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !248
  %4 = icmp eq i32 %3, -1, !insn.addr !249
  br i1 %4, label %dec_label_pc_1ff9, label %dec_label_pc_1e58, !insn.addr !250

dec_label_pc_1e58:                                ; preds = %dec_label_pc_1d77
  %5 = call i64* @memset(i64* nonnull %stack_var_-136, i32 0, i32 16), !insn.addr !251
  store i64 2, i64* %stack_var_-136, align 8, !insn.addr !252
  %6 = call i16 @htons(i16 27015), !insn.addr !253
  %7 = bitcast i64* %stack_var_-136 to %sockaddr*, !insn.addr !254
  %8 = call i32 @bind(i32 %3, %sockaddr* nonnull %7, i32 16), !insn.addr !254
  %9 = icmp eq i32 %8, -1, !insn.addr !255
  br i1 %9, label %dec_label_pc_1fe3.thread6, label %dec_label_pc_1eab, !insn.addr !256

dec_label_pc_1eab:                                ; preds = %dec_label_pc_1e58
  %10 = call i32 @listen(i32 %3, i32 5), !insn.addr !257
  %11 = icmp eq i32 %10, -1, !insn.addr !258
  br i1 %11, label %dec_label_pc_1fe3.thread6, label %dec_label_pc_1ec6, !insn.addr !259

dec_label_pc_1ec6:                                ; preds = %dec_label_pc_1eab
  %12 = call i32 @accept(i32 %3, %sockaddr* null, i32* null), !insn.addr !260
  %13 = icmp eq i32 %12, -1, !insn.addr !261
  br i1 %13, label %dec_label_pc_1fe3.thread6, label %dec_label_pc_1ef0, !insn.addr !262

dec_label_pc_1ef0:                                ; preds = %dec_label_pc_1ec6
  %14 = sext i32 %2 to i64, !insn.addr !247
  %15 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !263
  %16 = add i64 %14, %15
  %17 = inttoptr i64 %16 to i64*, !insn.addr !264
  %18 = sub i32 99, %2, !insn.addr !264
  %19 = call i32 @recv(i32 %12, i64* %17, i32 %18, i32 0), !insn.addr !264
  %20 = add i32 %19, 1
  %21 = icmp ult i32 %20, 2
  br i1 %21, label %dec_label_pc_1fec, label %dec_label_pc_1f43, !insn.addr !265

dec_label_pc_1f43:                                ; preds = %dec_label_pc_1ef0
  %22 = sext i32 %19 to i64, !insn.addr !266
  %23 = add i64 %16, %22, !insn.addr !267
  %24 = inttoptr i64 %23 to i8*, !insn.addr !268
  store i8 0, i8* %24, align 1, !insn.addr !268
  %25 = call i8* @strchr(i8* nonnull %1, i32 13), !insn.addr !269
  %26 = icmp eq i8* %25, null, !insn.addr !270
  br i1 %26, label %dec_label_pc_1f92, label %dec_label_pc_1f88, !insn.addr !271

dec_label_pc_1f88:                                ; preds = %dec_label_pc_1f43
  store i8 0, i8* %25, align 1, !insn.addr !272
  br label %dec_label_pc_1f92, !insn.addr !272

dec_label_pc_1f92:                                ; preds = %dec_label_pc_1f88, %dec_label_pc_1f43
  %27 = call i8* @strchr(i8* nonnull %1, i32 10), !insn.addr !273
  %28 = icmp eq i8* %27, null, !insn.addr !274
  br i1 %28, label %dec_label_pc_1fec, label %dec_label_pc_1fb7, !insn.addr !275

dec_label_pc_1fb7:                                ; preds = %dec_label_pc_1f92
  store i8 0, i8* %27, align 1, !insn.addr !276
  br label %dec_label_pc_1fec, !insn.addr !277

dec_label_pc_1fe3.thread6:                        ; preds = %dec_label_pc_1ec6, %dec_label_pc_1eab, %dec_label_pc_1e58
  %29 = call i32 @close(i32 %3), !insn.addr !278
  br label %dec_label_pc_1ff9

dec_label_pc_1fec:                                ; preds = %dec_label_pc_1fb7, %dec_label_pc_1f92, %dec_label_pc_1ef0
  %30 = call i32 @close(i32 %3), !insn.addr !278
  %31 = call i32 @close(i32 %12), !insn.addr !279
  br label %dec_label_pc_1ff9, !insn.addr !279

dec_label_pc_1ff9:                                ; preds = %dec_label_pc_1d77, %dec_label_pc_1fe3.thread6, %dec_label_pc_1fec
  %32 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !280
  %33 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53b_goodB2GSink(i64 %32), !insn.addr !281
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !282
  %35 = icmp eq i64 %0, %34, !insn.addr !282
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !283
  br i1 %35, label %dec_label_pc_201d, label %dec_label_pc_2018, !insn.addr !283

dec_label_pc_2018:                                ; preds = %dec_label_pc_1ff9
  call void @__stack_chk_fail(), !insn.addr !284
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !284
  br label %dec_label_pc_201d, !insn.addr !284

dec_label_pc_201d:                                ; preds = %dec_label_pc_2018, %dec_label_pc_1ff9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !285

; uselistorder directives
  uselistorder i32 %19, { 1, 0 }
  uselistorder i32 %3, { 4, 0, 1, 2, 3, 5 }
  uselistorder i64* %stack_var_-136, { 0, 2, 1 }
  uselistorder i32 (i32)* @close, { 3, 5, 0, 2, 4, 1, 6 }
  uselistorder i8* (i8*, i32)* @strchr, { 1, 3, 2, 0, 4 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 1, 0, 2 }
  uselistorder i32 (i32, %sockaddr*, i32*)* @accept, { 1, 0, 2 }
  uselistorder i32 (i32, i32)* @listen, { 1, 0, 2 }
  uselistorder i16 (i16)* @htons, { 1, 0, 2 }
  uselistorder i64 2, { 3, 4, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i32 (i32, i32, i32)* @socket, { 1, 0, 2 }
  uselistorder i32 2, { 1, 3, 2, 4, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1ff9, { 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53_good() local_unnamed_addr {
dec_label_pc_201f:
  %0 = call i64 @goodG2B(), !insn.addr !286
  %1 = call i64 @goodB2G(), !insn.addr !287
  ret i64 %1, !insn.addr !288
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_203e:
  %0 = call i32 @time(i32* null), !insn.addr !289
  call void @srand(i32 %0), !insn.addr !290
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_3074 to i64)), !insn.addr !291
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53_good(), !insn.addr !292
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3086 to i64)), !insn.addr !293
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_3096 to i64)), !insn.addr !294
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53_bad(), !insn.addr !295
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30a7 to i64)), !insn.addr !296
  ret i64 0, !insn.addr !297

; uselistorder directives
  uselistorder i64 (i64)* @printLine, { 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53b_badSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_20b9:
  %0 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53c_badSink(i64 %arg1), !insn.addr !298
  ret i64 %0, !insn.addr !299
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53b_goodG2BSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_20d8:
  %0 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53c_goodG2BSink(i64 %arg1), !insn.addr !300
  ret i64 %0, !insn.addr !301
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53b_goodB2GSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_20f7:
  %0 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53c_goodB2GSink(i64 %arg1), !insn.addr !302
  ret i64 %0, !insn.addr !303
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53c_badSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_2116:
  %0 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53d_badSink(i64 %arg1), !insn.addr !304
  ret i64 %0, !insn.addr !305
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53c_goodG2BSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_2135:
  %0 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53d_goodG2BSink(i64 %arg1), !insn.addr !306
  ret i64 %0, !insn.addr !307
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53c_goodB2GSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_2154:
  %0 = call i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53d_goodB2GSink(i64 %arg1), !insn.addr !308
  ret i64 %0, !insn.addr !309
}

define i64 @badVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2173:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !310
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
  %11 = trunc i64 %2 to i8, !insn.addr !311
  %12 = icmp eq i8 %11, 0, !insn.addr !311
  br i1 %12, label %dec_label_pc_21d0, label %dec_label_pc_21b0, !insn.addr !312

dec_label_pc_21b0:                                ; preds = %dec_label_pc_2173
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !313
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !314
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !315
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !316
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !317
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !318
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !319
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !320
  br label %dec_label_pc_21d0, !insn.addr !320

dec_label_pc_21d0:                                ; preds = %dec_label_pc_21b0, %dec_label_pc_2173
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !321
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !322
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !323
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !324
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !325
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !325
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !326
  %27 = icmp eq i64 %21, %26, !insn.addr !326
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !327
  br i1 %27, label %dec_label_pc_2247, label %dec_label_pc_2242, !insn.addr !327

dec_label_pc_2242:                                ; preds = %dec_label_pc_21d0
  call void @__stack_chk_fail(), !insn.addr !328
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !328
  br label %dec_label_pc_2247, !insn.addr !328

dec_label_pc_2247:                                ; preds = %dec_label_pc_2242, %dec_label_pc_21d0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !329

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53d_badSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_2249:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %4 = call i64 @badVaSink(i64 %arg1, i64 %arg1, i64 %arg1, i64 %3, i64 %2, i64 %1), !insn.addr !330
  ret i64 %4, !insn.addr !331

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 %arg1, { 2, 1, 0 }
}

define i64 @goodG2BVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2274:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !332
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
  %11 = trunc i64 %2 to i8, !insn.addr !333
  %12 = icmp eq i8 %11, 0, !insn.addr !333
  br i1 %12, label %dec_label_pc_22d1, label %dec_label_pc_22b1, !insn.addr !334

dec_label_pc_22b1:                                ; preds = %dec_label_pc_2274
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !335
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !336
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !337
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !338
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !339
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !340
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !341
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !342
  br label %dec_label_pc_22d1, !insn.addr !342

dec_label_pc_22d1:                                ; preds = %dec_label_pc_22b1, %dec_label_pc_2274
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !343
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !344
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !345
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !346
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !347
  %25 = call i32 @vfprintf(%_IO_FILE* %22, i8* %24, i64 %23), !insn.addr !347
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !348
  %27 = icmp eq i64 %21, %26, !insn.addr !348
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !349
  br i1 %27, label %dec_label_pc_2348, label %dec_label_pc_2343, !insn.addr !349

dec_label_pc_2343:                                ; preds = %dec_label_pc_22d1
  call void @__stack_chk_fail(), !insn.addr !350
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !350
  br label %dec_label_pc_2348, !insn.addr !350

dec_label_pc_2348:                                ; preds = %dec_label_pc_2343, %dec_label_pc_22d1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !351

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53d_goodG2BSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_234a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %4 = call i64 @goodG2BVaSink(i64 %arg1, i64 %arg1, i64 %arg1, i64 %3, i64 %2, i64 %1), !insn.addr !352
  ret i64 %4, !insn.addr !353

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 %arg1, { 2, 1, 0 }
}

define i64 @goodB2GVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2375:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !354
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
  %11 = trunc i64 %2 to i8, !insn.addr !355
  %12 = icmp eq i8 %11, 0, !insn.addr !355
  br i1 %12, label %dec_label_pc_23d2, label %dec_label_pc_23b2, !insn.addr !356

dec_label_pc_23b2:                                ; preds = %dec_label_pc_2375
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !357
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !358
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !359
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !360
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !361
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !362
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !363
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !364
  br label %dec_label_pc_23d2, !insn.addr !364

dec_label_pc_23d2:                                ; preds = %dec_label_pc_23b2, %dec_label_pc_2375
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !365
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !366
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !367
  %23 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !368
  %24 = call i32 @vfprintf(%_IO_FILE* %22, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_30b6, i64 0, i64 0), i64 %23), !insn.addr !369
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !370
  %26 = icmp eq i64 %21, %25, !insn.addr !370
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !371
  br i1 %26, label %dec_label_pc_2449, label %dec_label_pc_2444, !insn.addr !371

dec_label_pc_2444:                                ; preds = %dec_label_pc_23d2
  call void @__stack_chk_fail(), !insn.addr !372
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !372
  br label %dec_label_pc_2449, !insn.addr !372

dec_label_pc_2449:                                ; preds = %dec_label_pc_2444, %dec_label_pc_23d2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !373

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 4, 1, 3, 5, 6, 7, 8, 9 }
  uselistorder i32 (%_IO_FILE*, i8*, i64)* @vfprintf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 21, 22, 1, 2, 13, 3, 47, 4, 5, 48, 14, 23, 24, 7, 6, 18, 8, 9, 19, 25, 26, 10, 20, 27, 28, 29, 30, 31, 32, 11, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 15, 16, 49, 50, 51, 17, 12, 52 }
  uselistorder %_IO_FILE** @global_var_5018, { 3, 2, 1, 0 }
  uselistorder i8 0, { 1, 5, 6, 2, 3, 4, 7, 8, 9, 10, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_listen_socket_vfprintf_53d_goodB2GSink(i64 %arg1) local_unnamed_addr {
dec_label_pc_244b:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %4 = call i64 @goodB2GVaSink(i64 %arg1, i64 %arg1, i64 %arg1, i64 %3, i64 %2, i64 %1), !insn.addr !374
  ret i64 %4, !insn.addr !375

; uselistorder directives
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 %arg1, { 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2478:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !376

; uselistorder directives
  uselistorder i32 1, { 31, 30, 56, 33, 29, 4, 28, 57, 34, 27, 3, 26, 58, 35, 25, 2, 50, 52, 60, 59, 36, 61, 37, 51, 53, 63, 62, 38, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 41, 40, 39, 32, 54, 44, 43, 42, 45, 6, 1, 55, 46, 0, 47, 48, 5, 64, 49 }
}

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @iswxdigit(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i8* @strchr(i8*, i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare i32 @vfprintf(%_IO_FILE*, i8*, i64) local_unnamed_addr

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

declare i64 @__asm_movaps(i128) local_unnamed_addr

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
!195 = !{i64 6833}
!196 = !{i64 6860}
!197 = !{i64 6871}
!198 = !{i64 6878}
!199 = !{i64 6901}
!200 = !{i64 6906}
!201 = !{i64 6924}
!202 = !{i64 6953}
!203 = !{i64 6958}
!204 = !{i64 6961}
!205 = !{i64 6980}
!206 = !{i64 6985}
!207 = !{i64 6988}
!208 = !{i64 7012}
!209 = !{i64 7023}
!210 = !{i64 7030}
!211 = !{i64 7051}
!212 = !{i64 7082}
!213 = !{i64 7100}
!214 = !{i64 7125}
!215 = !{i64 7145}
!216 = !{i64 7148}
!217 = !{i64 7166}
!218 = !{i64 7178}
!219 = !{i64 7186}
!220 = !{i64 7195}
!221 = !{i64 7213}
!222 = !{i64 7225}
!223 = !{i64 7233}
!224 = !{i64 7242}
!225 = !{i64 7245}
!226 = !{i64 7274}
!227 = !{i64 7296}
!228 = !{i64 7301}
!229 = !{i64 7311}
!230 = !{i64 7321}
!231 = !{i64 7330}
!232 = !{i64 7332}
!233 = !{i64 7338}
!234 = !{i64 7339}
!235 = !{i64 7351}
!236 = !{i64 7473}
!237 = !{i64 7501}
!238 = !{i64 7504}
!239 = !{i64 7515}
!240 = !{i64 7525}
!241 = !{i64 7534}
!242 = !{i64 7536}
!243 = !{i64 7542}
!244 = !{i64 7543}
!245 = !{i64 7558}
!246 = !{i64 7573}
!247 = !{i64 7717}
!248 = !{i64 7744}
!249 = !{i64 7755}
!250 = !{i64 7762}
!251 = !{i64 7785}
!252 = !{i64 7790}
!253 = !{i64 7808}
!254 = !{i64 7837}
!255 = !{i64 7842}
!256 = !{i64 7845}
!257 = !{i64 7864}
!258 = !{i64 7869}
!259 = !{i64 7872}
!260 = !{i64 7896}
!261 = !{i64 7907}
!262 = !{i64 7914}
!263 = !{i64 7935}
!264 = !{i64 7966}
!265 = !{i64 7984}
!266 = !{i64 8009}
!267 = !{i64 8029}
!268 = !{i64 8032}
!269 = !{i64 8050}
!270 = !{i64 8062}
!271 = !{i64 8070}
!272 = !{i64 8079}
!273 = !{i64 8097}
!274 = !{i64 8109}
!275 = !{i64 8117}
!276 = !{i64 8126}
!277 = !{i64 8129}
!278 = !{i64 8158}
!279 = !{i64 8180}
!280 = !{i64 8185}
!281 = !{i64 8195}
!282 = !{i64 8205}
!283 = !{i64 8214}
!284 = !{i64 8216}
!285 = !{i64 8222}
!286 = !{i64 8236}
!287 = !{i64 8246}
!288 = !{i64 8253}
!289 = !{i64 8278}
!290 = !{i64 8285}
!291 = !{i64 8300}
!292 = !{i64 8310}
!293 = !{i64 8325}
!294 = !{i64 8340}
!295 = !{i64 8350}
!296 = !{i64 8365}
!297 = !{i64 8376}
!298 = !{i64 8400}
!299 = !{i64 8407}
!300 = !{i64 8431}
!301 = !{i64 8438}
!302 = !{i64 8462}
!303 = !{i64 8469}
!304 = !{i64 8493}
!305 = !{i64 8500}
!306 = !{i64 8524}
!307 = !{i64 8531}
!308 = !{i64 8555}
!309 = !{i64 8562}
!310 = !{i64 8563}
!311 = !{i64 8620}
!312 = !{i64 8622}
!313 = !{i64 8624}
!314 = !{i64 8628}
!315 = !{i64 8632}
!316 = !{i64 8636}
!317 = !{i64 8640}
!318 = !{i64 8644}
!319 = !{i64 8648}
!320 = !{i64 8652}
!321 = !{i64 8656}
!322 = !{i64 8674}
!323 = !{i64 8719}
!324 = !{i64 8726}
!325 = !{i64 8746}
!326 = !{i64 8759}
!327 = !{i64 8768}
!328 = !{i64 8770}
!329 = !{i64 8776}
!330 = !{i64 8812}
!331 = !{i64 8819}
!332 = !{i64 8820}
!333 = !{i64 8877}
!334 = !{i64 8879}
!335 = !{i64 8881}
!336 = !{i64 8885}
!337 = !{i64 8889}
!338 = !{i64 8893}
!339 = !{i64 8897}
!340 = !{i64 8901}
!341 = !{i64 8905}
!342 = !{i64 8909}
!343 = !{i64 8913}
!344 = !{i64 8931}
!345 = !{i64 8976}
!346 = !{i64 8983}
!347 = !{i64 9003}
!348 = !{i64 9016}
!349 = !{i64 9025}
!350 = !{i64 9027}
!351 = !{i64 9033}
!352 = !{i64 9069}
!353 = !{i64 9076}
!354 = !{i64 9077}
!355 = !{i64 9134}
!356 = !{i64 9136}
!357 = !{i64 9138}
!358 = !{i64 9142}
!359 = !{i64 9146}
!360 = !{i64 9150}
!361 = !{i64 9154}
!362 = !{i64 9158}
!363 = !{i64 9162}
!364 = !{i64 9166}
!365 = !{i64 9170}
!366 = !{i64 9188}
!367 = !{i64 9233}
!368 = !{i64 9240}
!369 = !{i64 9260}
!370 = !{i64 9273}
!371 = !{i64 9282}
!372 = !{i64 9284}
!373 = !{i64 9290}
!374 = !{i64 9326}
!375 = !{i64 9333}
!376 = !{i64 9348}
