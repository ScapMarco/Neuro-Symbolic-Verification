source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [32 x i8] c"Enter maze width (odd number): \00"
@global_var_4020 = global i64 0
@global_var_2028 = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [33 x i8] c"Enter maze height (odd number): \00"
@global_var_4024 = external global i64
@global_var_4018 = local_unnamed_addr global i64 0
@0 = external global i32
@global_var_4021 = global i32 0
@global_var_4025 = external global i32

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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i32 %c) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110(i32 %seed) local_unnamed_addr {
dec_label_pc_1110:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(i32* %timer) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %.lcssa.reg2mem = alloca i64, !insn.addr !31
  %storemerge5.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem36 = alloca i64, !insn.addr !31
  %.reg2mem34 = alloca i64, !insn.addr !31
  %storemerge27.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem32 = alloca i64, !insn.addr !31
  %.reg2mem30 = alloca i32, !insn.addr !31
  %.reg2mem28 = alloca i32, !insn.addr !31
  %.reg2mem26 = alloca i32, !insn.addr !31
  %.reg2mem24 = alloca i32, !insn.addr !31
  %storemerge36.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem22 = alloca i64, !insn.addr !31
  %.lcssa14.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem20 = alloca i32, !insn.addr !31
  %.reg2mem18 = alloca i64, !insn.addr !31
  %.reg2mem = alloca i32, !insn.addr !31
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull @global_var_4020), !insn.addr !33
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !34
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull @global_var_4024), !insn.addr !35
  %4 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !36
  %5 = urem i32 %4, 2, !insn.addr !37
  %6 = icmp eq i32 %5, 0, !insn.addr !38
  %7 = icmp eq i1 %6, false, !insn.addr !39
  br i1 %7, label %dec_label_pc_12d6, label %dec_label_pc_12c7, !insn.addr !39

dec_label_pc_12c7:                                ; preds = %dec_label_pc_1249
  store i32 ptrtoint (i32* @global_var_4021 to i32), i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !40
  br label %dec_label_pc_12d6, !insn.addr !40

dec_label_pc_12d6:                                ; preds = %dec_label_pc_12c7, %dec_label_pc_1249
  %8 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !41
  %9 = urem i32 %8, 2, !insn.addr !42
  %10 = icmp eq i32 %9, 0, !insn.addr !43
  %11 = icmp eq i1 %10, false, !insn.addr !44
  store i32 %8, i32* %.reg2mem, !insn.addr !44
  br i1 %11, label %dec_label_pc_12f2, label %dec_label_pc_12e3, !insn.addr !44

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12d6
  store i32 ptrtoint (i32* @global_var_4025 to i32), i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !45
  store i32 ptrtoint (i32* @global_var_4025 to i32), i32* %.reg2mem, !insn.addr !45
  br label %dec_label_pc_12f2, !insn.addr !45

dec_label_pc_12f2:                                ; preds = %dec_label_pc_12e3, %dec_label_pc_12d6
  %.reload = load i32, i32* %.reg2mem, !insn.addr !46
  %12 = mul i32 %.reload, 8, !insn.addr !47
  %13 = call i64* @malloc(i32 %12), !insn.addr !48
  %14 = ptrtoint i64* %13 to i64, !insn.addr !48
  store i64 %14, i64* @global_var_4018, align 8, !insn.addr !49
  %15 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !50
  %16 = icmp eq i32 %15, 0, !insn.addr !51
  br i1 %16, label %dec_label_pc_139f, label %dec_label_pc_1316.preheader, !insn.addr !51

dec_label_pc_1316.preheader:                      ; preds = %dec_label_pc_12f2
  %17 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !52
  %18 = call i64* @malloc(i32 %17), !insn.addr !53
  %19 = ptrtoint i64* %18 to i64, !insn.addr !53
  store i64 %19, i64* %13, align 8, !insn.addr !54
  %20 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !50
  %21 = icmp ugt i32 %20, 1, !insn.addr !51
  store i64 1, i64* %.reg2mem18, !insn.addr !51
  store i32 1, i32* %.reg2mem20, !insn.addr !51
  store i32 %20, i32* %.lcssa14.reg2mem, !insn.addr !51
  br i1 %21, label %dec_label_pc_1316.dec_label_pc_1316_crit_edge, label %dec_label_pc_1394.preheader, !insn.addr !51

