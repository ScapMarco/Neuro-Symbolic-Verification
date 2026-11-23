source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%hostent = type { i8*, i8**, i32, i32, i8** }
%sockaddr = type { i64, [14 x i8] }
%servent = type { i8*, i8**, i32, i8* }

@global_var_2008 = constant [18 x i8] c"Port Scanner v1.0\00"
@global_var_2020 = constant [47 x i8] c"Error: Could not find host information for %s\0A\00"
@global_var_2050 = constant [32 x i8] c"Error: Could not create socket\0A\00"
@global_var_2070 = constant [37 x i8] c"Error: Could not set socket timeout\0A\00"
@global_var_2095 = constant [20 x i8] c"Port\09Status\09Service\00"
@global_var_20a9 = constant [10 x i8] c"%d\09%d\09%s\0A\00"
@global_var_20b3 = constant [29 x i8] c"Enter the target host name: \00"
@global_var_20d0 = constant [3 x i8] c"%s\00"
@global_var_20d8 = constant [43 x i8] c"Enter the port range to scan (start-end): \00"
@global_var_2103 = constant [6 x i8] c"%d-%d\00"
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

define i32 @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1180(i32 %fd, i32 %level, i32 %optname, i64* %optval, i32 %optlen) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @setsockopt(i32 %fd, i32 %level, i32 %optname, i64* %optval, i32 %optlen), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1190() local_unnamed_addr {
dec_label_pc_1190:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i16 @function_11a0(i16 %hostshort) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !11
  ret i16 %0, !insn.addr !11
}

define i32 @function_11b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_11c0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_11d0(i32 %fd) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @close(i32 %fd), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %hostent* @function_11e0(i8* %name) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call %hostent* @gethostbyname(i8* %name), !insn.addr !15
  ret %hostent* %0, !insn.addr !15
}

define i32 @function_11f0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64* @function_1200(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define i64* @function_1210(i32 %size) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @malloc(i32 %size), !insn.addr !18
  ret i64* %0, !insn.addr !18
}

