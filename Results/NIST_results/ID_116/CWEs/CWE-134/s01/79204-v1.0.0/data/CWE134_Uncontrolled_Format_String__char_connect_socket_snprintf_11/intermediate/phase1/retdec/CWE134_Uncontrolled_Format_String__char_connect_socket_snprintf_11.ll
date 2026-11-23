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
@global_var_3074 = constant [10 x i8] c"127.0.0.1\00"
@global_var_307e = constant [21 x i8] c"Benign, fixed string\00"
@global_var_3093 = constant [3 x i8] c"%s\00"
@global_var_3096 = constant [18 x i8] c"Calling good()...\00"
@global_var_30a8 = constant [16 x i8] c"Finished good()\00"
@global_var_30b8 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30c9 = constant [15 x i8] c"Finished bad()\00"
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

define void @function_1180(i64* %d) local_unnamed_addr {
dec_label_pc_1180:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1190(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_11a0(i8* %s) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_11b0(i32 %wc) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @iswxdigit(i32 %wc), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_11c0(i8* %s) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_11d0() local_unnamed_addr {
dec_label_pc_11d0:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i16 @function_11e0(i16 %hostshort) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !12
  ret i16 %0, !insn.addr !12
}

define i8* @function_11f0(i8* %s, i32 %c) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i8* @strchr(i8* %s, i32 %c), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i32 @function_1200(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1210(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_1220(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_1230(i32 %fd) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @close(i32 %fd), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_1240(i32 %seed) local_unnamed_addr {
dec_label_pc_1240:
  call void @srand(i32 %seed), !insn.addr !18
  ret void, !insn.addr !18
}

define i32 @function_1250(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1260(i8* %cp) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @inet_addr(i8* %cp), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1270(i32* %timer) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 @time(i32* %timer), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_1280(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_1290(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1290:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i32 @function_12a0(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @connect(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i32 @function_12b0() local_unnamed_addr {
dec_label_pc_12b0:
  %0 = call i32 @rand(), !insn.addr !25
  ret i32 %0, !insn.addr !25
}

define i16** @function_12c0() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !26
  ret i16** %0, !insn.addr !26
}

define i32 @function_12d0(i32 %domain, i32 %type, i32 %protocol) local_unnamed_addr {
dec_label_pc_12d0:
  %0 = call i32 @socket(i32 %domain, i32 %type, i32 %protocol), !insn.addr !27
  ret i32 %0, !insn.addr !27
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_12e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !28
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !28
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !28
  %3 = call i32 @__libc_start_main(i64 9972, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !28
  %4 = call i64 @__asm_hlt(), !insn.addr !29
  unreachable, !insn.addr !29
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1310:
  ret i64 ptrtoint (i64* @global_var_5018 to i64), !insn.addr !30
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1340:
  ret i64 0, !insn.addr !31
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1380:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !32
  %3 = icmp eq i8 %2, 0, !insn.addr !32
  %4 = icmp eq i1 %3, false, !insn.addr !33
  br i1 %4, label %dec_label_pc_13b8, label %dec_label_pc_138d, !insn.addr !33

dec_label_pc_138d:                                ; preds = %dec_label_pc_1380
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !34
  %6 = icmp eq i64 %5, 0, !insn.addr !34
  br i1 %6, label %dec_label_pc_13a7, label %dec_label_pc_139b, !insn.addr !35

dec_label_pc_139b:                                ; preds = %dec_label_pc_138d
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !36
  %8 = inttoptr i64 %7 to i64*, !insn.addr !37
  call void @__cxa_finalize(i64* %8), !insn.addr !37
  br label %dec_label_pc_13a7, !insn.addr !37

dec_label_pc_13a7:                                ; preds = %dec_label_pc_139b, %dec_label_pc_138d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !38
  store i8 1, i8* bitcast (i64* @global_var_5018 to i8*), align 8, !insn.addr !39
  ret i64 %9, !insn.addr !40

dec_label_pc_13b8:                                ; preds = %dec_label_pc_1380
  ret i64 %1, !insn.addr !41
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !42
  ret i64 %0, !insn.addr !42
}

define i64 @printLine(i64* %arg1) local_unnamed_addr {
dec_label_pc_13c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %0 = icmp eq i64* %arg1, null, !insn.addr !44
  br i1 %0, label %dec_label_pc_13ec, label %dec_label_pc_13e0, !insn.addr !45

dec_label_pc_13e0:                                ; preds = %dec_label_pc_13c9
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !46
  %2 = call i32 @puts(i8* %1), !insn.addr !46
  %3 = sext i32 %2 to i64, !insn.addr !46
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_13ec, !insn.addr !46

dec_label_pc_13ec:                                ; preds = %dec_label_pc_13e0, %dec_label_pc_13c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47
}

define i64 @printWLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13ef:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %0 = icmp eq i64 %arg1, 0, !insn.addr !49
  br i1 %0, label %dec_label_pc_1421, label %dec_label_pc_1406, !insn.addr !50

dec_label_pc_1406:                                ; preds = %dec_label_pc_13ef
  %1 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3004, i64 0, i64 0)), !insn.addr !51
  %2 = sext i32 %1 to i64, !insn.addr !51
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1421, !insn.addr !51

dec_label_pc_1421:                                ; preds = %dec_label_pc_1406, %dec_label_pc_13ef
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @printIntLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1424:
  %0 = and i64 %arg1, 4294967295, !insn.addr !53
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3018, i64 0, i64 0), i64 %0), !insn.addr !54
  %2 = sext i32 %1 to i64, !insn.addr !54
  ret i64 %2, !insn.addr !55
}

define i64 @printShortLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_144f:
  %0 = trunc i64 %arg1 to i16, !insn.addr !56
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_301c, i64 0, i64 0), i16 %0), !insn.addr !56
  %2 = sext i32 %1 to i64, !insn.addr !56
  ret i64 %2, !insn.addr !57
}

define i64 @printFloatLine() local_unnamed_addr {
dec_label_pc_147e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movss(i128 %2), !insn.addr !58
  %4 = trunc i64 %3 to i32, !insn.addr !58
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !59
  %6 = call i128 @__asm_cvtss2sd(i32 %4), !insn.addr !60
  %7 = call i64 @__asm_movq(i128 %6), !insn.addr !61
  %8 = call i128 @__asm_movq.1(i64 %7), !insn.addr !62
  %9 = trunc i128 %8 to i64, !insn.addr !63
  %10 = bitcast i64 %9 to double, !insn.addr !63
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_3021, i64 0, i64 0), double %10), !insn.addr !63
  %12 = sext i32 %11 to i64, !insn.addr !63
  ret i64 %12, !insn.addr !64

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @printLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14b9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !65
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !65
  %2 = sext i32 %1 to i64, !insn.addr !65
  ret i64 %2, !insn.addr !66
}

define i64 @printLongLongLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_14e7:
  %0 = trunc i64 %arg1 to i32, !insn.addr !67
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3025, i64 0, i64 0), i32 %0), !insn.addr !67
  %2 = sext i32 %1 to i64, !insn.addr !67
  ret i64 %2, !insn.addr !68
}

define i64 @printSizeTLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1515:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_302a, i64 0, i64 0), i64 %arg1), !insn.addr !69
  %1 = sext i32 %0 to i64, !insn.addr !69
  ret i64 %1, !insn.addr !70
}