dec_label_pc_1316.dec_label_pc_1316_crit_edge:    ; preds = %dec_label_pc_1316.preheader, %dec_label_pc_1316.dec_label_pc_1316_crit_edge
  %.reload21 = load i32, i32* %.reg2mem20
  %.reload19 = load i64, i64* %.reg2mem18
  %.pre = load i64, i64* @global_var_4018, align 8
  %22 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !52
  %23 = mul i64 %.reload19, 8, !insn.addr !55
  %24 = add i64 %23, %.pre, !insn.addr !56
  %25 = call i64* @malloc(i32 %22), !insn.addr !53
  %26 = ptrtoint i64* %25 to i64, !insn.addr !53
  %27 = inttoptr i64 %24 to i64*, !insn.addr !54
  store i64 %26, i64* %27, align 8, !insn.addr !54
  %28 = add i32 %.reload21, 1, !insn.addr !57
  %29 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !50
  %30 = zext i32 %29 to i64, !insn.addr !50
  %31 = sext i32 %28 to i64, !insn.addr !51
  %32 = icmp slt i64 %31, %30, !insn.addr !51
  store i64 %31, i64* %.reg2mem18, !insn.addr !51
  store i32 %28, i32* %.reg2mem20, !insn.addr !51
  store i32 %29, i32* %.lcssa14.reg2mem, !insn.addr !51
  br i1 %32, label %dec_label_pc_1316.dec_label_pc_1316_crit_edge, label %dec_label_pc_1394.preheader, !insn.addr !51

dec_label_pc_1394.preheader:                      ; preds = %dec_label_pc_1316.dec_label_pc_1316_crit_edge, %dec_label_pc_1316.preheader
  %.lcssa14.reload = load i32, i32* %.lcssa14.reg2mem
  %33 = icmp eq i32 %.lcssa14.reload, 0, !insn.addr !58
  br i1 %33, label %dec_label_pc_139f, label %dec_label_pc_1385.preheader.lr.ph, !insn.addr !58

dec_label_pc_1385.preheader.lr.ph:                ; preds = %dec_label_pc_1394.preheader
  %.pre10 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8
  store i32 %.lcssa14.reload, i32* %.reg2mem28
  store i32 %.pre10, i32* %.reg2mem30
  store i64 0, i64* %.reg2mem32
  store i32 0, i32* %storemerge27.reg2mem
  br label %dec_label_pc_1385.preheader

dec_label_pc_135f:                                ; preds = %dec_label_pc_135f.lr.ph, %dec_label_pc_135f
  %storemerge36.reload = load i32, i32* %storemerge36.reg2mem
  %.reload23 = load i64, i64* %.reg2mem22
  %34 = load i64, i64* @global_var_4018, align 8, !insn.addr !59
  %35 = add i64 %34, %50, !insn.addr !60
  %36 = inttoptr i64 %35 to i64*, !insn.addr !61
  %37 = load i64, i64* %36, align 8, !insn.addr !61
  %38 = add i64 %37, %.reload23, !insn.addr !62
  %39 = inttoptr i64 %38 to i8*, !insn.addr !63
  store i8 35, i8* %39, align 1, !insn.addr !63
  %40 = add i32 %storemerge36.reload, 1, !insn.addr !64
  %41 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !65
  %42 = zext i32 %41 to i64, !insn.addr !65
  %43 = sext i32 %40 to i64, !insn.addr !66
  %44 = icmp slt i64 %43, %42, !insn.addr !66
  store i64 %43, i64* %.reg2mem22, !insn.addr !66
  store i32 %40, i32* %storemerge36.reg2mem, !insn.addr !66
  br i1 %44, label %dec_label_pc_135f, label %dec_label_pc_1385.dec_label_pc_1390_crit_edge, !insn.addr !66

dec_label_pc_1385.dec_label_pc_1390_crit_edge:    ; preds = %dec_label_pc_135f
  %.pre11 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8
  store i32 %.pre11, i32* %.reg2mem24
  store i32 %41, i32* %.reg2mem26
  br label %dec_label_pc_1390

