source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%sockaddr = type { i64, [14 x i8] }
%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [6 x i8] c".html\00"
@global_var_200a = constant [10 x i8] c"text/html\00"
@global_var_2014 = constant [5 x i8] c".css\00"
@global_var_2019 = constant [9 x i8] c"text/css\00"
@global_var_2022 = constant [4 x i8] c".js\00"
@global_var_2026 = constant [16 x i8] c"text/javascript\00"
@global_var_2036 = constant [5 x i8] c".png\00"
@global_var_203b = constant [10 x i8] c"image/png\00"
@global_var_2045 = constant [5 x i8] c".jpg\00"
@global_var_204a = constant [11 x i8] c"image/jpeg\00"
@global_var_2055 = constant [5 x i8] c".svg\00"
@global_var_205a = constant [14 x i8] c"image/svg+xml\00"
@global_var_2068 = constant [11 x i8] c"text/plain\00"
@global_var_430 = local_unnamed_addr global i64 0
@global_var_2073 = constant [3 x i8] c"OK\00"
@global_var_2076 = constant [10 x i8] c"Not Found\00"
@global_var_2080 = constant [17 x i8] c"HTTP/1.1 %d %s\0D\0A\00"
@global_var_2091 = constant [19 x i8] c"Content-Type: %s\0D\0A\00"
@global_var_20a4 = constant [22 x i8] c"Content-Length: %zu\0D\0A\00"
@global_var_20ba = constant [3 x i8] c"\0D\0A\00"
@global_var_4d0 = local_unnamed_addr global i64 0
@global_var_20bd = constant [5 x i8] c"recv\00"
@global_var_20c4 = constant [7 x i8] c"socket\00"
@global_var_20cb = constant [5 x i8] c"bind\00"
@global_var_20d0 = constant [7 x i8] c"listen\00"
@global_var_20d7 = constant [7 x i8] c"accept\00"
@0 = external global i32
@global_var_400 = global i32 0
@1 = internal constant [2 x i8] c" \00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_20c2 = constant [2 x i8] c" \00"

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

