source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_4020 = local_unnamed_addr global i64 0
@global_var_4028 = local_unnamed_addr global i64 0
@global_var_2008 = constant [31 x i8] c"Enter the number of vertices: \00"
@global_var_2027 = constant [3 x i8] c"%d\00"
@global_var_202a = constant [22 x i8] c"Chromatic number: %d\0A\00"
@0 = external global i32
@global_var_4018 = local_unnamed_addr global i32 0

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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0(i32 %seed) local_unnamed_addr {
dec_label_pc_10d0:
  call void @srand(i32 %seed), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(i32* %timer) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @time(i32* %timer), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @rand(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5303, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @init_graph(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !29
  %indvars.iv.next25.reg2mem = alloca i64, !insn.addr !29
  %indvars.iv13.reg2mem = alloca i64, !insn.addr !29
  %indvars.iv17.reg2mem = alloca i64, !insn.addr !29
  %.reg2mem = alloca i64, !insn.addr !29
  %0 = trunc i64 %arg1 to i32
  store i32 %0, i32* @global_var_4018, align 4, !insn.addr !30
  %1 = mul i32 %0, 8, !insn.addr !31
  %2 = call i64* @malloc(i32 %1), !insn.addr !31
  %3 = ptrtoint i64* %2 to i64, !insn.addr !31
  store i64 %3, i64* @global_var_4020, align 8, !insn.addr !32
  %4 = icmp sgt i32 %0, 0
  %5 = mul i32 %0, 4
  br i1 %4, label %dec_label_pc_1275.lr.ph.preheader, label %dec_label_pc_12b7.thread, !insn.addr !33

dec_label_pc_1275.lr.ph.preheader:                ; preds = %dec_label_pc_1209
  %wide.trip.count15 = and i64 %arg1, 4294967295
  store i64 %3, i64* %.reg2mem
  store i64 0, i64* %indvars.iv17.reg2mem
  br label %dec_label_pc_1275.lr.ph

dec_label_pc_12b7.thread:                         ; preds = %dec_label_pc_1209
  %6 = call i64* @malloc(i32 %5), !insn.addr !34
  %7 = ptrtoint i64* %6 to i64, !insn.addr !34
  store i64 %7, i64* @global_var_4028, align 8, !insn.addr !35
  store i64 0, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_12fe

dec_label_pc_1275.lr.ph:                          ; preds = %dec_label_pc_1275.lr.ph.preheader, %dec_label_pc_12ab.dec_label_pc_1243_crit_edge
  %indvars.iv17.reload = load i64, i64* %indvars.iv17.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !36
  %8 = mul i64 %indvars.iv17.reload, 8, !insn.addr !37
  %9 = add i64 %8, %.reload, !insn.addr !38
  %10 = call i64* @malloc(i32 %5), !insn.addr !39
  %11 = ptrtoint i64* %10 to i64, !insn.addr !39
  %12 = inttoptr i64 %9 to i64*, !insn.addr !40
  store i64 %11, i64* %12, align 8, !insn.addr !40
  store i64 0, i64* %indvars.iv13.reg2mem
  br label %dec_label_pc_1275

dec_label_pc_1275:                                ; preds = %dec_label_pc_1275, %dec_label_pc_1275.lr.ph
  %indvars.iv13.reload = load i64, i64* %indvars.iv13.reg2mem
  %13 = load i64, i64* @global_var_4020, align 8, !insn.addr !41
  %14 = add i64 %13, %8, !insn.addr !42
  %15 = inttoptr i64 %14 to i64*, !insn.addr !43
  %16 = load i64, i64* %15, align 8, !insn.addr !43
  %17 = mul i64 %indvars.iv13.reload, 4, !insn.addr !44
  %18 = add i64 %16, %17, !insn.addr !45
  %19 = inttoptr i64 %18 to i32*, !insn.addr !46
  store i32 0, i32* %19, align 4, !insn.addr !46
  %indvars.iv.next14 = add nuw nsw i64 %indvars.iv13.reload, 1
  %exitcond16 = icmp eq i64 %indvars.iv.next14, %wide.trip.count15
  store i64 %indvars.iv.next14, i64* %indvars.iv13.reg2mem, !insn.addr !47
  br i1 %exitcond16, label %dec_label_pc_12ab, label %dec_label_pc_1275, !insn.addr !47

dec_label_pc_12ab:                                ; preds = %dec_label_pc_1275
  %indvars.iv.next18 = add nuw nsw i64 %indvars.iv17.reload, 1
  %exitcond20 = icmp eq i64 %indvars.iv.next18, %wide.trip.count15
  br i1 %exitcond20, label %dec_label_pc_12d8.preheader, label %dec_label_pc_12ab.dec_label_pc_1243_crit_edge, !insn.addr !33

dec_label_pc_12ab.dec_label_pc_1243_crit_edge:    ; preds = %dec_label_pc_12ab
  %.pre = load i64, i64* @global_var_4020, align 8
  store i64 %.pre, i64* %.reg2mem
  store i64 %indvars.iv.next18, i64* %indvars.iv17.reg2mem
  br label %dec_label_pc_1275.lr.ph

dec_label_pc_12d8.preheader:                      ; preds = %dec_label_pc_12ab
  %20 = call i64* @malloc(i32 %5), !insn.addr !34
  %21 = ptrtoint i64* %20 to i64, !insn.addr !34
  store i64 %21, i64* @global_var_4028, align 8, !insn.addr !35
  %22 = bitcast i64* %20 to i32*, !insn.addr !48
  store i32 -1, i32* %22, align 4, !insn.addr !48
  %exitcond24 = icmp eq i64 %wide.trip.count15, 1
  store i64 1, i64* %indvars.iv.next25.reg2mem, !insn.addr !49
  store i64 1, i64* %storemerge.lcssa.reg2mem, !insn.addr !49
  br i1 %exitcond24, label %dec_label_pc_12fe, label %dec_label_pc_12d8.dec_label_pc_12d8_crit_edge, !insn.addr !49

dec_label_pc_12d8.dec_label_pc_12d8_crit_edge:    ; preds = %dec_label_pc_12d8.preheader, %dec_label_pc_12d8.dec_label_pc_12d8_crit_edge
  %indvars.iv.next25.reload = load i64, i64* %indvars.iv.next25.reg2mem
  %.pre21 = load i64, i64* @global_var_4028, align 8
  %23 = mul i64 %indvars.iv.next25.reload, 4, !insn.addr !50
  %24 = add i64 %23, %.pre21, !insn.addr !51
  %25 = inttoptr i64 %24 to i32*, !insn.addr !48
  store i32 -1, i32* %25, align 4, !insn.addr !48
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next25.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count15
  store i64 %indvars.iv.next, i64* %indvars.iv.next25.reg2mem, !insn.addr !49
  store i64 %wide.trip.count15, i64* %storemerge.lcssa.reg2mem, !insn.addr !49
  br i1 %exitcond, label %dec_label_pc_12fe, label %dec_label_pc_12d8.dec_label_pc_12d8_crit_edge, !insn.addr !49

dec_label_pc_12fe:                                ; preds = %dec_label_pc_12d8.preheader, %dec_label_pc_12d8.dec_label_pc_12d8_crit_edge, %dec_label_pc_12b7.thread
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64 %8, { 1, 0 }
  uselistorder i64 %wide.trip.count15, { 0, 2, 1, 3, 4 }
  uselistorder i32 %5, { 1, 0, 2 }
  uselistorder i32 %0, { 0, 2, 1, 3 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv17.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv13.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next25.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1, 3 }
  uselistorder i32 -1, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3, 4 }
  uselistorder label %dec_label_pc_12fe, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12d8.dec_label_pc_12d8_crit_edge, { 1, 0 }
  uselistorder label %dec_label_pc_1275.lr.ph, { 1, 0 }
}

define i64 @add_edge(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1306:
  %0 = load i64, i64* @global_var_4020, align 8, !insn.addr !53
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 29, !insn.addr !54
  %2 = add i64 %0, %1, !insn.addr !55
  %3 = inttoptr i64 %2 to i64*, !insn.addr !56
  %4 = load i64, i64* %3, align 8, !insn.addr !56
  %sext1 = mul i64 %arg2, 4294967296
  %5 = ashr exact i64 %sext1, 30, !insn.addr !57
  %6 = add i64 %4, %5, !insn.addr !58
  %7 = inttoptr i64 %6 to i32*, !insn.addr !59
  store i32 1, i32* %7, align 4, !insn.addr !59
  %8 = load i64, i64* @global_var_4020, align 8, !insn.addr !60
  %9 = ashr exact i64 %sext1, 29, !insn.addr !61
  %10 = add i64 %8, %9, !insn.addr !62
  %11 = inttoptr i64 %10 to i64*, !insn.addr !63
  %12 = load i64, i64* %11, align 8, !insn.addr !63
  %13 = ashr exact i64 %sext, 30, !insn.addr !64
  %14 = add i64 %12, %13, !insn.addr !65
  %15 = inttoptr i64 %14 to i32*, !insn.addr !66
  store i32 1, i32* %15, align 4, !insn.addr !66
  ret i64 %14, !insn.addr !67

; uselistorder directives
  uselistorder i64 %14, { 1, 0 }
  uselistorder i64 %sext1, { 1, 0 }
  uselistorder i64 %sext, { 1, 0 }
}

define i64 @is_safe(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_136b:
  %storemerge.reg2mem = alloca i64, !insn.addr !68
  %storemerge56.reg2mem = alloca i32, !insn.addr !68
  %.reg2mem = alloca i64, !insn.addr !68
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !69
  %1 = icmp eq i32 %0, 0, !insn.addr !70
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !70
  br i1 %1, label %dec_label_pc_13ee, label %dec_label_pc_1385.lr.ph, !insn.addr !70

dec_label_pc_1385.lr.ph:                          ; preds = %dec_label_pc_136b
  %sext = mul i64 %arg1, 4294967296
  %2 = load i64, i64* @global_var_4020, align 8, !insn.addr !71
  %3 = ashr exact i64 %sext, 29, !insn.addr !72
  %4 = add i64 %2, %3, !insn.addr !73
  %5 = inttoptr i64 %4 to i64*, !insn.addr !74
  %6 = load i64, i64* %5, align 8, !insn.addr !74
  %7 = load i64, i64* @global_var_4028, align 8
  %8 = trunc i64 %arg2 to i32
  %9 = zext i32 %0 to i64
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge56.reg2mem
  br label %dec_label_pc_1385

dec_label_pc_1385:                                ; preds = %dec_label_pc_1385.lr.ph, %dec_label_pc_13da
  %storemerge56.reload = load i32, i32* %storemerge56.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = mul i64 %.reload, 4, !insn.addr !75
  %11 = add i64 %10, %6, !insn.addr !76
  %12 = inttoptr i64 %11 to i32*, !insn.addr !77
  %13 = load i32, i32* %12, align 4, !insn.addr !77
  %14 = icmp eq i32 %13, 1, !insn.addr !78
  %15 = icmp eq i1 %14, false, !insn.addr !79
  br i1 %15, label %dec_label_pc_13da, label %dec_label_pc_13b0, !insn.addr !79

dec_label_pc_13b0:                                ; preds = %dec_label_pc_1385
  %16 = add i64 %10, %7, !insn.addr !80
  %17 = inttoptr i64 %16 to i32*, !insn.addr !81
  %18 = load i32, i32* %17, align 4, !insn.addr !81
  %19 = icmp eq i32 %18, %8, !insn.addr !82
  %20 = icmp eq i1 %19, false, !insn.addr !83
  %21 = icmp eq i32 %storemerge56.reload, %arg3, !insn.addr !84
  %or.cond = or i1 %21, %20
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !83
  br i1 %or.cond, label %dec_label_pc_13da, label %dec_label_pc_13ee, !insn.addr !83

dec_label_pc_13da:                                ; preds = %dec_label_pc_13b0, %dec_label_pc_1385
  %22 = add i32 %storemerge56.reload, 1, !insn.addr !85
  %23 = sext i32 %22 to i64, !insn.addr !70
  %24 = icmp slt i64 %23, %9, !insn.addr !70
  store i64 %23, i64* %.reg2mem, !insn.addr !70
  store i32 %22, i32* %storemerge56.reg2mem, !insn.addr !70
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !70
  br i1 %24, label %dec_label_pc_1385, label %dec_label_pc_13ee, !insn.addr !70

dec_label_pc_13ee:                                ; preds = %dec_label_pc_13da, %dec_label_pc_13b0, %dec_label_pc_136b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !86

; uselistorder directives
  uselistorder i64 %10, { 1, 0 }
  uselistorder i32 %storemerge56.reload, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge56.reg2mem, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1385, { 1, 0 }
}

define i64 @color_graph(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13f0:
  %rax.0.reg2mem = alloca i64, !insn.addr !87
  %.reg2mem11 = alloca i32, !insn.addr !87
  %storemerge3.reg2mem = alloca i32, !insn.addr !87
  %storemerge6.reg2mem = alloca i32, !insn.addr !87
  %.reg2mem9 = alloca i64, !insn.addr !87
  %.reg2mem = alloca i32, !insn.addr !87
  %0 = load i32, i32* @global_var_4018, align 4, !insn.addr !88
  %1 = zext i32 %0 to i64, !insn.addr !88
  %sext2 = mul i64 %arg1, 4294967296
  %2 = ashr exact i64 %sext2, 32, !insn.addr !89
  %3 = icmp slt i64 %2, %1, !insn.addr !89
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !89
  br i1 %3, label %dec_label_pc_1417, label %dec_label_pc_14b5, !insn.addr !89

dec_label_pc_1417:                                ; preds = %dec_label_pc_13f0
  %4 = load i64, i64* @global_var_4028, align 8, !insn.addr !90
  %5 = ashr exact i64 %sext2, 30, !insn.addr !91
  %6 = add i64 %4, %5, !insn.addr !92
  %7 = trunc i64 %arg2 to i32, !insn.addr !93
  %8 = inttoptr i64 %6 to i32*, !insn.addr !94
  store i32 %7, i32* %8, align 4, !insn.addr !94
  %9 = load i32, i32* @global_var_4018, align 4, !insn.addr !95
  %10 = icmp eq i32 %9, 0, !insn.addr !96
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %10, label %dec_label_pc_14b5, label %dec_label_pc_1439.lr.ph, !insn.addr !96

dec_label_pc_1439.lr.ph:                          ; preds = %dec_label_pc_1417
  %11 = ashr exact i64 %sext2, 29, !insn.addr !97
  %12 = and i64 %arg1, 4294967295
  store i32 %9, i32* %.reg2mem
  store i64 0, i64* %.reg2mem9
  store i32 0, i32* %storemerge6.reg2mem
  br label %dec_label_pc_1439

dec_label_pc_1439:                                ; preds = %dec_label_pc_1439.lr.ph, %dec_label_pc_14a1
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload10 = load i64, i64* %.reg2mem9
  %.reload = load i32, i32* %.reg2mem
  %13 = load i64, i64* @global_var_4020, align 8, !insn.addr !98
  %14 = add i64 %13, %11, !insn.addr !99
  %15 = inttoptr i64 %14 to i64*, !insn.addr !100
  %16 = load i64, i64* %15, align 8, !insn.addr !100
  %17 = mul i64 %.reload10, 4, !insn.addr !101
  %18 = add i64 %16, %17, !insn.addr !102
  %19 = inttoptr i64 %18 to i32*, !insn.addr !103
  %20 = load i32, i32* %19, align 4, !insn.addr !103
  %21 = icmp eq i32 %20, 1, !insn.addr !104
  %22 = icmp eq i1 %21, false, !insn.addr !105
  store i32 1, i32* %storemerge3.reg2mem, !insn.addr !105
  store i32 %.reload, i32* %.reg2mem11, !insn.addr !105
  br i1 %22, label %dec_label_pc_14a1, label %dec_label_pc_1471, !insn.addr !105

dec_label_pc_1471:                                ; preds = %dec_label_pc_1439, %dec_label_pc_1471
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %23 = zext i32 %storemerge3.reload to i64, !insn.addr !106
  %24 = call i64 @is_safe(i64 %12, i64 %23, i32 %storemerge6.reload), !insn.addr !107
  %25 = trunc i64 %24 to i32, !insn.addr !108
  %26 = icmp eq i32 %25, 0, !insn.addr !108
  %27 = add i32 %storemerge3.reload, 1, !insn.addr !109
  store i32 %27, i32* %storemerge3.reg2mem, !insn.addr !110
  br i1 %26, label %dec_label_pc_1471, label %dec_label_pc_1487, !insn.addr !110

dec_label_pc_1487:                                ; preds = %dec_label_pc_1471
  %28 = zext i32 %storemerge6.reload to i64, !insn.addr !111
  %29 = call i64 @color_graph(i64 %28, i64 %23), !insn.addr !112
  %30 = trunc i64 %29 to i32, !insn.addr !113
  %31 = icmp eq i32 %30, 0, !insn.addr !113
  %32 = icmp eq i1 %31, false, !insn.addr !114
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !114
  br i1 %32, label %dec_label_pc_1487.dec_label_pc_14a1_crit_edge, label %dec_label_pc_14b5, !insn.addr !114

dec_label_pc_1487.dec_label_pc_14a1_crit_edge:    ; preds = %dec_label_pc_1487
  %.pre = load i32, i32* @global_var_4018, align 4
  store i32 %.pre, i32* %.reg2mem11
  br label %dec_label_pc_14a1

dec_label_pc_14a1:                                ; preds = %dec_label_pc_1487.dec_label_pc_14a1_crit_edge, %dec_label_pc_1439
  %.reload12 = load i32, i32* %.reg2mem11, !insn.addr !95
  %33 = add i32 %storemerge6.reload, 1, !insn.addr !115
  %34 = zext i32 %.reload12 to i64, !insn.addr !95
  %35 = sext i32 %33 to i64, !insn.addr !96
  %36 = icmp slt i64 %35, %34, !insn.addr !96
  store i32 %.reload12, i32* %.reg2mem, !insn.addr !96
  store i64 %35, i64* %.reg2mem9, !insn.addr !96
  store i32 %33, i32* %storemerge6.reg2mem, !insn.addr !96
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %36, label %dec_label_pc_1439, label %dec_label_pc_14b5, !insn.addr !96

dec_label_pc_14b5:                                ; preds = %dec_label_pc_1487, %dec_label_pc_14a1, %dec_label_pc_1417, %dec_label_pc_13f0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !116

; uselistorder directives
  uselistorder i32 %.reload12, { 1, 0 }
  uselistorder i32 %storemerge3.reload, { 1, 0 }
  uselistorder i32 %storemerge6.reload, { 2, 0, 1 }
  uselistorder i64 %sext2, { 2, 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem9, { 1, 0, 2 }
  uselistorder i32* %storemerge6.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem11, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3, 4 }
  uselistorder i64* @global_var_4020, { 1, 2, 3, 4, 0, 5, 6 }
  uselistorder i64* @global_var_4028, { 2, 3, 1, 4, 0 }
  uselistorder i32* @global_var_4018, { 0, 1, 4, 2, 3 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_14b5, { 1, 0, 2, 3 }
  uselistorder label %dec_label_pc_1471, { 1, 0 }
  uselistorder label %dec_label_pc_1439, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14b7:
  %rax.0.reg2mem = alloca i64, !insn.addr !117
  %stack_var_-24.0.reg2mem = alloca i64, !insn.addr !117
  %indvars.iv.reg2mem = alloca i64, !insn.addr !117
  %storemerge16.reg2mem = alloca i32, !insn.addr !117
  %.reg2mem9 = alloca i64, !insn.addr !117
  %.reg2mem = alloca i64, !insn.addr !117
  %.pre-phi.reg2mem = alloca i64, !insn.addr !117
  %storemerge24.reg2mem = alloca i32, !insn.addr !117
  %stack_var_-36 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !118
  %1 = call i32 @time(i32* null), !insn.addr !119
  call void @srand(i32 %1), !insn.addr !120
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !121
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i64* nonnull %stack_var_-36), !insn.addr !122
  %4 = load i64, i64* %stack_var_-36, align 8, !insn.addr !123
  %5 = and i64 %4, 4294967295, !insn.addr !124
  %6 = call i64 @init_graph(i64 %5), !insn.addr !125
  %7 = load i64, i64* %stack_var_-36, align 8, !insn.addr !126
  %8 = and i64 %7, 4294967295, !insn.addr !126
  %9 = icmp eq i64 %8, 0, !insn.addr !127
  store i64 %7, i64* %.reg2mem9, !insn.addr !127
  store i32 0, i32* %storemerge16.reg2mem, !insn.addr !127
  br i1 %9, label %dec_label_pc_15a6.preheader, label %dec_label_pc_1560.preheader, !insn.addr !127

dec_label_pc_1530:                                ; preds = %dec_label_pc_1530.lr.ph, %dec_label_pc_155c
  %storemerge24.reload = load i32, i32* %storemerge24.reg2mem
  %10 = call i32 @rand(), !insn.addr !128
  %11 = icmp slt i32 %10, 0
  %12 = zext i1 %11 to i32, !insn.addr !129
  %13 = add i32 %10, %12, !insn.addr !130
  %14 = urem i32 %13, 2, !insn.addr !131
  %15 = select i1 %11, i32 2, i32 1, !insn.addr !132
  %16 = icmp eq i32 %14, %15, !insn.addr !132
  %17 = icmp eq i1 %16, false, !insn.addr !133
  br i1 %17, label %dec_label_pc_155c, label %dec_label_pc_154d, !insn.addr !133

dec_label_pc_154d:                                ; preds = %dec_label_pc_1530
  %18 = zext i32 %storemerge24.reload to i64, !insn.addr !134
  %19 = call i64 @add_edge(i64 %28, i64 %18), !insn.addr !135
  br label %dec_label_pc_155c, !insn.addr !135

dec_label_pc_155c:                                ; preds = %dec_label_pc_154d, %dec_label_pc_1530
  %storemerge2 = add i32 %storemerge24.reload, 1
  %20 = load i64, i64* %stack_var_-36, align 8, !insn.addr !136
  %21 = and i64 %20, 4294967295
  %22 = sext i32 %storemerge2 to i64, !insn.addr !137
  %23 = icmp sgt i64 %21, %22, !insn.addr !137
  store i32 %storemerge2, i32* %storemerge24.reg2mem, !insn.addr !137
  store i64 %21, i64* %.pre-phi.reg2mem, !insn.addr !137
  store i64 %20, i64* %.reg2mem, !insn.addr !137
  br i1 %23, label %dec_label_pc_1530, label %dec_label_pc_1568, !insn.addr !137

dec_label_pc_1568:                                ; preds = %dec_label_pc_155c, %dec_label_pc_1560.preheader
  %.reload = load i64, i64* %.reg2mem, !insn.addr !126
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %24 = icmp sgt i64 %.pre-phi.reload, %26, !insn.addr !127
  store i64 %.reload, i64* %.reg2mem9, !insn.addr !127
  store i32 %storemerge23, i32* %storemerge16.reg2mem, !insn.addr !127
  br i1 %24, label %dec_label_pc_1560.preheader, label %dec_label_pc_15a6.preheader, !insn.addr !127

dec_label_pc_1560.preheader:                      ; preds = %dec_label_pc_14b7, %dec_label_pc_1568
  %storemerge16.reload = load i32, i32* %storemerge16.reg2mem
  %.reload10 = load i64, i64* %.reg2mem9
  %storemerge23 = add i32 %storemerge16.reload, 1
  %25 = and i64 %.reload10, 4294967295, !insn.addr !136
  %26 = sext i32 %storemerge23 to i64
  %27 = icmp sgt i64 %25, %26, !insn.addr !137
  store i64 %25, i64* %.pre-phi.reg2mem, !insn.addr !137
  store i64 %.reload10, i64* %.reg2mem, !insn.addr !137
  br i1 %27, label %dec_label_pc_1530.lr.ph, label %dec_label_pc_1568, !insn.addr !137

dec_label_pc_1530.lr.ph:                          ; preds = %dec_label_pc_1560.preheader
  %28 = zext i32 %storemerge16.reload to i64
  store i32 %storemerge23, i32* %storemerge24.reg2mem
  br label %dec_label_pc_1530

dec_label_pc_15a6.preheader:                      ; preds = %dec_label_pc_1568, %dec_label_pc_14b7
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_15a6

dec_label_pc_1584:                                ; preds = %dec_label_pc_15a6
  %29 = call i64 @color_graph(i64 0, i64 %indvars.iv.reload), !insn.addr !138
  %30 = trunc i64 %29 to i32, !insn.addr !139
  %31 = icmp eq i32 %30, 0, !insn.addr !139
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !140
  br i1 %31, label %dec_label_pc_15a6, label %dec_label_pc_1597, !insn.addr !140

dec_label_pc_1597:                                ; preds = %dec_label_pc_1584
  %phitmp = and i64 %indvars.iv.next, 4294967295
  store i64 %phitmp, i64* %stack_var_-24.0.reg2mem, !insn.addr !141
  br label %dec_label_pc_15ac, !insn.addr !141

dec_label_pc_15a6:                                ; preds = %dec_label_pc_15a6.preheader, %dec_label_pc_1584
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %32 = icmp ult i64 %indvars.iv.reload, 10, !insn.addr !142
  store i64 0, i64* %stack_var_-24.0.reg2mem, !insn.addr !142
  br i1 %32, label %dec_label_pc_1584, label %dec_label_pc_15ac, !insn.addr !142

dec_label_pc_15ac:                                ; preds = %dec_label_pc_15a6, %dec_label_pc_1597
  %stack_var_-24.0.reload = load i64, i64* %stack_var_-24.0.reg2mem
  %33 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_202a, i64 0, i64 0), i64 %stack_var_-24.0.reload), !insn.addr !143
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !144
  %35 = icmp eq i64 %0, %34, !insn.addr !144
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !145
  br i1 %35, label %dec_label_pc_15de, label %dec_label_pc_15d9, !insn.addr !145

