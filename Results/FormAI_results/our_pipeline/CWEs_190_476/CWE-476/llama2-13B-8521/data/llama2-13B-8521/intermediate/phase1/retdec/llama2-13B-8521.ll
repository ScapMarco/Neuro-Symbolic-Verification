source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"X \00"
@global_var_2007 = constant [3 x i8] c"O \00"
@global_var_200a = constant [3 x i8] c". \00"
@global_var_31f = constant [21 x i8] c"ld-linux-x86-64.so.2\00"
@0 = external global i32
@1 = constant i32 1768697188
@global_var_320 = constant [20 x i8] c"d-linux-x86-64.so.2\00"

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

define void @function_1090(i64* %ptr) local_unnamed_addr {
dec_label_pc_1090:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10a0(i32 %c) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10c0(i32 %nmemb, i32 %size) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @calloc(i32 %nmemb, i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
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
  %3 = call i32 @__libc_start_main(i64 6145, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @print_board(i64 %arg1, i64 %arg2, i8* %arg3) local_unnamed_addr {
dec_label_pc_11c9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv.reg2mem = alloca i64, !insn.addr !27
  %0 = trunc i64 %arg2 to i32, !insn.addr !28
  %1 = icmp sgt i32 %0, 0, !insn.addr !29
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !29
  br i1 %1, label %dec_label_pc_12a5.preheader.lr.ph, label %dec_label_pc_12cb, !insn.addr !29

dec_label_pc_12a5.preheader.lr.ph:                ; preds = %dec_label_pc_11c9
  %2 = ptrtoint i8* %arg3 to i64, !insn.addr !30
  %3 = trunc i64 %2 to i32, !insn.addr !30
  %4 = icmp sgt i32 %3, 0, !insn.addr !31
  %wide.trip.count = and i64 %2, 4294967295
  %wide.trip.count8 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_12a5.preheader

dec_label_pc_11f7:                                ; preds = %dec_label_pc_12a1, %dec_label_pc_11f7.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = load i64, i64* %21, align 8, !insn.addr !32
  %6 = mul nuw nsw i64 %indvars.iv.reload, 12, !insn.addr !33
  %7 = add nuw nsw i64 %6, 8, !insn.addr !34
  %8 = add i64 %7, %5, !insn.addr !35
  %9 = inttoptr i64 %8 to i8*, !insn.addr !35
  %10 = load i8, i8* %9, align 1, !insn.addr !35
  %11 = icmp eq i8 %10, 88, !insn.addr !36
  %12 = icmp eq i1 %11, false, !insn.addr !37
  br i1 %12, label %dec_label_pc_1242, label %dec_label_pc_122c, !insn.addr !37

dec_label_pc_122c:                                ; preds = %dec_label_pc_11f7
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !38
  br label %dec_label_pc_12a1, !insn.addr !39

dec_label_pc_1242:                                ; preds = %dec_label_pc_11f7
  %14 = icmp eq i8 %10, 79, !insn.addr !40
  %15 = icmp eq i1 %14, false, !insn.addr !41
  br i1 %15, label %dec_label_pc_128d, label %dec_label_pc_1277, !insn.addr !41

dec_label_pc_1277:                                ; preds = %dec_label_pc_1242
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !42
  br label %dec_label_pc_12a1, !insn.addr !43

dec_label_pc_128d:                                ; preds = %dec_label_pc_1242
  %17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !44
  br label %dec_label_pc_12a1, !insn.addr !44

dec_label_pc_12a1:                                ; preds = %dec_label_pc_128d, %dec_label_pc_1277, %dec_label_pc_122c
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !31
  br i1 %exitcond, label %dec_label_pc_12b1, label %dec_label_pc_11f7, !insn.addr !31

dec_label_pc_12b1:                                ; preds = %dec_label_pc_12a1, %dec_label_pc_12a5.preheader
  %18 = call i32 @putchar(i32 10), !insn.addr !45
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond9 = icmp eq i64 %indvars.iv.next7, %wide.trip.count8
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !29
  store i64 %wide.trip.count8, i64* %storemerge.lcssa.reg2mem, !insn.addr !29
  br i1 %exitcond9, label %dec_label_pc_12cb, label %dec_label_pc_12a5.preheader, !insn.addr !29

dec_label_pc_12a5.preheader:                      ; preds = %dec_label_pc_12b1, %dec_label_pc_12a5.preheader.lr.ph
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  br i1 %4, label %dec_label_pc_11f7.lr.ph, label %dec_label_pc_12b1, !insn.addr !31

dec_label_pc_11f7.lr.ph:                          ; preds = %dec_label_pc_12a5.preheader
  %19 = mul i64 %indvars.iv6.reload, 8, !insn.addr !46
  %20 = add i64 %19, %arg1, !insn.addr !47
  %21 = inttoptr i64 %20 to i64*, !insn.addr !32
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11f7

dec_label_pc_12cb:                                ; preds = %dec_label_pc_12b1, %dec_label_pc_11c9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !48

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_12b1, { 1, 0 }
  uselistorder label %dec_label_pc_11f7, { 1, 0 }
}

define i64 @make_move(i64 %arg1, i32 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12cf:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %sext = mul i64 %arg3, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !50
  %1 = sext i32 %arg2 to i64, !insn.addr !51
  %2 = mul i64 %1, 8, !insn.addr !52
  %3 = add i64 %2, %arg1, !insn.addr !53
  %4 = inttoptr i64 %3 to i64*, !insn.addr !54
  %5 = load i64, i64* %4, align 8, !insn.addr !54
  %6 = ashr exact i64 %sext, 31, !insn.addr !55
  %7 = add nsw i64 %6, %0, !insn.addr !56
  %8 = mul i64 %7, 4, !insn.addr !57
  %9 = add nsw i64 %8, 8
  %10 = add i64 %9, %5
  %11 = inttoptr i64 %10 to i8*
  %12 = load i8, i8* %11, align 1, !insn.addr !58
  %13 = icmp eq i8 %12, 88
  br i1 %13, label %dec_label_pc_134f, label %dec_label_pc_1316, !insn.addr !59

dec_label_pc_1316:                                ; preds = %dec_label_pc_12cf
  %14 = zext i8 %12 to i64, !insn.addr !60
  %15 = icmp eq i8 %12, 79, !insn.addr !61
  %16 = icmp eq i1 %15, false, !insn.addr !62
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !62
  br i1 %16, label %dec_label_pc_1428, label %dec_label_pc_134f, !insn.addr !62

dec_label_pc_134f:                                ; preds = %dec_label_pc_1316, %dec_label_pc_12cf
  %17 = icmp eq i1 %13, false, !insn.addr !63
  %18 = select i1 %17, i8 88, i8 79, !insn.addr !64
  store i8 %18, i8* %11, align 1, !insn.addr !64
  %19 = load i64, i64* %4, align 8, !insn.addr !65
  %20 = add i64 %19, %8, !insn.addr !66
  %21 = inttoptr i64 %20 to i32*, !insn.addr !67
  store i32 %arg2, i32* %21, align 4, !insn.addr !67
  %22 = load i64, i64* %4, align 8, !insn.addr !68
  %23 = and i64 %0, 4294967295, !insn.addr !69
  %24 = trunc i64 %0 to i32, !insn.addr !70
  %25 = add nsw i64 %8, 4, !insn.addr !71
  %26 = add i64 %25, %22, !insn.addr !70
  %27 = inttoptr i64 %26 to i32*, !insn.addr !70
  store i32 %24, i32* %27, align 4, !insn.addr !70
  store i64 %23, i64* %rax.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_1428, !insn.addr !70

dec_label_pc_1428:                                ; preds = %dec_label_pc_134f, %dec_label_pc_1316
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !72

; uselistorder directives
  uselistorder i8 %12, { 1, 0, 2 }
  uselistorder i64 %8, { 1, 2, 0 }
  uselistorder i64 %sext, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
}

define i64 @check_game_over(i64 %arg1, i64 %arg2, i8* %arg3) local_unnamed_addr {
dec_label_pc_142b:
  %rax.0.reg2mem = alloca i64, !insn.addr !73
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !73
  %indvars.iv.reg2mem = alloca i64, !insn.addr !73
  %0 = trunc i64 %arg2 to i32, !insn.addr !74
  %1 = icmp sgt i32 %0, 0, !insn.addr !75
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %1, label %dec_label_pc_1718.preheader.lr.ph, label %dec_label_pc_1739, !insn.addr !75

dec_label_pc_1718.preheader.lr.ph:                ; preds = %dec_label_pc_142b
  %2 = ptrtoint i8* %arg3 to i64
  %3 = trunc i64 %2 to i32, !insn.addr !76
  %4 = icmp sgt i32 %3, 0, !insn.addr !77
  %sext = mul i64 %2, 4294967296
  %5 = ashr exact i64 %sext, 32
  %sext10 = mul i64 %arg2, 4294967296
  %6 = ashr exact i64 %sext10, 32
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_1718.preheader

dec_label_pc_1455:                                ; preds = %dec_label_pc_1455.lr.ph, %dec_label_pc_1714
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = mul nuw nsw i64 %indvars.iv.reload, 12, !insn.addr !78
  %8 = add nuw nsw i64 %7, 8
  %9 = add i64 %8, %67
  %10 = inttoptr i64 %9 to i8*
  %11 = load i8, i8* %10, align 1, !insn.addr !79
  %12 = icmp eq i8 %11, 88
  %13 = icmp eq i1 %12, false
  br i1 %13, label %dec_label_pc_1505, label %dec_label_pc_148a, !insn.addr !80

dec_label_pc_148a:                                ; preds = %dec_label_pc_1455
  %14 = add i64 %7, %67
  %15 = add i64 %14, 20, !insn.addr !81
  %16 = inttoptr i64 %15 to i8*, !insn.addr !81
  %17 = load i8, i8* %16, align 1, !insn.addr !81
  %18 = icmp eq i8 %17, 88, !insn.addr !82
  %19 = icmp eq i1 %18, false, !insn.addr !83
  br i1 %19, label %dec_label_pc_1505, label %dec_label_pc_14c2, !insn.addr !83

dec_label_pc_14c2:                                ; preds = %dec_label_pc_148a
  %20 = add i64 %14, 32, !insn.addr !84
  %21 = inttoptr i64 %20 to i8*, !insn.addr !84
  %22 = load i8, i8* %21, align 1, !insn.addr !84
  %23 = icmp eq i8 %22, 88, !insn.addr !85
  %24 = icmp eq i1 %23, false, !insn.addr !86
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !86
  br i1 %24, label %dec_label_pc_1505, label %dec_label_pc_1739, !insn.addr !86

dec_label_pc_1505:                                ; preds = %dec_label_pc_14c2, %dec_label_pc_148a, %dec_label_pc_1455
  %25 = icmp eq i8 %11, 79
  %26 = icmp eq i1 %25, false
  br i1 %26, label %dec_label_pc_15b5, label %dec_label_pc_153a, !insn.addr !87

dec_label_pc_153a:                                ; preds = %dec_label_pc_1505
  %27 = add i64 %7, %67
  %28 = add i64 %27, 20, !insn.addr !88
  %29 = inttoptr i64 %28 to i8*, !insn.addr !88
  %30 = load i8, i8* %29, align 1, !insn.addr !88
  %31 = icmp eq i8 %30, 79, !insn.addr !89
  %32 = icmp eq i1 %31, false, !insn.addr !90
  br i1 %32, label %dec_label_pc_15b5, label %dec_label_pc_1572, !insn.addr !90

dec_label_pc_1572:                                ; preds = %dec_label_pc_153a
  %33 = add i64 %27, 32, !insn.addr !91
  %34 = inttoptr i64 %33 to i8*, !insn.addr !91
  %35 = load i8, i8* %34, align 1, !insn.addr !91
  %36 = icmp eq i8 %35, 79, !insn.addr !92
  %37 = icmp eq i1 %36, false, !insn.addr !93
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !93
  br i1 %37, label %dec_label_pc_15b5, label %dec_label_pc_1739, !insn.addr !93

dec_label_pc_15b5:                                ; preds = %dec_label_pc_1572, %dec_label_pc_153a, %dec_label_pc_1505
  br i1 %13, label %dec_label_pc_1666, label %dec_label_pc_15ea, !insn.addr !94

dec_label_pc_15ea:                                ; preds = %dec_label_pc_15b5
  %38 = load i64, i64* %69, align 8, !insn.addr !95
  %39 = add i64 %38, %8, !insn.addr !96
  %40 = inttoptr i64 %39 to i8*, !insn.addr !96
  %41 = load i8, i8* %40, align 1, !insn.addr !96
  %42 = icmp eq i8 %41, 88, !insn.addr !97
  %43 = icmp eq i1 %42, false, !insn.addr !98
  br i1 %43, label %dec_label_pc_1666, label %dec_label_pc_1623, !insn.addr !98

dec_label_pc_1623:                                ; preds = %dec_label_pc_15ea
  %44 = load i64, i64* %71, align 8, !insn.addr !99
  %45 = add i64 %44, %8, !insn.addr !100
  %46 = inttoptr i64 %45 to i8*, !insn.addr !100
  %47 = load i8, i8* %46, align 1, !insn.addr !100
  %48 = icmp eq i8 %47, 88, !insn.addr !101
  %49 = icmp eq i1 %48, false, !insn.addr !102
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !102
  br i1 %49, label %dec_label_pc_1666, label %dec_label_pc_1739, !insn.addr !102

dec_label_pc_1666:                                ; preds = %dec_label_pc_1623, %dec_label_pc_15ea, %dec_label_pc_15b5
  br i1 %26, label %dec_label_pc_1714, label %dec_label_pc_169b, !insn.addr !103

dec_label_pc_169b:                                ; preds = %dec_label_pc_1666
  %50 = load i64, i64* %69, align 8, !insn.addr !104
  %51 = add i64 %50, %8, !insn.addr !105
  %52 = inttoptr i64 %51 to i8*, !insn.addr !105
  %53 = load i8, i8* %52, align 1, !insn.addr !105
  %54 = icmp eq i8 %53, 79, !insn.addr !106
  %55 = icmp eq i1 %54, false, !insn.addr !107
  br i1 %55, label %dec_label_pc_1714, label %dec_label_pc_16d4, !insn.addr !107

dec_label_pc_16d4:                                ; preds = %dec_label_pc_169b
  %56 = load i64, i64* %71, align 8, !insn.addr !108
  %57 = add i64 %56, %8, !insn.addr !109
  %58 = inttoptr i64 %57 to i8*, !insn.addr !109
  %59 = load i8, i8* %58, align 1, !insn.addr !109
  %60 = icmp eq i8 %59, 79, !insn.addr !110
  %61 = icmp eq i1 %60, false, !insn.addr !111
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !111
  br i1 %61, label %dec_label_pc_1714, label %dec_label_pc_1739, !insn.addr !111

dec_label_pc_1714:                                ; preds = %dec_label_pc_16d4, %dec_label_pc_169b, %dec_label_pc_1666
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %62 = icmp slt i64 %indvars.iv.next, %5, !insn.addr !77
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !77
  br i1 %62, label %dec_label_pc_1455, label %dec_label_pc_1724, !insn.addr !77

dec_label_pc_1724:                                ; preds = %dec_label_pc_1714, %dec_label_pc_1718.preheader
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %63 = icmp slt i64 %indvars.iv.next9, %6, !insn.addr !75
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !75
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %63, label %dec_label_pc_1718.preheader, label %dec_label_pc_1739, !insn.addr !75

dec_label_pc_1718.preheader:                      ; preds = %dec_label_pc_1718.preheader.lr.ph, %dec_label_pc_1724
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  br i1 %4, label %dec_label_pc_1455.lr.ph, label %dec_label_pc_1724, !insn.addr !77

dec_label_pc_1455.lr.ph:                          ; preds = %dec_label_pc_1718.preheader
  %64 = mul i64 %indvars.iv8.reload, 8, !insn.addr !112
  %65 = add i64 %64, %arg1
  %66 = inttoptr i64 %65 to i64*, !insn.addr !113
  %67 = load i64, i64* %66, align 8, !insn.addr !113
  %68 = add i64 %65, 8
  %69 = inttoptr i64 %68 to i64*
  %70 = add i64 %65, 16
  %71 = inttoptr i64 %70 to i64*
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1455

dec_label_pc_1739:                                ; preds = %dec_label_pc_1724, %dec_label_pc_16d4, %dec_label_pc_1623, %dec_label_pc_1572, %dec_label_pc_14c2, %dec_label_pc_142b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !114

; uselistorder directives
  uselistorder i64* %71, { 1, 0 }
  uselistorder i64* %69, { 1, 0 }
  uselistorder i64 %67, { 2, 1, 0 }
  uselistorder i64 %indvars.iv8.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder label %dec_label_pc_1718.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1724, { 1, 0 }
}

define i64 @get_random_move(i64 %arg1, i64 %arg2, i8* %arg3) local_unnamed_addr {
dec_label_pc_173b:
  %.pn7.reg2mem = alloca i64, !insn.addr !115
  %.pn.reg2mem = alloca i64, !insn.addr !115
  %0 = and i64 %arg2, 4294967295
  %1 = call i32 @rand(), !insn.addr !116
  %2 = ashr i32 %1, 31, !insn.addr !117
  %3 = zext i32 %1 to i64, !insn.addr !118
  %4 = zext i32 %2 to i64, !insn.addr !118
  %5 = mul i64 %4, 4294967296, !insn.addr !118
  %6 = or i64 %5, %3, !insn.addr !118
  %7 = call i32 @rand(), !insn.addr !119
  %8 = ashr i32 %7, 31, !insn.addr !120
  %9 = ptrtoint i8* %arg3 to i64, !insn.addr !121
  %10 = zext i32 %7 to i64, !insn.addr !121
  %11 = zext i32 %8 to i64, !insn.addr !121
  %12 = mul i64 %11, 4294967296, !insn.addr !121
  %13 = or i64 %12, %10, !insn.addr !121
  %14 = and i64 %9, 4294967295, !insn.addr !121
  store i64 %6, i64* %.pn.reg2mem, !insn.addr !122
  store i64 %13, i64* %.pn7.reg2mem, !insn.addr !122
  br label %dec_label_pc_1783, !insn.addr !122

dec_label_pc_176b:                                ; preds = %dec_label_pc_1783
  %15 = call i32 @rand(), !insn.addr !123
  %16 = ashr i32 %15, 31, !insn.addr !124
  %17 = zext i32 %15 to i64, !insn.addr !125
  %18 = zext i32 %16 to i64, !insn.addr !125
  %19 = mul i64 %18, 4294967296, !insn.addr !125
  %20 = or i64 %19, %17, !insn.addr !125
  %21 = call i32 @rand(), !insn.addr !126
  %22 = ashr i32 %21, 31, !insn.addr !127
  %23 = zext i32 %21 to i64, !insn.addr !128
  %24 = zext i32 %22 to i64, !insn.addr !128
  %25 = mul i64 %24, 4294967296, !insn.addr !128
  %26 = or i64 %25, %23, !insn.addr !128
  store i64 %20, i64* %.pn.reg2mem, !insn.addr !129
  store i64 %26, i64* %.pn7.reg2mem, !insn.addr !129
  br label %dec_label_pc_1783, !insn.addr !129

dec_label_pc_1783:                                ; preds = %dec_label_pc_176b, %dec_label_pc_173b
  %.pn7.reload = load i64, i64* %.pn7.reg2mem
  %.pn.reload = load i64, i64* %.pn.reg2mem
  %storemerge.in = srem i64 %.pn7.reload, %14
  %stack_var_-16.0.in = srem i64 %.pn.reload, %0
  %sext4 = mul i64 %stack_var_-16.0.in, 4294967296
  %27 = ashr exact i64 %sext4, 29, !insn.addr !130
  %28 = add i64 %27, %arg1, !insn.addr !131
  %29 = inttoptr i64 %28 to i64*, !insn.addr !132
  %30 = load i64, i64* %29, align 8, !insn.addr !132
  %sext5 = mul i64 %storemerge.in, 4294967296
  %31 = ashr exact i64 %sext5, 32, !insn.addr !133
  %32 = mul nsw i64 %31, 12, !insn.addr !134
  %33 = add i64 %30, 8, !insn.addr !135
  %34 = add i64 %33, %32, !insn.addr !136
  %35 = inttoptr i64 %34 to i8*, !insn.addr !136
  %36 = load i8, i8* %35, align 1, !insn.addr !136
  %37 = icmp ne i8 %36, 88, !insn.addr !137
  %38 = icmp eq i8 %36, 79, !insn.addr !138
  %39 = icmp eq i1 %38, false, !insn.addr !139
  %or.cond = icmp eq i1 %37, %39
  br i1 %or.cond, label %dec_label_pc_176b, label %dec_label_pc_17f1, !insn.addr !140

dec_label_pc_17f1:                                ; preds = %dec_label_pc_1783
  %40 = mul i64 %stack_var_-16.0.in, %9, !insn.addr !141
  %41 = add i64 %40, %storemerge.in, !insn.addr !142
  %42 = and i64 %41, 4294967295, !insn.addr !142
  ret i64 %42, !insn.addr !143

; uselistorder directives
  uselistorder i64 %stack_var_-16.0.in, { 1, 0 }
  uselistorder i64 %storemerge.in, { 1, 0 }
  uselistorder i8 79, { 0, 2, 3, 4, 5, 6, 1, 7, 8 }
  uselistorder i32 ()* @rand, { 3, 0, 1, 2, 4 }
  uselistorder i64 4294967295, { 3, 4, 2, 5, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1801:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !144
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !144
  %indvars.iv12.reg2mem = alloca i64, !insn.addr !144
  %indvars.iv17.reg2mem = alloca i64, !insn.addr !144
  %0 = call i64* @calloc(i32 600, i32 8), !insn.addr !145
  %1 = ptrtoint i64* %0 to i64, !insn.addr !145
  store i64 0, i64* %indvars.iv17.reg2mem
  br label %dec_label_pc_182a

dec_label_pc_182a:                                ; preds = %dec_label_pc_182a, %dec_label_pc_1801
  %indvars.iv17.reload = load i64, i64* %indvars.iv17.reg2mem
  %2 = mul i64 %indvars.iv17.reload, 8, !insn.addr !146
  %3 = add i64 %2, %1, !insn.addr !147
  %4 = call i64* @calloc(i32 ptrtoint ([20 x i8]* @global_var_320 to i32), i32 12), !insn.addr !148
  %5 = ptrtoint i64* %4 to i64, !insn.addr !148
  %6 = inttoptr i64 %3 to i64*, !insn.addr !149
  store i64 %5, i64* %6, align 8, !insn.addr !149
  %indvars.iv.next18 = add nuw nsw i64 %indvars.iv17.reload, 1
  %exitcond19 = icmp eq i64 %indvars.iv.next18, 600
  store i64 %indvars.iv.next18, i64* %indvars.iv17.reg2mem, !insn.addr !150
  store i64 0, i64* %indvars.iv14.reg2mem, !insn.addr !150
  br i1 %exitcond19, label %dec_label_pc_1912.preheader, label %dec_label_pc_182a, !insn.addr !150

dec_label_pc_1876:                                ; preds = %dec_label_pc_1876, %dec_label_pc_1876.lr.ph
  %indvars.iv12.reload = load i64, i64* %indvars.iv12.reg2mem
  %7 = load i64, i64* %23, align 8, !insn.addr !151
  %8 = mul nuw nsw i64 %indvars.iv12.reload, 12, !insn.addr !152
  %9 = add i64 %7, %8, !insn.addr !153
  %10 = inttoptr i64 %9 to i32*, !insn.addr !154
  store i32 %24, i32* %10, align 4, !insn.addr !154
  %11 = load i64, i64* %23, align 8, !insn.addr !155
  %12 = add nuw nsw i64 %8, 4, !insn.addr !156
  %13 = add i64 %12, %11, !insn.addr !157
  %14 = inttoptr i64 %13 to i32*, !insn.addr !157
  %15 = trunc i64 %indvars.iv12.reload to i32
  store i32 %15, i32* %14, align 4, !insn.addr !157
  %16 = load i64, i64* %23, align 8, !insn.addr !158
  %17 = add nuw nsw i64 %8, 8, !insn.addr !159
  %18 = add i64 %17, %16, !insn.addr !160
  %19 = inttoptr i64 %18 to i8*, !insn.addr !160
  store i8 88, i8* %19, align 1, !insn.addr !160
  %indvars.iv.next13 = add nuw nsw i64 %indvars.iv12.reload, 1
  %20 = icmp slt i64 %indvars.iv12.reload, sext (i32 ptrtoint ([21 x i8]* @global_var_31f to i32) to i64), !insn.addr !161
  store i64 %indvars.iv.next13, i64* %indvars.iv12.reg2mem, !insn.addr !161
  br i1 %20, label %dec_label_pc_1876, label %dec_label_pc_191f, !insn.addr !161

dec_label_pc_191f:                                ; preds = %dec_label_pc_1876, %dec_label_pc_1912.preheader
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %exitcond16 = icmp eq i64 %indvars.iv.next15, 600
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !162
  br i1 %exitcond16, label %dec_label_pc_1943, label %dec_label_pc_1912.preheader, !insn.addr !162

dec_label_pc_1912.preheader:                      ; preds = %dec_label_pc_182a, %dec_label_pc_191f
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  br i1 icmp slt (i32 ptrtoint ([21 x i8]* @global_var_31f to i32), i32 0), label %dec_label_pc_191f, label %dec_label_pc_1876.lr.ph, !insn.addr !161

dec_label_pc_1876.lr.ph:                          ; preds = %dec_label_pc_1912.preheader
  %21 = mul i64 %indvars.iv14.reload, 8, !insn.addr !163
  %22 = add i64 %21, %1, !insn.addr !164
  %23 = inttoptr i64 %22 to i64*, !insn.addr !151
  %24 = trunc i64 %indvars.iv14.reload to i32
  store i64 0, i64* %indvars.iv12.reg2mem
  br label %dec_label_pc_1876

dec_label_pc_1943:                                ; preds = %dec_label_pc_191f, %dec_label_pc_1943
  %25 = call i64 @get_random_move(i64 %1, i64 600, i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_320, i64 0, i64 0)), !insn.addr !165
  %sext = mul i64 %25, 4294967296
  %26 = ashr exact i64 %sext, 32, !insn.addr !166
  %narrow = mul nsw i64 %26, 1374389535
  %27 = udiv i64 %narrow, 4294967296, !insn.addr !167
  %28 = trunc i64 %27 to i32, !insn.addr !168
  %29 = ashr i32 %28, 8, !insn.addr !168
  %30 = trunc i64 %25 to i32, !insn.addr !169
  %31 = ashr i32 %30, 31, !insn.addr !170
  %32 = sub nsw i32 %29, %31, !insn.addr !171
  %33 = mul i32 %32, ptrtoint ([20 x i8]* @global_var_320 to i32), !insn.addr !172
  %34 = sub i32 %30, %33, !insn.addr !173
  %35 = zext i32 %34 to i64, !insn.addr !174
  %36 = call i64 @make_move(i64 %1, i32 %32, i64 %35), !insn.addr !175
  %37 = call i64 @check_game_over(i64 %1, i64 600, i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_320, i64 0, i64 0)), !insn.addr !176
  %38 = trunc i64 %37 to i32, !insn.addr !177
  %39 = icmp eq i32 %38, 0, !insn.addr !178
  br i1 %39, label %dec_label_pc_1943, label %dec_label_pc_19cd, !insn.addr !179

dec_label_pc_19cd:                                ; preds = %dec_label_pc_1943
  %40 = call i64 @print_board(i64 %1, i64 600, i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_320, i64 0, i64 0)), !insn.addr !180
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_19ec

dec_label_pc_19ec:                                ; preds = %dec_label_pc_19ec, %dec_label_pc_19cd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %41 = mul i64 %indvars.iv.reload, 8, !insn.addr !181
  %42 = add i64 %41, %1, !insn.addr !182
  %43 = inttoptr i64 %42 to i64*, !insn.addr !183
  %44 = load i64, i64* %43, align 8, !insn.addr !183
  %45 = inttoptr i64 %44 to i64*, !insn.addr !184
  call void @free(i64* %45), !insn.addr !184
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 600
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !185
  br i1 %exitcond, label %dec_label_pc_1a18, label %dec_label_pc_19ec, !insn.addr !185

dec_label_pc_1a18:                                ; preds = %dec_label_pc_19ec
  call void @free(i64* %0), !insn.addr !186
  ret i64 0, !insn.addr !187

; uselistorder directives
  uselistorder i64 %25, { 1, 0 }
  uselistorder i64* %23, { 2, 1, 0 }
  uselistorder i64 %indvars.iv14.reload, { 1, 2, 0 }
  uselistorder i64 %8, { 2, 0, 1 }
  uselistorder i64 %indvars.iv12.reload, { 3, 0, 1, 2 }
  uselistorder i64 %1, { 0, 6, 4, 3, 5, 1, 2 }
  uselistorder i64* %indvars.iv17.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv12.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv14.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 32, { 5, 4, 2, 3, 0, 1, 6 }
  uselistorder i64 4294967296, { 10, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 }
  uselistorder i32 0, { 5, 4, 0, 1, 2, 3 }
  uselistorder i32 ptrtoint ([21 x i8]* @global_var_31f to i32), { 1, 0 }
  uselistorder i8 88, { 9, 1, 2, 3, 4, 5, 6, 0, 7, 8 }
  uselistorder i64 4, { 1, 2, 0 }
  uselistorder i64 600, { 2, 3, 4, 5, 1, 0 }
  uselistorder i64 1, { 7, 5, 6, 4, 8, 9, 0, 1, 2, 3, 10, 11 }
  uselistorder i32 ptrtoint ([20 x i8]* @global_var_320 to i32), { 1, 0 }
  uselistorder i64 8, { 0, 1, 6, 2, 7, 8, 3, 9, 10, 4, 5, 11 }
  uselistorder i64 0, { 12, 0, 13, 14, 2, 1, 3, 7, 4, 6, 5, 10, 16, 17, 18, 19, 20, 21, 9, 8, 23, 15, 11, 24, 22 }
  uselistorder i64* (i32, i32)* @calloc, { 1, 0, 2 }
  uselistorder i32 8, { 1, 0 }
  uselistorder label %dec_label_pc_1943, { 1, 0 }
  uselistorder label %dec_label_pc_1912.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_191f, { 1, 0 }
  uselistorder label %dec_label_pc_1876, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1a30:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !188

; uselistorder directives
  uselistorder i32 1, { 1, 5, 4, 3, 2, 7, 6, 10, 9, 8, 11, 14, 13, 12, 0, 16, 15 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @calloc(i32, i32) local_unnamed_addr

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
!28 = !{i64 4802}
!29 = !{i64 4805}
!30 = !{i64 4776}
!31 = !{i64 4779}
!32 = !{i64 4619}
!33 = !{i64 4637}
!34 = !{i64 4641}
!35 = !{i64 4644}
!36 = !{i64 4648}
!37 = !{i64 4650}
!38 = !{i64 4667}
!39 = !{i64 4672}
!40 = !{i64 4723}
!41 = !{i64 4725}
!42 = !{i64 4742}
!43 = !{i64 4747}
!44 = !{i64 4764}
!45 = !{i64 4790}
!46 = !{i64 4604}
!47 = !{i64 4616}
!48 = !{i64 4814}
!49 = !{i64 4815}
!50 = !{i64 4830}
!51 = !{i64 4836}
!52 = !{i64 4838}
!53 = !{i64 4850}
!54 = !{i64 4853}
!55 = !{i64 4865}
!56 = !{i64 4868}
!57 = !{i64 4871}
!58 = !{i64 4878}
!59 = !{i64 4884}
!60 = !{i64 4931}
!61 = !{i64 4935}
!62 = !{i64 4937}
!63 = !{i64 4994}
!64 = !{i64 5053}
!65 = !{i64 5077}
!66 = !{i64 5099}
!67 = !{i64 5106}
!68 = !{i64 5128}
!69 = !{i64 5154}
!70 = !{i64 5157}
!71 = !{i64 5150}
!72 = !{i64 5162}
!73 = !{i64 5163}
!74 = !{i64 5931}
!75 = !{i64 5934}
!76 = !{i64 5915}
!77 = !{i64 5918}
!78 = !{i64 5243}
!79 = !{i64 5250}
!80 = !{i64 5256}
!81 = !{i64 5306}
!82 = !{i64 5310}
!83 = !{i64 5312}
!84 = !{i64 5363}
!85 = !{i64 5367}
!86 = !{i64 5369}
!87 = !{i64 5432}
!88 = !{i64 5482}
!89 = !{i64 5486}
!90 = !{i64 5488}
!91 = !{i64 5539}
!92 = !{i64 5543}
!93 = !{i64 5545}
!94 = !{i64 5608}
!95 = !{i64 5634}
!96 = !{i64 5659}
!97 = !{i64 5663}
!98 = !{i64 5665}
!99 = !{i64 5691}
!100 = !{i64 5716}
!101 = !{i64 5720}
!102 = !{i64 5722}
!103 = !{i64 5785}
!104 = !{i64 5811}
!105 = !{i64 5836}
!106 = !{i64 5840}
!107 = !{i64 5842}
!108 = !{i64 5868}
!109 = !{i64 5893}
!110 = !{i64 5897}
!111 = !{i64 5899}
!112 = !{i64 5210}
!113 = !{i64 5225}
!114 = !{i64 5946}
!115 = !{i64 5947}
!116 = !{i64 5969}
!117 = !{i64 5974}
!118 = !{i64 5975}
!119 = !{i64 5981}
!120 = !{i64 5986}
!121 = !{i64 5987}
!122 = !{i64 5993}
!123 = !{i64 5995}
!124 = !{i64 6000}
!125 = !{i64 6001}
!126 = !{i64 6007}
!127 = !{i64 6012}
!128 = !{i64 6013}
!129 = !{i64 6016}
!130 = !{i64 6024}
!131 = !{i64 6036}
!132 = !{i64 6039}
!133 = !{i64 6045}
!134 = !{i64 6057}
!135 = !{i64 6061}
!136 = !{i64 6064}
!137 = !{i64 6068}
!138 = !{i64 6121}
!139 = !{i64 6123}
!140 = !{i64 6070}
!141 = !{i64 6132}
!142 = !{i64 6141}
!143 = !{i64 6144}
!144 = !{i64 6145}
!145 = !{i64 6168}
!146 = !{i64 6191}
!147 = !{i64 6203}
!148 = !{i64 6217}
!149 = !{i64 6222}
!150 = !{i64 6236}
!151 = !{i64 6282}
!152 = !{i64 6300}
!153 = !{i64 6304}
!154 = !{i64 6311}
!155 = !{i64 6333}
!156 = !{i64 6355}
!157 = !{i64 6362}
!158 = !{i64 6385}
!159 = !{i64 6407}
!160 = !{i64 6410}
!161 = !{i64 6425}
!162 = !{i64 6442}
!163 = !{i64 6267}
!164 = !{i64 6279}
!165 = !{i64 6484}
!166 = !{i64 6495}
!167 = !{i64 6505}
!168 = !{i64 6509}
!169 = !{i64 6512}
!170 = !{i64 6514}
!171 = !{i64 6517}
!172 = !{i64 6519}
!173 = !{i64 6527}
!174 = !{i64 6560}
!175 = !{i64 6565}
!176 = !{i64 6587}
!177 = !{i64 6592}
!178 = !{i64 6595}
!179 = !{i64 6599}
!180 = !{i64 6622}
!181 = !{i64 6641}
!182 = !{i64 6653}
!183 = !{i64 6656}
!184 = !{i64 6662}
!185 = !{i64 6678}
!186 = !{i64 6687}
!187 = !{i64 6702}
!188 = !{i64 6716}
