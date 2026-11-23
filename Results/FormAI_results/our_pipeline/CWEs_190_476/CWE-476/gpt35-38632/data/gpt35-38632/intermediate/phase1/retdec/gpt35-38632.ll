source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [21 x i8] c"Failed to open file!\00"
@global_var_201b = constant [6 x i8] c"%d %d\00"
@global_var_2021 = constant [9 x i8] c"%d %d %d\00"
@global_var_202c = constant [7 x i8] c"%d %d\0A\00"
@global_var_2033 = constant [10 x i8] c"%d %d %d\0A\00"
@global_var_203d = constant [18 x i8] c"example_image.txt\00"
@global_var_204f = constant [19 x i8] c"inverted_image.txt\00"
@global_var_2062 = constant [30 x i8] c"Image converted successfully!\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"w\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"r\00"
@global_var_202a = constant [2 x i8] c"w\00"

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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10d0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64* @function_1110(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1120(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define %_IO_FILE* @function_1140(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define void @function_1150(i32 %status) local_unnamed_addr {
dec_label_pc_1150:
  call void @exit(i32 %status), !insn.addr !15
  ret void, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5925, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @create_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1249:
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = trunc i64 %arg2 to i32, !insn.addr !32
  %2 = call i64* @malloc(i32 16), !insn.addr !33
  %3 = ptrtoint i64* %2 to i64, !insn.addr !33
  %4 = bitcast i64* %2 to i32*, !insn.addr !34
  store i32 %0, i32* %4, align 4, !insn.addr !34
  %5 = add i64 %3, 4, !insn.addr !35
  %6 = inttoptr i64 %5 to i32*, !insn.addr !35
  store i32 %1, i32* %6, align 4, !insn.addr !35
  %sext = mul i64 %arg1, 4294967296
  %7 = ashr exact i64 %sext, 32, !insn.addr !36
  %sext1 = mul i64 %arg2, 4294967296
  %8 = ashr exact i64 %sext1, 32, !insn.addr !37
  %narrow = mul nsw i64 %8, %7
  %9 = trunc i64 %narrow to i32
  %10 = mul i32 %9, 12, !insn.addr !38
  %11 = call i64* @malloc(i32 %10), !insn.addr !38
  %12 = ptrtoint i64* %11 to i64, !insn.addr !38
  %13 = add i64 %3, 8, !insn.addr !39
  %14 = inttoptr i64 %13 to i64*, !insn.addr !39
  store i64 %12, i64* %14, align 8, !insn.addr !39
  %15 = call i64* @memset(i64* %11, i32 0, i32 %10), !insn.addr !40
  ret i64 %3, !insn.addr !41

; uselistorder directives
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @load_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_12e5:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %storemerge5.reg2mem = alloca i32, !insn.addr !42
  %.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !44
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !45
  %4 = icmp eq i1 %3, false, !insn.addr !46
  br i1 %4, label %dec_label_pc_133e, label %dec_label_pc_1325, !insn.addr !46

dec_label_pc_1325:                                ; preds = %dec_label_pc_12e5
  %5 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2006, i64 0, i64 0)), !insn.addr !47
  call void @exit(i32 1), !insn.addr !48
  unreachable, !insn.addr !48

dec_label_pc_133e:                                ; preds = %dec_label_pc_12e5
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_201b, i64 0, i64 0), i64* nonnull %stack_var_-44, i64* nonnull %stack_var_-40), !insn.addr !49
  %7 = load i64, i64* %stack_var_-40, align 8, !insn.addr !50
  %8 = load i64, i64* %stack_var_-44, align 8, !insn.addr !51
  %9 = and i64 %7, 4294967295, !insn.addr !52
  %10 = and i64 %8, 4294967295, !insn.addr !53
  %11 = call i64 @create_image(i64 %10, i64 %9), !insn.addr !54
  %12 = load i64, i64* %stack_var_-44, align 8, !insn.addr !55
  %13 = load i64, i64* %stack_var_-40, align 8, !insn.addr !56
  %sext3 = mul i64 %13, 4294967296
  %14 = ashr exact i64 %sext3, 32, !insn.addr !57
  %sext24 = mul i64 %12, 4294967296
  %15 = ashr exact i64 %sext24, 32, !insn.addr !57
  %16 = mul nsw i64 %14, %15, !insn.addr !57
  %17 = and i64 %16, 4294967295, !insn.addr !57
  %18 = icmp eq i64 %17, 0, !insn.addr !58
  br i1 %18, label %dec_label_pc_1413, label %dec_label_pc_137d.lr.ph, !insn.addr !58

