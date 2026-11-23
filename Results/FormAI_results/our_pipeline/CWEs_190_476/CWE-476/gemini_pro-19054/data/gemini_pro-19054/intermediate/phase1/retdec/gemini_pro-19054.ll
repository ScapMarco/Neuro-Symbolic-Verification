source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%epoll_event = type { i32, i32 }
%sockaddr = type { i64, [14 x i8] }

@global_var_4361 = external global i64
@global_var_4040 = global i64 0
@global_var_2004 = constant [7 x i8] c"socket\00"
@global_var_200b = constant [11 x i8] c"setsockopt\00"
@global_var_2016 = constant [5 x i8] c"bind\00"
@global_var_201b = constant [7 x i8] c"listen\00"
@global_var_2022 = constant [14 x i8] c"epoll_create1\00"
@global_var_2030 = constant [10 x i8] c"epoll_ctl\00"
@global_var_203a = constant [11 x i8] c"epoll_wait\00"
@global_var_2045 = constant [7 x i8] c"accept\00"
@global_var_204c = constant [6 x i8] c"fcntl\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@global_var_400 = global i32 0
@global_var_4364 = local_unnamed_addr global i32 0
@global_var_4360 = local_unnamed_addr global i32 0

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

define void @function_1160(i64* %ptr) local_unnamed_addr {
dec_label_pc_1160:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32* @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32* @__errno_location(), !insn.addr !8
  ret i32* %0, !insn.addr !8
}

define i32 @function_1180(i32 %fd, i32 %level, i32 %optname, i64* %optval, i32 %optlen) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @setsockopt(i32 %fd, i32 %level, i32 %optname, i64* %optval, i32 %optlen), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1190(i32 %fd, i32 %cmd, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i32, i32, ...) @fcntl(i32 %fd, i32 %cmd), !insn.addr !10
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

