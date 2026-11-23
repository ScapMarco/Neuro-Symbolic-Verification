source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2013 = constant [3 x i8] c"rb\00"
@global_var_2018 = constant [33 x i8] c"Error: could not open file '%s'\0A\00"
@global_var_2040 = constant [44 x i8] c"Error: could not allocate memory for image\0A\00"
@global_var_2008 = constant [11 x i8] c"@%#*+=-:. \00"
@global_var_4010 = local_unnamed_addr global [11 x i8]* @global_var_2008
@global_var_2070 = constant [45 x i8] c"Error: could not open file '%s' for writing\0A\00"
@global_var_20a0 = constant [54 x i8] c"Error: ASCII art is too large to fit in a %dx%d grid\0A\00"
@global_var_800 = local_unnamed_addr global i64 0
@global_var_20d8 = constant [40 x i8] c"Usage: %s <input_image> <output_ascii>\0A\00"
@global_var_2100 = constant [30 x i8] c"ASCII art saved to file '%s'\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@1 = internal constant [2 x i8] c"w\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_7d0 = global i1 false
@global_var_206c = constant [2 x i8] c"w\00"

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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1130(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define %_IO_FILE* @function_1150(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define void @function_1160(i32 %status) local_unnamed_addr {
dec_label_pc_1160:
  call void @exit(i32 %status), !insn.addr !15
  ret void, !insn.addr !15
}

define i32 @function_1170(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 5491, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 16408, !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @load_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-52 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !34
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !35
  %4 = icmp eq i1 %3, false, !insn.addr !36
  br i1 %4, label %dec_label_pc_12d5, label %dec_label_pc_12a9, !insn.addr !36

dec_label_pc_12a9:                                ; preds = %dec_label_pc_1269
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !37
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2018, i64 0, i64 0), i8* %1), !insn.addr !38
  call void @exit(i32 1), !insn.addr !39
  unreachable, !insn.addr !39

dec_label_pc_12d5:                                ; preds = %dec_label_pc_1269
  %7 = call i32 @fread(i64* nonnull %stack_var_-56, i32 4, i32 1, %_IO_FILE* %2), !insn.addr !40
  %8 = call i32 @fread(i64* nonnull %stack_var_-52, i32 4, i32 1, %_IO_FILE* %2), !insn.addr !41
  %9 = load i64, i64* %stack_var_-56, align 8
  %10 = load i64, i64* %stack_var_-52, align 8, !insn.addr !42
  %sext = mul i64 %10, 4294967296
  %11 = ashr exact i64 %sext, 32, !insn.addr !43
  %sext2 = mul i64 %9, 4294967296
  %12 = ashr exact i64 %sext2, 32, !insn.addr !43
  %13 = mul nsw i64 %11, %12, !insn.addr !43
  %.tr = trunc i64 %13 to i32
  %14 = mul i32 %.tr, 4, !insn.addr !44
  %15 = call i64* @malloc(i32 %14), !insn.addr !44
  %16 = icmp eq i64* %15, null, !insn.addr !45
  %17 = icmp eq i1 %16, false, !insn.addr !46
  br i1 %17, label %dec_label_pc_136c, label %dec_label_pc_133f, !insn.addr !46

dec_label_pc_133f:                                ; preds = %dec_label_pc_12d5
  %18 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !47
  %19 = call i32 @fwrite(i64* bitcast ([44 x i8]* @global_var_2040 to i64*), i32 1, i32 43, %_IO_FILE* %18), !insn.addr !48
  call void @exit(i32 1), !insn.addr !49
  unreachable, !insn.addr !49

dec_label_pc_136c:                                ; preds = %dec_label_pc_12d5
  %20 = load i64, i64* %stack_var_-56, align 8, !insn.addr !50
  %21 = load i64, i64* %stack_var_-52, align 8, !insn.addr !51
  %sext4 = mul i64 %21, 4294967296
  %22 = ashr exact i64 %sext4, 32, !insn.addr !52
  %sext5 = mul i64 %20, 4294967296
  %23 = ashr exact i64 %sext5, 32, !insn.addr !52
  %24 = mul nsw i64 %22, %23, !insn.addr !52
  %25 = trunc i64 %24 to i32, !insn.addr !52
  %26 = call i32 @fread(i64* %15, i32 4, i32 %25, %_IO_FILE* %2), !insn.addr !53
  %27 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !54
  %28 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %29 = icmp eq i64 %0, %28, !insn.addr !55
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %29, label %dec_label_pc_13b5, label %dec_label_pc_13b0, !insn.addr !56

dec_label_pc_13b0:                                ; preds = %dec_label_pc_136c
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_13b5, !insn.addr !57

dec_label_pc_13b5:                                ; preds = %dec_label_pc_13b0, %dec_label_pc_136c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 1, 0, 3, 2, 4 }
  uselistorder i64* %stack_var_-56, { 1, 2, 0 }
  uselistorder i64* %stack_var_-52, { 1, 2, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder i32 4, { 1, 0, 2, 3 }
}

