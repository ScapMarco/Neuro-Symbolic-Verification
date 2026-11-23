source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_200a = constant [30 x i8] c"Error opening dictionary file\00"
@global_var_6060 = global i64 0
@global_var_4040 = global i64 0
@global_var_2028 = constant [20 x i8] c"Spelling error: %s\0A\00"
@global_var_203c = constant [25 x i8] c"Error opening input file\00"
@global_var_60a0 = global i64 0
@global_var_2055 = constant [3 x i8] c"%s\00"
@global_var_2058 = constant [42 x i8] c"Usage: %s <dictionary_file> <input_file>\0A\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_6040 = local_unnamed_addr global i32 0
@global_var_6041 = global i32 0
@global_var_2008 = constant [2 x i8] c"r\00"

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

define i32 @function_1160(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1180() local_unnamed_addr {
dec_label_pc_1180:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_11a0(i64* %mutex) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @pthread_mutex_destroy(i64* %mutex), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i8* @function_11b0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i32 @function_11c0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11d0(i32 %c) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @tolower(i32 %c), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11e0(i64* %mutex) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @pthread_mutex_unlock(i64* %mutex), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11f0(i32 %size) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_1200(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @pthread_create(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define %_IO_FILE* @function_1210(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define void @function_1220(i8* %s) local_unnamed_addr {
dec_label_pc_1220:
  call void @perror(i8* %s), !insn.addr !19
  ret void, !insn.addr !19
}

define void @function_1230(i32 %status) local_unnamed_addr {
dec_label_pc_1230:
  call void @exit(i32 %status), !insn.addr !20
  ret void, !insn.addr !20
}

define i32 @function_1240(i32 %th, i64** %thread_return) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 @pthread_join(i32 %th, i64** %thread_return), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i8* @function_1250(i8* %s) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i8* @strdup(i8* %s), !insn.addr !22
  ret i8* %0, !insn.addr !22
}

define i32 @function_1260(i64* %mutex, i64* %mutexattr) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @pthread_mutex_init(i64* %mutex, i64* %mutexattr), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i32 @function_1270(i64* %mutex) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 @pthread_mutex_lock(i64* %mutex), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1280:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !25
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !25
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !25
  %3 = call i32 @__libc_start_main(i64 5698, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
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
  uselistorder i8* @global_var_4020, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1360:
  %0 = call i64 @register_tm_clones(), !insn.addr !39
  ret i64 %0, !insn.addr !39
}

define i64 @load_dictionary(i64 %arg1) local_unnamed_addr {
dec_label_pc_1369:
  %0 = call i64* @malloc(i32 256), !insn.addr !40
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !41
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !41
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !42
  %4 = icmp eq i1 %3, false, !insn.addr !43
  br i1 %4, label %dec_label_pc_13c2, label %dec_label_pc_13a9, !insn.addr !43

dec_label_pc_13a9:                                ; preds = %dec_label_pc_1369
  call void @perror(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !44
  call void @exit(i32 1), !insn.addr !45
  unreachable, !insn.addr !45

dec_label_pc_13c2:                                ; preds = %dec_label_pc_1369
  %5 = bitcast i64* %0 to i8*
  %6 = call i32 @pthread_mutex_lock(i64* nonnull @global_var_6060), !insn.addr !46
  %7 = call i8* @fgets(i8* %5, i32 256, %_IO_FILE* %2), !insn.addr !47
  %8 = icmp eq i8* %7, null, !insn.addr !48
  %9 = icmp eq i1 %8, false, !insn.addr !49
  br i1 %9, label %dec_label_pc_13d3.lr.ph, label %dec_label_pc_143b, !insn.addr !49

dec_label_pc_13d3.lr.ph:                          ; preds = %dec_label_pc_13c2
  %10 = ptrtoint i64* %0 to i64
  %11 = add i64 %10, -1
  br label %dec_label_pc_13d3

dec_label_pc_13d3:                                ; preds = %dec_label_pc_13d3.lr.ph, %dec_label_pc_13d3
  %12 = call i32 @strlen(i8* %5), !insn.addr !50
  %13 = sext i32 %12 to i64, !insn.addr !50
  %14 = add i64 %11, %13, !insn.addr !51
  %15 = inttoptr i64 %14 to i8*, !insn.addr !52
  store i8 0, i8* %15, align 1, !insn.addr !52
  %16 = load i32, i32* @global_var_6040, align 4, !insn.addr !53
  store i32 ptrtoint (i32* @global_var_6041 to i32), i32* @global_var_6040, align 4, !insn.addr !54
  %17 = call i8* @strdup(i8* %5), !insn.addr !55
  %18 = ptrtoint i8* %17 to i64, !insn.addr !55
  %19 = sext i32 %16 to i64, !insn.addr !56
  %20 = mul i64 %19, 8, !insn.addr !57
  %21 = add i64 %20, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !58
  %22 = inttoptr i64 %21 to i64*, !insn.addr !58
  store i64 %18, i64* %22, align 8, !insn.addr !58
  %23 = call i8* @fgets(i8* %5, i32 256, %_IO_FILE* %2), !insn.addr !47
  %24 = icmp eq i8* %23, null, !insn.addr !48
  %25 = icmp eq i1 %24, false, !insn.addr !49
  br i1 %25, label %dec_label_pc_13d3, label %dec_label_pc_143b, !insn.addr !49

dec_label_pc_143b:                                ; preds = %dec_label_pc_13d3, %dec_label_pc_13c2
  %26 = call i32 @pthread_mutex_unlock(i64* nonnull @global_var_6060), !insn.addr !59
  %27 = sext i32 %26 to i64, !insn.addr !59
  ret i64 %27, !insn.addr !60

; uselistorder directives
  uselistorder i8* %5, { 3, 1, 2, 0 }
  uselistorder %_IO_FILE* %2, { 1, 0, 2 }
  uselistorder i8* null, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13d3, { 1, 0 }
}

define i64 @spell_check(i64 %arg1) local_unnamed_addr {
dec_label_pc_1451:
  %storemerge2.reg2mem = alloca i32, !insn.addr !61
  %.reg2mem6 = alloca i64, !insn.addr !61
  %storemerge13.reg2mem = alloca i32, !insn.addr !61
  %.reg2mem4 = alloca i8*, !insn.addr !61
  %.reg2mem = alloca i8, !insn.addr !61
  %0 = inttoptr i64 %arg1 to i8*
  %1 = load i8, i8* %0, align 1, !insn.addr !62
  %2 = icmp eq i8 %1, 0, !insn.addr !63
  %3 = icmp eq i1 %2, false, !insn.addr !64
  store i8 %1, i8* %.reg2mem, !insn.addr !64
  store i8* %0, i8** %.reg2mem4, !insn.addr !64
  store i32 0, i32* %storemerge13.reg2mem, !insn.addr !64
  br i1 %3, label %dec_label_pc_1472, label %dec_label_pc_14b7, !insn.addr !64

dec_label_pc_1472:                                ; preds = %dec_label_pc_1451, %dec_label_pc_1472
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload5 = load i8*, i8** %.reg2mem4
  %.reload = load i8, i8* %.reg2mem
  %4 = sext i8 %.reload to i32, !insn.addr !65
  %5 = call i32 @tolower(i32 %4), !insn.addr !66
  %6 = trunc i32 %5 to i8, !insn.addr !67
  store i8 %6, i8* %.reload5, align 1, !insn.addr !67
  %7 = add i32 %storemerge13.reload, 1, !insn.addr !68
  %8 = sext i32 %7 to i64, !insn.addr !69
  %9 = add i64 %8, %arg1, !insn.addr !70
  %10 = inttoptr i64 %9 to i8*, !insn.addr !62
  %11 = load i8, i8* %10, align 1, !insn.addr !62
  %12 = icmp eq i8 %11, 0, !insn.addr !63
  %13 = icmp eq i1 %12, false, !insn.addr !64
  store i8 %11, i8* %.reg2mem, !insn.addr !64
  store i8* %10, i8** %.reg2mem4, !insn.addr !64
  store i32 %7, i32* %storemerge13.reg2mem, !insn.addr !64
  br i1 %13, label %dec_label_pc_1472, label %dec_label_pc_14b7, !insn.addr !64

dec_label_pc_14b7:                                ; preds = %dec_label_pc_1472, %dec_label_pc_1451
  %14 = call i32 @pthread_mutex_lock(i64* nonnull @global_var_6060), !insn.addr !71
  %15 = load i32, i32* @global_var_6040, align 4, !insn.addr !72
  %16 = icmp eq i32 %15, 0, !insn.addr !73
  store i64 0, i64* %.reg2mem6, !insn.addr !73
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !73
  br i1 %16, label %dec_label_pc_151f, label %dec_label_pc_14cf, !insn.addr !73

dec_label_pc_14cf:                                ; preds = %dec_label_pc_14b7, %dec_label_pc_1514
  %.reload7 = load i64, i64* %.reg2mem6
  %17 = mul i64 %.reload7, 8, !insn.addr !74
  %18 = add i64 %17, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !75
  %19 = inttoptr i64 %18 to i64*, !insn.addr !75
  %20 = load i64, i64* %19, align 8, !insn.addr !75
  %21 = inttoptr i64 %20 to i8*, !insn.addr !76
  %22 = call i32 @strcmp(i8* %0, i8* %21), !insn.addr !76
  %23 = icmp eq i32 %22, 0, !insn.addr !77
  %24 = icmp eq i1 %23, false, !insn.addr !78
  br i1 %24, label %dec_label_pc_1514, label %dec_label_pc_14fa, !insn.addr !78

dec_label_pc_14fa:                                ; preds = %dec_label_pc_14cf
  %25 = call i32 @pthread_mutex_unlock(i64* nonnull @global_var_6060), !insn.addr !79
  br label %dec_label_pc_154e, !insn.addr !80

dec_label_pc_1514:                                ; preds = %dec_label_pc_14cf
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %26 = add i32 %storemerge2.reload, 1, !insn.addr !81
  %27 = load i32, i32* @global_var_6040, align 4, !insn.addr !72
  %28 = zext i32 %27 to i64, !insn.addr !72
  %29 = sext i32 %26 to i64, !insn.addr !73
  %30 = icmp slt i64 %29, %28, !insn.addr !73
  store i64 %29, i64* %.reg2mem6, !insn.addr !73
  store i32 %26, i32* %storemerge2.reg2mem, !insn.addr !73
  br i1 %30, label %dec_label_pc_14cf, label %dec_label_pc_151f, !insn.addr !73

dec_label_pc_151f:                                ; preds = %dec_label_pc_1514, %dec_label_pc_14b7
  %31 = call i32 @pthread_mutex_unlock(i64* nonnull @global_var_6060), !insn.addr !82
  %32 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2028, i64 0, i64 0), i8* %0), !insn.addr !83
  br label %dec_label_pc_154e, !insn.addr !84

dec_label_pc_154e:                                ; preds = %dec_label_pc_14fa, %dec_label_pc_151f
  ret i64 0, !insn.addr !85

; uselistorder directives
  uselistorder i8* %0, { 1, 2, 0, 3 }
  uselistorder i8* %.reg2mem, { 2, 0, 1 }
  uselistorder i8** %.reg2mem4, { 2, 0, 1 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem6, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i32* @global_var_6040, { 3, 0, 2, 1 }
  uselistorder i32 0, { 5, 0, 2, 1, 3, 4 }
  uselistorder i8 0, { 2, 0, 3, 4, 1 }
  uselistorder label %dec_label_pc_154e, { 1, 0 }
  uselistorder label %dec_label_pc_14cf, { 1, 0 }
  uselistorder label %dec_label_pc_1472, { 1, 0 }
}

define i64 @spell_check_file(i64 %arg1) local_unnamed_addr {
dec_label_pc_1550:
  %rax.0.reg2mem = alloca i64, !insn.addr !86
  %stack_var_-40 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !87
  %1 = call i64* @malloc(i32 256), !insn.addr !88
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !89
  %3 = call %_IO_FILE* @fopen(i8* %2, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !89
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !90
  %5 = icmp eq i1 %4, false, !insn.addr !91
  br i1 %5, label %dec_label_pc_15b7, label %dec_label_pc_159e, !insn.addr !91

dec_label_pc_159e:                                ; preds = %dec_label_pc_1550
  call void @perror(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_203c, i64 0, i64 0)), !insn.addr !92
  call void @exit(i32 1), !insn.addr !93
  unreachable, !insn.addr !93

dec_label_pc_15b7:                                ; preds = %dec_label_pc_1550
  %6 = call i32 @pthread_mutex_lock(i64* nonnull @global_var_60a0), !insn.addr !94
  %7 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2055, i64 0, i64 0), i64* %1), !insn.addr !95
  %8 = icmp eq i32 %7, 1, !insn.addr !96
  br i1 %8, label %dec_label_pc_15c8, label %dec_label_pc_161c, !insn.addr !97

dec_label_pc_15c8:                                ; preds = %dec_label_pc_15b7, %dec_label_pc_15c8
  %9 = call i32 @pthread_create(i32* nonnull %stack_var_-40, i64* null, i64* (i64*)* inttoptr (i64 5201 to i64* (i64*)*), i64* %1), !insn.addr !98
  %10 = load i32, i32* %stack_var_-40, align 4, !insn.addr !99
  %11 = call i32 @pthread_join(i32 %10, i64** null), !insn.addr !100
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2055, i64 0, i64 0), i64* %1), !insn.addr !95
  %13 = icmp eq i32 %12, 1, !insn.addr !96
  br i1 %13, label %dec_label_pc_15c8, label %dec_label_pc_161c, !insn.addr !97

dec_label_pc_161c:                                ; preds = %dec_label_pc_15c8, %dec_label_pc_15b7
  %14 = call i32 @pthread_mutex_unlock(i64* nonnull @global_var_60a0), !insn.addr !101
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !102
  %16 = icmp eq i64 %0, %15, !insn.addr !102
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !103
  br i1 %16, label %dec_label_pc_1640, label %dec_label_pc_163b, !insn.addr !103

dec_label_pc_163b:                                ; preds = %dec_label_pc_161c
  call void @__stack_chk_fail(), !insn.addr !104
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !104
  br label %dec_label_pc_1640, !insn.addr !104

dec_label_pc_1640:                                ; preds = %dec_label_pc_163b, %dec_label_pc_161c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !105

; uselistorder directives
  uselistorder %_IO_FILE* %3, { 1, 0, 2 }
  uselistorder i64* %1, { 2, 1, 0 }
  uselistorder i32 (i64*)* @pthread_mutex_unlock, { 3, 1, 2, 0, 4 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2055, i64 0, i64 0), { 1, 0 }
  uselistorder i32 (i64*)* @pthread_mutex_lock, { 2, 1, 0, 3 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 4, 0, 5, 1, 6, 7 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 256, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_15c8, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1642:
  %storemerge.reg2mem = alloca i64, !insn.addr !106
  %0 = trunc i64 %argc to i32, !insn.addr !107
  %1 = icmp sgt i32 %0, 2, !insn.addr !108
  br i1 %1, label %dec_label_pc_1680, label %dec_label_pc_165b, !insn.addr !108

dec_label_pc_165b:                                ; preds = %dec_label_pc_1642
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2058, i64 0, i64 0), i8** %argv), !insn.addr !109
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !110
  br label %dec_label_pc_16f1, !insn.addr !110