define i32 @function_11c0(i32 %fd) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11d0(i32 %epfd, i32 %op, i32 %fd, %epoll_event* %event) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @epoll_ctl(i32 %epfd, i32 %op, i32 %fd, %epoll_event* %event), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11e0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11f0(i32 %size) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_1200(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64* @function_1210(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !18
  ret i64* %0, !insn.addr !18
}

define i32 @function_1220(i32 %epfd, %epoll_event* %events, i32 %maxevents, i32 %timeout) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @epoll_wait(i32 %epfd, %epoll_event* %events, i32 %maxevents, i32 %timeout), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1230(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define void @function_1240(i8* %s) local_unnamed_addr {
dec_label_pc_1240:
  call void @perror(i8* %s), !insn.addr !21
  ret void, !insn.addr !21
}

define i32 @function_1250(i32 %fd, %sockaddr* %addr, i32* %addr_len) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @accept(i32 %fd, %sockaddr* %addr, i32* %addr_len), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_1260(i32 %flags) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @epoll_create1(i32 %flags), !insn.addr !23
  ret i32 %0, !insn.addr !23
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
  %3 = call i32 @__libc_start_main(i64 5586, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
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
  %2 = load i8, i8* @global_var_4020, align 1, !insn.addr !29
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
  store i8 1, i8* @global_var_4020, align 1, !insn.addr !36
  ret i64 %9, !insn.addr !37

dec_label_pc_1358:                                ; preds = %dec_label_pc_1320
  ret i64 %1, !insn.addr !38

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4020, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1360:
  %0 = call i64 @register_tm_clones(), !insn.addr !39
  ret i64 %0, !insn.addr !39
}

define i64 @add_connection(i64 %arg1) local_unnamed_addr {
dec_label_pc_1369:
  %0 = trunc i64 %arg1 to i32, !insn.addr !40
  %1 = call i64* @malloc(i32 48), !insn.addr !41
  %2 = ptrtoint i64* %1 to i64, !insn.addr !41
  %3 = bitcast i64* %1 to i32*, !insn.addr !42
  store i32 %0, i32* %3, align 4, !insn.addr !42
  %4 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !43
  %5 = ptrtoint i64* %4 to i64, !insn.addr !43
  %6 = add i64 %2, 8, !insn.addr !44
  %7 = inttoptr i64 %6 to i64*, !insn.addr !44
  store i64 %5, i64* %7, align 8, !insn.addr !44
  %8 = add i64 %2, 16, !insn.addr !45
  %9 = inttoptr i64 %8 to i64*, !insn.addr !45
  store i64 ptrtoint (i32* @global_var_400 to i64), i64* %9, align 8, !insn.addr !45
  %10 = add i64 %2, 24, !insn.addr !46
  %11 = inttoptr i64 %10 to i64*, !insn.addr !46
  store i64 0, i64* %11, align 8, !insn.addr !46
  %12 = add i64 %2, 32, !insn.addr !47
  %13 = inttoptr i64 %12 to i32*, !insn.addr !47
  store i32 -2147483647, i32* %13, align 4, !insn.addr !47
  %14 = add i64 %2, 36, !insn.addr !48
  %15 = inttoptr i64 %14 to i64*, !insn.addr !48
  store i64 %2, i64* %15, align 8, !insn.addr !48
  %16 = load i32, i32* inttoptr (i64 17252 to i32*), align 4, !insn.addr !49
  %17 = inttoptr i64 %12 to %epoll_event*, !insn.addr !50
  %18 = call i32 @epoll_ctl(i32 %16, i32 1, i32 %0, %epoll_event* %17), !insn.addr !50
  %19 = load i32, i32* @global_var_4360, align 4, !insn.addr !51
  store i32 ptrtoint (i64* @global_var_4361 to i32), i32* @global_var_4360, align 4, !insn.addr !52
  %20 = sext i32 %19 to i64, !insn.addr !53
  %21 = mul i64 %20, 8, !insn.addr !54
  %22 = add i64 %21, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !55
  %23 = inttoptr i64 %22 to i64*, !insn.addr !55
  store i64 %2, i64* %23, align 8, !insn.addr !55
  ret i64 %2, !insn.addr !56

; uselistorder directives
  uselistorder i64 %2, { 1, 0, 2, 3, 4, 5, 6, 7 }
  uselistorder i32* @global_var_400, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @remove_connection(i64 %arg1) local_unnamed_addr {
dec_label_pc_141b:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !57
  %storemerge5.reg2mem = alloca i32, !insn.addr !57
  %.reg2mem = alloca i64, !insn.addr !57
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = call i32 @close(i32 %2), !insn.addr !58
  %4 = add i64 %arg1, 8, !insn.addr !59
  %5 = inttoptr i64 %4 to i64*, !insn.addr !59
  %6 = load i64, i64* %5, align 8, !insn.addr !59
  %7 = inttoptr i64 %6 to i64*, !insn.addr !60
  call void @free(i64* %7), !insn.addr !60
  %8 = inttoptr i64 %arg1 to i64*, !insn.addr !61
  call void @free(i64* %8), !insn.addr !61
  %9 = load i32, i32* @global_var_4360, align 4, !insn.addr !62
  %10 = zext i32 %9 to i64
  %11 = icmp eq i32 %9, 0, !insn.addr !63
  store i64 0, i64* %.reg2mem, !insn.addr !63
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !63
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %11, label %dec_label_pc_14d3, label %dec_label_pc_145d, !insn.addr !63

dec_label_pc_145d:                                ; preds = %dec_label_pc_141b, %dec_label_pc_14c7
  %.reload = load i64, i64* %.reg2mem
  %12 = mul i64 %.reload, 8, !insn.addr !64
  %13 = add i64 %12, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !65
  %14 = inttoptr i64 %13 to i64*
  %15 = load i64, i64* %14, align 8, !insn.addr !65
  %16 = icmp eq i64 %15, %arg1, !insn.addr !66
  %17 = icmp eq i1 %16, false, !insn.addr !67
  br i1 %17, label %dec_label_pc_14c7, label %dec_label_pc_147b, !insn.addr !67

dec_label_pc_147b:                                ; preds = %dec_label_pc_145d
  %18 = add i32 %9, -1
  %19 = sext i32 %18 to i64, !insn.addr !68
  %20 = mul i64 %19, 8, !insn.addr !69
  %21 = add i64 %20, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !70
  %22 = inttoptr i64 %21 to i64*, !insn.addr !70
  %23 = load i64, i64* %22, align 8, !insn.addr !70
  store i64 %23, i64* %14, align 8, !insn.addr !71
  %24 = zext i32 %18 to i64, !insn.addr !72
  store i32 %18, i32* @global_var_4360, align 4, !insn.addr !73
  store i64 %24, i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_14d3, !insn.addr !74

dec_label_pc_14c7:                                ; preds = %dec_label_pc_145d
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %25 = add i32 %storemerge5.reload, 1, !insn.addr !75
  %26 = sext i32 %25 to i64, !insn.addr !63
  %27 = icmp slt i64 %26, %10, !insn.addr !63
  store i64 %26, i64* %.reg2mem, !insn.addr !63
  store i32 %25, i32* %storemerge5.reg2mem, !insn.addr !63
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %27, label %dec_label_pc_145d, label %dec_label_pc_14d3, !insn.addr !63

dec_label_pc_14d3:                                ; preds = %dec_label_pc_14c7, %dec_label_pc_141b, %dec_label_pc_147b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !76

; uselistorder directives
  uselistorder i32 %18, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 3, 2 }
  uselistorder i32* @global_var_4360, { 3, 0, 2, 1 }
  uselistorder label %dec_label_pc_14d3, { 0, 2, 1 }
  uselistorder label %dec_label_pc_145d, { 1, 0 }
}

define i64 @handle_connection(i64 %arg1) local_unnamed_addr {
dec_label_pc_14d6:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !77
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 16, !insn.addr !78
  %3 = inttoptr i64 %2 to i64*, !insn.addr !78
  %4 = load i64, i64* %3, align 8, !insn.addr !78
  %5 = add i64 %arg1, 24, !insn.addr !79
  %6 = inttoptr i64 %5 to i64*, !insn.addr !79
  %7 = load i64, i64* %6, align 8, !insn.addr !79
  %8 = sub i64 %4, %7, !insn.addr !80
  %9 = add i64 %arg1, 8, !insn.addr !81
  %10 = inttoptr i64 %9 to i64*, !insn.addr !81
  %11 = load i64, i64* %10, align 8, !insn.addr !81
  %12 = add i64 %11, %7, !insn.addr !82
  %13 = trunc i64 %1 to i32
  %14 = inttoptr i64 %12 to i64*, !insn.addr !83
  %15 = trunc i64 %8 to i32, !insn.addr !83
  %16 = call i32 @read(i32 %13, i64* %14, i32 %15), !insn.addr !83
  %17 = icmp eq i32 %16, -1, !insn.addr !84
  %18 = icmp eq i1 %17, false, !insn.addr !85
  br i1 %18, label %dec_label_pc_1555, label %dec_label_pc_1527, !insn.addr !85

dec_label_pc_1527:                                ; preds = %dec_label_pc_14d6
  %19 = call i32* @__errno_location(), !insn.addr !86
  %20 = load i32, i32* %19, align 4, !insn.addr !87
  %21 = icmp eq i32 %20, 11, !insn.addr !88
  store i64 11, i64* %rax.0.reg2mem, !insn.addr !89
  br i1 %21, label %dec_label_pc_15d0, label %dec_label_pc_1537, !insn.addr !89

dec_label_pc_1537:                                ; preds = %dec_label_pc_1527
  %22 = call i32* @__errno_location(), !insn.addr !90
  %23 = load i32, i32* %22, align 4, !insn.addr !91
  %24 = icmp eq i32 %23, 11, !insn.addr !92
  store i64 11, i64* %rax.0.reg2mem, !insn.addr !93
  br i1 %24, label %dec_label_pc_15d0, label %dec_label_pc_1547, !insn.addr !93

dec_label_pc_1547:                                ; preds = %dec_label_pc_1537
  %25 = call i64 @remove_connection(i64 %arg1), !insn.addr !94
  store i64 %25, i64* %rax.0.reg2mem, !insn.addr !95
  br label %dec_label_pc_15d0, !insn.addr !95

dec_label_pc_1555:                                ; preds = %dec_label_pc_14d6
  %26 = icmp eq i32 %16, 0, !insn.addr !96
  %27 = icmp eq i1 %26, false, !insn.addr !97
  br i1 %27, label %dec_label_pc_156a, label %dec_label_pc_155c, !insn.addr !97

dec_label_pc_155c:                                ; preds = %dec_label_pc_1555
  %28 = call i64 @remove_connection(i64 %arg1), !insn.addr !98
  store i64 %28, i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_15d0, !insn.addr !99

dec_label_pc_156a:                                ; preds = %dec_label_pc_1555
  %29 = sext i32 %16 to i64, !insn.addr !83
  %30 = load i64, i64* %6, align 8, !insn.addr !100
  %31 = add i64 %30, %29, !insn.addr !101
  store i64 %31, i64* %6, align 8, !insn.addr !102
  %32 = load i64, i64* %3, align 8, !insn.addr !103
  %33 = icmp eq i64 %31, %32, !insn.addr !104
  %34 = icmp eq i1 %33, false, !insn.addr !105
  store i64 %32, i64* %rax.0.reg2mem, !insn.addr !105
  br i1 %34, label %dec_label_pc_15d0, label %dec_label_pc_1596, !insn.addr !105

dec_label_pc_1596:                                ; preds = %dec_label_pc_156a
  %35 = mul i64 %32, 2, !insn.addr !106
  store i64 %35, i64* %3, align 8, !insn.addr !107
  %36 = load i64, i64* %10, align 8, !insn.addr !108
  %37 = inttoptr i64 %36 to i64*, !insn.addr !109
  %38 = trunc i64 %35 to i32, !insn.addr !109
  %39 = call i64* @realloc(i64* %37, i32 %38), !insn.addr !109
  %40 = ptrtoint i64* %39 to i64, !insn.addr !109
  store i64 %40, i64* %10, align 8, !insn.addr !110
  store i64 %40, i64* %rax.0.reg2mem, !insn.addr !111
  br label %dec_label_pc_15d0, !insn.addr !111

dec_label_pc_15d0:                                ; preds = %dec_label_pc_1527, %dec_label_pc_1537, %dec_label_pc_1596, %dec_label_pc_156a, %dec_label_pc_155c, %dec_label_pc_1547
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !112

; uselistorder directives
  uselistorder i64 %35, { 1, 0 }
  uselistorder i64 %32, { 1, 0, 2 }
  uselistorder i32 %16, { 2, 0, 1 }
  uselistorder i64* %6, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 5, 6, 4, 1, 2, 3 }
  uselistorder i64 (i64)* @remove_connection, { 1, 0 }
  uselistorder i32* ()* @__errno_location, { 1, 0, 2 }
  uselistorder i64 8, { 3, 0, 1, 4, 2, 5 }
  uselistorder i64 %arg1, { 1, 0, 2, 3, 4 }
  uselistorder label %dec_label_pc_15d0, { 2, 3, 4, 5, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15d2:
  %rax.1.reg2mem = alloca i64, !insn.addr !113
  %storemerge1.reg2mem = alloca i32, !insn.addr !113
  %.reg2mem = alloca i32, !insn.addr !113
  %stack_var_-52 = alloca i32, align 4
  %stack_var_-40 = alloca i16, align 2
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !114
  %1 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !115
  %2 = icmp eq i32 %1, -1, !insn.addr !116
  %3 = icmp eq i1 %2, false, !insn.addr !117
  br i1 %3, label %dec_label_pc_1623, label %dec_label_pc_160a, !insn.addr !117

dec_label_pc_160a:                                ; preds = %dec_label_pc_15d2
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !118
  br label %dec_label_pc_187d, !insn.addr !119

dec_label_pc_1623:                                ; preds = %dec_label_pc_15d2
  store i64 1, i64* %stack_var_-88, align 8, !insn.addr !120
  %4 = call i32 @setsockopt(i32 %1, i32 1, i32 2, i64* nonnull %stack_var_-88, i32 4), !insn.addr !121
  %5 = icmp eq i32 %4, -1, !insn.addr !122
  %6 = icmp eq i1 %5, false, !insn.addr !123
  br i1 %6, label %dec_label_pc_1669, label %dec_label_pc_1650, !insn.addr !123

dec_label_pc_1650:                                ; preds = %dec_label_pc_1623
  call void @perror(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !124
  br label %dec_label_pc_187d, !insn.addr !125

dec_label_pc_1669:                                ; preds = %dec_label_pc_1623
  store i16 2, i16* %stack_var_-40, align 2, !insn.addr !126
  %7 = call i16 @htons(i16 80), !insn.addr !127
  %8 = bitcast i16* %stack_var_-40 to %sockaddr*, !insn.addr !128
  %9 = call i32 @bind(i32 %1, %sockaddr* nonnull %8, i32 16), !insn.addr !128
  %10 = icmp eq i32 %9, -1, !insn.addr !129
  %11 = icmp eq i1 %10, false, !insn.addr !130
  br i1 %11, label %dec_label_pc_16b8, label %dec_label_pc_169f, !insn.addr !130

dec_label_pc_169f:                                ; preds = %dec_label_pc_1669
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2016, i64 0, i64 0)), !insn.addr !131
  br label %dec_label_pc_187d, !insn.addr !132

dec_label_pc_16b8:                                ; preds = %dec_label_pc_1669
  %12 = call i32 @listen(i32 %1, i32 100), !insn.addr !133
  %13 = icmp eq i32 %12, -1, !insn.addr !134
  %14 = icmp eq i1 %13, false, !insn.addr !135
  br i1 %14, label %dec_label_pc_16e5, label %dec_label_pc_16cc, !insn.addr !135

dec_label_pc_16cc:                                ; preds = %dec_label_pc_16b8
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_201b, i64 0, i64 0)), !insn.addr !136
  br label %dec_label_pc_187d, !insn.addr !137