dec_label_pc_137d.lr.ph:                          ; preds = %dec_label_pc_133e
  %19 = add i64 %11, 8, !insn.addr !59
  %20 = inttoptr i64 %19 to i64*, !insn.addr !59
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_137d

dec_label_pc_137d:                                ; preds = %dec_label_pc_137d.lr.ph, %dec_label_pc_137d
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %21 = load i64, i64* %20, align 8, !insn.addr !59
  %22 = mul nsw i64 %.reload, 12, !insn.addr !60
  %23 = add i64 %21, %22, !insn.addr !61
  %24 = add i64 %23, 8, !insn.addr !62
  %25 = add i64 %23, 4, !insn.addr !63
  %26 = inttoptr i64 %23 to i64*, !insn.addr !64
  %27 = inttoptr i64 %25 to i64*, !insn.addr !64
  %28 = inttoptr i64 %24 to i64*, !insn.addr !64
  %29 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2021, i64 0, i64 0), i64* %26, i64* %27, i64* %28), !insn.addr !64
  %30 = add i32 %storemerge5.reload, 1, !insn.addr !65
  %31 = load i64, i64* %stack_var_-44, align 8, !insn.addr !55
  %32 = load i64, i64* %stack_var_-40, align 8, !insn.addr !56
  %sext = mul i64 %32, 4294967296
  %33 = ashr exact i64 %sext, 32, !insn.addr !57
  %sext2 = mul i64 %31, 4294967296
  %34 = ashr exact i64 %sext2, 32, !insn.addr !57
  %35 = mul nsw i64 %33, %34, !insn.addr !57
  %36 = and i64 %35, 4294967295, !insn.addr !57
  %37 = sext i32 %30 to i64, !insn.addr !58
  %38 = icmp sgt i64 %36, %37, !insn.addr !58
  store i64 %37, i64* %.reg2mem, !insn.addr !58
  store i32 %30, i32* %storemerge5.reg2mem, !insn.addr !58
  br i1 %38, label %dec_label_pc_137d, label %dec_label_pc_1413, !insn.addr !58

dec_label_pc_1413:                                ; preds = %dec_label_pc_137d, %dec_label_pc_133e
  %39 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !66
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %41 = icmp eq i64 %0, %40, !insn.addr !67
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %41, label %dec_label_pc_1437, label %dec_label_pc_1432, !insn.addr !68

dec_label_pc_1432:                                ; preds = %dec_label_pc_1413
  call void @__stack_chk_fail(), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_1437, !insn.addr !69

dec_label_pc_1437:                                ; preds = %dec_label_pc_1432, %dec_label_pc_1413
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64* %stack_var_-40, { 2, 0, 3, 1 }
  uselistorder i64* %stack_var_-44, { 2, 0, 3, 1 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge5.reg2mem, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_137d, { 1, 0 }
}

define i64 @save_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1439:
  %0 = alloca i64
  %storemerge2.reg2mem = alloca i32, !insn.addr !71
  %.reg2mem = alloca i64, !insn.addr !71
  %1 = load i64, i64* %0
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !72
  %3 = call %_IO_FILE* @fopen(i8* %2, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_202a, i64 0, i64 0)), !insn.addr !72
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !73
  %5 = icmp eq i1 %4, false, !insn.addr !74
  br i1 %5, label %dec_label_pc_1487, label %dec_label_pc_146e, !insn.addr !74

dec_label_pc_146e:                                ; preds = %dec_label_pc_1439
  %6 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2006, i64 0, i64 0)), !insn.addr !75
  call void @exit(i32 1), !insn.addr !76
  unreachable, !insn.addr !76

dec_label_pc_1487:                                ; preds = %dec_label_pc_1439
  %7 = trunc i64 %1 to i32
  %8 = add i64 %arg1, 4, !insn.addr !77
  %9 = inttoptr i64 %8 to i32*, !insn.addr !77
  %10 = load i32, i32* %9, align 4, !insn.addr !77
  %11 = zext i32 %10 to i64, !insn.addr !77
  %12 = and i64 %1, 4294967295, !insn.addr !78
  %13 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_202c, i64 0, i64 0), i64 %12, i64 %11), !insn.addr !79
  %14 = load i32, i32* %9, align 4, !insn.addr !80
  %15 = mul i32 %14, %7, !insn.addr !81
  %16 = icmp eq i32 %15, 0, !insn.addr !82
  br i1 %16, label %dec_label_pc_1552, label %dec_label_pc_14b8.lr.ph, !insn.addr !82

