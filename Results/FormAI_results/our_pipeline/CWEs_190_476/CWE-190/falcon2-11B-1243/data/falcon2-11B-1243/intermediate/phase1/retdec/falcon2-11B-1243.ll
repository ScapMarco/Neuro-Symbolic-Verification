source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [35 x i8] c"Error allocating memory for image\0A\00"
@global_var_202b = constant [6 x i8] c"%d %d\00"
@global_var_2031 = constant [5 x i8] c"%hhu\00"
@0 = external global i32
@global_var_4048 = local_unnamed_addr global i8 0
@global_var_2038 = local_unnamed_addr constant i32 1065353216
@global_var_203c = local_unnamed_addr constant i32 1132396544
@global_var_4040 = local_unnamed_addr global %_IO_FILE* null
@global_var_4030 = local_unnamed_addr global %_IO_FILE* null
@global_var_2040 = local_unnamed_addr constant i32 1056964608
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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1100(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define void @function_1120(i32 %status) local_unnamed_addr {
dec_label_pc_1120:
  call void @exit(i32 %status), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5234, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16400, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4048, align 1, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* @global_var_4048, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4048, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @flipImage(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_1229:
  %storemerge8.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %0 = icmp slt i32 %arg3, 0
  %1 = zext i1 %0 to i32, !insn.addr !31
  %2 = add i32 %1, %arg3, !insn.addr !32
  %3 = ashr i32 %2, 1, !insn.addr !33
  %4 = zext i32 %3 to i64, !insn.addr !33
  %5 = icmp eq i32 %3, 0, !insn.addr !34
  br i1 %5, label %dec_label_pc_12fa, label %dec_label_pc_12d5.preheader.lr.ph, !insn.addr !34

dec_label_pc_12d5.preheader.lr.ph:                ; preds = %dec_label_pc_1229
  %6 = trunc i64 %arg2 to i32, !insn.addr !35
  %7 = icmp sgt i32 %6, 0, !insn.addr !36
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge8.reg2mem
  br label %dec_label_pc_12d5.preheader

dec_label_pc_1253:                                ; preds = %dec_label_pc_1253, %dec_label_pc_1253.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = trunc i64 %indvars.iv.reload to i32
  %9 = add i32 %22, %8, !insn.addr !37
  %10 = sext i32 %9 to i64, !insn.addr !38
  %11 = add i64 %10, %arg1, !insn.addr !39
  %12 = inttoptr i64 %11 to i8*, !insn.addr !40
  %13 = load i8, i8* %12, align 1, !insn.addr !40
  %14 = add i32 %26, %8, !insn.addr !41
  %15 = sext i32 %14 to i64, !insn.addr !42
  %16 = add i64 %15, %arg1, !insn.addr !43
  %17 = inttoptr i64 %16 to i8*, !insn.addr !44
  %18 = load i8, i8* %17, align 1, !insn.addr !44
  store i8 %18, i8* %12, align 1, !insn.addr !45
  store i8 %13, i8* %17, align 1, !insn.addr !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_12e1, label %dec_label_pc_1253, !insn.addr !36

dec_label_pc_12e1:                                ; preds = %dec_label_pc_1253, %dec_label_pc_12d5.preheader
  %19 = add i32 %storemerge8.reload, 1, !insn.addr !47
  %20 = sext i32 %19 to i64, !insn.addr !34
  %21 = icmp slt i64 %20, %4, !insn.addr !34
  store i32 %19, i32* %storemerge8.reg2mem, !insn.addr !34
  br i1 %21, label %dec_label_pc_12d5.preheader, label %dec_label_pc_12fa, !insn.addr !34

dec_label_pc_12d5.preheader:                      ; preds = %dec_label_pc_12d5.preheader.lr.ph, %dec_label_pc_12e1
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  br i1 %7, label %dec_label_pc_1253.lr.ph, label %dec_label_pc_12e1, !insn.addr !36

dec_label_pc_1253.lr.ph:                          ; preds = %dec_label_pc_12d5.preheader
  %22 = mul i32 %storemerge8.reload, %6, !insn.addr !48
  %23 = sub i32 0, %storemerge8.reload
  %24 = sub i32 %23, 1
  %25 = add i32 %24, %arg3, !insn.addr !49
  %26 = mul i32 %25, %6, !insn.addr !50
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1253

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_1229
  ret i64 %4, !insn.addr !51

; uselistorder directives
  uselistorder i32 %storemerge8.reload, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32 %arg3, { 1, 2, 0 }
  uselistorder label %dec_label_pc_12d5.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12e1, { 1, 0 }
  uselistorder label %dec_label_pc_1253, { 1, 0 }
}

define i64 @changeBrightness(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12fe:
  %0 = alloca i128
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !52
  %xmm1.19.reg2mem = alloca i128, !insn.addr !52
  %storemerge10.reg2mem = alloca i32, !insn.addr !52
  %xmm1.0.lcssa.reg2mem = alloca i128, !insn.addr !52
  %xmm1.07.reg2mem = alloca i128, !insn.addr !52
  %indvars.iv.reg2mem = alloca i64, !insn.addr !52
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movss(i128 %1), !insn.addr !53
  %3 = trunc i64 %arg3 to i32, !insn.addr !54
  %4 = icmp sgt i32 %3, 0, !insn.addr !55
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !55
  br i1 %4, label %dec_label_pc_139c.preheader.lr.ph, label %dec_label_pc_13b4, !insn.addr !55

dec_label_pc_139c.preheader.lr.ph:                ; preds = %dec_label_pc_12fe
  %5 = trunc i64 %2 to i32, !insn.addr !53
  %6 = trunc i64 %arg2 to i32, !insn.addr !56
  %7 = icmp sgt i32 %6, 0, !insn.addr !57
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_139c.preheader

dec_label_pc_132a:                                ; preds = %dec_label_pc_132a, %dec_label_pc_132a.lr.ph
  %xmm1.07.reload = load i128, i128* %xmm1.07.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = trunc i64 %indvars.iv.reload to i32
  %9 = add i32 %27, %8, !insn.addr !58
  %10 = sext i32 %9 to i64, !insn.addr !59
  %11 = add i64 %10, %arg1, !insn.addr !60
  %12 = inttoptr i64 %11 to i8*, !insn.addr !61
  %13 = load i8, i8* %12, align 1, !insn.addr !61
  %14 = call i128 @__asm_pxor(i128 %xmm1.07.reload, i128 %xmm1.07.reload), !insn.addr !62
  %15 = zext i8 %13 to i32, !insn.addr !63
  %16 = call i128 @__asm_cvtsi2ss(i32 %15), !insn.addr !63
  %17 = call i128 @__asm_movss.1(i32 1065353216), !insn.addr !64
  %18 = call i128 @__asm_subss(i128 %17, i32 %5), !insn.addr !65
  %19 = call i128 @__asm_mulss(i128 %16, i128 %18), !insn.addr !66
  %20 = call i128 @__asm_movss.1(i32 %5), !insn.addr !67
  %21 = call i128 @__asm_movss.1(i32 1132396544), !insn.addr !68
  %22 = call i128 @__asm_mulss(i128 %21, i128 %20), !insn.addr !69
  %23 = call i128 @__asm_addss(i128 %22, i128 %19), !insn.addr !70
  %24 = call i32 @__asm_cvttss2si(i128 %23), !insn.addr !71
  %25 = trunc i32 %24 to i8, !insn.addr !72
  store i8 %25, i8* %12, align 1, !insn.addr !72
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !57
  store i128 %19, i128* %xmm1.07.reg2mem, !insn.addr !57
  store i128 %19, i128* %xmm1.0.lcssa.reg2mem, !insn.addr !57
  br i1 %exitcond, label %dec_label_pc_13a4, label %dec_label_pc_132a, !insn.addr !57

dec_label_pc_13a4:                                ; preds = %dec_label_pc_132a, %dec_label_pc_139c.preheader
  %xmm1.0.lcssa.reload = load i128, i128* %xmm1.0.lcssa.reg2mem
  %26 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !73
  %exitcond14 = icmp eq i32 %26, %3
  store i32 %26, i32* %storemerge10.reg2mem, !insn.addr !55
  store i128 %xmm1.0.lcssa.reload, i128* %xmm1.19.reg2mem, !insn.addr !55
  br i1 %exitcond14, label %dec_label_pc_13a8.dec_label_pc_13b4_crit_edge, label %dec_label_pc_139c.preheader, !insn.addr !55

dec_label_pc_139c.preheader:                      ; preds = %dec_label_pc_13a4, %dec_label_pc_139c.preheader.lr.ph
  %xmm1.19.reload = load i128, i128* %xmm1.19.reg2mem
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  store i128 %xmm1.19.reload, i128* %xmm1.0.lcssa.reg2mem, !insn.addr !57
  br i1 %7, label %dec_label_pc_132a.lr.ph, label %dec_label_pc_13a4, !insn.addr !57

dec_label_pc_132a.lr.ph:                          ; preds = %dec_label_pc_139c.preheader
  %27 = mul i32 %storemerge10.reload, %6, !insn.addr !74
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm1.19.reload, i128* %xmm1.07.reg2mem
  br label %dec_label_pc_132a

dec_label_pc_13a8.dec_label_pc_13b4_crit_edge:    ; preds = %dec_label_pc_13a4
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_13b4

dec_label_pc_13b4:                                ; preds = %dec_label_pc_13a8.dec_label_pc_13b4_crit_edge, %dec_label_pc_12fe
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !75

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i128 %xmm1.07.reload, { 1, 0 }
  uselistorder i32 %5, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm1.07.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm1.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_13a4, { 1, 0 }
  uselistorder label %dec_label_pc_132a, { 1, 0 }
}

define i64 @changeContrast(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_13b8:
  %0 = alloca i128
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !76
  %xmm1.19.reg2mem = alloca i128, !insn.addr !76
  %storemerge10.reg2mem = alloca i32, !insn.addr !76
  %xmm1.0.lcssa.reg2mem = alloca i128, !insn.addr !76
  %xmm1.07.reg2mem = alloca i128, !insn.addr !76
  %indvars.iv.reg2mem = alloca i64, !insn.addr !76
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movss(i128 %1), !insn.addr !77
  %3 = trunc i64 %arg3 to i32, !insn.addr !78
  %4 = icmp sgt i32 %3, 0, !insn.addr !79
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !79
  br i1 %4, label %dec_label_pc_1456.preheader.lr.ph, label %dec_label_pc_146e, !insn.addr !79

dec_label_pc_1456.preheader.lr.ph:                ; preds = %dec_label_pc_13b8
  %5 = trunc i64 %2 to i32, !insn.addr !77
  %6 = trunc i64 %arg2 to i32, !insn.addr !80
  %7 = icmp sgt i32 %6, 0, !insn.addr !81
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_1456.preheader

dec_label_pc_13e4:                                ; preds = %dec_label_pc_13e4, %dec_label_pc_13e4.lr.ph
  %xmm1.07.reload = load i128, i128* %xmm1.07.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = trunc i64 %indvars.iv.reload to i32
  %9 = add i32 %27, %8, !insn.addr !82
  %10 = sext i32 %9 to i64, !insn.addr !83
  %11 = add i64 %10, %arg1, !insn.addr !84
  %12 = inttoptr i64 %11 to i8*, !insn.addr !85
  %13 = load i8, i8* %12, align 1, !insn.addr !85
  %14 = call i128 @__asm_pxor(i128 %xmm1.07.reload, i128 %xmm1.07.reload), !insn.addr !86
  %15 = zext i8 %13 to i32, !insn.addr !87
  %16 = call i128 @__asm_cvtsi2ss(i32 %15), !insn.addr !87
  %17 = call i128 @__asm_movss.1(i32 1065353216), !insn.addr !88
  %18 = call i128 @__asm_subss(i128 %17, i32 %5), !insn.addr !89
  %19 = call i128 @__asm_mulss(i128 %16, i128 %18), !insn.addr !90
  %20 = call i128 @__asm_movss.1(i32 %5), !insn.addr !91
  %21 = call i128 @__asm_movss.1(i32 1132396544), !insn.addr !92
  %22 = call i128 @__asm_mulss(i128 %21, i128 %20), !insn.addr !93
  %23 = call i128 @__asm_addss(i128 %22, i128 %19), !insn.addr !94
  %24 = call i32 @__asm_cvttss2si(i128 %23), !insn.addr !95
  %25 = trunc i32 %24 to i8, !insn.addr !96
  store i8 %25, i8* %12, align 1, !insn.addr !96
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !81
  store i128 %19, i128* %xmm1.07.reg2mem, !insn.addr !81
  store i128 %19, i128* %xmm1.0.lcssa.reg2mem, !insn.addr !81
  br i1 %exitcond, label %dec_label_pc_145e, label %dec_label_pc_13e4, !insn.addr !81

dec_label_pc_145e:                                ; preds = %dec_label_pc_13e4, %dec_label_pc_1456.preheader
  %xmm1.0.lcssa.reload = load i128, i128* %xmm1.0.lcssa.reg2mem
  %26 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !97
  %exitcond14 = icmp eq i32 %26, %3
  store i32 %26, i32* %storemerge10.reg2mem, !insn.addr !79
  store i128 %xmm1.0.lcssa.reload, i128* %xmm1.19.reg2mem, !insn.addr !79
  br i1 %exitcond14, label %dec_label_pc_1462.dec_label_pc_146e_crit_edge, label %dec_label_pc_1456.preheader, !insn.addr !79

dec_label_pc_1456.preheader:                      ; preds = %dec_label_pc_145e, %dec_label_pc_1456.preheader.lr.ph
  %xmm1.19.reload = load i128, i128* %xmm1.19.reg2mem
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  store i128 %xmm1.19.reload, i128* %xmm1.0.lcssa.reg2mem, !insn.addr !81
  br i1 %7, label %dec_label_pc_13e4.lr.ph, label %dec_label_pc_145e, !insn.addr !81

dec_label_pc_13e4.lr.ph:                          ; preds = %dec_label_pc_1456.preheader
  %27 = mul i32 %storemerge10.reload, %6, !insn.addr !98
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm1.19.reload, i128* %xmm1.07.reg2mem
  br label %dec_label_pc_13e4

dec_label_pc_1462.dec_label_pc_146e_crit_edge:    ; preds = %dec_label_pc_145e
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_146e

dec_label_pc_146e:                                ; preds = %dec_label_pc_1462.dec_label_pc_146e_crit_edge, %dec_label_pc_13b8
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !99

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i128 %xmm1.07.reload, { 1, 0 }
  uselistorder i32 %5, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm1.07.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm1.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_145e, { 1, 0 }
  uselistorder label %dec_label_pc_13e4, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1472:
  %0 = alloca i64
  %1 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !100
  %storemerge7.reg2mem = alloca i32, !insn.addr !100
  %storemerge26.reg2mem = alloca i32, !insn.addr !100
  %.reg2mem31 = alloca i64, !insn.addr !100
  %.lcssa.reg2mem = alloca i32, !insn.addr !100
  %.reg2mem29 = alloca i64, !insn.addr !100
  %storemerge310.reg2mem = alloca i32, !insn.addr !100
  %.reg2mem27 = alloca i64, !insn.addr !100
  %.reg2mem25 = alloca i32, !insn.addr !100
  %.reg2mem23 = alloca i64, !insn.addr !100
  %.reg2mem21 = alloca i32, !insn.addr !100
  %storemerge59.reg2mem = alloca i32, !insn.addr !100
  %.reg2mem = alloca i64, !insn.addr !100
  %stack_var_-52 = alloca i32, align 4
  %2 = load i32, i32* %1
  %stack_var_-56 = alloca i64, align 8
  %3 = load i64, i64* %0
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !101
  %5 = trunc i64 %3 to i32
  %6 = mul i32 %2, %5, !insn.addr !102
  %7 = call i64* @malloc(i32 %6), !insn.addr !103
  %8 = icmp eq i64* %7, null, !insn.addr !104
  %9 = icmp eq i1 %8, false, !insn.addr !105
  br i1 %9, label %dec_label_pc_14e0, label %dec_label_pc_14b3, !insn.addr !105

dec_label_pc_14b3:                                ; preds = %dec_label_pc_1472
  %10 = load %_IO_FILE*, %_IO_FILE** @global_var_4040, align 8, !insn.addr !106
  %11 = call i32 @fwrite(i64* bitcast ([35 x i8]* @global_var_2008 to i64*), i32 1, i32 34, %_IO_FILE* %10), !insn.addr !107
  call void @exit(i32 1), !insn.addr !108
  unreachable, !insn.addr !108

dec_label_pc_14e0:                                ; preds = %dec_label_pc_1472
  %12 = ptrtoint i64* %7 to i64, !insn.addr !103
  %13 = load %_IO_FILE*, %_IO_FILE** @global_var_4030, align 8, !insn.addr !109
  %14 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %13, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202b, i64 0, i64 0), i64* nonnull %stack_var_-56, i32* nonnull %stack_var_-52), !insn.addr !110
  %15 = load i32, i32* %stack_var_-52, align 4, !insn.addr !111
  %16 = icmp eq i32 %15, 0, !insn.addr !112
  %.pre14 = load i64, i64* %stack_var_-56, align 8
  store i32 %15, i32* %.reg2mem25, !insn.addr !112
  store i64 %.pre14, i64* %.reg2mem27, !insn.addr !112
  store i32 0, i32* %storemerge310.reg2mem, !insn.addr !112
  store i64 %.pre14, i64* %.reg2mem29, !insn.addr !112
  store i32 0, i32* %.lcssa.reg2mem, !insn.addr !112
  br i1 %16, label %dec_label_pc_1563, label %dec_label_pc_154f.preheader, !insn.addr !112

dec_label_pc_1515:                                ; preds = %dec_label_pc_154f.preheader, %dec_label_pc_1515
  %storemerge59.reload = load i32, i32* %storemerge59.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %17 = trunc i64 %.reload to i32
  %18 = mul i32 %storemerge310.reload, %17, !insn.addr !113
  %19 = add i32 %18, %storemerge59.reload, !insn.addr !114
  %20 = sext i32 %19 to i64, !insn.addr !115
  %21 = add i64 %20, %12, !insn.addr !116
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_4030, align 8, !insn.addr !117
  %23 = inttoptr i64 %21 to i8*, !insn.addr !118
  %24 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %22, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2031, i64 0, i64 0), i8* %23), !insn.addr !118
  %25 = add i32 %storemerge59.reload, 1, !insn.addr !119
  %26 = load i64, i64* %stack_var_-56, align 8, !insn.addr !120
  %27 = and i64 %26, 4294967295, !insn.addr !120
  %28 = sext i32 %25 to i64, !insn.addr !121
  %29 = icmp sgt i64 %27, %28, !insn.addr !121
  store i64 %26, i64* %.reg2mem, !insn.addr !121
  store i32 %25, i32* %storemerge59.reg2mem, !insn.addr !121
  br i1 %29, label %dec_label_pc_1515, label %dec_label_pc_154f.dec_label_pc_1557_crit_edge, !insn.addr !121