dec_label_pc_1680:                                ; preds = %dec_label_pc_1642
  %3 = call i32 @pthread_mutex_init(i64* nonnull @global_var_6060, i64* null), !insn.addr !111
  %4 = call i32 @pthread_mutex_init(i64* nonnull @global_var_60a0, i64* null), !insn.addr !112
  %5 = ptrtoint i8** %argv to i64, !insn.addr !113
  %6 = add i64 %5, 8, !insn.addr !114
  %7 = inttoptr i64 %6 to i64*, !insn.addr !115
  %8 = load i64, i64* %7, align 8, !insn.addr !115
  %9 = call i64 @load_dictionary(i64 %8), !insn.addr !116
  %10 = add i64 %5, 16, !insn.addr !117
  %11 = inttoptr i64 %10 to i64*, !insn.addr !118
  %12 = load i64, i64* %11, align 8, !insn.addr !118
  %13 = call i64 @spell_check_file(i64 %12), !insn.addr !119
  %14 = call i32 @pthread_mutex_destroy(i64* nonnull @global_var_6060), !insn.addr !120
  %15 = call i32 @pthread_mutex_destroy(i64* nonnull @global_var_60a0), !insn.addr !121
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !122
  br label %dec_label_pc_16f1, !insn.addr !122

dec_label_pc_16f1:                                ; preds = %dec_label_pc_1680, %dec_label_pc_165b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !123

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i64*)* @pthread_mutex_destroy, { 1, 0, 2 }
  uselistorder i64 8, { 2, 0, 1 }
  uselistorder i64* @global_var_6060, { 0, 1, 3, 2, 4, 5, 6 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 10, 11, 1, 12, 13, 14, 15, 4, 16, 17, 2, 18, 19, 5, 6, 23, 7, 3, 24, 8, 9, 20, 21, 22 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !124

; uselistorder directives
  uselistorder i32 1, { 1, 2, 11, 10, 12, 14, 3, 16, 17, 8, 7, 6, 5, 4, 13, 0, 15, 9 }
}

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @pthread_mutex_destroy(i64*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @tolower(i32) local_unnamed_addr

declare i32 @pthread_mutex_unlock(i64*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @pthread_create(i32*, i64*, i64* (i64*)*, i64*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @pthread_join(i32, i64**) local_unnamed_addr

declare i8* @strdup(i8*) local_unnamed_addr

declare i32 @pthread_mutex_init(i64*, i64*) local_unnamed_addr

declare i32 @pthread_mutex_lock(i64*) local_unnamed_addr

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
!40 = !{i64 4991}
!41 = !{i64 5017}
!42 = !{i64 5026}
!43 = !{i64 5031}
!44 = !{i64 5043}
!45 = !{i64 5053}
!46 = !{i64 5068}
!47 = !{i64 5169}
!48 = !{i64 5174}
!49 = !{i64 5177}
!50 = !{i64 5082}
!51 = !{i64 5095}
!52 = !{i64 5098}
!53 = !{i64 5101}
!54 = !{i64 5110}
!55 = !{i64 5123}
!56 = !{i64 5131}
!57 = !{i64 5134}
!58 = !{i64 5149}
!59 = !{i64 5189}
!60 = !{i64 5200}
!61 = !{i64 5201}
!62 = !{i64 5296}
!63 = !{i64 5299}
!64 = !{i64 5301}
!65 = !{i64 5253}
!66 = !{i64 5255}
!67 = !{i64 5277}
!68 = !{i64 5279}
!69 = !{i64 5286}
!70 = !{i64 5293}
!71 = !{i64 5313}
!72 = !{i64 5396}
!73 = !{i64 5405}
!74 = !{i64 5332}
!75 = !{i64 5347}
!76 = !{i64 5361}
!77 = !{i64 5366}
!78 = !{i64 5368}
!79 = !{i64 5380}
!80 = !{i64 5390}
!81 = !{i64 5392}
!82 = !{i64 5417}
!83 = !{i64 5444}
!84 = !{i64 5449}
!85 = !{i64 5455}
!86 = !{i64 5456}
!87 = !{i64 5472}
!88 = !{i64 5492}
!89 = !{i64 5518}
!90 = !{i64 5527}
!91 = !{i64 5532}
!92 = !{i64 5544}
!93 = !{i64 5554}
!94 = !{i64 5569}
!95 = !{i64 5650}
!96 = !{i64 5655}
!97 = !{i64 5658}
!98 = !{i64 5602}
!99 = !{i64 5607}
!100 = !{i64 5619}
!101 = !{i64 5670}
!102 = !{i64 5680}
!103 = !{i64 5689}
!104 = !{i64 5691}
!105 = !{i64 5697}
!106 = !{i64 5698}
!107 = !{i64 5710}
!108 = !{i64 5721}
!109 = !{i64 5748}
!110 = !{i64 5758}
!111 = !{i64 5775}
!112 = !{i64 5795}
!113 = !{i64 5800}
!114 = !{i64 5804}
!115 = !{i64 5808}
!116 = !{i64 5814}
!117 = !{i64 5823}
!118 = !{i64 5827}
!119 = !{i64 5833}
!120 = !{i64 5848}
!121 = !{i64 5863}
!122 = !{i64 5868}
!123 = !{i64 5874}
!124 = !{i64 5888}
