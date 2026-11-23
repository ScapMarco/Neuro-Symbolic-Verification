source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [23 x i8] c"\0A+---+---+---+---+---+\00"
@global_var_201f = constant [7 x i8] c" %2d |\00"
@global_var_2026 = constant [5 x i8] c" ? |\00"
@global_var_202b = constant [13 x i8] c"\0AGuess #%d: \00"
@global_var_2038 = constant [51 x i8] c"\0AEnter row and column of first guess (0-indexed): \00"
@global_var_206b = constant [6 x i8] c"%d %d\00"
@global_var_2071 = constant [26 x i8] c"Invalid guess, try again.\00"
@global_var_2090 = constant [50 x i8] c"That square has already been revealed, try again.\00"
@global_var_20c2 = constant [29 x i8] c"\0AAfter revealing the square:\00"
@global_var_20e0 = constant [52 x i8] c"\0AEnter row and column of second guess (0-indexed): \00"
@global_var_2114 = constant [28 x i8] c"\0ASorry, those do not match!\00"
@global_var_2130 = constant [20 x i8] c"\0AYou found a match!\00"
@global_var_2148 = constant [42 x i8] c"\0ACongratulations, you won in %d guesses!\0A\00"
@global_var_2178 = constant [31 x i8] c"\0A\0AWelcome to the Memory Game!\0A\00"
@global_var_2198 = constant [35 x i8] c"Enter number of rows and columns: \00"
@global_var_21c0 = constant [47 x i8] c"\0AStarting game with %d rows and %d columns...\0A\00"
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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10e0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10e0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10f0(i32 %c) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1130(i32 %seed) local_unnamed_addr {
dec_label_pc_1130:
  call void @srand(i32 %seed), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1140(i32* %timer) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @time(i32* %timer), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @rand(), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 6478, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @shuffle(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1269:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !33
  %1 = trunc i64 %0 to i32, !insn.addr !34
  %2 = icmp sgt i32 %1, 0, !insn.addr !35
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !35
  br i1 %2, label %dec_label_pc_1285.lr.ph, label %dec_label_pc_12fc, !insn.addr !35

dec_label_pc_1285.lr.ph:                          ; preds = %dec_label_pc_1269
  %3 = and i64 %0, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1285

dec_label_pc_1285:                                ; preds = %dec_label_pc_1285, %dec_label_pc_1285.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = call i32 @rand(), !insn.addr !36
  %5 = ashr i32 %4, 31, !insn.addr !37
  %6 = zext i32 %4 to i64, !insn.addr !38
  %7 = zext i32 %5 to i64, !insn.addr !38
  %8 = mul i64 %7, 4294967296, !insn.addr !38
  %9 = or i64 %8, %6, !insn.addr !38
  %10 = srem i64 %9, %3, !insn.addr !38
  %11 = mul i64 %indvars.iv.reload, 4, !insn.addr !39
  %12 = add i64 %11, %arg1, !insn.addr !40
  %13 = inttoptr i64 %12 to i32*, !insn.addr !41
  %14 = load i32, i32* %13, align 4, !insn.addr !41
  %sext2 = mul i64 %10, 4294967296
  %15 = ashr exact i64 %sext2, 30, !insn.addr !42
  %16 = add i64 %15, %arg1, !insn.addr !43
  %17 = inttoptr i64 %16 to i32*, !insn.addr !44
  %18 = load i32, i32* %17, align 4, !insn.addr !44
  store i32 %18, i32* %13, align 4, !insn.addr !45
  store i32 %14, i32* %17, align 4, !insn.addr !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !35
  store i64 %3, i64* %storemerge.lcssa.reg2mem, !insn.addr !35
  br i1 %exitcond, label %dec_label_pc_12fc, label %dec_label_pc_1285, !insn.addr !35

dec_label_pc_12fc:                                ; preds = %dec_label_pc_1285, %dec_label_pc_1269
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !47

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @printBoard(i64 %arg1, i32 %arg2, i32 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1300:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv5.reg2mem = alloca i64, !insn.addr !48
  %0 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !49
  %1 = icmp sgt i32 %arg2, 0, !insn.addr !50
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !50
  br i1 %1, label %dec_label_pc_1335.lr.ph, label %dec_label_pc_13ee, !insn.addr !50

dec_label_pc_1335.lr.ph:                          ; preds = %dec_label_pc_1300
  %2 = icmp sgt i32 %arg3, 0
  %wide.trip.count = zext i32 %arg3 to i64
  %wide.trip.count7 = zext i32 %arg2 to i64
  store i64 0, i64* %indvars.iv5.reg2mem
  br label %dec_label_pc_1335

dec_label_pc_1335:                                ; preds = %dec_label_pc_13cf, %dec_label_pc_1335.lr.ph
  %indvars.iv5.reload = load i64, i64* %indvars.iv5.reg2mem
  %3 = call i32 @putchar(i32 124), !insn.addr !51
  br i1 %2, label %dec_label_pc_1348.lr.ph, label %dec_label_pc_13cf, !insn.addr !52

dec_label_pc_1348.lr.ph:                          ; preds = %dec_label_pc_1335
  %4 = trunc i64 %indvars.iv5.reload to i32
  %5 = mul i32 %4, %arg3, !insn.addr !53
  %6 = mul i64 %indvars.iv5.reload, 8
  %7 = add i64 %6, %arg1
  %8 = inttoptr i64 %7 to i64*
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1348

dec_label_pc_1348:                                ; preds = %dec_label_pc_13bf, %dec_label_pc_1348.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %9 = trunc i64 %indvars.iv.reload to i32
  %10 = add i32 %5, %9, !insn.addr !54
  %11 = sext i32 %10 to i64, !insn.addr !55
  %12 = mul i64 %11, 4, !insn.addr !56
  %13 = add i64 %12, %arg4, !insn.addr !57
  %14 = inttoptr i64 %13 to i32*, !insn.addr !58
  %15 = load i32, i32* %14, align 4, !insn.addr !58
  %16 = icmp eq i32 %15, 0, !insn.addr !59
  br i1 %16, label %dec_label_pc_13ab, label %dec_label_pc_136d, !insn.addr !60

dec_label_pc_136d:                                ; preds = %dec_label_pc_1348
  %17 = load i64, i64* %8, align 8, !insn.addr !61
  %18 = mul i64 %indvars.iv.reload, 4, !insn.addr !62
  %19 = add i64 %17, %18, !insn.addr !63
  %20 = inttoptr i64 %19 to i32*, !insn.addr !64
  %21 = load i32, i32* %20, align 4, !insn.addr !64
  %22 = zext i32 %21 to i64, !insn.addr !65
  %23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_201f, i64 0, i64 0), i64 %22), !insn.addr !66
  br label %dec_label_pc_13bf, !insn.addr !67

dec_label_pc_13ab:                                ; preds = %dec_label_pc_1348
  %24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2026, i64 0, i64 0)), !insn.addr !68
  br label %dec_label_pc_13bf, !insn.addr !68