dec_label_pc_16e5:                                ; preds = %dec_label_pc_16b8
  %15 = call i32 @epoll_create1(i32 0), !insn.addr !138
  store i32 %15, i32* @global_var_4364, align 4, !insn.addr !139
  %16 = icmp eq i32 %15, -1, !insn.addr !140
  %17 = icmp eq i1 %16, false, !insn.addr !141
  br i1 %17, label %dec_label_pc_1719, label %dec_label_pc_1700, !insn.addr !141

dec_label_pc_1700:                                ; preds = %dec_label_pc_16e5
  call void @perror(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2022, i64 0, i64 0)), !insn.addr !142
  br label %dec_label_pc_187d, !insn.addr !143

dec_label_pc_1719:                                ; preds = %dec_label_pc_16e5
  store i32 -2147483647, i32* %stack_var_-52, align 4, !insn.addr !144
  %18 = bitcast i32* %stack_var_-52 to %epoll_event*, !insn.addr !145
  %19 = call i32 @epoll_ctl(i32 %15, i32 1, i32 %1, %epoll_event* nonnull %18), !insn.addr !145
  %20 = icmp eq i32 %19, -1, !insn.addr !146
  %21 = icmp eq i1 %20, false, !insn.addr !147
  br i1 %21, label %dec_label_pc_175d.preheader, label %dec_label_pc_1744, !insn.addr !147

