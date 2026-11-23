source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [17 x i8] c"Question %d: %d\0A\00"
@global_var_2019 = constant [3 x i8] c"%d\00"
@global_var_2020 = constant [33 x i8] c"Student %s scored %d out of 100\0A\00"
@global_var_2041 = constant [10 x i8] c"Math Exam\00"
@global_var_204b = constant [9 x i8] c"John Doe\00"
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

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @rand(), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 5244, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @create_exam(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_11c9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !27
  %0 = trunc i64 %arg1 to i32, !insn.addr !28
  %1 = trunc i64 %arg3 to i32, !insn.addr !29
  %2 = trunc i64 %arg4 to i32, !insn.addr !30
  %3 = call i64* @malloc(i32 32), !insn.addr !31
  %4 = ptrtoint i64* %3 to i64, !insn.addr !31
  %5 = bitcast i64* %3 to i32*, !insn.addr !32
  store i32 %0, i32* %5, align 4, !insn.addr !32
  %6 = add i64 %4, 8, !insn.addr !33
  %7 = inttoptr i64 %6 to i64*, !insn.addr !33
  store i64 %arg2, i64* %7, align 8, !insn.addr !33
  %8 = add i64 %4, 16, !insn.addr !34
  %9 = inttoptr i64 %8 to i32*, !insn.addr !34
  store i32 %1, i32* %9, align 4, !insn.addr !34
  %10 = add i64 %4, 20, !insn.addr !35
  %11 = inttoptr i64 %10 to i32*, !insn.addr !35
  store i32 %2, i32* %11, align 4, !insn.addr !35
  %12 = mul i32 %2, 4, !insn.addr !36
  %13 = call i64* @malloc(i32 %12), !insn.addr !36
  %14 = ptrtoint i64* %13 to i64, !insn.addr !36
  %15 = add i64 %4, 24, !insn.addr !37
  %16 = inttoptr i64 %15 to i64*, !insn.addr !37
  store i64 %14, i64* %16, align 8, !insn.addr !37
  %17 = icmp sgt i32 %2, 0, !insn.addr !38
  br i1 %17, label %dec_label_pc_123e.preheader, label %dec_label_pc_1286, !insn.addr !38

dec_label_pc_123e.preheader:                      ; preds = %dec_label_pc_11c9
  %wide.trip.count = and i64 %arg4, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_123e

dec_label_pc_123e:                                ; preds = %dec_label_pc_123e.preheader, %dec_label_pc_123e
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %18 = call i32 @rand(), !insn.addr !39
  %19 = load i64, i64* %16, align 8, !insn.addr !40
  %20 = mul i64 %indvars.iv.reload, 4, !insn.addr !41
  %21 = add i64 %19, %20, !insn.addr !42
  %22 = srem i32 %18, 100
  %23 = inttoptr i64 %21 to i32*, !insn.addr !43
  store i32 %22, i32* %23, align 4, !insn.addr !43
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !38
  br i1 %exitcond, label %dec_label_pc_1286, label %dec_label_pc_123e, !insn.addr !38

dec_label_pc_1286:                                ; preds = %dec_label_pc_123e, %dec_label_pc_11c9
  ret i64 %4, !insn.addr !44

; uselistorder directives
  uselistorder i32 %2, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_123e, { 1, 0 }
}