dec_label_pc_13bf:                                ; preds = %dec_label_pc_13ab, %dec_label_pc_136d
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !52
  br i1 %exitcond, label %dec_label_pc_13cf, label %dec_label_pc_1348, !insn.addr !52

dec_label_pc_13cf:                                ; preds = %dec_label_pc_13bf, %dec_label_pc_1335
  %25 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !69
  %indvars.iv.next6 = add nuw nsw i64 %indvars.iv5.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next6, %wide.trip.count7
  store i64 %indvars.iv.next6, i64* %indvars.iv5.reg2mem, !insn.addr !50
  store i64 %wide.trip.count7, i64* %storemerge.lcssa.reg2mem, !insn.addr !50
  br i1 %exitcond8, label %dec_label_pc_13ee, label %dec_label_pc_1335, !insn.addr !50

dec_label_pc_13ee:                                ; preds = %dec_label_pc_13cf, %dec_label_pc_1300
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64 %indvars.iv5.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv5.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @playMemoryGame(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13f2:
  %rax.0.reg2mem = alloca i64, !insn.addr !71
  %indvars.iv.reg2mem = alloca i64, !insn.addr !71
  %stack_var_-68.0.lcssa.reg2mem = alloca i64, !insn.addr !71
  %stack_var_-72.0.ph66.reg2mem = alloca i32, !insn.addr !71
  %stack_var_-68.0.ph67.reg2mem = alloca i32, !insn.addr !71
  %stack_var_-68.064.reg2mem = alloca i32, !insn.addr !71
  %stack_var_-80.173.reg2mem = alloca i32, !insn.addr !71
  %indvars.iv84.reg2mem = alloca i64, !insn.addr !71
  %stack_var_-80.0.lcssa.reg2mem = alloca i32, !insn.addr !71
  %stack_var_-80.069.reg2mem = alloca i32, !insn.addr !71
  %indvars.iv80.reg2mem = alloca i64, !insn.addr !71
  %indvars.iv88.reg2mem = alloca i64, !insn.addr !71
  %indvars.iv90.reg2mem = alloca i64, !insn.addr !71
  %stack_var_-100 = alloca i64, align 8
  %stack_var_-96 = alloca i64, align 8
  %stack_var_-108 = alloca i64, align 8
  %stack_var_-104 = alloca i64, align 8
  %sext = mul i64 %arg1, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !72
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %arg1.tr = trunc i64 %arg1 to i32
  %2 = mul i32 %arg1.tr, 8, !insn.addr !74
  %3 = call i64* @malloc(i32 %2), !insn.addr !74
  %4 = ptrtoint i64* %3 to i64, !insn.addr !74
  %5 = trunc i64 %0 to i32, !insn.addr !75
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %dec_label_pc_1432.lr.ph, label %dec_label_pc_1468, !insn.addr !76

dec_label_pc_1432.lr.ph:                          ; preds = %dec_label_pc_13f2
  %arg2.tr = trunc i64 %arg2 to i32
  %7 = mul i32 %arg2.tr, 4, !insn.addr !77
  %wide.trip.count92 = and i64 %0, 4294967295
  store i64 0, i64* %indvars.iv90.reg2mem
  br label %dec_label_pc_1432

dec_label_pc_1432:                                ; preds = %dec_label_pc_1432, %dec_label_pc_1432.lr.ph
  %indvars.iv90.reload = load i64, i64* %indvars.iv90.reg2mem
  %8 = mul i64 %indvars.iv90.reload, 8, !insn.addr !78
  %9 = add i64 %8, %4, !insn.addr !79
  %10 = call i64* @malloc(i32 %7), !insn.addr !77
  %11 = ptrtoint i64* %10 to i64, !insn.addr !77
  %12 = inttoptr i64 %9 to i64*, !insn.addr !80
  store i64 %11, i64* %12, align 8, !insn.addr !80
  %indvars.iv.next91 = add nuw nsw i64 %indvars.iv90.reload, 1
  %exitcond93 = icmp eq i64 %indvars.iv.next91, %wide.trip.count92
  store i64 %indvars.iv.next91, i64* %indvars.iv90.reg2mem, !insn.addr !76
  br i1 %exitcond93, label %dec_label_pc_1468, label %dec_label_pc_1432, !insn.addr !76

dec_label_pc_1468:                                ; preds = %dec_label_pc_1432, %dec_label_pc_13f2
  %sext4 = mul i64 %arg2, 4294967296
  %13 = ashr exact i64 %sext4, 32, !insn.addr !81
  %14 = mul nsw i64 %13, %0, !insn.addr !82
  %.tr = trunc i64 %14 to i32
  %15 = mul i32 %.tr, 4, !insn.addr !83
  %16 = call i64* @malloc(i32 %15), !insn.addr !83
  %17 = icmp slt i32 %.tr, 0
  %18 = zext i1 %17 to i32, !insn.addr !84
  %19 = add i32 %18, %.tr, !insn.addr !85
  %20 = ashr i32 %19, 1, !insn.addr !86
  %21 = mul i32 %20, 4, !insn.addr !87
  %22 = call i64* @malloc(i32 %21), !insn.addr !88
  %23 = ptrtoint i64* %22 to i64, !insn.addr !88
  %24 = icmp sgt i32 %19, 1, !insn.addr !89
  br i1 %24, label %dec_label_pc_14b2.lr.ph, label %dec_label_pc_14ff, !insn.addr !89

dec_label_pc_14b2.lr.ph:                          ; preds = %dec_label_pc_1468
  %25 = sext i32 %20 to i64
  store i64 0, i64* %indvars.iv88.reg2mem
  br label %dec_label_pc_14b2

dec_label_pc_14b2:                                ; preds = %dec_label_pc_14b2.lr.ph, %dec_label_pc_14b2
  %indvars.iv88.reload = load i64, i64* %indvars.iv88.reg2mem
  %26 = mul i64 %indvars.iv88.reload, 4, !insn.addr !90
  %27 = add i64 %26, %23, !insn.addr !91
  %28 = mul nuw nsw i64 %indvars.iv88.reload, 1717986919, !insn.addr !92
  %29 = udiv i64 %28, 17179869184, !insn.addr !93
  %30 = trunc i64 %29 to i32
  %31 = trunc i64 %indvars.iv88.reload to i32
  %32 = ashr i32 %31, 31, !insn.addr !94
  %33 = sub nsw i32 %30, %32, !insn.addr !95
  %34 = mul i32 %33, -10
  %35 = add i32 %34, %31, !insn.addr !96
  %36 = inttoptr i64 %27 to i32*, !insn.addr !97
  store i32 %35, i32* %36, align 4, !insn.addr !97
  %indvars.iv.next89 = add nuw nsw i64 %indvars.iv88.reload, 1
  %37 = icmp slt i64 %indvars.iv.next89, %25, !insn.addr !89
  store i64 %indvars.iv.next89, i64* %indvars.iv88.reg2mem, !insn.addr !89
  br i1 %37, label %dec_label_pc_14b2, label %dec_label_pc_14ff, !insn.addr !89

dec_label_pc_14ff:                                ; preds = %dec_label_pc_14b2, %dec_label_pc_1468
  %38 = ptrtoint i64* %16 to i64, !insn.addr !83
  %39 = zext i32 %20 to i64, !insn.addr !98
  %40 = call i64 @shuffle(i64 %23, i64 %39), !insn.addr !99
  br i1 %6, label %dec_label_pc_1591.preheader.lr.ph, label %dec_label_pc_18b2.preheader, !insn.addr !100

dec_label_pc_1591.preheader.lr.ph:                ; preds = %dec_label_pc_14ff
  %41 = trunc i64 %13 to i32, !insn.addr !101
  %42 = icmp sgt i32 %41, 0, !insn.addr !102
  %wide.trip.count82 = and i64 %13, 4294967295
  %wide.trip.count86 = and i64 %0, 4294967295
  store i64 0, i64* %indvars.iv84.reg2mem
  store i32 0, i32* %stack_var_-80.173.reg2mem
  br label %dec_label_pc_1591.preheader

dec_label_pc_1529:                                ; preds = %dec_label_pc_1529, %dec_label_pc_1529.lr.ph
  %stack_var_-80.069.reload = load i32, i32* %stack_var_-80.069.reg2mem
  %indvars.iv80.reload = load i64, i64* %indvars.iv80.reg2mem
  %43 = icmp slt i32 %stack_var_-80.069.reload, 0
  %44 = zext i1 %43 to i32, !insn.addr !103
  %45 = add i32 %stack_var_-80.069.reload, %44, !insn.addr !104
  %46 = ashr i32 %45, 1, !insn.addr !105
  %47 = sext i32 %46 to i64, !insn.addr !106
  %48 = mul i64 %47, 4, !insn.addr !107
  %49 = add i64 %48, %23, !insn.addr !108
  %50 = load i64, i64* %63, align 8, !insn.addr !109
  %51 = mul i64 %indvars.iv80.reload, 4, !insn.addr !110
  %52 = add i64 %50, %51, !insn.addr !111
  %53 = inttoptr i64 %49 to i32*, !insn.addr !112
  %54 = load i32, i32* %53, align 4, !insn.addr !112
  %55 = inttoptr i64 %52 to i32*, !insn.addr !113
  store i32 %54, i32* %55, align 4, !insn.addr !113
  %56 = sext i32 %stack_var_-80.069.reload to i64, !insn.addr !114
  %57 = mul i64 %56, 4, !insn.addr !115
  %58 = add i64 %57, %38, !insn.addr !116
  %59 = inttoptr i64 %58 to i32*, !insn.addr !117
  store i32 0, i32* %59, align 4, !insn.addr !117
  %indvars.iv.next81 = add nuw nsw i64 %indvars.iv80.reload, 1
  %60 = add i32 %stack_var_-80.069.reload, 1, !insn.addr !118
  %exitcond83 = icmp eq i64 %indvars.iv.next81, %wide.trip.count82
  store i64 %indvars.iv.next81, i64* %indvars.iv80.reg2mem, !insn.addr !102
  store i32 %60, i32* %stack_var_-80.069.reg2mem, !insn.addr !102
  store i32 %60, i32* %stack_var_-80.0.lcssa.reg2mem, !insn.addr !102
  br i1 %exitcond83, label %dec_label_pc_1599, label %dec_label_pc_1529, !insn.addr !102

dec_label_pc_1599:                                ; preds = %dec_label_pc_1529, %dec_label_pc_1591.preheader
  %stack_var_-80.0.lcssa.reload = load i32, i32* %stack_var_-80.0.lcssa.reg2mem
  %indvars.iv.next85 = add nuw nsw i64 %indvars.iv84.reload, 1
  %exitcond87 = icmp eq i64 %indvars.iv.next85, %wide.trip.count86
  store i64 %indvars.iv.next85, i64* %indvars.iv84.reg2mem, !insn.addr !100
  store i32 %stack_var_-80.0.lcssa.reload, i32* %stack_var_-80.173.reg2mem, !insn.addr !100
  br i1 %exitcond87, label %dec_label_pc_18b2.preheader, label %dec_label_pc_1591.preheader, !insn.addr !100

dec_label_pc_1591.preheader:                      ; preds = %dec_label_pc_1599, %dec_label_pc_1591.preheader.lr.ph
  %stack_var_-80.173.reload = load i32, i32* %stack_var_-80.173.reg2mem
  %indvars.iv84.reload = load i64, i64* %indvars.iv84.reg2mem
  store i32 %stack_var_-80.173.reload, i32* %stack_var_-80.0.lcssa.reg2mem, !insn.addr !102
  br i1 %42, label %dec_label_pc_1529.lr.ph, label %dec_label_pc_1599, !insn.addr !102

dec_label_pc_1529.lr.ph:                          ; preds = %dec_label_pc_1591.preheader
  %61 = mul i64 %indvars.iv84.reload, 8, !insn.addr !119
  %62 = add i64 %61, %4, !insn.addr !120
  %63 = inttoptr i64 %62 to i64*, !insn.addr !109
  store i64 0, i64* %indvars.iv80.reg2mem
  store i32 %stack_var_-80.173.reload, i32* %stack_var_-80.069.reg2mem
  br label %dec_label_pc_1529

dec_label_pc_18b2.preheader:                      ; preds = %dec_label_pc_1599, %dec_label_pc_14ff
  %64 = and i64 %14, 4294967295, !insn.addr !121
  %65 = icmp eq i64 %64, 0, !insn.addr !122
  store i64 0, i64* %stack_var_-68.0.lcssa.reg2mem, !insn.addr !122
  br i1 %65, label %dec_label_pc_18c2, label %dec_label_pc_15bc.lr.ph.lr.ph, !insn.addr !122

dec_label_pc_15bc.lr.ph.lr.ph:                    ; preds = %dec_label_pc_18b2.preheader
  %66 = trunc i64 %13 to i32
  store i32 0, i32* %stack_var_-68.0.ph67.reg2mem
  store i32 0, i32* %stack_var_-72.0.ph66.reg2mem
  br label %dec_label_pc_15bc.lr.ph

dec_label_pc_15bc:                                ; preds = %dec_label_pc_18b2.backedge, %dec_label_pc_15bc.lr.ph
  %stack_var_-68.064.reload = load i32, i32* %stack_var_-68.064.reg2mem
  %67 = add i32 %stack_var_-68.064.reload, 1, !insn.addr !123
  %68 = zext i32 %67 to i64
  %69 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_202b, i64 0, i64 0), i64 %68), !insn.addr !124
  %70 = call i64 @printBoard(i64 %4, i32 %5, i32 %66, i64 %38), !insn.addr !125
  %71 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([51 x i8], [51 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !126
  %72 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_206b, i64 0, i64 0), i64* nonnull %stack_var_-108, i64* nonnull %stack_var_-104), !insn.addr !127
  %73 = load i64, i64* %stack_var_-108, align 8, !insn.addr !128
  %74 = trunc i64 %73 to i32, !insn.addr !129
  %75 = icmp sgt i32 %74, -1, !insn.addr !129
  %76 = and i64 %73, 4294967295, !insn.addr !130
  %77 = icmp sgt i64 %0, %76, !insn.addr !131
  %or.cond = icmp eq i1 %75, %77
  br i1 %or.cond, label %dec_label_pc_1631, label %dec_label_pc_1640, !insn.addr !132

