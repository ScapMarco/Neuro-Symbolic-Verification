source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [19 x i8] c"No solution found.\00"
@global_var_2017 = constant [16 x i8] c"Solution found.\00"
@global_var_2027 = constant [28 x i8] c"Enter the number of nodes: \00"
@global_var_2043 = constant [3 x i8] c"%d\00"
@global_var_2046 = constant [28 x i8] c"Enter the number of edges: \00"
@global_var_2062 = constant [26 x i8] c"Enter the edge (%d, %d): \00"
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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10c0(i32 %size) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4770, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @graph_coloring(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11c9:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !27
  %stack_var_-12.26.reg2mem = alloca i32, !insn.addr !27
  %indvars.iv10.reg2mem = alloca i64, !insn.addr !27
  %stack_var_-12.0.reg2mem = alloca i32, !insn.addr !27
  %stack_var_-12.14.reg2mem = alloca i32, !insn.addr !27
  %indvars.iv.reg2mem = alloca i64, !insn.addr !27
  %0 = trunc i64 %arg2 to i32, !insn.addr !28
  %1 = icmp sgt i32 %0, 0, !insn.addr !29
  br i1 %1, label %dec_label_pc_11f9.lr.ph.preheader, label %dec_label_pc_1290, !insn.addr !29

dec_label_pc_11f9.lr.ph.preheader:                ; preds = %dec_label_pc_11c9
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv10.reg2mem
  store i32 0, i32* %stack_var_-12.26.reg2mem
  br label %dec_label_pc_11f9.lr.ph

dec_label_pc_11f9:                                ; preds = %dec_label_pc_125d, %dec_label_pc_11f9.lr.ph
  %stack_var_-12.14.reload = load i32, i32* %stack_var_-12.14.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = mul i64 %indvars.iv.reload, 4, !insn.addr !30
  %3 = add i64 %2, %17, !insn.addr !31
  %4 = inttoptr i64 %3 to i32*, !insn.addr !32
  %5 = load i32, i32* %4, align 4, !insn.addr !32
  %6 = icmp eq i32 %5, 0, !insn.addr !33
  store i32 %stack_var_-12.14.reload, i32* %stack_var_-12.0.reg2mem, !insn.addr !34
  br i1 %6, label %dec_label_pc_125d, label %dec_label_pc_1223, !insn.addr !34

dec_label_pc_1223:                                ; preds = %dec_label_pc_11f9
  %7 = load i64, i64* %19, align 8, !insn.addr !35
  %8 = mul i64 %indvars.iv.reload, 8, !insn.addr !36
  %9 = add i64 %8, %arg3, !insn.addr !37
  %10 = inttoptr i64 %9 to i64*, !insn.addr !38
  %11 = load i64, i64* %10, align 8, !insn.addr !38
  %12 = icmp eq i64 %7, %11, !insn.addr !39
  %13 = icmp eq i1 %12, false, !insn.addr !40
  %spec.select = select i1 %13, i32 %stack_var_-12.14.reload, i32 1
  store i32 %spec.select, i32* %stack_var_-12.0.reg2mem
  br label %dec_label_pc_125d

dec_label_pc_125d:                                ; preds = %dec_label_pc_1223, %dec_label_pc_11f9
  %stack_var_-12.0.reload = load i32, i32* %stack_var_-12.0.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  store i32 %stack_var_-12.0.reload, i32* %stack_var_-12.14.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_1269, label %dec_label_pc_11f9, !insn.addr !41

dec_label_pc_1269:                                ; preds = %dec_label_pc_125d
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next11, %wide.trip.count
  store i64 %indvars.iv.next11, i64* %indvars.iv10.reg2mem, !insn.addr !29
  store i32 %stack_var_-12.0.reload, i32* %stack_var_-12.26.reg2mem, !insn.addr !29
  br i1 %exitcond13, label %dec_label_pc_1279, label %dec_label_pc_11f9.lr.ph, !insn.addr !29

dec_label_pc_11f9.lr.ph:                          ; preds = %dec_label_pc_11f9.lr.ph.preheader, %dec_label_pc_1269
  %stack_var_-12.26.reload = load i32, i32* %stack_var_-12.26.reg2mem
  %indvars.iv10.reload = load i64, i64* %indvars.iv10.reg2mem
  %14 = mul i64 %indvars.iv10.reload, 8, !insn.addr !42
  %15 = add i64 %14, %arg1, !insn.addr !43
  %16 = inttoptr i64 %15 to i64*, !insn.addr !44
  %17 = load i64, i64* %16, align 8, !insn.addr !44
  %18 = add i64 %14, %arg3
  %19 = inttoptr i64 %18 to i64*
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 %stack_var_-12.26.reload, i32* %stack_var_-12.14.reg2mem
  br label %dec_label_pc_11f9

dec_label_pc_1279:                                ; preds = %dec_label_pc_1269
  %20 = icmp eq i32 %stack_var_-12.0.reload, 0, !insn.addr !45
  br i1 %20, label %dec_label_pc_1290, label %dec_label_pc_127f, !insn.addr !46

dec_label_pc_127f:                                ; preds = %dec_label_pc_1279
  %21 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !47
  store i32 %21, i32* %storemerge.in.reg2mem, !insn.addr !48
  br label %dec_label_pc_129f, !insn.addr !48

dec_label_pc_1290:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_1279
  %22 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2017, i64 0, i64 0)), !insn.addr !49
  store i32 %22, i32* %storemerge.in.reg2mem, !insn.addr !49
  br label %dec_label_pc_129f, !insn.addr !49