define void @function_1180(i64* %d) local_unnamed_addr {
dec_label_pc_1180:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1190(i64* %ptr) local_unnamed_addr {
dec_label_pc_1190:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_11a0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @recv(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_11b0(i8* %s) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_11c0() local_unnamed_addr {
dec_label_pc_11c0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i16 @function_11d0(i16 %hostshort) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i16 @htons(i16 %hostshort), !insn.addr !11
  ret i16 %0, !insn.addr !11
}

define i32 @function_11e0(i32 %fd, i64* %buf, i32 %n, i32 %flags) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @send(i32 %fd, i64* %buf, i32 %n, i32 %flags), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_11f0(i32 %fd) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @close(i32 %fd), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1200(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1210(i32 %size) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1220(i32 %fd, i32 %n) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @listen(i32 %fd, i32 %n), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_1230(i32 %fd, %sockaddr* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @bind(i32 %fd, %sockaddr* %addr, i32 %len), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1240(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define void @function_1250(i8* %s) local_unnamed_addr {
dec_label_pc_1250:
  call void @perror(i8* %s), !insn.addr !19
  ret void, !insn.addr !19
}

define i8* @function_1260(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !20
  ret i8* %0, !insn.addr !20
}

define i32 @function_1270(i32 %fd, %sockaddr* %addr, i32* %addr_len) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 @accept(i32 %fd, %sockaddr* %addr, i32* %addr_len), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i32 @function_1280(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define void @function_1290(i32 %status) local_unnamed_addr {
dec_label_pc_1290:
  call void @exit(i32 %status), !insn.addr !23
  ret void, !insn.addr !23
}

define i32 @function_12a0(i32 %fd, %stat* %buf) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @fstat(i32 %fd, %stat* %buf), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i32 @function_12b0() local_unnamed_addr {
dec_label_pc_12b0:
  %0 = call i32 @fork(), !insn.addr !25
  ret i32 %0, !insn.addr !25
}

define i8* @function_12c0(i8* %haystack, i8* %needle) local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i8* @strstr(i8* %haystack, i8* %needle), !insn.addr !26
  ret i8* %0, !insn.addr !26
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
  %3 = call i32 @__libc_start_main(i64 6205, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !28
  %4 = call i64 @__asm_hlt(), !insn.addr !29
  unreachable, !insn.addr !29
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1310:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !30
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1340:
  ret i64 0, !insn.addr !31
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1380:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !32
  %3 = icmp eq i8 %2, 0, !insn.addr !32
  %4 = icmp eq i1 %3, false, !insn.addr !33
  br i1 %4, label %dec_label_pc_13b8, label %dec_label_pc_138d, !insn.addr !33

dec_label_pc_138d:                                ; preds = %dec_label_pc_1380
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !34
  %6 = icmp eq i64 %5, 0, !insn.addr !34
  br i1 %6, label %dec_label_pc_13a7, label %dec_label_pc_139b, !insn.addr !35

dec_label_pc_139b:                                ; preds = %dec_label_pc_138d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !36
  %8 = inttoptr i64 %7 to i64*, !insn.addr !37
  call void @__cxa_finalize(i64* %8), !insn.addr !37
  br label %dec_label_pc_13a7, !insn.addr !37

dec_label_pc_13a7:                                ; preds = %dec_label_pc_139b, %dec_label_pc_138d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !38
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !39
  ret i64 %9, !insn.addr !40

dec_label_pc_13b8:                                ; preds = %dec_label_pc_1380
  ret i64 %1, !insn.addr !41
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !42
  ret i64 %0, !insn.addr !42
}

define i64 @get_content_type(i64 %arg1) local_unnamed_addr {
dec_label_pc_13c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %1 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !44
  %2 = icmp eq i8* %1, null, !insn.addr !45
  store i64 ptrtoint ([10 x i8]* @global_var_200a to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %2, label %dec_label_pc_1400, label %dec_label_pc_14be, !insn.addr !46

dec_label_pc_1400:                                ; preds = %dec_label_pc_13c9
  %3 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2014, i64 0, i64 0)), !insn.addr !47
  %4 = icmp eq i8* %3, null, !insn.addr !48
  store i64 ptrtoint ([9 x i8]* @global_var_2019 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %4, label %dec_label_pc_1427, label %dec_label_pc_14be, !insn.addr !49

dec_label_pc_1427:                                ; preds = %dec_label_pc_1400
  %5 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2022, i64 0, i64 0)), !insn.addr !50
  %6 = icmp eq i8* %5, null, !insn.addr !51
  store i64 ptrtoint ([16 x i8]* @global_var_2026 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %6, label %dec_label_pc_144b, label %dec_label_pc_14be, !insn.addr !52

dec_label_pc_144b:                                ; preds = %dec_label_pc_1427
  %7 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2036, i64 0, i64 0)), !insn.addr !53
  %8 = icmp eq i8* %7, null, !insn.addr !54
  store i64 ptrtoint ([10 x i8]* @global_var_203b to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %8, label %dec_label_pc_146f, label %dec_label_pc_14be, !insn.addr !55

dec_label_pc_146f:                                ; preds = %dec_label_pc_144b
  %9 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2045, i64 0, i64 0)), !insn.addr !56
  %10 = icmp eq i8* %9, null, !insn.addr !57
  store i64 ptrtoint ([11 x i8]* @global_var_204a to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %10, label %dec_label_pc_1493, label %dec_label_pc_14be, !insn.addr !58

dec_label_pc_1493:                                ; preds = %dec_label_pc_146f
  %11 = call i8* @strstr(i8* %0, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2055, i64 0, i64 0)), !insn.addr !59
  %12 = icmp eq i8* %11, null, !insn.addr !60
  %. = select i1 %12, i64 ptrtoint ([11 x i8]* @global_var_2068 to i64), i64 ptrtoint ([14 x i8]* @global_var_205a to i64)
  store i64 %., i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_14be, !insn.addr !61

dec_label_pc_14be:                                ; preds = %dec_label_pc_1493, %dec_label_pc_146f, %dec_label_pc_144b, %dec_label_pc_1427, %dec_label_pc_1400, %dec_label_pc_13c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i8* (i8*, i8*)* @strstr, { 1, 0, 5, 4, 3, 2, 6 }
}

define i64 @send_response(i64 %arg1, i64 %arg2, i64 %arg3, i8* %arg4) local_unnamed_addr {
dec_label_pc_14c0:
  %rax.0.reg2mem = alloca i64, !insn.addr !63
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg2 to i32, !insn.addr !64
  %1 = and i64 %arg2, 4294967295
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !65
  %3 = icmp eq i32 %0, 200, !insn.addr !66
  %4 = icmp eq i1 %3, false, !insn.addr !67
  %5 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !68
  %6 = select i1 %4, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2076, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2073, i64 0, i64 0), !insn.addr !68
  %7 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %5, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2080, i64 0, i64 0), i64 %1, i8* %6), !insn.addr !68
  %8 = call i32 @strlen(i8* nonnull %5), !insn.addr !69
  %9 = trunc i64 %arg1 to i32, !insn.addr !70
  %10 = call i32 @send(i32 %9, i64* nonnull %stack_var_-1048, i32 %8, i32 0), !insn.addr !71
  %11 = inttoptr i64 %arg3 to i8*, !insn.addr !72
  %12 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %5, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2091, i64 0, i64 0), i8* %11), !insn.addr !72
  %13 = call i32 @strlen(i8* nonnull %5), !insn.addr !73
  %14 = call i32 @send(i32 %9, i64* nonnull %stack_var_-1048, i32 %13, i32 0), !insn.addr !74
  %15 = call i32 @strlen(i8* %arg4), !insn.addr !75
  %16 = sext i32 %15 to i64, !insn.addr !75
  %17 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %5, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_20a4, i64 0, i64 0), i64 %16), !insn.addr !76
  %18 = call i32 @strlen(i8* nonnull %5), !insn.addr !77
  %19 = call i32 @send(i32 %9, i64* nonnull %stack_var_-1048, i32 %18, i32 0), !insn.addr !78
  %20 = call i32 @send(i32 %9, i64* bitcast ([3 x i8]* @global_var_20ba to i64*), i32 2, i32 0), !insn.addr !79
  %21 = call i32 @strlen(i8* %arg4), !insn.addr !80
  %22 = bitcast i8* %arg4 to i64*
  %23 = call i32 @send(i32 %9, i64* %22, i32 %21, i32 0), !insn.addr !81
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !82
  %25 = icmp eq i64 %2, %24, !insn.addr !82
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !83
  br i1 %25, label %dec_label_pc_166c, label %dec_label_pc_1667, !insn.addr !83