dec_label_pc_1390:                                ; preds = %dec_label_pc_1385.preheader, %dec_label_pc_1385.dec_label_pc_1390_crit_edge
  %.reload27 = load i32, i32* %.reg2mem26
  %.reload25 = load i32, i32* %.reg2mem24, !insn.addr !67
  %45 = add i32 %storemerge27.reload, 1, !insn.addr !68
  %46 = zext i32 %.reload25 to i64, !insn.addr !67
  %47 = sext i32 %45 to i64, !insn.addr !58
  %48 = icmp slt i64 %47, %46, !insn.addr !58
  store i32 %.reload25, i32* %.reg2mem28, !insn.addr !58
  store i32 %.reload27, i32* %.reg2mem30, !insn.addr !58
  store i64 %47, i64* %.reg2mem32, !insn.addr !58
  store i32 %45, i32* %storemerge27.reg2mem, !insn.addr !58
  br i1 %48, label %dec_label_pc_1385.preheader, label %dec_label_pc_139f, !insn.addr !58

dec_label_pc_1385.preheader:                      ; preds = %dec_label_pc_1385.preheader.lr.ph, %dec_label_pc_1390
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %.reload31 = load i32, i32* %.reg2mem30, !insn.addr !65
  %.reload29 = load i32, i32* %.reg2mem28
  %49 = icmp eq i32 %.reload31, 0, !insn.addr !66
  store i32 %.reload29, i32* %.reg2mem24, !insn.addr !66
  store i32 0, i32* %.reg2mem26, !insn.addr !66
  br i1 %49, label %dec_label_pc_1390, label %dec_label_pc_135f.lr.ph, !insn.addr !66

dec_label_pc_135f.lr.ph:                          ; preds = %dec_label_pc_1385.preheader
  %.reload33 = load i64, i64* %.reg2mem32
  %50 = mul i64 %.reload33, 8, !insn.addr !69
  store i64 0, i64* %.reg2mem22
  store i32 0, i32* %storemerge36.reg2mem
  br label %dec_label_pc_135f

dec_label_pc_139f:                                ; preds = %dec_label_pc_1390, %dec_label_pc_12f2, %dec_label_pc_1394.preheader
  %51 = call i32 @time(i32* null), !insn.addr !70
  call void @srand(i32 %51), !insn.addr !71
  %52 = call i64 @carvePath(i64 1, i64 1), !insn.addr !72
  %53 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !73
  %54 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !74
  %55 = zext i32 %53 to i64, !insn.addr !75
  %56 = zext i32 %54 to i64, !insn.addr !76
  %57 = call i64 @printMaze(i64 %56, i64 %55), !insn.addr !77
  %58 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !78
  %59 = icmp eq i32 %58, 0, !insn.addr !79
  %60 = load i64, i64* @global_var_4018, align 8
  store i64 %60, i64* %.reg2mem34, !insn.addr !79
  store i64 0, i64* %.reg2mem36, !insn.addr !79
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !79
  store i64 %60, i64* %.lcssa.reg2mem, !insn.addr !79
  br i1 %59, label %dec_label_pc_140b, label %dec_label_pc_13dd, !insn.addr !79

dec_label_pc_13dd:                                ; preds = %dec_label_pc_139f, %dec_label_pc_13dd
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload37 = load i64, i64* %.reg2mem36
  %.reload35 = load i64, i64* %.reg2mem34
  %61 = mul i64 %.reload37, 8, !insn.addr !80
  %62 = add i64 %61, %.reload35, !insn.addr !81
  %63 = inttoptr i64 %62 to i64*, !insn.addr !82
  %64 = load i64, i64* %63, align 8, !insn.addr !82
  %65 = inttoptr i64 %64 to i64*, !insn.addr !83
  call void @free(i64* %65), !insn.addr !83
  %66 = add i32 %storemerge5.reload, 1, !insn.addr !84
  %67 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !78
  %68 = zext i32 %67 to i64, !insn.addr !78
  %69 = sext i32 %66 to i64, !insn.addr !79
  %70 = icmp slt i64 %69, %68, !insn.addr !79
  %71 = load i64, i64* @global_var_4018, align 8
  store i64 %71, i64* %.reg2mem34, !insn.addr !79
  store i64 %69, i64* %.reg2mem36, !insn.addr !79
  store i32 %66, i32* %storemerge5.reg2mem, !insn.addr !79
  store i64 %71, i64* %.lcssa.reg2mem, !insn.addr !79
  br i1 %70, label %dec_label_pc_13dd, label %dec_label_pc_140b, !insn.addr !79