define i64 @image_to_ascii(i64 %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_13b7:
  %0 = alloca i32
  %storemerge3.reg2mem = alloca i32, !insn.addr !59
  %storemerge12.reg2mem = alloca i32, !insn.addr !59
  %1 = load i32, i32* %0
  %2 = zext i32 %1 to i64, !insn.addr !60
  %3 = icmp eq i32 %1, 0, !insn.addr !61
  br i1 %3, label %dec_label_pc_1499, label %dec_label_pc_147d.preheader.lr.ph, !insn.addr !61

dec_label_pc_147d.preheader.lr.ph:                ; preds = %dec_label_pc_13b7
  %4 = ptrtoint i64* %arg3 to i64
  %5 = and i64 %arg1, 4294967295, !insn.addr !62
  %6 = icmp eq i64 %5, 0, !insn.addr !63
  %7 = trunc i64 %arg1 to i32
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_147d.preheader

dec_label_pc_13f0:                                ; preds = %dec_label_pc_13f0.lr.ph, %dec_label_pc_13f0
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %8 = add i32 %storemerge12.reload, %35, !insn.addr !64
  %9 = sext i32 %8 to i64, !insn.addr !65
  %10 = mul i64 %9, 4, !insn.addr !66
  %11 = add i64 %10, %arg2, !insn.addr !67
  %12 = inttoptr i64 %11 to i32*, !insn.addr !68
  %13 = load i32, i32* %12, align 4, !insn.addr !68
  %14 = add i32 %13, 255, !insn.addr !69
  %15 = icmp slt i32 %13, 0, !insn.addr !70
  %16 = select i1 %15, i32 %14, i32 %13, !insn.addr !71
  %17 = ashr i32 %16, 8, !insn.addr !72
  %18 = load [11 x i8]*, [11 x i8]** @global_var_4010, align 8, !insn.addr !73
  %19 = ptrtoint [11 x i8]* %18 to i64, !insn.addr !73
  %20 = srem i32 %17, 10
  %21 = sext i32 %20 to i64, !insn.addr !74
  %22 = add i64 %21, %19, !insn.addr !75
  %23 = add i32 %storemerge12.reload, %36, !insn.addr !76
  %24 = sext i32 %23 to i64, !insn.addr !77
  %25 = add i64 %24, %4, !insn.addr !78
  %26 = inttoptr i64 %22 to i8*, !insn.addr !79
  %27 = load i8, i8* %26, align 1, !insn.addr !79
  %28 = inttoptr i64 %25 to i8*, !insn.addr !80
  store i8 %27, i8* %28, align 1, !insn.addr !80
  %29 = add i32 %storemerge12.reload, 1, !insn.addr !81
  %30 = sext i32 %29 to i64, !insn.addr !63
  %31 = icmp sgt i64 %5, %30, !insn.addr !63
  store i32 %29, i32* %storemerge12.reg2mem, !insn.addr !63
  br i1 %31, label %dec_label_pc_13f0, label %dec_label_pc_1489, !insn.addr !63

dec_label_pc_1489:                                ; preds = %dec_label_pc_13f0, %dec_label_pc_147d.preheader
  %32 = add i32 %storemerge3.reload, 1, !insn.addr !82
  %33 = sext i32 %32 to i64, !insn.addr !61
  %34 = icmp slt i64 %33, %2, !insn.addr !61
  store i32 %32, i32* %storemerge3.reg2mem, !insn.addr !61
  br i1 %34, label %dec_label_pc_147d.preheader, label %dec_label_pc_1499, !insn.addr !61

dec_label_pc_147d.preheader:                      ; preds = %dec_label_pc_147d.preheader.lr.ph, %dec_label_pc_1489
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  br i1 %6, label %dec_label_pc_1489, label %dec_label_pc_13f0.lr.ph, !insn.addr !63

dec_label_pc_13f0.lr.ph:                          ; preds = %dec_label_pc_147d.preheader
  %35 = mul i32 %storemerge3.reload, %7, !insn.addr !83
  %36 = mul i32 %storemerge3.reload, 80, !insn.addr !84
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_13f0

dec_label_pc_1499:                                ; preds = %dec_label_pc_1489, %dec_label_pc_13b7
  ret i64 %2, !insn.addr !85

; uselistorder directives
  uselistorder i32 %storemerge3.reload, { 0, 2, 1 }
  uselistorder i32 %storemerge12.reload, { 0, 2, 1 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i32 %1, { 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 1, 0 }
  uselistorder i32 0, { 1, 3, 0, 2 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_147d.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1489, { 1, 0 }
}

define i64 @save_ascii(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_14a1:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !86
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_206c, i64 0, i64 0)), !insn.addr !86
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !87
  %3 = icmp eq i1 %2, false, !insn.addr !88
  br i1 %3, label %dec_label_pc_1502, label %dec_label_pc_14d6, !insn.addr !88

dec_label_pc_14d6:                                ; preds = %dec_label_pc_14a1
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !89
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %4, i8* getelementptr inbounds ([45 x i8], [45 x i8]* @global_var_2070, i64 0, i64 0), i8* %0), !insn.addr !90
  call void @exit(i32 1), !insn.addr !91
  unreachable, !insn.addr !91

