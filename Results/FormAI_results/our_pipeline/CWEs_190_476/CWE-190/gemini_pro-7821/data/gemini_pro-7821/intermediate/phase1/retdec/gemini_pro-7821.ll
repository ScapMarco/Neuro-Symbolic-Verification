source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%sockaddr = type { i64, [14 x i8] }

@global_var_4010 = global i64 0
@global_var_2008 = constant [24 x i8] c"Could not create socket\00"
@global_var_2020 = constant [22 x i8] c"Could not bind socket\00"
@global_var_2038 = constant [42 x i8] c"Could not listen for incoming connections\00"
@global_var_2062 = constant [10 x i8] c"127.0.0.1\00"
@global_var_206c = constant [28 x i8] c"Could not connect to server\00"
@global_var_2088 = constant [30 x i8] c"Could not send message length\00"
@global_var_20a6 = constant [23 x i8] c"Could not send message\00"
@global_var_20c0 = constant [33 x i8] c"Could not receive message length\00"
@global_var_20e8 = constant [38 x i8] c"Could not allocate memory for message\00"
@global_var_210e = constant [26 x i8] c"Could not receive message\00"
@global_var_2128 = constant [22 x i8] c"Received message: %s\0A\00"
@global_var_213e = constant [23 x i8] c"Hello from the server!\00"
@0 = external global i32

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