define i64 @create_student(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_128c:
  %indvars.iv.next2.reg2mem = alloca i64, !insn.addr !45
  %0 = trunc i64 %arg1 to i32, !insn.addr !46
  %1 = call i64* @malloc(i32 32), !insn.addr !47
  %2 = ptrtoint i64* %1 to i64, !insn.addr !47
  %3 = bitcast i64* %1 to i32*, !insn.addr !48
  store i32 %0, i32* %3, align 4, !insn.addr !48
  %4 = add i64 %2, 8, !insn.addr !49
  %5 = inttoptr i64 %4 to i64*, !insn.addr !49
  store i64 %arg2, i64* %5, align 8, !insn.addr !49
  %6 = add i64 %2, 16, !insn.addr !50
  %7 = inttoptr i64 %6 to i32*, !insn.addr !50
  store i32 0, i32* %7, align 4, !insn.addr !50
  %8 = call i64* @malloc(i32 400), !insn.addr !51
  %9 = ptrtoint i64* %8 to i64, !insn.addr !51
  %10 = add i64 %2, 24, !insn.addr !52
  %11 = inttoptr i64 %10 to i64*, !insn.addr !52
  store i64 %9, i64* %11, align 8, !insn.addr !52
  %12 = bitcast i64* %8 to i32*, !insn.addr !53
  store i32 -1, i32* %12, align 4, !insn.addr !53
  store i64 1, i64* %indvars.iv.next2.reg2mem
  br label %dec_label_pc_12eb.dec_label_pc_12eb_crit_edge

dec_label_pc_12eb.dec_label_pc_12eb_crit_edge:    ; preds = %dec_label_pc_128c, %dec_label_pc_12eb.dec_label_pc_12eb_crit_edge
  %indvars.iv.next2.reload = load i64, i64* %indvars.iv.next2.reg2mem
  %.pre = load i64, i64* %11, align 8
  %13 = mul i64 %indvars.iv.next2.reload, 4, !insn.addr !54
  %14 = add i64 %13, %.pre, !insn.addr !55
  %15 = inttoptr i64 %14 to i32*, !insn.addr !53
  store i32 -1, i32* %15, align 4, !insn.addr !53
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next2.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.next2.reg2mem, !insn.addr !56
  br i1 %exitcond, label %dec_label_pc_1310, label %dec_label_pc_12eb.dec_label_pc_12eb_crit_edge, !insn.addr !56

dec_label_pc_1310:                                ; preds = %dec_label_pc_12eb.dec_label_pc_12eb_crit_edge
  ret i64 %2, !insn.addr !57

; uselistorder directives
  uselistorder i64* %indvars.iv.next2.reg2mem, { 1, 0, 2 }
  uselistorder i32 -1, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_12eb.dec_label_pc_12eb_crit_edge, { 1, 0 }
}

define i64 @take_exam(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1316:
  %rax.0.reg2mem = alloca i64, !insn.addr !58
  %storemerge1.reg2mem = alloca i32, !insn.addr !58
  %.reg2mem = alloca i64, !insn.addr !58
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %1 = add i64 %arg1, 20, !insn.addr !60
  %2 = inttoptr i64 %1 to i32*, !insn.addr !60
  %3 = load i32, i32* %2, align 4, !insn.addr !60
  %4 = icmp eq i32 %3, 0, !insn.addr !61
  br i1 %4, label %dec_label_pc_13bc, label %dec_label_pc_1342.lr.ph, !insn.addr !61

dec_label_pc_1342.lr.ph:                          ; preds = %dec_label_pc_1316
  %5 = add i64 %arg1, 24, !insn.addr !62
  %6 = inttoptr i64 %5 to i64*, !insn.addr !62
  %7 = add i64 %arg2, 24
  %8 = inttoptr i64 %7 to i64*
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_1342

dec_label_pc_1342:                                ; preds = %dec_label_pc_1342.lr.ph, %dec_label_pc_1342
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %9 = load i64, i64* %6, align 8, !insn.addr !62
  %10 = mul i64 %.reload, 4, !insn.addr !63
  %11 = add i64 %9, %10, !insn.addr !64
  %12 = inttoptr i64 %11 to i32*, !insn.addr !65
  %13 = load i32, i32* %12, align 4, !insn.addr !65
  %14 = add i32 %storemerge1.reload, 1, !insn.addr !66
  %15 = zext i32 %13 to i64, !insn.addr !67
  %16 = zext i32 %14 to i64, !insn.addr !68
  %17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2008, i64 0, i64 0), i64 %16, i64 %15), !insn.addr !69
  %18 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2019, i64 0, i64 0), i64* nonnull %stack_var_-24), !insn.addr !70
  %19 = load i64, i64* %8, align 8, !insn.addr !71
  %20 = add i64 %19, %10, !insn.addr !72
  %21 = load i64, i64* %stack_var_-24, align 8, !insn.addr !73
  %22 = trunc i64 %21 to i32, !insn.addr !73
  %23 = inttoptr i64 %20 to i32*, !insn.addr !74
  store i32 %22, i32* %23, align 4, !insn.addr !74
  %24 = load i32, i32* %2, align 4, !insn.addr !60
  %25 = zext i32 %24 to i64, !insn.addr !60
  %26 = sext i32 %14 to i64, !insn.addr !61
  %27 = icmp slt i64 %26, %25, !insn.addr !61
  store i64 %26, i64* %.reg2mem, !insn.addr !61
  store i32 %14, i32* %storemerge1.reg2mem, !insn.addr !61
  br i1 %27, label %dec_label_pc_1342, label %dec_label_pc_13bc, !insn.addr !61

dec_label_pc_13bc:                                ; preds = %dec_label_pc_1342, %dec_label_pc_1316
  %28 = call i64 @__readfsqword(i64 40), !insn.addr !75
  %29 = icmp eq i64 %0, %28, !insn.addr !75
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !76
  br i1 %29, label %dec_label_pc_13d1, label %dec_label_pc_13cc, !insn.addr !76

