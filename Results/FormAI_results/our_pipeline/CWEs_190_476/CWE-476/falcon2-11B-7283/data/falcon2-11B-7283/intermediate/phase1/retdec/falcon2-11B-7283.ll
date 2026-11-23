source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d \00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i32 %c) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_10a0(i32 %size) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10b0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4521, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = ptrtoint i8** %argv to i64, !insn.addr !26
  %1 = add i64 %0, 8, !insn.addr !27
  %2 = inttoptr i64 %1 to i64*, !insn.addr !28
  %3 = load i64, i64* %2, align 8, !insn.addr !28
  %4 = inttoptr i64 %3 to i8*, !insn.addr !29
  %5 = call i32 @atoi(i8* %4), !insn.addr !29
  %6 = add i64 %0, 16, !insn.addr !30
  %7 = inttoptr i64 %6 to i64*, !insn.addr !31
  %8 = load i64, i64* %7, align 8, !insn.addr !31
  %9 = inttoptr i64 %8 to i8*, !insn.addr !32
  %10 = call i32 @atoi(i8* %9), !insn.addr !32
  %11 = zext i32 %10 to i64, !insn.addr !33
  %12 = zext i32 %5 to i64, !insn.addr !34
  %13 = call i64 @create_maze(i64 %12, i64 %11), !insn.addr !35
  %14 = add i64 %0, 24, !insn.addr !36
  %15 = inttoptr i64 %14 to i64*, !insn.addr !37
  %16 = load i64, i64* %15, align 8, !insn.addr !37
  %17 = inttoptr i64 %16 to i8*, !insn.addr !38
  %18 = call i32 @atoi(i8* %17), !insn.addr !38
  %19 = add i64 %0, 32, !insn.addr !39
  %20 = inttoptr i64 %19 to i64*, !insn.addr !40
  %21 = load i64, i64* %20, align 8, !insn.addr !40
  %22 = inttoptr i64 %21 to i8*, !insn.addr !41
  %23 = call i32 @atoi(i8* %22), !insn.addr !41
  %24 = add i64 %0, 40, !insn.addr !42
  %25 = inttoptr i64 %24 to i64*, !insn.addr !43
  %26 = load i64, i64* %25, align 8, !insn.addr !43
  %27 = inttoptr i64 %26 to i8*, !insn.addr !44
  %28 = call i32 @atoi(i8* %27), !insn.addr !44
  %29 = add i64 %0, 48, !insn.addr !45
  %30 = inttoptr i64 %29 to i64*, !insn.addr !46
  %31 = load i64, i64* %30, align 8, !insn.addr !46
  %32 = inttoptr i64 %31 to i8*, !insn.addr !47
  %33 = call i32 @atoi(i8* %32), !insn.addr !47
  %34 = zext i32 %33 to i64, !insn.addr !48
  %35 = call i64 @find_path(i64 %13, i32 %18, i32 %23, i32 %28, i64 %34), !insn.addr !49
  %36 = call i64 @print_maze(i64 %13), !insn.addr !50
  ret i64 0, !insn.addr !51

; uselistorder directives
  uselistorder i32 (i8*)* @atoi, { 5, 4, 3, 2, 1, 0, 6 }
}