dec_label_pc_1631:                                ; preds = %dec_label_pc_15bc
  %78 = load i64, i64* %stack_var_-104, align 8, !insn.addr !133
  %79 = trunc i64 %78 to i32, !insn.addr !134
  %80 = icmp sgt i32 %79, -1, !insn.addr !134
  %81 = and i64 %78, 4294967295, !insn.addr !135
  %82 = icmp sgt i64 %13, %81, !insn.addr !136
  %or.cond56 = icmp eq i1 %80, %82
  br i1 %or.cond56, label %dec_label_pc_1654, label %dec_label_pc_1640, !insn.addr !137

dec_label_pc_1640:                                ; preds = %dec_label_pc_1631, %dec_label_pc_15bc
  %83 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2071, i64 0, i64 0)), !insn.addr !138
  br label %dec_label_pc_18b2.backedge, !insn.addr !139

dec_label_pc_18b2.backedge:                       ; preds = %dec_label_pc_1640, %dec_label_pc_1679, %dec_label_pc_172c, %dec_label_pc_178e, %dec_label_pc_1844
  store i32 %67, i32* %stack_var_-68.064.reg2mem
  br label %dec_label_pc_15bc

dec_label_pc_1654:                                ; preds = %dec_label_pc_1631
  %sext15 = mul i64 %73, 4294967296
  %84 = ashr exact i64 %sext15, 32, !insn.addr !140
  %85 = mul nsw i64 %84, %13, !insn.addr !140
  %86 = add i64 %78, %85, !insn.addr !141
  %sext17 = mul i64 %86, 4294967296
  %87 = ashr exact i64 %sext17, 30, !insn.addr !142
  %88 = add i64 %87, %38, !insn.addr !143
  %89 = inttoptr i64 %88 to i32*, !insn.addr !144
  %90 = load i32, i32* %89, align 4, !insn.addr !144
  %91 = icmp eq i32 %90, 0, !insn.addr !145
  br i1 %91, label %dec_label_pc_168d, label %dec_label_pc_1679, !insn.addr !146