dec_label_pc_1667:                                ; preds = %dec_label_pc_14c0
  call void @__stack_chk_fail(), !insn.addr !84
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_166c, !insn.addr !84

dec_label_pc_166c:                                ; preds = %dec_label_pc_1667, %dec_label_pc_14c0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !85

; uselistorder directives
  uselistorder i32 %9, { 0, 2, 1, 3, 4 }
  uselistorder i32 (i32, i64*, i32, i32)* @send, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 (i8*)* @strlen, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 (i8*, i8*, ...)* @sprintf, { 1, 0, 2, 3 }
  uselistorder i8* %arg4, { 1, 0, 2 }
}

define i64 @handle_client(i64 %arg1) local_unnamed_addr {
dec_label_pc_166e:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !86
  %1 = load i32, i32* %0
  %stack_var_-1192 = alloca i64, align 8
  %stack_var_-1048 = alloca i64, align 8
  %2 = trunc i64 %arg1 to i32, !insn.addr !87
  %sext = mul i64 %arg1, 4294967296
  %3 = ashr exact i64 %sext, 32, !insn.addr !87
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !88
  %5 = call i32 @recv(i32 %2, i64* nonnull %stack_var_-1048, i32 ptrtoint (i32* @global_var_400 to i32), i32 0), !insn.addr !89
  %6 = icmp slt i32 %5, 0, !insn.addr !90
  %7 = icmp eq i1 %6, false, !insn.addr !91
  br i1 %7, label %dec_label_pc_16d6, label %dec_label_pc_16b5, !insn.addr !91

dec_label_pc_16b5:                                ; preds = %dec_label_pc_166e
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_20bd, i64 0, i64 0)), !insn.addr !92
  %8 = trunc i64 %3 to i32, !insn.addr !93
  %9 = call i32 @close(i32 %8), !insn.addr !94
  br label %dec_label_pc_1827, !insn.addr !95