dec_label_pc_129f:                                ; preds = %dec_label_pc_1290, %dec_label_pc_127f
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !50

; uselistorder directives
  uselistorder i64 %14, { 1, 0 }
  uselistorder i64 %indvars.iv10.reload, { 1, 0 }
  uselistorder i32 %stack_var_-12.0.reload, { 1, 0, 2 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i32 %stack_var_-12.14.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-12.14.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv10.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-12.26.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 %arg3, { 1, 0 }
  uselistorder label %dec_label_pc_1290, { 1, 0 }
  uselistorder label %dec_label_pc_11f9.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_11f9, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a2:
  %rax.0.reg2mem = alloca i64, !insn.addr !51
  %.reg2mem20 = alloca i64, !insn.addr !51
  %.reg2mem18 = alloca i64, !insn.addr !51
  %.reg2mem16 = alloca i32, !insn.addr !51
  %storemerge59.reg2mem = alloca i32, !insn.addr !51
  %.reg2mem = alloca i64, !insn.addr !51
  %stack_var_-52 = alloca i64, align 8
  %stack_var_-56 = alloca i32, align 4
  %stack_var_-60 = alloca i64, align 8
  %stack_var_-64 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2027, i64 0, i64 0)), !insn.addr !53
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2043, i64 0, i64 0), i64* nonnull %stack_var_-64), !insn.addr !54
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2046, i64 0, i64 0)), !insn.addr !55
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2043, i64 0, i64 0), i64* nonnull %stack_var_-60), !insn.addr !56
  %5 = load i64, i64* %stack_var_-64, align 8, !insn.addr !57
  %.tr = trunc i64 %5 to i32
  %6 = mul i32 %.tr, 8, !insn.addr !58
  %7 = call i64* @malloc(i32 %6), !insn.addr !58
  %8 = ptrtoint i64* %7 to i64, !insn.addr !58
  %9 = load i64, i64* %stack_var_-64, align 8, !insn.addr !59
  %.tr6 = trunc i64 %9 to i32
  %10 = mul i32 %.tr6, 4, !insn.addr !60
  %11 = call i64* @malloc(i32 %10), !insn.addr !60
  %12 = ptrtoint i64* %11 to i64, !insn.addr !60
  store i32 0, i32* %stack_var_-56, align 4
  %13 = load i64, i64* %stack_var_-64, align 8, !insn.addr !61
  %14 = and i64 %13, 4294967295
  %15 = icmp eq i64 %14, 0, !insn.addr !62
  store i64 %13, i64* %.reg2mem, !insn.addr !62
  store i32 0, i32* %storemerge59.reg2mem, !insn.addr !62
  br i1 %15, label %dec_label_pc_13b9.preheader.thread, label %dec_label_pc_134f, !insn.addr !62

