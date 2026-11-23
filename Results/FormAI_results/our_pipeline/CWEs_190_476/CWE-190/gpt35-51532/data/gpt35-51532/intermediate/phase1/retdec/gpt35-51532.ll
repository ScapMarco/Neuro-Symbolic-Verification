source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_200a = constant [16 x i8] c"input_image.txt\00"
@global_var_2020 = constant [35 x i8] c"Error: Unable to read input image!\00"
@global_var_2043 = constant [7 x i8] c"%d %d\0A\00"
@global_var_204a = constant [3 x i8] c"%d\00"
@global_var_2050 = constant [46 x i8] c"Enter the brightness (between -255 and 255): \00"
@global_var_2080 = constant [44 x i8] c"Enter the contrast (between -255 and 255): \00"
@global_var_20ae = constant [17 x i8] c"output_image.txt\00"
@global_var_20c0 = constant [37 x i8] c"Error: Unable to write output image!\00"
@global_var_20e5 = constant [4 x i8] c"%d \00"
@0 = external global i32
@global_var_20ec = local_unnamed_addr constant i32 1132396544
@global_var_20f0 = local_unnamed_addr constant i32 1132560384
@global_var_20f4 = local_unnamed_addr constant i32 1124073472
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"w\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c"r\00"
@global_var_20ac = constant [2 x i8] c"w\00"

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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1100(i64* %ptr) local_unnamed_addr {
dec_label_pc_1100:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1110(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1160(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1170(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1180(i32 %size) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define %_IO_FILE* @function_1190(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i32 @function_11a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_11b0(i32 %status) local_unnamed_addr {
dec_label_pc_11b0:
  call void @exit(i32 %status), !insn.addr !18
  ret void, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5529, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @flipImageHorizontally(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12a9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %storemerge89.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem = alloca i64, !insn.addr !34
  %0 = trunc i64 %arg2 to i32, !insn.addr !35
  %1 = icmp sgt i32 %0, 0, !insn.addr !36
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !36
  br i1 %1, label %dec_label_pc_1376.preheader.lr.ph, label %dec_label_pc_139b, !insn.addr !36

dec_label_pc_1376.preheader.lr.ph:                ; preds = %dec_label_pc_12a9
  %sext3 = mul i64 %arg3, 4294967296
  %2 = trunc i64 %arg3 to i32, !insn.addr !37
  %3 = icmp slt i64 %sext3, 0
  %4 = zext i1 %3 to i32
  %5 = add i32 %4, %2, !insn.addr !38
  %6 = ashr i32 %5, 1, !insn.addr !39
  %7 = zext i32 %6 to i64, !insn.addr !39
  %8 = icmp eq i32 %6, 0, !insn.addr !40
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1376.preheader

dec_label_pc_12d3:                                ; preds = %dec_label_pc_12d3.lr.ph, %dec_label_pc_12d3
  %storemerge89.reload = load i32, i32* %storemerge89.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %9 = add nsw i64 %.reload, %26, !insn.addr !41
  %10 = mul i64 %9, 4, !insn.addr !42
  %11 = add i64 %10, %arg1, !insn.addr !43
  %12 = inttoptr i64 %11 to i32*, !insn.addr !44
  %13 = load i32, i32* %12, align 4, !insn.addr !44
  %14 = sub i32 0, %storemerge89.reload
  %15 = sub i32 %14, 1
  %16 = add i32 %15, %2, !insn.addr !45
  %17 = sext i32 %16 to i64, !insn.addr !46
  %18 = add nsw i64 %26, %17, !insn.addr !47
  %19 = mul i64 %18, 4, !insn.addr !48
  %20 = add i64 %19, %arg1, !insn.addr !49
  %21 = inttoptr i64 %20 to i32*, !insn.addr !50
  %22 = load i32, i32* %21, align 4, !insn.addr !50
  store i32 %22, i32* %12, align 4, !insn.addr !51
  store i32 %13, i32* %21, align 4, !insn.addr !52
  %23 = add i32 %storemerge89.reload, 1, !insn.addr !53
  %24 = sext i32 %23 to i64, !insn.addr !40
  %25 = icmp slt i64 %24, %7, !insn.addr !40
  store i64 %24, i64* %.reg2mem, !insn.addr !40
  store i32 %23, i32* %storemerge89.reg2mem, !insn.addr !40
  br i1 %25, label %dec_label_pc_12d3, label %dec_label_pc_138b, !insn.addr !40

dec_label_pc_138b:                                ; preds = %dec_label_pc_12d3, %dec_label_pc_1376.preheader
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_139b, label %dec_label_pc_1376.preheader, !insn.addr !36

dec_label_pc_1376.preheader:                      ; preds = %dec_label_pc_138b, %dec_label_pc_1376.preheader.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  br i1 %8, label %dec_label_pc_138b, label %dec_label_pc_12d3.lr.ph, !insn.addr !40

dec_label_pc_12d3.lr.ph:                          ; preds = %dec_label_pc_1376.preheader
  %sext = mul i64 %sext3, %indvars.iv.reload
  %26 = ashr exact i64 %sext, 32, !insn.addr !54
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge89.reg2mem
  br label %dec_label_pc_12d3

dec_label_pc_139b:                                ; preds = %dec_label_pc_138b, %dec_label_pc_12a9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !55

; uselistorder directives
  uselistorder i64 %26, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge89.reg2mem, { 2, 1, 0 }
  uselistorder i64 %arg3, { 1, 0 }
  uselistorder label %dec_label_pc_138b, { 1, 0 }
}

define i64 @changeBrightness(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_139f:
  %0 = alloca i128
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !56
  %xmm0.19.reg2mem = alloca i128, !insn.addr !56
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !56
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !56
  %xmm0.07.reg2mem = alloca i128, !insn.addr !56
  %indvars.iv.reg2mem = alloca i64, !insn.addr !56
  %1 = load i128, i128* %0
  %2 = trunc i64 %arg4 to i32, !insn.addr !57
  %3 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !58
  %4 = call i128 @__asm_cvtsi2ss(i32 %2), !insn.addr !59
  %5 = call i128 @__asm_movss(i32 1132396544), !insn.addr !60
  %6 = call i128 @__asm_divss(i128 %4, i128 %5), !insn.addr !61
  %7 = call i64 @__asm_movss.1(i128 %6), !insn.addr !62
  %8 = trunc i64 %arg2 to i32, !insn.addr !63
  %9 = icmp sgt i32 %8, 0, !insn.addr !64
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !64
  br i1 %9, label %dec_label_pc_1445.preheader.lr.ph, label %dec_label_pc_145d, !insn.addr !64

dec_label_pc_1445.preheader.lr.ph:                ; preds = %dec_label_pc_139f
  %10 = trunc i64 %7 to i32, !insn.addr !62
  %11 = trunc i64 %arg3 to i32, !insn.addr !65
  %12 = icmp sgt i32 %11, 0, !insn.addr !66
  %13 = mul i64 %arg3, 4294967296
  %wide.trip.count = and i64 %arg3, 4294967295
  %wide.trip.count16 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv14.reg2mem
  store i128 %6, i128* %xmm0.19.reg2mem
  br label %dec_label_pc_1445.preheader

dec_label_pc_13e0:                                ; preds = %dec_label_pc_13e0, %dec_label_pc_13e0.lr.ph
  %xmm0.07.reload = load i128, i128* %xmm0.07.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %14 = add nsw i64 %indvars.iv.reload, %23, !insn.addr !67
  %15 = mul i64 %14, 4, !insn.addr !68
  %16 = add i64 %15, %arg1, !insn.addr !69
  %17 = inttoptr i64 %16 to i32*, !insn.addr !70
  %18 = load i32, i32* %17, align 4, !insn.addr !70
  %19 = call i128 @__asm_pxor(i128 %xmm0.07.reload, i128 %xmm0.07.reload), !insn.addr !71
  %20 = call i128 @__asm_cvtsi2ss(i32 %18), !insn.addr !72
  %21 = call i128 @__asm_mulss(i128 %20, i32 %10), !insn.addr !73
  %22 = call i32 @__asm_cvttss2si(i128 %21), !insn.addr !74
  store i32 %22, i32* %17, align 4, !insn.addr !75
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !66
  store i128 %21, i128* %xmm0.07.reg2mem, !insn.addr !66
  store i128 %21, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !66
  br i1 %exitcond, label %dec_label_pc_144d, label %dec_label_pc_13e0, !insn.addr !66

dec_label_pc_144d:                                ; preds = %dec_label_pc_13e0, %dec_label_pc_1445.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %exitcond17 = icmp eq i64 %indvars.iv.next15, %wide.trip.count16
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !64
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.19.reg2mem, !insn.addr !64
  store i64 %wide.trip.count16, i64* %storemerge.lcssa.reg2mem, !insn.addr !64
  br i1 %exitcond17, label %dec_label_pc_145d, label %dec_label_pc_1445.preheader, !insn.addr !64

dec_label_pc_1445.preheader:                      ; preds = %dec_label_pc_144d, %dec_label_pc_1445.preheader.lr.ph
  %xmm0.19.reload = load i128, i128* %xmm0.19.reg2mem
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  store i128 %xmm0.19.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !66
  br i1 %12, label %dec_label_pc_13e0.lr.ph, label %dec_label_pc_144d, !insn.addr !66

dec_label_pc_13e0.lr.ph:                          ; preds = %dec_label_pc_1445.preheader
  %sext = mul i64 %13, %indvars.iv14.reload
  %23 = ashr exact i64 %sext, 32, !insn.addr !76
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm0.19.reload, i128* %xmm0.07.reg2mem
  br label %dec_label_pc_13e0

dec_label_pc_145d:                                ; preds = %dec_label_pc_144d, %dec_label_pc_139f
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !77

; uselistorder directives
  uselistorder i64 %indvars.iv14.reload, { 1, 0 }
  uselistorder i128 %xmm0.07.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.07.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64 %arg3, { 1, 0, 2 }
  uselistorder label %dec_label_pc_144d, { 1, 0 }
  uselistorder label %dec_label_pc_13e0, { 1, 0 }
}

define i64 @changeContrast(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1461:
  %0 = alloca i128
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !78
  %xmm0.111.reg2mem = alloca i128, !insn.addr !78
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !78
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !78
  %xmm0.09.reg2mem = alloca i128, !insn.addr !78
  %indvars.iv.reg2mem = alloca i64, !insn.addr !78
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = trunc i64 %arg4 to i32, !insn.addr !79
  %4 = call i128 @__asm_pxor(i128 %2, i128 %2), !insn.addr !80
  %5 = call i128 @__asm_cvtsi2ss(i32 %3), !insn.addr !81
  %6 = call i128 @__asm_movss(i32 1132396544), !insn.addr !82
  %7 = call i128 @__asm_addss(i128 %5, i128 %6), !insn.addr !83
  %8 = call i128 @__asm_movss(i32 1132560384), !insn.addr !84
  %9 = call i128 @__asm_mulss.2(i128 %8, i128 %7), !insn.addr !85
  %10 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !86
  %11 = call i128 @__asm_cvtsi2ss(i32 %3), !insn.addr !87
  %12 = call i128 @__asm_movss(i32 1132560384), !insn.addr !88
  %13 = call i128 @__asm_movaps(i128 %12), !insn.addr !89
  %14 = call i128 @__asm_subss(i128 %13, i128 %11), !insn.addr !90
  %15 = call i128 @__asm_movss(i32 1132396544), !insn.addr !91
  %16 = call i128 @__asm_mulss.2(i128 %15, i128 %14), !insn.addr !92
  %17 = call i128 @__asm_divss(i128 %9, i128 %16), !insn.addr !93
  %18 = call i64 @__asm_movss.1(i128 %17), !insn.addr !94
  %19 = trunc i64 %arg2 to i32, !insn.addr !95
  %20 = icmp sgt i32 %19, 0, !insn.addr !96
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !96
  br i1 %20, label %dec_label_pc_1579.preheader.lr.ph, label %dec_label_pc_1595, !insn.addr !96

dec_label_pc_1579.preheader.lr.ph:                ; preds = %dec_label_pc_1461
  %21 = trunc i64 %18 to i32, !insn.addr !94
  %22 = trunc i64 %arg3 to i32, !insn.addr !97
  %23 = icmp sgt i32 %22, 0, !insn.addr !98
  %24 = mul i64 %arg3, 4294967296
  %wide.trip.count = and i64 %arg3, 4294967295
  %wide.trip.count18 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv16.reg2mem
  store i128 %17, i128* %xmm0.111.reg2mem
  br label %dec_label_pc_1579.preheader

dec_label_pc_14dc:                                ; preds = %dec_label_pc_14dc, %dec_label_pc_14dc.lr.ph
  %xmm0.09.reload = load i128, i128* %xmm0.09.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %25 = add nsw i64 %indvars.iv.reload, %43, !insn.addr !99
  %26 = mul i64 %25, 4, !insn.addr !100
  %27 = add i64 %26, %arg1, !insn.addr !101
  %28 = inttoptr i64 %27 to i32*, !insn.addr !102
  %29 = load i32, i32* %28, align 4, !insn.addr !102
  %30 = call i128 @__asm_pxor(i128 %xmm0.09.reload, i128 %xmm0.09.reload), !insn.addr !103
  %31 = call i128 @__asm_cvtsi2ss(i32 %29), !insn.addr !104
  %32 = load i32, i32* inttoptr (i64 8436 to i32*), align 4, !insn.addr !105
  %33 = call i128 @__asm_movss(i32 %32), !insn.addr !105
  %34 = call i128 @__asm_subss(i128 %31, i128 %33), !insn.addr !106
  %35 = call i128 @__asm_movaps(i128 %34), !insn.addr !107
  %36 = call i128 @__asm_mulss(i128 %35, i32 %21), !insn.addr !108
  %37 = call i128 @__asm_movss(i32 1124073472), !insn.addr !109
  %38 = call i128 @__asm_addss(i128 %37, i128 %36), !insn.addr !110
  %39 = call i32 @__asm_cvttss2si(i128 %38), !insn.addr !111
  %40 = icmp slt i32 %39, 0, !insn.addr !112
  %41 = icmp eq i1 %40, false, !insn.addr !113
  %spec.select = select i1 %41, i32 %39, i32 0
  %42 = icmp slt i32 %spec.select, 255
  %storemerge6 = select i1 %42, i32 %spec.select, i32 255
  store i32 %storemerge6, i32* %28, align 4, !insn.addr !114
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !98
  store i128 %38, i128* %xmm0.09.reg2mem, !insn.addr !98
  store i128 %38, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !98
  br i1 %exitcond, label %dec_label_pc_1585, label %dec_label_pc_14dc, !insn.addr !98

dec_label_pc_1585:                                ; preds = %dec_label_pc_14dc, %dec_label_pc_1579.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %exitcond19 = icmp eq i64 %indvars.iv.next17, %wide.trip.count18
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !96
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.111.reg2mem, !insn.addr !96
  store i64 %wide.trip.count18, i64* %storemerge.lcssa.reg2mem, !insn.addr !96
  br i1 %exitcond19, label %dec_label_pc_1595, label %dec_label_pc_1579.preheader, !insn.addr !96

dec_label_pc_1579.preheader:                      ; preds = %dec_label_pc_1585, %dec_label_pc_1579.preheader.lr.ph
  %xmm0.111.reload = load i128, i128* %xmm0.111.reg2mem
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  store i128 %xmm0.111.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !98
  br i1 %23, label %dec_label_pc_14dc.lr.ph, label %dec_label_pc_1585, !insn.addr !98

dec_label_pc_14dc.lr.ph:                          ; preds = %dec_label_pc_1579.preheader
  %sext = mul i64 %24, %indvars.iv16.reload
  %43 = ashr exact i64 %sext, 32, !insn.addr !115
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm0.111.reload, i128* %xmm0.09.reg2mem
  br label %dec_label_pc_14dc

dec_label_pc_1595:                                ; preds = %dec_label_pc_1585, %dec_label_pc_1461
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !116

; uselistorder directives
  uselistorder i64 %indvars.iv16.reload, { 1, 0 }
  uselistorder i128 %xmm0.09.reload, { 1, 0 }
  uselistorder i32 %3, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.09.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i128* %0, { 1, 0 }
  uselistorder i64 %arg3, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1585, { 1, 0 }
  uselistorder label %dec_label_pc_14dc, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1599:
  %rax.0.reg2mem = alloca i64, !insn.addr !117
  %storemerge11.reg2mem = alloca i32, !insn.addr !117
  %storemerge610.reg2mem = alloca i32, !insn.addr !117
  %.reg2mem29 = alloca i64, !insn.addr !117
  %.reg2mem27 = alloca i64, !insn.addr !117
  %storemerge714.reg2mem = alloca i32, !insn.addr !117
  %.reg2mem25 = alloca i64, !insn.addr !117
  %.reg2mem23 = alloca i64, !insn.addr !117
  %.reg2mem21 = alloca i64, !insn.addr !117
  %.reg2mem19 = alloca i64, !insn.addr !117
  %storemerge913.reg2mem = alloca i32, !insn.addr !117
  %.reg2mem17 = alloca i64, !insn.addr !117
  %.reg2mem = alloca i64, !insn.addr !117
  %stack_var_-60 = alloca i64, align 8
  %stack_var_-64 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !118
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_200a, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !119
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !120
  %3 = icmp eq i1 %2, false, !insn.addr !121
  br i1 %3, label %dec_label_pc_15f1, label %dec_label_pc_15d8, !insn.addr !121

dec_label_pc_15d8:                                ; preds = %dec_label_pc_1599
  %4 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !122
  call void @exit(i32 -1), !insn.addr !123
  unreachable, !insn.addr !123

dec_label_pc_15f1:                                ; preds = %dec_label_pc_1599
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %1, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2043, i64 0, i64 0), i64* nonnull %stack_var_-72, i64* nonnull %stack_var_-68), !insn.addr !124
  %6 = load i64, i64* %stack_var_-72, align 8, !insn.addr !125
  %7 = load i64, i64* %stack_var_-68, align 8, !insn.addr !126
  %sext = mul i64 %7, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !127
  %sext3 = mul i64 %6, 4294967296
  %9 = ashr exact i64 %sext3, 32, !insn.addr !127
  %10 = mul nsw i64 %8, %9, !insn.addr !127
  %.tr = trunc i64 %10 to i32
  %11 = mul i32 %.tr, 4, !insn.addr !128
  %12 = call i64* @malloc(i32 %11), !insn.addr !128
  %13 = ptrtoint i64* %12 to i64, !insn.addr !128
  %14 = load i64, i64* %stack_var_-72, align 8, !insn.addr !129
  %15 = and i64 %14, 4294967295, !insn.addr !129
  %16 = icmp eq i64 %15, 0, !insn.addr !130
  br i1 %16, label %dec_label_pc_1692, label %dec_label_pc_167e.preheader.lr.ph, !insn.addr !130

dec_label_pc_167e.preheader.lr.ph:                ; preds = %dec_label_pc_15f1
  %.pre = load i64, i64* %stack_var_-68, align 8
  store i64 %14, i64* %.reg2mem23
  store i64 %.pre, i64* %.reg2mem25
  store i32 0, i32* %storemerge714.reg2mem
  br label %dec_label_pc_167e.preheader

dec_label_pc_163e:                                ; preds = %dec_label_pc_167e.preheader, %dec_label_pc_163e
  %storemerge913.reload = load i32, i32* %storemerge913.reg2mem
  %.reload18 = load i64, i64* %.reg2mem17
  %.reload = load i64, i64* %.reg2mem
  %17 = trunc i64 %.reload18 to i32
  %18 = mul i32 %storemerge714.reload, %17, !insn.addr !131
  %19 = sext i32 %18 to i64, !insn.addr !132
  %20 = add nsw i64 %.reload, %19, !insn.addr !133
  %21 = mul i64 %20, 4, !insn.addr !134
  %22 = add i64 %21, %13, !insn.addr !135
  %23 = inttoptr i64 %22 to i64*, !insn.addr !136
  %24 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), i64* %23), !insn.addr !136
  %25 = add i32 %storemerge913.reload, 1, !insn.addr !137
  %26 = load i64, i64* %stack_var_-68, align 8, !insn.addr !138
  %27 = and i64 %26, 4294967295, !insn.addr !138
  %28 = sext i32 %25 to i64, !insn.addr !139
  %29 = icmp sgt i64 %27, %28, !insn.addr !139
  store i64 %28, i64* %.reg2mem, !insn.addr !139
  store i64 %26, i64* %.reg2mem17, !insn.addr !139
  store i32 %25, i32* %storemerge913.reg2mem, !insn.addr !139
  br i1 %29, label %dec_label_pc_163e, label %dec_label_pc_167e.dec_label_pc_1686_crit_edge, !insn.addr !139

dec_label_pc_167e.dec_label_pc_1686_crit_edge:    ; preds = %dec_label_pc_163e
  %.pre16 = load i64, i64* %stack_var_-72, align 8
  store i64 %.pre16, i64* %.reg2mem19
  store i64 %26, i64* %.reg2mem21
  br label %dec_label_pc_1686

dec_label_pc_1686:                                ; preds = %dec_label_pc_167e.preheader, %dec_label_pc_167e.dec_label_pc_1686_crit_edge
  %.reload22 = load i64, i64* %.reg2mem21
  %.reload20 = load i64, i64* %.reg2mem19, !insn.addr !129
  %30 = add i32 %storemerge714.reload, 1, !insn.addr !140
  %31 = and i64 %.reload20, 4294967295, !insn.addr !129
  %32 = sext i32 %30 to i64, !insn.addr !130
  %33 = icmp sgt i64 %31, %32, !insn.addr !130
  store i64 %.reload20, i64* %.reg2mem23, !insn.addr !130
  store i64 %.reload22, i64* %.reg2mem25, !insn.addr !130
  store i32 %30, i32* %storemerge714.reg2mem, !insn.addr !130
  br i1 %33, label %dec_label_pc_167e.preheader, label %dec_label_pc_1692, !insn.addr !130

dec_label_pc_167e.preheader:                      ; preds = %dec_label_pc_167e.preheader.lr.ph, %dec_label_pc_1686
  %storemerge714.reload = load i32, i32* %storemerge714.reg2mem
  %.reload26 = load i64, i64* %.reg2mem25, !insn.addr !138
  %.reload24 = load i64, i64* %.reg2mem23
  %34 = and i64 %.reload26, 4294967295, !insn.addr !138
  %35 = icmp eq i64 %34, 0, !insn.addr !139
  store i64 0, i64* %.reg2mem, !insn.addr !139
  store i64 %.reload26, i64* %.reg2mem17, !insn.addr !139
  store i32 0, i32* %storemerge913.reg2mem, !insn.addr !139
  store i64 %.reload24, i64* %.reg2mem19, !insn.addr !139
  store i64 %.reload26, i64* %.reg2mem21, !insn.addr !139
  br i1 %35, label %dec_label_pc_1686, label %dec_label_pc_163e, !insn.addr !139

dec_label_pc_1692:                                ; preds = %dec_label_pc_1686, %dec_label_pc_15f1
  %36 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !141
  %37 = load i64, i64* %stack_var_-68, align 8, !insn.addr !142
  %38 = and i64 %37, 4294967295, !insn.addr !142
  %39 = load i64, i64* %stack_var_-72, align 8, !insn.addr !143
  %40 = and i64 %39, 4294967295, !insn.addr !144
  %41 = call i64 @flipImageHorizontally(i64 %13, i64 %40, i64 %38), !insn.addr !145
  %42 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([46 x i8], [46 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !146
  %43 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), i64* nonnull %stack_var_-64), !insn.addr !147
  %44 = load i64, i64* %stack_var_-64, align 8, !insn.addr !148
  %45 = and i64 %44, 4294967295, !insn.addr !148
  %46 = load i64, i64* %stack_var_-68, align 8, !insn.addr !149
  %47 = and i64 %46, 4294967295, !insn.addr !149
  %48 = load i64, i64* %stack_var_-72, align 8, !insn.addr !150
  %49 = and i64 %48, 4294967295, !insn.addr !150
  %50 = call i64 @changeBrightness(i64 %13, i64 %49, i64 %47, i64 %45), !insn.addr !151
  %51 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_2080, i64 0, i64 0)), !insn.addr !152
  %52 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), i64* nonnull %stack_var_-60), !insn.addr !153
  %53 = load i64, i64* %stack_var_-60, align 8, !insn.addr !154
  %54 = and i64 %53, 4294967295, !insn.addr !154
  %55 = load i64, i64* %stack_var_-68, align 8, !insn.addr !155
  %56 = and i64 %55, 4294967295, !insn.addr !155
  %57 = load i64, i64* %stack_var_-72, align 8, !insn.addr !156
  %58 = and i64 %57, 4294967295, !insn.addr !156
  %59 = call i64 @changeContrast(i64 %13, i64 %58, i64 %56, i64 %54), !insn.addr !157
  %60 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_20ae, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_20ac, i64 0, i64 0)), !insn.addr !158
  %61 = icmp eq %_IO_FILE* %60, null, !insn.addr !159
  %62 = icmp eq i1 %61, false, !insn.addr !160
  br i1 %62, label %dec_label_pc_1777, label %dec_label_pc_175e, !insn.addr !160

