source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_368 = local_unnamed_addr global i64 85899345924
@global_var_2008 = constant [32 x i8] c"Enter the number of sentences: \00"
@global_var_2028 = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [36 x i8] c"Enter the maximum sentence length: \00"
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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1100(i64* %ptr) local_unnamed_addr {
dec_label_pc_1100:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1110(i32 %c) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @toupper(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1160(i32 %seed) local_unnamed_addr {
dec_label_pc_1160:
  call void @srand(i32 %seed), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1170(i32* %timer) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @time(i32* %timer), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1180(i32 %size) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i8* @function_11a0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i8* @strcat(i8* %dest, i8* %src), !insn.addr !17
  ret i8* %0, !insn.addr !17
}

define i32 @function_11b0() local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @rand(), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5594, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @generate_random_sentence(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %.pre-phi14.reg2mem = alloca i8*, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %storemerge35.reg2mem = alloca i32, !insn.addr !34
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-8 = alloca i64, align 8
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !35
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %2 = call i32 @time(i32* null), !insn.addr !37
  call void @srand(i32 %2), !insn.addr !38
  %3 = trunc i64 %0 to i32, !insn.addr !39
  %4 = icmp sgt i32 %3, 0
  br i1 %4, label %dec_label_pc_12f5.lr.ph, label %dec_label_pc_144b.preheader.dec_label_pc_1459_crit_edge, !insn.addr !40

dec_label_pc_12f5.lr.ph:                          ; preds = %dec_label_pc_12a9
  %5 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !41
  %6 = add i64 %5, -832
  %wide.trip.count11 = and i64 %0, 4294967295
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_12f5

dec_label_pc_12f5:                                ; preds = %dec_label_pc_13b8, %dec_label_pc_12f5.lr.ph
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %7 = call i32 @rand(), !insn.addr !42
  %8 = srem i32 %7, 10
  %9 = add nsw i32 %8, 1, !insn.addr !43
  %10 = call i64* @malloc(i32 %9), !insn.addr !44
  %11 = bitcast i64* %10 to i8*
  store i8 0, i8* %11, align 1, !insn.addr !45
  %12 = call i32 @strlen(i8* %11), !insn.addr !46
  %13 = icmp eq i32 %12, 0, !insn.addr !47
  %.pre = ptrtoint i64* %10 to i64
  store i32 0, i32* %storemerge35.reg2mem, !insn.addr !48
  br i1 %13, label %dec_label_pc_13b8, label %dec_label_pc_134d, !insn.addr !48

dec_label_pc_134d:                                ; preds = %dec_label_pc_12f5, %dec_label_pc_134d
  %storemerge35.reload = load i32, i32* %storemerge35.reg2mem
  %14 = call i32 @rand(), !insn.addr !49
  %15 = srem i32 %14, 26
  %16 = add nsw i32 %15, 65, !insn.addr !50
  %17 = call i32 @toupper(i32 %16), !insn.addr !51
  %18 = sext i32 %storemerge35.reload to i64, !insn.addr !52
  %19 = add i64 %18, %.pre, !insn.addr !53
  %20 = trunc i32 %17 to i8, !insn.addr !54
  %21 = inttoptr i64 %19 to i8*, !insn.addr !54
  store i8 %20, i8* %21, align 1, !insn.addr !54
  %22 = add nuw i32 %storemerge35.reload, 1, !insn.addr !55
  %23 = call i32 @strlen(i8* %11), !insn.addr !46
  %24 = icmp ult i32 %22, %23, !insn.addr !47
  store i32 %22, i32* %storemerge35.reg2mem, !insn.addr !48
  br i1 %24, label %dec_label_pc_134d, label %dec_label_pc_13b8, !insn.addr !48

dec_label_pc_13b8:                                ; preds = %dec_label_pc_134d, %dec_label_pc_12f5
  %25 = mul i64 %indvars.iv9.reload, 8, !insn.addr !56
  %26 = add i64 %25, %6, !insn.addr !56
  %27 = inttoptr i64 %26 to i64*, !insn.addr !56
  store i64 %.pre, i64* %27, align 8, !insn.addr !56
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond12 = icmp eq i64 %indvars.iv.next10, %wide.trip.count11
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !40
  br i1 %exitcond12, label %dec_label_pc_13f4.lr.ph, label %dec_label_pc_12f5, !insn.addr !40

dec_label_pc_144b.preheader.dec_label_pc_1459_crit_edge: ; preds = %dec_label_pc_12a9
  %28 = zext i32 %2 to i64, !insn.addr !57
  %.pre13 = inttoptr i64 %28 to i8*, !insn.addr !58
  store i8* %.pre13, i8** %.pre-phi14.reg2mem
  br label %dec_label_pc_1459

dec_label_pc_13f4.lr.ph:                          ; preds = %dec_label_pc_13b8
  %29 = add nsw i64 %0, 4294967295
  %30 = and i64 %29, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13f4

dec_label_pc_13f4:                                ; preds = %dec_label_pc_1444, %dec_label_pc_13f4.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %31 = mul i64 %indvars.iv.reload, 8, !insn.addr !59
  %32 = add i64 %31, %6, !insn.addr !59
  %33 = inttoptr i64 %32 to i64*, !insn.addr !59
  %34 = load i64, i64* %33, align 8, !insn.addr !59
  %35 = inttoptr i64 %34 to i8*, !insn.addr !60
  %36 = call i8* @strcat(i8* %11, i8* %35), !insn.addr !60
  %37 = icmp ugt i64 %30, %indvars.iv.reload, !insn.addr !61
  br i1 %37, label %dec_label_pc_142a, label %dec_label_pc_1444, !insn.addr !61

dec_label_pc_142a:                                ; preds = %dec_label_pc_13f4
  %38 = call i32 @strlen(i8* %11), !insn.addr !62
  %39 = sext i32 %38 to i64, !insn.addr !62
  %40 = add i64 %39, %.pre, !insn.addr !63
  %41 = inttoptr i64 %40 to i16*, !insn.addr !64
  store i16 32, i16* %41, align 2, !insn.addr !64
  br label %dec_label_pc_1444, !insn.addr !64

dec_label_pc_1444:                                ; preds = %dec_label_pc_13f4, %dec_label_pc_142a
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count11
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !65
  store i8* %11, i8** %.pre-phi14.reg2mem, !insn.addr !65
  br i1 %exitcond, label %dec_label_pc_1459, label %dec_label_pc_13f4, !insn.addr !65

dec_label_pc_1459:                                ; preds = %dec_label_pc_1444, %dec_label_pc_144b.preheader.dec_label_pc_1459_crit_edge
  %.pre-phi14.reload = load i8*, i8** %.pre-phi14.reg2mem
  %42 = call i32 @strlen(i8* %.pre-phi14.reload), !insn.addr !58
  %43 = add i64 %arg1, 8, !insn.addr !66
  %44 = inttoptr i64 %43 to i32*, !insn.addr !66
  store i32 %42, i32* %44, align 4, !insn.addr !66
  %45 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %46 = icmp eq i64 %1, %45, !insn.addr !67
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %46, label %dec_label_pc_148c, label %dec_label_pc_1487, !insn.addr !68

dec_label_pc_1487:                                ; preds = %dec_label_pc_1459
  call void @__stack_chk_fail(), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_148c, !insn.addr !69

dec_label_pc_148c:                                ; preds = %dec_label_pc_1487, %dec_label_pc_1459
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64 %.pre, { 0, 2, 1 }
  uselistorder i8* %11, { 0, 2, 1, 4, 3, 5 }
  uselistorder i32 %2, { 1, 0 }
  uselistorder i64 %0, { 1, 0, 2 }
  uselistorder i64* %indvars.iv9.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge35.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 2, 3, 1, 0, 4 }
  uselistorder label %dec_label_pc_1444, { 1, 0 }
  uselistorder label %dec_label_pc_134d, { 1, 0 }
}

define i64 @generate_text(i64* %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1492:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !71
  %rdi.05.reg2mem = alloca i64, !insn.addr !71
  %indvars.iv.reg2mem = alloca i64, !insn.addr !71
  %0 = ptrtoint i64* %arg1 to i64
  %1 = trunc i64 %arg2 to i32, !insn.addr !72
  %sext = mul i64 %arg2, 4294967296
  %2 = ashr exact i64 %sext, 28, !insn.addr !73
  %3 = trunc i64 %2 to i32, !insn.addr !74
  %4 = call i64* @malloc(i32 %3), !insn.addr !74
  %5 = ptrtoint i64* %4 to i64, !insn.addr !74
  store i64 %5, i64* %arg1, align 8, !insn.addr !75
  %6 = add i64 %0, 8, !insn.addr !76
  %7 = inttoptr i64 %6 to i32*, !insn.addr !76
  store i32 %1, i32* %7, align 4, !insn.addr !76
  %8 = icmp sgt i32 %1, 0, !insn.addr !77
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !77
  br i1 %8, label %dec_label_pc_14d7.lr.ph, label %dec_label_pc_152c, !insn.addr !77

dec_label_pc_14d7.lr.ph:                          ; preds = %dec_label_pc_1492
  %9 = and i64 %arg3, 4294967295
  %sext2 = mul i64 %arg3, 4294967296
  %sext4 = add i64 %sext2, 4294967296
  %10 = ashr exact i64 %sext4, 32, !insn.addr !78
  %11 = trunc i64 %10 to i32, !insn.addr !79
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %2, i64* %rdi.05.reg2mem
  br label %dec_label_pc_14d7

dec_label_pc_14d7:                                ; preds = %dec_label_pc_14d7, %dec_label_pc_14d7.lr.ph
  %rdi.05.reload = load i64, i64* %rdi.05.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %12 = mul i64 %indvars.iv.reload, 16, !insn.addr !80
  %13 = add nsw i64 %12, %rdi.05.reload, !insn.addr !81
  %14 = call i64* @malloc(i32 %11), !insn.addr !79
  %15 = ptrtoint i64* %14 to i64, !insn.addr !79
  %16 = inttoptr i64 %13 to i64*, !insn.addr !82
  store i64 %15, i64* %16, align 8, !insn.addr !82
  %17 = add nsw i64 %12, %10, !insn.addr !83
  %18 = call i64 @generate_random_sentence(i64 %17, i64 %9), !insn.addr !84
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !77
  store i64 %17, i64* %rdi.05.reg2mem, !insn.addr !77
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !77
  br i1 %exitcond, label %dec_label_pc_152c, label %dec_label_pc_14d7, !insn.addr !77

dec_label_pc_152c:                                ; preds = %dec_label_pc_14d7, %dec_label_pc_1492
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !85

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdi.05.reg2mem, { 1, 0, 2 }
  uselistorder i64 1, { 0, 2, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i64 4294967296, { 3, 0, 1, 2 }
  uselistorder i64 %arg2, { 1, 0, 2 }
}

define i64 @print_text(i64* %arg1) local_unnamed_addr {
dec_label_pc_1534:
  %.lcssa.reg2mem = alloca i64, !insn.addr !86
  %rdi.01.reg2mem = alloca i64, !insn.addr !86
  %storemerge2.reg2mem = alloca i32, !insn.addr !86
  %.reg2mem = alloca i64, !insn.addr !86
  %0 = ptrtoint i64* %arg1 to i64
  %1 = add i64 %0, 8, !insn.addr !87
  %2 = inttoptr i64 %1 to i32*, !insn.addr !87
  %3 = load i32, i32* %2, align 4, !insn.addr !87
  %4 = icmp eq i32 %3, 0, !insn.addr !88
  store i64 0, i64* %.reg2mem, !insn.addr !88
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !88
  store i64 %0, i64* %rdi.01.reg2mem, !insn.addr !88
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !88
  br i1 %4, label %dec_label_pc_157c, label %dec_label_pc_154d, !insn.addr !88

dec_label_pc_154d:                                ; preds = %dec_label_pc_1534, %dec_label_pc_154d
  %rdi.01.reload = load i64, i64* %rdi.01.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %5 = mul i64 %.reload, 16, !insn.addr !89
  %6 = add i64 %rdi.01.reload, %5, !insn.addr !90
  %7 = inttoptr i64 %6 to i64*, !insn.addr !91
  %8 = load i64, i64* %7, align 8, !insn.addr !91
  %9 = inttoptr i64 %8 to i8*, !insn.addr !92
  %10 = call i32 @puts(i8* %9), !insn.addr !92
  %11 = add i32 %storemerge2.reload, 1, !insn.addr !93
  %12 = load i32, i32* %2, align 4, !insn.addr !87
  %13 = zext i32 %12 to i64, !insn.addr !87
  %14 = sext i32 %11 to i64, !insn.addr !88
  %15 = icmp slt i64 %14, %13, !insn.addr !88
  store i64 %14, i64* %.reg2mem, !insn.addr !88
  store i32 %11, i32* %storemerge2.reg2mem, !insn.addr !88
  store i64 %8, i64* %rdi.01.reg2mem, !insn.addr !88
  store i64 %13, i64* %.lcssa.reg2mem, !insn.addr !88
  br i1 %15, label %dec_label_pc_154d, label %dec_label_pc_157c, !insn.addr !88

dec_label_pc_157c:                                ; preds = %dec_label_pc_154d, %dec_label_pc_1534
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !94

; uselistorder directives
  uselistorder i32* %2, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.01.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_154d, { 1, 0 }
}

define i64 @free_text(i64* %arg1) local_unnamed_addr {
dec_label_pc_1580:
  %.pre-phi.reg2mem = alloca i64*, !insn.addr !95
  %rdi.01.reg2mem = alloca i64, !insn.addr !95
  %storemerge2.reg2mem = alloca i32, !insn.addr !95
  %.reg2mem = alloca i64, !insn.addr !95
  %0 = ptrtoint i64* %arg1 to i64
  %1 = add i64 %0, 8, !insn.addr !96
  %2 = inttoptr i64 %1 to i32*, !insn.addr !96
  %3 = load i32, i32* %2, align 4, !insn.addr !96
  %4 = icmp eq i32 %3, 0, !insn.addr !97
  store i64 0, i64* %.reg2mem, !insn.addr !97
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !97
  store i64 %0, i64* %rdi.01.reg2mem, !insn.addr !97
  store i64* %arg1, i64** %.pre-phi.reg2mem, !insn.addr !97
  br i1 %4, label %dec_label_pc_15c8, label %dec_label_pc_1599, !insn.addr !97

dec_label_pc_1599:                                ; preds = %dec_label_pc_1580, %dec_label_pc_1599
  %rdi.01.reload = load i64, i64* %rdi.01.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %5 = mul i64 %.reload, 16, !insn.addr !98
  %6 = add i64 %rdi.01.reload, %5, !insn.addr !99
  %7 = inttoptr i64 %6 to i64*, !insn.addr !100
  %8 = load i64, i64* %7, align 8, !insn.addr !100
  %9 = inttoptr i64 %8 to i64*
  call void @free(i64* %9), !insn.addr !101
  %10 = add i32 %storemerge2.reload, 1, !insn.addr !102
  %11 = load i32, i32* %2, align 4, !insn.addr !96
  %12 = zext i32 %11 to i64, !insn.addr !96
  %13 = sext i32 %10 to i64, !insn.addr !97
  %14 = icmp slt i64 %13, %12, !insn.addr !97
  store i64 %13, i64* %.reg2mem, !insn.addr !97
  store i32 %10, i32* %storemerge2.reg2mem, !insn.addr !97
  store i64 %8, i64* %rdi.01.reg2mem, !insn.addr !97
  store i64* %9, i64** %.pre-phi.reg2mem, !insn.addr !97
  br i1 %14, label %dec_label_pc_1599, label %dec_label_pc_15c8, !insn.addr !97

dec_label_pc_15c8:                                ; preds = %dec_label_pc_1599, %dec_label_pc_1580
  %.pre-phi.reload = load i64*, i64** %.pre-phi.reg2mem
  call void @free(i64* %.pre-phi.reload), !insn.addr !103
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !104

; uselistorder directives
  uselistorder i32* %2, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.01.reg2mem, { 2, 0, 1 }
  uselistorder i32 0, { 0, 3, 1, 4, 5, 2, 6, 7 }
  uselistorder i64 8, { 2, 3, 4, 5, 0, 1 }
  uselistorder label %dec_label_pc_1599, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15da:
  %rax.0.reg2mem = alloca i64, !insn.addr !105
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !106
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !107
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-48), !insn.addr !108
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !109
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-44), !insn.addr !110
  %5 = load i64, i64* %stack_var_-44, align 8, !insn.addr !111
  %6 = and i64 %5, 4294967295, !insn.addr !111
  %7 = load i64, i64* %stack_var_-48, align 8, !insn.addr !112
  %8 = and i64 %7, 4294967295, !insn.addr !113
  %9 = call i64 @generate_text(i64* nonnull %stack_var_-40, i64 %8, i64 %6), !insn.addr !114
  %10 = call i64 @print_text(i64* nonnull %stack_var_-40), !insn.addr !115
  %11 = call i64 @free_text(i64* nonnull %stack_var_-40), !insn.addr !116
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !117
  %13 = icmp eq i64 %0, %12, !insn.addr !117
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !118
  br i1 %13, label %dec_label_pc_1698, label %dec_label_pc_1693, !insn.addr !118

dec_label_pc_1693:                                ; preds = %dec_label_pc_15da
  call void @__stack_chk_fail(), !insn.addr !119
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !119
  br label %dec_label_pc_1698, !insn.addr !119

dec_label_pc_1698:                                ; preds = %dec_label_pc_1693, %dec_label_pc_15da
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !120

; uselistorder directives
  uselistorder i64* %stack_var_-48, { 1, 0 }
  uselistorder i64* %stack_var_-44, { 1, 0 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 3, 1, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 4294967295, { 3, 4, 0, 2, 5, 6, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 11, 12, 13, 14, 15, 16, 1, 2, 3, 5, 4, 6, 7, 8, 18, 10, 9, 19, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_169c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !121

; uselistorder directives
  uselistorder i32 1, { 1, 23, 22, 21, 2, 26, 6, 5, 4, 3, 27, 10, 9, 8, 7, 13, 12, 11, 28, 20, 24, 18, 17, 16, 15, 14, 0, 25, 19 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @toupper(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i8* @strcat(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 4800}
!36 = !{i64 4806}
!37 = !{i64 4836}
!38 = !{i64 4843}
!39 = !{i64 5084}
!40 = !{i64 5090}
!41 = !{i64 4782}
!42 = !{i64 4853}
!43 = !{i64 4899}
!44 = !{i64 4907}
!45 = !{i64 4926}
!46 = !{i64 5038}
!47 = !{i64 5043}
!48 = !{i64 5046}
!49 = !{i64 4941}
!50 = !{i64 4977}
!51 = !{i64 4982}
!52 = !{i64 4995}
!53 = !{i64 5005}
!54 = !{i64 5010}
!55 = !{i64 5012}
!56 = !{i64 5063}
!57 = !{i64 4841}
!58 = !{i64 5222}
!59 = !{i64 5116}
!60 = !{i64 5140}
!61 = !{i64 5160}
!62 = !{i64 5175}
!63 = !{i64 5180}
!64 = !{i64 5183}
!65 = !{i64 5207}
!66 = !{i64 5236}
!67 = !{i64 5244}
!68 = !{i64 5253}
!69 = !{i64 5255}
!70 = !{i64 5265}
!71 = !{i64 5266}
!72 = !{i64 5283}
!73 = !{i64 5294}
!74 = !{i64 5301}
!75 = !{i64 5313}
!76 = !{i64 5323}
!77 = !{i64 5418}
!78 = !{i64 5341}
!79 = !{i64 5367}
!80 = !{i64 5356}
!81 = !{i64 5360}
!82 = !{i64 5372}
!83 = !{i64 5392}
!84 = !{i64 5403}
!85 = !{i64 5427}
!86 = !{i64 5428}
!87 = !{i64 5492}
!88 = !{i64 5498}
!89 = !{i64 5466}
!90 = !{i64 5470}
!91 = !{i64 5473}
!92 = !{i64 5479}
!93 = !{i64 5484}
!94 = !{i64 5503}
!95 = !{i64 5504}
!96 = !{i64 5568}
!97 = !{i64 5574}
!98 = !{i64 5542}
!99 = !{i64 5546}
!100 = !{i64 5549}
!101 = !{i64 5555}
!102 = !{i64 5560}
!103 = !{i64 5586}
!104 = !{i64 5593}
!105 = !{i64 5594}
!106 = !{i64 5606}
!107 = !{i64 5636}
!108 = !{i64 5663}
!109 = !{i64 5683}
!110 = !{i64 5710}
!111 = !{i64 5715}
!112 = !{i64 5718}
!113 = !{i64 5725}
!114 = !{i64 5730}
!115 = !{i64 5742}
!116 = !{i64 5754}
!117 = !{i64 5768}
!118 = !{i64 5777}
!119 = !{i64 5779}
!120 = !{i64 5785}
!121 = !{i64 5800}