dec_label_pc_15d9:                                ; preds = %dec_label_pc_15ac
  call void @__stack_chk_fail(), !insn.addr !146
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !146
  br label %dec_label_pc_15de, !insn.addr !146

dec_label_pc_15de:                                ; preds = %dec_label_pc_15d9, %dec_label_pc_15ac
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !147

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 1, 2, 0 }
  uselistorder i64 %indvars.iv.next, { 1, 0 }
  uselistorder i64 %26, { 1, 0 }
  uselistorder i32 %storemerge23, { 1, 2, 0 }
  uselistorder i64 %.reload10, { 1, 0 }
  uselistorder i32 %storemerge16.reload, { 1, 0 }
  uselistorder i32 %storemerge24.reload, { 1, 0 }
  uselistorder i64* %stack_var_-36, { 2, 0, 3, 1 }
  uselistorder i32* %storemerge24.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.pre-phi.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem9, { 0, 2, 1 }
  uselistorder i32* %storemerge16.reg2mem, { 0, 2, 1 }
  uselistorder i64 1, { 8, 0, 1, 2, 3, 4, 11, 5, 6, 7, 9, 10 }
  uselistorder i64 (i64, i64)* @color_graph, { 1, 0 }
  uselistorder i32 0, { 8, 3, 0, 9, 10, 1, 4, 2, 5, 11, 6, 7 }
  uselistorder i64 4294967295, { 0, 3, 5, 2, 6, 4, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 13, 14, 1, 19, 2, 12, 15, 16, 17, 18, 3, 4, 5, 6, 8, 7, 9, 23, 11, 10, 24, 20, 21, 22 }
  uselistorder label %dec_label_pc_15a6, { 1, 0 }
  uselistorder label %dec_label_pc_1560.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1568, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !148