dec_label_pc_154f.dec_label_pc_1557_crit_edge:    ; preds = %dec_label_pc_1515
  %.pre13 = load i32, i32* %stack_var_-52, align 4
  store i32 %.pre13, i32* %.reg2mem21
  store i64 %26, i64* %.reg2mem23
  br label %dec_label_pc_1557

dec_label_pc_1557:                                ; preds = %dec_label_pc_154f.preheader, %dec_label_pc_154f.dec_label_pc_1557_crit_edge
  %.reload24 = load i64, i64* %.reg2mem23
  %.reload22 = load i32, i32* %.reg2mem21, !insn.addr !111
  %30 = add i32 %storemerge310.reload, 1, !insn.addr !122
  %31 = zext i32 %.reload22 to i64, !insn.addr !111
  %32 = sext i32 %30 to i64, !insn.addr !112
  %33 = icmp slt i64 %32, %31, !insn.addr !112
  store i32 %.reload22, i32* %.reg2mem25, !insn.addr !112
  store i64 %.reload24, i64* %.reg2mem27, !insn.addr !112
  store i32 %30, i32* %storemerge310.reg2mem, !insn.addr !112
  store i64 %.reload24, i64* %.reg2mem29, !insn.addr !112
  store i32 %.reload22, i32* %.lcssa.reg2mem, !insn.addr !112
  br i1 %33, label %dec_label_pc_154f.preheader, label %dec_label_pc_1563, !insn.addr !112

