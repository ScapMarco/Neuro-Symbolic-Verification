source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_6800 = global i64 0
@global_var_2004 = constant [22 x i8] c"Usage: %s [filename]\0A\00"
@global_var_201a = constant [3 x i8] c"rb\00"
@global_var_201d = constant [19 x i8] c"Error opening file\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@global_var_4040 = external local_unnamed_addr global i8*
@global_var_6780 = external global i8*
@global_var_4060 = external global i8*
@global_var_67e4 = local_unnamed_addr global i32 0
@global_var_67e5 = global i32 0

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

define i32 @function_1180(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1190(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_11a0(i8* %s) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_11b0() local_unnamed_addr {
dec_label_pc_11b0:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_11c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_11d0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_11e0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11f0(i64* %mutex) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @pthread_mutex_unlock(i64* %mutex), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_1200(i64* %retval) local_unnamed_addr {
dec_label_pc_1200:
  call void @pthread_exit(i64* %retval), !insn.addr !17
  ret void, !insn.addr !17
}

define i64* @function_1210(i32 %size) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @malloc(i32 %size), !insn.addr !18
  ret i64* %0, !insn.addr !18
}

define i32 @function_1220(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_1230(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @pthread_create(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define %_IO_FILE* @function_1240(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !21
  ret %_IO_FILE* %0, !insn.addr !21
}

define i8* @function_1250(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i8* @strcat(i8* %dest, i8* %src), !insn.addr !22
  ret i8* %0, !insn.addr !22
}

define i32 @function_1260(i32 %th, i64** %thread_return) local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i32 @pthread_join(i32 %th, i64** %thread_return), !insn.addr !23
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
  %3 = call i32 @__libc_start_main(i64 5264, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !25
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

define i64 @process_lines(i64 %arg1) local_unnamed_addr {
dec_label_pc_1369:
  %0 = alloca i64
  %indvars.iv.reg2mem = alloca i64, !insn.addr !40
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = load i8*, i8** @global_var_4040, align 8, !insn.addr !41
  %4 = call i32 @strlen(i8* %3), !insn.addr !42
  %5 = ashr i32 %4, 2, !insn.addr !43
  %6 = mul i32 %5, %2, !insn.addr !43
  %7 = add i32 %2, 1, !insn.addr !44
  %8 = load i8*, i8** @global_var_4040, align 8, !insn.addr !45
  %9 = call i32 @strlen(i8* %8), !insn.addr !46
  %10 = ashr i32 %9, 2, !insn.addr !47
  %11 = mul i32 %10, %7, !insn.addr !47
  %12 = icmp slt i32 %6, %11, !insn.addr !48
  br i1 %12, label %dec_label_pc_13d1.lr.ph, label %dec_label_pc_1486, !insn.addr !48

dec_label_pc_13d1.lr.ph:                          ; preds = %dec_label_pc_1369
  %13 = sext i32 %6 to i64
  %wide.trip.count = sext i32 %11 to i64
  store i64 %13, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13d1

dec_label_pc_13d1:                                ; preds = %dec_label_pc_1476, %dec_label_pc_13d1.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %14 = load i8*, i8** @global_var_4040, align 8, !insn.addr !49
  %15 = ptrtoint i8* %14 to i64, !insn.addr !49
  %16 = add i64 %indvars.iv.reload, %15, !insn.addr !50
  %17 = inttoptr i64 %16 to i8*, !insn.addr !51
  %18 = load i8, i8* %17, align 1, !insn.addr !51
  %19 = icmp eq i8 %18, 10, !insn.addr !52
  %20 = icmp eq i1 %19, false, !insn.addr !53
  br i1 %20, label %dec_label_pc_1443, label %dec_label_pc_13e7, !insn.addr !53

dec_label_pc_13e7:                                ; preds = %dec_label_pc_13d1
  %21 = call i32 @pthread_mutex_lock(i64* nonnull @global_var_6800), !insn.addr !54
  %22 = call i8* @strcat(i8* bitcast (i8** @global_var_4060 to i8*), i8* bitcast (i8** @global_var_6780 to i8*)), !insn.addr !55
  store i32 0, i32* @global_var_67e4, align 4, !insn.addr !56
  %23 = call i64* @memset(i64* bitcast (i8** @global_var_6780 to i64*), i32 0, i32 100), !insn.addr !57
  %24 = call i32 @pthread_mutex_unlock(i64* nonnull @global_var_6800), !insn.addr !58
  br label %dec_label_pc_1476, !insn.addr !59

dec_label_pc_1443:                                ; preds = %dec_label_pc_13d1
  %25 = load i32, i32* @global_var_67e4, align 4, !insn.addr !60
  %26 = sext i32 %25 to i64, !insn.addr !61
  %27 = add i64 %26, ptrtoint (i8** @global_var_6780 to i64), !insn.addr !62
  %28 = inttoptr i64 %27 to i8*, !insn.addr !62
  store i8 %18, i8* %28, align 1, !insn.addr !62
  store i32 ptrtoint (i32* @global_var_67e5 to i32), i32* @global_var_67e4, align 4, !insn.addr !63
  br label %dec_label_pc_1476, !insn.addr !63

dec_label_pc_1476:                                ; preds = %dec_label_pc_1443, %dec_label_pc_13e7
  %indvars.iv.next = add nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !48
  br i1 %exitcond, label %dec_label_pc_1486, label %dec_label_pc_13d1, !insn.addr !48

dec_label_pc_1486:                                ; preds = %dec_label_pc_1476, %dec_label_pc_1369
  call void @pthread_exit(i64* null), !insn.addr !64
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !64

; uselistorder directives
  uselistorder i32 %2, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* @global_var_67e4, { 2, 1, 0 }
  uselistorder i8** @global_var_6780, { 2, 0, 1 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1490:
  %rax.1.reg2mem = alloca i64, !insn.addr !65
  %indvars.iv.reg2mem = alloca i64, !insn.addr !65
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !65
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !66
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %2 = icmp sgt i32 %0, 1, !insn.addr !68
  br i1 %2, label %dec_label_pc_14e0, label %dec_label_pc_14b8, !insn.addr !68

dec_label_pc_14b8:                                ; preds = %dec_label_pc_1490
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2004, i64 0, i64 0), i8** %argv), !insn.addr !69
  br label %dec_label_pc_1654, !insn.addr !70

dec_label_pc_14e0:                                ; preds = %dec_label_pc_1490
  %4 = ptrtoint i8** %argv to i64, !insn.addr !71
  %5 = add i64 %4, 8, !insn.addr !72
  %6 = inttoptr i64 %5 to i64*, !insn.addr !73
  %7 = load i64, i64* %6, align 8, !insn.addr !73
  %8 = inttoptr i64 %7 to i8*, !insn.addr !74
  %9 = call %_IO_FILE* @fopen(i8* %8, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201a, i64 0, i64 0)), !insn.addr !74
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !75
  %11 = icmp eq i1 %10, false, !insn.addr !76
  br i1 %11, label %dec_label_pc_1521, label %dec_label_pc_1508, !insn.addr !76

dec_label_pc_1508:                                ; preds = %dec_label_pc_14e0
  %12 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_201d, i64 0, i64 0)), !insn.addr !77
  br label %dec_label_pc_1654, !insn.addr !78

dec_label_pc_1521:                                ; preds = %dec_label_pc_14e0
  %13 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !79
  %14 = call i32 @fseek(%_IO_FILE* %9, i32 0, i32 2), !insn.addr !80
  %15 = call i32 @ftell(%_IO_FILE* %9), !insn.addr !81
  %16 = call i32 @fseek(%_IO_FILE* %9, i32 0, i32 0), !insn.addr !82
  %17 = add i32 %15, 1, !insn.addr !83
  %18 = call i64* @malloc(i32 %17), !insn.addr !84
  %19 = bitcast i64* %18 to i8*
  store i8* %19, i8** @global_var_4040, align 8, !insn.addr !85
  %20 = call i32 @fread(i64* %18, i32 1, i32 %15, %_IO_FILE* %9), !insn.addr !86
  %21 = load i8*, i8** @global_var_4040, align 8, !insn.addr !87
  %22 = ptrtoint i8* %21 to i64, !insn.addr !87
  %23 = sext i32 %15 to i64, !insn.addr !88
  %24 = add i64 %22, %23, !insn.addr !89
  %25 = inttoptr i64 %24 to i8*, !insn.addr !90
  store i8 0, i8* %25, align 1, !insn.addr !90
  %26 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !91
  %27 = add i64 %13, -64, !insn.addr !92
  %28 = ptrtoint i64* %stack_var_-72 to i64, !insn.addr !93
  %29 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !94
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_15b8

dec_label_pc_15b8:                                ; preds = %dec_label_pc_15b8, %dec_label_pc_1521
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %30 = mul i64 %indvars.iv6.reload, 4, !insn.addr !92
  %31 = add i64 %27, %30, !insn.addr !92
  %32 = inttoptr i64 %31 to i32*, !insn.addr !92
  %33 = trunc i64 %indvars.iv6.reload to i32
  store i32 %33, i32* %32, align 4, !insn.addr !92
  %34 = add i64 %30, %28, !insn.addr !95
  %35 = mul i64 %indvars.iv6.reload, 8, !insn.addr !96
  %36 = add i64 %35, %29, !insn.addr !97
  %37 = inttoptr i64 %36 to i32*, !insn.addr !98
  %38 = inttoptr i64 %34 to i64*, !insn.addr !98
  %39 = call i32 @pthread_create(i32* %37, i64* null, i64* (i64*)* inttoptr (i64 4969 to i64* (i64*)*), i64* %38), !insn.addr !98
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 4
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !99
  br i1 %exitcond8, label %dec_label_pc_162b.preheader, label %dec_label_pc_15b8, !insn.addr !99

dec_label_pc_162b.preheader:                      ; preds = %dec_label_pc_15b8
  %40 = add i64 %13, -48, !insn.addr !100
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1610

dec_label_pc_1610:                                ; preds = %dec_label_pc_1610, %dec_label_pc_162b.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %41 = mul i64 %indvars.iv.reload, 8, !insn.addr !100
  %42 = add i64 %40, %41, !insn.addr !100
  %43 = inttoptr i64 %42 to i64*, !insn.addr !100
  %44 = load i64, i64* %43, align 8, !insn.addr !100
  %45 = trunc i64 %44 to i32, !insn.addr !101
  %46 = call i32 @pthread_join(i32 %45, i64** null), !insn.addr !101
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 4
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !102
  br i1 %exitcond, label %dec_label_pc_1631, label %dec_label_pc_1610, !insn.addr !102

dec_label_pc_1631:                                ; preds = %dec_label_pc_1610
  %47 = call i32 @puts(i8* bitcast (i8** @global_var_4060 to i8*)), !insn.addr !103
  %48 = load i8*, i8** @global_var_4040, align 8, !insn.addr !104
  %49 = bitcast i8* %48 to i64*
  call void @free(i64* %49), !insn.addr !105
  br label %dec_label_pc_1654, !insn.addr !106

dec_label_pc_1654:                                ; preds = %dec_label_pc_1631, %dec_label_pc_1508, %dec_label_pc_14b8
  %50 = call i64 @__readfsqword(i64 40), !insn.addr !107
  %51 = icmp eq i64 %1, %50, !insn.addr !107
  store i64 0, i64* %rax.1.reg2mem, !insn.addr !108
  br i1 %51, label %dec_label_pc_1668, label %dec_label_pc_1663, !insn.addr !108

dec_label_pc_1663:                                ; preds = %dec_label_pc_1654
  call void @__stack_chk_fail(), !insn.addr !109
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !109
  br label %dec_label_pc_1668, !insn.addr !109

dec_label_pc_1668:                                ; preds = %dec_label_pc_1663, %dec_label_pc_1654
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !110

; uselistorder directives
  uselistorder i64 %30, { 1, 0 }
  uselistorder i64 %indvars.iv6.reload, { 0, 3, 1, 2 }
  uselistorder %_IO_FILE* %9, { 0, 1, 4, 3, 2, 5 }
  uselistorder i64* %indvars.iv6.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 1 }
  uselistorder i64 1, { 1, 0, 2 }
  uselistorder i64 4, { 2, 1, 0 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i8** @global_var_4040, { 5, 4, 3, 2, 1, 0 }
  uselistorder i32 0, { 0, 1, 2, 3, 6, 4, 5 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 9, 10, 12, 4, 3, 13, 11 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_166c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !111

; uselistorder directives
  uselistorder i32 1, { 2, 8, 14, 9, 12, 11, 10, 5, 4, 3, 15, 6, 1, 0, 13, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i32 @pthread_mutex_unlock(i64*) local_unnamed_addr

declare void @pthread_exit(i64*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare i32 @pthread_create(i32*, i64*, i64* (i64*)*, i64*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strcat(i8*, i8*) local_unnamed_addr

declare i32 @pthread_join(i32, i64**) local_unnamed_addr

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
!40 = !{i64 4969}
!41 = !{i64 5002}
!42 = !{i64 5012}
!43 = !{i64 5021}
!44 = !{i64 5030}
!45 = !{i64 5037}
!46 = !{i64 5047}
!47 = !{i64 5056}
!48 = !{i64 5248}
!49 = !{i64 5073}
!50 = !{i64 5085}
!51 = !{i64 5088}
!52 = !{i64 5091}
!53 = !{i64 5093}
!54 = !{i64 5105}
!55 = !{i64 5130}
!56 = !{i64 5135}
!57 = !{i64 5165}
!58 = !{i64 5180}
!59 = !{i64 5185}
!60 = !{i64 5202}
!61 = !{i64 5211}
!62 = !{i64 5220}
!63 = !{i64 5232}
!64 = !{i64 5259}
!65 = !{i64 5264}
!66 = !{i64 5276}
!67 = !{i64 5283}
!68 = !{i64 5302}
!69 = !{i64 5329}
!70 = !{i64 5339}
!71 = !{i64 5344}
!72 = !{i64 5348}
!73 = !{i64 5352}
!74 = !{i64 5368}
!75 = !{i64 5377}
!76 = !{i64 5382}
!77 = !{i64 5394}
!78 = !{i64 5404}
!79 = !{i64 5269}
!80 = !{i64 5426}
!81 = !{i64 5438}
!82 = !{i64 5463}
!83 = !{i64 5471}
!84 = !{i64 5479}
!85 = !{i64 5484}
!86 = !{i64 5516}
!87 = !{i64 5521}
!88 = !{i64 5531}
!89 = !{i64 5533}
!90 = !{i64 5536}
!91 = !{i64 5546}
!92 = !{i64 5568}
!93 = !{i64 5572}
!94 = !{i64 5589}
!95 = !{i64 5586}
!96 = !{i64 5599}
!97 = !{i64 5603}
!98 = !{i64 5624}
!99 = !{i64 5637}
!100 = !{i64 5653}
!101 = !{i64 5666}
!102 = !{i64 5679}
!103 = !{i64 5691}
!104 = !{i64 5696}
!105 = !{i64 5706}
!106 = !{i64 5711}
!107 = !{i64 5720}
!108 = !{i64 5729}
!109 = !{i64 5731}
!110 = !{i64 5737}
!111 = !{i64 5752}