define i32 @function_1220(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define void @function_1230(i32 %status) local_unnamed_addr {
dec_label_pc_1230:
  call void @exit(i32 %status), !insn.addr !20
  ret void, !insn.addr !20
}

define i32 @function_1240(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 @connect(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_1250(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define %servent* @function_1260(i32 %port, i8* %proto) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call %servent* @getservbyport(i32 %port, i8* %proto), !insn.addr !23
  ret %servent* %0, !insn.addr !23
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
  %3 = call i32 @__libc_start_main(i64 5973, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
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
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1360:
  %0 = call i64 @register_tm_clones(), !insn.addr !39
  ret i64 %0, !insn.addr !39
}

define i64 @print_banner() local_unnamed_addr {
dec_label_pc_1369:
  %0 = call i32 @puts(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !40
  %1 = sext i32 %0 to i64, !insn.addr !40
  ret i64 %1, !insn.addr !41
}

define i64 @get_host_ip(i64 %arg1) local_unnamed_addr {
dec_label_pc_1383:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %1 = call %hostent* @gethostbyname(i8* %0), !insn.addr !42
  %2 = icmp eq %hostent* %1, null, !insn.addr !43
  %3 = icmp eq i1 %2, false, !insn.addr !44
  br i1 %3, label %dec_label_pc_13d6, label %dec_label_pc_13aa, !insn.addr !44

dec_label_pc_13aa:                                ; preds = %dec_label_pc_1383
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !45
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %4, i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_2020, i64 0, i64 0), i8* %0), !insn.addr !46
  call void @exit(i32 1), !insn.addr !47
  unreachable, !insn.addr !47

dec_label_pc_13d6:                                ; preds = %dec_label_pc_1383
  %6 = ptrtoint %hostent* %1 to i64, !insn.addr !42
  ret i64 %6, !insn.addr !48

; uselistorder directives
  uselistorder %hostent* %1, { 1, 0 }
}

define i64 @create_socket(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13dc:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %stack_var_-36 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %1 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !51
  %2 = icmp slt i32 %1, 0, !insn.addr !52
  %3 = icmp eq i1 %2, false, !insn.addr !53
  br i1 %3, label %dec_label_pc_1448, label %dec_label_pc_141b, !insn.addr !53

dec_label_pc_141b:                                ; preds = %dec_label_pc_13dc
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !54
  %5 = call i32 @fwrite(i64* bitcast ([32 x i8]* @global_var_2050 to i64*), i32 1, i32 31, %_IO_FILE* %4), !insn.addr !55
  call void @exit(i32 1), !insn.addr !56
  unreachable, !insn.addr !56

dec_label_pc_1448:                                ; preds = %dec_label_pc_13dc
  store i64 1, i64* %stack_var_-56, align 8, !insn.addr !57
  %6 = call i32 @setsockopt(i32 %1, i32 1, i32 20, i64* nonnull %stack_var_-56, i32 16), !insn.addr !58
  %7 = icmp slt i32 %6, 0, !insn.addr !59
  %8 = icmp eq i1 %7, false, !insn.addr !60
  br i1 %8, label %dec_label_pc_14aa, label %dec_label_pc_147d, !insn.addr !60

dec_label_pc_147d:                                ; preds = %dec_label_pc_1448
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !61
  %10 = call i32 @fwrite(i64* bitcast ([37 x i8]* @global_var_2070 to i64*), i32 1, i32 36, %_IO_FILE* %9), !insn.addr !62
  call void @exit(i32 1), !insn.addr !63
  unreachable, !insn.addr !63

dec_label_pc_14aa:                                ; preds = %dec_label_pc_1448
  %11 = call i64* @memset(i64* nonnull %stack_var_-40, i32 0, i32 16), !insn.addr !64
  store i64 2, i64* %stack_var_-40, align 8, !insn.addr !65
  %12 = trunc i64 %arg2 to i16, !insn.addr !66
  %13 = call i16 @htons(i16 %12), !insn.addr !67
  %14 = add i64 %arg1, 20, !insn.addr !68
  %15 = inttoptr i64 %14 to i32*, !insn.addr !68
  %16 = load i32, i32* %15, align 4, !insn.addr !68
  %17 = add i64 %arg1, 24, !insn.addr !69
  %18 = inttoptr i64 %17 to i64*, !insn.addr !69
  %19 = load i64, i64* %18, align 8, !insn.addr !69
  %20 = inttoptr i64 %19 to i64*, !insn.addr !70
  %21 = load i64, i64* %20, align 8, !insn.addr !70
  %22 = inttoptr i64 %21 to i64*, !insn.addr !71
  %23 = call i64* @memcpy(i64* nonnull %stack_var_-36, i64* %22, i32 %16), !insn.addr !71
  %24 = bitcast i64* %stack_var_-40 to %sockaddr*, !insn.addr !72
  %25 = call i32 @connect(i32 %1, %sockaddr* nonnull %24, i32 16), !insn.addr !72
  %26 = icmp slt i32 %25, 0, !insn.addr !73
  %27 = icmp eq i1 %26, false, !insn.addr !74
  %28 = zext i32 %1 to i64
  %storemerge = select i1 %27, i64 %28, i64 4294967295
  %29 = call i64 @__readfsqword(i64 40), !insn.addr !75
  %30 = icmp eq i64 %0, %29, !insn.addr !75
  store i64 %storemerge, i64* %rax.0.reg2mem, !insn.addr !76
  br i1 %30, label %dec_label_pc_1537, label %dec_label_pc_1532, !insn.addr !76

dec_label_pc_1532:                                ; preds = %dec_label_pc_14aa
  call void @__stack_chk_fail(), !insn.addr !77
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_1537, !insn.addr !77

dec_label_pc_1537:                                ; preds = %dec_label_pc_1532, %dec_label_pc_14aa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !78

; uselistorder directives
  uselistorder i64* %stack_var_-40, { 0, 2, 1 }
  uselistorder void (i32)* @exit, { 2, 1, 0, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder i32 0, { 2, 0, 3, 4, 1 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @scan_port(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1539:
  %storemerge.reg2mem = alloca i64, !insn.addr !79
  %0 = and i64 %arg2, 4294967295, !insn.addr !80
  %1 = call i64 @create_socket(i64 %arg1, i64 %0), !insn.addr !81
  %2 = trunc i64 %1 to i32, !insn.addr !82
  %3 = icmp eq i32 %2, -1, !insn.addr !83
  %4 = icmp eq i1 %3, false, !insn.addr !84
  br i1 %4, label %dec_label_pc_157f, label %dec_label_pc_15dc, !insn.addr !84

dec_label_pc_157f:                                ; preds = %dec_label_pc_1539
  %sext = mul i64 %arg2, 4294967296
  %5 = trunc i64 %arg2 to i16, !insn.addr !85
  %6 = call i16 @htons(i16 %5), !insn.addr !86
  %7 = zext i16 %6 to i32, !insn.addr !87
  %8 = call %servent* @getservbyport(i32 %7, i8* null), !insn.addr !88
  %9 = call i32 @close(i32 %2), !insn.addr !89
  %10 = ashr exact i64 %sext, 32, !insn.addr !90
  store i64 %10, i64* %storemerge.reg2mem, !insn.addr !91
  br label %dec_label_pc_15dc, !insn.addr !91

dec_label_pc_15dc:                                ; preds = %dec_label_pc_1539, %dec_label_pc_157f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !92

; uselistorder directives
  uselistorder i64 %arg2, { 1, 0, 2 }
  uselistorder label %dec_label_pc_15dc, { 1, 0 }
}

define i64 @scan_ports(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_15de:
  %storemerge.in15.reg2mem = alloca i64, !insn.addr !93
  %storemerge16.reg2mem = alloca i64, !insn.addr !93
  %storemerge13.in18.reg2mem = alloca i64, !insn.addr !93
  %storemerge1319.reg2mem = alloca i64, !insn.addr !93
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 32
  %sext4 = mul i64 %arg3, 4294967296
  %1 = ashr exact i64 %sext4, 32, !insn.addr !94
  %2 = sub i64 %1, %arg2, !insn.addr !95
  %3 = mul i64 %2, 4294967296, !insn.addr !96
  %sext5 = add i64 %3, 4294967296
  %4 = udiv i64 %sext5, 268435456
  %5 = trunc i64 %4 to i32, !insn.addr !97
  %6 = call i64* @malloc(i32 %5), !insn.addr !97
  %7 = ptrtoint i64* %6 to i64, !insn.addr !97
  %8 = trunc i64 %0 to i32
  %9 = trunc i64 %1 to i32, !insn.addr !98
  %10 = icmp sgt i32 %8, %9
  store i64 %0, i64* %storemerge1319.reg2mem, !insn.addr !99
  store i64 %sext, i64* %storemerge13.in18.reg2mem, !insn.addr !99
  br i1 %10, label %dec_label_pc_1653.thread, label %dec_label_pc_1618, !insn.addr !99

dec_label_pc_1653.thread:                         ; preds = %dec_label_pc_15de
  %11 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2095, i64 0, i64 0)), !insn.addr !100
  br label %dec_label_pc_16c2

dec_label_pc_1618:                                ; preds = %dec_label_pc_15de, %dec_label_pc_1618
  %storemerge13.in18.reload = load i64, i64* %storemerge13.in18.reg2mem
  %storemerge1319.reload = load i64, i64* %storemerge1319.reg2mem
  %12 = sub nsw i64 %storemerge1319.reload, %0, !insn.addr !101
  %sext11 = mul i64 %12, 4294967296
  %13 = ashr exact i64 %sext11, 28, !insn.addr !102
  %14 = add i64 %13, %7, !insn.addr !103
  %15 = and i64 %storemerge1319.reload, 4294967295, !insn.addr !104
  %16 = call i64 @scan_port(i64 %arg1, i64 %15), !insn.addr !105
  %17 = inttoptr i64 %14 to i64*, !insn.addr !106
  store i64 %16, i64* %17, align 8, !insn.addr !106
  %18 = add i64 %14, 8, !insn.addr !107
  %19 = inttoptr i64 %18 to i64*, !insn.addr !107
  store i64 %15, i64* %19, align 8, !insn.addr !107
  %sext12 = add i64 %storemerge13.in18.reload, 4294967296
  %storemerge13 = ashr exact i64 %sext12, 32
  %20 = trunc i64 %storemerge13 to i32, !insn.addr !108
  %21 = icmp sgt i32 %20, %9, !insn.addr !99
  store i64 %storemerge13, i64* %storemerge1319.reg2mem, !insn.addr !99
  store i64 %sext12, i64* %storemerge13.in18.reg2mem, !insn.addr !99
  br i1 %21, label %dec_label_pc_166a.preheader, label %dec_label_pc_1618, !insn.addr !99

dec_label_pc_166a.preheader:                      ; preds = %dec_label_pc_1618
  %22 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2095, i64 0, i64 0)), !insn.addr !100
  store i64 %0, i64* %storemerge16.reg2mem
  store i64 %sext, i64* %storemerge.in15.reg2mem
  br label %dec_label_pc_166a

dec_label_pc_166a:                                ; preds = %dec_label_pc_166a.preheader, %dec_label_pc_166a
  %storemerge.in15.reload = load i64, i64* %storemerge.in15.reg2mem
  %storemerge16.reload = load i64, i64* %storemerge16.reg2mem
  %23 = sub nsw i64 %storemerge16.reload, %0, !insn.addr !109
  %sext8 = mul i64 %23, 4294967296
  %24 = ashr exact i64 %sext8, 28, !insn.addr !110
  %25 = add i64 %24, %7, !insn.addr !111
  %26 = add i64 %25, 8, !insn.addr !112
  %27 = inttoptr i64 %26 to i64*, !insn.addr !112
  %28 = load i64, i64* %27, align 8, !insn.addr !112
  %29 = add i64 %25, 4, !insn.addr !113
  %30 = inttoptr i64 %29 to i32*, !insn.addr !113
  %31 = load i32, i32* %30, align 4, !insn.addr !113
  %32 = zext i32 %31 to i64, !insn.addr !113
  %33 = and i64 %storemerge16.reload, 4294967295, !insn.addr !114
  %34 = inttoptr i64 %28 to i8*, !insn.addr !115
  %35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_20a9, i64 0, i64 0), i64 %33, i64 %32, i8* %34), !insn.addr !115
  %sext10 = add i64 %storemerge.in15.reload, 4294967296
  %storemerge = ashr exact i64 %sext10, 32
  %36 = trunc i64 %storemerge to i32, !insn.addr !116
  %37 = icmp sgt i32 %36, %9, !insn.addr !117
  store i64 %storemerge, i64* %storemerge16.reg2mem, !insn.addr !117
  store i64 %sext10, i64* %storemerge.in15.reg2mem, !insn.addr !117
  br i1 %37, label %dec_label_pc_16c2, label %dec_label_pc_166a, !insn.addr !117

dec_label_pc_16c2:                                ; preds = %dec_label_pc_166a, %dec_label_pc_1653.thread
  call void @free(i64* %6), !insn.addr !118
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !119

; uselistorder directives
  uselistorder i64 %15, { 1, 0 }
  uselistorder i64 %14, { 1, 0 }
  uselistorder i32 %9, { 0, 2, 1 }
  uselistorder i64 %0, { 4, 0, 3, 1, 2 }
  uselistorder i64* %storemerge1319.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge13.in18.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge16.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.in15.reg2mem, { 2, 0, 1 }
  uselistorder i64 4294967295, { 2, 1, 3, 0 }
  uselistorder i64 28, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 2, 0, 1, 3 }
  uselistorder i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2095, i64 0, i64 0), { 1, 0 }
  uselistorder i64 32, { 1, 0, 2, 3, 4 }
  uselistorder i64 4294967296, { 7, 0, 6, 1, 8, 2, 3, 4, 5 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_166a, { 1, 0 }
  uselistorder label %dec_label_pc_1618, { 1, 0 }
}

