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
@global_var_3074 = constant [10 x i8] c"127.0.0.1\00"
@global_var_307e = constant [18 x i8] c"Calling good()...\00"
@global_var_3090 = constant [16 x i8] c"Finished good()\00"
@global_var_30a0 = constant [17 x i8] c"Calling bad()...\00"
@global_var_30b1 = constant [15 x i8] c"Finished bad()\00"
@global_var_30c0 = constant [21 x i8] c"Benign, fixed string\00"
@global_var_30d5 = constant [3 x i8] c"%s\00"
@1 = external global i32
@global_var_5018 = global %_IO_FILE* null
@global_var_5020 = local_unnamed_addr global i8 0
@global_var_3051 = external constant i8*
@global_var_5038 = local_unnamed_addr global i32 0
@global_var_503c = local_unnamed_addr global i32 0
@global_var_5040 = local_unnamed_addr global i32 0
@global_var_5044 = local_unnamed_addr global i32 0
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

define i64* @function_1210(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1220(i32 %fd) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @close(i32 %fd), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_1230(i32 %seed) local_unnamed_addr {
dec_label_pc_1230:
  call void @srand(i32 %seed), !insn.addr !17
  ret void, !insn.addr !17
}

define i32 @function_1240(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1250(i8* %cp) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @inet_addr(i8* %cp), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1260(i32* %timer) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @time(i32* %timer), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1270(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_1280(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_1290(%_IO_FILE* %s, i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_1290:
  %0 = call i32 @vfprintf(%_IO_FILE* %s, i8* %format, i64 %arg), !insn.addr !23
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
  %3 = call i32 @__libc_start_main(i64 8721, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !28
  %4 = call i64 @__asm_hlt(), !insn.addr !29
  unreachable, !insn.addr !29
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1310:
  ret i64 ptrtoint (%_IO_FILE** @global_var_5018 to i64), !insn.addr !30
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1340:
  ret i64 0, !insn.addr !31
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1380:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_5020, align 1, !insn.addr !32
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
  store i8 1, i8* @global_var_5020, align 1, !insn.addr !39
  ret i64 %9, !insn.addr !40

dec_label_pc_13b8:                                ; preds = %dec_label_pc_1380
  ret i64 %1, !insn.addr !41

; uselistorder directives
  uselistorder i8* @global_var_5020, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !42
  ret i64 %0, !insn.addr !42
}

define i64 @printLine(i64 %arg1) local_unnamed_addr {
dec_label_pc_13c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %0 = icmp eq i64 %arg1, 0, !insn.addr !44
  br i1 %0, label %dec_label_pc_13ec, label %dec_label_pc_13e0, !insn.addr !45

dec_label_pc_13e0:                                ; preds = %dec_label_pc_13c9
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !46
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
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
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

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_bad() local_unnamed_addr {
dec_label_pc_19e3:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !191
  %rcx.06.reg2mem = alloca i64, !insn.addr !191
  %rcx.0.ph.reg2mem = alloca i64, !insn.addr !191
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !192
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !193
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !194
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !195
  %7 = icmp eq i32 %6, -1, !insn.addr !196
  br i1 %7, label %dec_label_pc_1c05, label %dec_label_pc_1aba, !insn.addr !197

dec_label_pc_1aba:                                ; preds = %dec_label_pc_19e3
  %8 = call i64* @memset(i64* nonnull %stack_var_-136, i32 0, i32 16), !insn.addr !198
  store i64 2, i64* %stack_var_-136, align 8, !insn.addr !199
  %9 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !200
  %10 = call i16 @htons(i16 27015), !insn.addr !201
  %11 = ptrtoint i64* %stack_var_-136 to i64, !insn.addr !202
  %12 = bitcast i64* %stack_var_-136 to %sockaddr*, !insn.addr !203
  %13 = call i32 @connect(i32 %6, %sockaddr* nonnull %12, i32 16), !insn.addr !203
  %14 = icmp eq i32 %13, -1, !insn.addr !204
  store i64 %11, i64* %rcx.0.ph.reg2mem, !insn.addr !205
  br i1 %14, label %dec_label_pc_1bf8, label %dec_label_pc_1b18, !insn.addr !205

dec_label_pc_1b18:                                ; preds = %dec_label_pc_1aba
  %15 = sext i32 %5 to i64, !insn.addr !194
  %16 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !206
  %17 = add i64 %15, %16
  %18 = inttoptr i64 %17 to i64*, !insn.addr !207
  %19 = sub i32 99, %5, !insn.addr !207
  %20 = call i32 @recv(i32 %6, i64* %18, i32 %19, i32 0), !insn.addr !207
  %21 = add i32 %20, 1
  %22 = icmp ult i32 %21, 2
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !208
  br i1 %22, label %dec_label_pc_1bf8, label %dec_label_pc_1b6b, !insn.addr !208

dec_label_pc_1b6b:                                ; preds = %dec_label_pc_1b18
  %23 = sext i32 %20 to i64, !insn.addr !209
  %24 = add i64 %17, %23, !insn.addr !210
  %25 = inttoptr i64 %24 to i8*, !insn.addr !211
  store i8 0, i8* %25, align 1, !insn.addr !211
  %26 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !212
  %27 = icmp eq i8* %26, null, !insn.addr !213
  br i1 %27, label %dec_label_pc_1bba, label %dec_label_pc_1bb0, !insn.addr !214

dec_label_pc_1bb0:                                ; preds = %dec_label_pc_1b6b
  store i8 0, i8* %26, align 1, !insn.addr !215
  br label %dec_label_pc_1bba, !insn.addr !215

dec_label_pc_1bba:                                ; preds = %dec_label_pc_1bb0, %dec_label_pc_1b6b
  %28 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !216
  %29 = icmp eq i8* %28, null, !insn.addr !217
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !218
  br i1 %29, label %dec_label_pc_1bf8, label %dec_label_pc_1bdf, !insn.addr !218

dec_label_pc_1bdf:                                ; preds = %dec_label_pc_1bba
  store i8 0, i8* %28, align 1, !insn.addr !219
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !220
  br label %dec_label_pc_1bf8, !insn.addr !220

dec_label_pc_1bf8:                                ; preds = %dec_label_pc_1aba, %dec_label_pc_1bdf, %dec_label_pc_1bba, %dec_label_pc_1b18
  %rcx.0.ph.reload = load i64, i64* %rcx.0.ph.reg2mem
  %30 = call i32 @close(i32 %6), !insn.addr !221
  store i64 %rcx.0.ph.reload, i64* %rcx.06.reg2mem, !insn.addr !221
  br label %dec_label_pc_1c05, !insn.addr !221

dec_label_pc_1c05:                                ; preds = %dec_label_pc_19e3, %dec_label_pc_1bf8
  %rcx.06.reload = load i64, i64* %rcx.06.reg2mem
  store i32 1, i32* @global_var_5038, align 4, !insn.addr !222
  %31 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !223
  %32 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_badVaSink(i64 %31, i64 %31, i64 %31, i64 %rcx.06.reload, i64 %2, i64 %1), !insn.addr !224
  %33 = call i64 @__readfsqword(i64 40), !insn.addr !225
  %34 = icmp eq i64 %3, %33, !insn.addr !225
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !226
  br i1 %34, label %dec_label_pc_1c42, label %dec_label_pc_1c3d, !insn.addr !226

dec_label_pc_1c3d:                                ; preds = %dec_label_pc_1c05
  call void @__stack_chk_fail(), !insn.addr !227
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !227
  br label %dec_label_pc_1c42, !insn.addr !227

dec_label_pc_1c42:                                ; preds = %dec_label_pc_1c3d, %dec_label_pc_1c05
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !228

; uselistorder directives
  uselistorder i64 %31, { 1, 0, 2 }
  uselistorder i32 %20, { 1, 0 }
  uselistorder i32 %6, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-136, { 0, 2, 3, 1 }
  uselistorder i64* %rcx.0.ph.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder label %dec_label_pc_1c05, { 1, 0 }
  uselistorder label %dec_label_pc_1bf8, { 1, 2, 3, 0 }
}

define i64 @goodB2G1() local_unnamed_addr {
dec_label_pc_1c44:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !229
  %rcx.06.reg2mem = alloca i64, !insn.addr !229
  %rcx.0.ph.reg2mem = alloca i64, !insn.addr !229
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !230
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !231
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !232
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !233
  %7 = icmp eq i32 %6, -1, !insn.addr !234
  br i1 %7, label %dec_label_pc_1e66, label %dec_label_pc_1d1b, !insn.addr !235

dec_label_pc_1d1b:                                ; preds = %dec_label_pc_1c44
  %8 = call i64* @memset(i64* nonnull %stack_var_-136, i32 0, i32 16), !insn.addr !236
  store i64 2, i64* %stack_var_-136, align 8, !insn.addr !237
  %9 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !238
  %10 = call i16 @htons(i16 27015), !insn.addr !239
  %11 = ptrtoint i64* %stack_var_-136 to i64, !insn.addr !240
  %12 = bitcast i64* %stack_var_-136 to %sockaddr*, !insn.addr !241
  %13 = call i32 @connect(i32 %6, %sockaddr* nonnull %12, i32 16), !insn.addr !241
  %14 = icmp eq i32 %13, -1, !insn.addr !242
  store i64 %11, i64* %rcx.0.ph.reg2mem, !insn.addr !243
  br i1 %14, label %dec_label_pc_1e59, label %dec_label_pc_1d79, !insn.addr !243

dec_label_pc_1d79:                                ; preds = %dec_label_pc_1d1b
  %15 = sext i32 %5 to i64, !insn.addr !232
  %16 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !244
  %17 = add i64 %15, %16
  %18 = inttoptr i64 %17 to i64*, !insn.addr !245
  %19 = sub i32 99, %5, !insn.addr !245
  %20 = call i32 @recv(i32 %6, i64* %18, i32 %19, i32 0), !insn.addr !245
  %21 = add i32 %20, 1
  %22 = icmp ult i32 %21, 2
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !246
  br i1 %22, label %dec_label_pc_1e59, label %dec_label_pc_1dcc, !insn.addr !246

dec_label_pc_1dcc:                                ; preds = %dec_label_pc_1d79
  %23 = sext i32 %20 to i64, !insn.addr !247
  %24 = add i64 %17, %23, !insn.addr !248
  %25 = inttoptr i64 %24 to i8*, !insn.addr !249
  store i8 0, i8* %25, align 1, !insn.addr !249
  %26 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !250
  %27 = icmp eq i8* %26, null, !insn.addr !251
  br i1 %27, label %dec_label_pc_1e1b, label %dec_label_pc_1e11, !insn.addr !252

dec_label_pc_1e11:                                ; preds = %dec_label_pc_1dcc
  store i8 0, i8* %26, align 1, !insn.addr !253
  br label %dec_label_pc_1e1b, !insn.addr !253

dec_label_pc_1e1b:                                ; preds = %dec_label_pc_1e11, %dec_label_pc_1dcc
  %28 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !254
  %29 = icmp eq i8* %28, null, !insn.addr !255
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !256
  br i1 %29, label %dec_label_pc_1e59, label %dec_label_pc_1e40, !insn.addr !256

dec_label_pc_1e40:                                ; preds = %dec_label_pc_1e1b
  store i8 0, i8* %28, align 1, !insn.addr !257
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !258
  br label %dec_label_pc_1e59, !insn.addr !258

dec_label_pc_1e59:                                ; preds = %dec_label_pc_1d1b, %dec_label_pc_1e40, %dec_label_pc_1e1b, %dec_label_pc_1d79
  %rcx.0.ph.reload = load i64, i64* %rcx.0.ph.reg2mem
  %30 = call i32 @close(i32 %6), !insn.addr !259
  store i64 %rcx.0.ph.reload, i64* %rcx.06.reg2mem, !insn.addr !259
  br label %dec_label_pc_1e66, !insn.addr !259

dec_label_pc_1e66:                                ; preds = %dec_label_pc_1c44, %dec_label_pc_1e59
  %rcx.06.reload = load i64, i64* %rcx.06.reg2mem
  store i32 0, i32* @global_var_503c, align 4, !insn.addr !260
  %31 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !261
  %32 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_goodB2G1_vasink(i64 %31, i64 %31, i64 %31, i64 %rcx.06.reload, i64 %2, i64 %1), !insn.addr !262
  %33 = call i64 @__readfsqword(i64 40), !insn.addr !263
  %34 = icmp eq i64 %3, %33, !insn.addr !263
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !264
  br i1 %34, label %dec_label_pc_1ea3, label %dec_label_pc_1e9e, !insn.addr !264

dec_label_pc_1e9e:                                ; preds = %dec_label_pc_1e66
  call void @__stack_chk_fail(), !insn.addr !265
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !265
  br label %dec_label_pc_1ea3, !insn.addr !265

dec_label_pc_1ea3:                                ; preds = %dec_label_pc_1e9e, %dec_label_pc_1e66
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !266

; uselistorder directives
  uselistorder i64 %31, { 1, 0, 2 }
  uselistorder i32 %20, { 1, 0 }
  uselistorder i32 %6, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-136, { 0, 2, 3, 1 }
  uselistorder i64* %rcx.0.ph.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder label %dec_label_pc_1e66, { 1, 0 }
  uselistorder label %dec_label_pc_1e59, { 1, 2, 3, 0 }
}

define i64 @goodB2G2() local_unnamed_addr {
dec_label_pc_1ea5:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !267
  %rcx.06.reg2mem = alloca i64, !insn.addr !267
  %rcx.0.ph.reg2mem = alloca i64, !insn.addr !267
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !268
  store i64 0, i64* %stack_var_-120, align 8, !insn.addr !269
  %4 = bitcast i64* %stack_var_-120 to i8*
  %5 = call i32 @strlen(i8* nonnull %4), !insn.addr !270
  %6 = call i32 @socket(i32 2, i32 1, i32 6), !insn.addr !271
  %7 = icmp eq i32 %6, -1, !insn.addr !272
  br i1 %7, label %dec_label_pc_20c7, label %dec_label_pc_1f7c, !insn.addr !273

dec_label_pc_1f7c:                                ; preds = %dec_label_pc_1ea5
  %8 = call i64* @memset(i64* nonnull %stack_var_-136, i32 0, i32 16), !insn.addr !274
  store i64 2, i64* %stack_var_-136, align 8, !insn.addr !275
  %9 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_3074, i64 0, i64 0)), !insn.addr !276
  %10 = call i16 @htons(i16 27015), !insn.addr !277
  %11 = ptrtoint i64* %stack_var_-136 to i64, !insn.addr !278
  %12 = bitcast i64* %stack_var_-136 to %sockaddr*, !insn.addr !279
  %13 = call i32 @connect(i32 %6, %sockaddr* nonnull %12, i32 16), !insn.addr !279
  %14 = icmp eq i32 %13, -1, !insn.addr !280
  store i64 %11, i64* %rcx.0.ph.reg2mem, !insn.addr !281
  br i1 %14, label %dec_label_pc_20ba, label %dec_label_pc_1fda, !insn.addr !281

dec_label_pc_1fda:                                ; preds = %dec_label_pc_1f7c
  %15 = sext i32 %5 to i64, !insn.addr !270
  %16 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !282
  %17 = add i64 %15, %16
  %18 = inttoptr i64 %17 to i64*, !insn.addr !283
  %19 = sub i32 99, %5, !insn.addr !283
  %20 = call i32 @recv(i32 %6, i64* %18, i32 %19, i32 0), !insn.addr !283
  %21 = add i32 %20, 1
  %22 = icmp ult i32 %21, 2
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !284
  br i1 %22, label %dec_label_pc_20ba, label %dec_label_pc_202d, !insn.addr !284

dec_label_pc_202d:                                ; preds = %dec_label_pc_1fda
  %23 = sext i32 %20 to i64, !insn.addr !285
  %24 = add i64 %17, %23, !insn.addr !286
  %25 = inttoptr i64 %24 to i8*, !insn.addr !287
  store i8 0, i8* %25, align 1, !insn.addr !287
  %26 = call i8* @strchr(i8* nonnull %4, i32 13), !insn.addr !288
  %27 = icmp eq i8* %26, null, !insn.addr !289
  br i1 %27, label %dec_label_pc_207c, label %dec_label_pc_2072, !insn.addr !290

dec_label_pc_2072:                                ; preds = %dec_label_pc_202d
  store i8 0, i8* %26, align 1, !insn.addr !291
  br label %dec_label_pc_207c, !insn.addr !291

dec_label_pc_207c:                                ; preds = %dec_label_pc_2072, %dec_label_pc_202d
  %28 = call i8* @strchr(i8* nonnull %4, i32 10), !insn.addr !292
  %29 = icmp eq i8* %28, null, !insn.addr !293
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !294
  br i1 %29, label %dec_label_pc_20ba, label %dec_label_pc_20a1, !insn.addr !294

dec_label_pc_20a1:                                ; preds = %dec_label_pc_207c
  store i8 0, i8* %28, align 1, !insn.addr !295
  store i64 0, i64* %rcx.0.ph.reg2mem, !insn.addr !296
  br label %dec_label_pc_20ba, !insn.addr !296

dec_label_pc_20ba:                                ; preds = %dec_label_pc_1f7c, %dec_label_pc_20a1, %dec_label_pc_207c, %dec_label_pc_1fda
  %rcx.0.ph.reload = load i64, i64* %rcx.0.ph.reg2mem
  %30 = call i32 @close(i32 %6), !insn.addr !297
  store i64 %rcx.0.ph.reload, i64* %rcx.06.reg2mem, !insn.addr !297
  br label %dec_label_pc_20c7, !insn.addr !297

dec_label_pc_20c7:                                ; preds = %dec_label_pc_1ea5, %dec_label_pc_20ba
  %rcx.06.reload = load i64, i64* %rcx.06.reg2mem
  store i32 1, i32* @global_var_5040, align 4, !insn.addr !298
  %31 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !299
  %32 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_goodB2G2_vasink(i64 %31, i64 %31, i64 %31, i64 %rcx.06.reload, i64 %2, i64 %1), !insn.addr !300
  %33 = call i64 @__readfsqword(i64 40), !insn.addr !301
  %34 = icmp eq i64 %3, %33, !insn.addr !301
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !302
  br i1 %34, label %dec_label_pc_2104, label %dec_label_pc_20ff, !insn.addr !302

dec_label_pc_20ff:                                ; preds = %dec_label_pc_20c7
  call void @__stack_chk_fail(), !insn.addr !303
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !303
  br label %dec_label_pc_2104, !insn.addr !303

dec_label_pc_2104:                                ; preds = %dec_label_pc_20ff, %dec_label_pc_20c7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !304

; uselistorder directives
  uselistorder i64 %31, { 1, 0, 2 }
  uselistorder i32 %20, { 1, 0 }
  uselistorder i32 %6, { 2, 0, 1, 3 }
  uselistorder i64* %stack_var_-136, { 0, 2, 3, 1 }
  uselistorder i64* %rcx.0.ph.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i8* (i8*, i32)* @strchr, { 4, 1, 2, 5, 3, 0, 6 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 2, 1, 0, 3 }
  uselistorder i32 (i32, %sockaddr*, i32)* @connect, { 2, 1, 0, 3 }
  uselistorder i16 (i16)* @htons, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @inet_addr, { 2, 1, 0, 3 }
  uselistorder i64 2, { 3, 4, 5, 0, 1, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32, i32)* @socket, { 2, 1, 0, 3 }
  uselistorder i32 2, { 1, 4, 2, 5, 3, 6, 0 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_20c7, { 1, 0 }
  uselistorder label %dec_label_pc_20ba, { 1, 2, 3, 0 }
}

define i64 @goodG2B() local_unnamed_addr {
dec_label_pc_2106:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !305
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !306
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !307
  store i64 8247343692658534758, i64* %stack_var_-120, align 8, !insn.addr !308
  %6 = add i64 %5, 8, !insn.addr !309
  %7 = inttoptr i64 %6 to i64*, !insn.addr !309
  store i64 32777976880262761, i64* %7, align 8, !insn.addr !309
  store i32 1, i32* inttoptr (i64 20548 to i32*), align 4, !insn.addr !310
  %8 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_goodG2BVaSink(i64 %5, i64 %5, i64 %5, i64 %3, i64 %2, i64 %1), !insn.addr !311
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !312
  %10 = icmp eq i64 %4, %9, !insn.addr !312
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !313
  br i1 %10, label %dec_label_pc_21e6, label %dec_label_pc_21e1, !insn.addr !313

dec_label_pc_21e1:                                ; preds = %dec_label_pc_2106
  call void @__stack_chk_fail(), !insn.addr !314
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !314
  br label %dec_label_pc_21e6, !insn.addr !314

dec_label_pc_21e6:                                ; preds = %dec_label_pc_21e1, %dec_label_pc_2106
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !315

; uselistorder directives
  uselistorder i64 %5, { 2, 1, 0, 3 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 8, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_good() local_unnamed_addr {
dec_label_pc_21e8:
  %0 = call i64 @goodB2G1(), !insn.addr !316
  %1 = call i64 @goodB2G2(), !insn.addr !317
  %2 = call i64 @goodG2B(), !insn.addr !318
  ret i64 %2, !insn.addr !319
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_2211:
  %0 = call i32 @time(i32* null), !insn.addr !320
  call void @srand(i32 %0), !insn.addr !321
  %1 = call i64 @printLine(i64 ptrtoint ([18 x i8]* @global_var_307e to i64)), !insn.addr !322
  %2 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_good(), !insn.addr !323
  %3 = call i64 @printLine(i64 ptrtoint ([16 x i8]* @global_var_3090 to i64)), !insn.addr !324
  %4 = call i64 @printLine(i64 ptrtoint ([17 x i8]* @global_var_30a0 to i64)), !insn.addr !325
  %5 = call i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_bad(), !insn.addr !326
  %6 = call i64 @printLine(i64 ptrtoint ([15 x i8]* @global_var_30b1 to i64)), !insn.addr !327
  ret i64 0, !insn.addr !328
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_badVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_228c:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !329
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
  %11 = trunc i64 %2 to i8, !insn.addr !330
  %12 = icmp eq i8 %11, 0, !insn.addr !330
  br i1 %12, label %dec_label_pc_22e9, label %dec_label_pc_22c9, !insn.addr !331

dec_label_pc_22c9:                                ; preds = %dec_label_pc_228c
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !332
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !333
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !334
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !335
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !336
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !337
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !338
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !339
  br label %dec_label_pc_22e9, !insn.addr !339

dec_label_pc_22e9:                                ; preds = %dec_label_pc_22c9, %dec_label_pc_228c
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !340
  %22 = load i32, i32* @global_var_5038, align 4, !insn.addr !341
  %23 = icmp eq i32 %22, 0, !insn.addr !342
  br i1 %23, label %dec_label_pc_2352, label %dec_label_pc_2305, !insn.addr !343

dec_label_pc_2305:                                ; preds = %dec_label_pc_22e9
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !344
  %24 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !345
  %25 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !346
  %26 = inttoptr i64 %arg1 to i8*, !insn.addr !347
  %27 = call i32 @vfprintf(%_IO_FILE* %24, i8* %26, i64 %25), !insn.addr !347
  br label %dec_label_pc_2352, !insn.addr !347

dec_label_pc_2352:                                ; preds = %dec_label_pc_2305, %dec_label_pc_22e9
  %28 = call i64 @__readfsqword(i64 40), !insn.addr !348
  %29 = icmp eq i64 %21, %28, !insn.addr !348
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !349
  br i1 %29, label %dec_label_pc_236a, label %dec_label_pc_2365, !insn.addr !349

dec_label_pc_2365:                                ; preds = %dec_label_pc_2352
  call void @__stack_chk_fail(), !insn.addr !350
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !350
  br label %dec_label_pc_236a, !insn.addr !350

dec_label_pc_236a:                                ; preds = %dec_label_pc_2365, %dec_label_pc_2352
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !351

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32* @global_var_5038, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_goodB2G1_vasink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_236c:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !352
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
  %11 = trunc i64 %2 to i8, !insn.addr !353
  %12 = icmp eq i8 %11, 0, !insn.addr !353
  br i1 %12, label %dec_label_pc_23c9, label %dec_label_pc_23a9, !insn.addr !354

dec_label_pc_23a9:                                ; preds = %dec_label_pc_236c
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !355
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !356
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !357
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !358
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !359
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !360
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !361
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !362
  br label %dec_label_pc_23c9, !insn.addr !362

dec_label_pc_23c9:                                ; preds = %dec_label_pc_23a9, %dec_label_pc_236c
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !363
  %22 = load i32, i32* @global_var_503c, align 4, !insn.addr !364
  %23 = icmp eq i32 %22, 0, !insn.addr !365
  br i1 %23, label %dec_label_pc_23f6, label %dec_label_pc_23e5, !insn.addr !366

dec_label_pc_23e5:                                ; preds = %dec_label_pc_23c9
  %24 = call i64 @printLine(i64 ptrtoint ([21 x i8]* @global_var_30c0 to i64)), !insn.addr !367
  br label %dec_label_pc_2443, !insn.addr !368

dec_label_pc_23f6:                                ; preds = %dec_label_pc_23c9
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !369
  %25 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !370
  %26 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !371
  %27 = call i32 @vfprintf(%_IO_FILE* %25, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_30d5, i64 0, i64 0), i64 %26), !insn.addr !372
  br label %dec_label_pc_2443, !insn.addr !372

dec_label_pc_2443:                                ; preds = %dec_label_pc_23f6, %dec_label_pc_23e5
  %28 = call i64 @__readfsqword(i64 40), !insn.addr !373
  %29 = icmp eq i64 %21, %28, !insn.addr !373
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !374
  br i1 %29, label %dec_label_pc_245b, label %dec_label_pc_2456, !insn.addr !374

dec_label_pc_2456:                                ; preds = %dec_label_pc_2443
  call void @__stack_chk_fail(), !insn.addr !375
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !375
  br label %dec_label_pc_245b, !insn.addr !375

dec_label_pc_245b:                                ; preds = %dec_label_pc_2456, %dec_label_pc_2443
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !376

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i64 (i64)* @printLine, { 0, 4, 3, 2, 1 }
  uselistorder i32* @global_var_503c, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_goodB2G2_vasink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_245d:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !377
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
  %11 = trunc i64 %2 to i8, !insn.addr !378
  %12 = icmp eq i8 %11, 0, !insn.addr !378
  br i1 %12, label %dec_label_pc_24ba, label %dec_label_pc_249a, !insn.addr !379

dec_label_pc_249a:                                ; preds = %dec_label_pc_245d
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !380
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !381
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !382
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !383
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !384
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !385
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !386
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !387
  br label %dec_label_pc_24ba, !insn.addr !387

dec_label_pc_24ba:                                ; preds = %dec_label_pc_249a, %dec_label_pc_245d
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !388
  %22 = load i32, i32* @global_var_5040, align 4, !insn.addr !389
  %23 = icmp eq i32 %22, 0, !insn.addr !390
  br i1 %23, label %dec_label_pc_2523, label %dec_label_pc_24d6, !insn.addr !391

dec_label_pc_24d6:                                ; preds = %dec_label_pc_24ba
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !392
  %24 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !393
  %25 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !394
  %26 = call i32 @vfprintf(%_IO_FILE* %24, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_30d5, i64 0, i64 0), i64 %25), !insn.addr !395
  br label %dec_label_pc_2523, !insn.addr !395

dec_label_pc_2523:                                ; preds = %dec_label_pc_24d6, %dec_label_pc_24ba
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !396
  %28 = icmp eq i64 %21, %27, !insn.addr !396
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !397
  br i1 %28, label %dec_label_pc_253b, label %dec_label_pc_2536, !insn.addr !397

dec_label_pc_2536:                                ; preds = %dec_label_pc_2523
  call void @__stack_chk_fail(), !insn.addr !398
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !398
  br label %dec_label_pc_253b, !insn.addr !398

dec_label_pc_253b:                                ; preds = %dec_label_pc_2536, %dec_label_pc_2523
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !399

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32* @global_var_5040, { 1, 0 }
}

define i64 @CWE134_Uncontrolled_Format_String__char_connect_socket_vfprintf_22_goodG2BVaSink(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_253d:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !400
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
  %11 = trunc i64 %2 to i8, !insn.addr !401
  %12 = icmp eq i8 %11, 0, !insn.addr !401
  br i1 %12, label %dec_label_pc_259a, label %dec_label_pc_257a, !insn.addr !402

dec_label_pc_257a:                                ; preds = %dec_label_pc_253d
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !403
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !404
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !405
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !406
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !407
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !408
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !409
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !410
  br label %dec_label_pc_259a, !insn.addr !410

dec_label_pc_259a:                                ; preds = %dec_label_pc_257a, %dec_label_pc_253d
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !411
  %22 = load i32, i32* @global_var_5044, align 4, !insn.addr !412
  %23 = icmp eq i32 %22, 0, !insn.addr !413
  br i1 %23, label %dec_label_pc_2603, label %dec_label_pc_25b6, !insn.addr !414

dec_label_pc_25b6:                                ; preds = %dec_label_pc_259a
  store i32 8, i32* %stack_var_-216, align 4, !insn.addr !415
  %24 = load %_IO_FILE*, %_IO_FILE** @global_var_5018, align 8, !insn.addr !416
  %25 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !417
  %26 = inttoptr i64 %arg1 to i8*, !insn.addr !418
  %27 = call i32 @vfprintf(%_IO_FILE* %24, i8* %26, i64 %25), !insn.addr !418
  br label %dec_label_pc_2603, !insn.addr !418

dec_label_pc_2603:                                ; preds = %dec_label_pc_25b6, %dec_label_pc_259a
  %28 = call i64 @__readfsqword(i64 40), !insn.addr !419
  %29 = icmp eq i64 %21, %28, !insn.addr !419
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !420
  br i1 %29, label %dec_label_pc_261b, label %dec_label_pc_2616, !insn.addr !420

dec_label_pc_2616:                                ; preds = %dec_label_pc_2603
  call void @__stack_chk_fail(), !insn.addr !421
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !421
  br label %dec_label_pc_261b, !insn.addr !421

dec_label_pc_261b:                                ; preds = %dec_label_pc_2616, %dec_label_pc_2603
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !422

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 0, 2, 4, 6, 1, 3, 5, 7, 8, 9, 10, 11 }
  uselistorder i64 0, { 0, 1, 2, 32, 33, 3, 24, 4, 5, 8, 7, 6, 60, 9, 12, 11, 10, 61, 13, 16, 15, 14, 34, 35, 62, 25, 36, 37, 18, 17, 29, 19, 20, 30, 38, 39, 21, 31, 40, 41, 42, 43, 44, 45, 22, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 26, 27, 63, 64, 65, 28, 23, 66 }
  uselistorder i32 (%_IO_FILE*, i8*, i64)* @vfprintf, { 3, 2, 1, 0, 4 }
  uselistorder %_IO_FILE** @global_var_5018, { 4, 3, 2, 1, 0 }
  uselistorder i32 0, { 10, 11, 12, 14, 0, 1, 13, 2, 3, 4, 5, 15, 16, 6, 7, 8, 9 }
  uselistorder i8 0, { 1, 2, 6, 10, 3, 4, 5, 7, 8, 9, 11, 12, 13, 14, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2620:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !423

; uselistorder directives
  uselistorder i32 1, { 34, 69, 36, 33, 5, 70, 37, 32, 4, 71, 38, 31, 3, 72, 39, 30, 2, 81, 73, 40, 29, 82, 61, 64, 75, 74, 43, 42, 41, 28, 62, 65, 77, 76, 46, 45, 44, 27, 83, 63, 66, 79, 78, 49, 48, 47, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 52, 51, 50, 35, 67, 55, 54, 53, 56, 7, 1, 68, 57, 0, 58, 59, 6, 80, 60 }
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

declare i32 @inet_addr(i8*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @vfprintf(%_IO_FILE*, i8*, i64) local_unnamed_addr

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

declare i64 @__asm_movaps(i128) local_unnamed_addr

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
!194 = !{i64 6791}
!195 = !{i64 6818}
!196 = !{i64 6829}
!197 = !{i64 6836}
!198 = !{i64 6859}
!199 = !{i64 6864}
!200 = !{i64 6880}
!201 = !{i64 6893}
!202 = !{i64 6902}
!203 = !{i64 6922}
!204 = !{i64 6927}
!205 = !{i64 6930}
!206 = !{i64 6951}
!207 = !{i64 6982}
!208 = !{i64 7000}
!209 = !{i64 7025}
!210 = !{i64 7045}
!211 = !{i64 7048}
!212 = !{i64 7066}
!213 = !{i64 7078}
!214 = !{i64 7086}
!215 = !{i64 7095}
!216 = !{i64 7113}
!217 = !{i64 7125}
!218 = !{i64 7133}
!219 = !{i64 7142}
!220 = !{i64 7145}
!221 = !{i64 7168}
!222 = !{i64 7173}
!223 = !{i64 7183}
!224 = !{i64 7208}
!225 = !{i64 7218}
!226 = !{i64 7227}
!227 = !{i64 7229}
!228 = !{i64 7235}
!229 = !{i64 7236}
!230 = !{i64 7251}
!231 = !{i64 7266}
!232 = !{i64 7400}
!233 = !{i64 7427}
!234 = !{i64 7438}
!235 = !{i64 7445}
!236 = !{i64 7468}
!237 = !{i64 7473}
!238 = !{i64 7489}
!239 = !{i64 7502}
!240 = !{i64 7511}
!241 = !{i64 7531}
!242 = !{i64 7536}
!243 = !{i64 7539}
!244 = !{i64 7560}
!245 = !{i64 7591}
!246 = !{i64 7609}
!247 = !{i64 7634}
!248 = !{i64 7654}
!249 = !{i64 7657}
!250 = !{i64 7675}
!251 = !{i64 7687}
!252 = !{i64 7695}
!253 = !{i64 7704}
!254 = !{i64 7722}
!255 = !{i64 7734}
!256 = !{i64 7742}
!257 = !{i64 7751}
!258 = !{i64 7754}
!259 = !{i64 7777}
!260 = !{i64 7782}
!261 = !{i64 7792}
!262 = !{i64 7817}
!263 = !{i64 7827}
!264 = !{i64 7836}
!265 = !{i64 7838}
!266 = !{i64 7844}
!267 = !{i64 7845}
!268 = !{i64 7860}
!269 = !{i64 7875}
!270 = !{i64 8009}
!271 = !{i64 8036}
!272 = !{i64 8047}
!273 = !{i64 8054}
!274 = !{i64 8077}
!275 = !{i64 8082}
!276 = !{i64 8098}
!277 = !{i64 8111}
!278 = !{i64 8120}
!279 = !{i64 8140}
!280 = !{i64 8145}
!281 = !{i64 8148}
!282 = !{i64 8169}
!283 = !{i64 8200}
!284 = !{i64 8218}
!285 = !{i64 8243}
!286 = !{i64 8263}
!287 = !{i64 8266}
!288 = !{i64 8284}
!289 = !{i64 8296}
!290 = !{i64 8304}
!291 = !{i64 8313}
!292 = !{i64 8331}
!293 = !{i64 8343}
!294 = !{i64 8351}
!295 = !{i64 8360}
!296 = !{i64 8363}
!297 = !{i64 8386}
!298 = !{i64 8391}
!299 = !{i64 8401}
!300 = !{i64 8426}
!301 = !{i64 8436}
!302 = !{i64 8445}
!303 = !{i64 8447}
!304 = !{i64 8453}
!305 = !{i64 8454}
!306 = !{i64 8466}
!307 = !{i64 8588}
!308 = !{i64 8616}
!309 = !{i64 8619}
!310 = !{i64 8623}
!311 = !{i64 8652}
!312 = !{i64 8662}
!313 = !{i64 8671}
!314 = !{i64 8673}
!315 = !{i64 8679}
!316 = !{i64 8693}
!317 = !{i64 8703}
!318 = !{i64 8713}
!319 = !{i64 8720}
!320 = !{i64 8745}
!321 = !{i64 8752}
!322 = !{i64 8767}
!323 = !{i64 8777}
!324 = !{i64 8792}
!325 = !{i64 8807}
!326 = !{i64 8817}
!327 = !{i64 8832}
!328 = !{i64 8843}
!329 = !{i64 8844}
!330 = !{i64 8901}
!331 = !{i64 8903}
!332 = !{i64 8905}
!333 = !{i64 8909}
!334 = !{i64 8913}
!335 = !{i64 8917}
!336 = !{i64 8921}
!337 = !{i64 8925}
!338 = !{i64 8929}
!339 = !{i64 8933}
!340 = !{i64 8937}
!341 = !{i64 8955}
!342 = !{i64 8961}
!343 = !{i64 8963}
!344 = !{i64 8965}
!345 = !{i64 9010}
!346 = !{i64 9017}
!347 = !{i64 9037}
!348 = !{i64 9050}
!349 = !{i64 9059}
!350 = !{i64 9061}
!351 = !{i64 9067}
!352 = !{i64 9068}
!353 = !{i64 9125}
!354 = !{i64 9127}
!355 = !{i64 9129}
!356 = !{i64 9133}
!357 = !{i64 9137}
!358 = !{i64 9141}
!359 = !{i64 9145}
!360 = !{i64 9149}
!361 = !{i64 9153}
!362 = !{i64 9157}
!363 = !{i64 9161}
!364 = !{i64 9179}
!365 = !{i64 9185}
!366 = !{i64 9187}
!367 = !{i64 9199}
!368 = !{i64 9204}
!369 = !{i64 9206}
!370 = !{i64 9251}
!371 = !{i64 9258}
!372 = !{i64 9278}
!373 = !{i64 9291}
!374 = !{i64 9300}
!375 = !{i64 9302}
!376 = !{i64 9308}
!377 = !{i64 9309}
!378 = !{i64 9366}
!379 = !{i64 9368}
!380 = !{i64 9370}
!381 = !{i64 9374}
!382 = !{i64 9378}
!383 = !{i64 9382}
!384 = !{i64 9386}
!385 = !{i64 9390}
!386 = !{i64 9394}
!387 = !{i64 9398}
!388 = !{i64 9402}
!389 = !{i64 9420}
!390 = !{i64 9426}
!391 = !{i64 9428}
!392 = !{i64 9430}
!393 = !{i64 9475}
!394 = !{i64 9482}
!395 = !{i64 9502}
!396 = !{i64 9515}
!397 = !{i64 9524}
!398 = !{i64 9526}
!399 = !{i64 9532}
!400 = !{i64 9533}
!401 = !{i64 9590}
!402 = !{i64 9592}
!403 = !{i64 9594}
!404 = !{i64 9598}
!405 = !{i64 9602}
!406 = !{i64 9606}
!407 = !{i64 9610}
!408 = !{i64 9614}
!409 = !{i64 9618}
!410 = !{i64 9622}
!411 = !{i64 9626}
!412 = !{i64 9644}
!413 = !{i64 9650}
!414 = !{i64 9652}
!415 = !{i64 9654}
!416 = !{i64 9699}
!417 = !{i64 9706}
!418 = !{i64 9726}
!419 = !{i64 9739}
!420 = !{i64 9748}
!421 = !{i64 9750}
!422 = !{i64 9756}
!423 = !{i64 9772}