define void @function_1120(i64* %d) local_unnamed_addr {
dec_label_pc_1120:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1130(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i16 @function_1160(i16 %hostshort) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !10
  ret i16 %0, !insn.addr !10
}

define i32 @function_1170(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @send(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1190(i32 %fd) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @close(i32 %fd), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11a0(i8* %cp) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @inet_addr(i8* %cp), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_11b0(i32 %size) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_11c0(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11d0(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_11e0(i8* %s) local_unnamed_addr {
dec_label_pc_11e0:
  call void @perror(i8* %s), !insn.addr !18
  ret void, !insn.addr !18
}

define void @function_11f0(i32 %status) local_unnamed_addr {
dec_label_pc_11f0:
  call void @exit(i32 %status), !insn.addr !19
  ret void, !insn.addr !19
}

define i32 @function_1200(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @connect(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1210(i32 %domain, i32 %type, i32 %protocol) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @socket(i32 %domain, i32 %type, i32 %protocol), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1220:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !22
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !22
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !22
  %3 = call i32 @__libc_start_main(i64 5717, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
  %4 = call i64 @__asm_hlt(), !insn.addr !23
  unreachable, !insn.addr !23
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !24
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1280:
  ret i64 0, !insn.addr !25
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  %3 = icmp eq i8 %2, 0, !insn.addr !26
  %4 = icmp eq i1 %3, false, !insn.addr !27
  br i1 %4, label %dec_label_pc_12f8, label %dec_label_pc_12cd, !insn.addr !27

dec_label_pc_12cd:                                ; preds = %dec_label_pc_12c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !28
  %6 = icmp eq i64 %5, 0, !insn.addr !28
  br i1 %6, label %dec_label_pc_12e7, label %dec_label_pc_12db, !insn.addr !29

dec_label_pc_12db:                                ; preds = %dec_label_pc_12cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !30
  %8 = inttoptr i64 %7 to i64*, !insn.addr !31
  call void @__cxa_finalize(i64* %8), !insn.addr !31
  br label %dec_label_pc_12e7, !insn.addr !31

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !32
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64 @register_tm_clones(), !insn.addr !36
  ret i64 %0, !insn.addr !36
}

define i64 @create_server_socket() local_unnamed_addr {
dec_label_pc_1309:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-40 = alloca i16, align 2
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !39
  %2 = icmp eq i32 %1, -1, !insn.addr !40
  %3 = icmp eq i1 %2, false, !insn.addr !41
  br i1 %3, label %dec_label_pc_135a, label %dec_label_pc_1341, !insn.addr !41

dec_label_pc_1341:                                ; preds = %dec_label_pc_1309
  call void @perror(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !42
  call void @exit(i32 1), !insn.addr !43
  unreachable, !insn.addr !43

dec_label_pc_135a:                                ; preds = %dec_label_pc_1309
  store i16 2, i16* %stack_var_-40, align 2, !insn.addr !44
  %4 = call i16 @htons(i16 8080), !insn.addr !45
  %5 = bitcast i16* %stack_var_-40 to %sockaddr*, !insn.addr !46
  %6 = call i32 @bind(i32 %1, %sockaddr* nonnull %5, i32 16), !insn.addr !46
  %7 = icmp eq i32 %6, -1, !insn.addr !47
  %8 = icmp eq i1 %7, false, !insn.addr !48
  br i1 %8, label %dec_label_pc_13a9, label %dec_label_pc_1390, !insn.addr !48

dec_label_pc_1390:                                ; preds = %dec_label_pc_135a
  call void @perror(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !49
  call void @exit(i32 1), !insn.addr !50
  unreachable, !insn.addr !50

dec_label_pc_13a9:                                ; preds = %dec_label_pc_135a
  %9 = call i32 @listen(i32 %1, i32 5), !insn.addr !51
  %10 = icmp eq i32 %9, -1, !insn.addr !52
  %11 = icmp eq i1 %10, false, !insn.addr !53
  br i1 %11, label %dec_label_pc_13d6, label %dec_label_pc_13bd, !insn.addr !53

dec_label_pc_13bd:                                ; preds = %dec_label_pc_13a9
  call void @perror(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !54
  call void @exit(i32 1), !insn.addr !55
  unreachable, !insn.addr !55

dec_label_pc_13d6:                                ; preds = %dec_label_pc_13a9
  %12 = zext i32 %1 to i64, !insn.addr !56
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %14 = icmp eq i64 %0, %13, !insn.addr !57
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %14, label %dec_label_pc_13ed, label %dec_label_pc_13e8, !insn.addr !58

dec_label_pc_13e8:                                ; preds = %dec_label_pc_13d6
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_13ed, !insn.addr !59

dec_label_pc_13ed:                                ; preds = %dec_label_pc_13e8, %dec_label_pc_13d6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60
}

define i64 @create_client_socket() local_unnamed_addr {
dec_label_pc_13ef:
  %rax.0.reg2mem = alloca i64, !insn.addr !61
  %stack_var_-40 = alloca i16, align 2
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !62
  %1 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !63
  %2 = icmp eq i32 %1, -1, !insn.addr !64
  %3 = icmp eq i1 %2, false, !insn.addr !65
  br i1 %3, label %dec_label_pc_1440, label %dec_label_pc_1427, !insn.addr !65

dec_label_pc_1427:                                ; preds = %dec_label_pc_13ef
  call void @perror(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !66
  call void @exit(i32 1), !insn.addr !67
  unreachable, !insn.addr !67

dec_label_pc_1440:                                ; preds = %dec_label_pc_13ef
  store i16 2, i16* %stack_var_-40, align 2, !insn.addr !68
  %4 = call i32 @inet_addr(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2062, i64 0, i64 0)), !insn.addr !69
  %5 = call i16 @htons(i16 8080), !insn.addr !70
  %6 = bitcast i16* %stack_var_-40 to %sockaddr*, !insn.addr !71
  %7 = call i32 @connect(i32 %1, %sockaddr* nonnull %6, i32 16), !insn.addr !71
  %8 = icmp eq i32 %7, -1, !insn.addr !72
  %9 = icmp eq i1 %8, false, !insn.addr !73
  br i1 %9, label %dec_label_pc_149a, label %dec_label_pc_1481, !insn.addr !73

dec_label_pc_1481:                                ; preds = %dec_label_pc_1440
  call void @perror(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_206c, i64 0, i64 0)), !insn.addr !74
  call void @exit(i32 1), !insn.addr !75
  unreachable, !insn.addr !75

dec_label_pc_149a:                                ; preds = %dec_label_pc_1440
  %10 = zext i32 %1 to i64, !insn.addr !76
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !77
  %12 = icmp eq i64 %0, %11, !insn.addr !77
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !78
  br i1 %12, label %dec_label_pc_14b1, label %dec_label_pc_14ac, !insn.addr !78

dec_label_pc_14ac:                                ; preds = %dec_label_pc_149a
  call void @__stack_chk_fail(), !insn.addr !79
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !79
  br label %dec_label_pc_14b1, !insn.addr !79

dec_label_pc_14b1:                                ; preds = %dec_label_pc_14ac, %dec_label_pc_149a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !80

; uselistorder directives
  uselistorder i16 (i16)* @htons, { 1, 0, 2 }
  uselistorder i32 (i32, i32, i32)* @socket, { 1, 0, 2 }
}

define i64 @send_message(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_14b3:
  %rax.0.reg2mem = alloca i64, !insn.addr !81
  %stack_var_-20 = alloca i32, align 4
  %0 = trunc i64 %arg1 to i32, !insn.addr !82
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !83
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !84
  %3 = call i32 @strlen(i8* %2), !insn.addr !84
  store i32 %3, i32* %stack_var_-20, align 4, !insn.addr !85
  %4 = bitcast i32* %stack_var_-20 to i64*, !insn.addr !86
  %5 = call i32 @send(i32 %0, i64* nonnull %4, i32 4, i32 0), !insn.addr !86
  %6 = icmp eq i32 %5, -1, !insn.addr !87
  %7 = icmp eq i1 %6, false, !insn.addr !88
  br i1 %7, label %dec_label_pc_151b, label %dec_label_pc_1502, !insn.addr !88

dec_label_pc_1502:                                ; preds = %dec_label_pc_14b3
  call void @perror(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2088, i64 0, i64 0)), !insn.addr !89
  call void @exit(i32 1), !insn.addr !90
  unreachable, !insn.addr !90

dec_label_pc_151b:                                ; preds = %dec_label_pc_14b3
  %8 = load i32, i32* %stack_var_-20, align 4, !insn.addr !91
  %9 = inttoptr i64 %arg2 to i64*, !insn.addr !92
  %10 = call i32 @send(i32 %0, i64* %9, i32 %8, i32 0), !insn.addr !92
  %11 = icmp eq i32 %10, -1, !insn.addr !93
  %12 = icmp eq i1 %11, false, !insn.addr !94
  br i1 %12, label %dec_label_pc_1553, label %dec_label_pc_153a, !insn.addr !94

dec_label_pc_153a:                                ; preds = %dec_label_pc_151b
  call void @perror(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_20a6, i64 0, i64 0)), !insn.addr !95
  call void @exit(i32 1), !insn.addr !96
  unreachable, !insn.addr !96

dec_label_pc_1553:                                ; preds = %dec_label_pc_151b
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !97
  %14 = icmp eq i64 %1, %13, !insn.addr !97
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !98
  br i1 %14, label %dec_label_pc_1568, label %dec_label_pc_1563, !insn.addr !98

dec_label_pc_1563:                                ; preds = %dec_label_pc_1553
  call void @__stack_chk_fail(), !insn.addr !99
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1568, !insn.addr !99

dec_label_pc_1568:                                ; preds = %dec_label_pc_1563, %dec_label_pc_1553
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !100

; uselistorder directives
  uselistorder i32* %stack_var_-20, { 1, 0, 2 }
  uselistorder i32 (i32, i64*, i32, i32)* @send, { 1, 0, 2 }
}

define i64 @receive_message(i64 %arg1) local_unnamed_addr {
dec_label_pc_156a:
  %rax.0.reg2mem = alloca i64, !insn.addr !101
  %stack_var_-28 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !102
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !103
  %2 = call i32 @recv(i32 %0, i64* nonnull %stack_var_-28, i32 4, i32 0), !insn.addr !104
  %3 = icmp eq i32 %2, -1, !insn.addr !105
  %4 = icmp eq i1 %3, false, !insn.addr !106
  br i1 %4, label %dec_label_pc_15bf, label %dec_label_pc_15a6, !insn.addr !106

dec_label_pc_15a6:                                ; preds = %dec_label_pc_156a
  call void @perror(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_20c0, i64 0, i64 0)), !insn.addr !107
  call void @exit(i32 1), !insn.addr !108
  unreachable, !insn.addr !108

dec_label_pc_15bf:                                ; preds = %dec_label_pc_156a
  %5 = load i64, i64* %stack_var_-28, align 8, !insn.addr !109
  %6 = trunc i64 %5 to i32, !insn.addr !109
  %7 = add i32 %6, 1, !insn.addr !110
  %8 = call i64* @malloc(i32 %7), !insn.addr !111
  %9 = icmp eq i64* %8, null, !insn.addr !112
  %10 = icmp eq i1 %9, false, !insn.addr !113
  br i1 %10, label %dec_label_pc_15f3, label %dec_label_pc_15da, !insn.addr !113

dec_label_pc_15da:                                ; preds = %dec_label_pc_15bf
  call void @perror(i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_20e8, i64 0, i64 0)), !insn.addr !114
  call void @exit(i32 1), !insn.addr !115
  unreachable, !insn.addr !115

dec_label_pc_15f3:                                ; preds = %dec_label_pc_15bf
  %11 = load i64, i64* %stack_var_-28, align 8, !insn.addr !116
  %12 = trunc i64 %11 to i32, !insn.addr !116
  %13 = call i32 @recv(i32 %0, i64* %8, i32 %12, i32 0), !insn.addr !117
  %14 = icmp eq i32 %13, -1, !insn.addr !118
  %15 = icmp eq i1 %14, false, !insn.addr !119
  br i1 %15, label %dec_label_pc_162b, label %dec_label_pc_1612, !insn.addr !119

dec_label_pc_1612:                                ; preds = %dec_label_pc_15f3
  call void @perror(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_210e, i64 0, i64 0)), !insn.addr !120
  call void @exit(i32 1), !insn.addr !121
  unreachable, !insn.addr !121

dec_label_pc_162b:                                ; preds = %dec_label_pc_15f3
  %16 = ptrtoint i64* %8 to i64, !insn.addr !111
  %17 = load i64, i64* %stack_var_-28, align 8, !insn.addr !122
  %sext2 = mul i64 %17, 4294967296
  %18 = ashr exact i64 %sext2, 32, !insn.addr !123
  %19 = add i64 %18, %16, !insn.addr !124
  %20 = inttoptr i64 %19 to i8*, !insn.addr !125
  store i8 0, i8* %20, align 1, !insn.addr !125
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !126
  %22 = icmp eq i64 %1, %21, !insn.addr !126
  store i64 %16, i64* %rax.0.reg2mem, !insn.addr !127
  br i1 %22, label %dec_label_pc_1653, label %dec_label_pc_164e, !insn.addr !127

dec_label_pc_164e:                                ; preds = %dec_label_pc_162b
  call void @__stack_chk_fail(), !insn.addr !128
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !128
  br label %dec_label_pc_1653, !insn.addr !128

dec_label_pc_1653:                                ; preds = %dec_label_pc_164e, %dec_label_pc_162b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !129

; uselistorder directives
  uselistorder i64* %8, { 2, 0, 1 }
  uselistorder i64* %stack_var_-28, { 1, 2, 3, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 2, 0, 3, 4 }
  uselistorder void (i32)* @exit, { 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 10 }
  uselistorder void (i8*)* @perror, { 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 10 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1655:
  %0 = call i64 @create_server_socket(), !insn.addr !130
  %1 = trunc i64 %0 to i32, !insn.addr !131
  %2 = call i64 @create_client_socket(), !insn.addr !132
  %3 = trunc i64 %2 to i32, !insn.addr !133
  %4 = and i64 %2, 4294967295, !insn.addr !134
  %5 = call i64 @receive_message(i64 %4), !insn.addr !135
  %6 = inttoptr i64 %5 to i8*, !insn.addr !136
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2128, i64 0, i64 0), i8* %6), !insn.addr !136
  %8 = call i64 @send_message(i64 %4, i64 ptrtoint ([23 x i8]* @global_var_213e to i64)), !insn.addr !137
  %9 = call i32 @close(i32 %3), !insn.addr !138
  %10 = call i32 @close(i32 %1), !insn.addr !139
  ret i64 0, !insn.addr !140

; uselistorder directives
  uselistorder i32 (i32)* @close, { 1, 0, 2 }
  uselistorder i64 0, { 2, 4, 5, 6, 7, 8, 9, 10, 11, 0, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 3, 1, 28, 26 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !141

; uselistorder directives
  uselistorder i32 1, { 1, 7, 8, 24, 9, 19, 2, 10, 11, 20, 3, 12, 13, 14, 21, 4, 15, 16, 17, 18, 22, 5, 0, 23, 6 }
}

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @send(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @inet_addr(i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @connect(i32, %sockaddr*, i32) local_unnamed_addr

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
!6 = !{i64 4388}
!7 = !{i64 4404}
!8 = !{i64 4420}
!9 = !{i64 4436}
!10 = !{i64 4452}
!11 = !{i64 4468}
!12 = !{i64 4484}
!13 = !{i64 4500}
!14 = !{i64 4516}
!15 = !{i64 4532}
!16 = !{i64 4548}
!17 = !{i64 4564}
!18 = !{i64 4580}
!19 = !{i64 4596}
!20 = !{i64 4612}
!21 = !{i64 4628}
!22 = !{i64 4671}
!23 = !{i64 4677}
!24 = !{i64 4728}
!25 = !{i64 4792}
!26 = !{i64 4804}
!27 = !{i64 4811}
!28 = !{i64 4814}
!29 = !{i64 4825}
!30 = !{i64 4827}
!31 = !{i64 4834}
!32 = !{i64 4839}
!33 = !{i64 4844}
!34 = !{i64 4852}
!35 = !{i64 4856}
!36 = !{i64 4868}
!37 = !{i64 4873}
!38 = !{i64 4885}
!39 = !{i64 4915}
!40 = !{i64 4923}
!41 = !{i64 4927}
!42 = !{i64 4939}
!43 = !{i64 4949}
!44 = !{i64 4954}
!45 = !{i64 4972}
!46 = !{i64 4998}
!47 = !{i64 5003}
!48 = !{i64 5006}
!49 = !{i64 5018}
!50 = !{i64 5028}
!51 = !{i64 5043}
!52 = !{i64 5048}
!53 = !{i64 5051}
!54 = !{i64 5063}
!55 = !{i64 5073}
!56 = !{i64 5078}
!57 = !{i64 5085}
!58 = !{i64 5094}
!59 = !{i64 5096}
!60 = !{i64 5102}
!61 = !{i64 5103}
!62 = !{i64 5115}
!63 = !{i64 5145}
!64 = !{i64 5153}
!65 = !{i64 5157}
!66 = !{i64 5169}
!67 = !{i64 5179}
!68 = !{i64 5184}
!69 = !{i64 5200}
!70 = !{i64 5213}
!71 = !{i64 5239}
!72 = !{i64 5244}
!73 = !{i64 5247}
!74 = !{i64 5259}
!75 = !{i64 5269}
!76 = !{i64 5274}
!77 = !{i64 5281}
!78 = !{i64 5290}
!79 = !{i64 5292}
!80 = !{i64 5298}
!81 = !{i64 5299}
!82 = !{i64 5311}
!83 = !{i64 5318}
!84 = !{i64 5340}
!85 = !{i64 5345}
!86 = !{i64 5367}
!87 = !{i64 5372}
!88 = !{i64 5376}
!89 = !{i64 5388}
!90 = !{i64 5398}
!91 = !{i64 5403}
!92 = !{i64 5423}
!93 = !{i64 5428}
!94 = !{i64 5432}
!95 = !{i64 5444}
!96 = !{i64 5454}
!97 = !{i64 5464}
!98 = !{i64 5473}
!99 = !{i64 5475}
!100 = !{i64 5481}
!101 = !{i64 5482}
!102 = !{i64 5494}
!103 = !{i64 5497}
!104 = !{i64 5531}
!105 = !{i64 5536}
!106 = !{i64 5540}
!107 = !{i64 5552}
!108 = !{i64 5562}
!109 = !{i64 5567}
!110 = !{i64 5570}
!111 = !{i64 5578}
!112 = !{i64 5587}
!113 = !{i64 5592}
!114 = !{i64 5604}
!115 = !{i64 5614}
!116 = !{i64 5619}
!117 = !{i64 5639}
!118 = !{i64 5644}
!119 = !{i64 5648}
!120 = !{i64 5660}
!121 = !{i64 5670}
!122 = !{i64 5675}
!123 = !{i64 5678}
!124 = !{i64 5685}
!125 = !{i64 5688}
!126 = !{i64 5699}
!127 = !{i64 5708}
!128 = !{i64 5710}
!129 = !{i64 5716}
!130 = !{i64 5734}
!131 = !{i64 5739}
!132 = !{i64 5747}
!133 = !{i64 5752}
!134 = !{i64 5758}
!135 = !{i64 5760}
!136 = !{i64 5791}
!137 = !{i64 5811}
!138 = !{i64 5821}
!139 = !{i64 5831}
!140 = !{i64 5842}
!141 = !{i64 5856}