dec_label_pc_154f.preheader:                      ; preds = %dec_label_pc_14e0, %dec_label_pc_1557
  %storemerge310.reload = load i32, i32* %storemerge310.reg2mem
  %.reload28 = load i64, i64* %.reg2mem27, !insn.addr !120
  %.reload26 = load i32, i32* %.reg2mem25
  %34 = and i64 %.reload28, 4294967295, !insn.addr !120
  %35 = icmp eq i64 %34, 0, !insn.addr !121
  store i64 %.reload28, i64* %.reg2mem, !insn.addr !121
  store i32 0, i32* %storemerge59.reg2mem, !insn.addr !121
  store i32 %.reload26, i32* %.reg2mem21, !insn.addr !121
  store i64 %.reload28, i64* %.reg2mem23, !insn.addr !121
  br i1 %35, label %dec_label_pc_1557, label %dec_label_pc_1515, !insn.addr !121

dec_label_pc_1563:                                ; preds = %dec_label_pc_1557, %dec_label_pc_14e0
  %.lcssa.reload = load i32, i32* %.lcssa.reg2mem
  %.reload30 = load i64, i64* %.reg2mem29, !insn.addr !123
  %36 = and i64 %.reload30, 4294967295, !insn.addr !124
  %37 = call i64 @flipImage(i64 %12, i64 %36, i32 %.lcssa.reload), !insn.addr !125
  %38 = load i32, i32* inttoptr (i64 8256 to i32*), align 64, !insn.addr !126
  %39 = call i128 @__asm_movss.1(i32 %38), !insn.addr !126
  %40 = call i64 @__asm_movss(i128 %39), !insn.addr !127
  %41 = trunc i64 %40 to i32, !insn.addr !127
  %42 = load i32, i32* %stack_var_-52, align 4, !insn.addr !128
  %43 = zext i32 %42 to i64, !insn.addr !128
  %44 = load i64, i64* %stack_var_-56, align 8, !insn.addr !129
  %45 = call i128 @__asm_movd(i32 %41), !insn.addr !130
  %46 = and i64 %44, 4294967295, !insn.addr !131
  %47 = call i64 @changeBrightness(i64 %12, i64 %46, i64 %43), !insn.addr !132
  %48 = call i128 @__asm_movss.1(i32 1056964608), !insn.addr !133
  %49 = call i64 @__asm_movss(i128 %48), !insn.addr !134
  %50 = trunc i64 %49 to i32, !insn.addr !134
  %51 = load i32, i32* %stack_var_-52, align 4, !insn.addr !135
  %52 = zext i32 %51 to i64, !insn.addr !135
  %53 = load i64, i64* %stack_var_-56, align 8, !insn.addr !136
  %54 = call i128 @__asm_movd(i32 %50), !insn.addr !137
  %55 = and i64 %53, 4294967295, !insn.addr !138
  %56 = call i64 @changeContrast(i64 %12, i64 %55, i64 %52), !insn.addr !139
  %57 = load i32, i32* %stack_var_-52, align 4, !insn.addr !140
  %58 = icmp eq i32 %57, 0, !insn.addr !141
  store i32 0, i32* %storemerge7.reg2mem, !insn.addr !141
  br i1 %58, label %dec_label_pc_1641, label %dec_label_pc_1619.preheader, !insn.addr !141