dec_label_pc_16d6:                                ; preds = %dec_label_pc_166e
  %10 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !96
  %11 = call i8* @strtok(i8* nonnull %10, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_20c2, i64 0, i64 0)), !insn.addr !96
  %12 = icmp eq i8* %11, null, !insn.addr !97
  %13 = icmp eq i1 %12, false, !insn.addr !98
  br i1 %13, label %dec_label_pc_1712, label %dec_label_pc_1700, !insn.addr !98

dec_label_pc_1700:                                ; preds = %dec_label_pc_16d6
  %14 = trunc i64 %3 to i32, !insn.addr !99
  %15 = call i32 @close(i32 %14), !insn.addr !100
  br label %dec_label_pc_1827, !insn.addr !101

dec_label_pc_1712:                                ; preds = %dec_label_pc_16d6
  %16 = ptrtoint i8* %11 to i64, !insn.addr !102
  %17 = call i64 @get_content_type(i64 %16), !insn.addr !103
  %18 = call i32 (i8*, i32, ...) @open(i8* %11, i32 0), !insn.addr !104
  %19 = icmp eq i32 %18, -1, !insn.addr !105
  %20 = icmp eq i1 %19, false, !insn.addr !106
  br i1 %20, label %dec_label_pc_1775, label %dec_label_pc_1750, !insn.addr !106

dec_label_pc_1750:                                ; preds = %dec_label_pc_1712
  %21 = and i64 %3, 4294967295, !insn.addr !107
  %22 = call i64 @send_response(i64 %21, i64 404, i64 %17, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2076, i64 0, i64 0)), !insn.addr !108
  br label %dec_label_pc_181a, !insn.addr !109

dec_label_pc_1775:                                ; preds = %dec_label_pc_1712
  %23 = bitcast i64* %stack_var_-1192 to %stat*, !insn.addr !110
  %24 = call i32 @fstat(i32 %18, %stat* nonnull %23), !insn.addr !110
  %25 = add i32 %1, 1, !insn.addr !111
  %26 = call i64* @malloc(i32 %25), !insn.addr !112
  %27 = ptrtoint i64* %26 to i64, !insn.addr !112
  %28 = call i32 @read(i32 %18, i64* %26, i32 %1), !insn.addr !113
  %29 = sext i32 %1 to i64, !insn.addr !114
  %30 = add i64 %27, %29, !insn.addr !115
  %31 = inttoptr i64 %30 to i8*, !insn.addr !116
  store i8 0, i8* %31, align 1, !insn.addr !116
  %32 = and i64 %3, 4294967295, !insn.addr !117
  %33 = bitcast i64* %26 to i8*, !insn.addr !118
  %34 = call i64 @send_response(i64 %32, i64 200, i64 %17, i8* %33), !insn.addr !118
  call void @free(i64* %26), !insn.addr !119
  %35 = call i32 @close(i32 %18), !insn.addr !120
  br label %dec_label_pc_181a, !insn.addr !120

