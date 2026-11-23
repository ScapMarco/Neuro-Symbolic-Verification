source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [20 x i8] c"Unable to open file\00"
@global_var_201f = constant [4 x i8] c"%2s\00"
@global_var_2023 = constant [3 x i8] c"P6\00"
@global_var_2026 = constant [26 x i8] c"Unsupported image format\0A\00"
@global_var_2040 = constant [9 x i8] c"%d %d %d\00"
@global_var_2049 = constant [3 x i8] c"wb\00"
@global_var_204c = constant [20 x i8] c"Unable to save file\00"
@global_var_2060 = constant [14 x i8] c"P6\0A%d %d\0A255\0A\00"
@global_var_2070 = constant [36 x i8] c"Usage: %s <input.ppm> <output.ppm>\0A\00"
@global_var_2098 = constant [47 x i8] c"Image processing complete. Output saved to %s\0A\00"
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

define void @function_1100(i64* %d) local_unnamed_addr {
dec_label_pc_1100:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1110(i64* %ptr) local_unnamed_addr {
dec_label_pc_1110:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1120(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1140(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1170(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fgetc(%_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1180(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1190(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11a0(i32 %size) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define %_IO_FILE* @function_11b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define void @function_11c0(i8* %s) local_unnamed_addr {
dec_label_pc_11c0:
  call void @perror(i8* %s), !insn.addr !18
  ret void, !insn.addr !18
}

define i32 @function_11d0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 5674, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 16400, !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !24
  %3 = icmp eq i8 %2, 0, !insn.addr !24
  %4 = icmp eq i1 %3, false, !insn.addr !25
  br i1 %4, label %dec_label_pc_12b8, label %dec_label_pc_128d, !insn.addr !25

dec_label_pc_128d:                                ; preds = %dec_label_pc_1280
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !26
  br i1 %6, label %dec_label_pc_12a7, label %dec_label_pc_129b, !insn.addr !27

dec_label_pc_129b:                                ; preds = %dec_label_pc_128d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !28
  %8 = inttoptr i64 %7 to i64*, !insn.addr !29
  call void @__cxa_finalize(i64* %8), !insn.addr !29
  br label %dec_label_pc_12a7, !insn.addr !29

dec_label_pc_12a7:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !30
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @load_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c9:
  %rax.1.reg2mem = alloca i64, !insn.addr !35
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-52 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-19 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !37
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !37
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !38
  %4 = icmp eq i1 %3, false, !insn.addr !39
  br i1 %4, label %dec_label_pc_1322, label %dec_label_pc_1309, !insn.addr !39

dec_label_pc_1309:                                ; preds = %dec_label_pc_12c9
  call void @perror(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1445, !insn.addr !41

dec_label_pc_1322:                                ; preds = %dec_label_pc_12c9
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_201f, i64 0, i64 0), i64* nonnull %stack_var_-19), !insn.addr !42
  %6 = bitcast i64* %stack_var_-19 to i8*, !insn.addr !43
  %7 = call i32 @strcmp(i8* nonnull %6, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2023, i64 0, i64 0)), !insn.addr !43
  %8 = icmp eq i32 %7, 0, !insn.addr !44
  br i1 %8, label %dec_label_pc_1394, label %dec_label_pc_135b, !insn.addr !45

dec_label_pc_135b:                                ; preds = %dec_label_pc_1322
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !46
  %10 = call i32 @fwrite(i64* bitcast ([26 x i8]* @global_var_2026 to i64*), i32 1, i32 25, %_IO_FILE* %9), !insn.addr !47
  %11 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1445, !insn.addr !49

dec_label_pc_1394:                                ; preds = %dec_label_pc_1322
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2040, i64 0, i64 0), i64* nonnull %stack_var_-52, i64* nonnull %stack_var_-48, i64* nonnull %stack_var_-44), !insn.addr !50
  %13 = call i32 @fgetc(%_IO_FILE* %2), !insn.addr !51
  %14 = call i64* @malloc(i32 16), !insn.addr !52
  %15 = ptrtoint i64* %14 to i64, !insn.addr !52
  %16 = load i64, i64* %stack_var_-52, align 8, !insn.addr !53
  %17 = trunc i64 %16 to i32, !insn.addr !53
  %18 = bitcast i64* %14 to i32*, !insn.addr !54
  store i32 %17, i32* %18, align 4, !insn.addr !54
  %19 = load i64, i64* %stack_var_-48, align 8, !insn.addr !55
  %20 = trunc i64 %19 to i32, !insn.addr !55
  %21 = add i64 %15, 4, !insn.addr !56
  %22 = inttoptr i64 %21 to i32*, !insn.addr !56
  store i32 %20, i32* %22, align 4, !insn.addr !56
  %23 = load i64, i64* %stack_var_-52, align 8, !insn.addr !57
  %24 = load i64, i64* %stack_var_-48, align 8, !insn.addr !58
  %sext = mul i64 %24, 4294967296
  %25 = ashr exact i64 %sext, 32, !insn.addr !59
  %sext2 = mul i64 %23, 4294967296
  %26 = ashr exact i64 %sext2, 32, !insn.addr !59
  %27 = mul nsw i64 %25, %26, !insn.addr !59
  %28 = trunc i64 %27 to i32
  %29 = mul i32 %28, 3, !insn.addr !60
  %30 = call i64* @malloc(i32 %29), !insn.addr !60
  %31 = ptrtoint i64* %30 to i64, !insn.addr !60
  %32 = add i64 %15, 8, !insn.addr !61
  %33 = inttoptr i64 %32 to i64*, !insn.addr !61
  store i64 %31, i64* %33, align 8, !insn.addr !61
  %34 = load i64, i64* %stack_var_-52, align 8, !insn.addr !62
  %35 = load i64, i64* %stack_var_-48, align 8, !insn.addr !63
  %sext4 = mul i64 %35, 4294967296
  %36 = ashr exact i64 %sext4, 32, !insn.addr !64
  %sext5 = mul i64 %34, 4294967296
  %37 = ashr exact i64 %sext5, 32, !insn.addr !64
  %38 = mul nsw i64 %36, %37, !insn.addr !64
  %39 = trunc i64 %38 to i32, !insn.addr !64
  %40 = call i32 @fread(i64* %30, i32 3, i32 %39, %_IO_FILE* %2), !insn.addr !65
  %41 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !66
  store i64 %15, i64* %rax.0.reg2mem, !insn.addr !67
  br label %dec_label_pc_1445, !insn.addr !67

dec_label_pc_1445:                                ; preds = %dec_label_pc_1394, %dec_label_pc_135b, %dec_label_pc_1309
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %42 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %43 = icmp eq i64 %0, %42, !insn.addr !68
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !69
  br i1 %43, label %dec_label_pc_1459, label %dec_label_pc_1454, !insn.addr !69

dec_label_pc_1454:                                ; preds = %dec_label_pc_1445
  call void @__stack_chk_fail(), !insn.addr !70
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !70
  br label %dec_label_pc_1459, !insn.addr !70

dec_label_pc_1459:                                ; preds = %dec_label_pc_1454, %dec_label_pc_1445
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !71

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 2, 1, 4, 3, 0, 5, 6 }
  uselistorder i64* %stack_var_-19, { 1, 0 }
  uselistorder i64* %stack_var_-48, { 1, 2, 3, 0 }
  uselistorder i64* %stack_var_-52, { 1, 2, 3, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @save_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_145b:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64, !insn.addr !72
  %1 = load i64, i64* %0
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !73
  %3 = call %_IO_FILE* @fopen(i8* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2049, i64 0, i64 0)), !insn.addr !73
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !74
  %5 = icmp eq i1 %4, false, !insn.addr !75
  br i1 %5, label %dec_label_pc_14a1, label %dec_label_pc_1490, !insn.addr !75

dec_label_pc_1490:                                ; preds = %dec_label_pc_145b
  call void @perror(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_204c, i64 0, i64 0)), !insn.addr !76
  store i64 ptrtoint (i32* @0 to i64), i64* %storemerge.reg2mem, !insn.addr !77
  br label %dec_label_pc_14fe, !insn.addr !77

dec_label_pc_14a1:                                ; preds = %dec_label_pc_145b
  %6 = trunc i64 %1 to i32
  %7 = add i64 %arg2, 4, !insn.addr !78
  %8 = inttoptr i64 %7 to i32*, !insn.addr !78
  %9 = load i32, i32* %8, align 4, !insn.addr !78
  %10 = zext i32 %9 to i64, !insn.addr !78
  %11 = and i64 %1, 4294967295, !insn.addr !79
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2060, i64 0, i64 0), i64 %11, i64 %10), !insn.addr !80
  %13 = load i32, i32* %8, align 4, !insn.addr !81
  %14 = mul i32 %13, %6, !insn.addr !82
  %15 = add i64 %arg2, 8, !insn.addr !83
  %16 = inttoptr i64 %15 to i64*, !insn.addr !83
  %17 = load i64, i64* %16, align 8, !insn.addr !83
  %18 = inttoptr i64 %17 to i64*, !insn.addr !84
  %19 = call i32 @fwrite(i64* %18, i32 3, i32 %14, %_IO_FILE* %3), !insn.addr !84
  %20 = call i32 @fclose(%_IO_FILE* %3), !insn.addr !85
  %21 = sext i32 %20 to i64, !insn.addr !85
  store i64 %21, i64* %storemerge.reg2mem, !insn.addr !85
  br label %dec_label_pc_14fe, !insn.addr !85