define i64 @printHexCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1543:
  %0 = trunc i64 %arg1 to i32, !insn.addr !71
  %sext = mul i32 %0, 16777216
  %1 = ashr exact i32 %sext, 24, !insn.addr !72
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !73
  %3 = sext i32 %2 to i64, !insn.addr !73
  ret i64 %3, !insn.addr !74
}

define i64 @printWcharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1571:
  %rax.0.reg2mem = alloca i64, !insn.addr !75
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !77
  store i64 %1, i64* %stack_var_-24, align 8, !insn.addr !77
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_3035, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !78
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !79
  %4 = icmp eq i64 %0, %3, !insn.addr !79
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !80
  br i1 %4, label %dec_label_pc_15cc, label %dec_label_pc_15c7, !insn.addr !80

dec_label_pc_15c7:                                ; preds = %dec_label_pc_1571
  call void @__stack_chk_fail(), !insn.addr !81
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !81
  br label %dec_label_pc_15cc, !insn.addr !81

dec_label_pc_15cc:                                ; preds = %dec_label_pc_15c7, %dec_label_pc_1571
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !82
}

define i64 @printUnsignedLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15ce:
  %0 = trunc i64 %arg1 to i32, !insn.addr !83
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303a, i64 0, i64 0), i32 %0), !insn.addr !84
  %2 = sext i32 %1 to i64, !insn.addr !84
  ret i64 %2, !insn.addr !85
}

define i64 @printHexUnsignedCharLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_15f9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !86
  %1 = urem i32 %0, 256, !insn.addr !87
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_302f, i64 0, i64 0), i32 %1), !insn.addr !88
  %3 = sext i32 %2 to i64, !insn.addr !88
  ret i64 %3, !insn.addr !89
}

define i64 @printDoubleLine() local_unnamed_addr {
dec_label_pc_1627:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !90
  %3 = call i128 @__asm_movq.1(i64 %2), !insn.addr !91
  %4 = trunc i128 %3 to i64, !insn.addr !92
  %5 = bitcast i64 %4 to double, !insn.addr !92
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_303e, i64 0, i64 0), double %5), !insn.addr !92
  %7 = sext i32 %6 to i64, !insn.addr !92
  ret i64 %7, !insn.addr !93
}

define i64 @printStructLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1658:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !94
  %3 = inttoptr i64 %2 to i32*, !insn.addr !94
  %4 = load i32, i32* %3, align 4, !insn.addr !94
  %5 = zext i32 %4 to i64, !insn.addr !94
  %6 = and i64 %1, 4294967295, !insn.addr !95
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3042, i64 0, i64 0), i64 %6, i64 %5), !insn.addr !96
  %8 = sext i32 %7 to i64, !insn.addr !96
  ret i64 %8, !insn.addr !97
}

define i64 @printBytesLine(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_168e:
  %storemerge1.reg2mem = alloca i64, !insn.addr !98
  %0 = icmp eq i64 %arg2, 0, !insn.addr !99
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !100
  br i1 %0, label %dec_label_pc_16e2, label %dec_label_pc_16ac, !insn.addr !100

dec_label_pc_16ac:                                ; preds = %dec_label_pc_168e, %dec_label_pc_16ac
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %1 = add i64 %storemerge1.reload, %arg1, !insn.addr !101
  %2 = inttoptr i64 %1 to i8*, !insn.addr !102
  %3 = load i8, i8* %2, align 1, !insn.addr !102
  %4 = zext i8 %3 to i32, !insn.addr !103
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32 %4), !insn.addr !104
  %6 = add nuw i64 %storemerge1.reload, 1, !insn.addr !105
  %exitcond = icmp eq i64 %6, %arg2
  store i64 %6, i64* %storemerge1.reg2mem, !insn.addr !100
  br i1 %exitcond, label %dec_label_pc_16e2, label %dec_label_pc_16ac, !insn.addr !100

dec_label_pc_16e2:                                ; preds = %dec_label_pc_16ac, %dec_label_pc_168e
  %7 = call i32 @puts(i8* bitcast (i8** @global_var_3051 to i8*)), !insn.addr !106
  %8 = sext i32 %7 to i64, !insn.addr !106
  ret i64 %8, !insn.addr !107

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 13 }
  uselistorder label %dec_label_pc_16ac, { 1, 0 }
}

define i64 @decodeHexChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_16f4:
  %rax.0.reg2mem = alloca i64, !insn.addr !108
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !108
  %storemerge2.reg2mem = alloca i64, !insn.addr !108
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !109
  %1 = icmp ne i64 %arg2, 0, !insn.addr !110
  %2 = icmp eq i1 %1, false, !insn.addr !111
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !111
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !111
  br i1 %2, label %dec_label_pc_17e1, label %dec_label_pc_1774, !insn.addr !111

dec_label_pc_1725:                                ; preds = %dec_label_pc_17a7
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %16, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_304c, i64 0, i64 0), i32* nonnull %stack_var_-28), !insn.addr !112
  %4 = load i32, i32* %stack_var_-28, align 4, !insn.addr !113
  %5 = add i64 %storemerge2.reload, %arg1, !insn.addr !114
  %6 = trunc i32 %4 to i8, !insn.addr !115
  %7 = inttoptr i64 %5 to i8*, !insn.addr !115
  store i8 %6, i8* %7, align 1, !insn.addr !115
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !116
  %9 = icmp ult i64 %8, %arg2, !insn.addr !110
  %10 = icmp eq i1 %9, false, !insn.addr !111
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !111
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !111
  br i1 %10, label %dec_label_pc_17e1, label %dec_label_pc_1774, !insn.addr !111

dec_label_pc_1774:                                ; preds = %dec_label_pc_16f4, %dec_label_pc_1725
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %11 = call i16** @__ctype_b_loc(), !insn.addr !117
  %12 = load i16*, i16** %11, align 8, !insn.addr !118
  %13 = ptrtoint i16* %12 to i64, !insn.addr !118
  %14 = mul i64 %storemerge2.reload, 2, !insn.addr !119
  %15 = add i64 %14, %arg3, !insn.addr !120
  %16 = inttoptr i64 %15 to i8*, !insn.addr !121
  %17 = load i8, i8* %16, align 1, !insn.addr !121
  %18 = sext i8 %17 to i64, !insn.addr !122
  %19 = mul i64 %18, 2, !insn.addr !123
  %20 = add i64 %19, %13, !insn.addr !124
  %21 = inttoptr i64 %20 to i16*, !insn.addr !125
  %22 = load i16, i16* %21, align 2, !insn.addr !125
  %23 = and i16 %22, 4096
  %24 = icmp eq i16 %23, 0, !insn.addr !126
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !127
  br i1 %24, label %dec_label_pc_17e1, label %dec_label_pc_17a7, !insn.addr !127