dec_label_pc_14b8.lr.ph:                          ; preds = %dec_label_pc_1487
  %17 = add i64 %arg1, 8, !insn.addr !83
  %18 = inttoptr i64 %17 to i64*, !insn.addr !83
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge2.reg2mem
  br label %dec_label_pc_14b8

dec_label_pc_14b8:                                ; preds = %dec_label_pc_14b8.lr.ph, %dec_label_pc_14b8
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %19 = load i64, i64* %18, align 8, !insn.addr !83
  %20 = mul nsw i64 %.reload, 12, !insn.addr !84
  %21 = add i64 %19, %20, !insn.addr !85
  %22 = add i64 %21, 8, !insn.addr !86
  %23 = inttoptr i64 %22 to i32*, !insn.addr !86
  %24 = load i32, i32* %23, align 4, !insn.addr !86
  %25 = add i64 %21, 4, !insn.addr !87
  %26 = inttoptr i64 %25 to i32*, !insn.addr !87
  %27 = load i32, i32* %26, align 4, !insn.addr !87
  %28 = zext i32 %27 to i64, !insn.addr !87
  %29 = inttoptr i64 %21 to i32*, !insn.addr !88
  %30 = load i32, i32* %29, align 4, !insn.addr !88
  %31 = zext i32 %30 to i64, !insn.addr !88
  %32 = zext i32 %24 to i64, !insn.addr !89
  %33 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2033, i64 0, i64 0), i64 %31, i64 %28, i64 %32), !insn.addr !90
  %34 = add i32 %storemerge2.reload, 1, !insn.addr !91
  %35 = load i32, i32* %9, align 4, !insn.addr !80
  %36 = mul i32 %35, %7, !insn.addr !81
  %37 = zext i32 %36 to i64, !insn.addr !81
  %38 = sext i32 %34 to i64, !insn.addr !82
  %39 = icmp slt i64 %38, %37, !insn.addr !82
  store i64 %38, i64* %.reg2mem, !insn.addr !82
  store i32 %34, i32* %storemerge2.reg2mem, !insn.addr !82
  br i1 %39, label %dec_label_pc_14b8, label %dec_label_pc_1552, !insn.addr !82

dec_label_pc_1552:                                ; preds = %dec_label_pc_14b8, %dec_label_pc_1487
  %40 = call i32 @fclose(%_IO_FILE* %3), !insn.addr !92
  %41 = sext i32 %40 to i64, !insn.addr !92
  ret i64 %41, !insn.addr !93