dec_label_pc_15d9:                                ; preds = %dec_label_pc_1619.preheader, %dec_label_pc_15d9
  %storemerge26.reload = load i32, i32* %storemerge26.reg2mem
  %.reload32 = load i64, i64* %.reg2mem31
  %59 = trunc i64 %.reload32 to i32
  %60 = mul i32 %storemerge7.reload, %59, !insn.addr !142
  %61 = add i32 %60, %storemerge26.reload, !insn.addr !143
  %62 = sext i32 %61 to i64, !insn.addr !144
  %63 = add i64 %62, %12, !insn.addr !145
  %64 = inttoptr i64 %63 to i8*, !insn.addr !146
  %65 = load i8, i8* %64, align 1, !insn.addr !146
  %66 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !147
  %67 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %66, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2031, i64 0, i64 0), i8 %65), !insn.addr !148
  %68 = add i32 %storemerge26.reload, 1, !insn.addr !149
  %69 = load i64, i64* %stack_var_-56, align 8, !insn.addr !150
  %70 = and i64 %69, 4294967295, !insn.addr !150
  %71 = sext i32 %68 to i64, !insn.addr !151
  %72 = icmp sgt i64 %70, %71, !insn.addr !151
  store i64 %69, i64* %.reg2mem31, !insn.addr !151
  store i32 %68, i32* %storemerge26.reg2mem, !insn.addr !151
  br i1 %72, label %dec_label_pc_15d9, label %dec_label_pc_1621, !insn.addr !151