dec_label_pc_17a7:                                ; preds = %dec_label_pc_1774
  %25 = call i16** @__ctype_b_loc(), !insn.addr !128
  %26 = load i16*, i16** %25, align 8, !insn.addr !129
  %27 = ptrtoint i16* %26 to i64, !insn.addr !129
  %28 = or i64 %14, 1, !insn.addr !130
  %29 = add i64 %28, %arg3, !insn.addr !131
  %30 = inttoptr i64 %29 to i8*, !insn.addr !132
  %31 = load i8, i8* %30, align 1, !insn.addr !132
  %32 = sext i8 %31 to i64, !insn.addr !133
  %33 = mul i64 %32, 2, !insn.addr !134
  %34 = add i64 %33, %27, !insn.addr !135
  %35 = inttoptr i64 %34 to i16*, !insn.addr !136
  %36 = load i16, i16* %35, align 2, !insn.addr !136
  %37 = and i16 %36, 4096
  %38 = icmp eq i16 %37, 0, !insn.addr !137
  %39 = icmp eq i1 %38, false, !insn.addr !138
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !138
  br i1 %39, label %dec_label_pc_1725, label %dec_label_pc_17e1, !insn.addr !138

dec_label_pc_17e1:                                ; preds = %dec_label_pc_1725, %dec_label_pc_1774, %dec_label_pc_17a7, %dec_label_pc_16f4
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !139
  %41 = icmp eq i64 %0, %40, !insn.addr !139
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !140
  br i1 %41, label %dec_label_pc_17f9, label %dec_label_pc_17f4, !insn.addr !140

dec_label_pc_17f4:                                ; preds = %dec_label_pc_17e1
  call void @__stack_chk_fail(), !insn.addr !141
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !141
  br label %dec_label_pc_17f9, !insn.addr !141

dec_label_pc_17f9:                                ; preds = %dec_label_pc_17f4, %dec_label_pc_17e1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !142

; uselistorder directives
  uselistorder i8* %16, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 0, 2, 1 }
  uselistorder i16** ()* @__ctype_b_loc, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_17e1, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1774, { 1, 0 }
}

define i64 @decodeHexWChars(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_17fb:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !143
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !143
  %storemerge2.reg2mem = alloca i64, !insn.addr !143
  %1 = load i32, i32* %0
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !144
  %3 = icmp ne i64 %arg2, 0, !insn.addr !145
  %4 = icmp eq i1 %3, false, !insn.addr !146
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !146
  br i1 %4, label %dec_label_pc_18c3, label %dec_label_pc_187f.lr.ph, !insn.addr !146

dec_label_pc_187f.lr.ph:                          ; preds = %dec_label_pc_17fb
  %5 = trunc i32 %1 to i8
  store i64 0, i64* %storemerge2.reg2mem
  br label %dec_label_pc_187f

dec_label_pc_182c:                                ; preds = %dec_label_pc_189f
  %6 = call i32 (i32*, i32*, ...) @swscanf(i32* %14, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_3054, i64 0, i64 0)), !insn.addr !147
  %7 = add i64 %storemerge2.reload, %arg1, !insn.addr !148
  %8 = inttoptr i64 %7 to i8*, !insn.addr !149
  store i8 %5, i8* %8, align 1, !insn.addr !149
  %9 = add i64 %storemerge2.reload, 1, !insn.addr !150
  %10 = icmp ult i64 %9, %arg2, !insn.addr !145
  %11 = icmp eq i1 %10, false, !insn.addr !146
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !146
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !146
  br i1 %11, label %dec_label_pc_18c3, label %dec_label_pc_187f, !insn.addr !146

dec_label_pc_187f:                                ; preds = %dec_label_pc_187f.lr.ph, %dec_label_pc_182c
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %12 = mul i64 %storemerge2.reload, 8, !insn.addr !151
  %13 = add i64 %12, %arg3, !insn.addr !152
  %14 = inttoptr i64 %13 to i32*, !insn.addr !153
  %15 = load i32, i32* %14, align 4, !insn.addr !153
  %16 = call i32 @iswxdigit(i32 %15), !insn.addr !154
  %17 = icmp eq i32 %16, 0, !insn.addr !155
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !156
  br i1 %17, label %dec_label_pc_18c3, label %dec_label_pc_189f, !insn.addr !156

dec_label_pc_189f:                                ; preds = %dec_label_pc_187f
  %18 = or i64 %12, 4, !insn.addr !157
  %19 = add i64 %18, %arg3, !insn.addr !158
  %20 = inttoptr i64 %19 to i32*, !insn.addr !159
  %21 = load i32, i32* %20, align 4, !insn.addr !159
  %22 = call i32 @iswxdigit(i32 %21), !insn.addr !160
  %23 = icmp eq i32 %22, 0, !insn.addr !161
  %24 = icmp eq i1 %23, false, !insn.addr !162
  store i64 %storemerge2.reload, i64* %storemerge.lcssa.reg2mem, !insn.addr !162
  br i1 %24, label %dec_label_pc_182c, label %dec_label_pc_18c3, !insn.addr !162

dec_label_pc_18c3:                                ; preds = %dec_label_pc_182c, %dec_label_pc_187f, %dec_label_pc_189f, %dec_label_pc_17fb
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !163
  %26 = icmp eq i64 %2, %25, !insn.addr !163
  store i64 %storemerge.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !164
  br i1 %26, label %dec_label_pc_18db, label %dec_label_pc_18d6, !insn.addr !164

dec_label_pc_18d6:                                ; preds = %dec_label_pc_18c3
  call void @__stack_chk_fail(), !insn.addr !165
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !165
  br label %dec_label_pc_18db, !insn.addr !165

dec_label_pc_18db:                                ; preds = %dec_label_pc_18d6, %dec_label_pc_18c3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !166

; uselistorder directives
  uselistorder i32* %14, { 1, 0 }
  uselistorder i64 %storemerge2.reload, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i32)* @iswxdigit, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_18c3, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_187f, { 1, 0 }
}

define i64 @globalReturnsTrue() local_unnamed_addr {
dec_label_pc_18dd:
  ret i64 1, !insn.addr !167

; uselistorder directives
  uselistorder i64 1, { 0, 2, 1, 3, 4 }
}

define i64 @globalReturnsFalse() local_unnamed_addr {
dec_label_pc_18ec:
  ret i64 0, !insn.addr !168
}

define i64 @globalReturnsTrueOrFalse() local_unnamed_addr {
dec_label_pc_18fb:
  %0 = call i32 @rand(), !insn.addr !169
  %1 = srem i32 %0, 2, !insn.addr !170
  %2 = zext i32 %1 to i64, !insn.addr !171
  ret i64 %2, !insn.addr !172
}

define i64 @good1() local_unnamed_addr {
dec_label_pc_191d:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173
}

define i64 @good2() local_unnamed_addr {
dec_label_pc_1928:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !174
}

define i64 @good3() local_unnamed_addr {
dec_label_pc_1933:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !175
}

define i64 @good4() local_unnamed_addr {
dec_label_pc_193e:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !176
}

define i64 @good5() local_unnamed_addr {
dec_label_pc_1949:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !177
}

define i64 @good6() local_unnamed_addr {
dec_label_pc_1954:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178
}

define i64 @good7() local_unnamed_addr {
dec_label_pc_195f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !179
}

define i64 @good8() local_unnamed_addr {
dec_label_pc_196a:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180
}

define i64 @good9() local_unnamed_addr {
dec_label_pc_1975:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !181
}

define i64 @bad1() local_unnamed_addr {
dec_label_pc_1980:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !182
}

define i64 @bad2() local_unnamed_addr {
dec_label_pc_198b:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183
}

