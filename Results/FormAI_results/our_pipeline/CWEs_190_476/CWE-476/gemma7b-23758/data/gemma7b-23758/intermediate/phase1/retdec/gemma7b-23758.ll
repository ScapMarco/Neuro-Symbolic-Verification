source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [30 x i8] c"Enter the number of strings: \00"
@global_var_2025 = constant [3 x i8] c"%d\00"
@global_var_2028 = constant [16 x i8] c"Sorted strings:\00"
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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_10d0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64* @function_1120(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5140, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @bucket_sort(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1229:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-88.1.reg2mem = alloca i32, !insn.addr !30
  %stack_var_-88.07.reg2mem = alloca i32, !insn.addr !30
  %storemerge38.reg2mem = alloca i32, !insn.addr !30
  %stack_var_-88.29.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-84.111.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !30
  %.pre-phi.reg2mem = alloca i64, !insn.addr !30
  %indvars.iv19.reg2mem = alloca i64, !insn.addr !30
  %indvars.iv22.reg2mem = alloca i64, !insn.addr !30
  %2 = load i128, i128* %0
  %3 = load i64, i64* %1
  %stack_var_-8 = alloca i64, align 8
  %4 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !31
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %6 = call i128 @__asm_pxor(i128 %2, i128 %2), !insn.addr !33
  %7 = call i64 @__asm_movaps(i128 %6), !insn.addr !34
  %8 = call i64 @__asm_movaps(i128 %6), !insn.addr !35
  call void @__asm_movq(i64 %3, i128 %6), !insn.addr !36
  %arg2.tr = trunc i64 %arg2 to i32
  %9 = mul i32 %arg2.tr, 8, !insn.addr !37
  %10 = call i64* @malloc(i32 %9), !insn.addr !37
  %11 = ptrtoint i64* %10 to i64, !insn.addr !37
  %12 = icmp sgt i32 %arg2.tr, 0
  br i1 %12, label %dec_label_pc_128a.preheader, label %dec_label_pc_1320.preheader.dec_label_pc_1346.preheader_crit_edge, !insn.addr !38

dec_label_pc_128a.preheader:                      ; preds = %dec_label_pc_1229
  %wide.trip.count24 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv22.reg2mem
  br label %dec_label_pc_128a

dec_label_pc_128a:                                ; preds = %dec_label_pc_128a.preheader, %dec_label_pc_128a
  %indvars.iv22.reload = load i64, i64* %indvars.iv22.reg2mem
  %13 = mul i64 %indvars.iv22.reload, 8, !insn.addr !39
  %14 = add i64 %13, %11, !insn.addr !40
  %15 = call i64* @malloc(i32 10), !insn.addr !41
  %16 = ptrtoint i64* %15 to i64, !insn.addr !41
  %17 = inttoptr i64 %14 to i64*, !insn.addr !42
  store i64 %16, i64* %17, align 8, !insn.addr !42
  %indvars.iv.next23 = add nuw nsw i64 %indvars.iv22.reload, 1
  %exitcond25 = icmp eq i64 %indvars.iv.next23, %wide.trip.count24
  store i64 %indvars.iv.next23, i64* %indvars.iv22.reg2mem, !insn.addr !38
  br i1 %exitcond25, label %dec_label_pc_12c1.lr.ph, label %dec_label_pc_128a, !insn.addr !38

dec_label_pc_1320.preheader.dec_label_pc_1346.preheader_crit_edge: ; preds = %dec_label_pc_1229
  %.pre = add i64 %4, -64
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1346.preheader

dec_label_pc_12c1.lr.ph:                          ; preds = %dec_label_pc_128a
  %18 = add i64 %4, -64
  store i64 0, i64* %indvars.iv19.reg2mem
  br label %dec_label_pc_12c1

dec_label_pc_12c1:                                ; preds = %dec_label_pc_12c1, %dec_label_pc_12c1.lr.ph
  %indvars.iv19.reload = load i64, i64* %indvars.iv19.reg2mem
  %19 = mul i64 %indvars.iv19.reload, 8, !insn.addr !43
  %20 = add i64 %19, %arg1, !insn.addr !44
  %21 = inttoptr i64 %20 to i64*, !insn.addr !45
  %22 = load i64, i64* %21, align 8, !insn.addr !45
  %23 = inttoptr i64 %22 to i8**, !insn.addr !46
  %24 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8** %23), !insn.addr !46
  %25 = load i64, i64* %21, align 8, !insn.addr !47
  %26 = inttoptr i64 %25 to i8*, !insn.addr !48
  %27 = load i8, i8* %26, align 1, !insn.addr !48
  %28 = sext i8 %27 to i64, !insn.addr !49
  %29 = mul i64 %28, 4, !insn.addr !50
  %30 = add i64 %29, %18, !insn.addr !50
  %31 = inttoptr i64 %30 to i32*, !insn.addr !50
  %32 = load i32, i32* %31, align 4, !insn.addr !50
  %33 = add i32 %32, 1, !insn.addr !51
  store i32 %33, i32* %31, align 4, !insn.addr !52
  %indvars.iv.next20 = add nuw nsw i64 %indvars.iv19.reload, 1
  %exitcond21 = icmp eq i64 %indvars.iv.next20, %wide.trip.count24
  store i64 %indvars.iv.next20, i64* %indvars.iv19.reg2mem, !insn.addr !53
  store i64 %18, i64* %.pre-phi.reg2mem, !insn.addr !53
  br i1 %exitcond21, label %dec_label_pc_1346.preheader, label %dec_label_pc_12c1, !insn.addr !53

dec_label_pc_1346.preheader:                      ; preds = %dec_label_pc_12c1, %dec_label_pc_1320.preheader.dec_label_pc_1346.preheader_crit_edge
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  store i64 0, i64* %indvars.iv16.reg2mem
  store i32 0, i32* %stack_var_-84.111.reg2mem
  br label %dec_label_pc_1331

dec_label_pc_1331:                                ; preds = %dec_label_pc_1331, %dec_label_pc_1346.preheader
  %stack_var_-84.111.reload = load i32, i32* %stack_var_-84.111.reg2mem
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  %34 = mul i64 %indvars.iv16.reload, 4, !insn.addr !54
  %35 = add i64 %34, %.pre-phi.reload, !insn.addr !54
  %36 = inttoptr i64 %35 to i32*, !insn.addr !54
  %37 = load i32, i32* %36, align 4, !insn.addr !54
  %38 = icmp sgt i32 %37, 0
  %39 = zext i1 %38 to i32
  %spec.select = add i32 %stack_var_-84.111.reload, %39
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %exitcond18 = icmp eq i64 %indvars.iv.next17, 10
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !55
  store i32 %spec.select, i32* %stack_var_-84.111.reg2mem, !insn.addr !55
  br i1 %exitcond18, label %dec_label_pc_134c, label %dec_label_pc_1331, !insn.addr !55

dec_label_pc_134c:                                ; preds = %dec_label_pc_1331
  %40 = mul i32 %spec.select, 8, !insn.addr !56
  %41 = inttoptr i64 %arg1 to i64*, !insn.addr !57
  %42 = call i64* @realloc(i64* %41, i32 %40), !insn.addr !57
  %43 = ptrtoint i64* %42 to i64, !insn.addr !57
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %stack_var_-88.29.reg2mem
  br label %dec_label_pc_137c

dec_label_pc_137c:                                ; preds = %dec_label_pc_13e3, %dec_label_pc_134c
  %stack_var_-88.29.reload = load i32, i32* %stack_var_-88.29.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %44 = mul i64 %indvars.iv.reload, 4, !insn.addr !58
  %45 = add i64 %44, %.pre-phi.reload, !insn.addr !58
  %46 = inttoptr i64 %45 to i32*, !insn.addr !58
  %47 = load i32, i32* %46, align 4, !insn.addr !58
  %48 = icmp slt i32 %47, 1
  store i32 %stack_var_-88.29.reload, i32* %stack_var_-88.1.reg2mem, !insn.addr !59
  br i1 %48, label %dec_label_pc_13e3, label %dec_label_pc_1392.lr.ph, !insn.addr !59

dec_label_pc_1392.lr.ph:                          ; preds = %dec_label_pc_137c
  %49 = mul i64 %indvars.iv.reload, 8, !insn.addr !60
  %50 = add i64 %49, %11, !insn.addr !61
  %51 = inttoptr i64 %50 to i64*, !insn.addr !62
  store i32 0, i32* %storemerge38.reg2mem
  store i32 %stack_var_-88.29.reload, i32* %stack_var_-88.07.reg2mem
  br label %dec_label_pc_1392

dec_label_pc_1392:                                ; preds = %dec_label_pc_1392.lr.ph, %dec_label_pc_1392
  %stack_var_-88.07.reload = load i32, i32* %stack_var_-88.07.reg2mem
  %storemerge38.reload = load i32, i32* %storemerge38.reg2mem
  %52 = load i64, i64* %51, align 8, !insn.addr !62
  %53 = add i32 %stack_var_-88.07.reload, 1, !insn.addr !63
  %54 = sext i32 %stack_var_-88.07.reload to i64, !insn.addr !64
  %55 = mul i64 %54, 8, !insn.addr !65
  %56 = add i64 %55, %43, !insn.addr !66
  %57 = inttoptr i64 %56 to i64*, !insn.addr !67
  %58 = load i64, i64* %57, align 8, !insn.addr !67
  %59 = inttoptr i64 %58 to i8*, !insn.addr !68
  %60 = inttoptr i64 %52 to i8*, !insn.addr !68
  %61 = call i8* @strcpy(i8* %59, i8* %60), !insn.addr !68
  %62 = add i32 %storemerge38.reload, 1, !insn.addr !69
  %63 = load i32, i32* %46, align 4, !insn.addr !70
  %64 = zext i32 %63 to i64, !insn.addr !70
  %65 = sext i32 %62 to i64, !insn.addr !71
  %66 = icmp slt i64 %65, %64, !insn.addr !71
  store i32 %62, i32* %storemerge38.reg2mem, !insn.addr !71
  store i32 %53, i32* %stack_var_-88.07.reg2mem, !insn.addr !71
  store i32 %53, i32* %stack_var_-88.1.reg2mem, !insn.addr !71
  br i1 %66, label %dec_label_pc_1392, label %dec_label_pc_13e3, !insn.addr !71

dec_label_pc_13e3:                                ; preds = %dec_label_pc_1392, %dec_label_pc_137c
  %stack_var_-88.1.reload = load i32, i32* %stack_var_-88.1.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !72
  store i32 %stack_var_-88.1.reload, i32* %stack_var_-88.29.reg2mem, !insn.addr !72
  br i1 %exitcond, label %dec_label_pc_13ed, label %dec_label_pc_137c, !insn.addr !72

dec_label_pc_13ed:                                ; preds = %dec_label_pc_13e3
  call void @free(i64* %10), !insn.addr !73
  %67 = call i64 @__readfsqword(i64 40), !insn.addr !74
  %68 = icmp eq i64 %5, %67, !insn.addr !74
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %68, label %dec_label_pc_140e, label %dec_label_pc_1409, !insn.addr !75

dec_label_pc_1409:                                ; preds = %dec_label_pc_13ed
  call void @__stack_chk_fail(), !insn.addr !76
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_140e, !insn.addr !76

dec_label_pc_140e:                                ; preds = %dec_label_pc_1409, %dec_label_pc_13ed
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !77

; uselistorder directives
  uselistorder i32 %stack_var_-88.07.reload, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i32 %stack_var_-88.29.reload, { 1, 0 }
  uselistorder i32 %spec.select, { 1, 0 }
  uselistorder i64 %.pre-phi.reload, { 1, 0 }
  uselistorder i32 %arg2.tr, { 1, 0 }
  uselistorder i128 %6, { 2, 1, 0 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i64* %indvars.iv22.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv19.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv16.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-84.111.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-88.29.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge38.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-88.07.reg2mem, { 1, 0, 2 }
  uselistorder i64 10, { 1, 0 }
  uselistorder i64 -64, { 1, 0 }
  uselistorder i64 1, { 3, 2, 1, 0 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1392, { 1, 0 }
  uselistorder label %dec_label_pc_128a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1414:
  %rax.0.reg2mem = alloca i64, !insn.addr !78
  %storemerge2.reg2mem = alloca i32, !insn.addr !78
  %.reg2mem7 = alloca i64, !insn.addr !78
  %.lcssa.reg2mem = alloca i64, !insn.addr !78
  %storemerge13.reg2mem = alloca i32, !insn.addr !78
  %.reg2mem = alloca i64, !insn.addr !78
  %stack_var_-52 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !79
  store i32 0, i32* %stack_var_-52, align 4, !insn.addr !80
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !81
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2025, i64 0, i64 0), i32* nonnull %stack_var_-52), !insn.addr !82
  %3 = load i32, i32* %stack_var_-52, align 4, !insn.addr !83
  %4 = mul i32 %3, 8, !insn.addr !84
  %5 = call i64* @malloc(i32 %4), !insn.addr !85
  %6 = ptrtoint i64* %5 to i64, !insn.addr !85
  %7 = load i32, i32* %stack_var_-52, align 4, !insn.addr !86
  %8 = icmp eq i32 %7, 0, !insn.addr !87
  store i64 0, i64* %.reg2mem, !insn.addr !87
  store i32 0, i32* %storemerge13.reg2mem, !insn.addr !87
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !87
  br i1 %8, label %dec_label_pc_14ba, label %dec_label_pc_148c, !insn.addr !87

dec_label_pc_148c:                                ; preds = %dec_label_pc_1414, %dec_label_pc_148c
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %9 = mul i64 %.reload, 8, !insn.addr !88
  %10 = add i64 %9, %6, !insn.addr !89
  %11 = call i64* @malloc(i32 10), !insn.addr !90
  %12 = ptrtoint i64* %11 to i64, !insn.addr !90
  %13 = inttoptr i64 %10 to i64*, !insn.addr !91
  store i64 %12, i64* %13, align 8, !insn.addr !91
  %14 = add i32 %storemerge13.reload, 1, !insn.addr !92
  %15 = load i32, i32* %stack_var_-52, align 4, !insn.addr !86
  %16 = zext i32 %15 to i64, !insn.addr !86
  %17 = sext i32 %14 to i64, !insn.addr !87
  %18 = icmp slt i64 %17, %16, !insn.addr !87
  store i64 %17, i64* %.reg2mem, !insn.addr !87
  store i32 %14, i32* %storemerge13.reg2mem, !insn.addr !87
  store i64 %16, i64* %.lcssa.reg2mem, !insn.addr !87
  br i1 %18, label %dec_label_pc_148c, label %dec_label_pc_14ba, !insn.addr !87

dec_label_pc_14ba:                                ; preds = %dec_label_pc_148c, %dec_label_pc_1414
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %19 = call i64 @bucket_sort(i64 %6, i64 %.lcssa.reload), !insn.addr !93
  %20 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !94
  %21 = load i32, i32* %stack_var_-52, align 4, !insn.addr !95
  %22 = icmp eq i32 %21, 0, !insn.addr !96
  store i64 0, i64* %.reg2mem7, !insn.addr !96
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !96
  br i1 %22, label %dec_label_pc_150e, label %dec_label_pc_14e3, !insn.addr !96

dec_label_pc_14e3:                                ; preds = %dec_label_pc_14ba, %dec_label_pc_14e3
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload8 = load i64, i64* %.reg2mem7
  %23 = mul i64 %.reload8, 8, !insn.addr !97
  %24 = add i64 %23, %6, !insn.addr !98
  %25 = inttoptr i64 %24 to i64*, !insn.addr !99
  %26 = load i64, i64* %25, align 8, !insn.addr !99
  %27 = inttoptr i64 %26 to i8*, !insn.addr !100
  %28 = call i32 @puts(i8* %27), !insn.addr !100
  %29 = add i32 %storemerge2.reload, 1, !insn.addr !101
  %30 = load i32, i32* %stack_var_-52, align 4, !insn.addr !95
  %31 = zext i32 %30 to i64, !insn.addr !95
  %32 = sext i32 %29 to i64, !insn.addr !96
  %33 = icmp slt i64 %32, %31, !insn.addr !96
  store i64 %32, i64* %.reg2mem7, !insn.addr !96
  store i32 %29, i32* %storemerge2.reg2mem, !insn.addr !96
  br i1 %33, label %dec_label_pc_14e3, label %dec_label_pc_150e, !insn.addr !96

dec_label_pc_150e:                                ; preds = %dec_label_pc_14e3, %dec_label_pc_14ba
  call void @free(i64* %5), !insn.addr !102
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !103
  %35 = icmp eq i64 %0, %34, !insn.addr !103
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !104
  br i1 %35, label %dec_label_pc_1533, label %dec_label_pc_152e, !insn.addr !104

dec_label_pc_152e:                                ; preds = %dec_label_pc_150e
  call void @__stack_chk_fail(), !insn.addr !105
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !105
  br label %dec_label_pc_1533, !insn.addr !105

dec_label_pc_1533:                                ; preds = %dec_label_pc_152e, %dec_label_pc_150e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !106

; uselistorder directives
  uselistorder i64 %6, { 0, 2, 1 }
  uselistorder i32* %stack_var_-52, { 3, 1, 4, 0, 5, 2, 6 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem7, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 1, 11, 12, 2, 3, 13, 14, 15, 16, 4, 5, 6, 17, 18, 7, 8, 20, 10, 9, 21, 19 }
  uselistorder i32 0, { 0, 5, 1, 6, 9, 2, 3, 8, 4, 7 }
  uselistorder label %dec_label_pc_14e3, { 1, 0 }
  uselistorder label %dec_label_pc_148c, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_153c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !107

; uselistorder directives
  uselistorder i32 1, { 3, 27, 28, 24, 9, 8, 7, 6, 5, 4, 29, 22, 23, 30, 25, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 2, 0, 1, 26, 21 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i64 @__asm_movaps(i128) local_unnamed_addr

declare void @__asm_movq(i64, i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4654}
!32 = !{i64 4669}
!33 = !{i64 4691}
!34 = !{i64 4695}
!35 = !{i64 4699}
!36 = !{i64 4703}
!37 = !{i64 4728}
!38 = !{i64 4790}
!39 = !{i64 4751}
!40 = !{i64 4763}
!41 = !{i64 4772}
!42 = !{i64 4777}
!43 = !{i64 4806}
!44 = !{i64 4818}
!45 = !{i64 4821}
!46 = !{i64 4842}
!47 = !{i64 4867}
!48 = !{i64 4870}
!49 = !{i64 4876}
!50 = !{i64 4879}
!51 = !{i64 4883}
!52 = !{i64 4888}
!53 = !{i64 4902}
!54 = !{i64 4918}
!55 = !{i64 4938}
!56 = !{i64 4945}
!57 = !{i64 4963}
!58 = !{i64 4993}
!59 = !{i64 4999}
!60 = !{i64 5015}
!61 = !{i64 5027}
!62 = !{i64 5030}
!63 = !{i64 5036}
!64 = !{i64 5042}
!65 = !{i64 5044}
!66 = !{i64 5056}
!67 = !{i64 5059}
!68 = !{i64 5068}
!69 = !{i64 5073}
!70 = !{i64 5082}
!71 = !{i64 5089}
!72 = !{i64 5099}
!73 = !{i64 5108}
!74 = !{i64 5118}
!75 = !{i64 5127}
!76 = !{i64 5129}
!77 = !{i64 5139}
!78 = !{i64 5140}
!79 = !{i64 5153}
!80 = !{i64 5176}
!81 = !{i64 5198}
!82 = !{i64 5225}
!83 = !{i64 5230}
!84 = !{i64 5235}
!85 = !{i64 5242}
!86 = !{i64 5298}
!87 = !{i64 5304}
!88 = !{i64 5265}
!89 = !{i64 5277}
!90 = !{i64 5286}
!91 = !{i64 5291}
!92 = !{i64 5294}
!93 = !{i64 5318}
!94 = !{i64 5333}
!95 = !{i64 5382}
!96 = !{i64 5388}
!97 = !{i64 5352}
!98 = !{i64 5364}
!99 = !{i64 5367}
!100 = !{i64 5373}
!101 = !{i64 5378}
!102 = !{i64 5397}
!103 = !{i64 5411}
!104 = !{i64 5420}
!105 = !{i64 5422}
!106 = !{i64 5432}
!107 = !{i64 5448}