dec_label_pc_13b9.preheader.thread:               ; preds = %dec_label_pc_12a2
  store i32 0, i32* %stack_var_-56, align 4
  store i64 %13, i64* %.reg2mem18
  br label %dec_label_pc_141e.preheader

dec_label_pc_134f:                                ; preds = %dec_label_pc_12a2, %dec_label_pc_134f
  %storemerge59.reload = load i32, i32* %storemerge59.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %16 = sext i32 %storemerge59.reload to i64, !insn.addr !63
  %17 = mul i64 %16, 8, !insn.addr !64
  %18 = add i64 %17, %8, !insn.addr !65
  %.tr7 = trunc i64 %.reload to i32
  %19 = mul i32 %.tr7, 4, !insn.addr !66
  %20 = call i64* @malloc(i32 %19), !insn.addr !66
  %21 = ptrtoint i64* %20 to i64, !insn.addr !66
  %22 = inttoptr i64 %18 to i64*, !insn.addr !67
  store i64 %21, i64* %22, align 8, !insn.addr !67
  %23 = load i32, i32* %stack_var_-56, align 4, !insn.addr !68
  %24 = add i32 %23, 1, !insn.addr !69
  store i32 %24, i32* %stack_var_-56, align 4
  %25 = zext i32 %24 to i64, !insn.addr !70
  %26 = load i64, i64* %stack_var_-64, align 8, !insn.addr !61
  %27 = and i64 %26, 4294967295
  %28 = icmp ugt i64 %27, %25, !insn.addr !62
  store i64 %26, i64* %.reg2mem, !insn.addr !62
  store i32 %24, i32* %storemerge59.reg2mem, !insn.addr !62
  br i1 %28, label %dec_label_pc_134f, label %dec_label_pc_13b9.preheader, !insn.addr !62

dec_label_pc_13b9.preheader:                      ; preds = %dec_label_pc_134f
  store i32 0, i32* %stack_var_-56, align 4
  %29 = icmp eq i64 %27, 0, !insn.addr !71
  store i32 0, i32* %.reg2mem16, !insn.addr !71
  store i64 %26, i64* %.reg2mem18, !insn.addr !71
  br i1 %29, label %dec_label_pc_141e.preheader, label %dec_label_pc_1395, !insn.addr !71

dec_label_pc_1395:                                ; preds = %dec_label_pc_13b9.preheader, %dec_label_pc_1395
  %.reload17 = load i32, i32* %.reg2mem16
  %30 = sext i32 %.reload17 to i64, !insn.addr !72
  %31 = mul i64 %30, 8, !insn.addr !73
  %32 = add i64 %31, %12, !insn.addr !74
  %33 = inttoptr i64 %32 to i64*, !insn.addr !75
  store i64 0, i64* %33, align 8, !insn.addr !75
  %34 = add i32 %.reload17, 1, !insn.addr !76
  %35 = zext i32 %34 to i64, !insn.addr !77
  %36 = load i64, i64* %stack_var_-64, align 8, !insn.addr !78
  %37 = and i64 %36, 4294967295, !insn.addr !78
  %38 = icmp ugt i64 %37, %35, !insn.addr !71
  store i32 %34, i32* %.reg2mem16, !insn.addr !71
  br i1 %38, label %dec_label_pc_1395, label %dec_label_pc_13b9.dec_label_pc_141e.preheader_crit_edge, !insn.addr !71

dec_label_pc_13b9.dec_label_pc_141e.preheader_crit_edge: ; preds = %dec_label_pc_1395
  store i32 %34, i32* %stack_var_-56, align 4
  store i64 %36, i64* %.reg2mem18
  br label %dec_label_pc_141e.preheader