dec_label_pc_1679:                                ; preds = %dec_label_pc_1654
  %92 = call i32 @puts(i8* getelementptr inbounds ([50 x i8], [50 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !147
  br label %dec_label_pc_18b2.backedge, !insn.addr !148

dec_label_pc_168d:                                ; preds = %dec_label_pc_1654
  store i32 1, i32* %89, align 4, !insn.addr !149
  %93 = call i32 @puts(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_20c2, i64 0, i64 0)), !insn.addr !150
  %94 = call i64 @printBoard(i64 %4, i32 %5, i32 %66, i64 %38), !insn.addr !151
  %95 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([52 x i8], [52 x i8]* @global_var_20e0, i64 0, i64 0)), !insn.addr !152
  %96 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_206b, i64 0, i64 0), i64* nonnull %stack_var_-100, i64* nonnull %stack_var_-96), !insn.addr !153
  %97 = load i64, i64* %stack_var_-100, align 8, !insn.addr !154
  %98 = trunc i64 %97 to i32, !insn.addr !155
  %99 = icmp sgt i32 %98, -1, !insn.addr !155
  %100 = and i64 %97, 4294967295, !insn.addr !156
  %101 = icmp sgt i64 %0, %100, !insn.addr !157
  %or.cond58 = icmp eq i1 %99, %101
  br i1 %or.cond58, label %dec_label_pc_171d, label %dec_label_pc_172c, !insn.addr !158

