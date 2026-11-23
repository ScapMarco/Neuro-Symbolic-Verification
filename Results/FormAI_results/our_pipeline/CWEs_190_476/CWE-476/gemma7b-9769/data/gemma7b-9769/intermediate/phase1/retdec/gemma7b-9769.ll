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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i32 %c) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 5116, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @create_sudoku_board(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = call i64* @malloc(i32 16), !insn.addr !26
  %2 = ptrtoint i64* %1 to i64, !insn.addr !26
  %sext = mul i64 %arg1, 4294967296
  %3 = ashr exact i64 %sext, 32, !insn.addr !27
  %4 = mul nsw i64 %3, %3, !insn.addr !27
  %.tr = trunc i64 %4 to i32
  %5 = mul i32 %.tr, 4, !insn.addr !28
  %6 = call i64* @malloc(i32 %5), !insn.addr !28
  %7 = ptrtoint i64* %6 to i64, !insn.addr !28
  store i64 %7, i64* %1, align 8, !insn.addr !29
  %8 = add i64 %2, 8, !insn.addr !30
  %9 = inttoptr i64 %8 to i32*, !insn.addr !30
  store i32 %0, i32* %9, align 4, !insn.addr !30
  ret i64 %2, !insn.addr !31

; uselistorder directives
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @solve_sudoku(i64 %arg1) local_unnamed_addr {
dec_label_pc_11d4:
  %.lcssa.reg2mem = alloca i64, !insn.addr !32
  %storemerge6.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem46 = alloca i64, !insn.addr !32
  %.reg2mem44 = alloca i32, !insn.addr !32
  %.reg2mem42 = alloca i32, !insn.addr !32
  %.reg2mem40 = alloca i32, !insn.addr !32
  %.reg2mem38 = alloca i32, !insn.addr !32
  %.reg2mem36 = alloca i32, !insn.addr !32
  %.reg2mem34 = alloca i32, !insn.addr !32
  %.reg2mem32 = alloca i32, !insn.addr !32
  %storemerge24.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem30 = alloca i64, !insn.addr !32
  %.reg2mem28 = alloca i64, !insn.addr !32
  %.reg2mem26 = alloca i32, !insn.addr !32
  %.reg2mem24 = alloca i32, !insn.addr !32
  %.reg2mem22 = alloca i32, !insn.addr !32
  %storemerge15.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem20 = alloca i64, !insn.addr !32
  %.reg2mem18 = alloca i32, !insn.addr !32
  %.reg2mem = alloca i32, !insn.addr !32
  %0 = add i64 %arg1, 8, !insn.addr !33
  %1 = inttoptr i64 %0 to i32*, !insn.addr !33
  %2 = load i32, i32* %1, align 4, !insn.addr !33
  %3 = icmp eq i32 %2, 0, !insn.addr !34
  store i32 %2, i32* %.reg2mem44, !insn.addr !34
  store i64 0, i64* %.reg2mem46, !insn.addr !34
  store i32 0, i32* %storemerge6.reg2mem, !insn.addr !34
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !34
  br i1 %3, label %dec_label_pc_13f9, label %dec_label_pc_13d5.preheader, !insn.addr !34

dec_label_pc_11fc:                                ; preds = %dec_label_pc_11fc.lr.ph, %dec_label_pc_13d1
  %storemerge15.reload = load i32, i32* %storemerge15.reg2mem
  %.reload21 = load i64, i64* %.reg2mem20
  %.reload19 = load i32, i32* %.reg2mem18
  %.reload = load i32, i32* %.reg2mem
  %4 = load i64, i64* %50, align 8, !insn.addr !35
  %5 = mul i64 %.reload21, 4, !insn.addr !36
  %6 = add i64 %4, %5, !insn.addr !37
  %7 = inttoptr i64 %6 to i32*, !insn.addr !38
  %8 = load i32, i32* %7, align 4, !insn.addr !38
  %9 = icmp eq i32 %8, 0, !insn.addr !39
  %10 = icmp eq i1 %9, false, !insn.addr !40
  %11 = icmp eq i32 %.reload19, 0, !insn.addr !41
  %or.cond9 = or i1 %11, %10
  store i32 %.reload, i32* %.reg2mem22, !insn.addr !40
  store i32 %.reload19, i32* %.reg2mem24, !insn.addr !40
  store i32 %.reload19, i32* %.reg2mem26, !insn.addr !40
  store i64 %4, i64* %.reg2mem28, !insn.addr !40
  store i64 0, i64* %.reg2mem30, !insn.addr !40
  store i32 0, i32* %storemerge24.reg2mem, !insn.addr !40
  store i32 %.reload, i32* %.reg2mem38, !insn.addr !40
  store i32 %.reload19, i32* %.reg2mem40, !insn.addr !40
  br i1 %or.cond9, label %dec_label_pc_13d1, label %dec_label_pc_1236, !insn.addr !40

dec_label_pc_1236:                                ; preds = %dec_label_pc_11fc, %dec_label_pc_13bd.dec_label_pc_1236_crit_edge
  %storemerge24.reload = load i32, i32* %storemerge24.reg2mem
  %.reload31 = load i64, i64* %.reg2mem30
  %.reload29 = load i64, i64* %.reg2mem28, !insn.addr !42
  %.reload27 = load i32, i32* %.reg2mem26
  %.reload25 = load i32, i32* %.reg2mem24
  %.reload23 = load i32, i32* %.reg2mem22
  %12 = mul i64 %.reload31, 4, !insn.addr !43
  %13 = add i64 %12, %.reload29, !insn.addr !44
  %14 = inttoptr i64 %13 to i32*, !insn.addr !45
  %15 = load i32, i32* %14, align 4, !insn.addr !45
  %16 = icmp eq i32 %15, 0, !insn.addr !46
  store i32 %.reload23, i32* %.reg2mem32, !insn.addr !47
  store i32 %.reload25, i32* %.reg2mem34, !insn.addr !47
  store i32 %.reload27, i32* %.reg2mem36, !insn.addr !47
  br i1 %16, label %dec_label_pc_13bd, label %dec_label_pc_1264, !insn.addr !47

dec_label_pc_1264:                                ; preds = %dec_label_pc_1236
  %17 = mul i64 %.reload31, 8, !insn.addr !48
  %18 = add i64 %17, %arg1, !insn.addr !49
  %19 = inttoptr i64 %18 to i64*, !insn.addr !50
  %20 = load i64, i64* %19, align 8, !insn.addr !50
  %21 = add i64 %20, %5, !insn.addr !51
  %22 = inttoptr i64 %21 to i32*, !insn.addr !52
  %23 = load i32, i32* %22, align 4, !insn.addr !52
  %24 = icmp eq i32 %23, 0, !insn.addr !53
  %25 = icmp eq i32 %15, %23, !insn.addr !54
  %26 = icmp eq i1 %25, false, !insn.addr !55
  %or.cond = or i1 %24, %26
  store i32 %.reload23, i32* %.reg2mem32, !insn.addr !56
  store i32 %.reload25, i32* %.reg2mem34, !insn.addr !56
  store i32 %.reload27, i32* %.reg2mem36, !insn.addr !56
  br i1 %or.cond, label %dec_label_pc_13bd, label %dec_label_pc_12e6, !insn.addr !56

dec_label_pc_12e6:                                ; preds = %dec_label_pc_1264
  %27 = add i64 %.reload29, %5, !insn.addr !57
  %28 = inttoptr i64 %27 to i32*, !insn.addr !58
  %29 = load i32, i32* %28, align 4, !insn.addr !58
  %30 = icmp eq i32 %15, %29, !insn.addr !59
  store i32 %.reload23, i32* %.reg2mem32, !insn.addr !60
  store i32 %.reload25, i32* %.reg2mem34, !insn.addr !60
  store i32 %.reload27, i32* %.reg2mem36, !insn.addr !60
  br i1 %30, label %dec_label_pc_13bd, label %dec_label_pc_133a, !insn.addr !60

dec_label_pc_133a:                                ; preds = %dec_label_pc_12e6
  store i32 %15, i32* %28, align 4, !insn.addr !61
  %31 = call i64 @solve_sudoku(i64 %arg1), !insn.addr !62
  %32 = load i64, i64* %50, align 8, !insn.addr !63
  %33 = add i64 %32, %5, !insn.addr !64
  %34 = inttoptr i64 %33 to i32*, !insn.addr !65
  store i32 0, i32* %34, align 4, !insn.addr !65
  %.pre8 = load i32, i32* %1, align 4
  store i32 %.pre8, i32* %.reg2mem32, !insn.addr !65
  store i32 %.pre8, i32* %.reg2mem34, !insn.addr !65
  store i32 %.pre8, i32* %.reg2mem36, !insn.addr !65
  br label %dec_label_pc_13bd, !insn.addr !65

dec_label_pc_13bd:                                ; preds = %dec_label_pc_133a, %dec_label_pc_12e6, %dec_label_pc_1264, %dec_label_pc_1236
  %.reload37 = load i32, i32* %.reg2mem36, !insn.addr !66
  %.reload35 = load i32, i32* %.reg2mem34
  %.reload33 = load i32, i32* %.reg2mem32
  %35 = add i32 %storemerge24.reload, 1, !insn.addr !67
  %36 = zext i32 %.reload37 to i64, !insn.addr !66
  %37 = sext i32 %35 to i64, !insn.addr !41
  %38 = icmp slt i64 %37, %36, !insn.addr !41
  store i32 %.reload33, i32* %.reg2mem38, !insn.addr !41
  store i32 %.reload35, i32* %.reg2mem40, !insn.addr !41
  br i1 %38, label %dec_label_pc_13bd.dec_label_pc_1236_crit_edge, label %dec_label_pc_13d1, !insn.addr !41

dec_label_pc_13bd.dec_label_pc_1236_crit_edge:    ; preds = %dec_label_pc_13bd
  %.pre = load i64, i64* %50, align 8
  store i32 %.reload33, i32* %.reg2mem22
  store i32 %.reload35, i32* %.reg2mem24
  store i32 %.reload37, i32* %.reg2mem26
  store i64 %.pre, i64* %.reg2mem28
  store i64 %37, i64* %.reg2mem30
  store i32 %35, i32* %storemerge24.reg2mem
  br label %dec_label_pc_1236

dec_label_pc_13d1:                                ; preds = %dec_label_pc_13bd, %dec_label_pc_11fc
  %.reload41 = load i32, i32* %.reg2mem40, !insn.addr !68
  %.reload39 = load i32, i32* %.reg2mem38
  %39 = add i32 %storemerge15.reload, 1, !insn.addr !69
  %40 = zext i32 %.reload41 to i64, !insn.addr !68
  %41 = sext i32 %39 to i64, !insn.addr !70
  %42 = icmp slt i64 %41, %40, !insn.addr !70
  store i32 %.reload39, i32* %.reg2mem, !insn.addr !70
  store i32 %.reload41, i32* %.reg2mem18, !insn.addr !70
  store i64 %41, i64* %.reg2mem20, !insn.addr !70
  store i32 %39, i32* %storemerge15.reg2mem, !insn.addr !70
  store i32 %.reload39, i32* %.reg2mem42, !insn.addr !70
  br i1 %42, label %dec_label_pc_11fc, label %dec_label_pc_13e5, !insn.addr !70

dec_label_pc_13e5:                                ; preds = %dec_label_pc_13d1, %dec_label_pc_13d5.preheader
  %.reload43 = load i32, i32* %.reg2mem42, !insn.addr !33
  %43 = add i32 %storemerge6.reload, 1, !insn.addr !71
  %44 = zext i32 %.reload43 to i64, !insn.addr !33
  %45 = sext i32 %43 to i64, !insn.addr !34
  %46 = icmp slt i64 %45, %44, !insn.addr !34
  store i32 %.reload43, i32* %.reg2mem44, !insn.addr !34
  store i64 %45, i64* %.reg2mem46, !insn.addr !34
  store i32 %43, i32* %storemerge6.reg2mem, !insn.addr !34
  store i64 %44, i64* %.lcssa.reg2mem, !insn.addr !34
  br i1 %46, label %dec_label_pc_13d5.preheader, label %dec_label_pc_13f9, !insn.addr !34

dec_label_pc_13d5.preheader:                      ; preds = %dec_label_pc_11d4, %dec_label_pc_13e5
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload45 = load i32, i32* %.reg2mem44
  %47 = icmp eq i32 %.reload45, 0, !insn.addr !70
  store i32 0, i32* %.reg2mem42, !insn.addr !70
  br i1 %47, label %dec_label_pc_13e5, label %dec_label_pc_11fc.lr.ph, !insn.addr !70

dec_label_pc_11fc.lr.ph:                          ; preds = %dec_label_pc_13d5.preheader
  %.reload47 = load i64, i64* %.reg2mem46
  %48 = mul i64 %.reload47, 8, !insn.addr !72
  %49 = add i64 %48, %arg1, !insn.addr !73
  %50 = inttoptr i64 %49 to i64*, !insn.addr !35
  store i32 %.reload45, i32* %.reg2mem
  store i32 %.reload45, i32* %.reg2mem18
  store i64 0, i64* %.reg2mem20
  store i32 0, i32* %storemerge15.reg2mem
  br label %dec_label_pc_11fc

dec_label_pc_13f9:                                ; preds = %dec_label_pc_13e5, %dec_label_pc_11d4
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !74

; uselistorder directives
  uselistorder i64* %50, { 2, 1, 0 }
  uselistorder i32 %.reload45, { 2, 1, 0 }
  uselistorder i32 %.reload41, { 1, 0 }
  uselistorder i32 %.reload33, { 1, 0 }
  uselistorder i32 %.reload35, { 1, 0 }
  uselistorder i32 %.reload37, { 1, 0 }
  uselistorder i32 %15, { 1, 2, 0, 3 }
  uselistorder i32 %.reload23, { 2, 1, 0 }
  uselistorder i32 %.reload25, { 2, 1, 0 }
  uselistorder i32 %.reload27, { 2, 1, 0 }
  uselistorder i64 %.reload29, { 1, 0 }
  uselistorder i64 %.reload31, { 1, 0 }
  uselistorder i64 %5, { 3, 2, 1, 0 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem18, { 2, 1, 0 }
  uselistorder i64* %.reg2mem20, { 2, 1, 0 }
  uselistorder i32* %storemerge15.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem22, { 2, 0, 1 }
  uselistorder i32* %.reg2mem24, { 2, 0, 1 }
  uselistorder i32* %.reg2mem26, { 2, 0, 1 }
  uselistorder i64* %.reg2mem28, { 2, 0, 1 }
  uselistorder i64* %.reg2mem30, { 2, 0, 1 }
  uselistorder i32* %storemerge24.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem32, { 0, 4, 3, 2, 1 }
  uselistorder i32* %.reg2mem34, { 0, 4, 3, 2, 1 }
  uselistorder i32* %.reg2mem36, { 0, 4, 3, 2, 1 }
  uselistorder i32* %.reg2mem42, { 2, 0, 1 }
  uselistorder i32* %.reg2mem44, { 0, 2, 1 }
  uselistorder i64* %.reg2mem46, { 0, 2, 1 }
  uselistorder i32* %storemerge6.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg1, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_13d5.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13e5, { 1, 0 }
  uselistorder label %dec_label_pc_1236, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13fc:
  %storemerge4.reg2mem = alloca i32, !insn.addr !75
  %.reg2mem7 = alloca i64, !insn.addr !75
  %.reg2mem5 = alloca i32, !insn.addr !75
  %storemerge23.reg2mem = alloca i32, !insn.addr !75
  %.reg2mem = alloca i64, !insn.addr !75
  %0 = call i64 @create_sudoku_board(i64 9), !insn.addr !76
  %1 = inttoptr i64 %0 to i64*, !insn.addr !77
  %2 = load i64, i64* %1, align 8, !insn.addr !77
  %3 = inttoptr i64 %2 to i64*, !insn.addr !78
  %4 = load i64, i64* %3, align 8, !insn.addr !78
  %5 = inttoptr i64 %4 to i32*, !insn.addr !79
  store i32 5, i32* %5, align 4, !insn.addr !79
  %6 = load i64, i64* %1, align 8, !insn.addr !80
  %7 = inttoptr i64 %6 to i64*, !insn.addr !81
  %8 = load i64, i64* %7, align 8, !insn.addr !81
  %9 = add i64 %8, 4, !insn.addr !82
  %10 = inttoptr i64 %9 to i32*, !insn.addr !83
  store i32 3, i32* %10, align 4, !insn.addr !83
  %11 = load i64, i64* %1, align 8, !insn.addr !84
  %12 = inttoptr i64 %11 to i64*, !insn.addr !85
  %13 = load i64, i64* %12, align 8, !insn.addr !85
  %14 = add i64 %13, 8, !insn.addr !86
  %15 = inttoptr i64 %14 to i32*, !insn.addr !87
  store i32 0, i32* %15, align 4, !insn.addr !87
  %16 = load i64, i64* %1, align 8, !insn.addr !88
  %17 = add i64 %16, 8, !insn.addr !89
  %18 = inttoptr i64 %17 to i64*, !insn.addr !90
  %19 = load i64, i64* %18, align 8, !insn.addr !90
  %20 = inttoptr i64 %19 to i32*, !insn.addr !91
  store i32 6, i32* %20, align 4, !insn.addr !91
  %21 = load i64, i64* %1, align 8, !insn.addr !92
  %22 = add i64 %21, 8, !insn.addr !93
  %23 = inttoptr i64 %22 to i64*, !insn.addr !94
  %24 = load i64, i64* %23, align 8, !insn.addr !94
  %25 = add i64 %24, 4, !insn.addr !95
  %26 = inttoptr i64 %25 to i32*, !insn.addr !96
  store i32 0, i32* %26, align 4, !insn.addr !96
  %27 = load i64, i64* %1, align 8, !insn.addr !97
  %28 = add i64 %27, 8, !insn.addr !98
  %29 = inttoptr i64 %28 to i64*, !insn.addr !99
  %30 = load i64, i64* %29, align 8, !insn.addr !99
  %31 = add i64 %30, 8, !insn.addr !100
  %32 = inttoptr i64 %31 to i32*, !insn.addr !101
  store i32 0, i32* %32, align 4, !insn.addr !101
  %33 = load i64, i64* %1, align 8, !insn.addr !102
  %34 = add i64 %33, 16, !insn.addr !103
  %35 = inttoptr i64 %34 to i64*, !insn.addr !104
  %36 = load i64, i64* %35, align 8, !insn.addr !104
  %37 = inttoptr i64 %36 to i32*, !insn.addr !105
  store i32 0, i32* %37, align 4, !insn.addr !105
  %38 = load i64, i64* %1, align 8, !insn.addr !106
  %39 = add i64 %38, 16, !insn.addr !107
  %40 = inttoptr i64 %39 to i64*, !insn.addr !108
  %41 = load i64, i64* %40, align 8, !insn.addr !108
  %42 = add i64 %41, 4, !insn.addr !109
  %43 = inttoptr i64 %42 to i32*, !insn.addr !110
  store i32 0, i32* %43, align 4, !insn.addr !110
  %44 = load i64, i64* %1, align 8, !insn.addr !111
  %45 = add i64 %44, 16, !insn.addr !112
  %46 = inttoptr i64 %45 to i64*, !insn.addr !113
  %47 = load i64, i64* %46, align 8, !insn.addr !113
  %48 = add i64 %47, 8, !insn.addr !114
  %49 = inttoptr i64 %48 to i32*, !insn.addr !115
  store i32 0, i32* %49, align 4, !insn.addr !115
  %50 = call i64 @solve_sudoku(i64 %0), !insn.addr !116
  %51 = add i64 %0, 8, !insn.addr !117
  %52 = inttoptr i64 %51 to i32*, !insn.addr !117
  %53 = load i32, i32* %52, align 4, !insn.addr !117
  %54 = icmp eq i32 %53, 0, !insn.addr !118
  store i32 %53, i32* %.reg2mem5, !insn.addr !118
  store i64 0, i64* %.reg2mem7, !insn.addr !118
  store i32 0, i32* %storemerge4.reg2mem, !insn.addr !118
  br i1 %54, label %dec_label_pc_155a, label %dec_label_pc_1534.preheader, !insn.addr !118

dec_label_pc_14f4:                                ; preds = %dec_label_pc_14f4.lr.ph, %dec_label_pc_14f4
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %55 = load i64, i64* %1, align 8, !insn.addr !119
  %56 = add i64 %55, %77, !insn.addr !120
  %57 = inttoptr i64 %56 to i64*, !insn.addr !121
  %58 = load i64, i64* %57, align 8, !insn.addr !121
  %59 = mul i64 %.reload, 4, !insn.addr !122
  %60 = add i64 %58, %59, !insn.addr !123
  %61 = inttoptr i64 %60 to i32*, !insn.addr !124
  %62 = load i32, i32* %61, align 4, !insn.addr !124
  %63 = zext i32 %62 to i64, !insn.addr !125
  %64 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %63), !insn.addr !126
  %65 = add i32 %storemerge23.reload, 1, !insn.addr !127
  %66 = load i32, i32* %52, align 4, !insn.addr !128
  %67 = zext i32 %66 to i64, !insn.addr !128
  %68 = sext i32 %65 to i64, !insn.addr !129
  %69 = icmp slt i64 %68, %67, !insn.addr !129
  store i64 %68, i64* %.reg2mem, !insn.addr !129
  store i32 %65, i32* %storemerge23.reg2mem, !insn.addr !129
  br i1 %69, label %dec_label_pc_14f4, label %dec_label_pc_1540, !insn.addr !129

dec_label_pc_1540:                                ; preds = %dec_label_pc_14f4, %dec_label_pc_1534.preheader
  %70 = call i32 @putchar(i32 10), !insn.addr !130
  %71 = add i32 %storemerge4.reload, 1, !insn.addr !131
  %72 = load i32, i32* %52, align 4, !insn.addr !117
  %73 = zext i32 %72 to i64, !insn.addr !117
  %74 = sext i32 %71 to i64, !insn.addr !118
  %75 = icmp slt i64 %74, %73, !insn.addr !118
  store i32 %72, i32* %.reg2mem5, !insn.addr !118
  store i64 %74, i64* %.reg2mem7, !insn.addr !118
  store i32 %71, i32* %storemerge4.reg2mem, !insn.addr !118
  br i1 %75, label %dec_label_pc_1534.preheader, label %dec_label_pc_155a, !insn.addr !118

dec_label_pc_1534.preheader:                      ; preds = %dec_label_pc_13fc, %dec_label_pc_1540
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload6 = load i32, i32* %.reg2mem5, !insn.addr !128
  %76 = icmp eq i32 %.reload6, 0, !insn.addr !129
  br i1 %76, label %dec_label_pc_1540, label %dec_label_pc_14f4.lr.ph, !insn.addr !129

dec_label_pc_14f4.lr.ph:                          ; preds = %dec_label_pc_1534.preheader
  %.reload8 = load i64, i64* %.reg2mem7
  %77 = mul i64 %.reload8, 8, !insn.addr !132
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge23.reg2mem
  br label %dec_label_pc_14f4

dec_label_pc_155a:                                ; preds = %dec_label_pc_1540, %dec_label_pc_13fc
  ret i64 0, !insn.addr !133

; uselistorder directives
  uselistorder i32* %52, { 2, 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem5, { 0, 2, 1 }
  uselistorder i64* %.reg2mem7, { 0, 2, 1 }
  uselistorder i32* %storemerge4.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 7, 1, 9, 10, 0, 5, 4, 2, 3, 12, 8, 6, 13, 11 }
  uselistorder i64 (i64)* @solve_sudoku, { 1, 0 }
  uselistorder i32 0, { 1, 7, 0, 8, 11, 12, 13, 14, 15, 16, 5, 3, 9, 17, 18, 19, 4, 6, 20, 2, 10 }
  uselistorder i64 8, { 0, 3, 4, 5, 6, 7, 8, 9, 1, 2, 10, 11 }
  uselistorder i64 4, { 0, 3, 4, 5, 1, 2 }
  uselistorder label %dec_label_pc_1534.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1540, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1564:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !134

; uselistorder directives
  uselistorder i32 1, { 1, 30, 29, 6, 5, 4, 3, 2, 33, 32, 31, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 0, 28, 27 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4501}
!26 = !{i64 4509}
!27 = !{i64 4521}
!28 = !{i64 4533}
!29 = !{i64 4545}
!30 = !{i64 4555}
!31 = !{i64 4563}
!32 = !{i64 4564}
!33 = !{i64 5101}
!34 = !{i64 5107}
!35 = !{i64 4624}
!36 = !{i64 4633}
!37 = !{i64 4637}
!38 = !{i64 4640}
!39 = !{i64 4642}
!40 = !{i64 4644}
!41 = !{i64 5067}
!42 = !{i64 4682}
!43 = !{i64 4691}
!44 = !{i64 4695}
!45 = !{i64 4698}
!46 = !{i64 4700}
!47 = !{i64 4702}
!48 = !{i64 4721}
!49 = !{i64 4725}
!50 = !{i64 4728}
!51 = !{i64 4741}
!52 = !{i64 4744}
!53 = !{i64 4746}
!54 = !{i64 4830}
!55 = !{i64 4832}
!56 = !{i64 4748}
!57 = !{i64 4909}
!58 = !{i64 4912}
!59 = !{i64 4914}
!60 = !{i64 4916}
!61 = !{i64 4997}
!62 = !{i64 5006}
!63 = !{i64 5031}
!64 = !{i64 5044}
!65 = !{i64 5047}
!66 = !{i64 5061}
!67 = !{i64 5053}
!68 = !{i64 5081}
!69 = !{i64 5073}
!70 = !{i64 5087}
!71 = !{i64 5093}
!72 = !{i64 4617}
!73 = !{i64 4621}
!74 = !{i64 5115}
!75 = !{i64 5116}
!76 = !{i64 5133}
!77 = !{i64 5146}
!78 = !{i64 5149}
!79 = !{i64 5152}
!80 = !{i64 5162}
!81 = !{i64 5165}
!82 = !{i64 5168}
!83 = !{i64 5172}
!84 = !{i64 5182}
!85 = !{i64 5185}
!86 = !{i64 5188}
!87 = !{i64 5192}
!88 = !{i64 5202}
!89 = !{i64 5205}
!90 = !{i64 5209}
!91 = !{i64 5212}
!92 = !{i64 5222}
!93 = !{i64 5225}
!94 = !{i64 5229}
!95 = !{i64 5232}
!96 = !{i64 5236}
!97 = !{i64 5246}
!98 = !{i64 5249}
!99 = !{i64 5253}
!100 = !{i64 5256}
!101 = !{i64 5260}
!102 = !{i64 5270}
!103 = !{i64 5273}
!104 = !{i64 5277}
!105 = !{i64 5280}
!106 = !{i64 5290}
!107 = !{i64 5293}
!108 = !{i64 5297}
!109 = !{i64 5300}
!110 = !{i64 5304}
!111 = !{i64 5314}
!112 = !{i64 5317}
!113 = !{i64 5321}
!114 = !{i64 5324}
!115 = !{i64 5328}
!116 = !{i64 5341}
!117 = !{i64 5458}
!118 = !{i64 5464}
!119 = !{i64 5368}
!120 = !{i64 5381}
!121 = !{i64 5384}
!122 = !{i64 5393}
!123 = !{i64 5397}
!124 = !{i64 5400}
!125 = !{i64 5402}
!126 = !{i64 5419}
!127 = !{i64 5424}
!128 = !{i64 5432}
!129 = !{i64 5438}
!130 = !{i64 5445}
!131 = !{i64 5450}
!132 = !{i64 5377}
!133 = !{i64 5472}
!134 = !{i64 5488}
