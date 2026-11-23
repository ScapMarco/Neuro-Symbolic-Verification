source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2080 = constant [3 x i8] c"rb\00"
@global_var_2088 = constant [39 x i8] c"Error: unable to load image file \22%s\22\0A\00"
@global_var_20b0 = constant [32 x i8] c"Error: unsupported image format\00"
@global_var_20e8 = local_unnamed_addr constant i64 4596827742536767164
@global_var_20f0 = local_unnamed_addr constant i64 4604617168452267173
@global_var_20f8 = local_unnamed_addr constant i64 4589866978952703325
@global_var_2100 = local_unnamed_addr constant i64 4602678819172646912
@global_var_2020 = constant [88 x i8] c" .,-'`:!1+*abcdefghijklmnopqrstuvwxyz<>()/{}[]?234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ%&@#$\00"
@global_var_20d0 = constant [24 x i8] c"Usage: %s <image file>\0A\00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i32 %c) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1110(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define %_IO_FILE* @function_1150(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5535, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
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

define i64 @loadImage(i64 %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1249:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !31
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %indvars.iv.reg2mem = alloca i64, !insn.addr !31
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %stack_var_-72 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %5 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %6 = call %_IO_FILE* @fopen(i8* %5, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2080, i64 0, i64 0)), !insn.addr !33
  %7 = icmp eq %_IO_FILE* %6, null, !insn.addr !34
  %8 = icmp eq i1 %7, false, !insn.addr !35
  br i1 %8, label %dec_label_pc_12bc, label %dec_label_pc_1297, !insn.addr !35

dec_label_pc_1297:                                ; preds = %dec_label_pc_1249
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2088, i64 0, i64 0), i8* %5), !insn.addr !36
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_13cf, !insn.addr !37

dec_label_pc_12bc:                                ; preds = %dec_label_pc_1249
  %10 = call i32 @fread(i64* nonnull %stack_var_-72, i32 1, i32 54, %_IO_FILE* %6), !insn.addr !38
  %11 = icmp eq i32 %1, 24, !insn.addr !39
  br i1 %11, label %dec_label_pc_132b, label %dec_label_pc_1306, !insn.addr !40

dec_label_pc_1306:                                ; preds = %dec_label_pc_12bc
  %12 = call i32 @puts(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_20b0, i64 0, i64 0)), !insn.addr !41
  %13 = call i32 @fclose(%_IO_FILE* %6), !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_13cf, !insn.addr !43

dec_label_pc_132b:                                ; preds = %dec_label_pc_12bc
  %14 = mul i32 %3, 24, !insn.addr !44
  %15 = add i32 %14, 31, !insn.addr !45
  %16 = add i32 %14, 62, !insn.addr !46
  %17 = icmp slt i32 %15, 0, !insn.addr !47
  %18 = select i1 %17, i32 %16, i32 %15, !insn.addr !48
  %19 = ashr i32 %18, 5, !insn.addr !49
  %20 = mul i32 %19, 4, !insn.addr !50
  %21 = mul i32 %20, %2, !insn.addr !51
  %22 = call i64* @malloc(i32 %21), !insn.addr !52
  %23 = ptrtoint i64* %22 to i64, !insn.addr !52
  %24 = icmp sgt i32 %2, 0, !insn.addr !53
  br i1 %24, label %dec_label_pc_1364.preheader, label %dec_label_pc_13aa, !insn.addr !53

dec_label_pc_1364.preheader:                      ; preds = %dec_label_pc_132b
  %wide.trip.count = zext i32 %2 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1364

dec_label_pc_1364:                                ; preds = %dec_label_pc_1364.preheader, %dec_label_pc_1364
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %25 = trunc i64 %indvars.iv.reload to i32
  %26 = sub i32 0, %25
  %27 = sub i32 %26, 1
  %28 = add i32 %2, %27, !insn.addr !54
  %29 = mul i32 %28, %20, !insn.addr !55
  %30 = add i32 %29, 54, !insn.addr !56
  %31 = sext i32 %30 to i64, !insn.addr !57
  %32 = add i64 %31, %23, !insn.addr !58
  %33 = inttoptr i64 %32 to i64*, !insn.addr !59
  %34 = call i32 @fread(i64* %33, i32 1, i32 %20, %_IO_FILE* %6), !insn.addr !59
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !53
  br i1 %exitcond, label %dec_label_pc_13aa, label %dec_label_pc_1364, !insn.addr !53