dec_label_pc_181a:                                ; preds = %dec_label_pc_1775, %dec_label_pc_1750
  %36 = trunc i64 %3 to i32, !insn.addr !121
  %37 = call i32 @close(i32 %36), !insn.addr !122
  br label %dec_label_pc_1827, !insn.addr !122

dec_label_pc_1827:                                ; preds = %dec_label_pc_181a, %dec_label_pc_1700, %dec_label_pc_16b5
  %38 = call i64 @__readfsqword(i64 40), !insn.addr !123
  %39 = icmp eq i64 %4, %38, !insn.addr !123
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !124
  br i1 %39, label %dec_label_pc_183b, label %dec_label_pc_1836, !insn.addr !124

dec_label_pc_1836:                                ; preds = %dec_label_pc_1827
  call void @__stack_chk_fail(), !insn.addr !125
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !125
  br label %dec_label_pc_183b, !insn.addr !125

dec_label_pc_183b:                                ; preds = %dec_label_pc_1836, %dec_label_pc_1827
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !126

; uselistorder directives
  uselistorder i64 %17, { 1, 0 }
  uselistorder i8* %11, { 1, 0, 2 }
  uselistorder i64 %3, { 3, 4, 2, 1, 0 }
  uselistorder i64 (i64, i64, i64, i8*)* @send_response, { 1, 0 }
  uselistorder i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2076, i64 0, i64 0), { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_183d:
  %rax.1.reg2mem = alloca i64, !insn.addr !127
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-68 = alloca i32, align 4
  %stack_var_-56 = alloca i16, align 2
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !128
  %1 = call i32 @socket(i32 2, i32 1, i32 0), !insn.addr !129
  %2 = icmp slt i32 %1, 0, !insn.addr !130
  %3 = icmp eq i1 %2, false, !insn.addr !131
  br i1 %3, label %dec_label_pc_188e, label %dec_label_pc_1875, !insn.addr !131

dec_label_pc_1875:                                ; preds = %dec_label_pc_183d
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_20c4, i64 0, i64 0)), !insn.addr !132
  br label %dec_label_pc_196e, !insn.addr !133

dec_label_pc_188e:                                ; preds = %dec_label_pc_183d
  store i16 2, i16* %stack_var_-56, align 2, !insn.addr !134
  %4 = call i16 @htons(i16 8080), !insn.addr !135
  %5 = bitcast i16* %stack_var_-56 to %sockaddr*, !insn.addr !136
  %6 = call i32 @bind(i32 %1, %sockaddr* nonnull %5, i32 16), !insn.addr !136
  %7 = icmp slt i32 %6, 0, !insn.addr !137
  %8 = icmp eq i1 %7, false, !insn.addr !138
  br i1 %8, label %dec_label_pc_18dc, label %dec_label_pc_18c3, !insn.addr !138

dec_label_pc_18c3:                                ; preds = %dec_label_pc_188e
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_20cb, i64 0, i64 0)), !insn.addr !139
  br label %dec_label_pc_196e, !insn.addr !140

dec_label_pc_18dc:                                ; preds = %dec_label_pc_188e
  %9 = call i32 @listen(i32 %1, i32 5), !insn.addr !141
  %10 = icmp slt i32 %9, 0, !insn.addr !142
  %11 = icmp eq i1 %10, false, !insn.addr !143
  br i1 %11, label %dec_label_pc_1905.preheader, label %dec_label_pc_18ef, !insn.addr !143

dec_label_pc_1905.preheader:                      ; preds = %dec_label_pc_18dc
  %12 = bitcast i64* %stack_var_-40 to %sockaddr*, !insn.addr !144
  br label %dec_label_pc_1905

dec_label_pc_18ef:                                ; preds = %dec_label_pc_18dc
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_20d0, i64 0, i64 0)), !insn.addr !145
  br label %dec_label_pc_196e, !insn.addr !146

