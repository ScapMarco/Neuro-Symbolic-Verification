source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [19 x i8] c"Error opening file\00"
@global_var_400 = global i64 0
@global_var_201b = constant [19 x i8] c"Error reading file\00"
@global_var_202e = constant [3 x i8] c"wb\00"
@global_var_2031 = constant [19 x i8] c"recovered_file.bin\00"
@global_var_2044 = constant [30 x i8] c"Error creating recovered file\00"
@global_var_2068 = constant [69 x i8] c"Data recovery complete. Recovered data written to recovered_file.bin\00"
@global_var_20ad = constant [18 x i8] c"Select an option:\00"
@global_var_20bf = constant [21 x i8] c"1: Recover lost data\00"
@global_var_20d4 = constant [8 x i8] c"2: Exit\00"
@global_var_20dc = constant [20 x i8] c"Enter your choice: \00"
@global_var_20f0 = constant [3 x i8] c"%d\00"
@global_var_20f8 = constant [40 x i8] c"Enter the path of the file to recover: \00"
@global_var_2120 = constant [3 x i8] c"%s\00"
@global_var_2128 = constant [32 x i8] c"Exiting the data recovery tool.\00"
@global_var_2148 = constant [34 x i8] c"Invalid option. Please try again.\00"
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

define void @function_1130(i64* %d) local_unnamed_addr {
dec_label_pc_1130:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1140(i64* %ptr) local_unnamed_addr {
dec_label_pc_1140:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1150(i8* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1190(i32 %fd) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @close(i32 %fd), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_11a0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_11b0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i64* @function_11c0(i32 %size) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i64* @function_11d0(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_11e0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define %_IO_FILE* @function_11f0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define void @function_1200(i8* %s) local_unnamed_addr {
dec_label_pc_1200:
  call void @perror(i8* %s), !insn.addr !19
  ret void, !insn.addr !19
}

define i32 @function_1210(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define void @function_1220(i32 %status) local_unnamed_addr {
dec_label_pc_1220:
  call void @exit(i32 %status), !insn.addr !21
  ret void, !insn.addr !21
}

define i32 @function_1230(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1240:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !23
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !23
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !23
  %3 = call i32 @__libc_start_main(i64 5678, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !23
  %4 = call i64 @__asm_hlt(), !insn.addr !24
  unreachable, !insn.addr !24
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1270:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !25
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12a0:
  ret i64 0, !insn.addr !26
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  %3 = icmp eq i8 %2, 0, !insn.addr !27
  %4 = icmp eq i1 %3, false, !insn.addr !28
  br i1 %4, label %dec_label_pc_1318, label %dec_label_pc_12ed, !insn.addr !28

dec_label_pc_12ed:                                ; preds = %dec_label_pc_12e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !29
  %6 = icmp eq i64 %5, 0, !insn.addr !29
  br i1 %6, label %dec_label_pc_1307, label %dec_label_pc_12fb, !insn.addr !30

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !31
  %8 = inttoptr i64 %7 to i64*, !insn.addr !32
  call void @__cxa_finalize(i64* %8), !insn.addr !32
  br label %dec_label_pc_1307, !insn.addr !32

dec_label_pc_1307:                                ; preds = %dec_label_pc_12fb, %dec_label_pc_12ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !33
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !34
  ret i64 %9, !insn.addr !35

dec_label_pc_1318:                                ; preds = %dec_label_pc_12e0
  ret i64 %1, !insn.addr !36
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1320:
  %0 = call i64 @register_tm_clones(), !insn.addr !37
  ret i64 %0, !insn.addr !37
}

define i64 @createFileData(i64* %arg1) local_unnamed_addr {
dec_label_pc_1329:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @malloc(i32 24), !insn.addr !38
  %2 = ptrtoint i64* %1 to i64, !insn.addr !38
  %3 = trunc i64 %0 to i32, !insn.addr !39
  %4 = call i64* @malloc(i32 %3), !insn.addr !39
  %5 = ptrtoint i64* %4 to i64, !insn.addr !39
  store i64 %5, i64* %1, align 8, !insn.addr !40
  %6 = add i64 %2, 8, !insn.addr !41
  %7 = inttoptr i64 %6 to i64*, !insn.addr !41
  store i64 0, i64* %7, align 8, !insn.addr !41
  %8 = add i64 %2, 16, !insn.addr !42
  %9 = inttoptr i64 %8 to i64*, !insn.addr !42
  store i64 %0, i64* %9, align 8, !insn.addr !42
  ret i64 %2, !insn.addr !43

; uselistorder directives
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @appendToFileData(i64 %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_137b:
  %.reg2mem = alloca i64, !insn.addr !44
  %0 = add i64 %arg1, 8, !insn.addr !45
  %1 = inttoptr i64 %0 to i64*, !insn.addr !45
  %2 = load i64, i64* %1, align 8, !insn.addr !45
  %3 = add i64 %2, %arg3, !insn.addr !46
  %4 = add i64 %arg1, 16, !insn.addr !47
  %5 = inttoptr i64 %4 to i64*, !insn.addr !47
  %6 = load i64, i64* %5, align 8, !insn.addr !47
  %7 = icmp ult i64 %6, %3, !insn.addr !48
  %8 = icmp eq i1 %7, false, !insn.addr !49
  store i64 %2, i64* %.reg2mem, !insn.addr !49
  br i1 %8, label %dec_label_pc_13e4, label %dec_label_pc_13af, !insn.addr !49

dec_label_pc_13af:                                ; preds = %dec_label_pc_137b
  %9 = mul i64 %6, 2, !insn.addr !50
  store i64 %9, i64* %5, align 8, !insn.addr !51
  %10 = inttoptr i64 %arg1 to i64*, !insn.addr !52
  %11 = trunc i64 %9 to i32, !insn.addr !52
  %12 = call i64* @realloc(i64* %10, i32 %11), !insn.addr !52
  %13 = ptrtoint i64* %12 to i64, !insn.addr !52
  store i64 %13, i64* %10, align 8, !insn.addr !53
  %.pre = load i64, i64* %1, align 8
  store i64 %.pre, i64* %.reg2mem, !insn.addr !53
  br label %dec_label_pc_13e4, !insn.addr !53

dec_label_pc_13e4:                                ; preds = %dec_label_pc_13af, %dec_label_pc_137b
  %.reload = load i64, i64* %.reg2mem, !insn.addr !54
  %14 = add i64 %.reload, %arg1, !insn.addr !55
  %15 = inttoptr i64 %14 to i64*, !insn.addr !56
  %16 = trunc i64 %arg3 to i32, !insn.addr !56
  %17 = call i64* @memcpy(i64* %15, i64* %arg2, i32 %16), !insn.addr !56
  %18 = load i64, i64* %1, align 8, !insn.addr !57
  %19 = add i64 %18, %arg3, !insn.addr !58
  store i64 %19, i64* %1, align 8, !insn.addr !59
  ret i64 %arg1, !insn.addr !60

; uselistorder directives
  uselistorder i64 %9, { 1, 0 }
  uselistorder i64* %1, { 2, 1, 0, 3 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg3, { 0, 2, 1 }
  uselistorder i64 %arg1, { 2, 0, 1, 3, 4 }
}

define i64 @freeFileData(i64 %arg1) local_unnamed_addr {
dec_label_pc_1424:
  %rax.0.reg2mem = alloca i64, !insn.addr !61
  %0 = icmp eq i64 %arg1, 0, !insn.addr !62
  br i1 %0, label %dec_label_pc_1456, label %dec_label_pc_143b, !insn.addr !63

dec_label_pc_143b:                                ; preds = %dec_label_pc_1424
  %1 = inttoptr i64 %arg1 to i64*, !insn.addr !64
  call void @free(i64* %1), !insn.addr !64
  call void @free(i64* %1), !insn.addr !65
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_1456, !insn.addr !65

dec_label_pc_1456:                                ; preds = %dec_label_pc_143b, %dec_label_pc_1424
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !66

; uselistorder directives
  uselistorder void (i64*)* @free, { 1, 0, 2 }
}

define i64 @recoverFile(i64* %arg1) local_unnamed_addr {
dec_label_pc_1459:
  %rax.0.reg2mem = alloca i64, !insn.addr !67
  %.lcssa.reg2mem = alloca i32, !insn.addr !67
  %.reg2mem = alloca i32, !insn.addr !67
  %stack_var_-536 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !69
  %2 = call i32 (i8*, i32, ...) @open(i8* %1, i32 0), !insn.addr !69
  %3 = icmp eq i32 %2, -1, !insn.addr !70
  %4 = icmp eq i1 %3, false, !insn.addr !71
  br i1 %4, label %dec_label_pc_14ba, label %dec_label_pc_14a6, !insn.addr !71

dec_label_pc_14a6:                                ; preds = %dec_label_pc_1459
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !72
  br label %dec_label_pc_15e0, !insn.addr !73

dec_label_pc_14ba:                                ; preds = %dec_label_pc_1459
  %5 = call i64 @createFileData(i64* nonnull @global_var_400), !insn.addr !74
  %6 = call i32 @read(i32 %2, i64* nonnull %stack_var_-536, i32 512), !insn.addr !75
  %7 = icmp eq i32 %6, 0, !insn.addr !76
  %8 = icmp slt i32 %6, 0, !insn.addr !76
  %9 = icmp eq i1 %8, false, !insn.addr !77
  %10 = icmp eq i1 %7, false, !insn.addr !77
  %11 = icmp eq i1 %9, %10, !insn.addr !77
  store i32 %6, i32* %.reg2mem, !insn.addr !77
  store i32 %6, i32* %.lcssa.reg2mem, !insn.addr !77
  br i1 %11, label %dec_label_pc_14cd, label %dec_label_pc_151a, !insn.addr !77

dec_label_pc_14cd:                                ; preds = %dec_label_pc_14ba, %dec_label_pc_14cd
  %.reload = load i32, i32* %.reg2mem
  %12 = sext i32 %.reload to i64, !insn.addr !75
  %13 = call i64 @appendToFileData(i64 %5, i64* nonnull %stack_var_-536, i64 %12), !insn.addr !78
  %14 = call i32 @read(i32 %2, i64* nonnull %stack_var_-536, i32 512), !insn.addr !75
  %15 = icmp eq i32 %14, 0, !insn.addr !76
  %16 = icmp slt i32 %14, 0, !insn.addr !76
  %17 = icmp eq i1 %16, false, !insn.addr !77
  %18 = icmp eq i1 %15, false, !insn.addr !77
  %19 = icmp eq i1 %17, %18, !insn.addr !77
  store i32 %14, i32* %.reg2mem, !insn.addr !77
  store i32 %14, i32* %.lcssa.reg2mem, !insn.addr !77
  br i1 %19, label %dec_label_pc_14cd, label %dec_label_pc_151a, !insn.addr !77

dec_label_pc_151a:                                ; preds = %dec_label_pc_14cd, %dec_label_pc_14ba
  %.lcssa.reload = load i32, i32* %.lcssa.reg2mem
  %20 = icmp eq i32 %.lcssa.reload, -1, !insn.addr !79
  %21 = icmp eq i1 %20, false, !insn.addr !80
  br i1 %21, label %dec_label_pc_1533, label %dec_label_pc_1524, !insn.addr !80

dec_label_pc_1524:                                ; preds = %dec_label_pc_151a
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_201b, i64 0, i64 0)), !insn.addr !81
  br label %dec_label_pc_1533, !insn.addr !81

dec_label_pc_1533:                                ; preds = %dec_label_pc_1524, %dec_label_pc_151a
  %22 = call i32 @close(i32 %2), !insn.addr !82
  %23 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2031, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202e, i64 0, i64 0)), !insn.addr !83
  %24 = icmp eq %_IO_FILE* %23, null, !insn.addr !84
  %25 = icmp eq i1 %24, false, !insn.addr !85
  br i1 %25, label %dec_label_pc_158a, label %dec_label_pc_156a, !insn.addr !85

dec_label_pc_156a:                                ; preds = %dec_label_pc_1533
  call void @perror(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2044, i64 0, i64 0)), !insn.addr !86
  %26 = call i64 @freeFileData(i64 %5), !insn.addr !87
  br label %dec_label_pc_15e0, !insn.addr !88

dec_label_pc_158a:                                ; preds = %dec_label_pc_1533
  %27 = add i64 %5, 8, !insn.addr !89
  %28 = inttoptr i64 %27 to i64*, !insn.addr !89
  %29 = load i64, i64* %28, align 8, !insn.addr !89
  %30 = inttoptr i64 %5 to i64*, !insn.addr !90
  %31 = load i64, i64* %30, align 8, !insn.addr !90
  %32 = inttoptr i64 %31 to i64*, !insn.addr !91
  %33 = trunc i64 %29 to i32, !insn.addr !91
  %34 = call i32 @fwrite(i64* %32, i32 1, i32 %33, %_IO_FILE* %23), !insn.addr !91
  %35 = call i32 @fclose(%_IO_FILE* %23), !insn.addr !92
  %36 = call i32 @puts(i8* getelementptr inbounds ([69 x i8], [69 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !93
  %37 = call i64 @freeFileData(i64 %5), !insn.addr !94
  br label %dec_label_pc_15e0, !insn.addr !94

dec_label_pc_15e0:                                ; preds = %dec_label_pc_158a, %dec_label_pc_156a, %dec_label_pc_14a6
  %38 = call i64 @__readfsqword(i64 40), !insn.addr !95
  %39 = icmp eq i64 %0, %38, !insn.addr !95
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %39, label %dec_label_pc_15f4, label %dec_label_pc_15ef, !insn.addr !96

dec_label_pc_15ef:                                ; preds = %dec_label_pc_15e0
  call void @__stack_chk_fail(), !insn.addr !97
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !97
  br label %dec_label_pc_15f4, !insn.addr !97

dec_label_pc_15f4:                                ; preds = %dec_label_pc_15ef, %dec_label_pc_15e0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !98

; uselistorder directives
  uselistorder %_IO_FILE* %23, { 1, 0, 2 }
  uselistorder i64 %5, { 1, 3, 2, 0, 4 }
  uselistorder i32 %2, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-536, { 1, 2, 0 }
  uselistorder i32* %.reg2mem, { 2, 0, 1 }
  uselistorder i64 (i64)* @freeFileData, { 1, 0 }
  uselistorder i32 (i32, i64*, i32)* @read, { 1, 0, 2 }
  uselistorder i32 512, { 1, 0 }
  uselistorder void (i8*)* @perror, { 2, 1, 0, 3 }
  uselistorder i1 false, { 3, 4, 5, 2, 0, 1, 6, 7, 8 }
  uselistorder label %dec_label_pc_14cd, { 1, 0 }
}

define i64 @printFileOptions() local_unnamed_addr {
dec_label_pc_15f6:
  %0 = call i32 @puts(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_20ad, i64 0, i64 0)), !insn.addr !99
  %1 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_20bf, i64 0, i64 0)), !insn.addr !100
  %2 = call i32 @puts(i8* getelementptr inbounds ([8 x i8], [8 x i8]* @global_var_20d4, i64 0, i64 0)), !insn.addr !101
  %3 = sext i32 %2 to i64, !insn.addr !101
  ret i64 %3, !insn.addr !102
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_162e:
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-284 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !103
  br label %dec_label_pc_164c, !insn.addr !104

dec_label_pc_164c:                                ; preds = %dec_label_pc_1705, %dec_label_pc_162e
  %1 = call i64 @printFileOptions(), !insn.addr !105
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_20dc, i64 0, i64 0)), !insn.addr !106
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20f0, i64 0, i64 0), i64* nonnull %stack_var_-284), !insn.addr !107
  %4 = load i64, i64* %stack_var_-284, align 8, !insn.addr !108
  %5 = trunc i64 %4 to i32, !insn.addr !109
  switch i32 %5, label %dec_label_pc_16f6 [
    i32 1, label %dec_label_pc_169a
    i32 2, label %dec_label_pc_16dd
  ]