; uselistorder directives
  uselistorder i32 1, { 1, 27, 28, 26, 31, 9, 8, 7, 6, 5, 4, 3, 2, 33, 34, 12, 29, 16, 15, 14, 13, 11, 10, 35, 30, 19, 18, 17, 36, 37, 24, 23, 22, 21, 20, 0, 32, 25 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4636}
!31 = !{i64 4654}
!32 = !{i64 4659}
!33 = !{i64 4789}
!34 = !{i64 4803}
!35 = !{i64 4808}
!36 = !{i64 4684}
!37 = !{i64 4697}
!38 = !{i64 4701}
!39 = !{i64 4708}
!40 = !{i64 4713}
!41 = !{i64 4725}
!42 = !{i64 4742}
!43 = !{i64 4745}
!44 = !{i64 4754}
!45 = !{i64 4758}
!46 = !{i64 4761}
!47 = !{i64 4777}
!48 = !{i64 4844}
!49 = !{i64 4860}
!50 = !{i64 4837}
!51 = !{i64 4841}
!52 = !{i64 4869}
!53 = !{i64 4884}
!54 = !{i64 4897}
!55 = !{i64 4901}
!56 = !{i64 4904}
!57 = !{i64 4913}
!58 = !{i64 4917}
!59 = !{i64 4920}
!60 = !{i64 4926}
!61 = !{i64 4939}
!62 = !{i64 4943}
!63 = !{i64 4946}
!64 = !{i64 4955}
!65 = !{i64 4959}
!66 = !{i64 4962}
!67 = !{i64 4970}
!68 = !{i64 4971}
!69 = !{i64 5086}
!70 = !{i64 5095}
!71 = !{i64 4997}
!72 = !{i64 5010}
!73 = !{i64 5014}
!74 = !{i64 5017}
!75 = !{i64 5026}
!76 = !{i64 5030}
!77 = !{i64 5033}
!78 = !{i64 5035}
!79 = !{i64 5038}
!80 = !{i64 5057}
!81 = !{i64 5060}
!82 = !{i64 5062}
!83 = !{i64 5065}
!84 = !{i64 5070}
!85 = !{i64 5082}
!86 = !{i64 5103}
!87 = !{i64 5104}
!88 = !{i64 5122}
!89 = !{i64 5131}
!90 = !{i64 5143}
!91 = !{i64 5156}
!92 = !{i64 5160}
!93 = !{i64 5163}
!94 = !{i64 5166}
!95 = !{i64 5285}
!96 = !{i64 5294}
!97 = !{i64 5190}
!98 = !{i64 5177}
!99 = !{i64 5194}
!100 = !{i64 5197}
!101 = !{i64 5206}
!102 = !{i64 5210}
!103 = !{i64 5213}
!104 = !{i64 5215}
!105 = !{i64 5218}
!106 = !{i64 5242}
!107 = !{i64 5246}
!108 = !{i64 5251}
!109 = !{i64 5229}
!110 = !{i64 5253}
!111 = !{i64 5263}
!112 = !{i64 5265}
!113 = !{i64 5270}
!114 = !{i64 5272}
!115 = !{i64 5281}
!116 = !{i64 5302}
!117 = !{i64 5303}
!118 = !{i64 5315}
!119 = !{i64 5335}
!120 = !{i64 5342}
!121 = !{i64 5362}
!122 = !{i64 5389}
!123 = !{i64 5394}
!124 = !{i64 5397}
!125 = !{i64 5399}
!126 = !{i64 5484}
!127 = !{i64 5490}
!128 = !{i64 5424}
!129 = !{i64 5436}
!130 = !{i64 5439}
!131 = !{i64 5441}
!132 = !{i64 5448}
!133 = !{i64 5451}
!134 = !{i64 5459}
!135 = !{i64 5463}
!136 = !{i64 5472}
!137 = !{i64 5478}
!138 = !{i64 5518}
!139 = !{i64 5523}
!140 = !{i64 5525}
!141 = !{i64 5536}
!142 = !{i64 5546}
!143 = !{i64 5568}
!144 = !{i64 5582}
!145 = !{i64 5591}
!146 = !{i64 5593}
!147 = !{i64 5599}
!148 = !{i64 5612}
