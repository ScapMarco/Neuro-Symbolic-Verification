source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4018 = global i64 0
@global_var_2040 = local_unnamed_addr constant i64 4596734067664517857
@global_var_2048 = local_unnamed_addr constant i64 4604660403008689930
@global_var_2050 = local_unnamed_addr constant i64 4589708452245819884
@global_var_2016 = constant [3 x i8] c"rb\00"
@global_var_2019 = constant [22 x i8] c"Error: File not found\00"
@global_var_2058 = local_unnamed_addr constant i64 4627870829588250624
@global_var_2008 = constant [14 x i8] c" .,:irs?@9B&#\00"
@global_var_4010 = local_unnamed_addr global [14 x i8]* @global_var_2008
@global_var_202f = constant [5 x i8] c"%c%c\00"
@global_var_2034 = constant [10 x i8] c"image.jpg\00"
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

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1160(i32 %size) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1170(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define void @function_1190(i32 %status) local_unnamed_addr {
dec_label_pc_1190:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5803, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 ptrtoint (i64* @global_var_4018 to i64), !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !22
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
  store i8 1, i8* bitcast (i64* @global_var_4018 to i8*), align 8, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @get_grayscale_value(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %0 = alloca i128
  %1 = alloca i64
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = trunc i64 %2 to i32
  %sext = mul i32 %5, 16777216
  %6 = ashr exact i32 %sext, 24, !insn.addr !33
  %7 = add i64 %arg1, 1, !insn.addr !34
  %8 = inttoptr i64 %7 to i8*, !insn.addr !35
  %9 = load i8, i8* %8, align 1, !insn.addr !35
  %10 = sext i8 %9 to i32, !insn.addr !36
  %11 = add i64 %arg1, 2, !insn.addr !37
  %12 = inttoptr i64 %11 to i8*, !insn.addr !38
  %13 = load i8, i8* %12, align 1, !insn.addr !38
  %14 = sext i8 %13 to i32, !insn.addr !39
  %15 = call i128 @__asm_pxor(i128 %4, i128 %4), !insn.addr !40
  %16 = call i128 @__asm_cvtsi2sd(i32 %6), !insn.addr !41
  %17 = call i128 @__asm_movsd(i64 4596734067664517857), !insn.addr !42
  %18 = call i128 @__asm_mulsd(i128 %16, i128 %17), !insn.addr !43
  %19 = call i128 @__asm_pxor(i128 %3, i128 %3), !insn.addr !44
  %20 = call i128 @__asm_cvtsi2sd(i32 %10), !insn.addr !45
  %21 = call i128 @__asm_movsd(i64 4604660403008689930), !insn.addr !46
  %22 = call i128 @__asm_mulsd(i128 %21, i128 %20), !insn.addr !47
  %23 = call i128 @__asm_addsd(i128 %18, i128 %22), !insn.addr !48
  %24 = call i128 @__asm_pxor(i128 %20, i128 %20), !insn.addr !49
  %25 = call i128 @__asm_cvtsi2sd(i32 %14), !insn.addr !50
  %26 = call i128 @__asm_movsd(i64 4589708452245819884), !insn.addr !51
  %27 = call i128 @__asm_mulsd(i128 %26, i128 %25), !insn.addr !52
  %28 = call i128 @__asm_addsd(i128 %27, i128 %23), !insn.addr !53
  %29 = call i32 @__asm_cvttsd2si(i128 %28), !insn.addr !54
  %30 = sext i32 %29 to i64, !insn.addr !54
  ret i64 %30, !insn.addr !55

; uselistorder directives
  uselistorder i128 %20, { 2, 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @resize_image(i64 %arg1, i64* %arg2, i64* %arg3, i64* %arg4) local_unnamed_addr {
dec_label_pc_1311:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !56
  %2 = load i64, i64* %1
  %3 = load i64, i64* %1
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %stack_var_-72 = alloca i64, align 8
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %7 = inttoptr i64 %arg1 to i8*, !insn.addr !58
  %8 = call %_IO_FILE* @fopen(i8* %7, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2016, i64 0, i64 0)), !insn.addr !58
  %9 = icmp eq %_IO_FILE* %8, null, !insn.addr !59
  %10 = icmp eq i1 %9, false, !insn.addr !60
  br i1 %10, label %dec_label_pc_1376, label %dec_label_pc_135d, !insn.addr !60

dec_label_pc_135d:                                ; preds = %dec_label_pc_1311
  %11 = call i32 @puts(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !61
  call void @exit(i32 0), !insn.addr !62
  unreachable, !insn.addr !62

dec_label_pc_1376:                                ; preds = %dec_label_pc_1311
  %12 = trunc i64 %3 to i32
  %13 = trunc i64 %2 to i32
  %14 = call i32 @fread(i64* nonnull %stack_var_-72, i32 1, i32 54, %_IO_FILE* %8), !insn.addr !63
  %15 = bitcast i64* %arg3 to i32*, !insn.addr !64
  %16 = bitcast i64* %arg2 to i32*, !insn.addr !65
  %17 = call i128 @__asm_pxor(i128 %5, i128 %5), !insn.addr !66
  %18 = call i128 @__asm_cvtsi2ss(i32 %12), !insn.addr !67
  %19 = call i128 @__asm_pxor(i128 %4, i128 %4), !insn.addr !68
  %20 = call i128 @__asm_cvtsi2ss(i32 %13), !insn.addr !69
  %21 = call i128 @__asm_divss(i128 %18, i128 %20), !insn.addr !70
  %22 = call i64 @__asm_movss(i128 %21), !insn.addr !71
  %23 = trunc i64 %22 to i32, !insn.addr !71
  %24 = bitcast i64* %arg4 to i32*, !insn.addr !71
  store i32 %23, i32* %24, align 4, !insn.addr !71
  %25 = icmp sgt i32 %12, 150, !insn.addr !72
  br i1 %25, label %dec_label_pc_13dd.lr.ph, label %dec_label_pc_1418, !insn.addr !72

dec_label_pc_13dd.lr.ph:                          ; preds = %dec_label_pc_1376
  %26 = icmp slt i32 %13, 0
  %27 = zext i1 %26 to i32, !insn.addr !73
  %28 = add i32 %27, %13, !insn.addr !74
  %29 = ashr i32 %28, 1, !insn.addr !75
  %30 = ashr i32 %12, 1, !insn.addr !76
  br label %dec_label_pc_13dd

dec_label_pc_13dd:                                ; preds = %dec_label_pc_13dd, %dec_label_pc_13dd.lr.ph
  store i32 %30, i32* %15, align 4, !insn.addr !77
  store i32 %29, i32* %16, align 4, !insn.addr !78
  br label %dec_label_pc_13dd

dec_label_pc_1418:                                ; preds = %dec_label_pc_1376
  %31 = call i32 @fclose(%_IO_FILE* %8), !insn.addr !79
  %32 = call i64 @__readfsqword(i64 40), !insn.addr !80
  %33 = icmp eq i64 %6, %32, !insn.addr !80
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !81
  br i1 %33, label %dec_label_pc_1439, label %dec_label_pc_1434, !insn.addr !81

dec_label_pc_1434:                                ; preds = %dec_label_pc_1418
  call void @__stack_chk_fail(), !insn.addr !82
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !82
  br label %dec_label_pc_1439, !insn.addr !82

dec_label_pc_1439:                                ; preds = %dec_label_pc_1434, %dec_label_pc_1418
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !83

; uselistorder directives
  uselistorder i32 %13, { 1, 0, 2 }
  uselistorder i64* %1, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @convert_to_ascii(i64 %arg1) local_unnamed_addr {
dec_label_pc_143b:
  %rax.0.reg2mem = alloca i64, !insn.addr !84
  %storemerge8.reg2mem = alloca i32, !insn.addr !84
  %.reg2mem19 = alloca i64, !insn.addr !84
  %xmm0.111.reg2mem = alloca i128, !insn.addr !84
  %storemerge412.reg2mem = alloca i32, !insn.addr !84
  %.reg2mem17 = alloca i64, !insn.addr !84
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !84
  %xmm0.09.reg2mem = alloca i128, !insn.addr !84
  %storemerge510.reg2mem = alloca i32, !insn.addr !84
  %storemerge613.reg2mem = alloca i32, !insn.addr !84
  %.reg2mem15 = alloca i64, !insn.addr !84
  %storemerge714.reg2mem = alloca i32, !insn.addr !84
  %.reg2mem = alloca i64, !insn.addr !84
  %stack_var_-88 = alloca i32, align 4
  %stack_var_-84 = alloca i32, align 4
  %stack_var_-80 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !85
  %1 = bitcast i32* %stack_var_-88 to i64*, !insn.addr !86
  %2 = bitcast i32* %stack_var_-84 to i64*, !insn.addr !86
  %3 = call i64 @resize_image(i64 %arg1, i64* nonnull %1, i64* nonnull %2, i64* nonnull %stack_var_-80), !insn.addr !86
  %4 = load i32, i32* %stack_var_-88, align 4, !insn.addr !87
  %5 = mul i32 %4, 8, !insn.addr !88
  %6 = call i64* @malloc(i32 %5), !insn.addr !89
  %7 = ptrtoint i64* %6 to i64, !insn.addr !89
  %8 = load i32, i32* %stack_var_-88, align 4, !insn.addr !90
  %9 = icmp eq i32 %8, 0, !insn.addr !91
  store i64 0, i64* %.reg2mem, !insn.addr !91
  store i32 0, i32* %storemerge714.reg2mem, !insn.addr !91
  br i1 %9, label %dec_label_pc_14c9, label %dec_label_pc_1491, !insn.addr !91

dec_label_pc_1491:                                ; preds = %dec_label_pc_143b, %dec_label_pc_1491
  %storemerge714.reload = load i32, i32* %storemerge714.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = load i32, i32* %stack_var_-84, align 4, !insn.addr !92
  %11 = mul i32 %10, 3, !insn.addr !93
  %12 = mul i64 %.reload, 8, !insn.addr !94
  %13 = add i64 %12, %7, !insn.addr !95
  %14 = call i64* @malloc(i32 %11), !insn.addr !96
  %15 = ptrtoint i64* %14 to i64, !insn.addr !96
  %16 = inttoptr i64 %13 to i64*, !insn.addr !97
  store i64 %15, i64* %16, align 8, !insn.addr !97
  %17 = add i32 %storemerge714.reload, 1, !insn.addr !98
  %18 = load i32, i32* %stack_var_-88, align 4, !insn.addr !90
  %19 = zext i32 %18 to i64, !insn.addr !90
  %20 = sext i32 %17 to i64, !insn.addr !91
  %21 = icmp slt i64 %20, %19, !insn.addr !91
  store i64 %20, i64* %.reg2mem, !insn.addr !91
  store i32 %17, i32* %storemerge714.reg2mem, !insn.addr !91
  br i1 %21, label %dec_label_pc_1491, label %dec_label_pc_14c9, !insn.addr !91

dec_label_pc_14c9:                                ; preds = %dec_label_pc_1491, %dec_label_pc_143b
  %22 = inttoptr i64 %arg1 to i8*, !insn.addr !99
  %23 = call %_IO_FILE* @fopen(i8* %22, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2016, i64 0, i64 0)), !insn.addr !99
  %24 = call i32 @fseek(%_IO_FILE* %23, i32 54, i32 0), !insn.addr !100
  %25 = load i32, i32* %stack_var_-88, align 4, !insn.addr !101
  %26 = icmp eq i32 %25, 0, !insn.addr !102
  store i64 0, i64* %.reg2mem15, !insn.addr !102
  store i32 0, i32* %storemerge613.reg2mem, !insn.addr !102
  br i1 %26, label %dec_label_pc_1562, label %dec_label_pc_1502, !insn.addr !102

dec_label_pc_1502:                                ; preds = %dec_label_pc_14c9, %dec_label_pc_1502
  %storemerge613.reload = load i32, i32* %storemerge613.reg2mem
  %.reload16 = load i64, i64* %.reg2mem15
  %27 = load i32, i32* %stack_var_-84, align 4, !insn.addr !103
  %28 = mul i32 %27, 3, !insn.addr !104
  %29 = mul i64 %.reload16, 8, !insn.addr !105
  %30 = add i64 %29, %7, !insn.addr !106
  %31 = inttoptr i64 %30 to i64*, !insn.addr !107
  %32 = load i64, i64* %31, align 8, !insn.addr !107
  %33 = inttoptr i64 %32 to i64*, !insn.addr !108
  %34 = call i32 @fread(i64* %33, i32 1, i32 %28, %_IO_FILE* %23), !insn.addr !108
  %35 = load i32, i32* %stack_var_-84, align 4, !insn.addr !109
  %36 = mul i32 %35, 3, !insn.addr !110
  %37 = call i32 @fseek(%_IO_FILE* %23, i32 %36, i32 1), !insn.addr !111
  %38 = add i32 %storemerge613.reload, 1, !insn.addr !112
  %39 = load i32, i32* %stack_var_-88, align 4, !insn.addr !101
  %40 = zext i32 %39 to i64, !insn.addr !101
  %41 = sext i32 %38 to i64, !insn.addr !102
  %42 = icmp slt i64 %41, %40, !insn.addr !102
  store i64 %41, i64* %.reg2mem15, !insn.addr !102
  store i32 %38, i32* %storemerge613.reg2mem, !insn.addr !102
  br i1 %42, label %dec_label_pc_1502, label %dec_label_pc_1562, !insn.addr !102

dec_label_pc_1562:                                ; preds = %dec_label_pc_1502, %dec_label_pc_14c9
  %43 = call i32 @fclose(%_IO_FILE* %23), !insn.addr !113
  %44 = call i32 @putchar(i32 10), !insn.addr !114
  %45 = load i32, i32* %stack_var_-88, align 4, !insn.addr !115
  %46 = icmp eq i32 %45, 0, !insn.addr !116
  store i64 0, i64* %.reg2mem17, !insn.addr !116
  store i32 0, i32* %storemerge412.reg2mem, !insn.addr !116
  br i1 %46, label %dec_label_pc_1646, label %dec_label_pc_1620.preheader, !insn.addr !116

dec_label_pc_1590:                                ; preds = %dec_label_pc_1590.lr.ph, %dec_label_pc_1590
  %xmm0.09.reload = load i128, i128* %xmm0.09.reg2mem
  %storemerge510.reload = load i32, i32* %storemerge510.reg2mem
  %47 = load i64, i64* %80, align 8, !insn.addr !117
  %48 = mul i32 %storemerge510.reload, 3, !insn.addr !118
  %49 = sext i32 %48 to i64, !insn.addr !119
  %50 = add i64 %47, %49, !insn.addr !120
  %51 = call i64 @get_grayscale_value(i64 %50), !insn.addr !121
  %52 = trunc i64 %51 to i32, !insn.addr !122
  %53 = call i128 @__asm_pxor(i128 %xmm0.09.reload, i128 %xmm0.09.reload), !insn.addr !123
  %54 = call i128 @__asm_cvtsi2sd(i32 %52), !insn.addr !124
  %55 = call i128 @__asm_movsd(i64 4627870829588250624), !insn.addr !125
  %56 = call i128 @__asm_divsd(i128 %54, i128 %55), !insn.addr !126
  %57 = call i32 @__asm_cvttsd2si(i128 %56), !insn.addr !127
  %58 = load [14 x i8]*, [14 x i8]** @global_var_4010, align 8
  %59 = ptrtoint [14 x i8]* %58 to i64, !insn.addr !128
  %60 = sext i32 %57 to i64, !insn.addr !129
  %61 = add i64 %59, %60, !insn.addr !130
  %62 = inttoptr i64 %61 to i8*, !insn.addr !131
  %63 = load i8, i8* %62, align 1, !insn.addr !131
  %64 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202f, i64 0, i64 0), i8 %63, i8 %63), !insn.addr !132
  %65 = add i32 %storemerge510.reload, 1, !insn.addr !133
  %66 = load i32, i32* %stack_var_-84, align 4, !insn.addr !134
  %67 = zext i32 %66 to i64, !insn.addr !134
  %68 = sext i32 %65 to i64, !insn.addr !135
  %69 = icmp slt i64 %68, %67, !insn.addr !135
  store i32 %65, i32* %storemerge510.reg2mem, !insn.addr !135
  store i128 %56, i128* %xmm0.09.reg2mem, !insn.addr !135
  store i128 %56, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !135
  br i1 %69, label %dec_label_pc_1590, label %dec_label_pc_162c, !insn.addr !135

dec_label_pc_162c:                                ; preds = %dec_label_pc_1590, %dec_label_pc_1620.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %70 = call i32 @putchar(i32 10), !insn.addr !136
  %71 = add i32 %storemerge412.reload, 1, !insn.addr !137
  %72 = load i32, i32* %stack_var_-88, align 4, !insn.addr !115
  %73 = zext i32 %72 to i64, !insn.addr !115
  %74 = sext i32 %71 to i64, !insn.addr !116
  %75 = icmp slt i64 %74, %73, !insn.addr !116
  store i64 %74, i64* %.reg2mem17, !insn.addr !116
  store i32 %71, i32* %storemerge412.reg2mem, !insn.addr !116
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.111.reg2mem, !insn.addr !116
  br i1 %75, label %dec_label_pc_1620.preheader, label %dec_label_pc_1646, !insn.addr !116

dec_label_pc_1620.preheader:                      ; preds = %dec_label_pc_1562, %dec_label_pc_162c
  %xmm0.111.reload = load i128, i128* %xmm0.111.reg2mem
  %storemerge412.reload = load i32, i32* %storemerge412.reg2mem
  %76 = load i32, i32* %stack_var_-84, align 4, !insn.addr !134
  %77 = icmp eq i32 %76, 0, !insn.addr !135
  store i128 %xmm0.111.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !135
  br i1 %77, label %dec_label_pc_162c, label %dec_label_pc_1590.lr.ph, !insn.addr !135

dec_label_pc_1590.lr.ph:                          ; preds = %dec_label_pc_1620.preheader
  %.reload18 = load i64, i64* %.reg2mem17
  %78 = mul i64 %.reload18, 8, !insn.addr !138
  %79 = add i64 %78, %7, !insn.addr !139
  %80 = inttoptr i64 %79 to i64*, !insn.addr !117
  store i32 0, i32* %storemerge510.reg2mem
  store i128 %xmm0.111.reload, i128* %xmm0.09.reg2mem
  br label %dec_label_pc_1590

dec_label_pc_1646:                                ; preds = %dec_label_pc_162c, %dec_label_pc_1562
  %81 = call i32 @putchar(i32 10), !insn.addr !140
  %82 = load i32, i32* %stack_var_-88, align 4, !insn.addr !141
  %83 = icmp eq i32 %82, 0, !insn.addr !142
  store i64 0, i64* %.reg2mem19, !insn.addr !142
  store i32 0, i32* %storemerge8.reg2mem, !insn.addr !142
  br i1 %83, label %dec_label_pc_1684, label %dec_label_pc_1659, !insn.addr !142

dec_label_pc_1659:                                ; preds = %dec_label_pc_1646, %dec_label_pc_1659
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload20 = load i64, i64* %.reg2mem19
  %84 = mul i64 %.reload20, 8, !insn.addr !143
  %85 = add i64 %84, %7, !insn.addr !144
  %86 = inttoptr i64 %85 to i64*, !insn.addr !145
  %87 = load i64, i64* %86, align 8, !insn.addr !145
  %88 = inttoptr i64 %87 to i64*, !insn.addr !146
  call void @free(i64* %88), !insn.addr !146
  %89 = add i32 %storemerge8.reload, 1, !insn.addr !147
  %90 = load i32, i32* %stack_var_-88, align 4, !insn.addr !141
  %91 = zext i32 %90 to i64, !insn.addr !141
  %92 = sext i32 %89 to i64, !insn.addr !142
  %93 = icmp slt i64 %92, %91, !insn.addr !142
  store i64 %92, i64* %.reg2mem19, !insn.addr !142
  store i32 %89, i32* %storemerge8.reg2mem, !insn.addr !142
  br i1 %93, label %dec_label_pc_1659, label %dec_label_pc_1684, !insn.addr !142

dec_label_pc_1684:                                ; preds = %dec_label_pc_1659, %dec_label_pc_1646
  call void @free(i64* %6), !insn.addr !148
  %94 = call i64 @__readfsqword(i64 40), !insn.addr !149
  %95 = icmp eq i64 %0, %94, !insn.addr !149
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !150
  br i1 %95, label %dec_label_pc_16a5, label %dec_label_pc_16a0, !insn.addr !150

dec_label_pc_16a0:                                ; preds = %dec_label_pc_1684
  call void @__stack_chk_fail(), !insn.addr !151
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !151
  br label %dec_label_pc_16a5, !insn.addr !151

dec_label_pc_16a5:                                ; preds = %dec_label_pc_16a0, %dec_label_pc_1684
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !152

; uselistorder directives
  uselistorder i8 %63, { 1, 0 }
  uselistorder i128 %xmm0.09.reload, { 1, 0 }
  uselistorder %_IO_FILE* %23, { 0, 2, 1, 3 }
  uselistorder i32* %stack_var_-84, { 0, 4, 3, 2, 1, 5 }
  uselistorder i32* %stack_var_-88, { 8, 3, 7, 2, 6, 1, 5, 0, 4, 9 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge714.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem15, { 2, 0, 1 }
  uselistorder i32* %storemerge613.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge510.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.09.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem17, { 0, 2, 1 }
  uselistorder i32* %storemerge412.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem19, { 2, 0, 1 }
  uselistorder i32* %storemerge8.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i32)* @putchar, { 1, 2, 0, 3 }
  uselistorder i32 10, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder i32 3, { 3, 1, 2, 0 }
  uselistorder i32 0, { 0, 7, 2, 6, 1, 8, 3, 9, 11, 4, 10, 5, 12 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1659, { 1, 0 }
  uselistorder label %dec_label_pc_1620.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_162c, { 1, 0 }
  uselistorder label %dec_label_pc_1502, { 1, 0 }
  uselistorder label %dec_label_pc_1491, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_16ab:
  %0 = call i64 @convert_to_ascii(i64 ptrtoint ([10 x i8]* @global_var_2034 to i64)), !insn.addr !153
  ret i64 0, !insn.addr !154

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 9, 10, 2, 3, 4, 5, 11, 12, 13, 14, 16, 8, 6, 17, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !155

; uselistorder directives
  uselistorder i32 1, { 5, 29, 31, 30, 32, 21, 22, 33, 26, 24, 25, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 35, 34, 23, 27, 19, 4, 1, 3, 0, 2, 28, 20 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i128 @__asm_addsd(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttsd2si(i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_divss(i128, i128) local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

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
!33 = !{i64 4767}
!34 = !{i64 4774}
!35 = !{i64 4778}
!36 = !{i64 4784}
!37 = !{i64 4791}
!38 = !{i64 4795}
!39 = !{i64 4801}
!40 = !{i64 4804}
!41 = !{i64 4808}
!42 = !{i64 4813}
!43 = !{i64 4821}
!44 = !{i64 4825}
!45 = !{i64 4829}
!46 = !{i64 4834}
!47 = !{i64 4842}
!48 = !{i64 4846}
!49 = !{i64 4850}
!50 = !{i64 4854}
!51 = !{i64 4859}
!52 = !{i64 4867}
!53 = !{i64 4871}
!54 = !{i64 4875}
!55 = !{i64 4880}
!56 = !{i64 4881}
!57 = !{i64 4909}
!58 = !{i64 4941}
!59 = !{i64 4950}
!60 = !{i64 4955}
!61 = !{i64 4967}
!62 = !{i64 4977}
!63 = !{i64 5006}
!64 = !{i64 5025}
!65 = !{i64 5041}
!66 = !{i64 5049}
!67 = !{i64 5053}
!68 = !{i64 5063}
!69 = !{i64 5067}
!70 = !{i64 5071}
!71 = !{i64 5079}
!72 = !{i64 5142}
!73 = !{i64 5116}
!74 = !{i64 5119}
!75 = !{i64 5121}
!76 = !{i64 5098}
!77 = !{i64 5106}
!78 = !{i64 5129}
!79 = !{i64 5151}
!80 = !{i64 5161}
!81 = !{i64 5170}
!82 = !{i64 5172}
!83 = !{i64 5178}
!84 = !{i64 5179}
!85 = !{i64 5196}
!86 = !{i64 5230}
!87 = !{i64 5235}
!88 = !{i64 5240}
!89 = !{i64 5247}
!90 = !{i64 5313}
!91 = !{i64 5319}
!92 = !{i64 5265}
!93 = !{i64 5272}
!94 = !{i64 5282}
!95 = !{i64 5294}
!96 = !{i64 5301}
!97 = !{i64 5306}
!98 = !{i64 5309}
!99 = !{i64 5338}
!100 = !{i64 5364}
!101 = !{i64 5466}
!102 = !{i64 5472}
!103 = !{i64 5378}
!104 = !{i64 5385}
!105 = !{i64 5395}
!106 = !{i64 5407}
!107 = !{i64 5410}
!108 = !{i64 5425}
!109 = !{i64 5430}
!110 = !{i64 5437}
!111 = !{i64 5457}
!112 = !{i64 5462}
!113 = !{i64 5481}
!114 = !{i64 5491}
!115 = !{i64 5690}
!116 = !{i64 5696}
!117 = !{i64 5540}
!118 = !{i64 5550}
!119 = !{i64 5552}
!120 = !{i64 5554}
!121 = !{i64 5560}
!122 = !{i64 5565}
!123 = !{i64 5568}
!124 = !{i64 5572}
!125 = !{i64 5577}
!126 = !{i64 5585}
!127 = !{i64 5589}
!128 = !{i64 5596}
!129 = !{i64 5606}
!130 = !{i64 5608}
!131 = !{i64 5611}
!132 = !{i64 5655}
!133 = !{i64 5660}
!134 = !{i64 5664}
!135 = !{i64 5670}
!136 = !{i64 5681}
!137 = !{i64 5686}
!138 = !{i64 5525}
!139 = !{i64 5537}
!140 = !{i64 5707}
!141 = !{i64 5756}
!142 = !{i64 5762}
!143 = !{i64 5726}
!144 = !{i64 5738}
!145 = !{i64 5741}
!146 = !{i64 5747}
!147 = !{i64 5752}
!148 = !{i64 5771}
!149 = !{i64 5781}
!150 = !{i64 5790}
!151 = !{i64 5792}
!152 = !{i64 5802}
!153 = !{i64 5833}
!154 = !{i64 5844}
!155 = !{i64 5860}
