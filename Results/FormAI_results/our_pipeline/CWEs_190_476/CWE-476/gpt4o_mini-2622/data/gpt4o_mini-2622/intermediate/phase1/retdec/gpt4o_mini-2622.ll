source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%sockaddr = type { i64, [14 x i8] }

@global_var_2008 = constant [4 x i8] c"://\00"
@global_var_430 = local_unnamed_addr global i64 0
@global_var_200c = constant [9 x i8] c"HTTP/1.1\00"
@global_var_2015 = constant [4 x i8] c"GET\00"
@global_var_2020 = constant [42 x i8] c"%s %s %s\0D\0AHost: %s\0D\0AConnection: close\0D\0A\0D\0A\00"
@global_var_204a = constant [12 x i8] c"Send failed\00"
@global_var_2056 = constant [3 x i8] c"%s\00"
@global_var_2059 = constant [15 x i8] c"Receive failed\00"
@global_var_2068 = constant [17 x i8] c"Usage: %s <URL>\0A\00"
@global_var_2079 = constant [23 x i8] c"Socket creation failed\00"
@global_var_2090 = constant [10 x i8] c"127.0.0.1\00"
@global_var_209a = constant [28 x i8] c"Connection to server failed\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_400 = global i32 0
@global_var_3ff = global i32 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 16360 to i64*), align 8, !insn.addr !1
  %1 = icmp eq i64 %0, 0, !insn.addr !2
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !3
  br i1 %1, label %dec_label_pc_1016, label %dec_label_pc_1014, !insn.addr !3

dec_label_pc_1014:                                ; preds = %dec_label_pc_1000
  call void @__gmon_start__(), !insn.addr !4
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !4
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

