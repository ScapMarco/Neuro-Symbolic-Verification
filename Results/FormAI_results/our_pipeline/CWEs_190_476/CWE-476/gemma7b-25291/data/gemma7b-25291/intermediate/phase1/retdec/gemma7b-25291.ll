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

define void @function_1080(i64* %ptr) local_unnamed_addr {
dec_label_pc_1080:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1090(i32 %c) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5089, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @sudoku_new(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = call i64* @malloc(i32 16), !insn.addr !27
  %2 = ptrtoint i64* %1 to i64, !insn.addr !27
  %sext = mul i64 %arg1, 4294967296
  %3 = ashr exact i64 %sext, 32, !insn.addr !28
  %4 = mul nsw i64 %3, %3, !insn.addr !28
  %.tr = trunc i64 %4 to i32
  %5 = mul i32 %.tr, 4, !insn.addr !29
  %6 = call i64* @malloc(i32 %5), !insn.addr !29
  %7 = ptrtoint i64* %6 to i64, !insn.addr !29
  store i64 %7, i64* %1, align 8, !insn.addr !30
  %8 = add i64 %2, 8, !insn.addr !31
  %9 = inttoptr i64 %8 to i32*, !insn.addr !31
  store i32 %0, i32* %9, align 4, !insn.addr !31
  ret i64 %2, !insn.addr !32
}

define i64 @sudoku_solve(i64 %arg1) local_unnamed_addr {
dec_label_pc_11f4:
  %.lcssa5.reg2mem = alloca i64, !insn.addr !33
  %storemerge8.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem29 = alloca i64, !insn.addr !33
  %.reg2mem27 = alloca i32, !insn.addr !33
  %.reg2mem25 = alloca i32, !insn.addr !33
  %.reg2mem23 = alloca i32, !insn.addr !33
  %.reg2mem21 = alloca i32, !insn.addr !33
  %storemerge26.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem19 = alloca i64, !insn.addr !33
  %storemerge17.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem17 = alloca i64, !insn.addr !33
  %.reg2mem15 = alloca i32, !insn.addr !33
  %.reg2mem = alloca i32, !insn.addr !33
  %0 = add i64 %arg1, 8, !insn.addr !34
  %1 = inttoptr i64 %0 to i32*, !insn.addr !34
  %2 = load i32, i32* %1, align 4, !insn.addr !34
  %3 = icmp eq i32 %2, 0, !insn.addr !35
  store i32 %2, i32* %.reg2mem27, !insn.addr !35
  store i64 0, i64* %.reg2mem29, !insn.addr !35
  store i32 0, i32* %storemerge8.reg2mem, !insn.addr !35
  store i64 0, i64* %.lcssa5.reg2mem, !insn.addr !35
  br i1 %3, label %dec_label_pc_13dd, label %dec_label_pc_13b9.preheader, !insn.addr !35

dec_label_pc_1218:                                ; preds = %dec_label_pc_1218.lr.ph, %dec_label_pc_13b5
  %storemerge17.reload = load i32, i32* %storemerge17.reg2mem
  %.reload18 = load i64, i64* %.reg2mem17
  %.reload16 = load i32, i32* %.reg2mem15
  %.reload = load i32, i32* %.reg2mem
  %4 = mul i64 %.reload18, 4, !insn.addr !36
  %5 = add i64 %43, %4
  %6 = inttoptr i64 %5 to i32*
  %7 = load i32, i32* %6, align 4, !insn.addr !37
  %8 = icmp eq i32 %7, 0, !insn.addr !38
  %9 = icmp eq i1 %8, false, !insn.addr !39
  %10 = icmp eq i32 %.reload16, 0, !insn.addr !40
  %or.cond = or i1 %10, %9
  store i32 %.reload, i32* %.reg2mem21, !insn.addr !39
  store i32 %.reload16, i32* %.reg2mem23, !insn.addr !39
  br i1 %or.cond, label %dec_label_pc_13b5, label %dec_label_pc_1252.preheader, !insn.addr !39

dec_label_pc_1252.preheader:                      ; preds = %dec_label_pc_1218
  %11 = zext i32 %.reload16 to i64
  store i64 0, i64* %.reg2mem19
  store i32 0, i32* %storemerge26.reg2mem
  br label %dec_label_pc_1252

dec_label_pc_1252:                                ; preds = %dec_label_pc_1252.preheader, %dec_label_pc_13a1
  %storemerge26.reload = load i32, i32* %storemerge26.reg2mem
  %.reload20 = load i64, i64* %.reg2mem19
  %12 = mul i64 %.reload20, 8, !insn.addr !41
  %13 = add i64 %12, %arg1, !insn.addr !42
  %14 = inttoptr i64 %13 to i64*, !insn.addr !43
  %15 = load i64, i64* %14, align 8, !insn.addr !43
  %16 = add i64 %15, %4, !insn.addr !44
  %17 = inttoptr i64 %16 to i32*, !insn.addr !45
  %18 = load i32, i32* %17, align 4, !insn.addr !45
  %19 = icmp eq i32 %18, 0, !insn.addr !46
  br i1 %19, label %dec_label_pc_13a1, label %dec_label_pc_1280, !insn.addr !47

dec_label_pc_1280:                                ; preds = %dec_label_pc_1252
  %20 = mul i64 %.reload20, 4, !insn.addr !48
  %21 = add i64 %20, %43, !insn.addr !49
  %22 = inttoptr i64 %21 to i32*, !insn.addr !50
  %23 = load i32, i32* %22, align 4, !insn.addr !50
  %24 = icmp eq i32 %23, 0, !insn.addr !51
  br i1 %24, label %dec_label_pc_13a1, label %dec_label_pc_12ae, !insn.addr !52

dec_label_pc_12ae:                                ; preds = %dec_label_pc_1280
  %25 = icmp eq i32 %7, %18, !insn.addr !53
  %26 = icmp eq i32 %7, %23, !insn.addr !54
  %27 = icmp eq i1 %25, %26
  store i32 %2, i32* %.reg2mem21, !insn.addr !55
  store i32 %2, i32* %.reg2mem23, !insn.addr !55
  br i1 %27, label %dec_label_pc_13b5, label %dec_label_pc_13a1, !insn.addr !55

dec_label_pc_13a1:                                ; preds = %dec_label_pc_12ae, %dec_label_pc_1280, %dec_label_pc_1252
  %28 = add i32 %storemerge26.reload, 1, !insn.addr !56
  %29 = sext i32 %28 to i64, !insn.addr !40
  %30 = icmp slt i64 %29, %11, !insn.addr !40
  store i64 %29, i64* %.reg2mem19, !insn.addr !40
  store i32 %28, i32* %storemerge26.reg2mem, !insn.addr !40
  store i32 %.reload, i32* %.reg2mem21, !insn.addr !40
  store i32 %.reload16, i32* %.reg2mem23, !insn.addr !40
  br i1 %30, label %dec_label_pc_1252, label %dec_label_pc_13b5, !insn.addr !40

dec_label_pc_13b5:                                ; preds = %dec_label_pc_13a1, %dec_label_pc_12ae, %dec_label_pc_1218
  %.reload24 = load i32, i32* %.reg2mem23, !insn.addr !57
  %.reload22 = load i32, i32* %.reg2mem21
  %31 = add i32 %storemerge17.reload, 1, !insn.addr !58
  %32 = zext i32 %.reload24 to i64, !insn.addr !57
  %33 = sext i32 %31 to i64, !insn.addr !59
  %34 = icmp slt i64 %33, %32, !insn.addr !59
  store i32 %.reload22, i32* %.reg2mem, !insn.addr !59
  store i32 %.reload24, i32* %.reg2mem15, !insn.addr !59
  store i64 %33, i64* %.reg2mem17, !insn.addr !59
  store i32 %31, i32* %storemerge17.reg2mem, !insn.addr !59
  store i32 %.reload22, i32* %.reg2mem25, !insn.addr !59
  br i1 %34, label %dec_label_pc_1218, label %dec_label_pc_13c9, !insn.addr !59

dec_label_pc_13c9:                                ; preds = %dec_label_pc_13b5, %dec_label_pc_13b9.preheader
  %.reload26 = load i32, i32* %.reg2mem25, !insn.addr !34
  %35 = add i32 %storemerge8.reload, 1, !insn.addr !60
  %36 = zext i32 %.reload26 to i64, !insn.addr !34
  %37 = sext i32 %35 to i64, !insn.addr !35
  %38 = icmp slt i64 %37, %36, !insn.addr !35
  store i32 %.reload26, i32* %.reg2mem27, !insn.addr !35
  store i64 %37, i64* %.reg2mem29, !insn.addr !35
  store i32 %35, i32* %storemerge8.reg2mem, !insn.addr !35
  store i64 %36, i64* %.lcssa5.reg2mem, !insn.addr !35
  br i1 %38, label %dec_label_pc_13b9.preheader, label %dec_label_pc_13dd, !insn.addr !35

dec_label_pc_13b9.preheader:                      ; preds = %dec_label_pc_11f4, %dec_label_pc_13c9
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload28 = load i32, i32* %.reg2mem27
  %39 = icmp eq i32 %.reload28, 0, !insn.addr !59
  store i32 0, i32* %.reg2mem25, !insn.addr !59
  br i1 %39, label %dec_label_pc_13c9, label %dec_label_pc_1218.lr.ph, !insn.addr !59

dec_label_pc_1218.lr.ph:                          ; preds = %dec_label_pc_13b9.preheader
  %.reload30 = load i64, i64* %.reg2mem29
  %40 = mul i64 %.reload30, 8, !insn.addr !61
  %41 = add i64 %40, %arg1, !insn.addr !62
  %42 = inttoptr i64 %41 to i64*, !insn.addr !63
  %43 = load i64, i64* %42, align 8, !insn.addr !63
  store i32 %.reload28, i32* %.reg2mem
  store i32 %.reload28, i32* %.reg2mem15
  store i64 0, i64* %.reg2mem17
  store i32 0, i32* %storemerge17.reg2mem
  br label %dec_label_pc_1218

dec_label_pc_13dd:                                ; preds = %dec_label_pc_13c9, %dec_label_pc_11f4
  %.lcssa5.reload = load i64, i64* %.lcssa5.reg2mem
  ret i64 %.lcssa5.reload, !insn.addr !64

; uselistorder directives
  uselistorder i64 %43, { 1, 0 }
  uselistorder i32 %.reload28, { 2, 1, 0 }
  uselistorder i32 %.reload24, { 1, 0 }
  uselistorder i64 %.reload20, { 1, 0 }
  uselistorder i32 %7, { 1, 0, 2 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i32 %.reload16, { 0, 2, 1, 3 }
  uselistorder i32 %2, { 1, 2, 0, 3 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem15, { 2, 1, 0 }
  uselistorder i64* %.reg2mem17, { 2, 1, 0 }
  uselistorder i32* %storemerge17.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem19, { 2, 0, 1 }
  uselistorder i32* %storemerge26.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem25, { 2, 0, 1 }
  uselistorder i32* %.reg2mem27, { 0, 2, 1 }
  uselistorder i64* %.reg2mem29, { 0, 2, 1 }
  uselistorder i32* %storemerge8.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg1, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13b9.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13c9, { 1, 0 }
  uselistorder label %dec_label_pc_1252, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13e1:
  %storemerge4.reg2mem = alloca i32, !insn.addr !65
  %.reg2mem7 = alloca i64, !insn.addr !65
  %.reg2mem5 = alloca i32, !insn.addr !65
  %storemerge23.reg2mem = alloca i32, !insn.addr !65
  %.reg2mem = alloca i64, !insn.addr !65
  %0 = call i64 @sudoku_new(i64 9), !insn.addr !66
  %1 = call i64* @malloc(i32 324), !insn.addr !67
  %2 = ptrtoint i64* %1 to i64, !insn.addr !67
  %3 = inttoptr i64 %0 to i64*, !insn.addr !68
  store i64 %2, i64* %3, align 8, !insn.addr !68
  %4 = load i64, i64* %1, align 8, !insn.addr !69
  %5 = inttoptr i64 %4 to i32*, !insn.addr !70
  store i32 5, i32* %5, align 4, !insn.addr !70
  %6 = load i64, i64* %3, align 8, !insn.addr !71
  %7 = add i64 %6, 16, !insn.addr !72
  %8 = inttoptr i64 %7 to i64*, !insn.addr !73
  %9 = load i64, i64* %8, align 8, !insn.addr !73
  %10 = add i64 %9, 8, !insn.addr !74
  %11 = inttoptr i64 %10 to i32*, !insn.addr !75
  store i32 6, i32* %11, align 4, !insn.addr !75
  %12 = load i64, i64* %3, align 8, !insn.addr !76
  %13 = add i64 %12, 32, !insn.addr !77
  %14 = inttoptr i64 %13 to i64*, !insn.addr !78
  %15 = load i64, i64* %14, align 8, !insn.addr !78
  %16 = add i64 %15, 16, !insn.addr !79
  %17 = inttoptr i64 %16 to i32*, !insn.addr !80
  store i32 1, i32* %17, align 4, !insn.addr !80
  %18 = load i64, i64* %3, align 8, !insn.addr !81
  %19 = add i64 %18, 48, !insn.addr !82
  %20 = inttoptr i64 %19 to i64*, !insn.addr !83
  %21 = load i64, i64* %20, align 8, !insn.addr !83
  %22 = add i64 %21, 24, !insn.addr !84
  %23 = inttoptr i64 %22 to i32*, !insn.addr !85
  store i32 3, i32* %23, align 4, !insn.addr !85
  %24 = load i64, i64* %3, align 8, !insn.addr !86
  %25 = add i64 %24, 64, !insn.addr !87
  %26 = inttoptr i64 %25 to i64*, !insn.addr !88
  %27 = load i64, i64* %26, align 8, !insn.addr !88
  %28 = add i64 %27, 32, !insn.addr !89
  %29 = inttoptr i64 %28 to i32*, !insn.addr !90
  store i32 4, i32* %29, align 4, !insn.addr !90
  %30 = call i64 @sudoku_solve(i64 %0), !insn.addr !91
  %31 = add i64 %0, 8, !insn.addr !92
  %32 = inttoptr i64 %31 to i32*, !insn.addr !92
  %33 = load i32, i32* %32, align 4, !insn.addr !92
  %34 = icmp eq i32 %33, 0, !insn.addr !93
  store i32 %33, i32* %.reg2mem5, !insn.addr !93
  store i64 0, i64* %.reg2mem7, !insn.addr !93
  store i32 0, i32* %storemerge4.reg2mem, !insn.addr !93
  br i1 %34, label %dec_label_pc_1503, label %dec_label_pc_14dd.preheader, !insn.addr !93

dec_label_pc_149d:                                ; preds = %dec_label_pc_149d.lr.ph, %dec_label_pc_149d
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %35 = load i64, i64* %3, align 8, !insn.addr !94
  %36 = add i64 %35, %57, !insn.addr !95
  %37 = inttoptr i64 %36 to i64*, !insn.addr !96
  %38 = load i64, i64* %37, align 8, !insn.addr !96
  %39 = mul i64 %.reload, 4, !insn.addr !97
  %40 = add i64 %38, %39, !insn.addr !98
  %41 = inttoptr i64 %40 to i32*, !insn.addr !99
  %42 = load i32, i32* %41, align 4, !insn.addr !99
  %43 = zext i32 %42 to i64, !insn.addr !100
  %44 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %43), !insn.addr !101
  %45 = add i32 %storemerge23.reload, 1, !insn.addr !102
  %46 = load i32, i32* %32, align 4, !insn.addr !103
  %47 = zext i32 %46 to i64, !insn.addr !103
  %48 = sext i32 %45 to i64, !insn.addr !104
  %49 = icmp slt i64 %48, %47, !insn.addr !104
  store i64 %48, i64* %.reg2mem, !insn.addr !104
  store i32 %45, i32* %storemerge23.reg2mem, !insn.addr !104
  br i1 %49, label %dec_label_pc_149d, label %dec_label_pc_14e9, !insn.addr !104

dec_label_pc_14e9:                                ; preds = %dec_label_pc_149d, %dec_label_pc_14dd.preheader
  %50 = call i32 @putchar(i32 10), !insn.addr !105
  %51 = add i32 %storemerge4.reload, 1, !insn.addr !106
  %52 = load i32, i32* %32, align 4, !insn.addr !92
  %53 = zext i32 %52 to i64, !insn.addr !92
  %54 = sext i32 %51 to i64, !insn.addr !93
  %55 = icmp slt i64 %54, %53, !insn.addr !93
  store i32 %52, i32* %.reg2mem5, !insn.addr !93
  store i64 %54, i64* %.reg2mem7, !insn.addr !93
  store i32 %51, i32* %storemerge4.reg2mem, !insn.addr !93
  br i1 %55, label %dec_label_pc_14dd.preheader, label %dec_label_pc_1503, !insn.addr !93

dec_label_pc_14dd.preheader:                      ; preds = %dec_label_pc_13e1, %dec_label_pc_14e9
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload6 = load i32, i32* %.reg2mem5, !insn.addr !103
  %56 = icmp eq i32 %.reload6, 0, !insn.addr !104
  br i1 %56, label %dec_label_pc_14e9, label %dec_label_pc_149d.lr.ph, !insn.addr !104

dec_label_pc_149d.lr.ph:                          ; preds = %dec_label_pc_14dd.preheader
  %.reload8 = load i64, i64* %.reg2mem7
  %57 = mul i64 %.reload8, 8, !insn.addr !107
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge23.reg2mem
  br label %dec_label_pc_149d

dec_label_pc_1503:                                ; preds = %dec_label_pc_14e9, %dec_label_pc_13e1
  %58 = load i64, i64* %3, align 8, !insn.addr !108
  %59 = inttoptr i64 %58 to i64*, !insn.addr !109
  call void @free(i64* %59), !insn.addr !109
  call void @free(i64* %3), !insn.addr !110
  ret i64 0, !insn.addr !111

; uselistorder directives
  uselistorder i32* %32, { 2, 1, 0 }
  uselistorder i64* %3, { 1, 0, 2, 3, 4, 5, 6, 7 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem5, { 0, 2, 1 }
  uselistorder i64* %.reg2mem7, { 0, 2, 1 }
  uselistorder i32* %storemerge4.reg2mem, { 0, 2, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 0, { 7, 1, 9, 10, 0, 5, 4, 2, 3, 12, 8, 6, 13, 11 }
  uselistorder i32 0, { 1, 7, 0, 8, 5, 3, 9, 11, 12, 4, 6, 13, 2, 10 }
  uselistorder i32 4, { 1, 0 }
  uselistorder i64 32, { 1, 2, 0 }
  uselistorder i64 8, { 0, 3, 4, 1, 2, 5, 6 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_14dd.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_14e9, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1528:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !112

; uselistorder directives
  uselistorder i32 1, { 1, 23, 22, 24, 6, 5, 4, 3, 2, 27, 26, 25, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 0, 21, 20 }
}

declare void @free(i64*) local_unnamed_addr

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
!26 = !{i64 4533}
!27 = !{i64 4541}
!28 = !{i64 4553}
!29 = !{i64 4565}
!30 = !{i64 4577}
!31 = !{i64 4587}
!32 = !{i64 4595}
!33 = !{i64 4596}
!34 = !{i64 5073}
!35 = !{i64 5079}
!36 = !{i64 4661}
!37 = !{i64 4668}
!38 = !{i64 4670}
!39 = !{i64 4672}
!40 = !{i64 5039}
!41 = !{i64 4703}
!42 = !{i64 4707}
!43 = !{i64 4710}
!44 = !{i64 4723}
!45 = !{i64 4726}
!46 = !{i64 4728}
!47 = !{i64 4730}
!48 = !{i64 4765}
!49 = !{i64 4769}
!50 = !{i64 4772}
!51 = !{i64 4774}
!52 = !{i64 4776}
!53 = !{i64 4858}
!54 = !{i64 4942}
!55 = !{i64 4860}
!56 = !{i64 5025}
!57 = !{i64 5053}
!58 = !{i64 5045}
!59 = !{i64 5059}
!60 = !{i64 5065}
!61 = !{i64 4645}
!62 = !{i64 4649}
!63 = !{i64 4652}
!64 = !{i64 5088}
!65 = !{i64 5089}
!66 = !{i64 5106}
!67 = !{i64 5120}
!68 = !{i64 5132}
!69 = !{i64 5142}
!70 = !{i64 5145}
!71 = !{i64 5155}
!72 = !{i64 5158}
!73 = !{i64 5162}
!74 = !{i64 5165}
!75 = !{i64 5169}
!76 = !{i64 5179}
!77 = !{i64 5182}
!78 = !{i64 5186}
!79 = !{i64 5189}
!80 = !{i64 5193}
!81 = !{i64 5203}
!82 = !{i64 5206}
!83 = !{i64 5210}
!84 = !{i64 5213}
!85 = !{i64 5217}
!86 = !{i64 5227}
!87 = !{i64 5230}
!88 = !{i64 5234}
!89 = !{i64 5237}
!90 = !{i64 5241}
!91 = !{i64 5254}
!92 = !{i64 5371}
!93 = !{i64 5377}
!94 = !{i64 5281}
!95 = !{i64 5294}
!96 = !{i64 5297}
!97 = !{i64 5306}
!98 = !{i64 5310}
!99 = !{i64 5313}
!100 = !{i64 5315}
!101 = !{i64 5332}
!102 = !{i64 5337}
!103 = !{i64 5345}
!104 = !{i64 5351}
!105 = !{i64 5358}
!106 = !{i64 5363}
!107 = !{i64 5290}
!108 = !{i64 5383}
!109 = !{i64 5389}
!110 = !{i64 5401}
!111 = !{i64 5412}
!112 = !{i64 5428}