dec_label_pc_140b:                                ; preds = %dec_label_pc_13dd, %dec_label_pc_139f
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %72 = inttoptr i64 %.lcssa.reload to i64*, !insn.addr !85
  call void @free(i64* %72), !insn.addr !85
  ret i64 0, !insn.addr !86

; uselistorder directives
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem18, { 2, 0, 1 }
  uselistorder i32* %.reg2mem20, { 2, 0, 1 }
  uselistorder i64* %.reg2mem22, { 2, 1, 0 }
  uselistorder i32* %storemerge36.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem24, { 2, 0, 1 }
  uselistorder i32* %.reg2mem26, { 2, 0, 1 }
  uselistorder i64* %.reg2mem34, { 2, 0, 1 }
  uselistorder i64* %.reg2mem36, { 2, 0, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 0, 1, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13dd, { 1, 0 }
  uselistorder label %dec_label_pc_139f, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1385.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1316.dec_label_pc_1316_crit_edge, { 1, 0 }
}

define i64 @printMaze(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1425:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !87
  %indvars.iv7.reg2mem = alloca i64, !insn.addr !87
  %indvars.iv.reg2mem = alloca i64, !insn.addr !87
  %0 = trunc i64 %arg2 to i32, !insn.addr !88
  %1 = icmp sgt i32 %0, 0, !insn.addr !89
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !89
  br i1 %1, label %dec_label_pc_1479.preheader.lr.ph, label %dec_label_pc_1497, !insn.addr !89

dec_label_pc_1479.preheader.lr.ph:                ; preds = %dec_label_pc_1425
  %2 = trunc i64 %arg1 to i32, !insn.addr !90
  %3 = icmp sgt i32 %2, 0, !insn.addr !91
  %wide.trip.count = and i64 %arg1, 4294967295
  %wide.trip.count9 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv7.reg2mem
  br label %dec_label_pc_1479.preheader

dec_label_pc_1449:                                ; preds = %dec_label_pc_1449, %dec_label_pc_1449.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = load i64, i64* @global_var_4018, align 8, !insn.addr !92
  %5 = add i64 %4, %14, !insn.addr !93
  %6 = inttoptr i64 %5 to i64*, !insn.addr !94
  %7 = load i64, i64* %6, align 8, !insn.addr !94
  %8 = add i64 %7, %indvars.iv.reload, !insn.addr !95
  %9 = inttoptr i64 %8 to i8*, !insn.addr !96
  %10 = load i8, i8* %9, align 1, !insn.addr !96
  %11 = sext i8 %10 to i32, !insn.addr !97
  %12 = call i32 @putchar(i32 %11), !insn.addr !98
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !91
  br i1 %exitcond, label %dec_label_pc_1481, label %dec_label_pc_1449, !insn.addr !91

dec_label_pc_1481:                                ; preds = %dec_label_pc_1449, %dec_label_pc_1479.preheader
  %13 = call i32 @putchar(i32 10), !insn.addr !99
  %indvars.iv.next8 = add nuw nsw i64 %indvars.iv7.reload, 1
  %exitcond10 = icmp eq i64 %indvars.iv.next8, %wide.trip.count9
  store i64 %indvars.iv.next8, i64* %indvars.iv7.reg2mem, !insn.addr !89
  store i64 %wide.trip.count9, i64* %storemerge.lcssa.reg2mem, !insn.addr !89
  br i1 %exitcond10, label %dec_label_pc_1497, label %dec_label_pc_1479.preheader, !insn.addr !89

dec_label_pc_1479.preheader:                      ; preds = %dec_label_pc_1481, %dec_label_pc_1479.preheader.lr.ph
  %indvars.iv7.reload = load i64, i64* %indvars.iv7.reg2mem
  br i1 %3, label %dec_label_pc_1449.lr.ph, label %dec_label_pc_1481, !insn.addr !91

dec_label_pc_1449.lr.ph:                          ; preds = %dec_label_pc_1479.preheader
  %14 = mul i64 %indvars.iv7.reload, 8, !insn.addr !100
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1449

dec_label_pc_1497:                                ; preds = %dec_label_pc_1481, %dec_label_pc_1425
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !101

; uselistorder directives
  uselistorder i64 %indvars.iv7.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder label %dec_label_pc_1481, { 1, 0 }
  uselistorder label %dec_label_pc_1449, { 1, 0 }
}