; uselistorder directives
  uselistorder i32* %9, { 1, 0, 2 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i64 4294967295, { 0, 2, 1, 3, 4 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_14b8, { 1, 0 }
}

define i64 @get_pixel(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1561:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 8, !insn.addr !94
  %3 = inttoptr i64 %2 to i64*, !insn.addr !94
  %4 = load i64, i64* %3, align 8, !insn.addr !94
  %5 = mul i64 %1, %arg3, !insn.addr !95
  %6 = add i64 %5, %arg2, !insn.addr !96
  %sext = mul i64 %6, 4294967296
  %7 = ashr exact i64 %sext, 32, !insn.addr !97
  %8 = mul nsw i64 %7, 12, !insn.addr !98
  %9 = add i64 %8, %4, !insn.addr !99
  %10 = inttoptr i64 %9 to i64*, !insn.addr !100
  %11 = load i64, i64* %10, align 8, !insn.addr !100
  ret i64 %11, !insn.addr !101
}

define i64 @set_pixel(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_15b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = trunc i64 %arg5 to i32, !insn.addr !102
  %3 = add i64 %arg1, 8, !insn.addr !103
  %4 = inttoptr i64 %3 to i64*, !insn.addr !103
  %5 = load i64, i64* %4, align 8, !insn.addr !103
  %6 = mul i64 %1, %arg3, !insn.addr !104
  %7 = add i64 %6, %arg2, !insn.addr !105
  %sext = mul i64 %7, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !106
  %9 = mul nsw i64 %8, 12, !insn.addr !107
  %10 = add i64 %9, %5, !insn.addr !108
  %11 = inttoptr i64 %10 to i64*, !insn.addr !109
  store i64 %arg4, i64* %11, align 8, !insn.addr !109
  %12 = add i64 %10, 8, !insn.addr !110
  %13 = inttoptr i64 %12 to i32*, !insn.addr !110
  store i32 %2, i32* %13, align 4, !insn.addr !110
  ret i64 %10, !insn.addr !111

; uselistorder directives
  uselistorder i64 %10, { 2, 1, 0 }
  uselistorder i64 32, { 0, 1, 4, 5, 2, 3, 6, 7 }
}

define i64 @invert_colors(i64 %arg1) local_unnamed_addr {
dec_label_pc_1613:
  %0 = alloca i64
  %.lcssa.reg2mem = alloca i64, !insn.addr !112
  %storemerge1.reg2mem = alloca i32, !insn.addr !112
  %.reg2mem = alloca i64, !insn.addr !112
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = add i64 %arg1, 4, !insn.addr !113
  %4 = inttoptr i64 %3 to i32*, !insn.addr !113
  %5 = load i32, i32* %4, align 4, !insn.addr !113
  %6 = mul i32 %5, %2, !insn.addr !114
  %7 = icmp eq i32 %6, 0, !insn.addr !115
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !115
  br i1 %7, label %dec_label_pc_1721, label %dec_label_pc_162b.lr.ph, !insn.addr !115

dec_label_pc_162b.lr.ph:                          ; preds = %dec_label_pc_1613
  %8 = bitcast i64* %rdi to i32*
  %9 = add i64 %arg1, 8, !insn.addr !116
  %10 = inttoptr i64 %9 to i64*, !insn.addr !116
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_162b

dec_label_pc_162b:                                ; preds = %dec_label_pc_162b.lr.ph, %dec_label_pc_162b
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %11 = load i64, i64* %10, align 8, !insn.addr !116
  %12 = mul nsw i64 %.reload, 12, !insn.addr !117
  %13 = add i64 %11, %12, !insn.addr !118
  %14 = inttoptr i64 %13 to i32*, !insn.addr !119
  %15 = load i32, i32* %14, align 4, !insn.addr !119
  %16 = sub i32 255, %15, !insn.addr !120
  store i32 %16, i32* %14, align 4, !insn.addr !121
  %17 = load i64, i64* %10, align 8, !insn.addr !122
  %18 = add nsw i64 %12, 4, !insn.addr !123
  %19 = add i64 %18, %17, !insn.addr !124
  %20 = inttoptr i64 %19 to i32*, !insn.addr !124
  %21 = load i32, i32* %20, align 4, !insn.addr !124
  %22 = sub i32 255, %21, !insn.addr !125
  store i32 %22, i32* %20, align 4, !insn.addr !126
  %23 = load i64, i64* %10, align 8, !insn.addr !127
  %24 = add nsw i64 %12, 8, !insn.addr !128
  %25 = add i64 %24, %23, !insn.addr !129
  %26 = inttoptr i64 %25 to i32*, !insn.addr !129
  %27 = load i32, i32* %26, align 4, !insn.addr !129
  %28 = sub i32 255, %27, !insn.addr !130
  store i32 %28, i32* %26, align 4, !insn.addr !131
  %29 = add i32 %storemerge1.reload, 1, !insn.addr !132
  %30 = load i32, i32* %8, align 8, !insn.addr !133
  %31 = load i32, i32* %4, align 4, !insn.addr !113
  %32 = mul i32 %31, %30, !insn.addr !114
  %33 = zext i32 %32 to i64, !insn.addr !114
  %34 = sext i32 %29 to i64, !insn.addr !115
  %35 = icmp slt i64 %34, %33, !insn.addr !115
  store i64 %34, i64* %.reg2mem, !insn.addr !115
  store i32 %29, i32* %storemerge1.reg2mem, !insn.addr !115
  store i64 %33, i64* %.lcssa.reg2mem, !insn.addr !115
  br i1 %35, label %dec_label_pc_162b, label %dec_label_pc_1721, !insn.addr !115

dec_label_pc_1721:                                ; preds = %dec_label_pc_162b, %dec_label_pc_1613
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !134

; uselistorder directives
  uselistorder i64 %12, { 1, 2, 0 }
  uselistorder i32* %4, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i32 0, { 0, 3, 1, 4, 2, 5 }
  uselistorder label %dec_label_pc_162b, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1725:
  %0 = call i64 @load_image(i64 ptrtoint ([18 x i8]* @global_var_203d to i64)), !insn.addr !135
  %1 = call i64 @invert_colors(i64 %0), !insn.addr !136
  %2 = call i64 @save_image(i64 %0, i64 ptrtoint ([19 x i8]* @global_var_204f to i64)), !insn.addr !137
  %3 = call i32 @puts(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2062, i64 0, i64 0)), !insn.addr !138
  ret i64 0, !insn.addr !139

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 0, { 5, 16, 17, 1, 0, 18, 19, 2, 20, 21, 6, 7, 22, 23, 3, 11, 24, 25, 26, 27, 8, 9, 29, 10, 4, 30, 12, 13, 14, 15, 28 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_177c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !140

; uselistorder directives
  uselistorder i32 1, { 5, 21, 17, 8, 7, 6, 4, 3, 2, 22, 15, 10, 9, 1, 23, 16, 19, 18, 13, 12, 11, 0, 20, 14 }
}

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4693}
!32 = !{i64 4696}
!33 = !{i64 4704}
!34 = !{i64 4720}
!35 = !{i64 4729}
!36 = !{i64 4735}
!37 = !{i64 4741}
!38 = !{i64 4763}
!39 = !{i64 4775}
!40 = !{i64 4826}
!41 = !{i64 4836}
!42 = !{i64 4837}
!43 = !{i64 4853}
!44 = !{i64 4885}
!45 = !{i64 4894}
!46 = !{i64 4899}
!47 = !{i64 4911}
!48 = !{i64 4921}
!49 = !{i64 4953}
!50 = !{i64 4958}
!51 = !{i64 4961}
!52 = !{i64 4964}
!53 = !{i64 4966}
!54 = !{i64 4968}
!55 = !{i64 5121}
!56 = !{i64 5124}
!57 = !{i64 5127}
!58 = !{i64 5133}
!59 = !{i64 4993}
!60 = !{i64 5012}
!61 = !{i64 5016}
!62 = !{i64 5019}
!63 = !{i64 5053}
!64 = !{i64 5112}
!65 = !{i64 5117}
!66 = !{i64 5146}
!67 = !{i64 5159}
!68 = !{i64 5168}
!69 = !{i64 5170}
!70 = !{i64 5176}
!71 = !{i64 5177}
!72 = !{i64 5214}
!73 = !{i64 5223}
!74 = !{i64 5228}
!75 = !{i64 5240}
!76 = !{i64 5250}
!77 = !{i64 5259}
!78 = !{i64 5266}
!79 = !{i64 5287}
!80 = !{i64 5443}
!81 = !{i64 5446}
!82 = !{i64 5452}
!83 = !{i64 5308}
!84 = !{i64 5327}
!85 = !{i64 5331}
!86 = !{i64 5334}
!87 = !{i64 5367}
!88 = !{i64 5400}
!89 = !{i64 5406}
!90 = !{i64 5424}
!91 = !{i64 5429}
!92 = !{i64 5465}
!93 = !{i64 5472}
!94 = !{i64 5495}
!95 = !{i64 5505}
!96 = !{i64 5514}
!97 = !{i64 5516}
!98 = !{i64 5528}
!99 = !{i64 5532}
!100 = !{i64 5535}
!101 = !{i64 5559}
!102 = !{i64 5581}
!103 = !{i64 5595}
!104 = !{i64 5605}
!105 = !{i64 5614}
!106 = !{i64 5616}
!107 = !{i64 5628}
!108 = !{i64 5632}
!109 = !{i64 5639}
!110 = !{i64 5645}
!111 = !{i64 5650}
!112 = !{i64 5651}
!113 = !{i64 5906}
!114 = !{i64 5909}
!115 = !{i64 5915}
!116 = !{i64 5679}
!117 = !{i64 5698}
!118 = !{i64 5702}
!119 = !{i64 5705}
!120 = !{i64 5742}
!121 = !{i64 5744}
!122 = !{i64 5750}
!123 = !{i64 5773}
!124 = !{i64 5776}
!125 = !{i64 5814}
!126 = !{i64 5816}
!127 = !{i64 5823}
!128 = !{i64 5846}
!129 = !{i64 5849}
!130 = !{i64 5887}
!131 = !{i64 5889}
!132 = !{i64 5892}
!133 = !{i64 5900}
!134 = !{i64 5924}
!135 = !{i64 5947}
!136 = !{i64 5963}
!137 = !{i64 5985}
!138 = !{i64 6000}
!139 = !{i64 6011}
!140 = !{i64 6024}