define i64 @create_maze(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1281:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !52
  %indvars.iv10.reg2mem = alloca i64, !insn.addr !52
  %.reg2mem = alloca i64, !insn.addr !52
  %0 = trunc i64 %arg1 to i32, !insn.addr !53
  %1 = trunc i64 %arg2 to i32, !insn.addr !54
  %2 = call i64* @malloc(i32 16), !insn.addr !55
  %3 = ptrtoint i64* %2 to i64, !insn.addr !55
  %4 = bitcast i64* %2 to i32*, !insn.addr !56
  store i32 %0, i32* %4, align 4, !insn.addr !56
  %5 = add i64 %3, 4, !insn.addr !57
  %6 = inttoptr i64 %5 to i32*, !insn.addr !57
  store i32 %1, i32* %6, align 4, !insn.addr !57
  %7 = mul i32 %0, 8, !insn.addr !58
  %8 = call i64* @malloc(i32 %7), !insn.addr !58
  %9 = ptrtoint i64* %8 to i64, !insn.addr !58
  %10 = add i64 %3, 8, !insn.addr !59
  %11 = inttoptr i64 %10 to i64*, !insn.addr !59
  store i64 %9, i64* %11, align 8, !insn.addr !59
  %12 = icmp sgt i32 %0, 0, !insn.addr !60
  br i1 %12, label %dec_label_pc_12da.lr.ph, label %dec_label_pc_1350, !insn.addr !60

dec_label_pc_12da.lr.ph:                          ; preds = %dec_label_pc_1281
  %13 = mul i32 %1, 4, !insn.addr !61
  %14 = icmp sgt i32 %1, 0
  %wide.trip.count = and i64 %arg2, 4294967295
  %wide.trip.count12 = and i64 %arg1, 4294967295
  store i64 %9, i64* %.reg2mem
  store i64 0, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_12da

dec_label_pc_12da:                                ; preds = %dec_label_pc_1344.dec_label_pc_12da_crit_edge, %dec_label_pc_12da.lr.ph
  %indvars.iv10.reload = load i64, i64* %indvars.iv10.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !62
  %15 = mul i64 %indvars.iv10.reload, 8, !insn.addr !63
  %16 = add i64 %15, %.reload, !insn.addr !64
  %17 = call i64* @malloc(i32 %13), !insn.addr !61
  %18 = ptrtoint i64* %17 to i64, !insn.addr !61
  %19 = inttoptr i64 %16 to i64*, !insn.addr !65
  store i64 %18, i64* %19, align 8, !insn.addr !65
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !66
  br i1 %14, label %dec_label_pc_130d, label %dec_label_pc_1344, !insn.addr !66

dec_label_pc_130d:                                ; preds = %dec_label_pc_12da, %dec_label_pc_130d
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %20 = load i64, i64* %11, align 8, !insn.addr !67
  %21 = add i64 %20, %15, !insn.addr !68
  %22 = inttoptr i64 %21 to i64*, !insn.addr !69
  %23 = load i64, i64* %22, align 8, !insn.addr !69
  %24 = mul i64 %indvars.iv.reload, 4, !insn.addr !70
  %25 = add i64 %23, %24, !insn.addr !71
  %26 = inttoptr i64 %25 to i32*, !insn.addr !72
  store i32 -1, i32* %26, align 4, !insn.addr !72
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !66
  br i1 %exitcond, label %dec_label_pc_1344, label %dec_label_pc_130d, !insn.addr !66

dec_label_pc_1344:                                ; preds = %dec_label_pc_130d, %dec_label_pc_12da
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next11, %wide.trip.count12
  br i1 %exitcond13, label %dec_label_pc_1350, label %dec_label_pc_1344.dec_label_pc_12da_crit_edge, !insn.addr !60

dec_label_pc_1344.dec_label_pc_12da_crit_edge:    ; preds = %dec_label_pc_1344
  %.pre = load i64, i64* %11, align 8
  store i64 %.pre, i64* %.reg2mem
  store i64 %indvars.iv.next11, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_12da

dec_label_pc_1350:                                ; preds = %dec_label_pc_1344, %dec_label_pc_1281
  ret i64 %3, !insn.addr !73

; uselistorder directives
  uselistorder i64 %15, { 1, 0 }
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv10.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 0, 1, 3 }
  uselistorder label %dec_label_pc_130d, { 1, 0 }
}

