source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d \00"
@global_var_2008 = constant [21 x i8] c"Number of steps: %d\0A\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i32 %c) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10e0(i32 %seed) local_unnamed_addr {
dec_label_pc_10e0:
  call void @srand(i32 %seed), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_10f0(i32* %timer) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @time(i32* %timer), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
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
  %3 = call i32 @__libc_start_main(i64 5668, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @initialize_board(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !29
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !29
  %.reg2mem = alloca i64, !insn.addr !29
  %0 = call i64* @malloc(i32 16), !insn.addr !30
  %arg1.tr = trunc i64 %arg1 to i32
  %1 = mul i32 %arg1.tr, 8, !insn.addr !31
  %2 = call i64* @malloc(i32 %1), !insn.addr !31
  %3 = ptrtoint i64* %2 to i64, !insn.addr !31
  store i64 %3, i64* %0, align 8, !insn.addr !32
  %4 = icmp sgt i32 %arg1.tr, 0, !insn.addr !33
  br i1 %4, label %dec_label_pc_124b.lr.ph, label %dec_label_pc_12bf, !insn.addr !33

dec_label_pc_124b.lr.ph:                          ; preds = %dec_label_pc_1209
  %5 = mul i32 %arg1.tr, 4, !insn.addr !34
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 %3, i64* %.reg2mem
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_127d.lr.ph

dec_label_pc_127d.lr.ph:                          ; preds = %dec_label_pc_124b.lr.ph, %dec_label_pc_12b3.dec_label_pc_124b_crit_edge
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !35
  %6 = mul i64 %indvars.iv8.reload, 8, !insn.addr !36
  %7 = add i64 %6, %.reload, !insn.addr !37
  %8 = call i64* @malloc(i32 %5), !insn.addr !34
  %9 = ptrtoint i64* %8 to i64, !insn.addr !34
  %10 = inttoptr i64 %7 to i64*, !insn.addr !38
  store i64 %9, i64* %10, align 8, !insn.addr !38
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_127d

dec_label_pc_127d:                                ; preds = %dec_label_pc_127d, %dec_label_pc_127d.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %11 = load i64, i64* %0, align 8, !insn.addr !39
  %12 = add i64 %11, %6, !insn.addr !40
  %13 = inttoptr i64 %12 to i64*, !insn.addr !41
  %14 = load i64, i64* %13, align 8, !insn.addr !41
  %15 = mul i64 %indvars.iv.reload, 4, !insn.addr !42
  %16 = add i64 %14, %15, !insn.addr !43
  %17 = inttoptr i64 %16 to i32*, !insn.addr !44
  store i32 0, i32* %17, align 4, !insn.addr !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !45
  br i1 %exitcond, label %dec_label_pc_12b3, label %dec_label_pc_127d, !insn.addr !45

dec_label_pc_12b3:                                ; preds = %dec_label_pc_127d
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next9, %wide.trip.count
  br i1 %exitcond11, label %dec_label_pc_12bf, label %dec_label_pc_12b3.dec_label_pc_124b_crit_edge, !insn.addr !33

dec_label_pc_12b3.dec_label_pc_124b_crit_edge:    ; preds = %dec_label_pc_12b3
  %.pre = load i64, i64* %0, align 8
  store i64 %.pre, i64* %.reg2mem
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_127d.lr.ph

dec_label_pc_12bf:                                ; preds = %dec_label_pc_12b3, %dec_label_pc_1209
  %18 = ptrtoint i64* %0 to i64, !insn.addr !30
  %19 = add i64 %18, 8, !insn.addr !46
  %20 = inttoptr i64 %19 to i32*, !insn.addr !46
  store i32 0, i32* %20, align 4, !insn.addr !46
  ret i64 %18, !insn.addr !47

; uselistorder directives
  uselistorder i64 %6, { 1, 0 }
  uselistorder i32 %arg1.tr, { 0, 2, 1 }
  uselistorder i64* %0, { 3, 0, 1, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv8.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_127d.lr.ph, { 1, 0 }
}

define i64 @print_board(i64 %arg1) local_unnamed_addr {
dec_label_pc_12d4:
  %rdi.14.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !48
  %rdi.02.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv.reg2mem = alloca i64, !insn.addr !48
  store i64 0, i64* %indvars.iv6.reg2mem
  store i64 %arg1, i64* %rdi.14.reg2mem
  br label %dec_label_pc_1336.preheader

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12f6, %dec_label_pc_1336.preheader
  %rdi.02.reload = load i64, i64* %rdi.02.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = add i64 %rdi.02.reload, %10, !insn.addr !49
  %1 = inttoptr i64 %0 to i64*, !insn.addr !50
  %2 = load i64, i64* %1, align 8, !insn.addr !50
  %3 = mul i64 %indvars.iv.reload, 4, !insn.addr !51
  %4 = add i64 %2, %3, !insn.addr !52
  %5 = inttoptr i64 %4 to i32*, !insn.addr !53
  %6 = load i32, i32* %5, align 4, !insn.addr !53
  %7 = zext i32 %6 to i64, !insn.addr !54
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %7), !insn.addr !55
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !56
  store i64 ptrtoint ([4 x i8]* @global_var_2004 to i64), i64* %rdi.02.reg2mem, !insn.addr !56
  br i1 %exitcond, label %dec_label_pc_133c, label %dec_label_pc_12f6, !insn.addr !56

dec_label_pc_133c:                                ; preds = %dec_label_pc_12f6
  %9 = call i32 @putchar(i32 10), !insn.addr !57
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 100
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !58
  store i64 10, i64* %rdi.14.reg2mem, !insn.addr !58
  br i1 %exitcond8, label %dec_label_pc_1350, label %dec_label_pc_1336.preheader, !insn.addr !58

dec_label_pc_1336.preheader:                      ; preds = %dec_label_pc_133c, %dec_label_pc_12d4
  %rdi.14.reload = load i64, i64* %rdi.14.reg2mem
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %10 = mul i64 %indvars.iv6.reload, 8, !insn.addr !59
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %rdi.14.reload, i64* %rdi.02.reg2mem
  br label %dec_label_pc_12f6

dec_label_pc_1350:                                ; preds = %dec_label_pc_133c
  %11 = call i32 @putchar(i32 10), !insn.addr !60
  %12 = sext i32 %11 to i64, !insn.addr !60
  ret i64 %12, !insn.addr !61

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %rdi.02.reg2mem, { 2, 1, 0 }
  uselistorder i32 10, { 1, 0 }
  uselistorder [4 x i8]* @global_var_2004, { 1, 0 }
  uselistorder label %dec_label_pc_12f6, { 1, 0 }
}

define i64 @is_occupied(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_135d:
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 29, !insn.addr !62
  %1 = add i64 %0, %arg1, !insn.addr !63
  %2 = inttoptr i64 %1 to i64*, !insn.addr !64
  %3 = load i64, i64* %2, align 8, !insn.addr !64
  %4 = sext i32 %arg3 to i64, !insn.addr !65
  %5 = mul i64 %4, 4, !insn.addr !66
  %6 = add i64 %3, %5, !insn.addr !67
  %7 = inttoptr i64 %6 to i32*, !insn.addr !68
  %8 = load i32, i32* %7, align 4, !insn.addr !68
  %9 = icmp eq i32 %8, 1, !insn.addr !69
  %10 = zext i1 %9 to i64, !insn.addr !70
  ret i64 %10, !insn.addr !71
}

define i64 @set_occupied(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_13a0:
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 29, !insn.addr !72
  %1 = add i64 %0, %arg1, !insn.addr !73
  %2 = inttoptr i64 %1 to i64*, !insn.addr !74
  %3 = load i64, i64* %2, align 8, !insn.addr !74
  %4 = sext i32 %arg3 to i64, !insn.addr !75
  %5 = mul i64 %4, 4, !insn.addr !76
  %6 = add i64 %3, %5, !insn.addr !77
  %7 = inttoptr i64 %6 to i32*, !insn.addr !78
  store i32 1, i32* %7, align 4, !insn.addr !78
  %8 = add i64 %arg1, 8, !insn.addr !79
  %9 = inttoptr i64 %8 to i32*, !insn.addr !79
  %10 = load i32, i32* %9, align 4, !insn.addr !79
  %11 = add i32 %10, 1, !insn.addr !80
  store i32 %11, i32* %9, align 4, !insn.addr !81
  ret i64 %arg1, !insn.addr !82

; uselistorder directives
  uselistorder i64 %arg1, { 1, 2, 0 }
}

define i64 @set_empty(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_13f0:
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 29, !insn.addr !83
  %1 = add i64 %0, %arg1, !insn.addr !84
  %2 = inttoptr i64 %1 to i64*, !insn.addr !85
  %3 = load i64, i64* %2, align 8, !insn.addr !85
  %sext1 = mul i64 %arg3, 4294967296
  %4 = ashr exact i64 %sext1, 30, !insn.addr !86
  %5 = add i64 %3, %4, !insn.addr !87
  %6 = inttoptr i64 %5 to i32*, !insn.addr !88
  store i32 0, i32* %6, align 4, !insn.addr !88
  %7 = add i64 %arg1, 8, !insn.addr !89
  %8 = inttoptr i64 %7 to i32*, !insn.addr !89
  %9 = load i32, i32* %8, align 4, !insn.addr !89
  %10 = add i32 %9, -1, !insn.addr !90
  store i32 %10, i32* %8, align 4, !insn.addr !91
  ret i64 %arg1, !insn.addr !92

; uselistorder directives
  uselistorder i64 %arg1, { 1, 2, 0 }
}

define i64 @is_neighbor(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_1440:
  %storemerge.reg2mem = alloca i64, !insn.addr !93
  %0 = add i32 %arg4, %arg2, !insn.addr !94
  %1 = trunc i64 %arg5 to i32, !insn.addr !95
  %2 = add i32 %1, %arg3, !insn.addr !96
  %3 = icmp ult i32 %0, 100
  %4 = icmp ult i32 %2, 100
  %5 = icmp eq i1 %3, %4
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !97
  br i1 %5, label %dec_label_pc_1492, label %dec_label_pc_14a6, !insn.addr !97

dec_label_pc_1492:                                ; preds = %dec_label_pc_1440
  %6 = zext i32 %0 to i64, !insn.addr !98
  %7 = call i64 @is_occupied(i64 %arg1, i64 %6, i32 %2), !insn.addr !99
  store i64 %7, i64* %storemerge.reg2mem, !insn.addr !99
  br label %dec_label_pc_14a6, !insn.addr !99

dec_label_pc_14a6:                                ; preds = %dec_label_pc_1440, %dec_label_pc_1492
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !100

; uselistorder directives
  uselistorder i32 %2, { 1, 0 }
  uselistorder i32 %0, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_14a6, { 1, 0 }
}

define i64 @percolate(i64 %arg1) local_unnamed_addr {
dec_label_pc_14a8:
  %stack_var_-32.0.ph.reg2mem = alloca i32, !insn.addr !101
  %storemerge3.reg2mem = alloca i32, !insn.addr !101
  %0 = call i32 @time(i32* null), !insn.addr !102
  call void @srand(i32 %0), !insn.addr !103
  %1 = add i64 %arg1, 8, !insn.addr !104
  %2 = inttoptr i64 %1 to i32*, !insn.addr !104
  store i32 0, i32* %stack_var_-32.0.ph.reg2mem, !insn.addr !105
  br label %dec_label_pc_15f9.outer, !insn.addr !105

dec_label_pc_14d5:                                ; preds = %dec_label_pc_15f9
  %3 = call i32 @rand(), !insn.addr !106
  %4 = srem i32 %3, 100
  %5 = call i32 @rand(), !insn.addr !107
  %6 = srem i32 %5, 100
  %7 = zext i32 %4 to i64, !insn.addr !108
  %8 = call i64 @is_occupied(i64 %arg1, i64 %7, i32 %6), !insn.addr !109
  %9 = trunc i64 %8 to i32, !insn.addr !110
  %10 = icmp eq i32 %9, 0, !insn.addr !110
  %11 = icmp eq i1 %10, false, !insn.addr !111
  br i1 %11, label %dec_label_pc_15f9, label %dec_label_pc_1547, !insn.addr !111

dec_label_pc_1547:                                ; preds = %dec_label_pc_14d5
  %12 = call i64 @set_occupied(i64 %arg1, i64 %7, i32 %6), !insn.addr !112
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_156b

dec_label_pc_156b:                                ; preds = %dec_label_pc_15e8, %dec_label_pc_1547
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %13 = call i32 @rand(), !insn.addr !113
  %14 = srem i32 %13, 2, !insn.addr !114
  %15 = mul i32 %14, 2, !insn.addr !115
  %16 = add nsw i32 %15, -1, !insn.addr !116
  %17 = call i32 @rand(), !insn.addr !117
  %18 = srem i32 %17, 2, !insn.addr !118
  %19 = mul i32 %18, 2, !insn.addr !119
  %20 = add nsw i32 %19, -1, !insn.addr !120
  %21 = zext i32 %20 to i64, !insn.addr !121
  %22 = call i64 @is_neighbor(i64 %arg1, i32 %4, i32 %6, i32 %16, i64 %21), !insn.addr !122
  %23 = trunc i64 %22 to i32, !insn.addr !123
  %24 = icmp eq i32 %23, 0, !insn.addr !123
  br i1 %24, label %dec_label_pc_15e8, label %dec_label_pc_15ca, !insn.addr !124

dec_label_pc_15ca:                                ; preds = %dec_label_pc_156b
  %25 = add nsw i32 %20, %6, !insn.addr !125
  %26 = add nsw i32 %16, %4, !insn.addr !126
  %27 = zext i32 %26 to i64, !insn.addr !127
  %28 = call i64 @set_occupied(i64 %arg1, i64 %27, i32 %25), !insn.addr !128
  br label %dec_label_pc_15e8, !insn.addr !128

dec_label_pc_15e8:                                ; preds = %dec_label_pc_15ca, %dec_label_pc_156b
  %29 = add nuw nsw i32 %storemerge3.reload, 1, !insn.addr !129
  %exitcond = icmp eq i32 %29, 8
  store i32 %29, i32* %storemerge3.reg2mem, !insn.addr !130
  br i1 %exitcond, label %dec_label_pc_15f9.loopexit, label %dec_label_pc_156b, !insn.addr !130

dec_label_pc_15f9.loopexit:                       ; preds = %dec_label_pc_15e8
  %30 = add i32 %stack_var_-32.0.ph.reload, 1, !insn.addr !131
  store i32 %30, i32* %stack_var_-32.0.ph.reg2mem
  br label %dec_label_pc_15f9.outer

dec_label_pc_15f9.outer:                          ; preds = %dec_label_pc_15f9.loopexit, %dec_label_pc_14a8
  %stack_var_-32.0.ph.reload = load i32, i32* %stack_var_-32.0.ph.reg2mem
  br label %dec_label_pc_15f9

dec_label_pc_15f9:                                ; preds = %dec_label_pc_15f9.outer, %dec_label_pc_14d5
  %31 = load i32, i32* %2, align 4, !insn.addr !104
  %32 = icmp eq i32 %31, 0, !insn.addr !132
  %33 = icmp slt i32 %31, 0, !insn.addr !132
  %34 = icmp eq i1 %33, false, !insn.addr !133
  %35 = icmp eq i1 %32, false, !insn.addr !133
  %36 = icmp eq i1 %34, %35, !insn.addr !133
  br i1 %36, label %dec_label_pc_14d5, label %dec_label_pc_1608, !insn.addr !133

dec_label_pc_1608:                                ; preds = %dec_label_pc_15f9
  %37 = zext i32 %stack_var_-32.0.ph.reload to i64, !insn.addr !134
  %38 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2008, i64 0, i64 0), i64 %37), !insn.addr !135
  %39 = sext i32 %38 to i64, !insn.addr !135
  ret i64 %39, !insn.addr !136