dec_label_pc_13cc:                                ; preds = %dec_label_pc_13bc
  call void @__stack_chk_fail(), !insn.addr !77
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_13d1, !insn.addr !77

dec_label_pc_13d1:                                ; preds = %dec_label_pc_13cc, %dec_label_pc_13bc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !78

; uselistorder directives
  uselistorder i64 %10, { 1, 0 }
  uselistorder i32* %2, { 1, 0 }
  uselistorder i64* %stack_var_-24, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1342, { 1, 0 }
}

define i64 @grade_exam(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13d3:
  %.lcssa.reg2mem = alloca i64, !insn.addr !79
  %.reg2mem7 = alloca i32, !insn.addr !79
  %storemerge1.reg2mem = alloca i32, !insn.addr !79
  %.reg2mem5 = alloca i64, !insn.addr !79
  %.reg2mem = alloca i32, !insn.addr !79
  %0 = add i64 %arg1, 20, !insn.addr !80
  %1 = inttoptr i64 %0 to i32*, !insn.addr !80
  %2 = load i32, i32* %1, align 4, !insn.addr !80
  %3 = icmp eq i32 %2, 0, !insn.addr !81
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !81
  br i1 %3, label %dec_label_pc_143f, label %dec_label_pc_13ec.lr.ph, !insn.addr !81

dec_label_pc_13ec.lr.ph:                          ; preds = %dec_label_pc_13d3
  %4 = add i64 %arg2, 24, !insn.addr !82
  %5 = inttoptr i64 %4 to i64*, !insn.addr !82
  %6 = add i64 %arg1, 24, !insn.addr !83
  %7 = inttoptr i64 %6 to i64*, !insn.addr !83
  %8 = add i64 %arg2, 16
  %9 = inttoptr i64 %8 to i32*
  store i32 %2, i32* %.reg2mem
  store i64 0, i64* %.reg2mem5
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_13ec

dec_label_pc_13ec:                                ; preds = %dec_label_pc_13ec.lr.ph, %dec_label_pc_142f
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload6 = load i64, i64* %.reg2mem5
  %.reload = load i32, i32* %.reg2mem
  %10 = load i64, i64* %5, align 8, !insn.addr !82
  %11 = mul i64 %.reload6, 4, !insn.addr !84
  %12 = add i64 %10, %11, !insn.addr !85
  %13 = inttoptr i64 %12 to i32*, !insn.addr !86
  %14 = load i32, i32* %13, align 4, !insn.addr !86
  %15 = load i64, i64* %7, align 8, !insn.addr !83
  %16 = add i64 %15, %11, !insn.addr !87
  %17 = inttoptr i64 %16 to i32*, !insn.addr !88
  %18 = load i32, i32* %17, align 4, !insn.addr !88
  %19 = icmp eq i32 %14, %18, !insn.addr !89
  %20 = icmp eq i1 %19, false, !insn.addr !90
  store i32 %.reload, i32* %.reg2mem7, !insn.addr !90
  br i1 %20, label %dec_label_pc_142f, label %dec_label_pc_141e, !insn.addr !90

dec_label_pc_141e:                                ; preds = %dec_label_pc_13ec
  %21 = load i32, i32* %9, align 4, !insn.addr !91
  %22 = add i32 %21, 1, !insn.addr !92
  store i32 %22, i32* %9, align 4, !insn.addr !93
  %.pre = load i32, i32* %1, align 4
  store i32 %.pre, i32* %.reg2mem7, !insn.addr !93
  br label %dec_label_pc_142f, !insn.addr !93

dec_label_pc_142f:                                ; preds = %dec_label_pc_141e, %dec_label_pc_13ec
  %.reload8 = load i32, i32* %.reg2mem7, !insn.addr !80
  %23 = add i32 %storemerge1.reload, 1, !insn.addr !94
  %24 = zext i32 %.reload8 to i64, !insn.addr !80
  %25 = sext i32 %23 to i64, !insn.addr !81
  %26 = icmp slt i64 %25, %24, !insn.addr !81
  store i32 %.reload8, i32* %.reg2mem, !insn.addr !81
  store i64 %25, i64* %.reg2mem5, !insn.addr !81
  store i32 %23, i32* %storemerge1.reg2mem, !insn.addr !81
  store i64 %24, i64* %.lcssa.reg2mem, !insn.addr !81
  br i1 %26, label %dec_label_pc_13ec, label %dec_label_pc_143f, !insn.addr !81

dec_label_pc_143f:                                ; preds = %dec_label_pc_142f, %dec_label_pc_13d3
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !95

; uselistorder directives
  uselistorder i32 %.reload8, { 1, 0 }
  uselistorder i64 %11, { 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem5, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i32* %.reg2mem7, { 0, 2, 1 }
  uselistorder i32 0, { 0, 2, 1, 3, 5, 4 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_13ec, { 1, 0 }
}

define i64 @print_results(i64 %arg1) local_unnamed_addr {
dec_label_pc_1443:
  %0 = add i64 %arg1, 16, !insn.addr !96
  %1 = inttoptr i64 %0 to i32*, !insn.addr !96
  %2 = load i32, i32* %1, align 4, !insn.addr !96
  %3 = zext i32 %2 to i64, !insn.addr !96
  %4 = add i64 %arg1, 8, !insn.addr !97
  %5 = inttoptr i64 %4 to i64*, !insn.addr !97
  %6 = load i64, i64* %5, align 8, !insn.addr !97
  %7 = inttoptr i64 %6 to i8*, !insn.addr !98
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2020, i64 0, i64 0), i8* %7, i64 %3), !insn.addr !98
  %9 = sext i32 %8 to i64, !insn.addr !98
  ret i64 %9, !insn.addr !99
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_147c:
  %0 = call i64 @create_exam(i64 1, i64 ptrtoint ([10 x i8]* @global_var_2041 to i64), i64 60, i64 10), !insn.addr !100
  %1 = call i64 @create_student(i64 1, i64 ptrtoint ([9 x i8]* @global_var_204b to i64)), !insn.addr !101
  %2 = call i64 @take_exam(i64 %0, i64 %1), !insn.addr !102
  %3 = call i64 @grade_exam(i64 %0, i64 %1), !insn.addr !103
  %4 = call i64 @print_results(i64 %1), !insn.addr !104
  ret i64 0, !insn.addr !105

; uselistorder directives
  uselistorder i64 0, { 6, 8, 9, 1, 0, 2, 10, 11, 12, 13, 3, 4, 15, 7, 5, 16, 14 }
  uselistorder i64 1, { 3, 4, 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !106

; uselistorder directives
  uselistorder i32 1, { 1, 17, 13, 6, 5, 4, 3, 2, 14, 15, 9, 8, 7, 10, 11, 0, 16, 12 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!28 = !{i64 4565}
!29 = !{i64 4572}
!30 = !{i64 4575}
!31 = !{i64 4583}
!32 = !{i64 4599}
!33 = !{i64 4609}
!34 = !{i64 4620}
!35 = !{i64 4630}
!36 = !{i64 4645}
!37 = !{i64 4657}
!38 = !{i64 4740}
!39 = !{i64 4670}
!40 = !{i64 4679}
!41 = !{i64 4689}
!42 = !{i64 4693}
!43 = !{i64 4728}
!44 = !{i64 4747}
!45 = !{i64 4748}
!46 = !{i64 4760}
!47 = !{i64 4772}
!48 = !{i64 4788}
!49 = !{i64 4798}
!50 = !{i64 4806}
!51 = !{i64 4818}
!52 = !{i64 4830}
!53 = !{i64 4864}
!54 = !{i64 4857}
!55 = !{i64 4861}
!56 = !{i64 4878}
!57 = !{i64 4885}
!58 = !{i64 4886}
!59 = !{i64 4906}
!60 = !{i64 5044}
!61 = !{i64 5050}
!62 = !{i64 4934}
!63 = !{i64 4944}
!64 = !{i64 4948}
!65 = !{i64 4951}
!66 = !{i64 4956}
!67 = !{i64 4959}
!68 = !{i64 4961}
!69 = !{i64 4978}
!70 = !{i64 5005}
!71 = !{i64 5014}
!72 = !{i64 5028}
!73 = !{i64 5031}
!74 = !{i64 5034}
!75 = !{i64 5057}
!76 = !{i64 5066}
!77 = !{i64 5068}
!78 = !{i64 5074}
!79 = !{i64 5075}
!80 = !{i64 5175}
!81 = !{i64 5181}
!82 = !{i64 5104}
!83 = !{i64 5127}
!84 = !{i64 5114}
!85 = !{i64 5118}
!86 = !{i64 5121}
!87 = !{i64 5141}
!88 = !{i64 5144}
!89 = !{i64 5146}
!90 = !{i64 5148}
!91 = !{i64 5154}
!92 = !{i64 5157}
!93 = !{i64 5164}
!94 = !{i64 5167}
!95 = !{i64 5186}
!96 = !{i64 5207}
!97 = !{i64 5214}
!98 = !{i64 5236}
!99 = !{i64 5243}
!100 = !{i64 5281}
!101 = !{i64 5305}
!102 = !{i64 5328}
!103 = !{i64 5347}
!104 = !{i64 5359}
!105 = !{i64 5370}
!106 = !{i64 5384}