dec_label_pc_1905:                                ; preds = %dec_label_pc_1905.preheader, %dec_label_pc_196c
  store i32 16, i32* %stack_var_-68, align 4, !insn.addr !147
  %13 = call i32 @accept(i32 %1, %sockaddr* nonnull %12, i32* nonnull %stack_var_-68), !insn.addr !144
  %14 = icmp slt i32 %13, 0, !insn.addr !148
  %15 = icmp eq i1 %14, false, !insn.addr !149
  br i1 %15, label %dec_label_pc_193b, label %dec_label_pc_192a, !insn.addr !149

dec_label_pc_192a:                                ; preds = %dec_label_pc_1905
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_20d7, i64 0, i64 0)), !insn.addr !150
  br label %dec_label_pc_196c, !insn.addr !151

dec_label_pc_193b:                                ; preds = %dec_label_pc_1905
  %16 = call i32 @fork(), !insn.addr !152
  %17 = icmp eq i32 %16, 0, !insn.addr !153
  %18 = icmp eq i1 %17, false, !insn.addr !154
  br i1 %18, label %dec_label_pc_1962, label %dec_label_pc_1944, !insn.addr !154

dec_label_pc_1944:                                ; preds = %dec_label_pc_193b
  %19 = call i32 @close(i32 %1), !insn.addr !155
  %20 = zext i32 %13 to i64, !insn.addr !156
  %21 = call i64 @handle_client(i64 %20), !insn.addr !157
  call void @exit(i32 0), !insn.addr !158
  unreachable, !insn.addr !158

dec_label_pc_1962:                                ; preds = %dec_label_pc_193b
  %22 = call i32 @close(i32 %13), !insn.addr !159
  br label %dec_label_pc_196c, !insn.addr !159

dec_label_pc_196c:                                ; preds = %dec_label_pc_1962, %dec_label_pc_192a
  br label %dec_label_pc_1905, !insn.addr !160

dec_label_pc_196e:                                ; preds = %dec_label_pc_18ef, %dec_label_pc_18c3, %dec_label_pc_1875
  %23 = call i64 @__readfsqword(i64 40), !insn.addr !161
  %24 = icmp eq i64 %0, %23, !insn.addr !161
  store i64 4294967295, i64* %rax.1.reg2mem, !insn.addr !162
  br i1 %24, label %dec_label_pc_1982, label %dec_label_pc_197d, !insn.addr !162

dec_label_pc_197d:                                ; preds = %dec_label_pc_196e
  call void @__stack_chk_fail(), !insn.addr !163
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !163
  br label %dec_label_pc_1982, !insn.addr !163

dec_label_pc_1982:                                ; preds = %dec_label_pc_197d, %dec_label_pc_196e
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !164

; uselistorder directives
  uselistorder i32 %13, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2, 3 }
  uselistorder i64 4294967295, { 0, 2, 3, 1 }
  uselistorder i32 (i32)* @close, { 4, 5, 3, 2, 1, 0, 6 }
  uselistorder i32 16, { 1, 0 }
  uselistorder void (i8*)* @perror, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 0, { 10, 11, 12, 13, 14, 15, 16, 17, 0, 3, 4, 20, 21, 1, 22, 23, 24, 25, 26, 27, 6, 7, 18, 19, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 43, 5, 2, 44, 8, 9, 40, 41, 42 }
  uselistorder i32 0, { 0, 11, 12, 13, 14, 15, 1, 3, 2, 4, 5, 6, 7, 8, 9, 10 }
  uselistorder label %dec_label_pc_1905, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1984:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !165