dec_label_pc_1502:                                ; preds = %dec_label_pc_14a1
  %6 = bitcast i64* %arg2 to i8*, !insn.addr !92
  %7 = call i32 @strlen(i8* %6), !insn.addr !92
  %8 = icmp sgt i32 %7, ptrtoint (i1* @global_var_7d0 to i32), !insn.addr !93
  br i1 %8, label %dec_label_pc_151a, label %dec_label_pc_1549, !insn.addr !93

dec_label_pc_151a:                                ; preds = %dec_label_pc_1502
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !94
  %10 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %9, i8* getelementptr inbounds ([54 x i8], [54 x i8]* @global_var_20a0, i64 0, i64 0), i64 80, i64 25), !insn.addr !95
  call void @exit(i32 1), !insn.addr !96
  unreachable, !insn.addr !96

dec_label_pc_1549:                                ; preds = %dec_label_pc_1502
  %11 = call i32 @fwrite(i64* %arg2, i32 1, i32 %7, %_IO_FILE* %1), !insn.addr !97
  %12 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !98
  %13 = sext i32 %12 to i64, !insn.addr !98
  ret i64 %13, !insn.addr !99

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder i1 false, { 1, 2, 3, 4, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1573:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !100
  %1 = load i64, i64* %0
  %stack_var_-2024 = alloca i64, align 8
  %2 = trunc i64 %argc to i32, !insn.addr !101
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !102
  %4 = icmp eq i32 %2, 3, !insn.addr !103
  br i1 %4, label %dec_label_pc_15d9, label %dec_label_pc_15a7, !insn.addr !104

dec_label_pc_15a7:                                ; preds = %dec_label_pc_1573
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !105
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_20d8, i64 0, i64 0), i8** %argv), !insn.addr !106
  call void @exit(i32 1), !insn.addr !107
  unreachable, !insn.addr !107

dec_label_pc_15d9:                                ; preds = %dec_label_pc_1573
  %7 = ptrtoint i8** %argv to i64, !insn.addr !108
  %8 = add i64 %7, 8, !insn.addr !109
  %9 = inttoptr i64 %8 to i64*, !insn.addr !110
  %10 = load i64, i64* %9, align 8, !insn.addr !110
  %11 = call i64 @load_image(i64 %10), !insn.addr !111
  %12 = call i64 @image_to_ascii(i64 %11, i64 %1, i64* nonnull %stack_var_-2024), !insn.addr !112
  %13 = add i64 %7, 16, !insn.addr !113
  %14 = inttoptr i64 %13 to i64*, !insn.addr !114
  %15 = load i64, i64* %14, align 8, !insn.addr !114
  %16 = call i64 @save_ascii(i64 %15, i64* nonnull %stack_var_-2024), !insn.addr !115
  %17 = load i64, i64* %14, align 8, !insn.addr !116
  %18 = inttoptr i64 %17 to i8*, !insn.addr !117
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2100, i64 0, i64 0), i8* %18), !insn.addr !117
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !118
  %21 = icmp eq i64 %3, %20, !insn.addr !118
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !119
  br i1 %21, label %dec_label_pc_167b, label %dec_label_pc_1676, !insn.addr !119