dec_label_pc_141e.preheader:                      ; preds = %dec_label_pc_13b9.preheader.thread, %dec_label_pc_13b9.preheader, %dec_label_pc_13b9.dec_label_pc_141e.preheader_crit_edge
  %.reload19 = load i64, i64* %.reg2mem18
  store i32 0, i32* %stack_var_-56, align 4
  %39 = load i64, i64* %stack_var_-60, align 8, !insn.addr !79
  %40 = and i64 %39, 4294967295, !insn.addr !79
  %41 = icmp eq i64 %40, 0, !insn.addr !80
  store i64 %.reload19, i64* %.reg2mem20, !insn.addr !80
  br i1 %41, label %dec_label_pc_1428, label %dec_label_pc_13cc, !insn.addr !80

dec_label_pc_13cc:                                ; preds = %dec_label_pc_141e.preheader, %dec_label_pc_13cc
  %42 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2062, i64 0, i64 0), i32* nonnull %stack_var_-56, i64* nonnull %stack_var_-52), !insn.addr !81
  %43 = load i32, i32* %stack_var_-56, align 4, !insn.addr !82
  %44 = sext i32 %43 to i64, !insn.addr !83
  %45 = mul i64 %44, 8, !insn.addr !84
  %46 = add i64 %45, %8, !insn.addr !85
  %47 = inttoptr i64 %46 to i64*, !insn.addr !86
  %48 = load i64, i64* %47, align 8, !insn.addr !86
  %49 = load i64, i64* %stack_var_-52, align 8, !insn.addr !87
  %sext2 = mul i64 %49, 4294967296
  %50 = ashr exact i64 %sext2, 30, !insn.addr !88
  %51 = add i64 %50, %48, !insn.addr !89
  %52 = inttoptr i64 %51 to i32*, !insn.addr !90
  store i32 1, i32* %52, align 4, !insn.addr !90
  %53 = load i32, i32* %stack_var_-56, align 4, !insn.addr !91
  %54 = add i32 %53, 1, !insn.addr !92
  store i32 %54, i32* %stack_var_-56, align 4
  %55 = zext i32 %54 to i64, !insn.addr !93
  %56 = load i64, i64* %stack_var_-60, align 8, !insn.addr !79
  %57 = and i64 %56, 4294967295, !insn.addr !79
  %58 = icmp ugt i64 %57, %55, !insn.addr !80
  br i1 %58, label %dec_label_pc_13cc, label %dec_label_pc_141e.dec_label_pc_1428_crit_edge, !insn.addr !80

dec_label_pc_141e.dec_label_pc_1428_crit_edge:    ; preds = %dec_label_pc_13cc
  %.pre = load i64, i64* %stack_var_-64, align 8
  store i64 %.pre, i64* %.reg2mem20
  br label %dec_label_pc_1428

dec_label_pc_1428:                                ; preds = %dec_label_pc_141e.preheader, %dec_label_pc_141e.dec_label_pc_1428_crit_edge
  %.reload21 = load i64, i64* %.reg2mem20, !insn.addr !94
  %59 = and i64 %.reload21, 4294967295, !insn.addr !95
  %60 = call i64 @graph_coloring(i64 %8, i64 %59, i64 %12), !insn.addr !96
  %61 = call i64 @__readfsqword(i64 40), !insn.addr !97
  %62 = icmp eq i64 %0, %61, !insn.addr !97
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !98
  br i1 %62, label %dec_label_pc_1456, label %dec_label_pc_1451, !insn.addr !98

dec_label_pc_1451:                                ; preds = %dec_label_pc_1428
  call void @__stack_chk_fail(), !insn.addr !99
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1456, !insn.addr !99

dec_label_pc_1456:                                ; preds = %dec_label_pc_1451, %dec_label_pc_1428
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !100