dec_label_pc_175d.preheader:                      ; preds = %dec_label_pc_1719
  %22 = load i32, i32* @global_var_4364, align 4, !insn.addr !148
  %23 = call i32 @epoll_wait(i32 %22, %epoll_event* nonnull %18, i32 1, i32 10000), !insn.addr !149
  %24 = icmp eq i32 %23, -1, !insn.addr !150
  %25 = icmp eq i1 %24, false, !insn.addr !151
  store i32 %23, i32* %.reg2mem, !insn.addr !151
  br i1 %25, label %dec_label_pc_186c.preheader, label %dec_label_pc_1781, !insn.addr !151

dec_label_pc_1744:                                ; preds = %dec_label_pc_1719
  call void @perror(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !152
  br label %dec_label_pc_187d, !insn.addr !153

dec_label_pc_175d.loopexit:                       ; preds = %dec_label_pc_1868, %dec_label_pc_186c.preheader
  %26 = load i32, i32* @global_var_4364, align 4, !insn.addr !148
  %27 = call i32 @epoll_wait(i32 %26, %epoll_event* nonnull %18, i32 1, i32 10000), !insn.addr !149
  %28 = icmp eq i32 %27, -1, !insn.addr !150
  %29 = icmp eq i1 %28, false, !insn.addr !151
  store i32 %27, i32* %.reg2mem, !insn.addr !151
  br i1 %29, label %dec_label_pc_186c.preheader, label %dec_label_pc_1781, !insn.addr !151

dec_label_pc_186c.preheader:                      ; preds = %dec_label_pc_175d.preheader, %dec_label_pc_175d.loopexit
  %.reload = load i32, i32* %.reg2mem
  %30 = icmp sgt i32 %.reload, 0, !insn.addr !154
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !154
  br i1 %30, label %dec_label_pc_17b2, label %dec_label_pc_175d.loopexit, !insn.addr !154

dec_label_pc_1781:                                ; preds = %dec_label_pc_175d.loopexit, %dec_label_pc_175d.preheader
  call void @perror(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_203a, i64 0, i64 0)), !insn.addr !155
  br label %dec_label_pc_187d, !insn.addr !156