define i64 @get_user_input(i64* %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_16d5:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_20b3, i64 0, i64 0)), !insn.addr !120
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20d0, i64 0, i64 0), i8** bitcast ([29 x i8]* @global_var_20b3 to i8**)), !insn.addr !121
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_20d8, i64 0, i64 0)), !insn.addr !122
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2103, i64 0, i64 0), i64* %arg2, i64* %arg3), !insn.addr !123
  %4 = sext i32 %3 to i64, !insn.addr !123
  ret i64 %4, !insn.addr !124

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1755:
  %rax.0.reg2mem = alloca i64, !insn.addr !125
  %stack_var_-32 = alloca i64, align 8
  %stack_var_-36 = alloca i32, align 4
  %stack_var_-40 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !126
  %1 = call i64 @print_banner(), !insn.addr !127
  %2 = bitcast i32* %stack_var_-36 to i64*, !insn.addr !128
  %3 = bitcast i32* %stack_var_-40 to i64*, !insn.addr !128
  %4 = call i64 @get_user_input(i64* nonnull %stack_var_-32, i64* nonnull %3, i64* nonnull %2), !insn.addr !128
  %5 = load i64, i64* %stack_var_-32, align 8, !insn.addr !129
  %6 = call i64 @get_host_ip(i64 %5), !insn.addr !130
  %7 = load i32, i32* %stack_var_-36, align 4, !insn.addr !131
  %8 = zext i32 %7 to i64, !insn.addr !131
  %9 = load i32, i32* %stack_var_-40, align 4, !insn.addr !132
  %10 = zext i32 %9 to i64, !insn.addr !133
  %11 = call i64 @scan_ports(i64 %6, i64 %10, i64 %8), !insn.addr !134
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !135
  %13 = icmp eq i64 %0, %12, !insn.addr !135
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !136
  br i1 %13, label %dec_label_pc_17ce, label %dec_label_pc_17c9, !insn.addr !136