dec_label_pc_1676:                                ; preds = %dec_label_pc_15d9
  call void @__stack_chk_fail(), !insn.addr !120
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !120
  br label %dec_label_pc_167b, !insn.addr !120

dec_label_pc_167b:                                ; preds = %dec_label_pc_1676, %dec_label_pc_15d9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !121

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 2, 3, 1, 0, 4 }
  uselistorder i64 0, { 0, 8, 9, 10, 11, 12, 13, 14, 15, 2, 3, 5, 16, 17, 18, 19, 21, 4, 1, 22, 6, 7, 20 }
  uselistorder %_IO_FILE** @global_var_4020, { 4, 3, 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1680:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !122

; uselistorder directives
  uselistorder i32 1, { 2, 9, 18, 4, 1, 10, 11, 12, 23, 22, 6, 5, 3, 13, 14, 15, 16, 17, 20, 19, 7, 0, 21, 8 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4729}
!34 = !{i64 4761}
!35 = !{i64 4770}
!36 = !{i64 4775}
!37 = !{i64 4777}
!38 = !{i64 4806}
!39 = !{i64 4816}
!40 = !{i64 4845}
!41 = !{i64 4874}
!42 = !{i64 4894}
!43 = !{i64 4897}
!44 = !{i64 4909}
!45 = !{i64 4922}
!46 = !{i64 4925}
!47 = !{i64 4927}
!48 = !{i64 4957}
!49 = !{i64 4967}
!50 = !{i64 4972}
!51 = !{i64 4975}
!52 = !{i64 4978}
!53 = !{i64 5000}
!54 = !{i64 5012}
!55 = !{i64 5029}
!56 = !{i64 5038}
!57 = !{i64 5040}
!58 = !{i64 5046}
!59 = !{i64 5047}
!60 = !{i64 5261}
!61 = !{i64 5267}
!62 = !{i64 5245}
!63 = !{i64 5251}
!64 = !{i64 5120}
!65 = !{i64 5122}
!66 = !{i64 5124}
!67 = !{i64 5128}
!68 = !{i64 5131}
!69 = !{i64 5133}
!70 = !{i64 5139}
!71 = !{i64 5141}
!72 = !{i64 5144}
!73 = !{i64 5150}
!74 = !{i64 5199}
!75 = !{i64 5202}
!76 = !{i64 5224}
!77 = !{i64 5226}
!78 = !{i64 5233}
!79 = !{i64 5236}
!80 = !{i64 5239}
!81 = !{i64 5241}
!82 = !{i64 5257}
!83 = !{i64 5111}
!84 = !{i64 5216}
!85 = !{i64 5280}
!86 = !{i64 5318}
!87 = !{i64 5327}
!88 = !{i64 5332}
!89 = !{i64 5334}
!90 = !{i64 5363}
!91 = !{i64 5373}
!92 = !{i64 5385}
!93 = !{i64 5400}
!94 = !{i64 5402}
!95 = !{i64 5434}
!96 = !{i64 5444}
!97 = !{i64 5471}
!98 = !{i64 5483}
!99 = !{i64 5490}
!100 = !{i64 5491}
!101 = !{i64 5506}
!102 = !{i64 5519}
!103 = !{i64 5534}
!104 = !{i64 5541}
!105 = !{i64 5553}
!106 = !{i64 5578}
!107 = !{i64 5588}
!108 = !{i64 5593}
!109 = !{i64 5600}
!110 = !{i64 5604}
!111 = !{i64 5610}
!112 = !{i64 5656}
!113 = !{i64 5668}
!114 = !{i64 5672}
!115 = !{i64 5688}
!116 = !{i64 5704}
!117 = !{i64 5725}
!118 = !{i64 5739}
!119 = !{i64 5748}
!120 = !{i64 5750}
!121 = !{i64 5756}
!122 = !{i64 5772}