dec_label_pc_14fe:                                ; preds = %dec_label_pc_14a1, %dec_label_pc_1490
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !86

; uselistorder directives
  uselistorder %_IO_FILE* %3, { 1, 0, 2, 3 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder i32 3, { 0, 2, 1 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
}

define i64 @invert_colors(i64 %arg1) local_unnamed_addr {
dec_label_pc_1500:
  %0 = alloca i64
  %.lcssa.reg2mem = alloca i64, !insn.addr !87
  %storemerge1.reg2mem = alloca i32, !insn.addr !87
  %.reg2mem = alloca i64, !insn.addr !87
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = add i64 %arg1, 4, !insn.addr !88
  %4 = inttoptr i64 %3 to i32*, !insn.addr !88
  %5 = load i32, i32* %4, align 4, !insn.addr !88
  %6 = mul i32 %5, %2, !insn.addr !89
  %7 = icmp eq i32 %6, 0, !insn.addr !90
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !90
  br i1 %7, label %dec_label_pc_15f0, label %dec_label_pc_1518.lr.ph, !insn.addr !90

dec_label_pc_1518.lr.ph:                          ; preds = %dec_label_pc_1500
  %8 = bitcast i64* %rdi to i32*
  %9 = add i64 %arg1, 8, !insn.addr !91
  %10 = inttoptr i64 %9 to i64*, !insn.addr !91
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_1518

dec_label_pc_1518:                                ; preds = %dec_label_pc_1518.lr.ph, %dec_label_pc_1518
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %11 = load i64, i64* %10, align 8, !insn.addr !91
  %12 = mul nsw i64 %.reload, 3, !insn.addr !92
  %13 = add i64 %11, %12, !insn.addr !93
  %14 = inttoptr i64 %13 to i8*, !insn.addr !94
  %15 = load i8, i8* %14, align 1, !insn.addr !94
  %16 = sub i8 0, %15
  %17 = sub i8 %16, 1
  store i8 %17, i8* %14, align 1, !insn.addr !95
  %18 = load i64, i64* %10, align 8, !insn.addr !96
  %19 = add nsw i64 %12, 1, !insn.addr !97
  %20 = add i64 %19, %18, !insn.addr !98
  %21 = inttoptr i64 %20 to i8*, !insn.addr !98
  %22 = load i8, i8* %21, align 1, !insn.addr !98
  %23 = sub i8 0, %22
  %24 = sub i8 %23, 1
  store i8 %24, i8* %21, align 1, !insn.addr !99
  %25 = load i64, i64* %10, align 8, !insn.addr !100
  %26 = add nsw i64 %12, 2, !insn.addr !101
  %27 = add i64 %26, %25, !insn.addr !102
  %28 = inttoptr i64 %27 to i8*, !insn.addr !102
  %29 = load i8, i8* %28, align 1, !insn.addr !102
  %30 = sub i8 0, %29
  %31 = sub i8 %30, 1
  store i8 %31, i8* %28, align 1, !insn.addr !103
  %32 = add i32 %storemerge1.reload, 1, !insn.addr !104
  %33 = load i32, i32* %8, align 8, !insn.addr !105
  %34 = load i32, i32* %4, align 4, !insn.addr !88
  %35 = mul i32 %34, %33, !insn.addr !89
  %36 = zext i32 %35 to i64, !insn.addr !89
  %37 = sext i32 %32 to i64, !insn.addr !90
  %38 = icmp slt i64 %37, %36, !insn.addr !90
  store i64 %37, i64* %.reg2mem, !insn.addr !90
  store i32 %32, i32* %storemerge1.reg2mem, !insn.addr !90
  store i64 %36, i64* %.lcssa.reg2mem, !insn.addr !90
  br i1 %38, label %dec_label_pc_1518, label %dec_label_pc_15f0, !insn.addr !90

dec_label_pc_15f0:                                ; preds = %dec_label_pc_1518, %dec_label_pc_1500
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !106

; uselistorder directives
  uselistorder i64 %12, { 1, 2, 0 }
  uselistorder i32* %4, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i8 0, { 0, 1, 2, 4, 3 }
  uselistorder label %dec_label_pc_1518, { 1, 0 }
}

define i64 @free_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_15f4:
  %rax.0.reg2mem = alloca i64, !insn.addr !107
  %0 = icmp eq i64 %arg1, 0, !insn.addr !108
  br i1 %0, label %dec_label_pc_1627, label %dec_label_pc_160b, !insn.addr !109

dec_label_pc_160b:                                ; preds = %dec_label_pc_15f4
  %1 = add i64 %arg1, 8, !insn.addr !110
  %2 = inttoptr i64 %1 to i64*, !insn.addr !110
  %3 = load i64, i64* %2, align 8, !insn.addr !110
  %4 = inttoptr i64 %3 to i64*, !insn.addr !111
  call void @free(i64* %4), !insn.addr !111
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !112
  call void @free(i64* %5), !insn.addr !112
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !112
  br label %dec_label_pc_1627, !insn.addr !112

dec_label_pc_1627:                                ; preds = %dec_label_pc_160b, %dec_label_pc_15f4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !113

; uselistorder directives
  uselistorder i64 %arg1, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_162a:
  %rax.0.reg2mem = alloca i64, !insn.addr !114
  %0 = trunc i64 %argc to i32, !insn.addr !115
  %1 = icmp sgt i32 %0, 2, !insn.addr !116
  br i1 %1, label %dec_label_pc_166f, label %dec_label_pc_1643, !insn.addr !116

dec_label_pc_1643:                                ; preds = %dec_label_pc_162a
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !117
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2070, i64 0, i64 0), i8** %argv), !insn.addr !118
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !119
  br label %dec_label_pc_16ed, !insn.addr !119