define i32 @function_1160(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i8* @function_1170(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i8* @function_1180(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !9
  ret i8* %0, !insn.addr !9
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

define i16 @function_11b0(i16 %hostshort) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !12
  ret i16 %0, !insn.addr !12
}

define i32 @function_11c0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @send(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_11d0(i8* %s, i32 %c) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i8* @strchr(i8* %s, i32 %c), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i32 @function_11e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11f0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_1200(i32 %fd) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @close(i32 %fd), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1210(i8* %cp) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @inet_addr(i8* %cp), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1220(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define void @function_1230(i8* %s) local_unnamed_addr {
dec_label_pc_1230:
  call void @perror(i8* %s), !insn.addr !20
  ret void, !insn.addr !20
}

define void @function_1240(i32 %status) local_unnamed_addr {
dec_label_pc_1240:
  call void @exit(i32 %status), !insn.addr !21
  ret void, !insn.addr !21
}

define i32 @function_1250(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @connect(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i8* @function_1260(i8* %haystack, i8* %needle) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i8* @strstr(i8* %haystack, i8* %needle), !insn.addr !23
  ret i8* %0, !insn.addr !23
}

define i32 @function_1270(i32 %domain, i32 %type, i32 %protocol) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 @socket(i32 %domain, i32 %type, i32 %protocol), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1280:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !25
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !25
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !25
  %3 = call i32 @__libc_start_main(i64 5604, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
  %4 = call i64 @__asm_hlt(), !insn.addr !26
  unreachable, !insn.addr !26
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_12b0:
  ret i64 16400, !insn.addr !27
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

define i64 @handle_error(i64 %arg1) local_unnamed_addr {
dec_label_pc_1369:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !40
  call void @perror(i8* %0), !insn.addr !40
  call void @exit(i32 1), !insn.addr !41
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !41
}

define i64 @parse_url(i64 %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_138f:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !43
  %1 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !43
  %2 = ptrtoint i8* %1 to i64, !insn.addr !43
  %3 = icmp eq i8* %1, null, !insn.addr !44
  %4 = add i64 %2, 3
  %storemerge = select i1 %3, i64 %arg1, i64 %4
  %5 = inttoptr i64 %storemerge to i8*, !insn.addr !45
  %6 = call i8* @strchr(i8* %5, i32 47), !insn.addr !45
  %7 = icmp eq i8* %6, null, !insn.addr !46
  br i1 %7, label %dec_label_pc_143b, label %dec_label_pc_13f3, !insn.addr !47

dec_label_pc_13f3:                                ; preds = %dec_label_pc_138f
  %8 = ptrtoint i64* %arg2 to i64
  %9 = ptrtoint i8* %6 to i64, !insn.addr !48
  %10 = sub i64 %9, %storemerge, !insn.addr !49
  %11 = bitcast i64* %arg2 to i8*, !insn.addr !50
  %12 = trunc i64 %10 to i32, !insn.addr !50
  %13 = call i8* @strncpy(i8* %11, i8* %5, i32 %12), !insn.addr !50
  %14 = add i64 %10, %8, !insn.addr !51
  %15 = inttoptr i64 %14 to i8*, !insn.addr !52
  store i8 0, i8* %15, align 1, !insn.addr !52
  %16 = bitcast i64* %arg3 to i8*, !insn.addr !53
  %17 = call i8* @strcpy(i8* %16, i8* nonnull %6), !insn.addr !53
  %18 = ptrtoint i8* %17 to i64, !insn.addr !53
  store i64 %18, i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1460, !insn.addr !54

dec_label_pc_143b:                                ; preds = %dec_label_pc_138f
  %19 = ptrtoint i64* %arg3 to i64
  %20 = bitcast i64* %arg2 to i8*, !insn.addr !55
  %21 = call i8* @strcpy(i8* %20, i8* %5), !insn.addr !55
  %22 = bitcast i64* %arg3 to i8*, !insn.addr !56
  store i8 47, i8* %22, align 1, !insn.addr !56
  %23 = add i64 %19, 1, !insn.addr !57
  %24 = inttoptr i64 %23 to i8*, !insn.addr !58
  store i8 0, i8* %24, align 1, !insn.addr !58
  store i64 %23, i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_1460, !insn.addr !58

dec_label_pc_1460:                                ; preds = %dec_label_pc_143b, %dec_label_pc_13f3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder i8* %5, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 1, 0, 2 }
  uselistorder i64* %arg3, { 0, 2, 1 }
}

define i64 @send_http_get_request(i64 %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1463:
  %rax.0.reg2mem = alloca i64, !insn.addr !60
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !61
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !62
  %2 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !63
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %2, i32 ptrtoint (i32* @global_var_400 to i32), i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2020, i64 0, i64 0), i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2015, i64 0, i64 0), i64* %arg3, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_200c, i64 0, i64 0), i64* %arg2), !insn.addr !63
  %4 = call i32 @strlen(i8* nonnull %2), !insn.addr !64
  %5 = call i32 @send(i32 %0, i64* nonnull %stack_var_-1048, i32 %4, i32 0), !insn.addr !65
  %6 = icmp slt i32 %5, 0, !insn.addr !66
  %7 = icmp eq i1 %6, false, !insn.addr !67
  br i1 %7, label %dec_label_pc_151d, label %dec_label_pc_150e, !insn.addr !67

dec_label_pc_150e:                                ; preds = %dec_label_pc_1463
  %8 = call i64 @handle_error(i64 ptrtoint ([12 x i8]* @global_var_204a to i64)), !insn.addr !68
  unreachable, !insn.addr !68

dec_label_pc_151d:                                ; preds = %dec_label_pc_1463
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !69
  %10 = icmp eq i64 %1, %9, !insn.addr !69
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !70
  br i1 %10, label %dec_label_pc_1532, label %dec_label_pc_152d, !insn.addr !70

dec_label_pc_152d:                                ; preds = %dec_label_pc_151d
  call void @__stack_chk_fail(), !insn.addr !71
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !71
  br label %dec_label_pc_1532, !insn.addr !71

dec_label_pc_1532:                                ; preds = %dec_label_pc_152d, %dec_label_pc_151d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !72
}

define i64 @receive_http_response(i64 %arg1) local_unnamed_addr {
dec_label_pc_1534:
  %rax.0.reg2mem = alloca i64, !insn.addr !73
  %.lcssa.reg2mem = alloca i1, !insn.addr !73
  %.reg2mem = alloca i32, !insn.addr !73
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !74
  %1 = trunc i64 %arg1 to i32, !insn.addr !75
  %2 = call i32 @recv(i32 %1, i64* nonnull %stack_var_-1048, i32 ptrtoint (i32* @global_var_3ff to i32), i32 0), !insn.addr !76
  %3 = icmp eq i32 %2, 0, !insn.addr !77
  %4 = icmp slt i32 %2, 0, !insn.addr !77
  %5 = icmp eq i1 %4, false, !insn.addr !78
  %6 = icmp eq i1 %3, false, !insn.addr !78
  %7 = icmp eq i1 %5, %6, !insn.addr !78
  store i1 %5, i1* %.lcssa.reg2mem, !insn.addr !78
  br i1 %7, label %dec_label_pc_155a.lr.ph, label %dec_label_pc_15b5, !insn.addr !78

dec_label_pc_155a.lr.ph:                          ; preds = %dec_label_pc_1534
  %8 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !79
  %9 = add i64 %8, -1040, !insn.addr !80
  store i32 %2, i32* %.reg2mem
  br label %dec_label_pc_155a

dec_label_pc_155a:                                ; preds = %dec_label_pc_155a.lr.ph, %dec_label_pc_155a
  %.reload = load i32, i32* %.reg2mem
  %10 = sext i32 %.reload to i64, !insn.addr !81
  %11 = add i64 %9, %10, !insn.addr !80
  %12 = inttoptr i64 %11 to i8*, !insn.addr !80
  store i8 0, i8* %12, align 1, !insn.addr !80
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2056, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !82
  %14 = call i32 @recv(i32 %1, i64* nonnull %stack_var_-1048, i32 ptrtoint (i32* @global_var_3ff to i32), i32 0), !insn.addr !76
  %15 = icmp eq i32 %14, 0, !insn.addr !77
  %16 = icmp slt i32 %14, 0, !insn.addr !77
  %17 = icmp eq i1 %16, false, !insn.addr !78
  %18 = icmp eq i1 %15, false, !insn.addr !78
  %19 = icmp eq i1 %17, %18, !insn.addr !78
  store i32 %14, i32* %.reg2mem, !insn.addr !78
  store i1 %17, i1* %.lcssa.reg2mem, !insn.addr !78
  br i1 %19, label %dec_label_pc_155a, label %dec_label_pc_15b5, !insn.addr !78

dec_label_pc_15b5:                                ; preds = %dec_label_pc_155a, %dec_label_pc_1534
  %.lcssa.reload = load i1, i1* %.lcssa.reg2mem
  br i1 %.lcssa.reload, label %dec_label_pc_15cd, label %dec_label_pc_15be, !insn.addr !83

dec_label_pc_15be:                                ; preds = %dec_label_pc_15b5
  %20 = call i64 @handle_error(i64 ptrtoint ([15 x i8]* @global_var_2059 to i64)), !insn.addr !84
  unreachable, !insn.addr !84

dec_label_pc_15cd:                                ; preds = %dec_label_pc_15b5
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !85
  %22 = icmp eq i64 %0, %21, !insn.addr !85
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !86
  br i1 %22, label %dec_label_pc_15e2, label %dec_label_pc_15dd, !insn.addr !86

dec_label_pc_15dd:                                ; preds = %dec_label_pc_15cd
  call void @__stack_chk_fail(), !insn.addr !87
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !87
  br label %dec_label_pc_15e2, !insn.addr !87

dec_label_pc_15e2:                                ; preds = %dec_label_pc_15dd, %dec_label_pc_15cd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !88

; uselistorder directives
  uselistorder i32 %14, { 0, 2, 1 }
  uselistorder i32 %1, { 1, 0 }
  uselistorder i64* %stack_var_-1048, { 2, 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i8 0, { 1, 2, 3, 4, 0 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 1, 0, 2 }
  uselistorder i32 ptrtoint (i32* @global_var_3ff to i32), { 1, 0 }
  uselistorder label %dec_label_pc_155a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15e4:
  %rax.0.reg2mem = alloca i64, !insn.addr !89
  %storemerge.reg2mem = alloca i64, !insn.addr !89
  %stack_var_-552 = alloca i16, align 2
  %stack_var_-536 = alloca i64, align 8
  %stack_var_-280 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !90
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !91
  %2 = icmp eq i32 %0, 2, !insn.addr !92
  br i1 %2, label %dec_label_pc_164a, label %dec_label_pc_1618, !insn.addr !93

dec_label_pc_1618:                                ; preds = %dec_label_pc_15e4
  %3 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !94
  %4 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2068, i64 0, i64 0), i8** %argv), !insn.addr !95
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !96
  br label %dec_label_pc_173e, !insn.addr !96

dec_label_pc_164a:                                ; preds = %dec_label_pc_15e4
  %5 = ptrtoint i8** %argv to i64, !insn.addr !97
  %6 = add i64 %5, 8, !insn.addr !98
  %7 = inttoptr i64 %6 to i64*, !insn.addr !99
  %8 = load i64, i64* %7, align 8, !insn.addr !99
  %9 = call i64 @parse_url(i64 %8, i64* nonnull %stack_var_-536, i64* nonnull %stack_var_-280), !insn.addr !100
  %10 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !101
  %11 = icmp slt i32 %10, 0, !insn.addr !102
  %12 = icmp eq i1 %11, false, !insn.addr !103
  br i1 %12, label %dec_label_pc_16a3, label %dec_label_pc_1694, !insn.addr !103

dec_label_pc_1694:                                ; preds = %dec_label_pc_164a
  %13 = call i64 @handle_error(i64 ptrtoint ([23 x i8]* @global_var_2079 to i64)), !insn.addr !104
  unreachable, !insn.addr !104

dec_label_pc_16a3:                                ; preds = %dec_label_pc_164a
  store i16 2, i16* %stack_var_-552, align 2, !insn.addr !105
  %14 = call i16 @htons(i16 80), !insn.addr !106
  %15 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !107
  %16 = bitcast i16* %stack_var_-552 to %sockaddr*, !insn.addr !108
  %17 = call i32 @connect(i32 %10, %sockaddr* nonnull %16, i32 16), !insn.addr !108
  %18 = icmp slt i32 %17, 0, !insn.addr !109
  %19 = icmp eq i1 %18, false, !insn.addr !110
  br i1 %19, label %dec_label_pc_1701, label %dec_label_pc_16f2, !insn.addr !110

dec_label_pc_16f2:                                ; preds = %dec_label_pc_16a3
  %20 = call i64 @handle_error(i64 ptrtoint ([28 x i8]* @global_var_209a to i64)), !insn.addr !111
  unreachable, !insn.addr !111

dec_label_pc_1701:                                ; preds = %dec_label_pc_16a3
  %21 = zext i32 %10 to i64, !insn.addr !112
  %22 = call i64 @send_http_get_request(i64 %21, i64* nonnull %stack_var_-536, i64* nonnull %stack_var_-280), !insn.addr !113
  %23 = call i64 @receive_http_response(i64 %21), !insn.addr !114
  %24 = call i32 @close(i32 %10), !insn.addr !115
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !116
  br label %dec_label_pc_173e, !insn.addr !116

dec_label_pc_173e:                                ; preds = %dec_label_pc_1701, %dec_label_pc_1618
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !117
  %26 = icmp eq i64 %1, %25, !insn.addr !117
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !118
  br i1 %26, label %dec_label_pc_1752, label %dec_label_pc_174d, !insn.addr !118

dec_label_pc_174d:                                ; preds = %dec_label_pc_173e
  call void @__stack_chk_fail(), !insn.addr !119
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !119
  br label %dec_label_pc_1752, !insn.addr !119

dec_label_pc_1752:                                ; preds = %dec_label_pc_174d, %dec_label_pc_173e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !120

; uselistorder directives
  uselistorder i32 %10, { 1, 0, 2, 3 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 1, 2, 4, 3 }
  uselistorder void ()* @__stack_chk_fail, { 2, 1, 0, 3 }
  uselistorder i64 (i64)* @handle_error, { 3, 2, 1, 0 }
  uselistorder i1 false, { 3, 4, 5, 2, 0, 1, 6, 7 }
  uselistorder i32 0, { 9, 10, 3, 11, 12, 4, 0, 1, 2, 5, 6, 7, 8 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 1, 9, 10, 2, 11, 12, 13, 14, 15, 16, 17, 18, 20, 4, 3, 21, 19 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1754:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !121

; uselistorder directives
  uselistorder i32 1, { 1, 10, 14, 13, 12, 3, 2, 16, 15, 6, 5, 4, 17, 7, 8, 11, 0, 18, 9 }
}

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @send(i32, i64*, i32, i32) local_unnamed_addr

declare i8* @strchr(i8*, i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @inet_addr(i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @connect(i32, %sockaddr*, i32) local_unnamed_addr

declare i8* @strstr(i8*, i8*) local_unnamed_addr

declare i32 @socket(i32, i32, i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!40 = !{i64 4992}
!41 = !{i64 5002}
!42 = !{i64 5007}
!43 = !{i64 5048}
!44 = !{i64 5057}
!45 = !{i64 5091}
!46 = !{i64 5100}
!47 = !{i64 5105}
!48 = !{i64 5107}
!49 = !{i64 5111}
!50 = !{i64 5132}
!51 = !{i64 5152}
!52 = !{i64 5155}
!53 = !{i64 5172}
!54 = !{i64 5177}
!55 = !{i64 5193}
!56 = !{i64 5202}
!57 = !{i64 5209}
!58 = !{i64 5213}
!59 = !{i64 5218}
!60 = !{i64 5219}
!61 = !{i64 5234}
!62 = !{i64 5254}
!63 = !{i64 5333}
!64 = !{i64 5352}
!65 = !{i64 5380}
!66 = !{i64 5385}
!67 = !{i64 5388}
!68 = !{i64 5400}
!69 = !{i64 5410}
!70 = !{i64 5419}
!71 = !{i64 5421}
!72 = !{i64 5427}
!73 = !{i64 5428}
!74 = !{i64 5449}
!75 = !{i64 5519}
!76 = !{i64 5537}
!77 = !{i64 5548}
!78 = !{i64 5555}
!79 = !{i64 5433}
!80 = !{i64 5474}
!81 = !{i64 5472}
!82 = !{i64 5507}
!83 = !{i64 5564}
!84 = !{i64 5576}
!85 = !{i64 5586}
!86 = !{i64 5595}
!87 = !{i64 5597}
!88 = !{i64 5603}
!89 = !{i64 5604}
!90 = !{i64 5619}
!91 = !{i64 5632}
!92 = !{i64 5647}
!93 = !{i64 5654}
!94 = !{i64 5666}
!95 = !{i64 5691}
!96 = !{i64 5701}
!97 = !{i64 5706}
!98 = !{i64 5713}
!99 = !{i64 5717}
!100 = !{i64 5740}
!101 = !{i64 5760}
!102 = !{i64 5771}
!103 = !{i64 5778}
!104 = !{i64 5790}
!105 = !{i64 5795}
!106 = !{i64 5809}
!107 = !{i64 5831}
!108 = !{i64 5865}
!109 = !{i64 5870}
!110 = !{i64 5872}
!111 = !{i64 5884}
!112 = !{i64 5912}
!113 = !{i64 5914}
!114 = !{i64 5927}
!115 = !{i64 5940}
!116 = !{i64 5945}
!117 = !{i64 5954}
!118 = !{i64 5963}
!119 = !{i64 5965}
!120 = !{i64 5971}
!121 = !{i64 5984}