define i64 @carvePath(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_149b:
  %rax.0.reg2mem = alloca i64, !insn.addr !102
  %indvars.iv.reg2mem = alloca i64, !insn.addr !102
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !102
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !103
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !104
  %sext3 = mul i64 %arg2, 4294967296
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !105
  %3 = load i64, i64* @global_var_4018, align 8, !insn.addr !106
  %4 = ashr exact i64 %sext3, 29, !insn.addr !107
  %5 = add i64 %3, %4, !insn.addr !108
  %6 = inttoptr i64 %5 to i64*, !insn.addr !109
  %7 = load i64, i64* %6, align 8, !insn.addr !109
  %8 = add i64 %7, %1, !insn.addr !110
  %9 = inttoptr i64 %8 to i8*, !insn.addr !111
  store i8 32, i8* %9, align 1, !insn.addr !111
  %10 = add i64 %0, -48
  %11 = add i64 %0, -44
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_151f

dec_label_pc_151f:                                ; preds = %dec_label_pc_151f, %dec_label_pc_149b
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %12 = call i32 @rand(), !insn.addr !112
  %13 = srem i32 %12, 4, !insn.addr !113
  %14 = mul i64 %indvars.iv9.reload, 8, !insn.addr !114
  %15 = add i64 %14, %10, !insn.addr !114
  %16 = inttoptr i64 %15 to i32*, !insn.addr !114
  %17 = load i32, i32* %16, align 8, !insn.addr !114
  %18 = add i64 %14, %11, !insn.addr !115
  %19 = inttoptr i64 %18 to i32*, !insn.addr !115
  %20 = load i32, i32* %19, align 4, !insn.addr !115
  %21 = sext i32 %13 to i64, !insn.addr !116
  %22 = mul i64 %21, 8, !insn.addr !117
  %23 = add i64 %22, %10, !insn.addr !117
  %24 = inttoptr i64 %23 to i32*, !insn.addr !117
  %25 = load i32, i32* %24, align 8, !insn.addr !117
  store i32 %25, i32* %16, align 8, !insn.addr !118
  %26 = add i64 %22, %11, !insn.addr !119
  %27 = inttoptr i64 %26 to i32*, !insn.addr !119
  %28 = load i32, i32* %27, align 4, !insn.addr !119
  store i32 %28, i32* %19, align 4, !insn.addr !120
  store i32 %17, i32* %24, align 8, !insn.addr !121
  store i32 %20, i32* %27, align 4, !insn.addr !122
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 4
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !123
  br i1 %exitcond11, label %dec_label_pc_1637.preheader, label %dec_label_pc_151f, !insn.addr !123

dec_label_pc_1637.preheader:                      ; preds = %dec_label_pc_151f
  %29 = trunc i64 %1 to i32, !insn.addr !124
  %30 = trunc i64 %arg2 to i32, !insn.addr !125
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_15a2

dec_label_pc_15a2:                                ; preds = %dec_label_pc_1633, %dec_label_pc_1637.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %31 = mul i64 %indvars.iv.reload, 8, !insn.addr !126
  %32 = add i64 %31, %10, !insn.addr !126
  %33 = inttoptr i64 %32 to i32*, !insn.addr !126
  %34 = load i32, i32* %33, align 8, !insn.addr !126
  %35 = add i32 %34, %29, !insn.addr !127
  %36 = add i64 %31, %11, !insn.addr !128
  %37 = inttoptr i64 %36 to i32*, !insn.addr !128
  %38 = load i32, i32* %37, align 4, !insn.addr !128
  %39 = add i32 %38, %30, !insn.addr !129
  %40 = zext i32 %39 to i64, !insn.addr !130
  %41 = zext i32 %35 to i64, !insn.addr !131
  %42 = call i64 @isValidMove(i64 %41, i64 %40), !insn.addr !132
  %43 = trunc i64 %42 to i32, !insn.addr !133
  %44 = icmp eq i32 %43, 0, !insn.addr !133
  br i1 %44, label %dec_label_pc_1633, label %dec_label_pc_15d7, !insn.addr !134

dec_label_pc_15d7:                                ; preds = %dec_label_pc_15a2
  %45 = load i64, i64* @global_var_4018, align 8, !insn.addr !135
  %46 = load i32, i32* %37, align 4, !insn.addr !136
  %47 = icmp slt i32 %46, 0
  %48 = zext i1 %47 to i32, !insn.addr !137
  %49 = add i32 %46, %48, !insn.addr !138
  %50 = ashr i32 %49, 1, !insn.addr !139
  %51 = add i32 %50, %30, !insn.addr !140
  %52 = sext i32 %51 to i64, !insn.addr !141
  %53 = mul i64 %52, 8, !insn.addr !142
  %54 = add i64 %53, %45, !insn.addr !143
  %55 = inttoptr i64 %54 to i64*, !insn.addr !144
  %56 = load i64, i64* %55, align 8, !insn.addr !144
  %57 = load i32, i32* %33, align 8, !insn.addr !145
  %58 = icmp slt i32 %57, 0
  %59 = zext i1 %58 to i32, !insn.addr !146
  %60 = add i32 %57, %59, !insn.addr !147
  %61 = ashr i32 %60, 1, !insn.addr !148
  %62 = add i32 %61, %29, !insn.addr !149
  %63 = sext i32 %62 to i64, !insn.addr !150
  %64 = add i64 %56, %63, !insn.addr !151
  %65 = inttoptr i64 %64 to i8*, !insn.addr !152
  store i8 32, i8* %65, align 1, !insn.addr !152
  %66 = call i64 @carvePath(i64 %41, i64 %40), !insn.addr !153
  br label %dec_label_pc_1633, !insn.addr !153

dec_label_pc_1633:                                ; preds = %dec_label_pc_15d7, %dec_label_pc_15a2
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 4
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !154
  br i1 %exitcond, label %dec_label_pc_1641, label %dec_label_pc_15a2, !insn.addr !154

dec_label_pc_1641:                                ; preds = %dec_label_pc_1633
  %67 = call i64 @__readfsqword(i64 40), !insn.addr !155
  %68 = icmp eq i64 %2, %67, !insn.addr !155
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !156
  br i1 %68, label %dec_label_pc_1656, label %dec_label_pc_1651, !insn.addr !156

dec_label_pc_1651:                                ; preds = %dec_label_pc_1641
  call void @__stack_chk_fail(), !insn.addr !157
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !157
  br label %dec_label_pc_1656, !insn.addr !157

dec_label_pc_1656:                                ; preds = %dec_label_pc_1651, %dec_label_pc_1641
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !158

; uselistorder directives
  uselistorder i64 %31, { 1, 0 }
  uselistorder i64 %22, { 1, 0 }
  uselistorder i64 %14, { 1, 0 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %indvars.iv9.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 (i64, i64)* @carvePath, { 1, 0 }
  uselistorder i32 0, { 4, 5, 13, 6, 7, 0, 9, 3, 2, 8, 1, 10, 11, 14, 15, 12 }
  uselistorder i64 4, { 1, 0 }
  uselistorder i64 1, { 2, 1, 3, 4, 6, 5, 0 }
  uselistorder i64 %arg2, { 1, 0 }
}

define i64 @isValidMove(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1658:
  %storemerge.reg2mem = alloca i64, !insn.addr !159
  %0 = trunc i64 %arg1 to i32, !insn.addr !160
  %1 = icmp slt i32 %0, 1, !insn.addr !161
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !161
  br i1 %1, label %dec_label_pc_16b9, label %dec_label_pc_166c, !insn.addr !161

dec_label_pc_166c:                                ; preds = %dec_label_pc_1658
  %sext3 = mul i64 %arg2, 4294967296
  %2 = ashr exact i64 %sext3, 32, !insn.addr !162
  %sext = mul i64 %arg1, 4294967296
  %3 = load i32, i32* bitcast (i64* @global_var_4020 to i32*), align 8, !insn.addr !163
  %4 = zext i32 %3 to i64, !insn.addr !163
  %5 = ashr exact i64 %sext, 32, !insn.addr !164
  %6 = icmp sge i64 %5, %4, !insn.addr !164
  %7 = trunc i64 %2 to i32, !insn.addr !165
  %8 = icmp slt i32 %7, 1, !insn.addr !166
  %or.cond = or i1 %8, %6
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !164
  br i1 %or.cond, label %dec_label_pc_16b9, label %dec_label_pc_167d, !insn.addr !164

dec_label_pc_167d:                                ; preds = %dec_label_pc_166c
  %9 = load i32, i32* bitcast (i64* @global_var_4024 to i32*), align 8, !insn.addr !167
  %10 = zext i32 %9 to i64, !insn.addr !167
  %11 = icmp slt i64 %2, %10, !insn.addr !168
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !168
  br i1 %11, label %dec_label_pc_168f, label %dec_label_pc_16b9, !insn.addr !168

dec_label_pc_168f:                                ; preds = %dec_label_pc_167d
  %12 = load i64, i64* @global_var_4018, align 8, !insn.addr !169
  %13 = ashr exact i64 %sext3, 29, !insn.addr !170
  %14 = add i64 %12, %13, !insn.addr !171
  %15 = inttoptr i64 %14 to i64*, !insn.addr !172
  %16 = load i64, i64* %15, align 8, !insn.addr !172
  %17 = add i64 %16, %5, !insn.addr !173
  %18 = inttoptr i64 %17 to i8*, !insn.addr !174
  %19 = load i8, i8* %18, align 1, !insn.addr !174
  %20 = icmp eq i8 %19, 35, !insn.addr !175
  %21 = zext i1 %20 to i64, !insn.addr !176
  store i64 %21, i64* %storemerge.reg2mem, !insn.addr !176
  br label %dec_label_pc_16b9, !insn.addr !176

dec_label_pc_16b9:                                ; preds = %dec_label_pc_166c, %dec_label_pc_1658, %dec_label_pc_167d, %dec_label_pc_168f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !177

; uselistorder directives
  uselistorder i64 %2, { 1, 0 }
  uselistorder i64 %sext3, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 4, 2, 3, 1 }
  uselistorder i64* @global_var_4018, { 2, 3, 4, 5, 6, 1, 7, 0, 8 }
  uselistorder i64* @global_var_4024, { 1, 0 }
  uselistorder i32* bitcast (i64* @global_var_4024 to i32*), { 4, 5, 3, 6, 1, 7, 0, 2, 8, 9 }
  uselistorder i64* @global_var_4020, { 1, 0 }
  uselistorder i32* bitcast (i64* @global_var_4020 to i32*), { 2, 3, 4, 1, 5, 0, 6, 7 }
  uselistorder i64 0, { 1, 2, 0, 3, 4, 5, 8, 7, 6, 13, 9, 11, 10, 15, 16, 17, 18, 19, 20, 24, 14, 12, 25, 21, 22, 23 }
  uselistorder label %dec_label_pc_16b9, { 3, 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16bc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !178

; uselistorder directives
  uselistorder i32 1, { 1, 28, 29, 2, 32, 33, 30, 5, 4, 3, 8, 7, 6, 34, 36, 35, 37, 22, 27, 25, 24, 23, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 0, 31, 26 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4709}
!33 = !{i64 4739}
!34 = !{i64 4759}
!35 = !{i64 4789}
!36 = !{i64 4794}
!37 = !{i64 4800}
!38 = !{i64 4803}
!39 = !{i64 4805}
!40 = !{i64 4816}
!41 = !{i64 4822}
!42 = !{i64 4828}
!43 = !{i64 4831}
!44 = !{i64 4833}
!45 = !{i64 4844}
!46 = !{i64 4850}
!47 = !{i64 4858}
!48 = !{i64 4865}
!49 = !{i64 4870}
!50 = !{i64 4930}
!51 = !{i64 4939}
!52 = !{i64 4886}
!53 = !{i64 4918}
!54 = !{i64 4923}
!55 = !{i64 4907}
!56 = !{i64 4911}
!57 = !{i64 4926}
!58 = !{i64 5021}
!59 = !{i64 4959}
!60 = !{i64 4976}
!61 = !{i64 4979}
!62 = !{i64 4987}
!63 = !{i64 4990}
!64 = !{i64 4993}
!65 = !{i64 4997}
!66 = !{i64 5006}
!67 = !{i64 5012}
!68 = !{i64 5008}
!69 = !{i64 4972}
!70 = !{i64 5028}
!71 = !{i64 5035}
!72 = !{i64 5050}
!73 = !{i64 5055}
!74 = !{i64 5061}
!75 = !{i64 5067}
!76 = !{i64 5069}
!77 = !{i64 5071}
!78 = !{i64 5120}
!79 = !{i64 5129}
!80 = !{i64 5098}
!81 = !{i64 5102}
!82 = !{i64 5105}
!83 = !{i64 5111}
!84 = !{i64 5116}
!85 = !{i64 5141}
!86 = !{i64 5156}
!87 = !{i64 5157}
!88 = !{i64 5266}
!89 = !{i64 5269}
!90 = !{i64 5244}
!91 = !{i64 5247}
!92 = !{i64 5193}
!93 = !{i64 5210}
!94 = !{i64 5213}
!95 = !{i64 5221}
!96 = !{i64 5224}
!97 = !{i64 5230}
!98 = !{i64 5232}
!99 = !{i64 5254}
!100 = !{i64 5206}
!101 = !{i64 5274}
!102 = !{i64 5275}
!103 = !{i64 5280}
!104 = !{i64 5287}
!105 = !{i64 5293}
!106 = !{i64 5308}
!107 = !{i64 5321}
!108 = !{i64 5325}
!109 = !{i64 5328}
!110 = !{i64 5336}
!111 = !{i64 5339}
!112 = !{i64 5407}
!113 = !{i64 5427}
!114 = !{i64 5437}
!115 = !{i64 5449}
!116 = !{i64 5459}
!117 = !{i64 5461}
!118 = !{i64 5470}
!119 = !{i64 5479}
!120 = !{i64 5488}
!121 = !{i64 5500}
!122 = !{i64 5512}
!123 = !{i64 5524}
!124 = !{i64 5547}
!125 = !{i64 5564}
!126 = !{i64 5543}
!127 = !{i64 5550}
!128 = !{i64 5560}
!129 = !{i64 5567}
!130 = !{i64 5578}
!131 = !{i64 5580}
!132 = !{i64 5582}
!133 = !{i64 5587}
!134 = !{i64 5589}
!135 = !{i64 5591}
!136 = !{i64 5603}
!137 = !{i64 5609}
!138 = !{i64 5612}
!139 = !{i64 5614}
!140 = !{i64 5621}
!141 = !{i64 5623}
!142 = !{i64 5625}
!143 = !{i64 5629}
!144 = !{i64 5632}
!145 = !{i64 5640}
!146 = !{i64 5646}
!147 = !{i64 5649}
!148 = !{i64 5651}
!149 = !{i64 5658}
!150 = !{i64 5660}
!151 = !{i64 5662}
!152 = !{i64 5665}
!153 = !{i64 5678}
!154 = !{i64 5691}
!155 = !{i64 5702}
!156 = !{i64 5711}
!157 = !{i64 5713}
!158 = !{i64 5719}
!159 = !{i64 5720}
!160 = !{i64 5728}
!161 = !{i64 5738}
!162 = !{i64 5731}
!163 = !{i64 5740}
!164 = !{i64 5749}
!165 = !{i64 5751}
!166 = !{i64 5755}
!167 = !{i64 5757}
!168 = !{i64 5766}
!169 = !{i64 5775}
!170 = !{i64 5788}
!171 = !{i64 5792}
!172 = !{i64 5795}
!173 = !{i64 5803}
!174 = !{i64 5806}
!175 = !{i64 5809}
!176 = !{i64 5814}
!177 = !{i64 5818}
!178 = !{i64 5832}