dec_label_pc_17b2:                                ; preds = %dec_label_pc_186c.preheader, %dec_label_pc_1868
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %31 = call i32 @accept(i32 %1, %sockaddr* null, i32* null), !insn.addr !157
  %32 = icmp eq i32 %31, -1, !insn.addr !158
  %33 = icmp eq i1 %32, false, !insn.addr !159
  br i1 %33, label %dec_label_pc_17e3, label %dec_label_pc_17cf, !insn.addr !159

dec_label_pc_17cf:                                ; preds = %dec_label_pc_17b2
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2045, i64 0, i64 0)), !insn.addr !160
  br label %dec_label_pc_1868, !insn.addr !161

dec_label_pc_17e3:                                ; preds = %dec_label_pc_17b2
  %34 = call i32 (i32, i32, ...) @fcntl(i32 %31, i32 3), !insn.addr !162
  %35 = icmp eq i32 %34, -1, !insn.addr !163
  %36 = icmp eq i1 %35, false, !insn.addr !164
  br i1 %36, label %dec_label_pc_1816, label %dec_label_pc_1805, !insn.addr !164

dec_label_pc_1805:                                ; preds = %dec_label_pc_17e3
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_204c, i64 0, i64 0)), !insn.addr !165
  br label %dec_label_pc_1868, !insn.addr !166