dec_label_pc_13aa:                                ; preds = %dec_label_pc_1364, %dec_label_pc_132b
  %35 = bitcast i64* %arg2 to i32*, !insn.addr !60
  %36 = bitcast i64* %arg3 to i32*, !insn.addr !61
  %37 = call i32 @fclose(%_IO_FILE* %6), !insn.addr !62
  store i64 %23, i64* %rax.0.reg2mem, !insn.addr !63
  br label %dec_label_pc_13cf, !insn.addr !63

dec_label_pc_13cf:                                ; preds = %dec_label_pc_13aa, %dec_label_pc_1306, %dec_label_pc_1297
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %38 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %39 = icmp eq i64 %4, %38, !insn.addr !64
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !65
  br i1 %39, label %dec_label_pc_13e3, label %dec_label_pc_13de, !insn.addr !65

dec_label_pc_13de:                                ; preds = %dec_label_pc_13cf
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !66
  br label %dec_label_pc_13e3, !insn.addr !66

dec_label_pc_13e3:                                ; preds = %dec_label_pc_13de, %dec_label_pc_13cf
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !67

; uselistorder directives
  uselistorder i32 %20, { 0, 2, 1 }
  uselistorder %_IO_FILE* %6, { 1, 2, 0, 3, 4 }
  uselistorder i32 %2, { 3, 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %0, { 2, 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder i32 54, { 1, 0 }
  uselistorder label %dec_label_pc_1364, { 1, 0 }
}

define i64 @convertToAscii(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_13e5:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !68
  %xmm1.322.reg2mem = alloca i128, !insn.addr !68
  %xmm2.323.reg2mem = alloca i128, !insn.addr !68
  %storemerge24.reg2mem = alloca i32, !insn.addr !68
  %xmm2.2.lcssa.reg2mem = alloca i128, !insn.addr !68
  %xmm1.2.lcssa.reg2mem = alloca i128, !insn.addr !68
  %xmm1.218.reg2mem = alloca i128, !insn.addr !68
  %xmm2.219.reg2mem = alloca i128, !insn.addr !68
  %storemerge620.reg2mem = alloca i32, !insn.addr !68
  %stack_var_-40.114.reg2mem = alloca i32, !insn.addr !68
  %xmm1.115.reg2mem = alloca i128, !insn.addr !68
  %xmm2.116.reg2mem = alloca i128, !insn.addr !68
  %storemerge717.reg2mem = alloca i32, !insn.addr !68
  %stack_var_-40.010.reg2mem = alloca i32, !insn.addr !68
  %xmm1.011.reg2mem = alloca i128, !insn.addr !68
  %xmm2.012.reg2mem = alloca i128, !insn.addr !68
  %indvars.iv.reg2mem = alloca i64, !insn.addr !68
  %0 = trunc i64 %arg3 to i32, !insn.addr !69
  %1 = icmp sgt i32 %0, 0, !insn.addr !70
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !70
  br i1 %1, label %dec_label_pc_1571.preheader.lr.ph, label %dec_label_pc_159b, !insn.addr !70

dec_label_pc_1571.preheader.lr.ph:                ; preds = %dec_label_pc_13e5
  %2 = trunc i64 %arg2 to i32, !insn.addr !71
  %3 = icmp sgt i32 %2, 0, !insn.addr !72
  store i32 0, i32* %storemerge24.reg2mem
  br label %dec_label_pc_1571.preheader

dec_label_pc_1432:                                ; preds = %dec_label_pc_1432, %dec_label_pc_14f7.preheader
  %stack_var_-40.010.reload = load i32, i32* %stack_var_-40.010.reg2mem
  %xmm1.011.reload = load i128, i128* %xmm1.011.reg2mem
  %xmm2.012.reload = load i128, i128* %xmm2.012.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = trunc i64 %indvars.iv.reload to i32
  %5 = add i32 %41, %4, !insn.addr !73
  %6 = mul i32 %5, 3, !insn.addr !74
  %7 = sext i32 %6 to i64, !insn.addr !75
  %8 = add i64 %7, %arg1
  %9 = inttoptr i64 %8 to i8*, !insn.addr !76
  %10 = load i8, i8* %9, align 1, !insn.addr !76
  %11 = zext i8 %10 to i32, !insn.addr !77
  %12 = add i64 %8, 1, !insn.addr !78
  %13 = inttoptr i64 %12 to i8*, !insn.addr !79
  %14 = load i8, i8* %13, align 1, !insn.addr !79
  %15 = zext i8 %14 to i32, !insn.addr !80
  %16 = add i64 %8, 2, !insn.addr !81
  %17 = inttoptr i64 %16 to i8*, !insn.addr !82
  %18 = load i8, i8* %17, align 1, !insn.addr !82
  %19 = zext i8 %18 to i32, !insn.addr !83
  %20 = call i128 @__asm_pxor(i128 %xmm1.011.reload, i128 %xmm1.011.reload), !insn.addr !84
  %21 = call i128 @__asm_cvtsi2sd(i32 %11), !insn.addr !85
  %22 = call i128 @__asm_movsd(i64 4596827742536767164), !insn.addr !86
  %23 = call i128 @__asm_mulsd(i128 %21, i128 %22), !insn.addr !87
  %24 = call i128 @__asm_pxor(i128 %xmm2.012.reload, i128 %xmm2.012.reload), !insn.addr !88
  %25 = call i128 @__asm_cvtsi2sd(i32 %15), !insn.addr !89
  %26 = call i128 @__asm_movsd(i64 4604617168452267173), !insn.addr !90
  %27 = call i128 @__asm_mulsd(i128 %26, i128 %25), !insn.addr !91
  %28 = call i128 @__asm_addsd(i128 %23, i128 %27), !insn.addr !92
  %29 = call i128 @__asm_pxor(i128 %25, i128 %25), !insn.addr !93
  %30 = call i128 @__asm_cvtsi2sd(i32 %19), !insn.addr !94
  %31 = call i128 @__asm_movsd(i64 4589866978952703325), !insn.addr !95
  %32 = call i128 @__asm_mulsd(i128 %31, i128 %30), !insn.addr !96
  %33 = call i128 @__asm_addsd(i128 %28, i128 %32), !insn.addr !97
  %34 = call i128 @__asm_movsd(i64 4602678819172646912), !insn.addr !98
  %35 = call i128 @__asm_addsd(i128 %34, i128 %33), !insn.addr !99
  %36 = call i32 @__asm_cvttsd2si(i128 %35), !insn.addr !100
  %37 = add i32 %36, %stack_var_-40.010.reload, !insn.addr !101
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 6
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !102
  store i128 %30, i128* %xmm2.012.reg2mem, !insn.addr !102
  store i128 %33, i128* %xmm1.011.reg2mem, !insn.addr !102
  store i32 %37, i32* %stack_var_-40.010.reg2mem, !insn.addr !102
  br i1 %exitcond, label %dec_label_pc_1505, label %dec_label_pc_1432, !insn.addr !102

dec_label_pc_1505:                                ; preds = %dec_label_pc_1432
  %38 = add nuw nsw i32 %storemerge717.reload, 1, !insn.addr !103
  %exitcond30 = icmp eq i32 %38, 8
  store i32 %38, i32* %storemerge717.reg2mem, !insn.addr !104
  store i128 %30, i128* %xmm2.116.reg2mem, !insn.addr !104
  store i128 %33, i128* %xmm1.115.reg2mem, !insn.addr !104
  store i32 %37, i32* %stack_var_-40.114.reg2mem, !insn.addr !104
  br i1 %exitcond30, label %dec_label_pc_1517, label %dec_label_pc_14f7.preheader, !insn.addr !104

dec_label_pc_14f7.preheader:                      ; preds = %dec_label_pc_1505, %dec_label_pc_1509.preheader
  %stack_var_-40.114.reload = load i32, i32* %stack_var_-40.114.reg2mem
  %xmm1.115.reload = load i128, i128* %xmm1.115.reg2mem
  %xmm2.116.reload = load i128, i128* %xmm2.116.reg2mem
  %storemerge717.reload = load i32, i32* %storemerge717.reg2mem
  %39 = add nuw nsw i32 %storemerge717.reload, %storemerge24.reload, !insn.addr !105
  %40 = mul i32 %39, %2, !insn.addr !106
  %41 = add i32 %40, %storemerge620.reload, !insn.addr !107
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm2.116.reload, i128* %xmm2.012.reg2mem
  store i128 %xmm1.115.reload, i128* %xmm1.011.reg2mem
  store i32 %stack_var_-40.114.reload, i32* %stack_var_-40.010.reg2mem
  br label %dec_label_pc_1432

dec_label_pc_1517:                                ; preds = %dec_label_pc_1505
  %42 = call i32 @putchar(i32 32), !insn.addr !108
  %43 = add i32 %storemerge620.reload, 6, !insn.addr !109
  %44 = icmp slt i32 %43, %2, !insn.addr !72
  store i32 %43, i32* %storemerge620.reg2mem, !insn.addr !72
  store i128 %30, i128* %xmm2.219.reg2mem, !insn.addr !72
  store i128 %33, i128* %xmm1.218.reg2mem, !insn.addr !72
  store i128 %33, i128* %xmm1.2.lcssa.reg2mem, !insn.addr !72
  store i128 %30, i128* %xmm2.2.lcssa.reg2mem, !insn.addr !72
  br i1 %44, label %dec_label_pc_1509.preheader, label %dec_label_pc_157d, !insn.addr !72

dec_label_pc_1509.preheader:                      ; preds = %dec_label_pc_1571.preheader, %dec_label_pc_1517
  %xmm1.218.reload = load i128, i128* %xmm1.218.reg2mem
  %xmm2.219.reload = load i128, i128* %xmm2.219.reg2mem
  %storemerge620.reload = load i32, i32* %storemerge620.reg2mem
  store i32 0, i32* %storemerge717.reg2mem
  store i128 %xmm2.219.reload, i128* %xmm2.116.reg2mem
  store i128 %xmm1.218.reload, i128* %xmm1.115.reg2mem
  store i32 0, i32* %stack_var_-40.114.reg2mem
  br label %dec_label_pc_14f7.preheader

dec_label_pc_157d:                                ; preds = %dec_label_pc_1517, %dec_label_pc_1571.preheader
  %xmm2.2.lcssa.reload = load i128, i128* %xmm2.2.lcssa.reg2mem
  %xmm1.2.lcssa.reload = load i128, i128* %xmm1.2.lcssa.reg2mem
  %45 = call i32 @putchar(i32 10), !insn.addr !110
  %46 = add i32 %storemerge24.reload, 8, !insn.addr !111
  %47 = icmp slt i32 %46, %0, !insn.addr !70
  store i32 %46, i32* %storemerge24.reg2mem, !insn.addr !70
  store i128 %xmm2.2.lcssa.reload, i128* %xmm2.323.reg2mem, !insn.addr !70
  store i128 %xmm1.2.lcssa.reload, i128* %xmm1.322.reg2mem, !insn.addr !70
  br i1 %47, label %dec_label_pc_1571.preheader, label %dec_label_pc_158f.dec_label_pc_159b_crit_edge, !insn.addr !70

dec_label_pc_1571.preheader:                      ; preds = %dec_label_pc_1571.preheader.lr.ph, %dec_label_pc_157d
  %xmm1.322.reload = load i128, i128* %xmm1.322.reg2mem
  %xmm2.323.reload = load i128, i128* %xmm2.323.reg2mem
  %storemerge24.reload = load i32, i32* %storemerge24.reg2mem
  store i32 0, i32* %storemerge620.reg2mem, !insn.addr !72
  store i128 %xmm2.323.reload, i128* %xmm2.219.reg2mem, !insn.addr !72
  store i128 %xmm1.322.reload, i128* %xmm1.218.reg2mem, !insn.addr !72
  store i128 %xmm1.322.reload, i128* %xmm1.2.lcssa.reg2mem, !insn.addr !72
  store i128 %xmm2.323.reload, i128* %xmm2.2.lcssa.reg2mem, !insn.addr !72
  br i1 %3, label %dec_label_pc_1509.preheader, label %dec_label_pc_157d, !insn.addr !72

dec_label_pc_158f.dec_label_pc_159b_crit_edge:    ; preds = %dec_label_pc_157d
  %phitmp = zext i32 %46 to i64
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_159b

dec_label_pc_159b:                                ; preds = %dec_label_pc_158f.dec_label_pc_159b_crit_edge, %dec_label_pc_13e5
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !112

; uselistorder directives
  uselistorder i32 %storemerge24.reload, { 1, 0 }
  uselistorder i128 %xmm2.323.reload, { 1, 0 }
  uselistorder i128 %xmm1.322.reload, { 1, 0 }
  uselistorder i32 %46, { 1, 0, 2 }
  uselistorder i32 %storemerge620.reload, { 1, 0 }
  uselistorder i32 %storemerge717.reload, { 1, 0 }
  uselistorder i128 %25, { 2, 1, 0 }
  uselistorder i128 %xmm2.012.reload, { 1, 0 }
  uselistorder i128 %xmm1.011.reload, { 1, 0 }
  uselistorder i32 %2, { 2, 0, 1 }
  uselistorder i32 %0, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm2.012.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm1.011.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-40.010.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge717.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm2.116.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm1.115.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-40.114.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge620.reg2mem, { 1, 0, 2 }
  uselistorder i128* %xmm2.219.reg2mem, { 1, 0, 2 }
  uselistorder i128* %xmm1.218.reg2mem, { 1, 0, 2 }
  uselistorder i128* %xmm1.2.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm2.2.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 8, { 1, 0 }
  uselistorder i64 1, { 0, 2, 1 }
  uselistorder i32 0, { 1, 2, 3, 0, 5, 6, 4, 7, 8 }
  uselistorder label %dec_label_pc_1571.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_157d, { 1, 0 }
  uselistorder label %dec_label_pc_14f7.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1432, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_159f:
  %rax.1.reg2mem = alloca i64, !insn.addr !113
  %stack_var_-32 = alloca i32, align 4
  %stack_var_-28 = alloca i32, align 4
  %0 = trunc i64 %argc to i32, !insn.addr !114
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !115
  %2 = icmp sgt i32 %0, 1, !insn.addr !116
  br i1 %2, label %dec_label_pc_15ec, label %dec_label_pc_15c7, !insn.addr !116

dec_label_pc_15c7:                                ; preds = %dec_label_pc_159f
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_20d0, i64 0, i64 0), i8** %argv), !insn.addr !117
  br label %dec_label_pc_1641, !insn.addr !118