define i64 @print_maze(i64 %arg1) local_unnamed_addr {
dec_label_pc_135a:
  %0 = alloca i64
  %storemerge3.reg2mem = alloca i32, !insn.addr !74
  %.reg2mem5 = alloca i64, !insn.addr !74
  %storemerge12.reg2mem = alloca i32, !insn.addr !74
  %.reg2mem = alloca i64, !insn.addr !74
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = and i64 %1, 4294967295
  %4 = icmp eq i32 %2, 0, !insn.addr !75
  br i1 %4, label %dec_label_pc_13e2, label %dec_label_pc_13bd.preheader.lr.ph, !insn.addr !75

dec_label_pc_13bd.preheader.lr.ph:                ; preds = %dec_label_pc_135a
  %5 = add i64 %arg1, 4, !insn.addr !76
  %6 = inttoptr i64 %5 to i32*, !insn.addr !76
  %7 = add i64 %arg1, 8
  %8 = inttoptr i64 %7 to i64*
  store i64 0, i64* %.reg2mem5
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_13bd.preheader

dec_label_pc_137c:                                ; preds = %dec_label_pc_137c.lr.ph, %dec_label_pc_137c
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %9 = load i64, i64* %8, align 8, !insn.addr !77
  %10 = add i64 %9, %30, !insn.addr !78
  %11 = inttoptr i64 %10 to i64*, !insn.addr !79
  %12 = load i64, i64* %11, align 8, !insn.addr !79
  %13 = mul i64 %.reload, 4, !insn.addr !80
  %14 = add i64 %12, %13, !insn.addr !81
  %15 = inttoptr i64 %14 to i32*, !insn.addr !82
  %16 = load i32, i32* %15, align 4, !insn.addr !82
  %17 = zext i32 %16 to i64, !insn.addr !83
  %18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %17), !insn.addr !84
  %19 = add i32 %storemerge12.reload, 1, !insn.addr !85
  %20 = load i32, i32* %6, align 4, !insn.addr !76
  %21 = zext i32 %20 to i64, !insn.addr !76
  %22 = sext i32 %19 to i64, !insn.addr !86
  %23 = icmp slt i64 %22, %21, !insn.addr !86
  store i64 %22, i64* %.reg2mem, !insn.addr !86
  store i32 %19, i32* %storemerge12.reg2mem, !insn.addr !86
  br i1 %23, label %dec_label_pc_137c, label %dec_label_pc_13c9, !insn.addr !86

dec_label_pc_13c9:                                ; preds = %dec_label_pc_137c, %dec_label_pc_13bd.preheader
  %24 = call i32 @putchar(i32 10), !insn.addr !87
  %25 = add i32 %storemerge3.reload, 1, !insn.addr !88
  %26 = sext i32 %25 to i64, !insn.addr !75
  %27 = icmp sgt i64 %3, %26, !insn.addr !75
  store i64 %26, i64* %.reg2mem5, !insn.addr !75
  store i32 %25, i32* %storemerge3.reg2mem, !insn.addr !75
  br i1 %27, label %dec_label_pc_13bd.preheader, label %dec_label_pc_13e2, !insn.addr !75

dec_label_pc_13bd.preheader:                      ; preds = %dec_label_pc_13bd.preheader.lr.ph, %dec_label_pc_13c9
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %28 = load i32, i32* %6, align 4, !insn.addr !76
  %29 = icmp eq i32 %28, 0, !insn.addr !86
  br i1 %29, label %dec_label_pc_13c9, label %dec_label_pc_137c.lr.ph, !insn.addr !86

dec_label_pc_137c.lr.ph:                          ; preds = %dec_label_pc_13bd.preheader
  %.reload6 = load i64, i64* %.reg2mem5
  %30 = mul i64 %.reload6, 8, !insn.addr !89
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_137c

dec_label_pc_13e2:                                ; preds = %dec_label_pc_13c9, %dec_label_pc_135a
  ret i64 %3, !insn.addr !90

; uselistorder directives
  uselistorder i64 %3, { 1, 0 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 1, 0 }
  uselistorder i64 0, { 1, 7, 8, 0, 2, 3, 5, 10, 6, 4, 11, 9 }
  uselistorder i64 4294967295, { 0, 2, 1 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_13bd.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13c9, { 1, 0 }
}