; uselistorder directives
  uselistorder i32 %31, { 1, 0 }
  uselistorder i32 %stack_var_-32.0.ph.reload, { 1, 0 }
  uselistorder i32 %6, { 3, 2, 1, 0 }
  uselistorder i32 %4, { 2, 1, 0 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-32.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder i32 8, { 1, 0 }
  uselistorder i32 2, { 0, 2, 1, 3 }
  uselistorder i64 (i64, i64, i32)* @set_occupied, { 1, 0 }
  uselistorder i1 false, { 2, 0, 1, 3 }
  uselistorder i64 (i64, i64, i32)* @is_occupied, { 1, 0 }
  uselistorder i32 ()* @rand, { 3, 0, 1, 2, 4 }
  uselistorder i32 0, { 5, 6, 3, 1, 4, 0, 7, 9, 8, 2 }
  uselistorder i64 8, { 2, 3, 4, 0, 5, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1624:
  %0 = call i64 @initialize_board(i64 100), !insn.addr !137
  %1 = call i64 @percolate(i64 %0), !insn.addr !138
  %2 = call i64 @print_board(i64 %0), !insn.addr !139
  %3 = inttoptr i64 %0 to i64*, !insn.addr !140
  %4 = load i64, i64* %3, align 8, !insn.addr !140
  %5 = inttoptr i64 %4 to i64*, !insn.addr !141
  call void @free(i64* %5), !insn.addr !141
  call void @free(i64* %3), !insn.addr !142
  ret i64 0, !insn.addr !143

; uselistorder directives
  uselistorder i64 0, { 6, 8, 9, 0, 2, 10, 11, 1, 3, 4, 13, 7, 5, 14, 12 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 100, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1678:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !144

; uselistorder directives
  uselistorder i32 1, { 1, 17, 16, 3, 2, 4, 13, 18, 14, 8, 7, 6, 5, 11, 10, 9, 0, 15, 12 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!30 = !{i64 4638}
!31 = !{i64 4659}
!32 = !{i64 4671}
!33 = !{i64 4797}
!34 = !{i64 4716}
!35 = !{i64 4696}
!36 = !{i64 4705}
!37 = !{i64 4709}
!38 = !{i64 4721}
!39 = !{i64 4737}
!40 = !{i64 4750}
!41 = !{i64 4753}
!42 = !{i64 4762}
!43 = !{i64 4766}
!44 = !{i64 4769}
!45 = !{i64 4785}
!46 = !{i64 4803}
!47 = !{i64 4819}
!48 = !{i64 4820}
!49 = !{i64 4871}
!50 = !{i64 4874}
!51 = !{i64 4883}
!52 = !{i64 4887}
!53 = !{i64 4890}
!54 = !{i64 4892}
!55 = !{i64 4909}
!56 = !{i64 4922}
!57 = !{i64 4929}
!58 = !{i64 4942}
!59 = !{i64 4867}
!60 = !{i64 4949}
!61 = !{i64 4956}
!62 = !{i64 4988}
!63 = !{i64 4992}
!64 = !{i64 4995}
!65 = !{i64 5001}
!66 = !{i64 5004}
!67 = !{i64 5008}
!68 = !{i64 5011}
!69 = !{i64 5013}
!70 = !{i64 5019}
!71 = !{i64 5023}
!72 = !{i64 5055}
!73 = !{i64 5059}
!74 = !{i64 5062}
!75 = !{i64 5068}
!76 = !{i64 5071}
!77 = !{i64 5075}
!78 = !{i64 5078}
!79 = !{i64 5088}
!80 = !{i64 5091}
!81 = !{i64 5098}
!82 = !{i64 5103}
!83 = !{i64 5135}
!84 = !{i64 5139}
!85 = !{i64 5142}
!86 = !{i64 5151}
!87 = !{i64 5155}
!88 = !{i64 5158}
!89 = !{i64 5168}
!90 = !{i64 5171}
!91 = !{i64 5178}
!92 = !{i64 5183}
!93 = !{i64 5184}
!94 = !{i64 5219}
!95 = !{i64 5227}
!96 = !{i64 5230}
!97 = !{i64 5239}
!98 = !{i64 5276}
!99 = !{i64 5281}
!100 = !{i64 5287}
!101 = !{i64 5288}
!102 = !{i64 5316}
!103 = !{i64 5323}
!104 = !{i64 5629}
!105 = !{i64 5328}
!106 = !{i64 5333}
!107 = !{i64 5376}
!108 = !{i64 5429}
!109 = !{i64 5434}
!110 = !{i64 5439}
!111 = !{i64 5441}
!112 = !{i64 5462}
!113 = !{i64 5483}
!114 = !{i64 5503}
!115 = !{i64 5507}
!116 = !{i64 5509}
!117 = !{i64 5515}
!118 = !{i64 5535}
!119 = !{i64 5539}
!120 = !{i64 5541}
!121 = !{i64 5563}
!122 = !{i64 5569}
!123 = !{i64 5574}
!124 = !{i64 5576}
!125 = !{i64 5584}
!126 = !{i64 5592}
!127 = !{i64 5598}
!128 = !{i64 5603}
!129 = !{i64 5608}
!130 = !{i64 5616}
!131 = !{i64 5467}
!132 = !{i64 5632}
!133 = !{i64 5634}
!134 = !{i64 5643}
!135 = !{i64 5660}
!136 = !{i64 5667}
!137 = !{i64 5685}
!138 = !{i64 5701}
!139 = !{i64 5713}
!140 = !{i64 5722}
!141 = !{i64 5728}
!142 = !{i64 5740}
!143 = !{i64 5751}
!144 = !{i64 5764}