dec_label_pc_1816:                                ; preds = %dec_label_pc_17e3
  %37 = call i32 (i32, i32, ...) @fcntl(i32 %31, i32 4), !insn.addr !167
  %38 = icmp eq i32 %37, -1, !insn.addr !168
  %39 = icmp eq i1 %38, false, !insn.addr !169
  br i1 %39, label %dec_label_pc_1848, label %dec_label_pc_1837, !insn.addr !169

dec_label_pc_1837:                                ; preds = %dec_label_pc_1816
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_204c, i64 0, i64 0)), !insn.addr !170
  br label %dec_label_pc_1868, !insn.addr !171

dec_label_pc_1848:                                ; preds = %dec_label_pc_1816
  %40 = zext i32 %31 to i64, !insn.addr !172
  %41 = call i64 @add_connection(i64 %40), !insn.addr !173
  br label %dec_label_pc_1868, !insn.addr !174

dec_label_pc_1868:                                ; preds = %dec_label_pc_1848, %dec_label_pc_1837, %dec_label_pc_1805, %dec_label_pc_17cf
  %42 = add nuw nsw i32 %storemerge1.reload, 1, !insn.addr !175
  %exitcond = icmp eq i32 %42, %.reload
  store i32 %42, i32* %storemerge1.reg2mem, !insn.addr !154
  br i1 %exitcond, label %dec_label_pc_175d.loopexit, label %dec_label_pc_17b2, !insn.addr !154