define i64 @find_path(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_13e6:
  %stack_var_-20.1.lcssa.reg2mem = alloca i32, !insn.addr !91
  %stack_var_-20.0.reg2mem = alloca i32, !insn.addr !91
  %stack_var_-24.0.reg2mem = alloca i32, !insn.addr !91
  %.reg2mem = alloca i64, !insn.addr !91
  %.pre-phi4.reg2mem = alloca i64, !insn.addr !91
  %.pre-phi8.reg2mem = alloca i64, !insn.addr !91
  %stack_var_-24.110.reg2mem = alloca i32, !insn.addr !91
  %stack_var_-20.112.reg2mem = alloca i32, !insn.addr !91
  %0 = add i64 %arg1, 8, !insn.addr !92
  %1 = inttoptr i64 %0 to i64*, !insn.addr !92
  %2 = load i64, i64* %1, align 8, !insn.addr !92
  %3 = sext i32 %arg2 to i64, !insn.addr !93
  %4 = mul i64 %3, 8, !insn.addr !94
  %5 = add i64 %2, %4, !insn.addr !95
  %6 = inttoptr i64 %5 to i64*, !insn.addr !96
  %7 = load i64, i64* %6, align 8, !insn.addr !96
  %8 = sext i32 %arg3 to i64, !insn.addr !97
  %9 = mul i64 %8, 4, !insn.addr !98
  %10 = add i64 %7, %9, !insn.addr !99
  %11 = inttoptr i64 %10 to i32*, !insn.addr !100
  store i32 0, i32* %11, align 4, !insn.addr !100
  %12 = trunc i64 %arg5 to i32
  %13 = icmp eq i32 %arg2, %arg4, !insn.addr !101
  %14 = icmp eq i32 %12, %arg3, !insn.addr !102
  %15 = icmp eq i1 %13, %14
  store i32 %arg3, i32* %stack_var_-20.112.reg2mem, !insn.addr !103
  store i32 %arg2, i32* %stack_var_-24.110.reg2mem, !insn.addr !103
  store i32 %arg3, i32* %stack_var_-20.1.lcssa.reg2mem, !insn.addr !103
  br i1 %15, label %dec_label_pc_157b, label %dec_label_pc_143b, !insn.addr !103

dec_label_pc_143b:                                ; preds = %dec_label_pc_13e6, %dec_label_pc_1538
  %stack_var_-24.110.reload = load i32, i32* %stack_var_-24.110.reg2mem
  %stack_var_-20.112.reload = load i32, i32* %stack_var_-20.112.reg2mem
  %16 = icmp slt i32 %stack_var_-24.110.reload, %arg4, !insn.addr !104
  br i1 %16, label %dec_label_pc_144f, label %dec_label_pc_1487, !insn.addr !104

dec_label_pc_144f:                                ; preds = %dec_label_pc_143b
  %17 = load i64, i64* %1, align 8, !insn.addr !105
  %18 = sext i32 %stack_var_-24.110.reload to i64
  %19 = mul i64 %18, 8
  %20 = add nsw i64 %19, 8, !insn.addr !106
  %21 = add i64 %20, %17, !insn.addr !107
  %22 = inttoptr i64 %21 to i64*, !insn.addr !108
  %23 = load i64, i64* %22, align 8, !insn.addr !108
  %24 = sext i32 %stack_var_-20.112.reload to i64
  %25 = mul i64 %24, 4
  %26 = add i64 %23, %25, !insn.addr !109
  %27 = inttoptr i64 %26 to i32*, !insn.addr !110
  %28 = load i32, i32* %27, align 4, !insn.addr !110
  %29 = icmp eq i32 %28, 0, !insn.addr !111
  %30 = icmp eq i1 %29, false, !insn.addr !112
  br i1 %30, label %dec_label_pc_1487, label %dec_label_pc_147e, !insn.addr !112

dec_label_pc_147e:                                ; preds = %dec_label_pc_144f
  %31 = add i32 %stack_var_-24.110.reload, 1, !insn.addr !113
  store i64 %25, i64* %.pre-phi8.reg2mem, !insn.addr !114
  store i64 %19, i64* %.pre-phi4.reg2mem, !insn.addr !114
  store i64 %17, i64* %.reg2mem, !insn.addr !114
  store i32 %31, i32* %stack_var_-24.0.reg2mem, !insn.addr !114
  store i32 %stack_var_-20.112.reload, i32* %stack_var_-20.0.reg2mem, !insn.addr !114
  br label %dec_label_pc_1538, !insn.addr !114

dec_label_pc_1487:                                ; preds = %dec_label_pc_143b, %dec_label_pc_144f
  %32 = icmp slt i32 %stack_var_-24.110.reload, 1, !insn.addr !115
  br i1 %32, label %dec_label_pc_14c2, label %dec_label_pc_148d, !insn.addr !115

dec_label_pc_148d:                                ; preds = %dec_label_pc_1487
  %33 = load i64, i64* %1, align 8, !insn.addr !116
  %34 = sext i32 %stack_var_-24.110.reload to i64
  %35 = mul i64 %34, 8
  %36 = add nsw i64 %35, -8, !insn.addr !117
  %37 = add i64 %36, %33, !insn.addr !118
  %38 = inttoptr i64 %37 to i64*, !insn.addr !119
  %39 = load i64, i64* %38, align 8, !insn.addr !119
  %40 = sext i32 %stack_var_-20.112.reload to i64
  %41 = mul i64 %40, 4
  %42 = add i64 %39, %41, !insn.addr !120
  %43 = inttoptr i64 %42 to i32*, !insn.addr !121
  %44 = load i32, i32* %43, align 4, !insn.addr !121
  %45 = icmp eq i32 %44, 0, !insn.addr !122
  %46 = icmp eq i1 %45, false, !insn.addr !123
  br i1 %46, label %dec_label_pc_14c2, label %dec_label_pc_14bc, !insn.addr !123

dec_label_pc_14bc:                                ; preds = %dec_label_pc_148d
  %47 = add i32 %stack_var_-24.110.reload, -1, !insn.addr !124
  store i64 %41, i64* %.pre-phi8.reg2mem, !insn.addr !125
  store i64 %35, i64* %.pre-phi4.reg2mem, !insn.addr !125
  store i64 %33, i64* %.reg2mem, !insn.addr !125
  store i32 %47, i32* %stack_var_-24.0.reg2mem, !insn.addr !125
  store i32 %stack_var_-20.112.reload, i32* %stack_var_-20.0.reg2mem, !insn.addr !125
  br label %dec_label_pc_1538, !insn.addr !125

dec_label_pc_14c2:                                ; preds = %dec_label_pc_148d, %dec_label_pc_1487
  %48 = icmp slt i32 %stack_var_-20.112.reload, %12, !insn.addr !126
  %49 = load i64, i64* %1, align 8
  %50 = sext i32 %stack_var_-24.110.reload to i64
  %51 = mul i64 %50, 8
  br i1 %48, label %dec_label_pc_14ca, label %dec_label_pc_14ff, !insn.addr !126

dec_label_pc_14ca:                                ; preds = %dec_label_pc_14c2
  %52 = add i64 %49, %51, !insn.addr !127
  %53 = inttoptr i64 %52 to i64*, !insn.addr !128
  %54 = load i64, i64* %53, align 8, !insn.addr !128
  %55 = sext i32 %stack_var_-20.112.reload to i64
  %56 = mul i64 %55, 4
  %57 = add nsw i64 %56, 4, !insn.addr !129
  %58 = add i64 %57, %54, !insn.addr !130
  %59 = inttoptr i64 %58 to i32*, !insn.addr !131
  %60 = load i32, i32* %59, align 4, !insn.addr !131
  %61 = icmp eq i32 %60, 0, !insn.addr !132
  %62 = icmp eq i1 %61, false, !insn.addr !133
  br i1 %62, label %dec_label_pc_14ff, label %dec_label_pc_14f9, !insn.addr !133

dec_label_pc_14f9:                                ; preds = %dec_label_pc_14ca
  %63 = add i32 %stack_var_-20.112.reload, 1, !insn.addr !134
  store i64 %56, i64* %.pre-phi8.reg2mem, !insn.addr !135
  store i64 %51, i64* %.pre-phi4.reg2mem, !insn.addr !135
  store i64 %49, i64* %.reg2mem, !insn.addr !135
  store i32 %stack_var_-24.110.reload, i32* %stack_var_-24.0.reg2mem, !insn.addr !135
  store i32 %63, i32* %stack_var_-20.0.reg2mem, !insn.addr !135
  br label %dec_label_pc_1538, !insn.addr !135

dec_label_pc_14ff:                                ; preds = %dec_label_pc_14c2, %dec_label_pc_14ca
  %64 = icmp slt i32 %stack_var_-20.112.reload, 1, !insn.addr !136
  br i1 %64, label %dec_label_pc_14ff.dec_label_pc_1538_crit_edge, label %dec_label_pc_1505, !insn.addr !136

dec_label_pc_14ff.dec_label_pc_1538_crit_edge:    ; preds = %dec_label_pc_14ff
  %.pre5 = sext i32 %stack_var_-20.112.reload to i64, !insn.addr !137
  %.pre7 = mul i64 %.pre5, 4, !insn.addr !138
  store i64 %.pre7, i64* %.pre-phi8.reg2mem
  store i64 %51, i64* %.pre-phi4.reg2mem
  store i64 %49, i64* %.reg2mem
  store i32 %stack_var_-24.110.reload, i32* %stack_var_-24.0.reg2mem
  store i32 %stack_var_-20.112.reload, i32* %stack_var_-20.0.reg2mem
  br label %dec_label_pc_1538

dec_label_pc_1505:                                ; preds = %dec_label_pc_14ff
  %65 = add i64 %49, %51, !insn.addr !139
  %66 = inttoptr i64 %65 to i64*, !insn.addr !140
  %67 = load i64, i64* %66, align 8, !insn.addr !140
  %68 = sext i32 %stack_var_-20.112.reload to i64
  %69 = mul i64 %68, 4
  %70 = add nsw i64 %69, -4, !insn.addr !141
  %71 = add i64 %70, %67, !insn.addr !142
  %72 = inttoptr i64 %71 to i32*, !insn.addr !143
  %73 = load i32, i32* %72, align 4, !insn.addr !143
  %74 = icmp eq i32 %73, 0, !insn.addr !144
  %75 = sext i1 %74 to i32
  %spec.select = add i32 %stack_var_-20.112.reload, %75
  store i64 %69, i64* %.pre-phi8.reg2mem
  store i64 %51, i64* %.pre-phi4.reg2mem
  store i64 %49, i64* %.reg2mem
  store i32 %stack_var_-24.110.reload, i32* %stack_var_-24.0.reg2mem
  store i32 %spec.select, i32* %stack_var_-20.0.reg2mem
  br label %dec_label_pc_1538

dec_label_pc_1538:                                ; preds = %dec_label_pc_14ff.dec_label_pc_1538_crit_edge, %dec_label_pc_1505, %dec_label_pc_14f9, %dec_label_pc_14bc, %dec_label_pc_147e
  %stack_var_-20.0.reload = load i32, i32* %stack_var_-20.0.reg2mem
  %stack_var_-24.0.reload = load i32, i32* %stack_var_-24.0.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !145
  %.pre-phi4.reload = load i64, i64* %.pre-phi4.reg2mem
  %.pre-phi8.reload = load i64, i64* %.pre-phi8.reg2mem
  %76 = add i64 %.reload, %.pre-phi4.reload, !insn.addr !146
  %77 = inttoptr i64 %76 to i64*, !insn.addr !147
  %78 = load i64, i64* %77, align 8, !insn.addr !147
  %79 = add i64 %78, %.pre-phi8.reload, !insn.addr !148
  %80 = inttoptr i64 %79 to i32*, !insn.addr !149
  store i32 1, i32* %80, align 4, !insn.addr !149
  %81 = icmp eq i32 %stack_var_-24.0.reload, %arg4, !insn.addr !101
  %82 = icmp eq i32 %stack_var_-20.0.reload, %12, !insn.addr !102
  %83 = icmp eq i1 %81, %82
  store i32 %stack_var_-20.0.reload, i32* %stack_var_-20.112.reg2mem, !insn.addr !103
  store i32 %stack_var_-24.0.reload, i32* %stack_var_-24.110.reg2mem, !insn.addr !103
  store i32 %12, i32* %stack_var_-20.1.lcssa.reg2mem, !insn.addr !103
  br i1 %83, label %dec_label_pc_157b, label %dec_label_pc_143b, !insn.addr !103

dec_label_pc_157b:                                ; preds = %dec_label_pc_1538, %dec_label_pc_13e6
  %stack_var_-20.1.lcssa.reload = load i32, i32* %stack_var_-20.1.lcssa.reg2mem
  %84 = zext i32 %stack_var_-20.1.lcssa.reload to i64, !insn.addr !150
  ret i64 %84, !insn.addr !151

; uselistorder directives
  uselistorder i32 %stack_var_-24.0.reload, { 1, 0 }
  uselistorder i32 %stack_var_-20.0.reload, { 1, 0 }
  uselistorder i64 %51, { 1, 4, 2, 0, 3 }
  uselistorder i64 %49, { 1, 3, 2, 0, 4 }
  uselistorder i32 %stack_var_-20.112.reload, { 11, 6, 2, 3, 5, 9, 8, 7, 1, 4, 0, 10 }
  uselistorder i32 %stack_var_-24.110.reload, { 1, 2, 0, 3, 6, 5, 4, 8, 7, 9 }
  uselistorder i32 %12, { 0, 2, 3, 1 }
  uselistorder i64* %1, { 1, 0, 2, 3 }
  uselistorder i32* %stack_var_-20.112.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-24.110.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.pre-phi8.reg2mem, { 0, 4, 5, 3, 2, 1 }
  uselistorder i64* %.pre-phi4.reg2mem, { 0, 4, 5, 3, 2, 1 }
  uselistorder i64* %.reg2mem, { 0, 4, 5, 3, 2, 1 }
  uselistorder i32* %stack_var_-24.0.reg2mem, { 0, 4, 5, 3, 2, 1 }
  uselistorder i32* %stack_var_-20.0.reg2mem, { 0, 4, 5, 3, 2, 1 }
  uselistorder i32 0, { 6, 7, 8, 9, 10, 1, 2, 0, 3, 4, 5 }
  uselistorder i64 4, { 0, 1, 8, 2, 3, 4, 5, 6, 9, 7, 10 }
  uselistorder i64 8, { 0, 1, 6, 2, 3, 7, 4, 8, 5, 9, 10 }
  uselistorder i32 %arg4, { 2, 1, 0 }
  uselistorder label %dec_label_pc_1538, { 1, 0, 2, 3, 4 }
  uselistorder label %dec_label_pc_14ff, { 1, 0 }
  uselistorder label %dec_label_pc_1487, { 1, 0 }
  uselistorder label %dec_label_pc_143b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1580:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !152

; uselistorder directives
  uselistorder i32 1, { 2, 22, 19, 23, 20, 24, 10, 9, 8, 7, 6, 5, 4, 3, 26, 25, 14, 13, 12, 11, 1, 17, 16, 15, 0, 21, 18 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4540}
!27 = !{i64 4544}
!28 = !{i64 4548}
!29 = !{i64 4554}
!30 = !{i64 4566}
!31 = !{i64 4570}
!32 = !{i64 4576}
!33 = !{i64 4590}
!34 = !{i64 4592}
!35 = !{i64 4594}
!36 = !{i64 4607}
!37 = !{i64 4611}
!38 = !{i64 4617}
!39 = !{i64 4629}
!40 = !{i64 4633}
!41 = !{i64 4639}
!42 = !{i64 4651}
!43 = !{i64 4655}
!44 = !{i64 4661}
!45 = !{i64 4673}
!46 = !{i64 4677}
!47 = !{i64 4683}
!48 = !{i64 4707}
!49 = !{i64 4713}
!50 = !{i64 4725}
!51 = !{i64 4736}
!52 = !{i64 4737}
!53 = !{i64 4750}
!54 = !{i64 4753}
!55 = !{i64 4761}
!56 = !{i64 4777}
!57 = !{i64 4786}
!58 = !{i64 4801}
!59 = !{i64 4813}
!60 = !{i64 4942}
!61 = !{i64 4860}
!62 = !{i64 4839}
!63 = !{i64 4849}
!64 = !{i64 4853}
!65 = !{i64 4865}
!66 = !{i64 4930}
!67 = !{i64 4881}
!68 = !{i64 4895}
!69 = !{i64 4898}
!70 = !{i64 4907}
!71 = !{i64 4911}
!72 = !{i64 4914}
!73 = !{i64 4953}
!74 = !{i64 4954}
!75 = !{i64 5088}
!76 = !{i64 5057}
!77 = !{i64 4992}
!78 = !{i64 5006}
!79 = !{i64 5009}
!80 = !{i64 5018}
!81 = !{i64 5022}
!82 = !{i64 5025}
!83 = !{i64 5027}
!84 = !{i64 5044}
!85 = !{i64 5049}
!86 = !{i64 5063}
!87 = !{i64 5070}
!88 = !{i64 5075}
!89 = !{i64 5002}
!90 = !{i64 5093}
!91 = !{i64 5094}
!92 = !{i64 5123}
!93 = !{i64 5130}
!94 = !{i64 5133}
!95 = !{i64 5137}
!96 = !{i64 5140}
!97 = !{i64 5146}
!98 = !{i64 5149}
!99 = !{i64 5153}
!100 = !{i64 5156}
!101 = !{i64 5478}
!102 = !{i64 5490}
!103 = !{i64 5481}
!104 = !{i64 5197}
!105 = !{i64 5203}
!106 = !{i64 5217}
!107 = !{i64 5221}
!108 = !{i64 5224}
!109 = !{i64 5237}
!110 = !{i64 5240}
!111 = !{i64 5242}
!112 = !{i64 5244}
!113 = !{i64 5246}
!114 = !{i64 5250}
!115 = !{i64 5259}
!116 = !{i64 5265}
!117 = !{i64 5279}
!118 = !{i64 5283}
!119 = !{i64 5286}
!120 = !{i64 5299}
!121 = !{i64 5302}
!122 = !{i64 5304}
!123 = !{i64 5306}
!124 = !{i64 5308}
!125 = !{i64 5312}
!126 = !{i64 5320}
!127 = !{i64 5340}
!128 = !{i64 5343}
!129 = !{i64 5356}
!130 = !{i64 5360}
!131 = !{i64 5363}
!132 = !{i64 5365}
!133 = !{i64 5367}
!134 = !{i64 5369}
!135 = !{i64 5373}
!136 = !{i64 5379}
!137 = !{i64 5459}
!138 = !{i64 5462}
!139 = !{i64 5399}
!140 = !{i64 5402}
!141 = !{i64 5415}
!142 = !{i64 5419}
!143 = !{i64 5422}
!144 = !{i64 5424}
!145 = !{i64 5436}
!146 = !{i64 5450}
!147 = !{i64 5453}
!148 = !{i64 5466}
!149 = !{i64 5469}
!150 = !{i64 5487}
!151 = !{i64 5502}
!152 = !{i64 5516}
