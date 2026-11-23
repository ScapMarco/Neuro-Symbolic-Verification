source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [24 x i8] c"Vertex %d has color %d\0A\00"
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

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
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
  %3 = call i32 @__libc_start_main(i64 4847, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @graphColoring(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %storemerge4.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem15 = alloca i64, !insn.addr !25
  %stack_var_-36.1.lcssa.reg2mem = alloca i32, !insn.addr !25
  %stack_var_-36.15.reg2mem = alloca i32, !insn.addr !25
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %stack_var_-36.27.reg2mem = alloca i32, !insn.addr !25
  %storemerge18.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem13 = alloca i64, !insn.addr !25
  %storemerge39.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem = alloca i64, !insn.addr !25
  %0 = add i64 %arg1, 8, !insn.addr !26
  %1 = inttoptr i64 %0 to i32*, !insn.addr !26
  %2 = load i32, i32* %1, align 4, !insn.addr !26
  %3 = sext i32 %2 to i64, !insn.addr !27
  %4 = mul i64 %3, 4, !insn.addr !28
  %5 = trunc i64 %4 to i32, !insn.addr !29
  %6 = call i64* @malloc(i32 %5), !insn.addr !29
  %7 = ptrtoint i64* %6 to i64, !insn.addr !29
  %8 = load i32, i32* %1, align 4, !insn.addr !30
  %9 = icmp eq i32 %8, 0, !insn.addr !31
  store i64 0, i64* %.reg2mem, !insn.addr !31
  store i32 0, i32* %storemerge39.reg2mem, !insn.addr !31
  br i1 %9, label %dec_label_pc_12e0, label %dec_label_pc_11bb, !insn.addr !31

dec_label_pc_11bb:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11bb
  %storemerge39.reload = load i32, i32* %storemerge39.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = mul i64 %.reload, 4, !insn.addr !32
  %11 = add i64 %10, %7, !insn.addr !33
  %12 = inttoptr i64 %11 to i32*, !insn.addr !34
  store i32 -1, i32* %12, align 4, !insn.addr !34
  %13 = add i32 %storemerge39.reload, 1, !insn.addr !35
  %14 = load i32, i32* %1, align 4, !insn.addr !30
  %15 = zext i32 %14 to i64, !insn.addr !30
  %16 = sext i32 %13 to i64, !insn.addr !31
  %17 = icmp slt i64 %16, %15, !insn.addr !31
  store i64 %16, i64* %.reg2mem, !insn.addr !31
  store i32 %13, i32* %storemerge39.reg2mem, !insn.addr !31
  br i1 %17, label %dec_label_pc_11bb, label %dec_label_pc_1288.preheader, !insn.addr !31

dec_label_pc_1288.preheader:                      ; preds = %dec_label_pc_11bb
  %phitmp = icmp eq i32 %14, 0
  store i64 0, i64* %.reg2mem13, !insn.addr !36
  store i32 0, i32* %storemerge18.reg2mem, !insn.addr !36
  store i32 0, i32* %stack_var_-36.27.reg2mem, !insn.addr !36
  br i1 %phitmp, label %dec_label_pc_12e0, label %dec_label_pc_11f8, !insn.addr !36

dec_label_pc_11f8:                                ; preds = %dec_label_pc_1288.preheader, %dec_label_pc_126b
  %stack_var_-36.27.reload = load i32, i32* %stack_var_-36.27.reg2mem
  %storemerge18.reload = load i32, i32* %storemerge18.reg2mem
  %.reload14 = load i64, i64* %.reg2mem13
  %18 = mul i64 %.reload14, 8, !insn.addr !37
  %19 = add nsw i64 %18, %4, !insn.addr !38
  %20 = inttoptr i64 %19 to i64*, !insn.addr !39
  %21 = load i64, i64* %20, align 8, !insn.addr !39
  %22 = inttoptr i64 %21 to i32*, !insn.addr !40
  %23 = load i32, i32* %22, align 4, !insn.addr !40
  %24 = icmp sgt i32 %23, 0, !insn.addr !41
  store i32 %stack_var_-36.27.reload, i32* %stack_var_-36.1.lcssa.reg2mem, !insn.addr !41
  br i1 %24, label %dec_label_pc_121d.preheader, label %dec_label_pc_126b, !insn.addr !41

dec_label_pc_121d.preheader:                      ; preds = %dec_label_pc_11f8
  %wide.trip.count = zext i32 %23 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 %stack_var_-36.27.reload, i32* %stack_var_-36.15.reg2mem
  br label %dec_label_pc_121d

dec_label_pc_121d:                                ; preds = %dec_label_pc_121d.preheader, %dec_label_pc_121d
  %stack_var_-36.15.reload = load i32, i32* %stack_var_-36.15.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %25 = mul i64 %indvars.iv.reload, 4, !insn.addr !42
  %26 = add i64 %25, %21, !insn.addr !43
  %27 = inttoptr i64 %26 to i32*, !insn.addr !44
  %28 = load i32, i32* %27, align 4, !insn.addr !44
  %29 = sext i32 %28 to i64, !insn.addr !45
  %30 = mul i64 %29, 4, !insn.addr !46
  %31 = add i64 %30, %7, !insn.addr !47
  %32 = inttoptr i64 %31 to i32*, !insn.addr !48
  %33 = load i32, i32* %32, align 4, !insn.addr !48
  %34 = icmp eq i32 %stack_var_-36.15.reload, %33, !insn.addr !49
  %35 = zext i1 %34 to i32
  %spec.select = add i32 %stack_var_-36.15.reload, %35
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  store i32 %spec.select, i32* %stack_var_-36.15.reg2mem, !insn.addr !41
  store i32 %spec.select, i32* %stack_var_-36.1.lcssa.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_126b, label %dec_label_pc_121d, !insn.addr !41

dec_label_pc_126b:                                ; preds = %dec_label_pc_121d, %dec_label_pc_11f8
  %stack_var_-36.1.lcssa.reload = load i32, i32* %stack_var_-36.1.lcssa.reg2mem
  %36 = mul i64 %.reload14, 4, !insn.addr !50
  %37 = add i64 %36, %7, !insn.addr !51
  %38 = inttoptr i64 %37 to i32*, !insn.addr !52
  store i32 %stack_var_-36.1.lcssa.reload, i32* %38, align 4, !insn.addr !52
  %39 = add i32 %storemerge18.reload, 1, !insn.addr !53
  %40 = load i32, i32* %1, align 4, !insn.addr !54
  %41 = zext i32 %40 to i64, !insn.addr !54
  %42 = sext i32 %39 to i64, !insn.addr !36
  %43 = icmp slt i64 %42, %41, !insn.addr !36
  store i64 %42, i64* %.reg2mem13, !insn.addr !36
  store i32 %39, i32* %storemerge18.reg2mem, !insn.addr !36
  store i32 %stack_var_-36.1.lcssa.reload, i32* %stack_var_-36.27.reg2mem, !insn.addr !36
  br i1 %43, label %dec_label_pc_11f8, label %dec_label_pc_12d4.preheader, !insn.addr !36

dec_label_pc_12d4.preheader:                      ; preds = %dec_label_pc_126b
  %phitmp10 = icmp eq i32 %40, 0
  store i64 0, i64* %.reg2mem15, !insn.addr !55
  store i32 0, i32* %storemerge4.reg2mem, !insn.addr !55
  br i1 %phitmp10, label %dec_label_pc_12e0, label %dec_label_pc_12a1, !insn.addr !55

dec_label_pc_12a1:                                ; preds = %dec_label_pc_12d4.preheader, %dec_label_pc_12a1
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload16 = load i64, i64* %.reg2mem15
  %44 = mul i64 %.reload16, 4, !insn.addr !56
  %45 = add i64 %44, %7, !insn.addr !57
  %46 = inttoptr i64 %45 to i32*, !insn.addr !58
  %47 = load i32, i32* %46, align 4, !insn.addr !58
  %48 = zext i32 %47 to i64, !insn.addr !58
  %49 = zext i32 %storemerge4.reload to i64, !insn.addr !59
  %50 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2004, i64 0, i64 0), i64 %49, i64 %48), !insn.addr !60
  %51 = add i32 %storemerge4.reload, 1, !insn.addr !61
  %52 = load i32, i32* %1, align 4, !insn.addr !62
  %53 = zext i32 %52 to i64, !insn.addr !62
  %54 = sext i32 %51 to i64, !insn.addr !55
  %55 = icmp slt i64 %54, %53, !insn.addr !55
  store i64 %54, i64* %.reg2mem15, !insn.addr !55
  store i32 %51, i32* %storemerge4.reg2mem, !insn.addr !55
  br i1 %55, label %dec_label_pc_12a1, label %dec_label_pc_12e0, !insn.addr !55

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12a1, %dec_label_pc_1189, %dec_label_pc_1288.preheader, %dec_label_pc_12d4.preheader
  call void @free(i64* %6), !insn.addr !63
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !64