dec_label_pc_166f:                                ; preds = %dec_label_pc_162a
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !120
  %6 = inttoptr i64 %5 to i64*, !insn.addr !121
  %7 = load i64, i64* %6, align 8, !insn.addr !121
  %8 = call i64 @load_image(i64 %7), !insn.addr !122
  %9 = icmp eq i64 %8, 0, !insn.addr !123
  %10 = icmp eq i1 %9, false, !insn.addr !124
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !124
  br i1 %10, label %dec_label_pc_1694, label %dec_label_pc_16ed, !insn.addr !124

dec_label_pc_1694:                                ; preds = %dec_label_pc_166f
  %11 = call i64 @invert_colors(i64 %8), !insn.addr !125
  %12 = add i64 %4, 16, !insn.addr !126
  %13 = inttoptr i64 %12 to i64*, !insn.addr !127
  %14 = load i64, i64* %13, align 8, !insn.addr !127
  %15 = call i64 @save_image(i64 %14, i64 %8), !insn.addr !128
  %16 = call i64 @free_image(i64 %8), !insn.addr !129
  %17 = load i64, i64* %13, align 8, !insn.addr !130
  %18 = inttoptr i64 %17 to i8*, !insn.addr !131
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_2098, i64 0, i64 0), i8* %18), !insn.addr !131
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !132
  br label %dec_label_pc_16ed, !insn.addr !132