dec_label_pc_187d:                                ; preds = %dec_label_pc_1781, %dec_label_pc_1744, %dec_label_pc_1700, %dec_label_pc_16cc, %dec_label_pc_169f, %dec_label_pc_1650, %dec_label_pc_160a
  %43 = call i64 @__readfsqword(i64 40), !insn.addr !176
  %44 = icmp eq i64 %0, %43, !insn.addr !176
  store i64 1, i64* %rax.1.reg2mem, !insn.addr !177
  br i1 %44, label %dec_label_pc_1891, label %dec_label_pc_188c, !insn.addr !177

dec_label_pc_188c:                                ; preds = %dec_label_pc_187d
  call void @__stack_chk_fail(), !insn.addr !178
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !178
  br label %dec_label_pc_1891, !insn.addr !178

dec_label_pc_1891:                                ; preds = %dec_label_pc_188c, %dec_label_pc_187d
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !179

; uselistorder directives
  uselistorder i32 %.reload, { 1, 0 }
  uselistorder %epoll_event* %18, { 1, 0, 2 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i32, i32, ...)* @fcntl, { 1, 0, 2 }
  uselistorder i32 (i32, %epoll_event*, i32, i32)* @epoll_wait, { 1, 0, 2 }
  uselistorder i32 10000, { 1, 0 }
  uselistorder i32 (i32, i32, i32, %epoll_event*)* @epoll_ctl, { 1, 0, 2 }
  uselistorder i32* @global_var_4364, { 2, 0, 1 }
  uselistorder void (i8*)* @perror, { 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 10 }
  uselistorder i64 0, { 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 1, 23, 24, 3, 2, 25, 22 }
  uselistorder i1 false, { 1, 2, 3, 4, 0, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 }
  uselistorder i32 -1, { 1, 2, 3, 4, 0, 5, 6, 7, 8, 9, 10, 11, 12 }
  uselistorder i32 0, { 0, 2, 5, 6, 4, 1, 3, 7, 8, 9 }
  uselistorder label %dec_label_pc_17b2, { 1, 0 }
  uselistorder label %dec_label_pc_186c.preheader, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1894:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180