dec_label_pc_1621:                                ; preds = %dec_label_pc_15d9, %dec_label_pc_1619.preheader
  %73 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !152
  %74 = call i32 @fputc(i32 10, %_IO_FILE* %73), !insn.addr !153
  %75 = add i32 %storemerge7.reload, 1, !insn.addr !154
  %76 = load i32, i32* %stack_var_-52, align 4, !insn.addr !140
  %77 = zext i32 %76 to i64, !insn.addr !140
  %78 = sext i32 %75 to i64, !insn.addr !141
  %79 = icmp slt i64 %78, %77, !insn.addr !141
  store i32 %75, i32* %storemerge7.reg2mem, !insn.addr !141
  br i1 %79, label %dec_label_pc_1619.preheader, label %dec_label_pc_1641, !insn.addr !141

dec_label_pc_1619.preheader:                      ; preds = %dec_label_pc_1563, %dec_label_pc_1621
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  %80 = load i64, i64* %stack_var_-56, align 8, !insn.addr !150
  %81 = and i64 %80, 4294967295, !insn.addr !150
  %82 = icmp eq i64 %81, 0, !insn.addr !151
  store i64 %80, i64* %.reg2mem31, !insn.addr !151
  store i32 0, i32* %storemerge26.reg2mem, !insn.addr !151
  br i1 %82, label %dec_label_pc_1621, label %dec_label_pc_15d9, !insn.addr !151