; uselistorder directives
  uselistorder i32 1, { 1, 8, 12, 11, 10, 3, 9, 14, 13, 4, 2, 15, 5, 6, 0, 16, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @recv(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i16 @htons(i16) local_unnamed_addr

declare i32 @send(i32, i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @listen(i32, i32) local_unnamed_addr

declare i32 @bind(i32, %sockaddr*, i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i32 @accept(i32, %sockaddr*, i32*) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fstat(i32, %stat*) local_unnamed_addr

declare i32 @fork() local_unnamed_addr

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
!44 = !{i64 5098}
!45 = !{i64 5103}
!46 = !{i64 5106}
!47 = !{i64 5137}
!48 = !{i64 5142}
!49 = !{i64 5145}
!50 = !{i64 5176}
!51 = !{i64 5181}
!52 = !{i64 5184}
!53 = !{i64 5212}
!54 = !{i64 5217}
!55 = !{i64 5220}
!56 = !{i64 5248}
!57 = !{i64 5253}
!58 = !{i64 5256}
!59 = !{i64 5284}
!60 = !{i64 5289}
!61 = !{i64 5303}
!62 = !{i64 5311}
!63 = !{i64 5312}
!64 = !{i64 5333}
!65 = !{i64 5353}
!66 = !{i64 5368}
!67 = !{i64 5378}
!68 = !{i64 5427}
!69 = !{i64 5442}
!70 = !{i64 5457}
!71 = !{i64 5470}
!72 = !{i64 5507}
!73 = !{i64 5522}
!74 = !{i64 5550}
!75 = !{i64 5565}
!76 = !{i64 5598}
!77 = !{i64 5613}
!78 = !{i64 5641}
!79 = !{i64 5671}
!80 = !{i64 5686}
!81 = !{i64 5714}
!82 = !{i64 5724}
!83 = !{i64 5733}
!84 = !{i64 5735}
!85 = !{i64 5741}
!86 = !{i64 5742}
!87 = !{i64 5757}
!88 = !{i64 5763}
!89 = !{i64 5803}
!90 = !{i64 5808}
!91 = !{i64 5811}
!92 = !{i64 5823}
!93 = !{i64 5828}
!94 = !{i64 5836}
!95 = !{i64 5841}
!96 = !{i64 5866}
!97 = !{i64 5878}
!98 = !{i64 5886}
!99 = !{i64 5888}
!100 = !{i64 5896}
!101 = !{i64 5901}
!102 = !{i64 5906}
!103 = !{i64 5916}
!104 = !{i64 5948}
!105 = !{i64 5959}
!106 = !{i64 5966}
!107 = !{i64 5993}
!108 = !{i64 5995}
!109 = !{i64 6000}
!110 = !{i64 6023}
!111 = !{i64 6035}
!112 = !{i64 6042}
!113 = !{i64 6082}
!114 = !{i64 6087}
!115 = !{i64 6104}
!116 = !{i64 6107}
!117 = !{i64 6135}
!118 = !{i64 6137}
!119 = !{i64 6152}
!120 = !{i64 6165}
!121 = !{i64 6170}
!122 = !{i64 6178}
!123 = !{i64 6187}
!124 = !{i64 6196}
!125 = !{i64 6198}
!126 = !{i64 6204}
!127 = !{i64 6205}
!128 = !{i64 6217}
!129 = !{i64 6247}
!130 = !{i64 6255}
!131 = !{i64 6259}
!132 = !{i64 6271}
!133 = !{i64 6281}
!134 = !{i64 6286}
!135 = !{i64 6304}
!136 = !{i64 6330}
!137 = !{i64 6335}
!138 = !{i64 6337}
!139 = !{i64 6349}
!140 = !{i64 6359}
!141 = !{i64 6374}
!142 = !{i64 6379}
!143 = !{i64 6381}
!144 = !{i64 6428}
!145 = !{i64 6393}
!146 = !{i64 6403}
!147 = !{i64 6405}
!148 = !{i64 6436}
!149 = !{i64 6440}
!150 = !{i64 6452}
!151 = !{i64 6457}
!152 = !{i64 6459}
!153 = !{i64 6464}
!154 = !{i64 6466}
!155 = !{i64 6473}
!156 = !{i64 6481}
!157 = !{i64 6483}
!158 = !{i64 6493}
!159 = !{i64 6503}
!160 = !{i64 6508}
!161 = !{i64 6514}
!162 = !{i64 6523}
!163 = !{i64 6525}
!164 = !{i64 6531}
!165 = !{i64 6544}