; uselistorder directives
  uselistorder i32 1, { 3, 22, 13, 12, 14, 15, 16, 20, 19, 18, 6, 5, 4, 7, 2, 23, 10, 9, 8, 1, 17, 0, 21, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32* @__errno_location() local_unnamed_addr

declare i32 @setsockopt(i32, i32, i32, i64*, i32) local_unnamed_addr

declare i32 @fcntl(i32, i32, ...) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @epoll_ctl(i32, i32, i32, %epoll_event*) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i32 @epoll_wait(i32, %epoll_event*, i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @accept(i32, %sockaddr*, i32*) local_unnamed_addr

declare i32 @epoll_create1(i32) local_unnamed_addr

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
!40 = !{i64 4981}
!41 = !{i64 4989}
!42 = !{i64 5005}
!43 = !{i64 5012}
!44 = !{i64 5024}
!45 = !{i64 5032}
!46 = !{i64 5044}
!47 = !{i64 5056}
!48 = !{i64 5071}
!49 = !{i64 5083}
!50 = !{i64 5099}
!51 = !{i64 5104}
!52 = !{i64 5113}
!53 = !{i64 5119}
!54 = !{i64 5121}
!55 = !{i64 5140}
!56 = !{i64 5146}
!57 = !{i64 5147}
!58 = !{i64 5171}
!59 = !{i64 5180}
!60 = !{i64 5187}
!61 = !{i64 5199}
!62 = !{i64 5319}
!63 = !{i64 5328}
!64 = !{i64 5218}
!65 = !{i64 5233}
!66 = !{i64 5237}
!67 = !{i64 5241}
!68 = !{i64 5252}
!69 = !{i64 5254}
!70 = !{i64 5269}
!71 = !{i64 5294}
!72 = !{i64 5304}
!73 = !{i64 5307}
!74 = !{i64 5313}
!75 = !{i64 5315}
!76 = !{i64 5333}
!77 = !{i64 5334}
!78 = !{i64 5354}
!79 = !{i64 5362}
!80 = !{i64 5366}
!81 = !{i64 5373}
!82 = !{i64 5385}
!83 = !{i64 5399}
!84 = !{i64 5408}
!85 = !{i64 5413}
!86 = !{i64 5415}
!87 = !{i64 5420}
!88 = !{i64 5422}
!89 = !{i64 5425}
!90 = !{i64 5431}
!91 = !{i64 5436}
!92 = !{i64 5438}
!93 = !{i64 5441}
!94 = !{i64 5454}
!95 = !{i64 5459}
!96 = !{i64 5461}
!97 = !{i64 5466}
!98 = !{i64 5475}
!99 = !{i64 5480}
!100 = !{i64 5486}
!101 = !{i64 5494}
!102 = !{i64 5501}
!103 = !{i64 5517}
!104 = !{i64 5521}
!105 = !{i64 5524}
!106 = !{i64 5534}
!107 = !{i64 5542}
!108 = !{i64 5558}
!109 = !{i64 5568}
!110 = !{i64 5577}
!111 = !{i64 5581}
!112 = !{i64 5585}
!113 = !{i64 5586}
!114 = !{i64 5598}
!115 = !{i64 5628}
!116 = !{i64 5636}
!117 = !{i64 5640}
!118 = !{i64 5652}
!119 = !{i64 5662}
!120 = !{i64 5667}
!121 = !{i64 5702}
!122 = !{i64 5707}
!123 = !{i64 5710}
!124 = !{i64 5722}
!125 = !{i64 5732}
!126 = !{i64 5737}
!127 = !{i64 5748}
!128 = !{i64 5781}
!129 = !{i64 5786}
!130 = !{i64 5789}
!131 = !{i64 5801}
!132 = !{i64 5811}
!133 = !{i64 5826}
!134 = !{i64 5831}
!135 = !{i64 5834}
!136 = !{i64 5846}
!137 = !{i64 5856}
!138 = !{i64 5866}
!139 = !{i64 5871}
!140 = !{i64 5883}
!141 = !{i64 5886}
!142 = !{i64 5898}
!143 = !{i64 5908}
!144 = !{i64 5913}
!145 = !{i64 5946}
!146 = !{i64 5951}
!147 = !{i64 5954}
!148 = !{i64 5981}
!149 = !{i64 6003}
!150 = !{i64 6011}
!151 = !{i64 6015}
!152 = !{i64 5966}
!153 = !{i64 5976}
!154 = !{i64 6258}
!155 = !{i64 6027}
!156 = !{i64 6037}
!157 = !{i64 6081}
!158 = !{i64 6089}
!159 = !{i64 6093}
!160 = !{i64 6105}
!161 = !{i64 6110}
!162 = !{i64 6135}
!163 = !{i64 6143}
!164 = !{i64 6147}
!165 = !{i64 6159}
!166 = !{i64 6164}
!167 = !{i64 6189}
!168 = !{i64 6194}
!169 = !{i64 6197}
!170 = !{i64 6209}
!171 = !{i64 6214}
!172 = !{i64 6219}
!173 = !{i64 6221}
!174 = !{i64 6226}
!175 = !{i64 6248}
!176 = !{i64 6273}
!177 = !{i64 6282}
!178 = !{i64 6284}
!179 = !{i64 6290}
!180 = !{i64 6304}