define i64 @bad3() local_unnamed_addr {
dec_label_pc_1996:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !184
}

define i64 @bad4() local_unnamed_addr {
dec_label_pc_19a1:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !185
}

define i64 @bad5() local_unnamed_addr {
dec_label_pc_19ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !186
}

define i64 @bad6() local_unnamed_addr {
dec_label_pc_19b7:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !187
}

define i64 @bad7() local_unnamed_addr {
dec_label_pc_19c2:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !188
}

define i64 @bad8() local_unnamed_addr {
dec_label_pc_19cd:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !189
}

define i64 @bad9() local_unnamed_addr {
dec_label_pc_19d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !190
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_snprintf_11_bad() local_unnamed_addr {
dec_label_pc_19e3:
  %rax.0.reg2mem = alloca i64, !insn.addr !191
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !192
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !193
  %1 = bitcast i64* %stack_var_-232 to i8*
  %2 = call i64 @globalReturnsTrue(), !insn.addr !194
  %3 = trunc i64 %2 to i32, !insn.addr !195
  %4 = icmp eq i32 %3, 0, !insn.addr !195
  br i1 %4, label %dec_label_pc_1c4d, label %dec_label_pc_1aac, !insn.addr !196

dec_label_pc_1aac:                                ; preds = %dec_label_pc_19e3
  %5 = call i32 @strlen(i8* nonnull %1), !insn.addr !197
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !198
  %cond = icmp eq i32 %6, -1
  br i1 %cond, label %dec_label_pc_1c4d, label %dec_label_pc_1af3

dec_label_pc_1af3:                                ; preds = %dec_label_pc_1aac
  %7 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !199
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !200
  %8 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !201
  %9 = call i16 @htons(i16 27015), !insn.addr !202
  %10 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !203
  %11 = call i32 @connect(i32 %6, %sockaddr* nonnull %10, i32 16), !insn.addr !203
  %12 = icmp eq i32 %11, -1, !insn.addr !204
  br i1 %12, label %dec_label_pc_1c40, label %dec_label_pc_1b60, !insn.addr !205

dec_label_pc_1b60:                                ; preds = %dec_label_pc_1af3
  %13 = sext i32 %5 to i64, !insn.addr !197
  %14 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !206
  %15 = add i64 %13, %14
  %16 = inttoptr i64 %15 to i64*, !insn.addr !207
  %17 = sub i32 99, %5, !insn.addr !207
  %18 = call i32 @recv(i32 %6, i64* %16, i32 %17, i32 0), !insn.addr !207
  %19 = add i32 %18, 1
  %20 = icmp ult i32 %19, 2
  br i1 %20, label %dec_label_pc_1c40, label %dec_label_pc_1bb3, !insn.addr !208

dec_label_pc_1bb3:                                ; preds = %dec_label_pc_1b60
  %21 = sext i32 %18 to i64, !insn.addr !209
  %22 = add i64 %15, %21, !insn.addr !210
  %23 = inttoptr i64 %22 to i8*, !insn.addr !211
  store i8 0, i8* %23, align 1, !insn.addr !211
  %24 = call i8* @strchr(i8* nonnull %1, i32 13), !insn.addr !212
  %25 = icmp eq i8* %24, null, !insn.addr !213
  br i1 %25, label %dec_label_pc_1c02, label %dec_label_pc_1bf8, !insn.addr !214

dec_label_pc_1bf8:                                ; preds = %dec_label_pc_1bb3
  store i8 0, i8* %24, align 1, !insn.addr !215
  br label %dec_label_pc_1c02, !insn.addr !215

dec_label_pc_1c02:                                ; preds = %dec_label_pc_1bf8, %dec_label_pc_1bb3
  %26 = call i8* @strchr(i8* nonnull %1, i32 10), !insn.addr !216
  %27 = icmp eq i8* %26, null, !insn.addr !217
  br i1 %27, label %dec_label_pc_1c40, label %dec_label_pc_1c27, !insn.addr !218

dec_label_pc_1c27:                                ; preds = %dec_label_pc_1c02
  store i8 0, i8* %26, align 1, !insn.addr !219
  br label %dec_label_pc_1c40, !insn.addr !220

dec_label_pc_1c40:                                ; preds = %dec_label_pc_1b60, %dec_label_pc_1c02, %dec_label_pc_1c27, %dec_label_pc_1af3
  %28 = call i32 @close(i32 %6), !insn.addr !221
  br label %dec_label_pc_1c4d, !insn.addr !221

dec_label_pc_1c4d:                                ; preds = %dec_label_pc_1aac, %dec_label_pc_1c40, %dec_label_pc_19e3
  %29 = call i64 @globalReturnsTrue(), !insn.addr !222
  %30 = trunc i64 %29 to i32, !insn.addr !223
  %31 = icmp eq i32 %30, 0, !insn.addr !223
  br i1 %31, label %dec_label_pc_1cef, label %dec_label_pc_1c5f, !insn.addr !224

dec_label_pc_1c5f:                                ; preds = %dec_label_pc_1c4d
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !225
  %32 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !226
  %33 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %32, i32 99, i8* nonnull %1), !insn.addr !226
  %34 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !227
  br label %dec_label_pc_1cef, !insn.addr !227

dec_label_pc_1cef:                                ; preds = %dec_label_pc_1c5f, %dec_label_pc_1c4d
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !228
  %36 = icmp eq i64 %0, %35, !insn.addr !228
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !229
  br i1 %36, label %dec_label_pc_1d04, label %dec_label_pc_1cff, !insn.addr !229

dec_label_pc_1cff:                                ; preds = %dec_label_pc_1cef
  call void @__stack_chk_fail(), !insn.addr !230
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !230
  br label %dec_label_pc_1d04, !insn.addr !230

dec_label_pc_1d04:                                ; preds = %dec_label_pc_1cff, %dec_label_pc_1cef
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !231

; uselistorder directives
  uselistorder i32 %18, { 1, 0 }
  uselistorder i32 %6, { 3, 1, 2, 0 }
  uselistorder i8* %1, { 3, 0, 1, 2 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1c4d, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1c40, { 2, 1, 0, 3 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1d06:
  %rax.0.reg2mem = alloca i64, !insn.addr !232
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !233
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !234
  %1 = call i64 @globalReturnsTrue(), !insn.addr !235
  %2 = trunc i64 %1 to i32, !insn.addr !236
  %3 = icmp eq i32 %2, 0, !insn.addr !236
  br i1 %3, label %dec_label_pc_1f70, label %dec_label_pc_1dcf, !insn.addr !237

dec_label_pc_1dcf:                                ; preds = %dec_label_pc_1d06
  %4 = bitcast i64* %stack_var_-232 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !238
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !239
  %cond = icmp eq i32 %6, -1
  br i1 %cond, label %dec_label_pc_1f70, label %dec_label_pc_1e16

dec_label_pc_1e16:                                ; preds = %dec_label_pc_1dcf
  %7 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !240
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !241
  %8 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !242
  %9 = call i16 @htons(i16 27015), !insn.addr !243
  %10 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !244
  %11 = call i32 @connect(i32 %6, %sockaddr* nonnull %10, i32 16), !insn.addr !244
  %12 = icmp eq i32 %11, -1, !insn.addr !245
  br i1 %12, label %dec_label_pc_1f63, label %dec_label_pc_1e83, !insn.addr !246

dec_label_pc_1e83:                                ; preds = %dec_label_pc_1e16
  %13 = sext i32 %5 to i64, !insn.addr !238
  %14 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !247
  %15 = add i64 %13, %14
  %16 = inttoptr i64 %15 to i64*, !insn.addr !248
  %17 = sub i32 99, %5, !insn.addr !248
  %18 = call i32 @recv(i32 %6, i64* %16, i32 %17, i32 0), !insn.addr !248
  %19 = add i32 %18, 1
  %20 = icmp ult i32 %19, 2
  br i1 %20, label %dec_label_pc_1f63, label %dec_label_pc_1ed6, !insn.addr !249

dec_label_pc_1ed6:                                ; preds = %dec_label_pc_1e83
  %21 = sext i32 %18 to i64, !insn.addr !250
  %22 = add i64 %15, %21, !insn.addr !251
  %23 = inttoptr i64 %22 to i8*, !insn.addr !252
  store i8 0, i8* %23, align 1, !insn.addr !252
  %24 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !253
  %25 = icmp eq i8* %24, null, !insn.addr !254
  br i1 %25, label %dec_label_pc_1f25, label %dec_label_pc_1f1b, !insn.addr !255

dec_label_pc_1f1b:                                ; preds = %dec_label_pc_1ed6
  store i8 0, i8* %24, align 1, !insn.addr !256
  br label %dec_label_pc_1f25, !insn.addr !256

dec_label_pc_1f25:                                ; preds = %dec_label_pc_1f1b, %dec_label_pc_1ed6
  %26 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !257
  %27 = icmp eq i8* %26, null, !insn.addr !258
  br i1 %27, label %dec_label_pc_1f63, label %dec_label_pc_1f4a, !insn.addr !259

dec_label_pc_1f4a:                                ; preds = %dec_label_pc_1f25
  store i8 0, i8* %26, align 1, !insn.addr !260
  br label %dec_label_pc_1f63, !insn.addr !261

dec_label_pc_1f63:                                ; preds = %dec_label_pc_1e83, %dec_label_pc_1f25, %dec_label_pc_1f4a, %dec_label_pc_1e16
  %28 = call i32 @close(i32 %6), !insn.addr !262
  br label %dec_label_pc_1f70, !insn.addr !262

dec_label_pc_1f70:                                ; preds = %dec_label_pc_1dcf, %dec_label_pc_1f63, %dec_label_pc_1d06
  %29 = call i64 @globalReturnsFalse(), !insn.addr !263
  %30 = trunc i64 %29 to i32, !insn.addr !264
  %31 = icmp eq i32 %30, 0, !insn.addr !264
  br i1 %31, label %dec_label_pc_1f92, label %dec_label_pc_1f7e, !insn.addr !265

dec_label_pc_1f7e:                                ; preds = %dec_label_pc_1f70
  %32 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_307e to i64*)), !insn.addr !266
  br label %dec_label_pc_202c, !insn.addr !267

dec_label_pc_1f92:                                ; preds = %dec_label_pc_1f70
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !268
  %33 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !269
  %34 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %33, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3093, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !269
  %35 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !270
  br label %dec_label_pc_202c, !insn.addr !270

dec_label_pc_202c:                                ; preds = %dec_label_pc_1f92, %dec_label_pc_1f7e
  %36 = call i64 @__readfsqword(i64 40), !insn.addr !271
  %37 = icmp eq i64 %0, %36, !insn.addr !271
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !272
  br i1 %37, label %dec_label_pc_2041, label %dec_label_pc_203c, !insn.addr !272

dec_label_pc_203c:                                ; preds = %dec_label_pc_202c
  call void @__stack_chk_fail(), !insn.addr !273
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !273
  br label %dec_label_pc_2041, !insn.addr !273

dec_label_pc_2041:                                ; preds = %dec_label_pc_203c, %dec_label_pc_202c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !274

; uselistorder directives
  uselistorder i32 %18, { 1, 0 }
  uselistorder i32 %6, { 3, 1, 2, 0 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1f70, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1f63, { 2, 1, 0, 3 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_2043:
  %rax.0.reg2mem = alloca i64, !insn.addr !275
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !276
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !277
  %1 = call i64 @globalReturnsTrue(), !insn.addr !278
  %2 = trunc i64 %1 to i32, !insn.addr !279
  %3 = icmp eq i32 %2, 0, !insn.addr !279
  br i1 %3, label %dec_label_pc_22ad, label %dec_label_pc_210c, !insn.addr !280

dec_label_pc_210c:                                ; preds = %dec_label_pc_2043
  %4 = bitcast i64* %stack_var_-232 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !281
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !282
  %cond = icmp eq i32 %6, -1
  br i1 %cond, label %dec_label_pc_22ad, label %dec_label_pc_2153

dec_label_pc_2153:                                ; preds = %dec_label_pc_210c
  %7 = call i64* @memset(i64* nonnull %stack_var_-248, i32 0, i32 16), !insn.addr !283
  store i64 2, i64* %stack_var_-248, align 8, !insn.addr !284
  %8 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !285
  %9 = call i16 @htons(i16 27015), !insn.addr !286
  %10 = bitcast i64* %stack_var_-248 to %sockaddr*, !insn.addr !287
  %11 = call i32 @connect(i32 %6, %sockaddr* nonnull %10, i32 16), !insn.addr !287
  %12 = icmp eq i32 %11, -1, !insn.addr !288
  br i1 %12, label %dec_label_pc_22a0, label %dec_label_pc_21c0, !insn.addr !289

dec_label_pc_21c0:                                ; preds = %dec_label_pc_2153
  %13 = sext i32 %5 to i64, !insn.addr !281
  %14 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !290
  %15 = add i64 %13, %14
  %16 = inttoptr i64 %15 to i64*, !insn.addr !291
  %17 = sub i32 99, %5, !insn.addr !291
  %18 = call i32 @recv(i32 %6, i64* %16, i32 %17, i32 0), !insn.addr !291
  %19 = add i32 %18, 1
  %20 = icmp ult i32 %19, 2
  br i1 %20, label %dec_label_pc_22a0, label %dec_label_pc_2213, !insn.addr !292

dec_label_pc_2213:                                ; preds = %dec_label_pc_21c0
  %21 = sext i32 %18 to i64, !insn.addr !293
  %22 = add i64 %15, %21, !insn.addr !294
  %23 = inttoptr i64 %22 to i8*, !insn.addr !295
  store i8 0, i8* %23, align 1, !insn.addr !295
  %24 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !296
  %25 = icmp eq i8* %24, null, !insn.addr !297
  br i1 %25, label %dec_label_pc_2262, label %dec_label_pc_2258, !insn.addr !298

dec_label_pc_2258:                                ; preds = %dec_label_pc_2213
  store i8 0, i8* %24, align 1, !insn.addr !299
  br label %dec_label_pc_2262, !insn.addr !299

dec_label_pc_2262:                                ; preds = %dec_label_pc_2258, %dec_label_pc_2213
  %26 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !300
  %27 = icmp eq i8* %26, null, !insn.addr !301
  br i1 %27, label %dec_label_pc_22a0, label %dec_label_pc_2287, !insn.addr !302

dec_label_pc_2287:                                ; preds = %dec_label_pc_2262
  store i8 0, i8* %26, align 1, !insn.addr !303
  br label %dec_label_pc_22a0, !insn.addr !304

dec_label_pc_22a0:                                ; preds = %dec_label_pc_21c0, %dec_label_pc_2262, %dec_label_pc_2287, %dec_label_pc_2153
  %28 = call i32 @close(i32 %6), !insn.addr !305
  br label %dec_label_pc_22ad, !insn.addr !305

dec_label_pc_22ad:                                ; preds = %dec_label_pc_210c, %dec_label_pc_22a0, %dec_label_pc_2043
  %29 = call i64 @globalReturnsTrue(), !insn.addr !306
  %30 = trunc i64 %29 to i32, !insn.addr !307
  %31 = icmp eq i32 %30, 0, !insn.addr !307
  br i1 %31, label %dec_label_pc_2359, label %dec_label_pc_22bf, !insn.addr !308

dec_label_pc_22bf:                                ; preds = %dec_label_pc_22ad
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !309
  %32 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !310
  %33 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %32, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_3093, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !310
  %34 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !311
  br label %dec_label_pc_2359, !insn.addr !311

dec_label_pc_2359:                                ; preds = %dec_label_pc_22bf, %dec_label_pc_22ad
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !312
  %36 = icmp eq i64 %0, %35, !insn.addr !312
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !313
  br i1 %36, label %dec_label_pc_236e, label %dec_label_pc_2369, !insn.addr !313

dec_label_pc_2369:                                ; preds = %dec_label_pc_2359
  call void @__stack_chk_fail(), !insn.addr !314
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !314
  br label %dec_label_pc_236e, !insn.addr !314

dec_label_pc_236e:                                ; preds = %dec_label_pc_2369, %dec_label_pc_2359
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !315

; uselistorder directives
  uselistorder i32 %18, { 1, 0 }
  uselistorder i32 %6, { 3, 1, 2, 0 }
  uselistorder i64* %stack_var_-248, { 0, 2, 1 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i8* (i8*, i32)* @strchr, { 3, 5, 4, 2, 1, 0, 6 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @connect, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @inet_addr, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 -1, { 3, 0, 4, 1, 5, 2 }
  uselistorder i32 (i32, i32, i32)* @socket, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_22ad, { 1, 0, 2 }
  uselistorder label %dec_label_pc_22a0, { 2, 1, 0, 3 }
}

define i64 @goodG2B1() local_unnamed_addr {
dec_label_pc_2370:
  %rax.0.reg2mem = alloca i64, !insn.addr !316
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !317
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !318
  %1 = call i64 @globalReturnsFalse(), !insn.addr !319
  %2 = trunc i64 %1 to i32, !insn.addr !320
  %3 = icmp eq i32 %2, 0, !insn.addr !320
  br i1 %3, label %dec_label_pc_2446, label %dec_label_pc_2435, !insn.addr !321

dec_label_pc_2435:                                ; preds = %dec_label_pc_2370
  %4 = call i64 @printLine(i64* bitcast ([21 x i8]* @global_var_307e to i64*)), !insn.addr !322
  br label %dec_label_pc_2468, !insn.addr !323

dec_label_pc_2446:                                ; preds = %dec_label_pc_2370
  %5 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !324
  store i64 8247343692658534758, i64* %stack_var_-232, align 8, !insn.addr !325
  %6 = add i64 %5, 8, !insn.addr !326
  %7 = inttoptr i64 %6 to i64*, !insn.addr !326
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !326
  br label %dec_label_pc_2468, !insn.addr !326

dec_label_pc_2468:                                ; preds = %dec_label_pc_2446, %dec_label_pc_2435
  %8 = call i64 @globalReturnsTrue(), !insn.addr !327
  %9 = trunc i64 %8 to i32, !insn.addr !328
  %10 = icmp eq i32 %9, 0, !insn.addr !328
  br i1 %10, label %dec_label_pc_250a, label %dec_label_pc_247a, !insn.addr !329

dec_label_pc_247a:                                ; preds = %dec_label_pc_2468
  %11 = bitcast i64* %stack_var_-232 to i8*
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !330
  %12 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !331
  %13 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %12, i32 99, i8* nonnull %11), !insn.addr !331
  %14 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !332
  br label %dec_label_pc_250a, !insn.addr !332

dec_label_pc_250a:                                ; preds = %dec_label_pc_247a, %dec_label_pc_2468
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !333
  %16 = icmp eq i64 %0, %15, !insn.addr !333
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !334
  br i1 %16, label %dec_label_pc_251f, label %dec_label_pc_251a, !insn.addr !334

dec_label_pc_251a:                                ; preds = %dec_label_pc_250a
  call void @__stack_chk_fail(), !insn.addr !335
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !335
  br label %dec_label_pc_251f, !insn.addr !335

dec_label_pc_251f:                                ; preds = %dec_label_pc_251a, %dec_label_pc_250a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !336

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 2, 0, 1, 3 }
  uselistorder i64 ()* @globalReturnsFalse, { 1, 0 }
}

define i64 @goodG2B2() local_unnamed_addr {
dec_label_pc_2521:
  %rax.0.reg2mem = alloca i64, !insn.addr !337
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !338
  store i64 0, i64* %stack_var_-232, align 8, !insn.addr !339
  %1 = call i64 @globalReturnsTrue(), !insn.addr !340
  %2 = trunc i64 %1 to i32, !insn.addr !341
  %3 = icmp eq i32 %2, 0, !insn.addr !341
  br i1 %3, label %dec_label_pc_2608, label %dec_label_pc_25e6, !insn.addr !342

dec_label_pc_25e6:                                ; preds = %dec_label_pc_2521
  %4 = ptrtoint i64* %stack_var_-232 to i64, !insn.addr !343
  store i64 8247343692658534758, i64* %stack_var_-232, align 8, !insn.addr !344
  %5 = add i64 %4, 8, !insn.addr !345
  %6 = inttoptr i64 %5 to i64*, !insn.addr !345
  store i64 32777976880262761, i64* %6, align 8, !insn.addr !345
  br label %dec_label_pc_2608, !insn.addr !345

dec_label_pc_2608:                                ; preds = %dec_label_pc_25e6, %dec_label_pc_2521
  %7 = call i64 @globalReturnsTrue(), !insn.addr !346
  %8 = trunc i64 %7 to i32, !insn.addr !347
  %9 = icmp eq i32 %8, 0, !insn.addr !347
  br i1 %9, label %dec_label_pc_26aa, label %dec_label_pc_261a, !insn.addr !348

dec_label_pc_261a:                                ; preds = %dec_label_pc_2608
  %10 = bitcast i64* %stack_var_-232 to i8*
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !349
  %11 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !350
  %12 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %11, i32 99, i8* nonnull %10), !insn.addr !350
  %13 = call i64 @printLine(i64* nonnull %stack_var_-120), !insn.addr !351
  br label %dec_label_pc_26aa, !insn.addr !351

dec_label_pc_26aa:                                ; preds = %dec_label_pc_261a, %dec_label_pc_2608
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !352
  %15 = icmp eq i64 %0, %14, !insn.addr !352
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !353
  br i1 %15, label %dec_label_pc_26bf, label %dec_label_pc_26ba, !insn.addr !353

dec_label_pc_26ba:                                ; preds = %dec_label_pc_26aa
  call void @__stack_chk_fail(), !insn.addr !354
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !354
  br label %dec_label_pc_26bf, !insn.addr !354

dec_label_pc_26bf:                                ; preds = %dec_label_pc_26ba, %dec_label_pc_26aa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !355

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 2, 0, 1, 3 }
  uselistorder void ()* @__stack_chk_fail, { 5, 1, 2, 3, 4, 6, 0, 7, 8 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 3, 2, 4, 1, 0, 5 }
  uselistorder i32 99, { 0, 1, 3, 2, 5, 4, 7, 6 }
  uselistorder i64 8, { 1, 2, 0 }
  uselistorder i32 0, { 6, 7, 8, 9, 10, 0, 1, 11, 12, 2, 3, 13, 14, 4, 5, 15, 16, 17 }
  uselistorder i64 ()* @globalReturnsTrue, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_snprintf_11_good() local_unnamed_addr {
dec_label_pc_26c1:
  %0 = call i64 @goodB2G1(), !insn.addr !356
  %1 = call i64 @goodB2G2(), !insn.addr !357
  %2 = call i64 @goodG2B1(), !insn.addr !358
  %3 = call i64 @goodG2B2(), !insn.addr !359
  ret i64 %3, !insn.addr !360
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_26f4:
  %0 = call i32 @time(i32* null), !insn.addr !361
  call void @srand(i32 %0), !insn.addr !362
  %1 = call i64 @printLine(i64* bitcast ([18 x i8]* @global_var_3096 to i64*)), !insn.addr !363
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_snprintf_11_good(), !insn.addr !364
  %3 = call i64 @printLine(i64* bitcast ([16 x i8]* @global_var_30a8 to i64*)), !insn.addr !365
  %4 = call i64 @printLine(i64* bitcast ([17 x i8]* @global_var_30b8 to i64*)), !insn.addr !366
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_snprintf_11_bad(), !insn.addr !367
  %6 = call i64 @printLine(i64* bitcast ([15 x i8]* @global_var_30c9 to i64*)), !insn.addr !368
  ret i64 0, !insn.addr !369

; uselistorder directives
  uselistorder i64 0, { 12, 0, 49, 50, 1, 51, 52, 2, 53, 54, 3, 20, 21, 55, 56, 4, 57, 22, 23, 58, 13, 24, 25, 6, 5, 17, 7, 8, 18, 26, 27, 9, 19, 28, 29, 30, 31, 32, 33, 10, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 14, 15, 59, 60, 16, 11, 61, 48 }
  uselistorder i64 (i64*)* @printLine, { 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2770:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !370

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

declare i32 @inet_addr(i8*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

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
!6 = !{i64 4484}
!7 = !{i64 4500}
!8 = !{i64 4516}
!9 = !{i64 4532}
!10 = !{i64 4548}
!11 = !{i64 4564}
!12 = !{i64 4580}
!13 = !{i64 4596}
!14 = !{i64 4612}
!15 = !{i64 4628}
!16 = !{i64 4644}
!17 = !{i64 4660}
!18 = !{i64 4676}
!19 = !{i64 4692}
!20 = !{i64 4708}
!21 = !{i64 4724}
!22 = !{i64 4740}
!23 = !{i64 4756}
!24 = !{i64 4772}
!25 = !{i64 4788}
!26 = !{i64 4804}
!27 = !{i64 4820}
!28 = !{i64 4863}
!29 = !{i64 4869}
!30 = !{i64 4920}
!31 = !{i64 4984}
!32 = !{i64 4996}
!33 = !{i64 5003}
!34 = !{i64 5006}
!35 = !{i64 5017}
!36 = !{i64 5019}
!37 = !{i64 5026}
!38 = !{i64 5031}
!39 = !{i64 5036}
!40 = !{i64 5044}
!41 = !{i64 5048}
!42 = !{i64 5060}
!43 = !{i64 5065}
!44 = !{i64 5081}
!45 = !{i64 5086}
!46 = !{i64 5095}
!47 = !{i64 5102}
!48 = !{i64 5103}
!49 = !{i64 5119}
!50 = !{i64 5124}
!51 = !{i64 5148}
!52 = !{i64 5155}
!53 = !{i64 5174}
!54 = !{i64 5191}
!55 = !{i64 5198}
!56 = !{i64 5238}
!57 = !{i64 5245}
!58 = !{i64 5258}
!59 = !{i64 5263}
!60 = !{i64 5267}
!61 = !{i64 5272}
!62 = !{i64 5277}
!63 = !{i64 5297}
!64 = !{i64 5304}
!65 = !{i64 5343}
!66 = !{i64 5350}
!67 = !{i64 5389}
!68 = !{i64 5396}
!69 = !{i64 5435}
!70 = !{i64 5442}
!71 = !{i64 5457}
!72 = !{i64 5464}
!73 = !{i64 5481}
!74 = !{i64 5488}
!75 = !{i64 5489}
!76 = !{i64 5504}
!77 = !{i64 5522}
!78 = !{i64 5554}
!79 = !{i64 5564}
!80 = !{i64 5573}
!81 = !{i64 5575}
!82 = !{i64 5581}
!83 = !{i64 5594}
!84 = !{i64 5617}
!85 = !{i64 5624}
!86 = !{i64 5639}
!87 = !{i64 5646}
!88 = !{i64 5663}
!89 = !{i64 5670}
!90 = !{i64 5683}
!91 = !{i64 5692}
!92 = !{i64 5712}
!93 = !{i64 5719}
!94 = !{i64 5740}
!95 = !{i64 5749}
!96 = !{i64 5766}
!97 = !{i64 5773}
!98 = !{i64 5774}
!99 = !{i64 5852}
!100 = !{i64 5856}
!101 = !{i64 5812}
!102 = !{i64 5815}
!103 = !{i64 5821}
!104 = !{i64 5838}
!105 = !{i64 5843}
!106 = !{i64 5868}
!107 = !{i64 5875}
!108 = !{i64 5876}
!109 = !{i64 5900}
!110 = !{i64 5998}
!111 = !{i64 6002}
!112 = !{i64 5966}
!113 = !{i64 5971}
!114 = !{i64 5982}
!115 = !{i64 5987}
!116 = !{i64 5989}
!117 = !{i64 6004}
!118 = !{i64 6009}
!119 = !{i64 6016}
!120 = !{i64 6024}
!121 = !{i64 6027}
!122 = !{i64 6030}
!123 = !{i64 6034}
!124 = !{i64 6037}
!125 = !{i64 6040}
!126 = !{i64 6051}
!127 = !{i64 6053}
!128 = !{i64 6055}
!129 = !{i64 6060}
!130 = !{i64 6070}
!131 = !{i64 6078}
!132 = !{i64 6081}
!133 = !{i64 6084}
!134 = !{i64 6088}
!135 = !{i64 6091}
!136 = !{i64 6094}
!137 = !{i64 6105}
!138 = !{i64 6107}
!139 = !{i64 6121}
!140 = !{i64 6130}
!141 = !{i64 6132}
!142 = !{i64 6138}
!143 = !{i64 6139}
!144 = !{i64 6163}
!145 = !{i64 6265}
!146 = !{i64 6269}
!147 = !{i64 6233}
!148 = !{i64 6249}
!149 = !{i64 6254}
!150 = !{i64 6256}
!151 = !{i64 6275}
!152 = !{i64 6287}
!153 = !{i64 6290}
!154 = !{i64 6294}
!155 = !{i64 6299}
!156 = !{i64 6301}
!157 = !{i64 6311}
!158 = !{i64 6319}
!159 = !{i64 6322}
!160 = !{i64 6326}
!161 = !{i64 6331}
!162 = !{i64 6333}
!163 = !{i64 6347}
!164 = !{i64 6356}
!165 = !{i64 6358}
!166 = !{i64 6364}
!167 = !{i64 6379}
!168 = !{i64 6394}
!169 = !{i64 6403}
!170 = !{i64 6423}
!171 = !{i64 6425}
!172 = !{i64 6428}
!173 = !{i64 6439}
!174 = !{i64 6450}
!175 = !{i64 6461}
!176 = !{i64 6472}
!177 = !{i64 6483}
!178 = !{i64 6494}
!179 = !{i64 6505}
!180 = !{i64 6516}
!181 = !{i64 6527}
!182 = !{i64 6538}
!183 = !{i64 6549}
!184 = !{i64 6560}
!185 = !{i64 6571}
!186 = !{i64 6582}
!187 = !{i64 6593}
!188 = !{i64 6604}
!189 = !{i64 6615}
!190 = !{i64 6626}
!191 = !{i64 6627}
!192 = !{i64 6642}
!193 = !{i64 6657}
!194 = !{i64 6815}
!195 = !{i64 6820}
!196 = !{i64 6822}
!197 = !{i64 6848}
!198 = !{i64 6875}
!199 = !{i64 6919}
!200 = !{i64 6924}
!201 = !{i64 6943}
!202 = !{i64 6959}
!203 = !{i64 6994}
!204 = !{i64 6999}
!205 = !{i64 7002}
!206 = !{i64 7023}
!207 = !{i64 7054}
!208 = !{i64 7072}
!209 = !{i64 7097}
!210 = !{i64 7117}
!211 = !{i64 7120}
!212 = !{i64 7138}
!213 = !{i64 7150}
!214 = !{i64 7158}
!215 = !{i64 7167}
!216 = !{i64 7185}
!217 = !{i64 7197}
!218 = !{i64 7205}
!219 = !{i64 7214}
!220 = !{i64 7217}
!221 = !{i64 7240}
!222 = !{i64 7250}
!223 = !{i64 7255}
!224 = !{i64 7257}
!225 = !{i64 7263}
!226 = !{i64 7390}
!227 = !{i64 7402}
!228 = !{i64 7412}
!229 = !{i64 7421}
!230 = !{i64 7423}
!231 = !{i64 7429}
!232 = !{i64 7430}
!233 = !{i64 7445}
!234 = !{i64 7460}
!235 = !{i64 7618}
!236 = !{i64 7623}
!237 = !{i64 7625}
!238 = !{i64 7651}
!239 = !{i64 7678}
!240 = !{i64 7722}
!241 = !{i64 7727}
!242 = !{i64 7746}
!243 = !{i64 7762}
!244 = !{i64 7797}
!245 = !{i64 7802}
!246 = !{i64 7805}
!247 = !{i64 7826}
!248 = !{i64 7857}
!249 = !{i64 7875}
!250 = !{i64 7900}
!251 = !{i64 7920}
!252 = !{i64 7923}
!253 = !{i64 7941}
!254 = !{i64 7953}
!255 = !{i64 7961}
!256 = !{i64 7970}
!257 = !{i64 7988}
!258 = !{i64 8000}
!259 = !{i64 8008}
!260 = !{i64 8017}
!261 = !{i64 8020}
!262 = !{i64 8043}
!263 = !{i64 8053}
!264 = !{i64 8058}
!265 = !{i64 8060}
!266 = !{i64 8072}
!267 = !{i64 8077}
!268 = !{i64 8082}
!269 = !{i64 8219}
!270 = !{i64 8231}
!271 = !{i64 8241}
!272 = !{i64 8250}
!273 = !{i64 8252}
!274 = !{i64 8258}
!275 = !{i64 8259}
!276 = !{i64 8274}
!277 = !{i64 8289}
!278 = !{i64 8447}
!279 = !{i64 8452}
!280 = !{i64 8454}
!281 = !{i64 8480}
!282 = !{i64 8507}
!283 = !{i64 8551}
!284 = !{i64 8556}
!285 = !{i64 8575}
!286 = !{i64 8591}
!287 = !{i64 8626}
!288 = !{i64 8631}
!289 = !{i64 8634}
!290 = !{i64 8655}
!291 = !{i64 8686}
!292 = !{i64 8704}
!293 = !{i64 8729}
!294 = !{i64 8749}
!295 = !{i64 8752}
!296 = !{i64 8770}
!297 = !{i64 8782}
!298 = !{i64 8790}
!299 = !{i64 8799}
!300 = !{i64 8817}
!301 = !{i64 8829}
!302 = !{i64 8837}
!303 = !{i64 8846}
!304 = !{i64 8849}
!305 = !{i64 8872}
!306 = !{i64 8882}
!307 = !{i64 8887}
!308 = !{i64 8889}
!309 = !{i64 8895}
!310 = !{i64 9032}
!311 = !{i64 9044}
!312 = !{i64 9054}
!313 = !{i64 9063}
!314 = !{i64 9065}
!315 = !{i64 9071}
!316 = !{i64 9072}
!317 = !{i64 9087}
!318 = !{i64 9102}
!319 = !{i64 9260}
!320 = !{i64 9265}
!321 = !{i64 9267}
!322 = !{i64 9279}
!323 = !{i64 9284}
!324 = !{i64 9286}
!325 = !{i64 9313}
!326 = !{i64 9316}
!327 = !{i64 9325}
!328 = !{i64 9330}
!329 = !{i64 9332}
!330 = !{i64 9338}
!331 = !{i64 9465}
!332 = !{i64 9477}
!333 = !{i64 9487}
!334 = !{i64 9496}
!335 = !{i64 9498}
!336 = !{i64 9504}
!337 = !{i64 9505}
!338 = !{i64 9520}
!339 = !{i64 9535}
!340 = !{i64 9693}
!341 = !{i64 9698}
!342 = !{i64 9700}
!343 = !{i64 9702}
!344 = !{i64 9729}
!345 = !{i64 9732}
!346 = !{i64 9741}
!347 = !{i64 9746}
!348 = !{i64 9748}
!349 = !{i64 9754}
!350 = !{i64 9881}
!351 = !{i64 9893}
!352 = !{i64 9903}
!353 = !{i64 9912}
!354 = !{i64 9914}
!355 = !{i64 9920}
!356 = !{i64 9934}
!357 = !{i64 9944}
!358 = !{i64 9954}
!359 = !{i64 9964}
!360 = !{i64 9971}
!361 = !{i64 9996}
!362 = !{i64 10003}
!363 = !{i64 10018}
!364 = !{i64 10028}
!365 = !{i64 10043}
!366 = !{i64 10058}
!367 = !{i64 10068}
!368 = !{i64 10083}
!369 = !{i64 10094}
!370 = !{i64 10108}