; uselistorder directives
  uselistorder i32 %storemerge4.reload, { 1, 0 }
  uselistorder i32 %stack_var_-36.1.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-36.15.reload, { 1, 0 }
  uselistorder i64 %.reload14, { 1, 0 }
  uselistorder i32 %stack_var_-36.27.reload, { 1, 0 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i32* %1, { 1, 2, 3, 0, 4 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge39.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem13, { 2, 0, 1 }
  uselistorder i32* %storemerge18.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-36.27.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-36.15.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem15, { 2, 0, 1 }
  uselistorder i32* %storemerge4.reg2mem, { 2, 0, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder label %dec_label_pc_12e0, { 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_12a1, { 1, 0 }
  uselistorder label %dec_label_pc_121d, { 1, 0 }
  uselistorder label %dec_label_pc_11f8, { 1, 0 }
  uselistorder label %dec_label_pc_11bb, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ef:
  %.lcssa.ptr.reg2mem = alloca i64*, !insn.addr !65
  %storemerge1.reg2mem = alloca i32, !insn.addr !65
  %.reg2mem2 = alloca i64, !insn.addr !65
  %.reg2mem = alloca i64, !insn.addr !65
  %0 = call i64* @malloc(i32 16), !insn.addr !66
  %1 = ptrtoint i64* %0 to i64, !insn.addr !66
  %2 = add i64 %1, 8, !insn.addr !67
  %3 = inttoptr i64 %2 to i32*, !insn.addr !67
  store i32 5, i32* %3, align 4, !insn.addr !67
  %4 = call i64* @malloc(i32 40), !insn.addr !68
  %5 = ptrtoint i64* %4 to i64, !insn.addr !68
  store i64 %5, i64* %0, align 8, !insn.addr !69
  %6 = load i32, i32* %3, align 4, !insn.addr !70
  %7 = icmp eq i32 %6, 0, !insn.addr !71
  store i64 %5, i64* %.reg2mem, !insn.addr !71
  store i64 0, i64* %.reg2mem2, !insn.addr !71
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !71
  store i64* %4, i64** %.lcssa.ptr.reg2mem, !insn.addr !71
  br i1 %7, label %dec_label_pc_136f, label %dec_label_pc_133d, !insn.addr !71

dec_label_pc_133d:                                ; preds = %dec_label_pc_12ef, %dec_label_pc_133d
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload3 = load i64, i64* %.reg2mem2
  %.reload = load i64, i64* %.reg2mem
  %8 = mul i64 %.reload3, 8, !insn.addr !72
  %9 = add i64 %8, %.reload, !insn.addr !73
  %10 = call i64* @malloc(i32 8), !insn.addr !74
  %11 = ptrtoint i64* %10 to i64, !insn.addr !74
  %12 = inttoptr i64 %9 to i64*, !insn.addr !75
  store i64 %11, i64* %12, align 8, !insn.addr !75
  %13 = add i32 %storemerge1.reload, 1, !insn.addr !76
  %14 = load i32, i32* %3, align 4, !insn.addr !70
  %15 = zext i32 %14 to i64, !insn.addr !70
  %16 = sext i32 %13 to i64, !insn.addr !71
  %17 = icmp slt i64 %16, %15, !insn.addr !71
  %18 = load i64, i64* %0, align 8
  store i64 %18, i64* %.reg2mem, !insn.addr !71
  store i64 %16, i64* %.reg2mem2, !insn.addr !71
  store i32 %13, i32* %storemerge1.reg2mem, !insn.addr !71
  br i1 %17, label %dec_label_pc_133d, label %dec_label_pc_1363.dec_label_pc_136f_crit_edge, !insn.addr !71

dec_label_pc_1363.dec_label_pc_136f_crit_edge:    ; preds = %dec_label_pc_133d
  %split.ptr = inttoptr i64 %18 to i64*
  store i64* %split.ptr, i64** %.lcssa.ptr.reg2mem
  br label %dec_label_pc_136f

dec_label_pc_136f:                                ; preds = %dec_label_pc_12ef, %dec_label_pc_1363.dec_label_pc_136f_crit_edge
  %.lcssa.ptr.reload = load i64*, i64** %.lcssa.ptr.reg2mem
  %19 = load i64, i64* %.lcssa.ptr.reload, align 8, !insn.addr !77
  %20 = inttoptr i64 %19 to i32*, !insn.addr !78
  store i32 1, i32* %20, align 4, !insn.addr !78
  %21 = load i64, i64* %0, align 8, !insn.addr !79
  %22 = inttoptr i64 %21 to i64*, !insn.addr !80
  %23 = load i64, i64* %22, align 8, !insn.addr !80
  %24 = add i64 %23, 4, !insn.addr !81
  %25 = inttoptr i64 %24 to i32*, !insn.addr !82
  store i32 2, i32* %25, align 4, !insn.addr !82
  %26 = load i64, i64* %0, align 8, !insn.addr !83
  %27 = add i64 %26, 8, !insn.addr !84
  %28 = inttoptr i64 %27 to i64*, !insn.addr !85
  %29 = load i64, i64* %28, align 8, !insn.addr !85
  %30 = inttoptr i64 %29 to i32*, !insn.addr !86
  store i32 2, i32* %30, align 4, !insn.addr !86
  %31 = load i64, i64* %0, align 8, !insn.addr !87
  %32 = add i64 %31, 8, !insn.addr !88
  %33 = inttoptr i64 %32 to i64*, !insn.addr !89
  %34 = load i64, i64* %33, align 8, !insn.addr !89
  %35 = add i64 %34, 4, !insn.addr !90
  %36 = inttoptr i64 %35 to i32*, !insn.addr !91
  store i32 3, i32* %36, align 4, !insn.addr !91
  %37 = load i64, i64* %0, align 8, !insn.addr !92
  %38 = add i64 %37, 16, !insn.addr !93
  %39 = inttoptr i64 %38 to i64*, !insn.addr !94
  %40 = load i64, i64* %39, align 8, !insn.addr !94
  %41 = inttoptr i64 %40 to i32*, !insn.addr !95
  store i32 3, i32* %41, align 4, !insn.addr !95
  %42 = load i64, i64* %0, align 8, !insn.addr !96
  %43 = add i64 %42, 16, !insn.addr !97
  %44 = inttoptr i64 %43 to i64*, !insn.addr !98
  %45 = load i64, i64* %44, align 8, !insn.addr !98
  %46 = add i64 %45, 4, !insn.addr !99
  %47 = inttoptr i64 %46 to i32*, !insn.addr !100
  store i32 4, i32* %47, align 4, !insn.addr !100
  %48 = load i64, i64* %0, align 8, !insn.addr !101
  %49 = add i64 %48, 24, !insn.addr !102
  %50 = inttoptr i64 %49 to i64*, !insn.addr !103
  %51 = load i64, i64* %50, align 8, !insn.addr !103
  %52 = inttoptr i64 %51 to i32*, !insn.addr !104
  store i32 4, i32* %52, align 4, !insn.addr !104
  %53 = load i64, i64* %0, align 8, !insn.addr !105
  %54 = add i64 %53, 24, !insn.addr !106
  %55 = inttoptr i64 %54 to i64*, !insn.addr !107
  %56 = load i64, i64* %55, align 8, !insn.addr !107
  %57 = add i64 %56, 4, !insn.addr !108
  %58 = inttoptr i64 %57 to i32*, !insn.addr !109
  store i32 5, i32* %58, align 4, !insn.addr !109
  %59 = load i64, i64* %0, align 8, !insn.addr !110
  %60 = add i64 %59, 32, !insn.addr !111
  %61 = inttoptr i64 %60 to i64*, !insn.addr !112
  %62 = load i64, i64* %61, align 8, !insn.addr !112
  %63 = inttoptr i64 %62 to i32*, !insn.addr !113
  store i32 5, i32* %63, align 4, !insn.addr !113
  %64 = call i64 @graphColoring(i64 %1), !insn.addr !114
  ret i64 0, !insn.addr !115

; uselistorder directives
  uselistorder i64 %18, { 1, 0 }
  uselistorder i32* %3, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem2, { 2, 0, 1 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64** %.lcssa.ptr.reg2mem, { 0, 2, 1 }
  uselistorder i64 4, { 6, 7, 8, 9, 0, 1, 2, 3, 4, 5 }
  uselistorder i64 0, { 6, 0, 8, 9, 1, 2, 3, 4, 11, 7, 5, 12, 10 }
  uselistorder i32 0, { 0, 7, 1, 5, 8, 2, 3, 6, 4, 9 }
  uselistorder i64 8, { 2, 3, 0, 4, 1, 5 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_136f, { 1, 0 }
  uselistorder label %dec_label_pc_133d, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1444:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !116

; uselistorder directives
  uselistorder i32 1, { 1, 19, 18, 5, 4, 3, 2, 20, 21, 22, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 0, 17, 16 }
}

declare void @free(i64*) local_unnamed_addr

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
!25 = !{i64 4489}
!26 = !{i64 4509}
!27 = !{i64 4512}
!28 = !{i64 4514}
!29 = !{i64 4521}
!30 = !{i64 4573}
!31 = !{i64 4579}
!32 = !{i64 4544}
!33 = !{i64 4556}
!34 = !{i64 4559}
!35 = !{i64 4565}
!36 = !{i64 4754}
!37 = !{i64 4613}
!38 = !{i64 4617}
!39 = !{i64 4620}
!40 = !{i64 4623}
!41 = !{i64 4713}
!42 = !{i64 4666}
!43 = !{i64 4670}
!44 = !{i64 4673}
!45 = !{i64 4675}
!46 = !{i64 4677}
!47 = !{i64 4689}
!48 = !{i64 4692}
!49 = !{i64 4694}
!50 = !{i64 4720}
!51 = !{i64 4732}
!52 = !{i64 4738}
!53 = !{i64 4740}
!54 = !{i64 4748}
!55 = !{i64 4830}
!56 = !{i64 4774}
!57 = !{i64 4786}
!58 = !{i64 4789}
!59 = !{i64 4794}
!60 = !{i64 4811}
!61 = !{i64 4816}
!62 = !{i64 4824}
!63 = !{i64 4839}
!64 = !{i64 4846}
!65 = !{i64 4847}
!66 = !{i64 4865}
!67 = !{i64 4878}
!68 = !{i64 4901}
!69 = !{i64 4913}
!70 = !{i64 4967}
!71 = !{i64 4973}
!72 = !{i64 4938}
!73 = !{i64 4942}
!74 = !{i64 4951}
!75 = !{i64 4956}
!76 = !{i64 4959}
!77 = !{i64 4982}
!78 = !{i64 4985}
!79 = !{i64 4995}
!80 = !{i64 4998}
!81 = !{i64 5001}
!82 = !{i64 5005}
!83 = !{i64 5015}
!84 = !{i64 5018}
!85 = !{i64 5022}
!86 = !{i64 5025}
!87 = !{i64 5035}
!88 = !{i64 5038}
!89 = !{i64 5042}
!90 = !{i64 5045}
!91 = !{i64 5049}
!92 = !{i64 5059}
!93 = !{i64 5062}
!94 = !{i64 5066}
!95 = !{i64 5069}
!96 = !{i64 5079}
!97 = !{i64 5082}
!98 = !{i64 5086}
!99 = !{i64 5089}
!100 = !{i64 5093}
!101 = !{i64 5103}
!102 = !{i64 5106}
!103 = !{i64 5110}
!104 = !{i64 5113}
!105 = !{i64 5123}
!106 = !{i64 5126}
!107 = !{i64 5130}
!108 = !{i64 5133}
!109 = !{i64 5137}
!110 = !{i64 5147}
!111 = !{i64 5150}
!112 = !{i64 5154}
!113 = !{i64 5157}
!114 = !{i64 5170}
!115 = !{i64 5185}
!116 = !{i64 5200}