dec_label_pc_175e:                                ; preds = %dec_label_pc_1692
  %63 = call i32 @puts(i8* getelementptr inbounds ([37 x i8], [37 x i8]* @global_var_20c0, i64 0, i64 0)), !insn.addr !161
  call void @exit(i32 -1), !insn.addr !162
  unreachable, !insn.addr !162

dec_label_pc_1777:                                ; preds = %dec_label_pc_1692
  %64 = load i64, i64* %stack_var_-68, align 8, !insn.addr !163
  %65 = and i64 %64, 4294967295, !insn.addr !163
  %66 = load i64, i64* %stack_var_-72, align 8, !insn.addr !164
  %67 = and i64 %66, 4294967295, !insn.addr !164
  %68 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %60, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2043, i64 0, i64 0), i64 %67, i64 %65), !insn.addr !165
  %69 = load i64, i64* %stack_var_-72, align 8, !insn.addr !166
  %70 = and i64 %69, 4294967295, !insn.addr !166
  %71 = icmp eq i64 %70, 0, !insn.addr !167
  store i32 0, i32* %storemerge11.reg2mem, !insn.addr !167
  br i1 %71, label %dec_label_pc_180e, label %dec_label_pc_17e9.preheader, !insn.addr !167

dec_label_pc_17a7:                                ; preds = %dec_label_pc_17e9.preheader, %dec_label_pc_17a7
  %storemerge610.reload = load i32, i32* %storemerge610.reg2mem
  %.reload30 = load i64, i64* %.reg2mem29
  %.reload28 = load i64, i64* %.reg2mem27
  %72 = trunc i64 %.reload30 to i32
  %73 = mul i32 %storemerge11.reload, %72, !insn.addr !168
  %74 = sext i32 %73 to i64, !insn.addr !169
  %75 = add nsw i64 %.reload28, %74, !insn.addr !170
  %76 = mul i64 %75, 4, !insn.addr !171
  %77 = add i64 %76, %13, !insn.addr !172
  %78 = inttoptr i64 %77 to i32*, !insn.addr !173
  %79 = load i32, i32* %78, align 4, !insn.addr !173
  %80 = zext i32 %79 to i64, !insn.addr !173
  %81 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %60, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_20e5, i64 0, i64 0), i64 %80), !insn.addr !174
  %82 = add i32 %storemerge610.reload, 1, !insn.addr !175
  %83 = load i64, i64* %stack_var_-68, align 8, !insn.addr !176
  %84 = and i64 %83, 4294967295, !insn.addr !176
  %85 = sext i32 %82 to i64, !insn.addr !177
  %86 = icmp sgt i64 %84, %85, !insn.addr !177
  store i64 %85, i64* %.reg2mem27, !insn.addr !177
  store i64 %83, i64* %.reg2mem29, !insn.addr !177
  store i32 %82, i32* %storemerge610.reg2mem, !insn.addr !177
  br i1 %86, label %dec_label_pc_17a7, label %dec_label_pc_17f1, !insn.addr !177

