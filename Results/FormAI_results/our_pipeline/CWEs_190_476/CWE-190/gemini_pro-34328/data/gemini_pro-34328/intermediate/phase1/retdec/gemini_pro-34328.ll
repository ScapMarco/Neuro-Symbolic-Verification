source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%sockaddr = type { i64, [14 x i8] }

@global_var_2004 = constant [7 x i8] c"malloc\00"
@global_var_200b = constant [20 x i8] c"New client joined: \00"
@global_var_201f = constant i64 7165071976547614730
@global_var_2021 = constant [3 x i8] c": \00"
@global_var_2024 = constant [7 x i8] c"socket\00"
@global_var_202b = constant [5 x i8] c"bind\00"
@global_var_2030 = constant [7 x i8] c"listen\00"
@global_var_2037 = constant [7 x i8] c"accept\00"
@global_var_203e = constant [18 x i8] c"Usage: %s <port>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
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

define void @function_1140(i64* %d) local_unnamed_addr {
dec_label_pc_1140:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1150(i64* %ptr) local_unnamed_addr {
dec_label_pc_1150:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1160(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i8* @function_1170(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i32 @function_1180(i8* %s) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1190() local_unnamed_addr {
dec_label_pc_1190:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i16 @function_11a0(i16 %hostshort) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !12
  ret i16 %0, !insn.addr !12
}

define i32 @function_11b0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @send(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11c0(i32 %fd) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11d0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11e0(i32 %size) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_11f0(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1200(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define void @function_1210(i8* %s) local_unnamed_addr {
dec_label_pc_1210:
  call void @perror(i8* %s), !insn.addr !19
  ret void, !insn.addr !19
}

define i32 @function_1220(i32 %fd, %sockaddr* %addr, i32* %addr_len) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @accept(i32 %fd, %sockaddr* %addr, i32* %addr_len), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_1230(i8* %nptr) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define void @function_1240(i32 %status) local_unnamed_addr {
dec_label_pc_1240:
  call void @exit(i32 %status), !insn.addr !22
  ret void, !insn.addr !22
}

define i32 @function_1250(i32 %domain, i32 %type, i32 %protocol) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @socket(i32 %domain, i32 %type, i32 %protocol), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1260:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !24
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !24
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !24
  %3 = call i32 @__libc_start_main(i64 6165, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !24
  %4 = call i64 @__asm_hlt(), !insn.addr !25
  unreachable, !insn.addr !25
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1290:
  ret i64 16400, !insn.addr !26
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12c0:
  ret i64 0, !insn.addr !27
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1300:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !28
  %3 = icmp eq i8 %2, 0, !insn.addr !28
  %4 = icmp eq i1 %3, false, !insn.addr !29
  br i1 %4, label %dec_label_pc_1338, label %dec_label_pc_130d, !insn.addr !29

dec_label_pc_130d:                                ; preds = %dec_label_pc_1300
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !30
  %6 = icmp eq i64 %5, 0, !insn.addr !30
  br i1 %6, label %dec_label_pc_1327, label %dec_label_pc_131b, !insn.addr !31

dec_label_pc_131b:                                ; preds = %dec_label_pc_130d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !32
  %8 = inttoptr i64 %7 to i64*, !insn.addr !33
  call void @__cxa_finalize(i64* %8), !insn.addr !33
  br label %dec_label_pc_1327, !insn.addr !33

dec_label_pc_1327:                                ; preds = %dec_label_pc_131b, %dec_label_pc_130d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !34
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !35
  ret i64 %9, !insn.addr !36

dec_label_pc_1338:                                ; preds = %dec_label_pc_1300
  ret i64 %1, !insn.addr !37

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1340:
  %0 = call i64 @register_tm_clones(), !insn.addr !38
  ret i64 %0, !insn.addr !38
}

define i64 @create_client(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1349:
  %0 = call i64* @malloc(i32 40), !insn.addr !39
  %1 = icmp eq i64* %0, null, !insn.addr !40
  %2 = icmp eq i1 %1, false, !insn.addr !41
  br i1 %2, label %dec_label_pc_139a, label %dec_label_pc_1381, !insn.addr !41

dec_label_pc_1381:                                ; preds = %dec_label_pc_1349
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  call void @exit(i32 1), !insn.addr !43
  unreachable, !insn.addr !43

dec_label_pc_139a:                                ; preds = %dec_label_pc_1349
  %3 = bitcast i64* %0 to i32*
  %4 = trunc i64 %arg1 to i32, !insn.addr !44
  store i32 %4, i32* %3, align 4, !insn.addr !45
  %5 = ptrtoint i64* %0 to i64, !insn.addr !46
  %6 = add i64 %5, 4, !insn.addr !47
  %7 = inttoptr i64 %6 to i64*, !insn.addr !47
  store i64 %arg2, i64* %7, align 8, !insn.addr !47
  %8 = add i64 %5, 12, !insn.addr !48
  %9 = inttoptr i64 %8 to i64*, !insn.addr !48
  store i64 %arg3, i64* %9, align 8, !insn.addr !48
  %10 = add i64 %5, 24, !insn.addr !49
  %11 = inttoptr i64 %10 to i64*, !insn.addr !49
  store i64 0, i64* %11, align 8, !insn.addr !49
  %12 = add i64 %5, 32, !insn.addr !50
  %13 = inttoptr i64 %12 to i64*, !insn.addr !50
  store i64 0, i64* %13, align 8, !insn.addr !50
  ret i64 %5, !insn.addr !51

; uselistorder directives
  uselistorder i64 %5, { 0, 1, 2, 4, 3 }
  uselistorder i64* %0, { 0, 2, 1 }
}

define i64 @add_client(i32* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13d5:
  %0 = ptrtoint i32* %arg1 to i64
  %1 = add i64 %0, 24, !insn.addr !52
  %2 = inttoptr i64 %1 to i64*, !insn.addr !52
  %3 = load i64, i64* %2, align 8, !insn.addr !52
  %4 = add i64 %arg2, 32, !insn.addr !53
  %5 = inttoptr i64 %4 to i64*, !insn.addr !53
  store i64 %3, i64* %5, align 8, !insn.addr !53
  store i64 %arg2, i64* %2, align 8, !insn.addr !54
  ret i64 %0, !insn.addr !55
}

define i64 @remove_client(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1404:
  %rax.0.reg2mem = alloca i64, !insn.addr !56
  %storemerge1713.reg2mem = alloca i64, !insn.addr !56
  %.reg2mem = alloca i64, !insn.addr !56
  %0 = add i64 %arg1, 24, !insn.addr !57
  %storemerge1.in4 = inttoptr i64 %0 to i64*
  %storemerge15 = load i64, i64* %storemerge1.in4, align 8
  %1 = icmp eq i64 %storemerge15, 0, !insn.addr !58
  %2 = icmp eq i1 %1, false, !insn.addr !59
  store i64 %storemerge15, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %2, label %dec_label_pc_142e.preheader, label %dec_label_pc_149a, !insn.addr !59

dec_label_pc_142e.preheader:                      ; preds = %dec_label_pc_1404
  %3 = icmp eq i64 %storemerge15, %arg2, !insn.addr !60
  %4 = icmp eq i1 %3, false, !insn.addr !61
  store i64 %storemerge15, i64* %storemerge1713.reg2mem, !insn.addr !61
  br i1 %4, label %dec_label_pc_147f, label %dec_label_pc_1438.thread, !insn.addr !61

dec_label_pc_1438.thread:                         ; preds = %dec_label_pc_142e.preheader
  %5 = add i64 %storemerge15, 32
  %6 = inttoptr i64 %5 to i64*
  %7 = load i64, i64* %6, align 8
  store i64 %7, i64* %.reg2mem
  br label %dec_label_pc_1451

dec_label_pc_142e:                                ; preds = %dec_label_pc_147f
  %8 = icmp eq i64 %storemerge1, %arg2, !insn.addr !60
  %9 = icmp eq i1 %8, false, !insn.addr !61
  store i64 %storemerge1, i64* %storemerge1713.reg2mem, !insn.addr !61
  br i1 %9, label %dec_label_pc_147f, label %dec_label_pc_1438, !insn.addr !61

dec_label_pc_1438:                                ; preds = %dec_label_pc_142e
  %10 = icmp eq i64 %storemerge1713.reload, 0, !insn.addr !62
  %11 = add i64 %storemerge1, 32
  %12 = inttoptr i64 %11 to i64*
  %13 = load i64, i64* %12, align 8
  store i64 %13, i64* %.reg2mem, !insn.addr !63
  br i1 %10, label %dec_label_pc_1451, label %dec_label_pc_143f, !insn.addr !63

dec_label_pc_143f:                                ; preds = %dec_label_pc_1438
  %14 = add i64 %storemerge1713.reload, 32, !insn.addr !64
  %15 = inttoptr i64 %14 to i64*, !insn.addr !64
  store i64 %13, i64* %15, align 8, !insn.addr !64
  br label %dec_label_pc_1461, !insn.addr !65

dec_label_pc_1451:                                ; preds = %dec_label_pc_1438.thread, %dec_label_pc_1438
  %.reload = load i64, i64* %.reg2mem
  store i64 %.reload, i64* %storemerge1.in4, align 8, !insn.addr !66
  br label %dec_label_pc_1461, !insn.addr !66

dec_label_pc_1461:                                ; preds = %dec_label_pc_1451, %dec_label_pc_143f
  %16 = add i64 %arg2, 24, !insn.addr !67
  %17 = inttoptr i64 %16 to i64*, !insn.addr !67
  %18 = load i64, i64* %17, align 8, !insn.addr !67
  %19 = inttoptr i64 %18 to i64*, !insn.addr !68
  call void @free(i64* %19), !insn.addr !68
  %20 = inttoptr i64 %arg2 to i64*, !insn.addr !69
  call void @free(i64* %20), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_149a, !insn.addr !70

dec_label_pc_147f:                                ; preds = %dec_label_pc_142e.preheader, %dec_label_pc_142e
  %storemerge1713.reload = load i64, i64* %storemerge1713.reg2mem
  %21 = add i64 %storemerge1713.reload, 32, !insn.addr !71
  %storemerge1.in = inttoptr i64 %21 to i64*
  %storemerge1 = load i64, i64* %storemerge1.in, align 8
  %22 = icmp eq i64 %storemerge1, 0, !insn.addr !58
  %23 = icmp eq i1 %22, false, !insn.addr !59
  store i64 %storemerge1, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %23, label %dec_label_pc_142e, label %dec_label_pc_149a, !insn.addr !59

dec_label_pc_149a:                                ; preds = %dec_label_pc_147f, %dec_label_pc_1404, %dec_label_pc_1461
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !72

; uselistorder directives
  uselistorder i64 %storemerge1, { 0, 4, 3, 1, 2 }
  uselistorder i64 %storemerge1713.reload, { 0, 2, 1 }
  uselistorder i64 %13, { 1, 0 }
  uselistorder i64 %storemerge15, { 2, 1, 3, 0, 4 }
  uselistorder i64* %storemerge1713.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 3, 2 }
  uselistorder i64 %arg2, { 2, 1, 3, 0 }
  uselistorder label %dec_label_pc_149a, { 0, 2, 1 }
  uselistorder label %dec_label_pc_147f, { 1, 0 }
  uselistorder label %dec_label_pc_1451, { 1, 0 }
}

define i64 @broadcast(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_149c:
  %storemerge2.lcssa.reg2mem = alloca i64, !insn.addr !73
  %storemerge25.reg2mem = alloca i64, !insn.addr !73
  %0 = add i64 %arg1, 24, !insn.addr !74
  %storemerge2.in3 = inttoptr i64 %0 to i64*
  %storemerge24 = load i64, i64* %storemerge2.in3, align 8
  %1 = icmp eq i64 %storemerge24, 0, !insn.addr !75
  %2 = icmp eq i1 %1, false, !insn.addr !76
  store i64 %storemerge24, i64* %storemerge2.lcssa.reg2mem, !insn.addr !76
  br i1 %2, label %dec_label_pc_14be.lr.ph, label %dec_label_pc_14f6, !insn.addr !76

dec_label_pc_14be.lr.ph:                          ; preds = %dec_label_pc_149c
  %3 = inttoptr i64 %arg2 to i8*, !insn.addr !77
  %4 = inttoptr i64 %arg2 to i64*
  store i64 %storemerge24, i64* %storemerge25.reg2mem
  br label %dec_label_pc_14be

dec_label_pc_14be:                                ; preds = %dec_label_pc_14be.lr.ph, %dec_label_pc_14be
  %storemerge25.reload = load i64, i64* %storemerge25.reg2mem
  %storemerge = inttoptr i64 %storemerge25.reload to i32*
  %5 = call i32 @strlen(i8* %3), !insn.addr !77
  %6 = load i32, i32* %storemerge, align 4, !insn.addr !78
  %7 = call i32 @send(i32 %6, i64* %4, i32 %5, i32 0), !insn.addr !79
  %8 = add i64 %storemerge25.reload, 32, !insn.addr !80
  %storemerge2.in = inttoptr i64 %8 to i64*
  %storemerge2 = load i64, i64* %storemerge2.in, align 8
  %9 = icmp eq i64 %storemerge2, 0, !insn.addr !75
  %10 = icmp eq i1 %9, false, !insn.addr !76
  store i64 %storemerge2, i64* %storemerge25.reg2mem, !insn.addr !76
  store i64 %storemerge2, i64* %storemerge2.lcssa.reg2mem, !insn.addr !76
  br i1 %10, label %dec_label_pc_14be, label %dec_label_pc_14f6, !insn.addr !76

dec_label_pc_14f6:                                ; preds = %dec_label_pc_14be, %dec_label_pc_149c
  %storemerge2.lcssa.reload = load i64, i64* %storemerge2.lcssa.reg2mem
  ret i64 %storemerge2.lcssa.reload, !insn.addr !81

; uselistorder directives
  uselistorder i64 %storemerge24, { 1, 0, 2 }
  uselistorder i64* %storemerge25.reg2mem, { 1, 0, 2 }
  uselistorder i64 32, { 1, 2, 4, 3, 0, 5, 6 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_14be, { 1, 0 }
}

define i64 @handle_client(i32* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_14fa:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !82
  %.reg2mem2 = alloca i32, !insn.addr !82
  %.pre-phi.reg2mem = alloca i64, !insn.addr !82
  %.reg2mem = alloca i32, !insn.addr !82
  %rsi = alloca i64, align 8
  %1 = load i64, i64* %0
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !83
  %3 = trunc i64 %1 to i32
  %4 = call i32 @recv(i32 %3, i64* nonnull %stack_var_-280, i32 256, i32 0), !insn.addr !84
  %5 = icmp slt i32 %4, 1, !insn.addr !85
  br i1 %5, label %dec_label_pc_14fa.dec_label_pc_167a_crit_edge, label %dec_label_pc_155a.lr.ph, !insn.addr !85

dec_label_pc_14fa.dec_label_pc_167a_crit_edge:    ; preds = %dec_label_pc_14fa
  %.pre = ptrtoint i32* %arg1 to i64, !insn.addr !86
  store i64 %.pre, i64* %.pre-phi.reg2mem
  store i32 %3, i32* %.reg2mem2
  br label %dec_label_pc_167a

dec_label_pc_155a.lr.ph:                          ; preds = %dec_label_pc_14fa
  %6 = bitcast i64* %rsi to i32*
  %7 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !87
  %8 = add i64 %7, -272, !insn.addr !88
  %9 = add i64 %arg2, 24, !insn.addr !89
  %10 = inttoptr i64 %9 to i64*, !insn.addr !89
  %11 = bitcast i64* %stack_var_-280 to i8*
  %12 = ptrtoint i32* %arg1 to i64
  %13 = ptrtoint i64* %stack_var_-280 to i64
  store i32 %4, i32* %.reg2mem
  br label %dec_label_pc_155a

dec_label_pc_155a:                                ; preds = %dec_label_pc_155a.lr.ph, %dec_label_pc_1675
  %.reload = load i32, i32* %.reg2mem
  %14 = sext i32 %.reload to i64, !insn.addr !90
  %15 = add i64 %8, %14, !insn.addr !88
  %16 = inttoptr i64 %15 to i8*, !insn.addr !88
  store i8 0, i8* %16, align 1, !insn.addr !88
  %17 = load i64, i64* %10, align 8, !insn.addr !89
  %18 = icmp eq i64 %17, 0, !insn.addr !91
  %19 = icmp eq i1 %18, false, !insn.addr !92
  br i1 %19, label %dec_label_pc_160d, label %dec_label_pc_157e, !insn.addr !92

dec_label_pc_157e:                                ; preds = %dec_label_pc_155a
  %20 = add i32 %.reload, 1, !insn.addr !93
  %21 = call i64* @malloc(i32 %20), !insn.addr !94
  %22 = ptrtoint i64* %21 to i64, !insn.addr !94
  store i64 %22, i64* %10, align 8, !insn.addr !95
  %23 = bitcast i64* %21 to i8*, !insn.addr !96
  %24 = call i8* @strcpy(i8* %23, i8* nonnull %11), !insn.addr !96
  %25 = call i64 @broadcast(i64 %12, i64 ptrtoint ([20 x i8]* @global_var_200b to i64)), !insn.addr !97
  %26 = load i64, i64* %10, align 8, !insn.addr !98
  %27 = call i64 @broadcast(i64 %12, i64 %26), !insn.addr !99
  %28 = call i64 @broadcast(i64 %12, i64 ptrtoint (i64* @global_var_201f to i64)), !insn.addr !100
  br label %dec_label_pc_1675, !insn.addr !101

dec_label_pc_160d:                                ; preds = %dec_label_pc_155a
  %29 = call i64 @broadcast(i64 %12, i64 %17), !insn.addr !102
  %30 = call i64 @broadcast(i64 %12, i64 ptrtoint ([3 x i8]* @global_var_2021 to i64)), !insn.addr !103
  %31 = call i64 @broadcast(i64 %12, i64 %13), !insn.addr !104
  %32 = call i64 @broadcast(i64 %12, i64 ptrtoint (i64* @global_var_201f to i64)), !insn.addr !105
  br label %dec_label_pc_1675, !insn.addr !105

dec_label_pc_1675:                                ; preds = %dec_label_pc_160d, %dec_label_pc_157e
  %33 = load i32, i32* %6, align 8, !insn.addr !106
  %34 = call i32 @recv(i32 %33, i64* nonnull %stack_var_-280, i32 256, i32 0), !insn.addr !84
  %35 = icmp slt i32 %34, 1, !insn.addr !85
  store i32 %34, i32* %.reg2mem, !insn.addr !85
  store i64 %12, i64* %.pre-phi.reg2mem, !insn.addr !85
  store i32 %33, i32* %.reg2mem2, !insn.addr !85
  br i1 %35, label %dec_label_pc_167a, label %dec_label_pc_155a, !insn.addr !85

dec_label_pc_167a:                                ; preds = %dec_label_pc_1675, %dec_label_pc_14fa.dec_label_pc_167a_crit_edge
  %.reload3 = load i32, i32* %.reg2mem2, !insn.addr !107
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %36 = call i64 @remove_client(i64 %.pre-phi.reload, i64 %arg2), !insn.addr !108
  %37 = call i32 @close(i32 %.reload3), !insn.addr !109
  %38 = call i64 @__readfsqword(i64 40), !insn.addr !110
  %39 = icmp eq i64 %2, %38, !insn.addr !110
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !111
  br i1 %39, label %dec_label_pc_16be, label %dec_label_pc_16b9, !insn.addr !111

dec_label_pc_16b9:                                ; preds = %dec_label_pc_167a
  call void @__stack_chk_fail(), !insn.addr !112
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !112
  br label %dec_label_pc_16be, !insn.addr !112

dec_label_pc_16be:                                ; preds = %dec_label_pc_16b9, %dec_label_pc_167a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !113

; uselistorder directives
  uselistorder i64 %12, { 0, 4, 3, 2, 1, 6, 5, 7 }
  uselistorder i64* %stack_var_-280, { 2, 3, 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64 (i64, i64)* @broadcast, { 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i32 (i32, i64*, i32, i32)* @recv, { 1, 0, 2 }
  uselistorder i32 256, { 1, 0 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder i32* %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_155a, { 1, 0 }
}

define i64 @start_server(i64 %arg1) local_unnamed_addr {
dec_label_pc_16c0:
  %0 = alloca i64
  %.reg2mem = alloca i32, !insn.addr !114
  %1 = load i64, i64* %0
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-88 = alloca i32, align 4
  %stack_var_-52 = alloca i16, align 2
  %stack_var_-56 = alloca i32, align 4
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !115
  %3 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !116
  store i32 %3, i32* %stack_var_-56, align 4, !insn.addr !117
  %4 = icmp slt i32 %3, 0, !insn.addr !118
  %5 = icmp eq i1 %4, false, !insn.addr !119
  br i1 %5, label %dec_label_pc_1715, label %dec_label_pc_16fc, !insn.addr !119

dec_label_pc_16fc:                                ; preds = %dec_label_pc_16c0
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2024, i64 0, i64 0)), !insn.addr !120
  call void @exit(i32 1), !insn.addr !121
  unreachable, !insn.addr !121

dec_label_pc_1715:                                ; preds = %dec_label_pc_16c0
  store i16 2, i16* %stack_var_-52, align 2, !insn.addr !122
  %6 = trunc i64 %arg1 to i16, !insn.addr !123
  %7 = call i16 @htons(i16 %6), !insn.addr !124
  %8 = bitcast i16* %stack_var_-52 to %sockaddr*, !insn.addr !125
  %9 = call i32 @bind(i32 %3, %sockaddr* nonnull %8, i32 16), !insn.addr !125
  %10 = icmp slt i32 %9, 0, !insn.addr !126
  %11 = icmp eq i1 %10, false, !insn.addr !127
  br i1 %11, label %dec_label_pc_176a, label %dec_label_pc_1751, !insn.addr !127

dec_label_pc_1751:                                ; preds = %dec_label_pc_1715
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202b, i64 0, i64 0)), !insn.addr !128
  call void @exit(i32 1), !insn.addr !129
  unreachable, !insn.addr !129

dec_label_pc_176a:                                ; preds = %dec_label_pc_1715
  %12 = call i32 @listen(i32 %3, i32 5), !insn.addr !130
  %13 = icmp slt i32 %12, 0, !insn.addr !131
  %14 = icmp eq i1 %13, false, !insn.addr !132
  br i1 %14, label %dec_label_pc_179e.preheader, label %dec_label_pc_177d, !insn.addr !132

dec_label_pc_179e.preheader:                      ; preds = %dec_label_pc_176a
  %15 = bitcast i64* %stack_var_-72 to %sockaddr*, !insn.addr !133
  store i32 %3, i32* %.reg2mem
  br label %dec_label_pc_179e

dec_label_pc_177d:                                ; preds = %dec_label_pc_176a
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !134
  call void @exit(i32 1), !insn.addr !135
  unreachable, !insn.addr !135

dec_label_pc_179e:                                ; preds = %dec_label_pc_179e.backedge, %dec_label_pc_179e.preheader
  %.reload = load i32, i32* %.reg2mem, !insn.addr !136
  store i32 16, i32* %stack_var_-88, align 4, !insn.addr !137
  %16 = call i32 @accept(i32 %.reload, %sockaddr* nonnull %15, i32* nonnull %stack_var_-88), !insn.addr !133
  %17 = icmp slt i32 %16, 0, !insn.addr !138
  %18 = icmp eq i1 %17, false, !insn.addr !139
  br i1 %18, label %dec_label_pc_17d4, label %dec_label_pc_17c3, !insn.addr !139

dec_label_pc_17c3:                                ; preds = %dec_label_pc_179e
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2037, i64 0, i64 0)), !insn.addr !140
  br label %dec_label_pc_179e.backedge, !insn.addr !141

dec_label_pc_179e.backedge:                       ; preds = %dec_label_pc_17c3, %dec_label_pc_17d4
  %.pre = load i32, i32* %stack_var_-56, align 4
  store i32 %.pre, i32* %.reg2mem
  br label %dec_label_pc_179e

dec_label_pc_17d4:                                ; preds = %dec_label_pc_179e
  %19 = load i64, i64* %stack_var_-72, align 8, !insn.addr !142
  %20 = zext i32 %16 to i64, !insn.addr !143
  %21 = call i64 @create_client(i64 %20, i64 %19, i64 %1), !insn.addr !144
  %22 = call i64 @add_client(i32* nonnull %stack_var_-56, i64 %21), !insn.addr !145
  %23 = call i64 @handle_client(i32* nonnull %stack_var_-56, i64 %21), !insn.addr !146
  br label %dec_label_pc_179e.backedge, !insn.addr !147

; uselistorder directives
  uselistorder i32* %stack_var_-56, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i32* %.reg2mem, { 2, 0, 1 }
  uselistorder i32 16, { 1, 0 }
  uselistorder void (i8*)* @perror, { 4, 3, 2, 1, 0, 5 }
  uselistorder i1 false, { 3, 4, 5, 6, 7, 8, 1, 10, 9, 0, 2, 11, 12 }
  uselistorder i32 0, { 4, 5, 6, 7, 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_179e.backedge, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1815:
  %0 = trunc i64 %argc to i32, !insn.addr !148
  %1 = icmp eq i32 %0, 2, !insn.addr !149
  br i1 %1, label %dec_label_pc_185d, label %dec_label_pc_182e, !insn.addr !150

dec_label_pc_182e:                                ; preds = %dec_label_pc_1815
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !151
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_203e, i64 0, i64 0), i8** %argv), !insn.addr !152
  call void @exit(i32 1), !insn.addr !153
  unreachable, !insn.addr !153

dec_label_pc_185d:                                ; preds = %dec_label_pc_1815
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !154
  %6 = inttoptr i64 %5 to i64*, !insn.addr !155
  %7 = load i64, i64* %6, align 8, !insn.addr !155
  %8 = inttoptr i64 %7 to i8*, !insn.addr !156
  %9 = call i32 @atoi(i8* %8), !insn.addr !156
  %10 = zext i32 %9 to i64, !insn.addr !157
  %11 = call i64 @start_server(i64 %10), !insn.addr !158
  unreachable, !insn.addr !158

; uselistorder directives
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 0, { 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 0, 18, 15, 3, 20, 19, 4, 21, 22, 16, 17, 23, 2, 1, 24 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1884:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !159

; uselistorder directives
  uselistorder i32 1, { 3, 16, 17, 18, 19, 20, 27, 26, 25, 24, 4, 2, 21, 31, 15, 29, 28, 23, 8, 7, 6, 5, 1, 10, 9, 13, 12, 11, 22, 0, 30, 14 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @send(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @accept(i32, %sockaddr*, i32*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!6 = !{i64 4420}
!7 = !{i64 4436}
!8 = !{i64 4452}
!9 = !{i64 4468}
!10 = !{i64 4484}
!11 = !{i64 4500}
!12 = !{i64 4516}
!13 = !{i64 4532}
!14 = !{i64 4548}
!15 = !{i64 4564}
!16 = !{i64 4580}
!17 = !{i64 4596}
!18 = !{i64 4612}
!19 = !{i64 4628}
!20 = !{i64 4644}
!21 = !{i64 4660}
!22 = !{i64 4676}
!23 = !{i64 4692}
!24 = !{i64 4735}
!25 = !{i64 4741}
!26 = !{i64 4792}
!27 = !{i64 4856}
!28 = !{i64 4868}
!29 = !{i64 4875}
!30 = !{i64 4878}
!31 = !{i64 4889}
!32 = !{i64 4891}
!33 = !{i64 4898}
!34 = !{i64 4903}
!35 = !{i64 4908}
!36 = !{i64 4916}
!37 = !{i64 4920}
!38 = !{i64 4932}
!39 = !{i64 4977}
!40 = !{i64 4986}
!41 = !{i64 4991}
!42 = !{i64 5003}
!43 = !{i64 5013}
!44 = !{i64 5022}
!45 = !{i64 5025}
!46 = !{i64 5027}
!47 = !{i64 5039}
!48 = !{i64 5043}
!49 = !{i64 5051}
!50 = !{i64 5063}
!51 = !{i64 5076}
!52 = !{i64 5097}
!53 = !{i64 5105}
!54 = !{i64 5117}
!55 = !{i64 5123}
!56 = !{i64 5124}
!57 = !{i64 5156}
!58 = !{i64 5267}
!59 = !{i64 5272}
!60 = !{i64 5170}
!61 = !{i64 5174}
!62 = !{i64 5176}
!63 = !{i64 5181}
!64 = !{i64 5195}
!65 = !{i64 5199}
!66 = !{i64 5213}
!67 = !{i64 5221}
!68 = !{i64 5228}
!69 = !{i64 5240}
!70 = !{i64 5245}
!71 = !{i64 5259}
!72 = !{i64 5275}
!73 = !{i64 5276}
!74 = !{i64 5300}
!75 = !{i64 5359}
!76 = !{i64 5364}
!77 = !{i64 5317}
!78 = !{i64 5329}
!79 = !{i64 5342}
!80 = !{i64 5351}
!81 = !{i64 5369}
!82 = !{i64 5370}
!83 = !{i64 5399}
!84 = !{i64 5442}
!85 = !{i64 5460}
!86 = !{i64 5762}
!87 = !{i64 5375}
!88 = !{i64 5474}
!89 = !{i64 5489}
!90 = !{i64 5472}
!91 = !{i64 5493}
!92 = !{i64 5496}
!93 = !{i64 5508}
!94 = !{i64 5516}
!95 = !{i64 5531}
!96 = !{i64 5559}
!97 = !{i64 5584}
!98 = !{i64 5596}
!99 = !{i64 5613}
!100 = !{i64 5638}
!101 = !{i64 5643}
!102 = !{i64 5669}
!103 = !{i64 5694}
!104 = !{i64 5719}
!105 = !{i64 5744}
!106 = !{i64 5421}
!107 = !{i64 5787}
!108 = !{i64 5775}
!109 = !{i64 5796}
!110 = !{i64 5806}
!111 = !{i64 5815}
!112 = !{i64 5817}
!113 = !{i64 5823}
!114 = !{i64 5824}
!115 = !{i64 5839}
!116 = !{i64 5869}
!117 = !{i64 5874}
!118 = !{i64 5880}
!119 = !{i64 5882}
!120 = !{i64 5894}
!121 = !{i64 5904}
!122 = !{i64 5909}
!123 = !{i64 5918}
!124 = !{i64 5923}
!125 = !{i64 5960}
!126 = !{i64 5965}
!127 = !{i64 5967}
!128 = !{i64 5979}
!129 = !{i64 5989}
!130 = !{i64 6004}
!131 = !{i64 6009}
!132 = !{i64 6011}
!133 = !{i64 6069}
!134 = !{i64 6023}
!135 = !{i64 6033}
!136 = !{i64 6053}
!137 = !{i64 6046}
!138 = !{i64 6077}
!139 = !{i64 6081}
!140 = !{i64 6093}
!141 = !{i64 6098}
!142 = !{i64 6100}
!143 = !{i64 6114}
!144 = !{i64 6116}
!145 = !{i64 6139}
!146 = !{i64 6158}
!147 = !{i64 6163}
!148 = !{i64 6177}
!149 = !{i64 6184}
!150 = !{i64 6188}
!151 = !{i64 6197}
!152 = !{i64 6222}
!153 = !{i64 6232}
!154 = !{i64 6241}
!155 = !{i64 6245}
!156 = !{i64 6251}
!157 = !{i64 6262}
!158 = !{i64 6264}
!159 = !{i64 6288}