dec_label_pc_15ec:                                ; preds = %dec_label_pc_159f
  %4 = ptrtoint i8** %argv to i64, !insn.addr !119
  %5 = add i64 %4, 8, !insn.addr !120
  %6 = inttoptr i64 %5 to i64*, !insn.addr !121
  %7 = load i64, i64* %6, align 8, !insn.addr !121
  %8 = bitcast i32* %stack_var_-32 to i64*, !insn.addr !122
  %9 = bitcast i32* %stack_var_-28 to i64*, !insn.addr !122
  %10 = call i64 @loadImage(i64 %7, i64* nonnull %8, i64* nonnull %9), !insn.addr !122
  %11 = icmp eq i64 %10, 0, !insn.addr !123
  %12 = icmp eq i1 %11, false, !insn.addr !124
  br i1 %12, label %dec_label_pc_161c, label %dec_label_pc_1641, !insn.addr !124

dec_label_pc_161c:                                ; preds = %dec_label_pc_15ec
  %13 = load i32, i32* %stack_var_-28, align 4, !insn.addr !125
  %14 = zext i32 %13 to i64, !insn.addr !125
  %15 = load i32, i32* %stack_var_-32, align 4, !insn.addr !126
  %16 = zext i32 %15 to i64, !insn.addr !127
  %17 = call i64 @convertToAscii(i64 %10, i64 %16, i64 %14), !insn.addr !128
  %18 = inttoptr i64 %10 to i64*, !insn.addr !129
  call void @free(i64* %18), !insn.addr !129
  br label %dec_label_pc_1641, !insn.addr !130