dec_label_pc_17f1:                                ; preds = %dec_label_pc_17a7, %dec_label_pc_17e9.preheader
  %87 = call i32 @fputc(i32 10, %_IO_FILE* %60), !insn.addr !178
  %88 = add i32 %storemerge11.reload, 1, !insn.addr !179
  %89 = load i64, i64* %stack_var_-72, align 8, !insn.addr !166
  %90 = and i64 %89, 4294967295, !insn.addr !166
  %91 = sext i32 %88 to i64, !insn.addr !167
  %92 = icmp sgt i64 %90, %91, !insn.addr !167
  store i32 %88, i32* %storemerge11.reg2mem, !insn.addr !167
  br i1 %92, label %dec_label_pc_17e9.preheader, label %dec_label_pc_180e, !insn.addr !167

dec_label_pc_17e9.preheader:                      ; preds = %dec_label_pc_1777, %dec_label_pc_17f1
  %storemerge11.reload = load i32, i32* %storemerge11.reg2mem
  %93 = load i64, i64* %stack_var_-68, align 8, !insn.addr !176
  %94 = and i64 %93, 4294967295, !insn.addr !176
  %95 = icmp eq i64 %94, 0, !insn.addr !177
  store i64 0, i64* %.reg2mem27, !insn.addr !177
  store i64 %93, i64* %.reg2mem29, !insn.addr !177
  store i32 0, i32* %storemerge610.reg2mem, !insn.addr !177
  br i1 %95, label %dec_label_pc_17f1, label %dec_label_pc_17a7, !insn.addr !177

