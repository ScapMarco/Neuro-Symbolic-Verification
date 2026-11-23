source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_448 = local_unnamed_addr global i64 0
@global_var_2008 = constant [9 x i8] c"data.csv\00"
@global_var_2011 = constant [23 x i8] c"Error opening CSV file\00"
@global_var_2028 = constant [3 x i8] c"%s\00"
@0 = external global i32
@global_var_400 = global i32 0
@1 = internal constant [2 x i8] c",\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"r\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c",\00"
@global_var_2006 = constant [2 x i8] c"r\00"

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

define void @function_10e0(i64* %d) local_unnamed_addr {
dec_label_pc_10e0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10f0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10f0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1100(i32 %c) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i8* @function_1140(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define %_IO_FILE* @function_1160(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define void @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  call void @perror(i8* %s), !insn.addr !15
  ret void, !insn.addr !15
}

define i8* @function_1180(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !16
  ret i8* %0, !insn.addr !16
}

define i8* @function_1190(i8* %s) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i8* @strdup(i8* %s), !insn.addr !17
  ret i8* %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5233, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  %3 = icmp eq i8 %2, 0, !insn.addr !22
  %4 = icmp eq i1 %3, false, !insn.addr !23
  br i1 %4, label %dec_label_pc_1278, label %dec_label_pc_124d, !insn.addr !23

dec_label_pc_124d:                                ; preds = %dec_label_pc_1240
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !24
  %6 = icmp eq i64 %5, 0, !insn.addr !24
  br i1 %6, label %dec_label_pc_1267, label %dec_label_pc_125b, !insn.addr !25

dec_label_pc_125b:                                ; preds = %dec_label_pc_124d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !26
  %8 = inttoptr i64 %7 to i64*, !insn.addr !27
  call void @__cxa_finalize(i64* %8), !insn.addr !27
  br label %dec_label_pc_1267, !insn.addr !27

dec_label_pc_1267:                                ; preds = %dec_label_pc_125b, %dec_label_pc_124d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !28
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @readCSVRow(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %storemerge.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-1080.04.reg2mem = alloca i8*, !insn.addr !33
  %storemerge25.reg2mem = alloca i32, !insn.addr !33
  %stack_var_-1088.0.lcssa.reg2mem = alloca i32, !insn.addr !33
  %stack_var_-1088.06.reg2mem = alloca i32, !insn.addr !33
  %stack_var_-1064 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %1 = bitcast i64* %stack_var_-1064 to i8*, !insn.addr !35
  %2 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !35
  %3 = call i8* @fgets(i8* nonnull %1, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %2), !insn.addr !35
  %4 = icmp eq i8* %3, null, !insn.addr !36
  %5 = icmp eq i1 %4, false, !insn.addr !37
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !37
  br i1 %5, label %dec_label_pc_12d9, label %dec_label_pc_1400, !insn.addr !37

dec_label_pc_12d9:                                ; preds = %dec_label_pc_1289
  %6 = call i8* @strtok(i8* nonnull %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !38
  %7 = icmp eq i8* %6, null, !insn.addr !39
  %8 = icmp eq i1 %7, false, !insn.addr !40
  store i32 0, i32* %stack_var_-1088.06.reg2mem, !insn.addr !40
  store i32 0, i32* %stack_var_-1088.0.lcssa.reg2mem, !insn.addr !40
  br i1 %8, label %dec_label_pc_1305, label %dec_label_pc_1331, !insn.addr !40

dec_label_pc_1305:                                ; preds = %dec_label_pc_12d9, %dec_label_pc_1305
  %stack_var_-1088.06.reload = load i32, i32* %stack_var_-1088.06.reg2mem
  %9 = add i32 %stack_var_-1088.06.reload, 1, !insn.addr !41
  %10 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %11 = icmp eq i8* %10, null, !insn.addr !39
  %12 = icmp eq i1 %11, false, !insn.addr !40
  store i32 %9, i32* %stack_var_-1088.06.reg2mem, !insn.addr !40
  store i32 %9, i32* %stack_var_-1088.0.lcssa.reg2mem, !insn.addr !40
  br i1 %12, label %dec_label_pc_1305, label %dec_label_pc_1331, !insn.addr !40

dec_label_pc_1331:                                ; preds = %dec_label_pc_1305, %dec_label_pc_12d9
  %stack_var_-1088.0.lcssa.reload = load i32, i32* %stack_var_-1088.0.lcssa.reg2mem
  %13 = call i64* @malloc(i32 16), !insn.addr !43
  %14 = ptrtoint i64* %13 to i64, !insn.addr !43
  %15 = bitcast i64* %13 to i32*, !insn.addr !44
  store i32 %stack_var_-1088.0.lcssa.reload, i32* %15, align 4, !insn.addr !44
  %16 = mul i32 %stack_var_-1088.0.lcssa.reload, 8, !insn.addr !45
  %17 = call i64* @malloc(i32 %16), !insn.addr !46
  %18 = ptrtoint i64* %17 to i64, !insn.addr !46
  %19 = add i64 %14, 8, !insn.addr !47
  %20 = inttoptr i64 %19 to i64*, !insn.addr !47
  store i64 %18, i64* %20, align 8, !insn.addr !47
  %21 = call i8* @strtok(i8* nonnull %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !48
  %22 = icmp eq i8* %21, null, !insn.addr !49
  %23 = icmp eq i1 %22, false, !insn.addr !50
  store i32 0, i32* %storemerge25.reg2mem, !insn.addr !50
  store i8* %21, i8** %stack_var_-1080.04.reg2mem, !insn.addr !50
  store i64 %14, i64* %storemerge.reg2mem, !insn.addr !50
  br i1 %23, label %dec_label_pc_139f, label %dec_label_pc_1400, !insn.addr !50

dec_label_pc_139f:                                ; preds = %dec_label_pc_1331, %dec_label_pc_139f
  %stack_var_-1080.04.reload = load i8*, i8** %stack_var_-1080.04.reg2mem
  %storemerge25.reload = load i32, i32* %storemerge25.reg2mem
  %24 = load i64, i64* %20, align 8, !insn.addr !51
  %25 = sext i32 %storemerge25.reload to i64, !insn.addr !52
  %26 = mul i64 %25, 8, !insn.addr !53
  %27 = add i64 %24, %26, !insn.addr !54
  %28 = call i8* @strdup(i8* %stack_var_-1080.04.reload), !insn.addr !55
  %29 = ptrtoint i8* %28 to i64, !insn.addr !55
  %30 = inttoptr i64 %27 to i64*, !insn.addr !56
  store i64 %29, i64* %30, align 8, !insn.addr !56
  %31 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !57
  %32 = add i32 %storemerge25.reload, 1, !insn.addr !58
  %33 = icmp eq i8* %31, null, !insn.addr !49
  %34 = icmp eq i1 %33, false, !insn.addr !50
  store i32 %32, i32* %storemerge25.reg2mem, !insn.addr !50
  store i8* %31, i8** %stack_var_-1080.04.reg2mem, !insn.addr !50
  store i64 %14, i64* %storemerge.reg2mem, !insn.addr !50
  br i1 %34, label %dec_label_pc_139f, label %dec_label_pc_1400, !insn.addr !50

dec_label_pc_1400:                                ; preds = %dec_label_pc_139f, %dec_label_pc_1331, %dec_label_pc_1289
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %36 = icmp eq i64 %0, %35, !insn.addr !59
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %36, label %dec_label_pc_1414, label %dec_label_pc_140f, !insn.addr !60

dec_label_pc_140f:                                ; preds = %dec_label_pc_1400
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_1414, !insn.addr !61

dec_label_pc_1414:                                ; preds = %dec_label_pc_140f, %dec_label_pc_1400
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i32 %stack_var_-1088.0.lcssa.reload, { 1, 0 }
  uselistorder i32* %stack_var_-1088.06.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge25.reg2mem, { 2, 0, 1 }
  uselistorder i8** %stack_var_-1080.04.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @strtok, { 3, 1, 2, 0, 4 }
  uselistorder i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0), { 1, 2, 0, 3 }
  uselistorder i8* null, { 2, 6, 1, 3, 5, 0, 4 }
  uselistorder label %dec_label_pc_139f, { 1, 0 }
  uselistorder label %dec_label_pc_1305, { 1, 0 }
}

define i64 @freeCSVRow(i64 %arg1) local_unnamed_addr {
dec_label_pc_141a:
  %0 = alloca i64
  %storemerge1.reg2mem = alloca i32, !insn.addr !63
  %.reg2mem = alloca i64, !insn.addr !63
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = icmp eq i32 %2, 0, !insn.addr !64
  br i1 %3, label %dec_label_pc_1462, label %dec_label_pc_1433.lr.ph, !insn.addr !64

dec_label_pc_1433.lr.ph:                          ; preds = %dec_label_pc_141a
  %4 = add i64 %arg1, 8, !insn.addr !65
  %5 = inttoptr i64 %4 to i64*, !insn.addr !65
  %6 = and i64 %1, 4294967295
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_1433

dec_label_pc_1433:                                ; preds = %dec_label_pc_1433.lr.ph, %dec_label_pc_1433
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %7 = load i64, i64* %5, align 8, !insn.addr !65
  %8 = mul i64 %.reload, 8, !insn.addr !66
  %9 = add i64 %7, %8, !insn.addr !67
  %10 = inttoptr i64 %9 to i64*, !insn.addr !68
  %11 = load i64, i64* %10, align 8, !insn.addr !68
  %12 = inttoptr i64 %11 to i64*, !insn.addr !69
  call void @free(i64* %12), !insn.addr !69
  %13 = add i32 %storemerge1.reload, 1, !insn.addr !70
  %14 = sext i32 %13 to i64, !insn.addr !64
  %15 = icmp sgt i64 %6, %14, !insn.addr !64
  store i64 %14, i64* %.reg2mem, !insn.addr !64
  store i32 %13, i32* %storemerge1.reg2mem, !insn.addr !64
  br i1 %15, label %dec_label_pc_1433, label %dec_label_pc_1462, !insn.addr !64

dec_label_pc_1462:                                ; preds = %dec_label_pc_1433, %dec_label_pc_141a
  %16 = inttoptr i64 %arg1 to i64*, !insn.addr !71
  call void @free(i64* %16), !insn.addr !71
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !72

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 2, 0, 1 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1433, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1471:
  %storemerge.reg2mem = alloca i64, !insn.addr !73
  %.in.reg2mem = alloca i64, !insn.addr !73
  %.reg2mem5 = alloca i32, !insn.addr !73
  %storemerge34.reg2mem = alloca i32, !insn.addr !73
  %.reg2mem = alloca i64, !insn.addr !73
  %0 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2008, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2006, i64 0, i64 0)), !insn.addr !74
  %1 = icmp eq %_IO_FILE* %0, null, !insn.addr !75
  %2 = icmp eq i1 %1, false, !insn.addr !76
  br i1 %2, label %dec_label_pc_1533.preheader, label %dec_label_pc_14a5, !insn.addr !76

dec_label_pc_1533.preheader:                      ; preds = %dec_label_pc_1471
  %3 = ptrtoint %_IO_FILE* %0 to i64, !insn.addr !77
  %4 = call i64 @readCSVRow(i64 %3), !insn.addr !78
  %5 = icmp eq i64 %4, 0, !insn.addr !79
  %6 = icmp eq i1 %5, false, !insn.addr !80
  store i64 %4, i64* %.in.reg2mem, !insn.addr !80
  br i1 %6, label %dec_label_pc_1512.preheader, label %dec_label_pc_154e, !insn.addr !80

dec_label_pc_14a5:                                ; preds = %dec_label_pc_1471
  call void @perror(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !81
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !82
  br label %dec_label_pc_155f, !insn.addr !82

dec_label_pc_14c7:                                ; preds = %dec_label_pc_14c7.lr.ph, %dec_label_pc_150e
  %storemerge34.reload = load i32, i32* %storemerge34.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %7 = load i64, i64* %32, align 8, !insn.addr !83
  %8 = mul i64 %.reload, 8, !insn.addr !84
  %9 = add i64 %7, %8, !insn.addr !85
  %10 = inttoptr i64 %9 to i64*, !insn.addr !86
  %11 = load i64, i64* %10, align 8, !insn.addr !86
  %12 = inttoptr i64 %11 to i8*, !insn.addr !87
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i8* %12), !insn.addr !87
  %14 = load i32, i32* %28, align 4, !insn.addr !88
  %15 = add i32 %14, -1, !insn.addr !89
  %16 = zext i32 %15 to i64, !insn.addr !89
  %17 = icmp slt i64 %.reload, %16, !insn.addr !90
  store i32 %14, i32* %.reg2mem5, !insn.addr !90
  br i1 %17, label %dec_label_pc_1504, label %dec_label_pc_150e, !insn.addr !90

dec_label_pc_1504:                                ; preds = %dec_label_pc_14c7
  %18 = call i32 @putchar(i32 44), !insn.addr !91
  %.pre = load i32, i32* %28, align 4
  store i32 %.pre, i32* %.reg2mem5, !insn.addr !91
  br label %dec_label_pc_150e, !insn.addr !91

dec_label_pc_150e:                                ; preds = %dec_label_pc_14c7, %dec_label_pc_1504
  %.reload6 = load i32, i32* %.reg2mem5, !insn.addr !92
  %19 = add i32 %storemerge34.reload, 1, !insn.addr !93
  %20 = zext i32 %.reload6 to i64, !insn.addr !92
  %21 = sext i32 %19 to i64, !insn.addr !94
  %22 = icmp slt i64 %21, %20, !insn.addr !94
  store i64 %21, i64* %.reg2mem, !insn.addr !94
  store i32 %19, i32* %storemerge34.reg2mem, !insn.addr !94
  br i1 %22, label %dec_label_pc_14c7, label %dec_label_pc_151d, !insn.addr !94

dec_label_pc_151d:                                ; preds = %dec_label_pc_150e, %dec_label_pc_1512.preheader
  %23 = call i32 @putchar(i32 10), !insn.addr !95
  %24 = call i64 @freeCSVRow(i64 %.in.reload), !insn.addr !96
  %25 = call i64 @readCSVRow(i64 %3), !insn.addr !78
  %26 = icmp eq i64 %25, 0, !insn.addr !79
  %27 = icmp eq i1 %26, false, !insn.addr !80
  store i64 %25, i64* %.in.reg2mem, !insn.addr !80
  br i1 %27, label %dec_label_pc_1512.preheader, label %dec_label_pc_154e, !insn.addr !80

dec_label_pc_1512.preheader:                      ; preds = %dec_label_pc_1533.preheader, %dec_label_pc_151d
  %.in.reload = load i64, i64* %.in.reg2mem
  %28 = inttoptr i64 %.in.reload to i32*
  %29 = load i32, i32* %28, align 4, !insn.addr !92
  %30 = icmp eq i32 %29, 0, !insn.addr !94
  br i1 %30, label %dec_label_pc_151d, label %dec_label_pc_14c7.lr.ph, !insn.addr !94

dec_label_pc_14c7.lr.ph:                          ; preds = %dec_label_pc_1512.preheader
  %31 = add i64 %.in.reload, 8, !insn.addr !83
  %32 = inttoptr i64 %31 to i64*, !insn.addr !83
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge34.reg2mem
  br label %dec_label_pc_14c7

dec_label_pc_154e:                                ; preds = %dec_label_pc_151d, %dec_label_pc_1533.preheader
  %33 = call i32 @fclose(%_IO_FILE* %0), !insn.addr !97
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !98
  br label %dec_label_pc_155f, !insn.addr !98

dec_label_pc_155f:                                ; preds = %dec_label_pc_154e, %dec_label_pc_14a5
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !99

; uselistorder directives
  uselistorder i32* %28, { 1, 2, 0 }
  uselistorder i64 %.in.reload, { 2, 0, 1 }
  uselistorder i64 %3, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge34.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.in.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 0, { 0, 5, 1, 6, 2, 3, 4, 7 }
  uselistorder i64 8, { 3, 0, 1, 4, 2, 5 }
  uselistorder i64 (i64)* @readCSVRow, { 1, 0 }
  uselistorder i1 false, { 3, 0, 4, 5, 2, 6, 1, 7, 8 }
  uselistorder i64 0, { 0, 1, 23, 15, 16, 17, 18, 10, 5, 6, 19, 20, 2, 7, 8, 3, 24, 9, 4, 25, 11, 12, 13, 14, 21, 22 }
  uselistorder label %dec_label_pc_1512.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_151d, { 1, 0 }
  uselistorder label %dec_label_pc_150e, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1564:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !100

; uselistorder directives
  uselistorder i32 1, { 2, 19, 7, 6, 5, 4, 3, 20, 9, 8, 1, 21, 22, 17, 15, 14, 13, 12, 11, 10, 0, 18, 16 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i8* @strdup(i8*) local_unnamed_addr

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
!6 = !{i64 4324}
!7 = !{i64 4340}
!8 = !{i64 4356}
!9 = !{i64 4372}
!10 = !{i64 4388}
!11 = !{i64 4404}
!12 = !{i64 4420}
!13 = !{i64 4436}
!14 = !{i64 4452}
!15 = !{i64 4468}
!16 = !{i64 4484}
!17 = !{i64 4500}
!18 = !{i64 4543}
!19 = !{i64 4549}
!20 = !{i64 4600}
!21 = !{i64 4664}
!22 = !{i64 4676}
!23 = !{i64 4683}
!24 = !{i64 4686}
!25 = !{i64 4697}
!26 = !{i64 4699}
!27 = !{i64 4706}
!28 = !{i64 4711}
!29 = !{i64 4716}
!30 = !{i64 4724}
!31 = !{i64 4728}
!32 = !{i64 4740}
!33 = !{i64 4745}
!34 = !{i64 4768}
!35 = !{i64 4805}
!36 = !{i64 4810}
!37 = !{i64 4813}
!38 = !{i64 4855}
!39 = !{i64 4903}
!40 = !{i64 4911}
!41 = !{i64 4869}
!42 = !{i64 4891}
!43 = !{i64 4918}
!44 = !{i64 4943}
!45 = !{i64 4953}
!46 = !{i64 4960}
!47 = !{i64 4975}
!48 = !{i64 4999}
!49 = !{i64 5103}
!50 = !{i64 5111}
!51 = !{i64 5030}
!52 = !{i64 5040}
!53 = !{i64 5043}
!54 = !{i64 5047}
!55 = !{i64 5061}
!56 = !{i64 5066}
!57 = !{i64 5084}
!58 = !{i64 5096}
!59 = !{i64 5124}
!60 = !{i64 5133}
!61 = !{i64 5135}
!62 = !{i64 5145}
!63 = !{i64 5146}
!64 = !{i64 5216}
!65 = !{i64 5175}
!66 = !{i64 5185}
!67 = !{i64 5189}
!68 = !{i64 5192}
!69 = !{i64 5198}
!70 = !{i64 5203}
!71 = !{i64 5225}
!72 = !{i64 5232}
!73 = !{i64 5233}
!74 = !{i64 5265}
!75 = !{i64 5274}
!76 = !{i64 5279}
!77 = !{i64 5427}
!78 = !{i64 5434}
!79 = !{i64 5443}
!80 = !{i64 5448}
!81 = !{i64 5295}
!82 = !{i64 5305}
!83 = !{i64 5323}
!84 = !{i64 5333}
!85 = !{i64 5337}
!86 = !{i64 5340}
!87 = !{i64 5361}
!88 = !{i64 5370}
!89 = !{i64 5372}
!90 = !{i64 5378}
!91 = !{i64 5385}
!92 = !{i64 5398}
!93 = !{i64 5390}
!94 = !{i64 5403}
!95 = !{i64 5410}
!96 = !{i64 5422}
!97 = !{i64 5461}
!98 = !{i64 5466}
!99 = !{i64 5472}
!100 = !{i64 5488}