dec_label_pc_1641:                                ; preds = %dec_label_pc_15ec, %dec_label_pc_161c, %dec_label_pc_15c7
  %19 = call i64 @__readfsqword(i64 40), !insn.addr !131
  %20 = icmp eq i64 %1, %19, !insn.addr !131
  store i64 0, i64* %rax.1.reg2mem, !insn.addr !132
  br i1 %20, label %dec_label_pc_1655, label %dec_label_pc_1650, !insn.addr !132

dec_label_pc_1650:                                ; preds = %dec_label_pc_1641
  call void @__stack_chk_fail(), !insn.addr !133
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !133
  br label %dec_label_pc_1655, !insn.addr !133

dec_label_pc_1655:                                ; preds = %dec_label_pc_1650, %dec_label_pc_1641
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !134

; uselistorder directives
  uselistorder i64 %10, { 1, 0, 2 }
  uselistorder i64 0, { 0, 17, 8, 9, 2, 1, 5, 4, 10, 11, 3, 12, 13, 14, 15, 18, 7, 6, 19, 16 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1641, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1658:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !135

; uselistorder directives
  uselistorder i32 1, { 1, 30, 28, 29, 3, 33, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 26, 25, 27, 31, 23, 22, 21, 2, 0, 32, 24 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!31 = !{i64 4681}
!32 = !{i64 4711}
!33 = !{i64 4743}
!34 = !{i64 4752}
!35 = !{i64 4757}
!36 = !{i64 4781}
!37 = !{i64 4791}
!38 = !{i64 4820}
!39 = !{i64 4864}
!40 = !{i64 4868}
!41 = !{i64 4880}
!42 = !{i64 4892}
!43 = !{i64 4902}
!44 = !{i64 4910}
!45 = !{i64 4914}
!46 = !{i64 4917}
!47 = !{i64 4920}
!48 = !{i64 4922}
!49 = !{i64 4925}
!50 = !{i64 4928}
!51 = !{i64 4937}
!52 = !{i64 4946}
!53 = !{i64 5032}
!54 = !{i64 4970}
!55 = !{i64 4973}
!56 = !{i64 4977}
!57 = !{i64 4991}
!58 = !{i64 4998}
!59 = !{i64 5017}
!60 = !{i64 5041}
!61 = !{i64 5053}
!62 = !{i64 5062}
!63 = !{i64 5067}
!64 = !{i64 5075}
!65 = !{i64 5084}
!66 = !{i64 5086}
!67 = !{i64 5092}
!68 = !{i64 5093}
!69 = !{i64 5522}
!70 = !{i64 5525}
!71 = !{i64 5492}
!72 = !{i64 5495}
!73 = !{i64 5190}
!74 = !{i64 5196}
!75 = !{i64 5204}
!76 = !{i64 5214}
!77 = !{i64 5220}
!78 = !{i64 5236}
!79 = !{i64 5239}
!80 = !{i64 5245}
!81 = !{i64 5261}
!82 = !{i64 5264}
!83 = !{i64 5270}
!84 = !{i64 5273}
!85 = !{i64 5277}
!86 = !{i64 5282}
!87 = !{i64 5290}
!88 = !{i64 5294}
!89 = !{i64 5298}
!90 = !{i64 5303}
!91 = !{i64 5311}
!92 = !{i64 5315}
!93 = !{i64 5319}
!94 = !{i64 5323}
!95 = !{i64 5328}
!96 = !{i64 5336}
!97 = !{i64 5340}
!98 = !{i64 5344}
!99 = !{i64 5352}
!100 = !{i64 5356}
!101 = !{i64 5360}
!102 = !{i64 5375}
!103 = !{i64 5381}
!104 = !{i64 5393}
!105 = !{i64 5176}
!106 = !{i64 5178}
!107 = !{i64 5188}
!108 = !{i64 5476}
!109 = !{i64 5486}
!110 = !{i64 5506}
!111 = !{i64 5516}
!112 = !{i64 5534}
!113 = !{i64 5535}
!114 = !{i64 5547}
!115 = !{i64 5554}
!116 = !{i64 5573}
!117 = !{i64 5600}
!118 = !{i64 5610}
!119 = !{i64 5612}
!120 = !{i64 5616}
!121 = !{i64 5620}
!122 = !{i64 5637}
!123 = !{i64 5646}
!124 = !{i64 5651}
!125 = !{i64 5660}
!126 = !{i64 5663}
!127 = !{i64 5670}
!128 = !{i64 5675}
!129 = !{i64 5687}
!130 = !{i64 5692}
!131 = !{i64 5701}
!132 = !{i64 5710}
!133 = !{i64 5712}
!134 = !{i64 5718}
!135 = !{i64 5732}