dec_label_pc_1641:                                ; preds = %dec_label_pc_1621, %dec_label_pc_1563
  call void @free(i64* %7), !insn.addr !155
  %83 = call i64 @__readfsqword(i64 40), !insn.addr !156
  %84 = icmp eq i64 %4, %83, !insn.addr !156
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !157
  br i1 %84, label %dec_label_pc_1666, label %dec_label_pc_1661, !insn.addr !157

dec_label_pc_1661:                                ; preds = %dec_label_pc_1641
  call void @__stack_chk_fail(), !insn.addr !158
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !158
  br label %dec_label_pc_1666, !insn.addr !158

dec_label_pc_1666:                                ; preds = %dec_label_pc_1661, %dec_label_pc_1641
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !159

; uselistorder directives
  uselistorder i32 %storemerge7.reload, { 1, 0 }
  uselistorder i64 %.reload28, { 2, 1, 0 }
  uselistorder i32 %storemerge310.reload, { 1, 0 }
  uselistorder i64 %12, { 0, 2, 3, 4, 1 }
  uselistorder i64* %7, { 0, 2, 1 }
  uselistorder i64* %stack_var_-56, { 1, 3, 4, 5, 6, 0, 2 }
  uselistorder i32* %stack_var_-52, { 4, 2, 5, 6, 0, 1, 3 }
  uselistorder i64* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge59.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem21, { 2, 0, 1 }
  uselistorder i64* %.reg2mem23, { 2, 0, 1 }
  uselistorder i32* %.reg2mem25, { 0, 2, 1 }
  uselistorder i64* %.reg2mem27, { 0, 2, 1 }
  uselistorder i32* %storemerge310.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem31, { 1, 2, 0 }
  uselistorder i32* %storemerge26.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge7.reg2mem, { 0, 2, 1 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i64 4294967295, { 6, 8, 9, 10, 11, 5, 7, 1, 0, 3, 2, 4 }
  uselistorder i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2031, i64 0, i64 0), { 1, 0 }
  uselistorder i32 0, { 1, 0, 10, 4, 2, 3, 11, 5, 12, 13, 6, 14, 15, 8, 7, 16, 17, 9 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 9, 8, 10, 11, 12, 13, 2, 1, 4, 3, 5, 14, 7, 6, 15 }
  uselistorder %_IO_FILE** @global_var_4030, { 1, 0 }
  uselistorder label %dec_label_pc_1619.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1621, { 1, 0 }
  uselistorder label %dec_label_pc_154f.preheader, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1668:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !160