dec_label_pc_171d:                                ; preds = %dec_label_pc_168d
  %102 = load i64, i64* %stack_var_-96, align 8, !insn.addr !159
  %103 = trunc i64 %102 to i32, !insn.addr !160
  %104 = icmp sgt i32 %103, -1, !insn.addr !160
  %105 = and i64 %102, 4294967295, !insn.addr !161
  %106 = icmp sgt i64 %13, %105, !insn.addr !162
  %or.cond60 = icmp eq i1 %104, %106
  br i1 %or.cond60, label %dec_label_pc_1769, label %dec_label_pc_172c, !insn.addr !163

dec_label_pc_172c:                                ; preds = %dec_label_pc_171d, %dec_label_pc_168d
  %107 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2071, i64 0, i64 0)), !insn.addr !164
  %108 = load i64, i64* %stack_var_-108, align 8, !insn.addr !165
  %sext23 = mul i64 %108, 4294967296
  %109 = ashr exact i64 %sext23, 32, !insn.addr !166
  %110 = mul nsw i64 %109, %13, !insn.addr !166
  %111 = load i64, i64* %stack_var_-104, align 8, !insn.addr !167
  %112 = add i64 %110, %111, !insn.addr !168
  %sext25 = mul i64 %112, 4294967296
  %113 = ashr exact i64 %sext25, 30, !insn.addr !169
  %114 = add i64 %113, %38, !insn.addr !170
  %115 = inttoptr i64 %114 to i32*, !insn.addr !171
  store i32 0, i32* %115, align 4, !insn.addr !171
  br label %dec_label_pc_18b2.backedge, !insn.addr !172

dec_label_pc_1769:                                ; preds = %dec_label_pc_171d
  %sext26 = mul i64 %97, 4294967296
  %116 = ashr exact i64 %sext26, 32, !insn.addr !173
  %117 = mul nsw i64 %116, %13, !insn.addr !173
  %118 = add i64 %102, %117, !insn.addr !174
  %sext28 = mul i64 %118, 4294967296
  %119 = ashr exact i64 %sext28, 30, !insn.addr !175
  %120 = add i64 %119, %38, !insn.addr !176
  %121 = inttoptr i64 %120 to i32*, !insn.addr !177
  %122 = load i32, i32* %121, align 4, !insn.addr !177
  %123 = icmp eq i32 %122, 0, !insn.addr !178
  br i1 %123, label %dec_label_pc_17cb, label %dec_label_pc_178e, !insn.addr !179