dec_label_pc_180e:                                ; preds = %dec_label_pc_17f1, %dec_label_pc_1777
  %96 = call i32 @fclose(%_IO_FILE* %60), !insn.addr !180
  call void @free(i64* %12), !insn.addr !181
  %97 = call i64 @__readfsqword(i64 40), !insn.addr !182
  %98 = icmp eq i64 %0, %97, !insn.addr !182
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !183
  br i1 %98, label %dec_label_pc_183f, label %dec_label_pc_183a, !insn.addr !183

dec_label_pc_183a:                                ; preds = %dec_label_pc_180e
  call void @__stack_chk_fail(), !insn.addr !184
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !184
  br label %dec_label_pc_183f, !insn.addr !184

dec_label_pc_183f:                                ; preds = %dec_label_pc_183a, %dec_label_pc_180e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !185

; uselistorder directives
  uselistorder i32 %storemerge11.reload, { 1, 0 }
  uselistorder i64 %.reload26, { 2, 1, 0 }
  uselistorder i32 %storemerge714.reload, { 1, 0 }
  uselistorder i64 %13, { 0, 2, 3, 4, 1 }
  uselistorder i64* %stack_var_-72, { 4, 2, 5, 6, 7, 8, 0, 1, 9, 3 }
  uselistorder i64* %stack_var_-68, { 1, 3, 4, 5, 6, 7, 8, 0, 9, 2 }
  uselistorder i64* %stack_var_-64, { 1, 0 }
  uselistorder i64* %stack_var_-60, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem17, { 1, 2, 0 }
  uselistorder i32* %storemerge913.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem19, { 2, 0, 1 }
  uselistorder i64* %.reg2mem21, { 2, 0, 1 }
  uselistorder i64* %.reg2mem27, { 1, 2, 0 }
  uselistorder i64* %.reg2mem29, { 1, 2, 0 }
  uselistorder i32* %storemerge610.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge11.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), { 1, 2, 0 }
  uselistorder i32 0, { 1, 0, 3, 2, 12, 13, 6, 7, 8, 9, 4, 5, 10, 11 }
  uselistorder i64 4294967295, { 8, 11, 10, 7, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 6, 22, 9, 5, 1, 0, 3, 2, 4 }
  uselistorder i64 32, { 3, 4, 0, 1, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 0, { 0, 1, 20, 27, 28, 21, 29, 30, 13, 14, 31, 32, 33, 34, 37, 38, 2, 19, 35, 36, 22, 39, 40, 41, 42, 15, 16, 43, 44, 5, 4, 3, 8, 7, 6, 11, 10, 17, 9, 46, 18, 12, 47, 23, 24, 25, 26, 45 }
  uselistorder label %dec_label_pc_17e9.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_17f1, { 1, 0 }
  uselistorder label %dec_label_pc_167e.preheader, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1844:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !186

; uselistorder directives
  uselistorder i32 1, { 3, 41, 40, 43, 42, 38, 37, 36, 35, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 22, 21, 20, 19, 18, 17, 1, 28, 27, 26, 25, 24, 23, 0, 44, 34, 45, 32, 31, 30, 29, 2, 39, 33 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movss(i32) local_unnamed_addr

declare i128 @__asm_divss(i128, i128) local_unnamed_addr

declare i64 @__asm_movss.1(i128) local_unnamed_addr

declare i128 @__asm_mulss(i128, i32) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i128 @__asm_mulss.2(i128, i128) local_unnamed_addr

declare i128 @__asm_movaps(i128) local_unnamed_addr

declare i128 @__asm_subss(i128, i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 5010}
!36 = !{i64 5013}
!37 = !{i64 4985}
!38 = !{i64 4990}
!39 = !{i64 4992}
!40 = !{i64 4997}
!41 = !{i64 4834}
!42 = !{i64 4837}
!43 = !{i64 4849}
!44 = !{i64 4852}
!45 = !{i64 4873}
!46 = !{i64 4876}
!47 = !{i64 4878}
!48 = !{i64 4881}
!49 = !{i64 4893}
!50 = !{i64 4930}
!51 = !{i64 4932}
!52 = !{i64 4976}
!53 = !{i64 4978}
!54 = !{i64 4826}
!55 = !{i64 5022}
!56 = !{i64 5023}
!57 = !{i64 5041}
!58 = !{i64 5044}
!59 = !{i64 5048}
!60 = !{i64 5053}
!61 = !{i64 5061}
!62 = !{i64 5065}
!63 = !{i64 5204}
!64 = !{i64 5207}
!65 = !{i64 5192}
!66 = !{i64 5195}
!67 = !{i64 5103}
!68 = !{i64 5106}
!69 = !{i64 5118}
!70 = !{i64 5121}
!71 = !{i64 5126}
!72 = !{i64 5130}
!73 = !{i64 5135}
!74 = !{i64 5140}
!75 = !{i64 5183}
!76 = !{i64 5095}
!77 = !{i64 5216}
!78 = !{i64 5217}
!79 = !{i64 5235}
!80 = !{i64 5238}
!81 = !{i64 5242}
!82 = !{i64 5247}
!83 = !{i64 5255}
!84 = !{i64 5259}
!85 = !{i64 5267}
!86 = !{i64 5271}
!87 = !{i64 5275}
!88 = !{i64 5280}
!89 = !{i64 5288}
!90 = !{i64 5291}
!91 = !{i64 5295}
!92 = !{i64 5303}
!93 = !{i64 5307}
!94 = !{i64 5311}
!95 = !{i64 5516}
!96 = !{i64 5519}
!97 = !{i64 5500}
!98 = !{i64 5503}
!99 = !{i64 5355}
!100 = !{i64 5358}
!101 = !{i64 5370}
!102 = !{i64 5373}
!103 = !{i64 5378}
!104 = !{i64 5382}
!105 = !{i64 5387}
!106 = !{i64 5395}
!107 = !{i64 5399}
!108 = !{i64 5402}
!109 = !{i64 5407}
!110 = !{i64 5415}
!111 = !{i64 5419}
!112 = !{i64 5426}
!113 = !{i64 5430}
!114 = !{i64 5491}
!115 = !{i64 5347}
!116 = !{i64 5528}
!117 = !{i64 5529}
!118 = !{i64 5541}
!119 = !{i64 5576}
!120 = !{i64 5585}
!121 = !{i64 5590}
!122 = !{i64 5602}
!123 = !{i64 5612}
!124 = !{i64 5644}
!125 = !{i64 5649}
!126 = !{i64 5652}
!127 = !{i64 5655}
!128 = !{i64 5667}
!129 = !{i64 5770}
!130 = !{i64 5776}
!131 = !{i64 5697}
!132 = !{i64 5701}
!133 = !{i64 5709}
!134 = !{i64 5712}
!135 = !{i64 5724}
!136 = !{i64 5749}
!137 = !{i64 5754}
!138 = !{i64 5758}
!139 = !{i64 5764}
!140 = !{i64 5766}
!141 = !{i64 5785}
!142 = !{i64 5790}
!143 = !{i64 5793}
!144 = !{i64 5800}
!145 = !{i64 5805}
!146 = !{i64 5825}
!147 = !{i64 5852}
!148 = !{i64 5857}
!149 = !{i64 5860}
!150 = !{i64 5863}
!151 = !{i64 5873}
!152 = !{i64 5893}
!153 = !{i64 5920}
!154 = !{i64 5925}
!155 = !{i64 5928}
!156 = !{i64 5931}
!157 = !{i64 5941}
!158 = !{i64 5966}
!159 = !{i64 5975}
!160 = !{i64 5980}
!161 = !{i64 5992}
!162 = !{i64 6002}
!163 = !{i64 6007}
!164 = !{i64 6010}
!165 = !{i64 6032}
!166 = !{i64 6150}
!167 = !{i64 6156}
!168 = !{i64 6058}
!169 = !{i64 6062}
!170 = !{i64 6070}
!171 = !{i64 6073}
!172 = !{i64 6085}
!173 = !{i64 6088}
!174 = !{i64 6112}
!175 = !{i64 6117}
!176 = !{i64 6121}
!177 = !{i64 6127}
!178 = !{i64 6141}
!179 = !{i64 6146}
!180 = !{i64 6165}
!181 = !{i64 6177}
!182 = !{i64 6191}
!183 = !{i64 6200}
!184 = !{i64 6202}
!185 = !{i64 6208}
!186 = !{i64 6224}
