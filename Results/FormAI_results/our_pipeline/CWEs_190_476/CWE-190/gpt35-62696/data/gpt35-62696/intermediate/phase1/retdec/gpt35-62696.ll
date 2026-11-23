source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2118 = local_unnamed_addr constant i64 4643176031446892544
@global_var_2120 = local_unnamed_addr constant i64 4643263992377114624
@global_var_2008 = constant [34 x i8] c"Enter the filename of the image: \00"
@global_var_202a = constant [3 x i8] c"%s\00"
@global_var_202d = constant [3 x i8] c"rb\00"
@global_var_2030 = constant [28 x i8] c"Error: Could not open file.\00"
@global_var_2050 = constant [56 x i8] c"Enter the desired brightness adjustment (-255 to 255): \00"
@global_var_2088 = constant [3 x i8] c"%d\00"
@global_var_2090 = constant [54 x i8] c"Enter the desired contrast adjustment (-100 to 100): \00"
@global_var_20c6 = constant [3 x i8] c"wb\00"
@global_var_20c9 = constant [11 x i8] c"output.bmp\00"
@global_var_20d8 = constant [58 x i8] c"Done! Check the file 'output.bmp' for the adjusted image.\00"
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

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1160(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %_IO_FILE* @function_1170(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_1190(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5368, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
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

define i64 @flip_horizontal(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1289:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !33
  %storemerge10.reg2mem = alloca i32, !insn.addr !33
  %storemerge89.reg2mem = alloca i32, !insn.addr !33
  %0 = trunc i64 %arg2 to i32, !insn.addr !34
  %1 = icmp sgt i32 %0, 0, !insn.addr !35
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !35
  br i1 %1, label %dec_label_pc_1335.preheader.lr.ph, label %dec_label_pc_135a, !insn.addr !35

dec_label_pc_1335.preheader.lr.ph:                ; preds = %dec_label_pc_1289
  %2 = trunc i64 %arg1 to i32, !insn.addr !36
  %3 = trunc i64 %arg1 to i32
  %4 = icmp slt i32 %3, 0
  %5 = zext i1 %4 to i32
  %6 = add i32 %5, %2, !insn.addr !37
  %7 = ashr i32 %6, 1, !insn.addr !38
  %8 = zext i32 %7 to i64, !insn.addr !38
  %9 = icmp eq i32 %7, 0, !insn.addr !39
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_1335.preheader

dec_label_pc_12b3:                                ; preds = %dec_label_pc_12b3.lr.ph, %dec_label_pc_12b3
  %storemerge89.reload = load i32, i32* %storemerge89.reg2mem
  %10 = add i32 %storemerge89.reload, %26, !insn.addr !40
  %11 = sext i32 %10 to i64, !insn.addr !41
  %12 = add i64 %11, %arg3, !insn.addr !42
  %13 = inttoptr i64 %12 to i8*, !insn.addr !43
  %14 = load i8, i8* %13, align 1, !insn.addr !43
  %15 = sub i32 0, %storemerge89.reload
  %16 = sub i32 %15, 1
  %17 = add i32 %27, %16, !insn.addr !44
  %18 = sext i32 %17 to i64, !insn.addr !45
  %19 = add i64 %18, %arg3, !insn.addr !46
  %20 = inttoptr i64 %19 to i8*, !insn.addr !47
  %21 = load i8, i8* %20, align 1, !insn.addr !47
  store i8 %21, i8* %13, align 1, !insn.addr !48
  store i8 %14, i8* %20, align 1, !insn.addr !49
  %22 = add i32 %storemerge89.reload, 1, !insn.addr !50
  %23 = sext i32 %22 to i64, !insn.addr !39
  %24 = icmp slt i64 %23, %8, !insn.addr !39
  store i32 %22, i32* %storemerge89.reg2mem, !insn.addr !39
  br i1 %24, label %dec_label_pc_12b3, label %dec_label_pc_134a, !insn.addr !39

dec_label_pc_134a:                                ; preds = %dec_label_pc_12b3, %dec_label_pc_1335.preheader
  %25 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !51
  %exitcond = icmp eq i32 %25, %0
  store i32 %25, i32* %storemerge10.reg2mem, !insn.addr !35
  br i1 %exitcond, label %dec_label_pc_134e.dec_label_pc_135a_crit_edge, label %dec_label_pc_1335.preheader, !insn.addr !35

dec_label_pc_1335.preheader:                      ; preds = %dec_label_pc_134a, %dec_label_pc_1335.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %9, label %dec_label_pc_134a, label %dec_label_pc_12b3.lr.ph, !insn.addr !39

dec_label_pc_12b3.lr.ph:                          ; preds = %dec_label_pc_1335.preheader
  %26 = mul i32 %storemerge10.reload, %2, !insn.addr !52
  %27 = add i32 %26, %2, !insn.addr !53
  store i32 0, i32* %storemerge89.reg2mem
  br label %dec_label_pc_12b3

dec_label_pc_134e.dec_label_pc_135a_crit_edge:    ; preds = %dec_label_pc_134a
  %phitmp = and i64 %arg2, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_135a

dec_label_pc_135a:                                ; preds = %dec_label_pc_134e.dec_label_pc_135a_crit_edge, %dec_label_pc_1289
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !54

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i32 %storemerge89.reload, { 0, 2, 1 }
  uselistorder i32* %storemerge89.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_134a, { 1, 0 }
}

define i64 @adjust_brightness(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_135e:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !55
  %storemerge10.reg2mem = alloca i32, !insn.addr !55
  %indvars.iv.reg2mem = alloca i64, !insn.addr !55
  %0 = trunc i64 %arg2 to i32, !insn.addr !56
  %1 = icmp sgt i32 %0, 0, !insn.addr !57
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !57
  br i1 %1, label %dec_label_pc_13eb.preheader.lr.ph, label %dec_label_pc_1403, !insn.addr !57

dec_label_pc_13eb.preheader.lr.ph:                ; preds = %dec_label_pc_135e
  %2 = trunc i64 %arg1 to i32, !insn.addr !58
  %3 = icmp sgt i32 %2, 0, !insn.addr !59
  %4 = trunc i64 %arg4 to i32
  %wide.trip.count = and i64 %arg1, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_13eb.preheader

dec_label_pc_1385:                                ; preds = %dec_label_pc_1385, %dec_label_pc_1385.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = trunc i64 %indvars.iv.reload to i32
  %6 = add i32 %19, %5, !insn.addr !60
  %7 = sext i32 %6 to i64, !insn.addr !61
  %8 = add i64 %7, %arg3, !insn.addr !62
  %9 = inttoptr i64 %8 to i8*, !insn.addr !63
  %10 = load i8, i8* %9, align 1, !insn.addr !63
  %11 = zext i8 %10 to i32, !insn.addr !64
  %12 = add i32 %11, %4, !insn.addr !64
  %13 = icmp slt i32 %12, 0, !insn.addr !65
  %14 = icmp eq i1 %13, false, !insn.addr !66
  %15 = icmp slt i32 %12, 255
  %spec.select = select i1 %15, i32 %12, i32 255
  %16 = trunc i32 %spec.select to i8
  %17 = select i1 %14, i8 %16, i8 0, !insn.addr !67
  store i8 %17, i8* %9, align 1, !insn.addr !67
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !59
  br i1 %exitcond, label %dec_label_pc_13f3, label %dec_label_pc_1385, !insn.addr !59

dec_label_pc_13f3:                                ; preds = %dec_label_pc_1385, %dec_label_pc_13eb.preheader
  %18 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !68
  %exitcond12 = icmp eq i32 %18, %0
  store i32 %18, i32* %storemerge10.reg2mem, !insn.addr !57
  br i1 %exitcond12, label %dec_label_pc_13f7.dec_label_pc_1403_crit_edge, label %dec_label_pc_13eb.preheader, !insn.addr !57

dec_label_pc_13eb.preheader:                      ; preds = %dec_label_pc_13f3, %dec_label_pc_13eb.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %3, label %dec_label_pc_1385.lr.ph, label %dec_label_pc_13f3, !insn.addr !59

dec_label_pc_1385.lr.ph:                          ; preds = %dec_label_pc_13eb.preheader
  %19 = mul i32 %storemerge10.reload, %2, !insn.addr !69
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1385

dec_label_pc_13f7.dec_label_pc_1403_crit_edge:    ; preds = %dec_label_pc_13f3
  %phitmp = and i64 %arg2, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1403

dec_label_pc_1403:                                ; preds = %dec_label_pc_13f7.dec_label_pc_1403_crit_edge, %dec_label_pc_135e
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !70

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_13f3, { 1, 0 }
  uselistorder label %dec_label_pc_1385, { 1, 0 }
}

define i64 @adjust_contrast(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1407:
  %0 = alloca i128
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !71
  %xmm0.19.reg2mem = alloca i128, !insn.addr !71
  %storemerge10.reg2mem = alloca i32, !insn.addr !71
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !71
  %xmm0.07.reg2mem = alloca i128, !insn.addr !71
  %indvars.iv.reg2mem = alloca i64, !insn.addr !71
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = trunc i64 %arg4 to i32, !insn.addr !72
  %4 = call i128 @__asm_pxor(i128 %2, i128 %2), !insn.addr !73
  %5 = call i128 @__asm_cvtsi2sd(i32 %3), !insn.addr !74
  %6 = call i128 @__asm_movsd(i64 4643176031446892544), !insn.addr !75
  %7 = call i128 @__asm_addsd(i128 %5, i128 %6), !insn.addr !76
  %8 = call i128 @__asm_movsd(i64 4643263992377114624), !insn.addr !77
  %9 = call i128 @__asm_mulsd(i128 %8, i128 %7), !insn.addr !78
  %10 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !79
  %11 = call i128 @__asm_cvtsi2sd(i32 %3), !insn.addr !80
  %12 = call i128 @__asm_movsd(i64 4643263992377114624), !insn.addr !81
  %13 = call i128 @__asm_movapd(i128 %12), !insn.addr !82
  %14 = call i128 @__asm_subsd(i128 %13, i128 %11), !insn.addr !83
  %15 = call i128 @__asm_movsd(i64 4643176031446892544), !insn.addr !84
  %16 = call i128 @__asm_mulsd(i128 %15, i128 %14), !insn.addr !85
  %17 = call i128 @__asm_divsd(i128 %9, i128 %16), !insn.addr !86
  %18 = call i128 @__asm_cvtsd2ss(i128 %17), !insn.addr !87
  %19 = call i64 @__asm_movss(i128 %18), !insn.addr !88
  %20 = trunc i64 %arg2 to i32, !insn.addr !89
  %21 = icmp sgt i32 %20, 0, !insn.addr !90
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !90
  br i1 %21, label %dec_label_pc_14e0.preheader.lr.ph, label %dec_label_pc_14f4, !insn.addr !90

dec_label_pc_14e0.preheader.lr.ph:                ; preds = %dec_label_pc_1407
  %22 = trunc i64 %19 to i32, !insn.addr !88
  %23 = trunc i64 %arg1 to i32, !insn.addr !91
  %24 = icmp sgt i32 %23, 0, !insn.addr !92
  %wide.trip.count = and i64 %arg1, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  store i128 %18, i128* %xmm0.19.reg2mem
  br label %dec_label_pc_14e0.preheader

dec_label_pc_1481:                                ; preds = %dec_label_pc_1481, %dec_label_pc_1481.lr.ph
  %xmm0.07.reload = load i128, i128* %xmm0.07.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %25 = trunc i64 %indvars.iv.reload to i32
  %26 = add i32 %43, %25, !insn.addr !93
  %27 = sext i32 %26 to i64, !insn.addr !94
  %28 = add i64 %27, %arg3, !insn.addr !95
  %29 = inttoptr i64 %28 to i8*, !insn.addr !96
  %30 = load i8, i8* %29, align 1, !insn.addr !96
  %31 = zext i8 %30 to i32, !insn.addr !97
  %32 = add nsw i32 %31, -128, !insn.addr !97
  %33 = call i128 @__asm_pxor(i128 %xmm0.07.reload, i128 %xmm0.07.reload), !insn.addr !98
  %34 = call i128 @__asm_cvtsi2ss(i32 %32), !insn.addr !99
  %35 = call i128 @__asm_movaps(i128 %34), !insn.addr !100
  %36 = call i128 @__asm_mulss(i128 %35, i32 %22), !insn.addr !101
  %37 = load i32, i32* inttoptr (i64 8488 to i32*), align 8, !insn.addr !102
  %38 = call i128 @__asm_movss.1(i32 %37), !insn.addr !102
  %39 = call i128 @__asm_addss(i128 %38, i128 %36), !insn.addr !103
  %40 = call i32 @__asm_cvttss2si(i128 %39), !insn.addr !104
  %41 = trunc i32 %40 to i8, !insn.addr !105
  store i8 %41, i8* %29, align 1, !insn.addr !105
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !92
  store i128 %39, i128* %xmm0.07.reg2mem, !insn.addr !92
  store i128 %39, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !92
  br i1 %exitcond, label %dec_label_pc_14e8, label %dec_label_pc_1481, !insn.addr !92

dec_label_pc_14e8:                                ; preds = %dec_label_pc_1481, %dec_label_pc_14e0.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %42 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !106
  %exitcond14 = icmp eq i32 %42, %20
  store i32 %42, i32* %storemerge10.reg2mem, !insn.addr !90
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.19.reg2mem, !insn.addr !90
  br i1 %exitcond14, label %dec_label_pc_14ec.dec_label_pc_14f4_crit_edge, label %dec_label_pc_14e0.preheader, !insn.addr !90

dec_label_pc_14e0.preheader:                      ; preds = %dec_label_pc_14e8, %dec_label_pc_14e0.preheader.lr.ph
  %xmm0.19.reload = load i128, i128* %xmm0.19.reg2mem
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  store i128 %xmm0.19.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !92
  br i1 %24, label %dec_label_pc_1481.lr.ph, label %dec_label_pc_14e8, !insn.addr !92

dec_label_pc_1481.lr.ph:                          ; preds = %dec_label_pc_14e0.preheader
  %43 = mul i32 %storemerge10.reload, %23, !insn.addr !107
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm0.19.reload, i128* %xmm0.07.reg2mem
  br label %dec_label_pc_1481

dec_label_pc_14ec.dec_label_pc_14f4_crit_edge:    ; preds = %dec_label_pc_14e8
  %phitmp = and i64 %arg2, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_14f4

dec_label_pc_14f4:                                ; preds = %dec_label_pc_14ec.dec_label_pc_14f4_crit_edge, %dec_label_pc_1407
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !108

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i128 %xmm0.07.reload, { 1, 0 }
  uselistorder i32 %3, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.07.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i128* %0, { 1, 0 }
  uselistorder label %dec_label_pc_14e8, { 1, 0 }
  uselistorder label %dec_label_pc_1481, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14f8:
  %rax.0.reg2mem = alloca i64, !insn.addr !109
  %storemerge.reg2mem = alloca i64, !insn.addr !109
  %stack_var_-60 = alloca i64, align 8
  %stack_var_-64 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !110
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !111
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202a, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !112
  %3 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !113
  %4 = call %_IO_FILE* @fopen(i8* nonnull %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202d, i64 0, i64 0)), !insn.addr !113
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !114
  %6 = icmp eq i1 %5, false, !insn.addr !115
  br i1 %6, label %dec_label_pc_157c, label %dec_label_pc_1563, !insn.addr !115

dec_label_pc_1563:                                ; preds = %dec_label_pc_14f8
  %7 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !116
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !117
  br label %dec_label_pc_17a1, !insn.addr !117

dec_label_pc_157c:                                ; preds = %dec_label_pc_14f8
  %8 = call i32 @fseek(%_IO_FILE* %4, i32 18, i32 0), !insn.addr !118
  %9 = call i32 @fread(i64* nonnull %stack_var_-72, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !119
  %10 = call i32 @fread(i64* nonnull %stack_var_-68, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !120
  %11 = call i32 @fseek(%_IO_FILE* %4, i32 54, i32 0), !insn.addr !121
  %12 = load i64, i64* %stack_var_-72, align 8, !insn.addr !122
  %13 = load i64, i64* %stack_var_-68, align 8, !insn.addr !123
  %sext = mul i64 %12, 4294967296
  %14 = ashr exact i64 %sext, 32, !insn.addr !124
  %sext2 = mul i64 %13, 4294967296
  %15 = ashr exact i64 %sext2, 32, !insn.addr !124
  %16 = mul nsw i64 %15, %14, !insn.addr !124
  %17 = trunc i64 %16 to i32, !insn.addr !125
  %18 = mul i32 %17, 3, !insn.addr !126
  %19 = call i64* @malloc(i32 %18), !insn.addr !127
  %20 = ptrtoint i64* %19 to i64, !insn.addr !127
  %21 = load i64, i64* %stack_var_-72, align 8, !insn.addr !128
  %22 = load i64, i64* %stack_var_-68, align 8, !insn.addr !129
  %sext3 = mul i64 %21, 4294967296
  %23 = ashr exact i64 %sext3, 32, !insn.addr !130
  %sext4 = mul i64 %22, 4294967296
  %24 = ashr exact i64 %sext4, 32, !insn.addr !130
  %25 = mul nsw i64 %24, %23, !insn.addr !130
  %26 = trunc i64 %25 to i32, !insn.addr !131
  %27 = mul i32 %26, 3, !insn.addr !132
  %28 = call i32 @fread(i64* %19, i32 1, i32 %27, %_IO_FILE* %4), !insn.addr !133
  %29 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !134
  %30 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([56 x i8], [56 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !135
  %31 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2088, i64 0, i64 0), i64* nonnull %stack_var_-64), !insn.addr !136
  %32 = load i64, i64* %stack_var_-64, align 8, !insn.addr !137
  %33 = and i64 %32, 4294967295, !insn.addr !137
  %34 = load i64, i64* %stack_var_-68, align 8, !insn.addr !138
  %35 = and i64 %34, 4294967295, !insn.addr !138
  %36 = load i64, i64* %stack_var_-72, align 8, !insn.addr !139
  %37 = and i64 %36, 4294967295, !insn.addr !140
  %38 = call i64 @adjust_brightness(i64 %37, i64 %35, i64 %20, i64 %33), !insn.addr !141
  %39 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !142
  %40 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2088, i64 0, i64 0), i64* nonnull %stack_var_-60), !insn.addr !143
  %41 = load i64, i64* %stack_var_-60, align 8, !insn.addr !144
  %42 = and i64 %41, 4294967295, !insn.addr !144
  %43 = load i64, i64* %stack_var_-68, align 8, !insn.addr !145
  %44 = and i64 %43, 4294967295, !insn.addr !145
  %45 = load i64, i64* %stack_var_-72, align 8, !insn.addr !146
  %46 = and i64 %45, 4294967295, !insn.addr !147
  %47 = call i64 @adjust_contrast(i64 %46, i64 %44, i64 %20, i64 %42), !insn.addr !148
  %48 = load i64, i64* %stack_var_-68, align 8, !insn.addr !149
  %49 = load i64, i64* %stack_var_-72, align 8, !insn.addr !150
  %50 = and i64 %48, 4294967295, !insn.addr !151
  %51 = and i64 %49, 4294967295, !insn.addr !152
  %52 = call i64 @flip_horizontal(i64 %51, i64 %50, i64 %20), !insn.addr !153
  %53 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_20c9, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20c6, i64 0, i64 0)), !insn.addr !154
  %54 = call i32 @fseek(%_IO_FILE* %53, i32 18, i32 0), !insn.addr !155
  %55 = call i32 @fwrite(i64* nonnull %stack_var_-72, i32 4, i32 1, %_IO_FILE* %53), !insn.addr !156
  %56 = call i32 @fwrite(i64* nonnull %stack_var_-68, i32 4, i32 1, %_IO_FILE* %53), !insn.addr !157
  %57 = call i32 @fseek(%_IO_FILE* %53, i32 54, i32 0), !insn.addr !158
  %58 = load i64, i64* %stack_var_-72, align 8, !insn.addr !159
  %59 = load i64, i64* %stack_var_-68, align 8, !insn.addr !160
  %sext5 = mul i64 %58, 4294967296
  %60 = ashr exact i64 %sext5, 32, !insn.addr !161
  %sext6 = mul i64 %59, 4294967296
  %61 = ashr exact i64 %sext6, 32, !insn.addr !161
  %62 = mul nsw i64 %61, %60, !insn.addr !161
  %63 = trunc i64 %62 to i32, !insn.addr !162
  %64 = mul i32 %63, 3, !insn.addr !163
  %65 = call i32 @fwrite(i64* %19, i32 1, i32 %64, %_IO_FILE* %53), !insn.addr !164
  %66 = call i32 @fclose(%_IO_FILE* %53), !insn.addr !165
  call void @free(i64* %19), !insn.addr !166
  %67 = call i32 @puts(i8* getelementptr inbounds ([58 x i8], [58 x i8]* @global_var_20d8, i64 0, i64 0)), !insn.addr !167
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !168
  br label %dec_label_pc_17a1, !insn.addr !168

dec_label_pc_17a1:                                ; preds = %dec_label_pc_157c, %dec_label_pc_1563
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %68 = call i64 @__readfsqword(i64 40), !insn.addr !169
  %69 = icmp eq i64 %0, %68, !insn.addr !169
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !170
  br i1 %69, label %dec_label_pc_17b5, label %dec_label_pc_17b0, !insn.addr !170

dec_label_pc_17b0:                                ; preds = %dec_label_pc_17a1
  call void @__stack_chk_fail(), !insn.addr !171
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !171
  br label %dec_label_pc_17b5, !insn.addr !171

dec_label_pc_17b5:                                ; preds = %dec_label_pc_17b0, %dec_label_pc_17a1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !172

; uselistorder directives
  uselistorder %_IO_FILE* %4, { 1, 0, 5, 4, 3, 2, 6 }
  uselistorder i64* %stack_var_-72, { 2, 0, 3, 4, 5, 6, 7, 1 }
  uselistorder i64* %stack_var_-40, { 1, 0 }
  uselistorder i64* %stack_var_-68, { 2, 0, 3, 4, 5, 6, 7, 1 }
  uselistorder i64* %stack_var_-64, { 1, 0 }
  uselistorder i64* %stack_var_-60, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 2, 1, 0, 3 }
  uselistorder i64 4294967295, { 5, 6, 7, 8, 9, 10, 11, 12, 1, 0, 3, 2, 4 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 3, 2, 1, 0, 4 }
  uselistorder i32 0, { 12, 13, 14, 15, 0, 6, 7, 16, 1, 8, 9, 3, 4, 2, 10, 5, 11 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 0, 1, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2, 3 }
  uselistorder i64 0, { 0, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 2, 1, 4, 3, 5, 29, 7, 6, 30, 28 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_17b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173

; uselistorder directives
  uselistorder i32 1, { 2, 19, 20, 21, 22, 23, 24, 29, 28, 27, 26, 25, 4, 3, 31, 10, 9, 8, 7, 6, 5, 0, 32, 13, 12, 11, 34, 33, 18, 35, 16, 15, 14, 1, 30, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_addsd(i128, i128) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i128 @__asm_movapd(i128) local_unnamed_addr

declare i128 @__asm_subsd(i128, i128) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsd2ss(i128) local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movaps(i128) local_unnamed_addr

declare i128 @__asm_mulss(i128, i32) local_unnamed_addr

declare i128 @__asm_movss.1(i32) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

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
!34 = !{i64 4945}
!35 = !{i64 4948}
!36 = !{i64 4920}
!37 = !{i64 4925}
!38 = !{i64 4927}
!39 = !{i64 4932}
!40 = !{i64 4799}
!41 = !{i64 4801}
!42 = !{i64 4808}
!43 = !{i64 4811}
!44 = !{i64 4835}
!45 = !{i64 4837}
!46 = !{i64 4844}
!47 = !{i64 4872}
!48 = !{i64 4875}
!49 = !{i64 4911}
!50 = !{i64 4913}
!51 = !{i64 4938}
!52 = !{i64 4790}
!53 = !{i64 4832}
!54 = !{i64 4957}
!55 = !{i64 4958}
!56 = !{i64 5114}
!57 = !{i64 5117}
!58 = !{i64 5102}
!59 = !{i64 5105}
!60 = !{i64 5009}
!61 = !{i64 5011}
!62 = !{i64 5018}
!63 = !{i64 5021}
!64 = !{i64 5030}
!65 = !{i64 5035}
!66 = !{i64 5039}
!67 = !{i64 5093}
!68 = !{i64 5107}
!69 = !{i64 5000}
!70 = !{i64 5126}
!71 = !{i64 5127}
!72 = !{i64 5145}
!73 = !{i64 5148}
!74 = !{i64 5152}
!75 = !{i64 5157}
!76 = !{i64 5165}
!77 = !{i64 5169}
!78 = !{i64 5177}
!79 = !{i64 5181}
!80 = !{i64 5185}
!81 = !{i64 5190}
!82 = !{i64 5198}
!83 = !{i64 5202}
!84 = !{i64 5206}
!85 = !{i64 5214}
!86 = !{i64 5218}
!87 = !{i64 5222}
!88 = !{i64 5226}
!89 = !{i64 5359}
!90 = !{i64 5362}
!91 = !{i64 5347}
!92 = !{i64 5350}
!93 = !{i64 5261}
!94 = !{i64 5263}
!95 = !{i64 5270}
!96 = !{i64 5273}
!97 = !{i64 5279}
!98 = !{i64 5282}
!99 = !{i64 5286}
!100 = !{i64 5290}
!101 = !{i64 5293}
!102 = !{i64 5298}
!103 = !{i64 5306}
!104 = !{i64 5334}
!105 = !{i64 5338}
!106 = !{i64 5352}
!107 = !{i64 5252}
!108 = !{i64 5367}
!109 = !{i64 5368}
!110 = !{i64 5380}
!111 = !{i64 5410}
!112 = !{i64 5437}
!113 = !{i64 5459}
!114 = !{i64 5468}
!115 = !{i64 5473}
!116 = !{i64 5485}
!117 = !{i64 5495}
!118 = !{i64 5517}
!119 = !{i64 5546}
!120 = !{i64 5575}
!121 = !{i64 5597}
!122 = !{i64 5602}
!123 = !{i64 5605}
!124 = !{i64 5608}
!125 = !{i64 5613}
!126 = !{i64 5615}
!127 = !{i64 5622}
!128 = !{i64 5631}
!129 = !{i64 5634}
!130 = !{i64 5637}
!131 = !{i64 5642}
!132 = !{i64 5644}
!133 = !{i64 5665}
!134 = !{i64 5677}
!135 = !{i64 5697}
!136 = !{i64 5724}
!137 = !{i64 5729}
!138 = !{i64 5732}
!139 = !{i64 5735}
!140 = !{i64 5742}
!141 = !{i64 5744}
!142 = !{i64 5764}
!143 = !{i64 5791}
!144 = !{i64 5796}
!145 = !{i64 5799}
!146 = !{i64 5802}
!147 = !{i64 5809}
!148 = !{i64 5811}
!149 = !{i64 5816}
!150 = !{i64 5819}
!151 = !{i64 5826}
!152 = !{i64 5828}
!153 = !{i64 5830}
!154 = !{i64 5855}
!155 = !{i64 5881}
!156 = !{i64 5910}
!157 = !{i64 5939}
!158 = !{i64 5961}
!159 = !{i64 5966}
!160 = !{i64 5969}
!161 = !{i64 5972}
!162 = !{i64 5977}
!163 = !{i64 5979}
!164 = !{i64 6000}
!165 = !{i64 6012}
!166 = !{i64 6024}
!167 = !{i64 6039}
!168 = !{i64 6044}
!169 = !{i64 6053}
!170 = !{i64 6062}
!171 = !{i64 6064}
!172 = !{i64 6070}
!173 = !{i64 6084}