dec_label_pc_178e:                                ; preds = %dec_label_pc_1769
  %124 = call i32 @puts(i8* getelementptr inbounds ([50 x i8], [50 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !180
  %125 = load i64, i64* %stack_var_-108, align 8, !insn.addr !181
  %sext29 = mul i64 %125, 4294967296
  %126 = ashr exact i64 %sext29, 32, !insn.addr !182
  %127 = mul nsw i64 %126, %13, !insn.addr !182
  %128 = load i64, i64* %stack_var_-104, align 8, !insn.addr !183
  %129 = add i64 %127, %128, !insn.addr !184
  %sext31 = mul i64 %129, 4294967296
  %130 = ashr exact i64 %sext31, 30, !insn.addr !185
  %131 = add i64 %130, %38, !insn.addr !186
  %132 = inttoptr i64 %131 to i32*, !insn.addr !187
  store i32 0, i32* %132, align 4, !insn.addr !187
  br label %dec_label_pc_18b2.backedge, !insn.addr !188

dec_label_pc_17cb:                                ; preds = %dec_label_pc_1769
  store i32 1, i32* %121, align 4, !insn.addr !189
  %133 = load i64, i64* %stack_var_-108, align 8, !insn.addr !190
  %sext35 = mul i64 %133, 4294967296
  %134 = ashr exact i64 %sext35, 29, !insn.addr !191
  %135 = add i64 %134, %4, !insn.addr !192
  %136 = inttoptr i64 %135 to i64*, !insn.addr !193
  %137 = load i64, i64* %136, align 8, !insn.addr !193
  %138 = load i64, i64* %stack_var_-104, align 8, !insn.addr !194
  %sext36 = mul i64 %138, 4294967296
  %139 = ashr exact i64 %sext36, 30, !insn.addr !195
  %140 = add i64 %139, %137, !insn.addr !196
  %141 = inttoptr i64 %140 to i32*, !insn.addr !197
  %142 = load i32, i32* %141, align 4, !insn.addr !197
  %143 = load i64, i64* %stack_var_-100, align 8, !insn.addr !198
  %sext37 = mul i64 %143, 4294967296
  %144 = ashr exact i64 %sext37, 29, !insn.addr !199
  %145 = add i64 %144, %4, !insn.addr !200
  %146 = inttoptr i64 %145 to i64*, !insn.addr !201
  %147 = load i64, i64* %146, align 8, !insn.addr !201
  %148 = load i64, i64* %stack_var_-96, align 8, !insn.addr !202
  %sext38 = mul i64 %148, 4294967296
  %149 = ashr exact i64 %sext38, 30, !insn.addr !203
  %150 = add i64 %149, %147, !insn.addr !204
  %151 = inttoptr i64 %150 to i32*, !insn.addr !205
  %152 = load i32, i32* %151, align 4, !insn.addr !205
  %153 = icmp eq i32 %142, %152, !insn.addr !206
  br i1 %153, label %dec_label_pc_18a3, label %dec_label_pc_1844, !insn.addr !207

dec_label_pc_1844:                                ; preds = %dec_label_pc_17cb
  %154 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2114, i64 0, i64 0)), !insn.addr !208
  %155 = load i64, i64* %stack_var_-100, align 8, !insn.addr !209
  %sext39 = mul i64 %155, 4294967296
  %156 = ashr exact i64 %sext39, 32, !insn.addr !210
  %157 = mul nsw i64 %156, %13, !insn.addr !210
  %158 = load i64, i64* %stack_var_-96, align 8, !insn.addr !211
  %159 = add i64 %157, %158, !insn.addr !212
  %sext41 = mul i64 %159, 4294967296
  %160 = ashr exact i64 %sext41, 30, !insn.addr !213
  %161 = add i64 %160, %38, !insn.addr !214
  %162 = inttoptr i64 %161 to i32*, !insn.addr !215
  store i32 0, i32* %162, align 4, !insn.addr !215
  %163 = load i64, i64* %stack_var_-108, align 8, !insn.addr !216
  %sext42 = mul i64 %163, 4294967296
  %164 = ashr exact i64 %sext42, 32, !insn.addr !217
  %165 = mul nsw i64 %164, %13, !insn.addr !217
  %166 = load i64, i64* %stack_var_-104, align 8, !insn.addr !218
  %167 = add i64 %165, %166, !insn.addr !219
  %sext44 = mul i64 %167, 4294967296
  %168 = ashr exact i64 %sext44, 30, !insn.addr !220
  %169 = add i64 %168, %38, !insn.addr !221
  %170 = inttoptr i64 %169 to i32*, !insn.addr !222
  store i32 0, i32* %170, align 4, !insn.addr !222
  br label %dec_label_pc_18b2.backedge, !insn.addr !223

dec_label_pc_18a3:                                ; preds = %dec_label_pc_17cb
  %171 = add i32 %stack_var_-72.0.ph66.reload, 2, !insn.addr !224
  %172 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2130, i64 0, i64 0)), !insn.addr !225
  %173 = sext i32 %171 to i64, !insn.addr !122
  %174 = icmp sgt i64 %64, %173, !insn.addr !122
  store i32 %67, i32* %stack_var_-68.0.ph67.reg2mem, !insn.addr !122
  store i32 %171, i32* %stack_var_-72.0.ph66.reg2mem, !insn.addr !122
  store i64 %68, i64* %stack_var_-68.0.lcssa.reg2mem, !insn.addr !122
  br i1 %174, label %dec_label_pc_15bc.lr.ph, label %dec_label_pc_18c2, !insn.addr !122

dec_label_pc_15bc.lr.ph:                          ; preds = %dec_label_pc_15bc.lr.ph.lr.ph, %dec_label_pc_18a3
  %stack_var_-72.0.ph66.reload = load i32, i32* %stack_var_-72.0.ph66.reg2mem
  %stack_var_-68.0.ph67.reload = load i32, i32* %stack_var_-68.0.ph67.reg2mem
  store i32 %stack_var_-68.0.ph67.reload, i32* %stack_var_-68.064.reg2mem
  br label %dec_label_pc_15bc

dec_label_pc_18c2:                                ; preds = %dec_label_pc_18a3, %dec_label_pc_18b2.preheader
  %stack_var_-68.0.lcssa.reload = load i64, i64* %stack_var_-68.0.lcssa.reg2mem
  %175 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2148, i64 0, i64 0), i64 %stack_var_-68.0.lcssa.reload), !insn.addr !226
  br i1 %6, label %dec_label_pc_18e4.preheader, label %dec_label_pc_190f, !insn.addr !227

dec_label_pc_18e4.preheader:                      ; preds = %dec_label_pc_18c2
  %wide.trip.count = and i64 %0, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_18e4

dec_label_pc_18e4:                                ; preds = %dec_label_pc_18e4.preheader, %dec_label_pc_18e4
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %176 = mul i64 %indvars.iv.reload, 8, !insn.addr !228
  %177 = add i64 %176, %4, !insn.addr !229
  %178 = inttoptr i64 %177 to i64*, !insn.addr !230
  %179 = load i64, i64* %178, align 8, !insn.addr !230
  %180 = inttoptr i64 %179 to i64*, !insn.addr !231
  call void @free(i64* %180), !insn.addr !231
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !227
  br i1 %exitcond, label %dec_label_pc_190f, label %dec_label_pc_18e4, !insn.addr !227

dec_label_pc_190f:                                ; preds = %dec_label_pc_18e4, %dec_label_pc_18c2
  call void @free(i64* %3), !insn.addr !232
  call void @free(i64* %16), !insn.addr !233
  call void @free(i64* %22), !insn.addr !234
  %181 = call i64 @__readfsqword(i64 40), !insn.addr !235
  %182 = icmp eq i64 %1, %181, !insn.addr !235
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !236
  br i1 %182, label %dec_label_pc_1948, label %dec_label_pc_1943, !insn.addr !236

dec_label_pc_1943:                                ; preds = %dec_label_pc_190f
  call void @__stack_chk_fail(), !insn.addr !237
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !237
  br label %dec_label_pc_1948, !insn.addr !237

dec_label_pc_1948:                                ; preds = %dec_label_pc_1943, %dec_label_pc_190f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !238