dec_label_pc_169a:                                ; preds = %dec_label_pc_164c
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_20f8, i64 0, i64 0)), !insn.addr !110
  %7 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2120, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !111
  %8 = call i64 @recoverFile(i64* nonnull %stack_var_-280), !insn.addr !112
  br label %dec_label_pc_1705, !insn.addr !113

dec_label_pc_16dd:                                ; preds = %dec_label_pc_164c
  %9 = call i32 @puts(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2128, i64 0, i64 0)), !insn.addr !114
  call void @exit(i32 0), !insn.addr !115
  unreachable, !insn.addr !115

dec_label_pc_16f6:                                ; preds = %dec_label_pc_164c
  %10 = call i32 @puts(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2148, i64 0, i64 0)), !insn.addr !116
  br label %dec_label_pc_1705, !insn.addr !116

dec_label_pc_1705:                                ; preds = %dec_label_pc_16f6, %dec_label_pc_169a
  br label %dec_label_pc_164c, !insn.addr !117

; uselistorder directives
  uselistorder i64* %stack_var_-284, { 1, 0 }
  uselistorder i64* %stack_var_-280, { 1, 0 }
  uselistorder i32 0, { 2, 3, 4, 0, 1, 5 }
  uselistorder i32 (i8*)* @puts, { 5, 4, 3, 2, 1, 0, 6 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 9, 10, 7, 8, 3, 4, 5, 6, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 0, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 35, 36, 37, 2, 1, 38, 33, 34 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_170c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !118

; uselistorder directives
  uselistorder i32 1, { 1, 8, 11, 10, 9, 12, 4, 3, 2, 5, 6, 0, 13, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4404}
!7 = !{i64 4420}
!8 = !{i64 4436}
!9 = !{i64 4452}
!10 = !{i64 4468}
!11 = !{i64 4484}
!12 = !{i64 4500}
!13 = !{i64 4516}
!14 = !{i64 4532}
!15 = !{i64 4548}
!16 = !{i64 4564}
!17 = !{i64 4580}
!18 = !{i64 4596}
!19 = !{i64 4612}
!20 = !{i64 4628}
!21 = !{i64 4644}
!22 = !{i64 4660}
!23 = !{i64 4703}
!24 = !{i64 4709}
!25 = !{i64 4760}
!26 = !{i64 4824}
!27 = !{i64 4836}
!28 = !{i64 4843}
!29 = !{i64 4846}
!30 = !{i64 4857}
!31 = !{i64 4859}
!32 = !{i64 4866}
!33 = !{i64 4871}
!34 = !{i64 4876}
!35 = !{i64 4884}
!36 = !{i64 4888}
!37 = !{i64 4900}
!38 = !{i64 4926}
!39 = !{i64 4942}
!40 = !{i64 4954}
!41 = !{i64 4961}
!42 = !{i64 4977}
!43 = !{i64 4986}
!44 = !{i64 4987}
!45 = !{i64 5015}
!46 = !{i64 5023}
!47 = !{i64 5030}
!48 = !{i64 5034}
!49 = !{i64 5037}
!50 = !{i64 5047}
!51 = !{i64 5055}
!52 = !{i64 5080}
!53 = !{i64 5089}
!54 = !{i64 5103}
!55 = !{i64 5107}
!56 = !{i64 5125}
!57 = !{i64 5134}
!58 = !{i64 5142}
!59 = !{i64 5149}
!60 = !{i64 5155}
!61 = !{i64 5156}
!62 = !{i64 5172}
!63 = !{i64 5177}
!64 = !{i64 5189}
!65 = !{i64 5201}
!66 = !{i64 5208}
!67 = !{i64 5209}
!68 = !{i64 5231}
!69 = !{i64 5266}
!70 = !{i64 5277}
!71 = !{i64 5284}
!72 = !{i64 5296}
!73 = !{i64 5301}
!74 = !{i64 5311}
!75 = !{i64 5380}
!76 = !{i64 5392}
!77 = !{i64 5400}
!78 = !{i64 5352}
!79 = !{i64 5402}
!80 = !{i64 5410}
!81 = !{i64 5422}
!82 = !{i64 5435}
!83 = !{i64 5460}
!84 = !{i64 5472}
!85 = !{i64 5480}
!86 = !{i64 5492}
!87 = !{i64 5507}
!88 = !{i64 5512}
!89 = !{i64 5521}
!90 = !{i64 5532}
!91 = !{i64 5550}
!92 = !{i64 5565}
!93 = !{i64 5580}
!94 = !{i64 5595}
!95 = !{i64 5604}
!96 = !{i64 5613}
!97 = !{i64 5615}
!98 = !{i64 5621}
!99 = !{i64 5640}
!100 = !{i64 5655}
!101 = !{i64 5670}
!102 = !{i64 5677}
!103 = !{i64 5693}
!104 = !{i64 5706}
!105 = !{i64 5713}
!106 = !{i64 5733}
!107 = !{i64 5763}
!108 = !{i64 5768}
!109 = !{i64 5774}
!110 = !{i64 5801}
!111 = !{i64 5831}
!112 = !{i64 5846}
!113 = !{i64 5851}
!114 = !{i64 5863}
!115 = !{i64 5873}
!116 = !{i64 5888}
!117 = !{i64 5893}
!118 = !{i64 5912}
