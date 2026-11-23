source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [31 x i8] c"Congratulations, you have won!\00"
@global_var_2027 = constant [25 x i8] c"Sorry, you have not won.\00"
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1060(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i64* @function_1070(i32 %size) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i64* @malloc(i32 %size), !insn.addr !8
  ret i64* %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 5149, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @generateBingoCard(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1169:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv10.reg2mem = alloca i64, !insn.addr !24
  %.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !25
  %2 = trunc i64 %arg2 to i32, !insn.addr !26
  %sext3 = mul i64 %arg2, 4294967296
  %3 = ashr exact i64 %sext3, 32, !insn.addr !26
  %4 = call i64* @malloc(i32 16), !insn.addr !27
  %5 = ptrtoint i64* %4 to i64, !insn.addr !27
  %6 = add i64 %5, 8, !insn.addr !28
  %7 = inttoptr i64 %6 to i32*, !insn.addr !28
  store i32 %0, i32* %7, align 4, !insn.addr !28
  %8 = add i64 %5, 12, !insn.addr !29
  %9 = inttoptr i64 %8 to i32*, !insn.addr !29
  store i32 %2, i32* %9, align 4, !insn.addr !29
  %10 = mul nsw i64 %3, %1, !insn.addr !30
  %.tr = trunc i64 %10 to i32
  %11 = mul i32 %.tr, 8, !insn.addr !31
  %12 = call i64* @malloc(i32 %11), !insn.addr !31
  %13 = ptrtoint i64* %12 to i64, !insn.addr !31
  store i64 %13, i64* %4, align 8, !insn.addr !32
  %14 = trunc i64 %1 to i32, !insn.addr !33
  %15 = icmp sgt i32 %14, 0, !insn.addr !34
  br i1 %15, label %dec_label_pc_11c6.lr.ph, label %dec_label_pc_122e, !insn.addr !34

dec_label_pc_11c6.lr.ph:                          ; preds = %dec_label_pc_1169
  %16 = trunc i64 %3 to i32, !insn.addr !35
  %17 = icmp sgt i32 %16, 0
  %wide.trip.count = and i64 %3, 4294967295
  %wide.trip.count12 = and i64 %1, 4294967295
  store i64 %13, i64* %.reg2mem
  store i64 0, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_11c6

dec_label_pc_11c6:                                ; preds = %dec_label_pc_1222.dec_label_pc_11c6_crit_edge, %dec_label_pc_11c6.lr.ph
  %indvars.iv10.reload = load i64, i64* %indvars.iv10.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !36
  %18 = mul i64 %indvars.iv10.reload, 8, !insn.addr !37
  %19 = add i64 %18, %.reload, !insn.addr !38
  %20 = call i64* @malloc(i32 %16), !insn.addr !39
  %21 = ptrtoint i64* %20 to i64, !insn.addr !39
  %22 = inttoptr i64 %19 to i64*, !insn.addr !40
  store i64 %21, i64* %22, align 8, !insn.addr !40
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !41
  br i1 %17, label %dec_label_pc_11f4, label %dec_label_pc_1222, !insn.addr !41

dec_label_pc_11f4:                                ; preds = %dec_label_pc_11c6, %dec_label_pc_11f4
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %23 = load i64, i64* %4, align 8, !insn.addr !42
  %24 = add i64 %23, %18, !insn.addr !43
  %25 = inttoptr i64 %24 to i64*, !insn.addr !44
  %26 = load i64, i64* %25, align 8, !insn.addr !44
  %27 = add i64 %26, %indvars.iv.reload, !insn.addr !45
  %28 = inttoptr i64 %27 to i8*, !insn.addr !46
  store i8 32, i8* %28, align 1, !insn.addr !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_1222, label %dec_label_pc_11f4, !insn.addr !41

dec_label_pc_1222:                                ; preds = %dec_label_pc_11f4, %dec_label_pc_11c6
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next11, %wide.trip.count12
  br i1 %exitcond13, label %dec_label_pc_122e, label %dec_label_pc_1222.dec_label_pc_11c6_crit_edge, !insn.addr !34

dec_label_pc_1222.dec_label_pc_11c6_crit_edge:    ; preds = %dec_label_pc_1222
  %.pre = load i64, i64* %4, align 8
  store i64 %.pre, i64* %.reg2mem
  store i64 %indvars.iv.next11, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_11c6

dec_label_pc_122e:                                ; preds = %dec_label_pc_1222, %dec_label_pc_1169
  ret i64 %5, !insn.addr !47

; uselistorder directives
  uselistorder i64 %18, { 1, 0 }
  uselistorder i32 %16, { 1, 0 }
  uselistorder i64 %3, { 1, 2, 0 }
  uselistorder i64 %1, { 1, 2, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv10.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_11f4, { 1, 0 }
}

define i64 @markNumber(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1238:
  %.lcssa.reg2mem = alloca i64, !insn.addr !48
  %storemerge4.reg2mem = alloca i32, !insn.addr !48
  %.reg2mem28 = alloca i64, !insn.addr !48
  %.reg2mem26 = alloca i32, !insn.addr !48
  %.reg2mem24 = alloca i32, !insn.addr !48
  %.reg2mem22 = alloca i32, !insn.addr !48
  %.reg2mem20 = alloca i32, !insn.addr !48
  %.reg2mem18 = alloca i32, !insn.addr !48
  %.reg2mem16 = alloca i32, !insn.addr !48
  %.reg2mem14 = alloca i32, !insn.addr !48
  %storemerge23.reg2mem = alloca i32, !insn.addr !48
  %.reg2mem12 = alloca i64, !insn.addr !48
  %.reg2mem = alloca i32, !insn.addr !48
  %0 = add i64 %arg1, 8, !insn.addr !49
  %1 = inttoptr i64 %0 to i32*, !insn.addr !49
  %2 = load i32, i32* %1, align 4, !insn.addr !49
  %3 = icmp eq i32 %2, 0, !insn.addr !50
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !50
  br i1 %3, label %dec_label_pc_12c4, label %dec_label_pc_12a8.preheader.lr.ph, !insn.addr !50

dec_label_pc_12a8.preheader.lr.ph:                ; preds = %dec_label_pc_1238
  %4 = add i64 %arg1, 12, !insn.addr !51
  %5 = inttoptr i64 %4 to i32*, !insn.addr !51
  %6 = trunc i64 %arg2 to i8
  %.pre = load i32, i32* %5, align 4
  store i32 %2, i32* %.reg2mem22
  store i32 %.pre, i32* %.reg2mem24
  store i32 %.pre, i32* %.reg2mem26
  store i64 0, i64* %.reg2mem28
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_12a8.preheader

dec_label_pc_125b:                                ; preds = %dec_label_pc_125b.lr.ph, %dec_label_pc_12a4
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload13 = load i64, i64* %.reg2mem12
  %.reload = load i32, i32* %.reg2mem
  %7 = load i64, i64* %24, align 8, !insn.addr !52
  %8 = add i64 %7, %.reload13, !insn.addr !53
  %9 = inttoptr i64 %8 to i8*, !insn.addr !54
  %10 = load i8, i8* %9, align 1, !insn.addr !54
  %11 = icmp eq i8 %10, %6, !insn.addr !55
  %12 = icmp eq i1 %11, false, !insn.addr !56
  store i32 %.reload, i32* %.reg2mem14, !insn.addr !56
  br i1 %12, label %dec_label_pc_12a4, label %dec_label_pc_1282, !insn.addr !56

dec_label_pc_1282:                                ; preds = %dec_label_pc_125b
  store i8 88, i8* %9, align 1, !insn.addr !57
  %.pre6 = load i32, i32* %5, align 4
  store i32 %.pre6, i32* %.reg2mem14, !insn.addr !57
  br label %dec_label_pc_12a4, !insn.addr !57

dec_label_pc_12a4:                                ; preds = %dec_label_pc_1282, %dec_label_pc_125b
  %.reload15 = load i32, i32* %.reg2mem14, !insn.addr !51
  %13 = add i32 %storemerge23.reload, 1, !insn.addr !58
  %14 = zext i32 %.reload15 to i64, !insn.addr !51
  %15 = sext i32 %13 to i64, !insn.addr !59
  %16 = icmp slt i64 %15, %14, !insn.addr !59
  store i32 %.reload15, i32* %.reg2mem, !insn.addr !59
  store i64 %15, i64* %.reg2mem12, !insn.addr !59
  store i32 %13, i32* %storemerge23.reg2mem, !insn.addr !59
  br i1 %16, label %dec_label_pc_125b, label %dec_label_pc_12a8.dec_label_pc_12b4_crit_edge, !insn.addr !59

dec_label_pc_12a8.dec_label_pc_12b4_crit_edge:    ; preds = %dec_label_pc_12a4
  %.pre7 = load i32, i32* %1, align 4
  store i32 %.pre7, i32* %.reg2mem16
  store i32 %.reload15, i32* %.reg2mem18
  store i32 %.reload15, i32* %.reg2mem20
  br label %dec_label_pc_12b4

dec_label_pc_12b4:                                ; preds = %dec_label_pc_12a8.preheader, %dec_label_pc_12a8.dec_label_pc_12b4_crit_edge
  %.reload21 = load i32, i32* %.reg2mem20
  %.reload19 = load i32, i32* %.reg2mem18
  %.reload17 = load i32, i32* %.reg2mem16, !insn.addr !49
  %17 = add i32 %storemerge4.reload, 1, !insn.addr !60
  %18 = zext i32 %.reload17 to i64, !insn.addr !49
  %19 = sext i32 %17 to i64, !insn.addr !50
  %20 = icmp slt i64 %19, %18, !insn.addr !50
  store i32 %.reload17, i32* %.reg2mem22, !insn.addr !50
  store i32 %.reload19, i32* %.reg2mem24, !insn.addr !50
  store i32 %.reload21, i32* %.reg2mem26, !insn.addr !50
  store i64 %19, i64* %.reg2mem28, !insn.addr !50
  store i32 %17, i32* %storemerge4.reg2mem, !insn.addr !50
  store i64 %18, i64* %.lcssa.reg2mem, !insn.addr !50
  br i1 %20, label %dec_label_pc_12a8.preheader, label %dec_label_pc_12c4, !insn.addr !50

dec_label_pc_12a8.preheader:                      ; preds = %dec_label_pc_12a8.preheader.lr.ph, %dec_label_pc_12b4
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload27 = load i32, i32* %.reg2mem26, !insn.addr !51
  %.reload25 = load i32, i32* %.reg2mem24
  %.reload23 = load i32, i32* %.reg2mem22
  %21 = icmp eq i32 %.reload27, 0, !insn.addr !59
  store i32 %.reload23, i32* %.reg2mem16, !insn.addr !59
  store i32 %.reload25, i32* %.reg2mem18, !insn.addr !59
  store i32 0, i32* %.reg2mem20, !insn.addr !59
  br i1 %21, label %dec_label_pc_12b4, label %dec_label_pc_125b.lr.ph, !insn.addr !59

dec_label_pc_125b.lr.ph:                          ; preds = %dec_label_pc_12a8.preheader
  %.reload29 = load i64, i64* %.reg2mem28
  %22 = mul i64 %.reload29, 8, !insn.addr !61
  %23 = add i64 %22, %arg1, !insn.addr !62
  %24 = inttoptr i64 %23 to i64*, !insn.addr !52
  store i32 %.reload25, i32* %.reg2mem
  store i64 0, i64* %.reg2mem12
  store i32 0, i32* %storemerge23.reg2mem
  br label %dec_label_pc_125b

dec_label_pc_12c4:                                ; preds = %dec_label_pc_12b4, %dec_label_pc_1238
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !63

; uselistorder directives
  uselistorder i32 %.reload15, { 0, 1, 3, 2 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem12, { 2, 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem14, { 0, 2, 1 }
  uselistorder i32* %.reg2mem16, { 2, 0, 1 }
  uselistorder i32* %.reg2mem18, { 2, 0, 1 }
  uselistorder i32* %.reg2mem20, { 2, 0, 1 }
  uselistorder label %dec_label_pc_12a8.preheader, { 1, 0 }
}

define i64 @hasWon(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c8:
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %storemerge3.reg2mem = alloca i32, !insn.addr !64
  %.reg2mem6 = alloca i64, !insn.addr !64
  %storemerge14.reg2mem = alloca i32, !insn.addr !64
  %.reg2mem = alloca i64, !insn.addr !64
  %0 = add i64 %arg1, 8
  %1 = inttoptr i64 %0 to i32*, !insn.addr !65
  %2 = load i32, i32* %1, align 4, !insn.addr !65
  %3 = icmp eq i32 %2, 0, !insn.addr !66
  br i1 %3, label %dec_label_pc_13c0.preheader, label %dec_label_pc_12dd.preheader, !insn.addr !66

dec_label_pc_12dd.preheader:                      ; preds = %dec_label_pc_12c8
  %4 = zext i32 %2 to i64
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge14.reg2mem
  br label %dec_label_pc_12dd

dec_label_pc_12dd:                                ; preds = %dec_label_pc_12dd.preheader, %dec_label_pc_1349
  %storemerge14.reload = load i32, i32* %storemerge14.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %5 = mul i64 %.reload, 8, !insn.addr !67
  %6 = add i64 %5, %arg1, !insn.addr !68
  %7 = inttoptr i64 %6 to i64*, !insn.addr !69
  %8 = load i64, i64* %7, align 8, !insn.addr !69
  %9 = inttoptr i64 %8 to i8*, !insn.addr !70
  %10 = load i8, i8* %9, align 1, !insn.addr !70
  %11 = icmp eq i8 %10, 88, !insn.addr !71
  %12 = icmp eq i1 %11, false, !insn.addr !72
  br i1 %12, label %dec_label_pc_1349, label %dec_label_pc_12fb, !insn.addr !72

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12dd
  %13 = add i64 %8, 1, !insn.addr !73
  %14 = inttoptr i64 %13 to i8*, !insn.addr !74
  %15 = load i8, i8* %14, align 1, !insn.addr !74
  %16 = icmp eq i8 %15, 88, !insn.addr !75
  %17 = icmp eq i1 %16, false, !insn.addr !76
  br i1 %17, label %dec_label_pc_1349, label %dec_label_pc_131d, !insn.addr !76

dec_label_pc_131d:                                ; preds = %dec_label_pc_12fb
  %18 = add i64 %8, 2, !insn.addr !77
  %19 = inttoptr i64 %18 to i8*, !insn.addr !78
  %20 = load i8, i8* %19, align 1, !insn.addr !78
  %21 = icmp eq i8 %20, 88, !insn.addr !79
  %22 = icmp eq i1 %21, false, !insn.addr !80
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !80
  br i1 %22, label %dec_label_pc_1349, label %dec_label_pc_141b, !insn.addr !80

dec_label_pc_1349:                                ; preds = %dec_label_pc_131d, %dec_label_pc_12fb, %dec_label_pc_12dd
  %23 = add i32 %storemerge14.reload, 1, !insn.addr !81
  %24 = sext i32 %23 to i64, !insn.addr !66
  %25 = icmp slt i64 %24, %4, !insn.addr !66
  store i64 %24, i64* %.reg2mem, !insn.addr !66
  store i32 %23, i32* %storemerge14.reg2mem, !insn.addr !66
  br i1 %25, label %dec_label_pc_12dd, label %dec_label_pc_13c0.preheader, !insn.addr !66

dec_label_pc_13c0.preheader:                      ; preds = %dec_label_pc_1349, %dec_label_pc_12c8
  %26 = add i64 %arg1, 12, !insn.addr !82
  %27 = inttoptr i64 %26 to i32*, !insn.addr !82
  %28 = load i32, i32* %27, align 4, !insn.addr !82
  %29 = icmp eq i32 %28, 0, !insn.addr !83
  br i1 %29, label %dec_label_pc_13cc, label %dec_label_pc_1362.lr.ph, !insn.addr !83

dec_label_pc_1362.lr.ph:                          ; preds = %dec_label_pc_13c0.preheader
  %30 = inttoptr i64 %0 to i64*
  %31 = add i64 %arg1, 16
  %32 = inttoptr i64 %31 to i64*
  %33 = zext i32 %28 to i64
  store i64 0, i64* %.reg2mem6
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_1362

dec_label_pc_1362:                                ; preds = %dec_label_pc_1362.lr.ph, %dec_label_pc_13bc
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload7 = load i64, i64* %.reg2mem6
  %34 = add i64 %.reload7, %arg1, !insn.addr !84
  %35 = inttoptr i64 %34 to i8*, !insn.addr !85
  %36 = load i8, i8* %35, align 1, !insn.addr !85
  %37 = icmp eq i8 %36, 88, !insn.addr !86
  %38 = icmp eq i1 %37, false, !insn.addr !87
  br i1 %38, label %dec_label_pc_13bc, label %dec_label_pc_137b, !insn.addr !87

dec_label_pc_137b:                                ; preds = %dec_label_pc_1362
  %39 = load i64, i64* %30, align 8, !insn.addr !88
  %40 = add i64 %39, %.reload7, !insn.addr !89
  %41 = inttoptr i64 %40 to i8*, !insn.addr !90
  %42 = load i8, i8* %41, align 1, !insn.addr !90
  %43 = icmp eq i8 %42, 88, !insn.addr !91
  %44 = icmp eq i1 %43, false, !insn.addr !92
  br i1 %44, label %dec_label_pc_13bc, label %dec_label_pc_1398, !insn.addr !92

dec_label_pc_1398:                                ; preds = %dec_label_pc_137b
  %45 = load i64, i64* %32, align 8, !insn.addr !93
  %46 = add i64 %45, %.reload7, !insn.addr !94
  %47 = inttoptr i64 %46 to i8*, !insn.addr !95
  %48 = load i8, i8* %47, align 1, !insn.addr !95
  %49 = icmp eq i8 %48, 88, !insn.addr !96
  %50 = icmp eq i1 %49, false, !insn.addr !97
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !97
  br i1 %50, label %dec_label_pc_13bc, label %dec_label_pc_141b, !insn.addr !97

dec_label_pc_13bc:                                ; preds = %dec_label_pc_1398, %dec_label_pc_137b, %dec_label_pc_1362
  %51 = add i32 %storemerge3.reload, 1, !insn.addr !98
  %52 = sext i32 %51 to i64, !insn.addr !83
  %53 = icmp slt i64 %52, %33, !insn.addr !83
  store i64 %52, i64* %.reg2mem6, !insn.addr !83
  store i32 %51, i32* %storemerge3.reg2mem, !insn.addr !83
  br i1 %53, label %dec_label_pc_1362, label %dec_label_pc_13cc, !insn.addr !83

dec_label_pc_13cc:                                ; preds = %dec_label_pc_13bc, %dec_label_pc_13c0.preheader
  %54 = trunc i64 %arg1 to i8
  %55 = icmp eq i8 %54, 88, !insn.addr !99
  %56 = icmp eq i1 %55, false, !insn.addr !100
  br i1 %56, label %dec_label_pc_1416, label %dec_label_pc_13dd, !insn.addr !100

dec_label_pc_13dd:                                ; preds = %dec_label_pc_13cc
  %57 = inttoptr i64 %0 to i64*, !insn.addr !101
  %58 = load i64, i64* %57, align 8, !insn.addr !101
  %59 = add i64 %58, 1, !insn.addr !102
  %60 = inttoptr i64 %59 to i8*, !insn.addr !103
  %61 = load i8, i8* %60, align 1, !insn.addr !103
  %62 = icmp eq i8 %61, 88, !insn.addr !104
  %63 = icmp eq i1 %62, false, !insn.addr !105
  br i1 %63, label %dec_label_pc_1416, label %dec_label_pc_13f6, !insn.addr !105

dec_label_pc_13f6:                                ; preds = %dec_label_pc_13dd
  %64 = add i64 %arg1, 16, !insn.addr !106
  %65 = inttoptr i64 %64 to i64*, !insn.addr !107
  %66 = load i64, i64* %65, align 8, !insn.addr !107
  %67 = add i64 %66, 2, !insn.addr !108
  %68 = inttoptr i64 %67 to i8*, !insn.addr !109
  %69 = load i8, i8* %68, align 1, !insn.addr !109
  %70 = icmp eq i8 %69, 88, !insn.addr !110
  %71 = icmp eq i1 %70, false, !insn.addr !111
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !111
  br i1 %71, label %dec_label_pc_1416, label %dec_label_pc_141b, !insn.addr !111

dec_label_pc_1416:                                ; preds = %dec_label_pc_13f6, %dec_label_pc_13dd, %dec_label_pc_13cc
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !112
  br label %dec_label_pc_141b, !insn.addr !112

dec_label_pc_141b:                                ; preds = %dec_label_pc_131d, %dec_label_pc_1398, %dec_label_pc_13f6, %dec_label_pc_1416
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !113

; uselistorder directives
  uselistorder i64 %.reload7, { 2, 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge14.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem6, { 1, 0, 2 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64 16, { 1, 0 }
  uselistorder i64 1, { 2, 5, 1, 0, 6, 3, 4 }
  uselistorder i1 false, { 3, 4, 5, 0, 1, 2, 6, 7, 8, 9, 10 }
  uselistorder i8 88, { 6, 7, 8, 3, 4, 5, 0, 1, 2, 9 }
  uselistorder i64 8, { 0, 3, 1, 4, 2, 5 }
  uselistorder i64 %arg1, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder label %dec_label_pc_141b, { 3, 2, 1, 0 }
  uselistorder label %dec_label_pc_1362, { 1, 0 }
  uselistorder label %dec_label_pc_12dd, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_141d:
  %0 = call i64 @generateBingoCard(i64 5, i64 5), !insn.addr !114
  %1 = call i64 @markNumber(i64 %0, i64 65), !insn.addr !115
  %2 = call i64 @markNumber(i64 %0, i64 66), !insn.addr !116
  %3 = call i64 @markNumber(i64 %0, i64 67), !insn.addr !117
  %4 = call i64 @markNumber(i64 %0, i64 68), !insn.addr !118
  %5 = call i64 @markNumber(i64 %0, i64 69), !insn.addr !119
  %6 = call i64 @hasWon(i64 %0), !insn.addr !120
  %7 = trunc i64 %6 to i32, !insn.addr !121
  %8 = icmp eq i32 %7, 0, !insn.addr !121
  br i1 %8, label %dec_label_pc_14b7, label %dec_label_pc_14a1, !insn.addr !122

dec_label_pc_14a1:                                ; preds = %dec_label_pc_141d
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !123
  br label %dec_label_pc_14cb, !insn.addr !124

dec_label_pc_14b7:                                ; preds = %dec_label_pc_141d
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2027, i64 0, i64 0)), !insn.addr !125
  br label %dec_label_pc_14cb, !insn.addr !125

dec_label_pc_14cb:                                ; preds = %dec_label_pc_14b7, %dec_label_pc_14a1
  ret i64 0, !insn.addr !126

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 9, 11, 12, 13, 14, 0, 1, 2, 5, 4, 3, 6, 7, 16, 10, 8, 17, 15 }
  uselistorder i32 0, { 11, 0, 5, 1, 6, 4, 3, 7, 2, 8, 9, 10 }
  uselistorder i64 (i64, i64)* @markNumber, { 4, 3, 2, 1, 0 }
  uselistorder i64 5, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !127

; uselistorder directives
  uselistorder i32 1, { 1, 25, 26, 6, 5, 4, 3, 2, 28, 27, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 22, 21, 20, 0, 24, 23 }
}

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4470}
!26 = !{i64 4473}
!27 = !{i64 4481}
!28 = !{i64 4497}
!29 = !{i64 4507}
!30 = !{i64 4513}
!31 = !{i64 4526}
!32 = !{i64 4538}
!33 = !{i64 4649}
!34 = !{i64 4652}
!35 = !{i64 4550}
!36 = !{i64 4559}
!37 = !{i64 4568}
!38 = !{i64 4572}
!39 = !{i64 4579}
!40 = !{i64 4584}
!41 = !{i64 4640}
!42 = !{i64 4600}
!43 = !{i64 4613}
!44 = !{i64 4616}
!45 = !{i64 4624}
!46 = !{i64 4627}
!47 = !{i64 4663}
!48 = !{i64 4664}
!49 = !{i64 4796}
!50 = !{i64 4802}
!51 = !{i64 4780}
!52 = !{i64 4719}
!53 = !{i64 4727}
!54 = !{i64 4730}
!55 = !{i64 4733}
!56 = !{i64 4736}
!57 = !{i64 4769}
!58 = !{i64 4772}
!59 = !{i64 4786}
!60 = !{i64 4788}
!61 = !{i64 4712}
!62 = !{i64 4716}
!63 = !{i64 4807}
!64 = !{i64 4808}
!65 = !{i64 4945}
!66 = !{i64 4951}
!67 = !{i64 4842}
!68 = !{i64 4846}
!69 = !{i64 4849}
!70 = !{i64 4852}
!71 = !{i64 4855}
!72 = !{i64 4857}
!73 = !{i64 4882}
!74 = !{i64 4886}
!75 = !{i64 4889}
!76 = !{i64 4891}
!77 = !{i64 4916}
!78 = !{i64 4920}
!79 = !{i64 4923}
!80 = !{i64 4925}
!81 = !{i64 4937}
!82 = !{i64 5060}
!83 = !{i64 5066}
!84 = !{i64 4977}
!85 = !{i64 4980}
!86 = !{i64 4983}
!87 = !{i64 4985}
!88 = !{i64 4998}
!89 = !{i64 5006}
!90 = !{i64 5009}
!91 = !{i64 5012}
!92 = !{i64 5014}
!93 = !{i64 5027}
!94 = !{i64 5035}
!95 = !{i64 5038}
!96 = !{i64 5041}
!97 = !{i64 5043}
!98 = !{i64 5052}
!99 = !{i64 5081}
!100 = !{i64 5083}
!101 = !{i64 5096}
!102 = !{i64 5099}
!103 = !{i64 5103}
!104 = !{i64 5106}
!105 = !{i64 5108}
!106 = !{i64 5117}
!107 = !{i64 5121}
!108 = !{i64 5124}
!109 = !{i64 5128}
!110 = !{i64 5131}
!111 = !{i64 5133}
!112 = !{i64 5142}
!113 = !{i64 5148}
!114 = !{i64 5171}
!115 = !{i64 5192}
!116 = !{i64 5209}
!117 = !{i64 5226}
!118 = !{i64 5243}
!119 = !{i64 5260}
!120 = !{i64 5272}
!121 = !{i64 5277}
!122 = !{i64 5279}
!123 = !{i64 5296}
!124 = !{i64 5301}
!125 = !{i64 5318}
!126 = !{i64 5329}
!127 = !{i64 5344}