; uselistorder directives
  uselistorder i64 %64, { 1, 0 }
  uselistorder i64 %indvars.iv84.reload, { 1, 0 }
  uselistorder i32 %stack_var_-80.069.reload, { 0, 1, 3, 2 }
  uselistorder i64 %38, { 0, 1, 2, 3, 4, 7, 5, 8, 6 }
  uselistorder i64 %23, { 0, 2, 1 }
  uselistorder i32 %20, { 2, 1, 0 }
  uselistorder i32 %.tr, { 2, 1, 0 }
  uselistorder i64 %13, { 0, 1, 2, 3, 4, 8, 5, 9, 10, 7, 11, 6 }
  uselistorder i64 %4, { 0, 1, 2, 5, 6, 3, 4 }
  uselistorder i64 %0, { 3, 4, 5, 2, 0, 1, 6 }
  uselistorder i64* %stack_var_-104, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64* %stack_var_-108, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64* %stack_var_-96, { 1, 2, 3, 0 }
  uselistorder i64* %stack_var_-100, { 1, 2, 3, 0 }
  uselistorder i64* %indvars.iv90.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv88.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv80.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-80.069.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-80.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-68.064.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 2, 1, 3, 0, 4 }
  uselistorder i64 (i64, i32, i32, i64)* @printBoard, { 1, 0 }
  uselistorder i64 1, { 4, 2, 3, 1, 0, 5, 6, 7 }
  uselistorder i32 0, { 10, 11, 12, 13, 14, 15, 0, 1, 16, 3, 2, 5, 4, 6, 17, 7, 8, 9 }
  uselistorder i64* (i32)* @malloc, { 2, 0, 3, 1, 4 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_18e4, { 1, 0 }
  uselistorder label %dec_label_pc_15bc.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_18b2.backedge, { 4, 3, 2, 1, 0 }
  uselistorder label %dec_label_pc_15bc, { 1, 0 }
  uselistorder label %dec_label_pc_1599, { 1, 0 }
  uselistorder label %dec_label_pc_1529, { 1, 0 }
  uselistorder label %dec_label_pc_14b2, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_194e:
  %rax.0.reg2mem = alloca i64, !insn.addr !239
  %stack_var_-20 = alloca i64, align 8
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !240
  %1 = call i32 @time(i32* null), !insn.addr !241
  call void @srand(i32 %1), !insn.addr !242
  %2 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2178, i64 0, i64 0)), !insn.addr !243
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2198, i64 0, i64 0)), !insn.addr !244
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_206b, i64 0, i64 0), i64* nonnull %stack_var_-24, i64* nonnull %stack_var_-20), !insn.addr !245
  %5 = load i64, i64* %stack_var_-20, align 8, !insn.addr !246
  %6 = and i64 %5, 4294967295, !insn.addr !246
  %7 = load i64, i64* %stack_var_-24, align 8, !insn.addr !247
  %8 = and i64 %7, 4294967295, !insn.addr !248
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_21c0, i64 0, i64 0), i64 %8, i64 %6), !insn.addr !249
  %10 = load i64, i64* %stack_var_-20, align 8, !insn.addr !250
  %11 = load i64, i64* %stack_var_-24, align 8, !insn.addr !251
  %12 = and i64 %10, 4294967295, !insn.addr !252
  %13 = and i64 %11, 4294967295, !insn.addr !253
  %14 = call i64 @playMemoryGame(i64 %13, i64 %12), !insn.addr !254
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !255
  %16 = icmp eq i64 %0, %15, !insn.addr !255
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !256
  br i1 %16, label %dec_label_pc_1a00, label %dec_label_pc_19fb, !insn.addr !256

dec_label_pc_19fb:                                ; preds = %dec_label_pc_194e
  call void @__stack_chk_fail(), !insn.addr !257
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !257
  br label %dec_label_pc_1a00, !insn.addr !257

dec_label_pc_1a00:                                ; preds = %dec_label_pc_19fb, %dec_label_pc_194e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !258