; uselistorder directives
  uselistorder i32 1, { 4, 41, 40, 43, 42, 35, 36, 38, 37, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 3, 44, 24, 23, 22, 21, 20, 19, 1, 45, 30, 29, 28, 27, 26, 25, 0, 34, 46, 47, 32, 31, 2, 39, 33 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movss.1(i32) local_unnamed_addr

declare i128 @__asm_subss(i128, i32) local_unnamed_addr

declare i128 @__asm_mulss(i128, i128) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

declare i128 @__asm_movd(i32) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4842}
!32 = !{i64 4845}
!33 = !{i64 4847}
!34 = !{i64 4852}
!35 = !{i64 4824}
!36 = !{i64 4827}
!37 = !{i64 4703}
!38 = !{i64 4705}
!39 = !{i64 4712}
!40 = !{i64 4715}
!41 = !{i64 4739}
!42 = !{i64 4741}
!43 = !{i64 4748}
!44 = !{i64 4776}
!45 = !{i64 4779}
!46 = !{i64 4815}
!47 = !{i64 4833}
!48 = !{i64 4694}
!49 = !{i64 4727}
!50 = !{i64 4730}
!51 = !{i64 4861}
!52 = !{i64 4862}
!53 = !{i64 4880}
!54 = !{i64 5035}
!55 = !{i64 5038}
!56 = !{i64 5023}
!57 = !{i64 5026}
!58 = !{i64 4918}
!59 = !{i64 4920}
!60 = !{i64 4927}
!61 = !{i64 4930}
!62 = !{i64 4940}
!63 = !{i64 4944}
!64 = !{i64 4948}
!65 = !{i64 4956}
!66 = !{i64 4961}
!67 = !{i64 4965}
!68 = !{i64 4970}
!69 = !{i64 4978}
!70 = !{i64 4982}
!71 = !{i64 5010}
!72 = !{i64 5014}
!73 = !{i64 5028}
!74 = !{i64 4909}
!75 = !{i64 5047}
!76 = !{i64 5048}
!77 = !{i64 5066}
!78 = !{i64 5221}
!79 = !{i64 5224}
!80 = !{i64 5209}
!81 = !{i64 5212}
!82 = !{i64 5104}
!83 = !{i64 5106}
!84 = !{i64 5113}
!85 = !{i64 5116}
!86 = !{i64 5126}
!87 = !{i64 5130}
!88 = !{i64 5134}
!89 = !{i64 5142}
!90 = !{i64 5147}
!91 = !{i64 5151}
!92 = !{i64 5156}
!93 = !{i64 5164}
!94 = !{i64 5168}
!95 = !{i64 5196}
!96 = !{i64 5200}
!97 = !{i64 5214}
!98 = !{i64 5095}
!99 = !{i64 5233}
!100 = !{i64 5234}
!101 = !{i64 5246}
!102 = !{i64 5275}
!103 = !{i64 5283}
!104 = !{i64 5292}
!105 = !{i64 5297}
!106 = !{i64 5299}
!107 = !{i64 5329}
!108 = !{i64 5339}
!109 = !{i64 5344}
!110 = !{i64 5374}
!111 = !{i64 5467}
!112 = !{i64 5473}
!113 = !{i64 5400}
!114 = !{i64 5409}
!115 = !{i64 5411}
!116 = !{i64 5418}
!117 = !{i64 5421}
!118 = !{i64 5446}
!119 = !{i64 5451}
!120 = !{i64 5455}
!121 = !{i64 5461}
!122 = !{i64 5463}
!123 = !{i64 5478}
!124 = !{i64 5485}
!125 = !{i64 5490}
!126 = !{i64 5495}
!127 = !{i64 5503}
!128 = !{i64 5508}
!129 = !{i64 5511}
!130 = !{i64 5521}
!131 = !{i64 5525}
!132 = !{i64 5530}
!133 = !{i64 5535}
!134 = !{i64 5543}
!135 = !{i64 5548}
!136 = !{i64 5551}
!137 = !{i64 5561}
!138 = !{i64 5565}
!139 = !{i64 5570}
!140 = !{i64 5689}
!141 = !{i64 5695}
!142 = !{i64 5596}
!143 = !{i64 5605}
!144 = !{i64 5607}
!145 = !{i64 5614}
!146 = !{i64 5617}
!147 = !{i64 5623}
!148 = !{i64 5648}
!149 = !{i64 5653}
!150 = !{i64 5657}
!151 = !{i64 5663}
!152 = !{i64 5665}
!153 = !{i64 5680}
!154 = !{i64 5685}
!155 = !{i64 5704}
!156 = !{i64 5718}
!157 = !{i64 5727}
!158 = !{i64 5729}
!159 = !{i64 5735}
!160 = !{i64 5748}