dec_label_pc_17c9:                                ; preds = %dec_label_pc_1755
  call void @__stack_chk_fail(), !insn.addr !137
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !137
  br label %dec_label_pc_17ce, !insn.addr !137

dec_label_pc_17ce:                                ; preds = %dec_label_pc_17c9, %dec_label_pc_1755
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !138

; uselistorder directives
  uselistorder i64* %stack_var_-32, { 1, 0 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 3, 1, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 2, 1, 20 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_17d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !139

; uselistorder directives
  uselistorder i32 1, { 1, 17, 18, 19, 2, 6, 5, 4, 3, 7, 10, 11, 12, 13, 14, 15, 22, 21, 20, 8, 16, 0, 23, 9 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @setsockopt(i32, i32, i32, i64*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare %hostent* @gethostbyname(i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @connect(i32, %sockaddr*, i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare %servent* @getservbyport(i32, i8*) local_unnamed_addr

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
!40 = !{i64 4987}
!41 = !{i64 4994}
!42 = !{i64 5018}
!43 = !{i64 5027}
!44 = !{i64 5032}
!45 = !{i64 5034}
!46 = !{i64 5063}
!47 = !{i64 5073}
!48 = !{i64 5083}
!49 = !{i64 5084}
!50 = !{i64 5103}
!51 = !{i64 5133}
!52 = !{i64 5141}
!53 = !{i64 5145}
!54 = !{i64 5147}
!55 = !{i64 5177}
!56 = !{i64 5187}
!57 = !{i64 5192}
!58 = !{i64 5236}
!59 = !{i64 5241}
!60 = !{i64 5243}
!61 = !{i64 5245}
!62 = !{i64 5275}
!63 = !{i64 5285}
!64 = !{i64 5307}
!65 = !{i64 5312}
!66 = !{i64 5321}
!67 = !{i64 5326}
!68 = !{i64 5339}
!69 = !{i64 5349}
!70 = !{i64 5353}
!71 = !{i64 5370}
!72 = !{i64 5392}
!73 = !{i64 5397}
!74 = !{i64 5399}
!75 = !{i64 5415}
!76 = !{i64 5424}
!77 = !{i64 5426}
!78 = !{i64 5432}
!79 = !{i64 5433}
!80 = !{i64 5459}
!81 = !{i64 5464}
!82 = !{i64 5469}
!83 = !{i64 5472}
!84 = !{i64 5476}
!85 = !{i64 5506}
!86 = !{i64 5511}
!87 = !{i64 5524}
!88 = !{i64 5526}
!89 = !{i64 5570}
!90 = !{i64 5578}
!91 = !{i64 5592}
!92 = !{i64 5597}
!93 = !{i64 5598}
!94 = !{i64 5618}
!95 = !{i64 5624}
!96 = !{i64 5627}
!97 = !{i64 5639}
!98 = !{i64 5710}
!99 = !{i64 5713}
!100 = !{i64 5725}
!101 = !{i64 5659}
!102 = !{i64 5664}
!103 = !{i64 5675}
!104 = !{i64 5679}
!105 = !{i64 5691}
!106 = !{i64 5696}
!107 = !{i64 5699}
!108 = !{i64 5707}
!109 = !{i64 5741}
!110 = !{i64 5746}
!111 = !{i64 5757}
!112 = !{i64 5760}
!113 = !{i64 5786}
!114 = !{i64 5792}
!115 = !{i64 5809}
!116 = !{i64 5818}
!117 = !{i64 5824}
!118 = !{i64 5833}
!119 = !{i64 5844}
!120 = !{i64 5884}
!121 = !{i64 5914}
!122 = !{i64 5934}
!123 = !{i64 5965}
!124 = !{i64 5972}
!125 = !{i64 5973}
!126 = !{i64 5985}
!127 = !{i64 6005}
!128 = !{i64 6028}
!129 = !{i64 6033}
!130 = !{i64 6040}
!131 = !{i64 6049}
!132 = !{i64 6052}
!133 = !{i64 6059}
!134 = !{i64 6064}
!135 = !{i64 6078}
!136 = !{i64 6087}
!137 = !{i64 6089}
!138 = !{i64 6095}
!139 = !{i64 6108}