; uselistorder directives
  uselistorder i64* %stack_var_-24, { 1, 2, 0 }
  uselistorder i64* %stack_var_-20, { 1, 2, 0 }
  uselistorder i64 4294967295, { 8, 9, 10, 11, 3, 4, 5, 6, 7, 12, 2, 1, 0, 13 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 0, 1, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 7, 6, 0, 5, 4, 1, 3, 2, 8 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 9, 8, 7, 6, 5, 4, 3, 2, 10 }
  uselistorder i64 0, { 0, 16, 17, 18, 19, 20, 21, 1, 2, 40, 41, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 3, 15, 5, 4, 6, 7, 42, 43, 44, 45, 9, 10, 8, 46, 47, 12, 11, 49, 14, 13, 50, 48 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1a04:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !259

; uselistorder directives
  uselistorder i32 1, { 1, 24, 23, 2, 30, 31, 32, 33, 34, 22, 35, 28, 27, 26, 25, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 18, 17, 16, 20, 19, 0, 29, 21 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4729}
!34 = !{i64 4855}
!35 = !{i64 4858}
!36 = !{i64 4741}
!37 = !{i64 4746}
!38 = !{i64 4747}
!39 = !{i64 4758}
!40 = !{i64 4770}
!41 = !{i64 4773}
!42 = !{i64 4783}
!43 = !{i64 4795}
!44 = !{i64 4819}
!45 = !{i64 4821}
!46 = !{i64 4846}
!47 = !{i64 4863}
!48 = !{i64 4864}
!49 = !{i64 4900}
!50 = !{i64 5096}
!51 = !{i64 4922}
!52 = !{i64 5065}
!53 = !{i64 4939}
!54 = !{i64 4948}
!55 = !{i64 4950}
!56 = !{i64 4952}
!57 = !{i64 4964}
!58 = !{i64 4967}
!59 = !{i64 4969}
!60 = !{i64 4971}
!61 = !{i64 4993}
!62 = !{i64 5002}
!63 = !{i64 5006}
!64 = !{i64 5009}
!65 = !{i64 5011}
!66 = !{i64 5028}
!67 = !{i64 5033}
!68 = !{i64 5050}
!69 = !{i64 5081}
!70 = !{i64 5105}
!71 = !{i64 5106}
!72 = !{i64 5119}
!73 = !{i64 5125}
!74 = !{i64 5152}
!75 = !{i64 5219}
!76 = !{i64 5222}
!77 = !{i64 5204}
!78 = !{i64 5185}
!79 = !{i64 5197}
!80 = !{i64 5209}
!81 = !{i64 5122}
!82 = !{i64 5227}
!83 = !{i64 5240}
!84 = !{i64 5258}
!85 = !{i64 5261}
!86 = !{i64 5263}
!87 = !{i64 5273}
!88 = !{i64 5280}
!89 = !{i64 5373}
!90 = !{i64 5303}
!91 = !{i64 5315}
!92 = !{i64 5325}
!93 = !{i64 5332}
!94 = !{i64 5343}
!95 = !{i64 5346}
!96 = !{i64 5357}
!97 = !{i64 5361}
!98 = !{i64 5382}
!99 = !{i64 5387}
!100 = !{i64 5539}
!101 = !{i64 5524}
!102 = !{i64 5527}
!103 = !{i64 5422}
!104 = !{i64 5425}
!105 = !{i64 5427}
!106 = !{i64 5429}
!107 = !{i64 5431}
!108 = !{i64 5443}
!109 = !{i64 5467}
!110 = !{i64 5476}
!111 = !{i64 5480}
!112 = !{i64 5483}
!113 = !{i64 5485}
!114 = !{i64 5490}
!115 = !{i64 5492}
!116 = !{i64 5504}
!117 = !{i64 5507}
!118 = !{i64 5517}
!119 = !{i64 5452}
!120 = !{i64 5464}
!121 = !{i64 6325}
!122 = !{i64 6332}
!123 = !{i64 5564}
!124 = !{i64 5588}
!125 = !{i64 5610}
!126 = !{i64 5630}
!127 = !{i64 5661}
!128 = !{i64 5666}
!129 = !{i64 5669}
!130 = !{i64 5673}
!131 = !{i64 5679}
!132 = !{i64 5671}
!133 = !{i64 5681}
!134 = !{i64 5684}
!135 = !{i64 5688}
!136 = !{i64 5694}
!137 = !{i64 5686}
!138 = !{i64 5706}
!139 = !{i64 5711}
!140 = !{i64 5719}
!141 = !{i64 5728}
!142 = !{i64 5732}
!143 = !{i64 5744}
!144 = !{i64 5747}
!145 = !{i64 5749}
!146 = !{i64 5751}
!147 = !{i64 5763}
!148 = !{i64 5768}
!149 = !{i64 5804}
!150 = !{i64 5824}
!151 = !{i64 5846}
!152 = !{i64 5866}
!153 = !{i64 5897}
!154 = !{i64 5902}
!155 = !{i64 5905}
!156 = !{i64 5909}
!157 = !{i64 5915}
!158 = !{i64 5907}
!159 = !{i64 5917}
!160 = !{i64 5920}
!161 = !{i64 5924}
!162 = !{i64 5930}
!163 = !{i64 5922}
!164 = !{i64 5942}
!165 = !{i64 5947}
!166 = !{i64 5950}
!167 = !{i64 5956}
!168 = !{i64 5959}
!169 = !{i64 5963}
!170 = !{i64 5975}
!171 = !{i64 5978}
!172 = !{i64 5988}
!173 = !{i64 5996}
!174 = !{i64 6005}
!175 = !{i64 6009}
!176 = !{i64 6021}
!177 = !{i64 6024}
!178 = !{i64 6026}
!179 = !{i64 6028}
!180 = !{i64 6040}
!181 = !{i64 6045}
!182 = !{i64 6048}
!183 = !{i64 6054}
!184 = !{i64 6057}
!185 = !{i64 6061}
!186 = !{i64 6073}
!187 = !{i64 6076}
!188 = !{i64 6086}
!189 = !{i64 6122}
!190 = !{i64 6132}
!191 = !{i64 6137}
!192 = !{i64 6149}
!193 = !{i64 6152}
!194 = !{i64 6155}
!195 = !{i64 6161}
!196 = !{i64 6165}
!197 = !{i64 6168}
!198 = !{i64 6170}
!199 = !{i64 6175}
!200 = !{i64 6187}
!201 = !{i64 6190}
!202 = !{i64 6193}
!203 = !{i64 6199}
!204 = !{i64 6203}
!205 = !{i64 6206}
!206 = !{i64 6208}
!207 = !{i64 6210}
!208 = !{i64 6222}
!209 = !{i64 6227}
!210 = !{i64 6230}
!211 = !{i64 6236}
!212 = !{i64 6239}
!213 = !{i64 6243}
!214 = !{i64 6255}
!215 = !{i64 6258}
!216 = !{i64 6264}
!217 = !{i64 6267}
!218 = !{i64 6273}
!219 = !{i64 6276}
!220 = !{i64 6280}
!221 = !{i64 6292}
!222 = !{i64 6295}
!223 = !{i64 6305}
!224 = !{i64 6128}
!225 = !{i64 6317}
!226 = !{i64 6358}
!227 = !{i64 6413}
!228 = !{i64 6377}
!229 = !{i64 6389}
!230 = !{i64 6392}
!231 = !{i64 6398}
!232 = !{i64 6422}
!233 = !{i64 6434}
!234 = !{i64 6446}
!235 = !{i64 6456}
!236 = !{i64 6465}
!237 = !{i64 6467}
!238 = !{i64 6477}
!239 = !{i64 6478}
!240 = !{i64 6490}
!241 = !{i64 6510}
!242 = !{i64 6517}
!243 = !{i64 6532}
!244 = !{i64 6552}
!245 = !{i64 6583}
!246 = !{i64 6588}
!247 = !{i64 6591}
!248 = !{i64 6594}
!249 = !{i64 6611}
!250 = !{i64 6616}
!251 = !{i64 6619}
!252 = !{i64 6622}
!253 = !{i64 6624}
!254 = !{i64 6626}
!255 = !{i64 6640}
!256 = !{i64 6649}
!257 = !{i64 6651}
!258 = !{i64 6657}
!259 = !{i64 6672}
