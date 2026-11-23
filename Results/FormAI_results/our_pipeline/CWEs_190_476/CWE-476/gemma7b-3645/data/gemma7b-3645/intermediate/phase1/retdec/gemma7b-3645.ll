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
  %3 = call i32 @__libc_start_main(i64 5151, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @sudoku_init(i64 %arg1) local_unnamed_addr {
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
}

define i64 @sudoku_solve(i64 %arg1) local_unnamed_addr {
dec_label_pc_11d4:
  %.lcssa.reg2mem = alloca i64, !insn.addr !32
  %storemerge13.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem90 = alloca i64, !insn.addr !32
  %.reg2mem88 = alloca i32, !insn.addr !32
  %.pre1920.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem86 = alloca i32, !insn.addr !32
  %.pre1921.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem84 = alloca i64, !insn.addr !32
  %.reg2mem82 = alloca i64, !insn.addr !32
  %.reg2mem80 = alloca i32, !insn.addr !32
  %.reg2mem78 = alloca i32, !insn.addr !32
  %.pre1929.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem76 = alloca i32*, !insn.addr !32
  %storemerge2939.reg2mem = alloca i32, !insn.addr !32
  %storemerge37.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem74 = alloca i64, !insn.addr !32
  %.reg2mem72 = alloca i32, !insn.addr !32
  %.pre1925.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem70 = alloca i64, !insn.addr !32
  %.reg2mem68 = alloca i32, !insn.addr !32
  %.pre1927.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem66 = alloca i32, !insn.addr !32
  %.pre1924.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem64 = alloca i32, !insn.addr !32
  %.reg2mem62 = alloca i32, !insn.addr !32
  %.pre1922.reg2mem = alloca i32, !insn.addr !32
  %storemerge46.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem60 = alloca i64, !insn.addr !32
  %.reg2mem58 = alloca i32, !insn.addr !32
  %.reg2mem56 = alloca i32, !insn.addr !32
  %.pre1923.reg2mem = alloca i32, !insn.addr !32
  %storemerge110.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem54 = alloca i64, !insn.addr !32
  %.reg2mem52 = alloca i64, !insn.addr !32
  %.reg2mem50 = alloca i64, !insn.addr !32
  %.reg2mem48 = alloca i32, !insn.addr !32
  %.reg2mem = alloca i32, !insn.addr !32
  %.pre1928.reg2mem = alloca i32, !insn.addr !32
  %0 = add i64 %arg1, 8, !insn.addr !33
  %1 = inttoptr i64 %0 to i32*, !insn.addr !33
  %2 = load i32, i32* %1, align 4, !insn.addr !33
  %3 = icmp eq i32 %2, 0, !insn.addr !34
  store i32 %2, i32* %.pre1920.reg2mem, !insn.addr !34
  store i32 %2, i32* %.reg2mem88, !insn.addr !34
  store i64 0, i64* %.reg2mem90, !insn.addr !34
  store i32 0, i32* %storemerge13.reg2mem, !insn.addr !34
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !34
  br i1 %3, label %dec_label_pc_141b, label %dec_label_pc_13f7.preheader, !insn.addr !34

dec_label_pc_11fc:                                ; preds = %dec_label_pc_11fc.lr.ph, %dec_label_pc_13f3
  %storemerge110.reload = load i32, i32* %storemerge110.reg2mem
  %.reload55 = load i64, i64* %.reg2mem54
  %.reload53 = load i64, i64* %.reg2mem52, !insn.addr !35
  %.reload51 = load i64, i64* %.reg2mem50
  %.reload49 = load i32, i32* %.reg2mem48
  %.reload = load i32, i32* %.reg2mem
  %.pre1928.reload = load i32, i32* %.pre1928.reg2mem
  %4 = mul i64 %.reload55, 4, !insn.addr !36
  %5 = add i64 %4, %.reload53, !insn.addr !37
  %6 = inttoptr i64 %5 to i32*, !insn.addr !38
  %7 = load i32, i32* %6, align 4, !insn.addr !38
  %8 = icmp eq i32 %7, 0, !insn.addr !39
  %9 = icmp eq i1 %8, false, !insn.addr !40
  store i32 %.pre1928.reload, i32* %.pre1929.reg2mem, !insn.addr !40
  store i32 %.reload, i32* %.reg2mem78, !insn.addr !40
  store i32 %.reload49, i32* %.reg2mem80, !insn.addr !40
  store i64 %.reload51, i64* %.reg2mem82, !insn.addr !40
  store i64 %.reload53, i64* %.reg2mem84, !insn.addr !40
  br i1 %9, label %dec_label_pc_13f3, label %dec_label_pc_133d.preheader, !insn.addr !40

dec_label_pc_133d.preheader:                      ; preds = %dec_label_pc_11fc
  %10 = icmp eq i32 %.reload49, 0, !insn.addr !41
  store i32 %.pre1928.reload, i32* %.pre1927.reg2mem, !insn.addr !41
  store i32 0, i32* %.reg2mem68, !insn.addr !41
  store i64 %.reload51, i64* %.reg2mem70, !insn.addr !41
  store i32 %.pre1928.reload, i32* %.pre1925.reg2mem, !insn.addr !41
  store i32 %.reload49, i32* %.reg2mem72, !insn.addr !41
  store i64 0, i64* %.reg2mem74, !insn.addr !41
  store i32 0, i32* %storemerge37.reg2mem, !insn.addr !41
  br i1 %10, label %dec_label_pc_13b9.preheader, label %dec_label_pc_1329.preheader, !insn.addr !41

dec_label_pc_1242:                                ; preds = %dec_label_pc_1242.lr.ph, %dec_label_pc_1325
  %storemerge46.reload = load i32, i32* %storemerge46.reg2mem
  %.reload61 = load i64, i64* %.reg2mem60
  %.reload59 = load i32, i32* %.reg2mem58
  %.reload57 = load i32, i32* %.reg2mem56
  %.pre1923.reload = load i32, i32* %.pre1923.reg2mem
  %11 = load i64, i64* %41, align 8, !insn.addr !42
  %12 = mul i64 %.reload61, 4, !insn.addr !43
  %13 = add i64 %11, %12, !insn.addr !44
  %14 = inttoptr i64 %13 to i32*, !insn.addr !45
  %15 = load i32, i32* %14, align 4, !insn.addr !45
  %16 = icmp eq i32 %15, 0, !insn.addr !46
  %or.cond = or i1 %42, %16
  %17 = icmp eq i32 %storemerge46.reload, %storemerge110.reload, !insn.addr !47
  %or.cond5 = or i1 %17, %or.cond
  store i32 %.pre1923.reload, i32* %.pre1922.reg2mem, !insn.addr !48
  store i32 %.reload57, i32* %.reg2mem62, !insn.addr !48
  store i32 %.reload59, i32* %.reg2mem64, !insn.addr !48
  br i1 %or.cond5, label %dec_label_pc_1325, label %dec_label_pc_1288, !insn.addr !48

dec_label_pc_1288:                                ; preds = %dec_label_pc_1242
  %18 = load i64, i64* %68, align 8, !insn.addr !49
  %19 = add i64 %18, %4, !insn.addr !50
  %20 = inttoptr i64 %19 to i32*, !insn.addr !51
  %21 = load i32, i32* %20, align 4, !insn.addr !51
  %22 = icmp eq i32 %15, %21, !insn.addr !52
  %23 = icmp eq i1 %22, false, !insn.addr !53
  store i32 %.pre1923.reload, i32* %.pre1922.reg2mem, !insn.addr !53
  store i32 %.reload57, i32* %.reg2mem62, !insn.addr !53
  store i32 %.reload59, i32* %.reg2mem64, !insn.addr !53
  br i1 %23, label %dec_label_pc_1325, label %dec_label_pc_12d8, !insn.addr !53

dec_label_pc_12d8:                                ; preds = %dec_label_pc_1288
  store i32 %15, i32* %20, align 4, !insn.addr !54
  %.pre16 = load i32, i32* %1, align 4
  store i32 %.pre16, i32* %.pre1922.reg2mem, !insn.addr !54
  store i32 %.pre16, i32* %.reg2mem62, !insn.addr !54
  store i32 %.pre16, i32* %.reg2mem64, !insn.addr !54
  br label %dec_label_pc_1325, !insn.addr !54

dec_label_pc_1325:                                ; preds = %dec_label_pc_12d8, %dec_label_pc_1288, %dec_label_pc_1242
  %.reload65 = load i32, i32* %.reg2mem64, !insn.addr !55
  %.reload63 = load i32, i32* %.reg2mem62
  %.pre1922.reload = load i32, i32* %.pre1922.reg2mem
  %24 = add i32 %storemerge46.reload, 1, !insn.addr !56
  %25 = zext i32 %.reload65 to i64, !insn.addr !55
  %26 = sext i32 %24 to i64, !insn.addr !57
  %27 = icmp slt i64 %26, %25, !insn.addr !57
  store i32 %.pre1922.reload, i32* %.pre1923.reg2mem, !insn.addr !57
  store i32 %.reload63, i32* %.reg2mem56, !insn.addr !57
  store i32 %.reload65, i32* %.reg2mem58, !insn.addr !57
  store i64 %26, i64* %.reg2mem60, !insn.addr !57
  store i32 %24, i32* %storemerge46.reg2mem, !insn.addr !57
  store i32 %.pre1922.reload, i32* %.pre1924.reg2mem, !insn.addr !57
  store i32 %.reload63, i32* %.reg2mem66, !insn.addr !57
  br i1 %27, label %dec_label_pc_1242, label %dec_label_pc_1339, !insn.addr !57

dec_label_pc_1339:                                ; preds = %dec_label_pc_1325, %dec_label_pc_1329.preheader
  %.reload67 = load i32, i32* %.reg2mem66, !insn.addr !58
  %.pre1924.reload = load i32, i32* %.pre1924.reg2mem
  %28 = add i32 %storemerge37.reload, 1, !insn.addr !59
  %29 = zext i32 %.reload67 to i64, !insn.addr !58
  %30 = sext i32 %28 to i64, !insn.addr !41
  %31 = icmp slt i64 %30, %29, !insn.addr !41
  store i32 %.pre1924.reload, i32* %.pre1925.reg2mem, !insn.addr !41
  store i32 %.reload67, i32* %.reg2mem72, !insn.addr !41
  store i64 %30, i64* %.reg2mem74, !insn.addr !41
  store i32 %28, i32* %storemerge37.reg2mem, !insn.addr !41
  br i1 %31, label %dec_label_pc_1329.preheader, label %dec_label_pc_133d.dec_label_pc_13b9.preheader_crit_edge, !insn.addr !41

dec_label_pc_133d.dec_label_pc_13b9.preheader_crit_edge: ; preds = %dec_label_pc_1339
  %.pre17 = load i64, i64* %68, align 8
  store i32 %.pre1924.reload, i32* %.pre1927.reg2mem
  store i32 %.reload67, i32* %.reg2mem68
  store i64 %.pre17, i64* %.reg2mem70
  br label %dec_label_pc_13b9.preheader

dec_label_pc_13b9.preheader:                      ; preds = %dec_label_pc_133d.preheader, %dec_label_pc_133d.dec_label_pc_13b9.preheader_crit_edge
  %.reload71 = load i64, i64* %.reg2mem70, !insn.addr !60
  %.reload69 = load i32, i32* %.reg2mem68
  %.pre1927.reload = load i32, i32* %.pre1927.reg2mem
  %32 = add i64 %.reload71, %4, !insn.addr !61
  %33 = inttoptr i64 %32 to i32*, !insn.addr !62
  %34 = load i32, i32* %33, align 4, !insn.addr !62
  %35 = icmp eq i32 %34, 0, !insn.addr !63
  %36 = icmp eq i1 %35, false, !insn.addr !64
  %37 = icmp eq i32 %.reload69, 0, !insn.addr !65
  %or.cond47 = or i1 %36, %37
  store i32 1, i32* %storemerge2939.reg2mem, !insn.addr !64
  store i32* %33, i32** %.reg2mem76, !insn.addr !64
  store i32 %.pre1927.reload, i32* %.pre1929.reg2mem, !insn.addr !64
  store i32 %.pre1927.reload, i32* %.reg2mem78, !insn.addr !64
  store i32 %.pre1927.reload, i32* %.reg2mem80, !insn.addr !64
  store i64 %.reload71, i64* %.reg2mem82, !insn.addr !64
  store i64 %.reload71, i64* %.reg2mem84, !insn.addr !64
  br i1 %or.cond47, label %dec_label_pc_13f3, label %dec_label_pc_1356, !insn.addr !64

dec_label_pc_1329.preheader:                      ; preds = %dec_label_pc_133d.preheader, %dec_label_pc_1339
  %storemerge37.reload = load i32, i32* %storemerge37.reg2mem
  %.reload73 = load i32, i32* %.reg2mem72
  %.pre1925.reload = load i32, i32* %.pre1925.reg2mem
  %38 = icmp eq i32 %.reload73, 0, !insn.addr !57
  store i32 %.pre1925.reload, i32* %.pre1924.reg2mem, !insn.addr !57
  store i32 0, i32* %.reg2mem66, !insn.addr !57
  br i1 %38, label %dec_label_pc_1339, label %dec_label_pc_1242.lr.ph, !insn.addr !57

dec_label_pc_1242.lr.ph:                          ; preds = %dec_label_pc_1329.preheader
  %.reload75 = load i64, i64* %.reg2mem74
  %39 = mul i64 %.reload75, 8, !insn.addr !66
  %40 = add i64 %39, %arg1, !insn.addr !67
  %41 = inttoptr i64 %40 to i64*, !insn.addr !42
  %42 = icmp eq i32 %storemerge37.reload, %storemerge13.reload, !insn.addr !68
  store i32 %.pre1925.reload, i32* %.pre1923.reg2mem
  store i32 %.reload73, i32* %.reg2mem56
  store i32 %.reload73, i32* %.reg2mem58
  store i64 0, i64* %.reg2mem60
  store i32 0, i32* %storemerge46.reg2mem
  br label %dec_label_pc_1242

dec_label_pc_1356:                                ; preds = %dec_label_pc_13b9.preheader, %dec_label_pc_1356.dec_label_pc_13e3_crit_edge
  %.reload77 = load i32*, i32** %.reg2mem76
  %storemerge2939.reload = load i32, i32* %storemerge2939.reg2mem
  store i32 %storemerge2939.reload, i32* %.reload77, align 4, !insn.addr !69
  %43 = call i64 @sudoku_solve(i64 %arg1), !insn.addr !70
  %44 = load i64, i64* %68, align 8, !insn.addr !71
  %45 = add i64 %44, %4, !insn.addr !72
  %46 = inttoptr i64 %45 to i32*, !insn.addr !73
  store i32 0, i32* %46, align 4, !insn.addr !73
  %47 = load i64, i64* %68, align 8, !insn.addr !60
  %48 = add i64 %47, %4, !insn.addr !61
  %49 = inttoptr i64 %48 to i32*, !insn.addr !62
  %50 = load i32, i32* %49, align 4, !insn.addr !62
  %51 = icmp eq i32 %50, 0, !insn.addr !63
  %52 = icmp eq i1 %51, false, !insn.addr !64
  br i1 %52, label %dec_label_pc_13b9.dec_label_pc_13f3.loopexit_crit_edge, label %dec_label_pc_1356.dec_label_pc_13e3_crit_edge, !insn.addr !64

dec_label_pc_1356.dec_label_pc_13e3_crit_edge:    ; preds = %dec_label_pc_1356
  %53 = add i32 %storemerge2939.reload, 1, !insn.addr !74
  %.pre18 = load i32, i32* %1, align 4
  %54 = zext i32 %.pre18 to i64, !insn.addr !75
  %55 = sext i32 %53 to i64, !insn.addr !65
  %56 = icmp sgt i64 %55, %54, !insn.addr !65
  store i32 %53, i32* %storemerge2939.reg2mem, !insn.addr !65
  store i32* %49, i32** %.reg2mem76, !insn.addr !65
  store i32 %.pre18, i32* %.pre1929.reg2mem, !insn.addr !65
  store i32 %.pre18, i32* %.reg2mem78, !insn.addr !65
  store i32 %.pre18, i32* %.reg2mem80, !insn.addr !65
  store i64 %47, i64* %.reg2mem82, !insn.addr !65
  store i64 %47, i64* %.reg2mem84, !insn.addr !65
  br i1 %56, label %dec_label_pc_13f3, label %dec_label_pc_1356, !insn.addr !65

dec_label_pc_13b9.dec_label_pc_13f3.loopexit_crit_edge: ; preds = %dec_label_pc_1356
  %.pre19.pre = load i32, i32* %1, align 4
  store i32 %.pre19.pre, i32* %.pre1929.reg2mem
  store i32 %.pre19.pre, i32* %.reg2mem78
  store i32 %.pre19.pre, i32* %.reg2mem80
  store i64 %47, i64* %.reg2mem82
  store i64 %47, i64* %.reg2mem84
  br label %dec_label_pc_13f3

dec_label_pc_13f3:                                ; preds = %dec_label_pc_1356.dec_label_pc_13e3_crit_edge, %dec_label_pc_13b9.preheader, %dec_label_pc_13b9.dec_label_pc_13f3.loopexit_crit_edge, %dec_label_pc_11fc
  %.reload85 = load i64, i64* %.reg2mem84
  %.reload83 = load i64, i64* %.reg2mem82
  %.reload81 = load i32, i32* %.reg2mem80, !insn.addr !76
  %.reload79 = load i32, i32* %.reg2mem78
  %.pre1929.reload = load i32, i32* %.pre1929.reg2mem
  %57 = add i32 %storemerge110.reload, 1, !insn.addr !77
  %58 = zext i32 %.reload81 to i64, !insn.addr !76
  %59 = sext i32 %57 to i64, !insn.addr !78
  %60 = icmp slt i64 %59, %58, !insn.addr !78
  store i32 %.pre1929.reload, i32* %.pre1928.reg2mem, !insn.addr !78
  store i32 %.reload79, i32* %.reg2mem, !insn.addr !78
  store i32 %.reload81, i32* %.reg2mem48, !insn.addr !78
  store i64 %.reload83, i64* %.reg2mem50, !insn.addr !78
  store i64 %.reload85, i64* %.reg2mem52, !insn.addr !78
  store i64 %59, i64* %.reg2mem54, !insn.addr !78
  store i32 %57, i32* %storemerge110.reg2mem, !insn.addr !78
  store i32 %.pre1929.reload, i32* %.pre1921.reg2mem, !insn.addr !78
  store i32 %.reload79, i32* %.reg2mem86, !insn.addr !78
  br i1 %60, label %dec_label_pc_11fc, label %dec_label_pc_1407, !insn.addr !78

dec_label_pc_1407:                                ; preds = %dec_label_pc_13f3, %dec_label_pc_13f7.preheader
  %.reload87 = load i32, i32* %.reg2mem86, !insn.addr !33
  %.pre1921.reload = load i32, i32* %.pre1921.reg2mem
  %61 = add i32 %storemerge13.reload, 1, !insn.addr !79
  %62 = zext i32 %.reload87 to i64, !insn.addr !33
  %63 = sext i32 %61 to i64, !insn.addr !34
  %64 = icmp slt i64 %63, %62, !insn.addr !34
  store i32 %.pre1921.reload, i32* %.pre1920.reg2mem, !insn.addr !34
  store i32 %.reload87, i32* %.reg2mem88, !insn.addr !34
  store i64 %63, i64* %.reg2mem90, !insn.addr !34
  store i32 %61, i32* %storemerge13.reg2mem, !insn.addr !34
  store i64 %62, i64* %.lcssa.reg2mem, !insn.addr !34
  br i1 %64, label %dec_label_pc_13f7.preheader, label %dec_label_pc_141b, !insn.addr !34

dec_label_pc_13f7.preheader:                      ; preds = %dec_label_pc_11d4, %dec_label_pc_1407
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload89 = load i32, i32* %.reg2mem88
  %.pre1920.reload = load i32, i32* %.pre1920.reg2mem
  %65 = icmp eq i32 %.reload89, 0, !insn.addr !78
  store i32 %.pre1920.reload, i32* %.pre1921.reg2mem, !insn.addr !78
  store i32 0, i32* %.reg2mem86, !insn.addr !78
  br i1 %65, label %dec_label_pc_1407, label %dec_label_pc_11fc.lr.ph, !insn.addr !78

dec_label_pc_11fc.lr.ph:                          ; preds = %dec_label_pc_13f7.preheader
  %.reload91 = load i64, i64* %.reg2mem90
  %66 = mul i64 %.reload91, 8, !insn.addr !80
  %67 = add i64 %66, %arg1, !insn.addr !81
  %68 = inttoptr i64 %67 to i64*, !insn.addr !35
  %.pre = load i64, i64* %68, align 8
  store i32 %.pre1920.reload, i32* %.pre1928.reg2mem
  store i32 %.reload89, i32* %.reg2mem
  store i32 %.reload89, i32* %.reg2mem48
  store i64 %.pre, i64* %.reg2mem50
  store i64 %.pre, i64* %.reg2mem52
  store i64 0, i64* %.reg2mem54
  store i32 0, i32* %storemerge110.reg2mem
  br label %dec_label_pc_11fc

dec_label_pc_141b:                                ; preds = %dec_label_pc_1407, %dec_label_pc_11d4
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !82

; uselistorder directives
  uselistorder i64* %68, { 1, 4, 0, 2, 3 }
  uselistorder i32 %.reload89, { 2, 1, 0 }
  uselistorder i32 %.reload81, { 1, 0 }
  uselistorder i64 %47, { 1, 3, 0, 2, 4 }
  uselistorder i32 %storemerge2939.reload, { 1, 0 }
  uselistorder i32 %.reload73, { 2, 1, 0 }
  uselistorder i32 %.pre1924.reload, { 1, 0 }
  uselistorder i32 %.reload67, { 1, 0, 2 }
  uselistorder i32 %.reload65, { 1, 0 }
  uselistorder i32 %.pre1923.reload, { 1, 0 }
  uselistorder i32 %.reload57, { 1, 0 }
  uselistorder i32 %.reload59, { 1, 0 }
  uselistorder i32 %storemerge46.reload, { 1, 0 }
  uselistorder i64 %4, { 4, 3, 2, 1, 0 }
  uselistorder i32 %.pre1928.reload, { 1, 2, 0 }
  uselistorder i32 %.reload49, { 1, 2, 0 }
  uselistorder i64 %.reload51, { 1, 0 }
  uselistorder i32 %storemerge110.reload, { 1, 0 }
  uselistorder i32* %.pre1928.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem48, { 2, 1, 0 }
  uselistorder i64* %.reg2mem50, { 2, 1, 0 }
  uselistorder i64* %.reg2mem52, { 2, 1, 0 }
  uselistorder i64* %.reg2mem54, { 2, 1, 0 }
  uselistorder i32* %storemerge110.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.pre1923.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem56, { 2, 1, 0 }
  uselistorder i32* %.reg2mem58, { 2, 1, 0 }
  uselistorder i64* %.reg2mem60, { 2, 1, 0 }
  uselistorder i32* %storemerge46.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.pre1922.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %.reg2mem62, { 0, 3, 2, 1 }
  uselistorder i32* %.reg2mem64, { 0, 3, 2, 1 }
  uselistorder i32* %.pre1924.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem66, { 2, 0, 1 }
  uselistorder i32* %.pre1925.reg2mem, { 0, 2, 1 }
  uselistorder i32* %.reg2mem72, { 0, 2, 1 }
  uselistorder i64* %.reg2mem74, { 0, 2, 1 }
  uselistorder i32* %storemerge37.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge2939.reg2mem, { 2, 0, 1 }
  uselistorder i32** %.reg2mem76, { 2, 0, 1 }
  uselistorder i32* %.pre1929.reg2mem, { 0, 3, 1, 2, 4 }
  uselistorder i32* %.reg2mem78, { 0, 3, 1, 2, 4 }
  uselistorder i32* %.reg2mem80, { 0, 3, 1, 2, 4 }
  uselistorder i64* %.reg2mem82, { 0, 3, 1, 2, 4 }
  uselistorder i64* %.reg2mem84, { 0, 3, 1, 2, 4 }
  uselistorder i32* %.pre1921.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem86, { 2, 0, 1 }
  uselistorder i32* %.pre1920.reg2mem, { 0, 2, 1 }
  uselistorder i32* %.reg2mem88, { 0, 2, 1 }
  uselistorder i64* %.reg2mem90, { 0, 2, 1 }
  uselistorder i32* %storemerge13.reg2mem, { 0, 2, 1 }
  uselistorder i1 false, { 1, 0, 2, 3, 4 }
  uselistorder i64 %arg1, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_13f7.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1407, { 1, 0 }
  uselistorder label %dec_label_pc_13f3, { 2, 0, 1, 3 }
  uselistorder label %dec_label_pc_1356, { 1, 0 }
  uselistorder label %dec_label_pc_1329.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13b9.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1339, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_141f:
  %storemerge4.reg2mem = alloca i32, !insn.addr !83
  %.reg2mem7 = alloca i64, !insn.addr !83
  %.reg2mem5 = alloca i32, !insn.addr !83
  %storemerge23.reg2mem = alloca i32, !insn.addr !83
  %.reg2mem = alloca i64, !insn.addr !83
  %0 = call i64 @sudoku_init(i64 9), !insn.addr !84
  %1 = call i64 @sudoku_solve(i64 %0), !insn.addr !85
  %2 = add i64 %0, 8, !insn.addr !86
  %3 = inttoptr i64 %2 to i32*, !insn.addr !86
  %4 = load i32, i32* %3, align 4, !insn.addr !86
  %5 = icmp eq i32 %4, 0, !insn.addr !87
  br i1 %5, label %dec_label_pc_14bd, label %dec_label_pc_1497.preheader.lr.ph, !insn.addr !87

dec_label_pc_1497.preheader.lr.ph:                ; preds = %dec_label_pc_141f
  %6 = inttoptr i64 %0 to i64*
  store i32 %4, i32* %.reg2mem5
  store i64 0, i64* %.reg2mem7
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_1497.preheader

dec_label_pc_1457:                                ; preds = %dec_label_pc_1457.lr.ph, %dec_label_pc_1457
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %7 = load i64, i64* %6, align 8, !insn.addr !88
  %8 = add i64 %7, %29, !insn.addr !89
  %9 = inttoptr i64 %8 to i64*, !insn.addr !90
  %10 = load i64, i64* %9, align 8, !insn.addr !90
  %11 = mul i64 %.reload, 4, !insn.addr !91
  %12 = add i64 %10, %11, !insn.addr !92
  %13 = inttoptr i64 %12 to i32*, !insn.addr !93
  %14 = load i32, i32* %13, align 4, !insn.addr !93
  %15 = zext i32 %14 to i64, !insn.addr !94
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %15), !insn.addr !95
  %17 = add i32 %storemerge23.reload, 1, !insn.addr !96
  %18 = load i32, i32* %3, align 4, !insn.addr !97
  %19 = zext i32 %18 to i64, !insn.addr !97
  %20 = sext i32 %17 to i64, !insn.addr !98
  %21 = icmp slt i64 %20, %19, !insn.addr !98
  store i64 %20, i64* %.reg2mem, !insn.addr !98
  store i32 %17, i32* %storemerge23.reg2mem, !insn.addr !98
  br i1 %21, label %dec_label_pc_1457, label %dec_label_pc_14a3, !insn.addr !98

dec_label_pc_14a3:                                ; preds = %dec_label_pc_1457, %dec_label_pc_1497.preheader
  %22 = call i32 @putchar(i32 10), !insn.addr !99
  %23 = add i32 %storemerge4.reload, 1, !insn.addr !100
  %24 = load i32, i32* %3, align 4, !insn.addr !86
  %25 = zext i32 %24 to i64, !insn.addr !86
  %26 = sext i32 %23 to i64, !insn.addr !87
  %27 = icmp slt i64 %26, %25, !insn.addr !87
  store i32 %24, i32* %.reg2mem5, !insn.addr !87
  store i64 %26, i64* %.reg2mem7, !insn.addr !87
  store i32 %23, i32* %storemerge4.reg2mem, !insn.addr !87
  br i1 %27, label %dec_label_pc_1497.preheader, label %dec_label_pc_14bd, !insn.addr !87

dec_label_pc_1497.preheader:                      ; preds = %dec_label_pc_1497.preheader.lr.ph, %dec_label_pc_14a3
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload6 = load i32, i32* %.reg2mem5, !insn.addr !97
  %28 = icmp eq i32 %.reload6, 0, !insn.addr !98
  br i1 %28, label %dec_label_pc_14a3, label %dec_label_pc_1457.lr.ph, !insn.addr !98

dec_label_pc_1457.lr.ph:                          ; preds = %dec_label_pc_1497.preheader
  %.reload8 = load i64, i64* %.reg2mem7
  %29 = mul i64 %.reload8, 8, !insn.addr !101
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge23.reg2mem
  br label %dec_label_pc_1457

dec_label_pc_14bd:                                ; preds = %dec_label_pc_14a3, %dec_label_pc_141f
  ret i64 0, !insn.addr !102

; uselistorder directives
  uselistorder i32* %3, { 2, 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 1, 0 }
  uselistorder i64 0, { 8, 1, 10, 11, 0, 6, 5, 4, 2, 3, 13, 9, 7, 14, 12 }
  uselistorder i32 0, { 1, 10, 0, 11, 8, 3, 14, 18, 17, 7, 6, 12, 9, 16, 19, 4, 5, 13, 20, 2, 15 }
  uselistorder i64 8, { 0, 3, 1, 2, 4, 5 }
  uselistorder i64 (i64)* @sudoku_solve, { 1, 0 }
  uselistorder label %dec_label_pc_1497.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_14a3, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !103

; uselistorder directives
  uselistorder i32 1, { 1, 49, 48, 6, 5, 4, 3, 2, 54, 51, 50, 20, 53, 52, 45, 44, 43, 42, 41, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 0, 47, 46 }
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
!33 = !{i64 5135}
!34 = !{i64 5141}
!35 = !{i64 4624}
!36 = !{i64 4633}
!37 = !{i64 4637}
!38 = !{i64 4640}
!39 = !{i64 4642}
!40 = !{i64 4644}
!41 = !{i64 4935}
!42 = !{i64 4694}
!43 = !{i64 4703}
!44 = !{i64 4707}
!45 = !{i64 4710}
!46 = !{i64 4712}
!47 = !{i64 4735}
!48 = !{i64 4714}
!49 = !{i64 4802}
!50 = !{i64 4815}
!51 = !{i64 4818}
!52 = !{i64 4820}
!53 = !{i64 4822}
!54 = !{i64 4899}
!55 = !{i64 4909}
!56 = !{i64 4901}
!57 = !{i64 4915}
!58 = !{i64 4929}
!59 = !{i64 4921}
!60 = !{i64 5069}
!61 = !{i64 5082}
!62 = !{i64 5085}
!63 = !{i64 5087}
!64 = !{i64 5089}
!65 = !{i64 5101}
!66 = !{i64 4687}
!67 = !{i64 4691}
!68 = !{i64 4723}
!69 = !{i64 4989}
!70 = !{i64 4998}
!71 = !{i64 5023}
!72 = !{i64 5036}
!73 = !{i64 5039}
!74 = !{i64 5045}
!75 = !{i64 5095}
!76 = !{i64 5115}
!77 = !{i64 5107}
!78 = !{i64 5121}
!79 = !{i64 5127}
!80 = !{i64 4617}
!81 = !{i64 4621}
!82 = !{i64 5150}
!83 = !{i64 5151}
!84 = !{i64 5168}
!85 = !{i64 5184}
!86 = !{i64 5301}
!87 = !{i64 5307}
!88 = !{i64 5211}
!89 = !{i64 5224}
!90 = !{i64 5227}
!91 = !{i64 5236}
!92 = !{i64 5240}
!93 = !{i64 5243}
!94 = !{i64 5245}
!95 = !{i64 5262}
!96 = !{i64 5267}
!97 = !{i64 5275}
!98 = !{i64 5281}
!99 = !{i64 5288}
!100 = !{i64 5293}
!101 = !{i64 5220}
!102 = !{i64 5315}
!103 = !{i64 5328}