; uselistorder directives
  uselistorder i32 %54, { 1, 0 }
  uselistorder i32 %34, { 1, 0, 2 }
  uselistorder i32 %24, { 0, 2, 1 }
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64 %8, { 2, 0, 1 }
  uselistorder i64* %stack_var_-64, { 0, 3, 4, 1, 5, 6, 2 }
  uselistorder i64* %stack_var_-60, { 2, 0, 1 }
  uselistorder i32* %stack_var_-56, { 6, 8, 9, 7, 4, 1, 3, 5, 10, 0, 2 }
  uselistorder i64* %stack_var_-52, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge59.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem16, { 2, 0, 1 }
  uselistorder i64* %.reg2mem18, { 0, 2, 3, 1 }
  uselistorder i64 4294967295, { 3, 4, 2, 5, 6, 1, 0 }
  uselistorder i32 0, { 7, 0, 6, 3, 1, 5, 9, 8, 2, 4 }
  uselistorder i64* (i32)* @malloc, { 1, 2, 0, 3 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 8, 9, 5, 21, 6, 7, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 2, 1, 22, 4, 3, 23, 20 }
  uselistorder label %dec_label_pc_1428, { 1, 0 }
  uselistorder label %dec_label_pc_13cc, { 1, 0 }
  uselistorder label %dec_label_pc_141e.preheader, { 2, 1, 0 }
  uselistorder label %dec_label_pc_1395, { 1, 0 }
  uselistorder label %dec_label_pc_134f, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_145c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !101

; uselistorder directives
  uselistorder i32 1, { 1, 21, 22, 23, 24, 19, 18, 17, 16, 7, 6, 5, 4, 3, 2, 15, 13, 12, 11, 10, 9, 8, 0, 20, 14 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4553}
!28 = !{i64 4720}
!29 = !{i64 4723}
!30 = !{i64 4630}
!31 = !{i64 4634}
!32 = !{i64 4637}
!33 = !{i64 4639}
!34 = !{i64 4641}
!35 = !{i64 4663}
!36 = !{i64 4671}
!37 = !{i64 4683}
!38 = !{i64 4686}
!39 = !{i64 4689}
!40 = !{i64 4692}
!41 = !{i64 4711}
!42 = !{i64 4606}
!43 = !{i64 4618}
!44 = !{i64 4621}
!45 = !{i64 4729}
!46 = !{i64 4733}
!47 = !{i64 4745}
!48 = !{i64 4750}
!49 = !{i64 4762}
!50 = !{i64 4769}
!51 = !{i64 4770}
!52 = !{i64 4783}
!53 = !{i64 4813}
!54 = !{i64 4840}
!55 = !{i64 4860}
!56 = !{i64 4887}
!57 = !{i64 4892}
!58 = !{i64 4904}
!59 = !{i64 4913}
!60 = !{i64 4925}
!61 = !{i64 4997}
!62 = !{i64 5002}
!63 = !{i64 4955}
!64 = !{i64 4958}
!65 = !{i64 4970}
!66 = !{i64 4977}
!67 = !{i64 4982}
!68 = !{i64 4985}
!69 = !{i64 4988}
!70 = !{i64 4994}
!71 = !{i64 5057}
!72 = !{i64 5016}
!73 = !{i64 5018}
!74 = !{i64 5030}
!75 = !{i64 5033}
!76 = !{i64 5043}
!77 = !{i64 5049}
!78 = !{i64 5052}
!79 = !{i64 5153}
!80 = !{i64 5158}
!81 = !{i64 5094}
!82 = !{i64 5099}
!83 = !{i64 5102}
!84 = !{i64 5104}
!85 = !{i64 5116}
!86 = !{i64 5119}
!87 = !{i64 5122}
!88 = !{i64 5128}
!89 = !{i64 5132}
!90 = !{i64 5135}
!91 = !{i64 5141}
!92 = !{i64 5144}
!93 = !{i64 5150}
!94 = !{i64 5160}
!95 = !{i64 5171}
!96 = !{i64 5176}
!97 = !{i64 5190}
!98 = !{i64 5199}
!99 = !{i64 5201}
!100 = !{i64 5211}
!101 = !{i64 5224}