dec_label_pc_16ed:                                ; preds = %dec_label_pc_166f, %dec_label_pc_1694, %dec_label_pc_1643
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !133

; uselistorder directives
  uselistorder i64 %8, { 1, 0, 2, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 7, 8, 27, 9, 10, 28, 2, 1, 11, 12, 13, 14, 15, 16, 17, 18, 4, 19, 20, 21, 22, 3, 23, 24, 25, 26, 29, 6, 5, 30 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_16ed, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !134

; uselistorder directives
  uselistorder i32 1, { 3, 4, 5, 20, 14, 8, 7, 6, 2, 9, 1, 13, 18, 17, 16, 15, 11, 10, 0, 19, 12 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fgetc(%_IO_FILE*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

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
!6 = !{i64 4356}
!7 = !{i64 4372}
!8 = !{i64 4388}
!9 = !{i64 4404}
!10 = !{i64 4420}
!11 = !{i64 4436}
!12 = !{i64 4452}
!13 = !{i64 4468}
!14 = !{i64 4484}
!15 = !{i64 4500}
!16 = !{i64 4516}
!17 = !{i64 4532}
!18 = !{i64 4548}
!19 = !{i64 4564}
!20 = !{i64 4607}
!21 = !{i64 4613}
!22 = !{i64 4664}
!23 = !{i64 4728}
!24 = !{i64 4740}
!25 = !{i64 4747}
!26 = !{i64 4750}
!27 = !{i64 4761}
!28 = !{i64 4763}
!29 = !{i64 4770}
!30 = !{i64 4775}
!31 = !{i64 4780}
!32 = !{i64 4788}
!33 = !{i64 4792}
!34 = !{i64 4804}
!35 = !{i64 4809}
!36 = !{i64 4825}
!37 = !{i64 4857}
!38 = !{i64 4866}
!39 = !{i64 4871}
!40 = !{i64 4883}
!41 = !{i64 4893}
!42 = !{i64 4924}
!43 = !{i64 4946}
!44 = !{i64 4951}
!45 = !{i64 4953}
!46 = !{i64 4955}
!47 = !{i64 4985}
!48 = !{i64 4997}
!49 = !{i64 5007}
!50 = !{i64 5046}
!51 = !{i64 5058}
!52 = !{i64 5068}
!53 = !{i64 5077}
!54 = !{i64 5084}
!55 = !{i64 5086}
!56 = !{i64 5093}
!57 = !{i64 5096}
!58 = !{i64 5099}
!59 = !{i64 5102}
!60 = !{i64 5120}
!61 = !{i64 5132}
!62 = !{i64 5136}
!63 = !{i64 5139}
!64 = !{i64 5142}
!65 = !{i64 5168}
!66 = !{i64 5180}
!67 = !{i64 5185}
!68 = !{i64 5193}
!69 = !{i64 5202}
!70 = !{i64 5204}
!71 = !{i64 5210}
!72 = !{i64 5211}
!73 = !{i64 5248}
!74 = !{i64 5257}
!75 = !{i64 5262}
!76 = !{i64 5274}
!77 = !{i64 5279}
!78 = !{i64 5285}
!79 = !{i64 5292}
!80 = !{i64 5313}
!81 = !{i64 5328}
!82 = !{i64 5331}
!83 = !{i64 5341}
!84 = !{i64 5357}
!85 = !{i64 5369}
!86 = !{i64 5375}
!87 = !{i64 5376}
!88 = !{i64 5601}
!89 = !{i64 5604}
!90 = !{i64 5610}
!91 = !{i64 5404}
!92 = !{i64 5420}
!93 = !{i64 5423}
!94 = !{i64 5426}
!95 = !{i64 5459}
!96 = !{i64 5465}
!97 = !{i64 5484}
!98 = !{i64 5487}
!99 = !{i64 5521}
!100 = !{i64 5528}
!101 = !{i64 5547}
!102 = !{i64 5550}
!103 = !{i64 5584}
!104 = !{i64 5587}
!105 = !{i64 5595}
!106 = !{i64 5619}
!107 = !{i64 5620}
!108 = !{i64 5636}
!109 = !{i64 5641}
!110 = !{i64 5647}
!111 = !{i64 5654}
!112 = !{i64 5666}
!113 = !{i64 5673}
!114 = !{i64 5674}
!115 = !{i64 5686}
!116 = !{i64 5697}
!117 = !{i64 5706}
!118 = !{i64 5731}
!119 = !{i64 5741}
!120 = !{i64 5747}
!121 = !{i64 5751}
!122 = !{i64 5757}
!123 = !{i64 5766}
!124 = !{i64 5771}
!125 = !{i64 5787}
!126 = !{i64 5796}
!127 = !{i64 5800}
!128 = !{i64 5813}
!129 = !{i64 5825}
!130 = !{i64 5838}
!131 = !{i64 5859}
!132 = !{i64 5864}
!133 = !{i64 5870}
!134 = !{i64 5884}
