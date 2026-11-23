source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d \00"
@global_var_2008 = constant [21 x i8] c"Number of walls: %d\0A\00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10a0(i32 %c) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0(i32 %seed) local_unnamed_addr {
dec_label_pc_10c0:
  call void @srand(i32 %seed), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(i32* %timer) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @time(i32* %timer), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @rand(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5052, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @generate_maze(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11e9:
  %indvars.iv22.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-28.2.lcssa.reg2mem = alloca i32, !insn.addr !28
  %.pre-phi.reg2mem = alloca i64, !insn.addr !28
  %.pre-phi43.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-28.215.reg2mem = alloca i32, !insn.addr !28
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-28.1.lcssa.reg2mem = alloca i32, !insn.addr !28
  %stack_var_-28.0.reg2mem = alloca i32, !insn.addr !28
  %stack_var_-28.112.reg2mem = alloca i32, !insn.addr !28
  %indvars.iv26.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv38.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv34.reg2mem = alloca i64, !insn.addr !28
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !29
  %sext2 = mul i64 %arg3, 4294967296
  %1 = ashr exact i64 %sext2, 32, !insn.addr !30
  %2 = call i32 @time(i32* null), !insn.addr !31
  call void @srand(i32 %2), !insn.addr !32
  %3 = trunc i64 %0 to i32, !insn.addr !33
  %4 = icmp sgt i32 %3, 0
  br i1 %4, label %dec_label_pc_1258.preheader.lr.ph, label %dec_label_pc_11e9.dec_label_pc_12f3_crit_edge, !insn.addr !34

dec_label_pc_11e9.dec_label_pc_12f3_crit_edge:    ; preds = %dec_label_pc_11e9
  %.pre = and i64 %0, 4294967295, !insn.addr !35
  %.pre42 = and i64 %1, 4294967295, !insn.addr !36
  store i64 %.pre42, i64* %.pre-phi43.reg2mem
  store i64 %.pre, i64* %.pre-phi.reg2mem
  store i32 0, i32* %stack_var_-28.2.lcssa.reg2mem
  br label %dec_label_pc_12f3

dec_label_pc_1258.preheader.lr.ph:                ; preds = %dec_label_pc_11e9
  %5 = trunc i64 %1 to i32, !insn.addr !37
  %6 = icmp sgt i32 %5, 0, !insn.addr !38
  %wide.trip.count36 = and i64 %1, 4294967295
  %wide.trip.count40 = and i64 %0, 4294967295
  store i64 0, i64* %indvars.iv38.reg2mem
  br label %dec_label_pc_1258.preheader

dec_label_pc_122a:                                ; preds = %dec_label_pc_122a, %dec_label_pc_122a.lr.ph
  %indvars.iv34.reload = load i64, i64* %indvars.iv34.reg2mem
  %7 = load i64, i64* %13, align 8, !insn.addr !39
  %8 = mul i64 %indvars.iv34.reload, 4, !insn.addr !40
  %9 = add i64 %7, %8, !insn.addr !41
  %10 = inttoptr i64 %9 to i32*, !insn.addr !42
  store i32 0, i32* %10, align 4, !insn.addr !42
  %indvars.iv.next35 = add nuw nsw i64 %indvars.iv34.reload, 1
  %exitcond37 = icmp eq i64 %indvars.iv.next35, %wide.trip.count36
  store i64 %indvars.iv.next35, i64* %indvars.iv34.reg2mem, !insn.addr !38
  br i1 %exitcond37, label %dec_label_pc_1260, label %dec_label_pc_122a, !insn.addr !38

dec_label_pc_1260:                                ; preds = %dec_label_pc_122a, %dec_label_pc_1258.preheader
  %indvars.iv.next39 = add nuw nsw i64 %indvars.iv38.reload, 1
  %exitcond41 = icmp eq i64 %indvars.iv.next39, %wide.trip.count40
  store i64 %indvars.iv.next39, i64* %indvars.iv38.reg2mem, !insn.addr !34
  store i64 0, i64* %indvars.iv30.reg2mem, !insn.addr !34
  store i32 0, i32* %stack_var_-28.215.reg2mem, !insn.addr !34
  br i1 %exitcond41, label %dec_label_pc_12df.preheader, label %dec_label_pc_1258.preheader, !insn.addr !34

dec_label_pc_1258.preheader:                      ; preds = %dec_label_pc_1260, %dec_label_pc_1258.preheader.lr.ph
  %indvars.iv38.reload = load i64, i64* %indvars.iv38.reg2mem
  br i1 %6, label %dec_label_pc_122a.lr.ph, label %dec_label_pc_1260, !insn.addr !38

dec_label_pc_122a.lr.ph:                          ; preds = %dec_label_pc_1258.preheader
  %11 = mul i64 %indvars.iv38.reload, 8, !insn.addr !43
  %12 = add i64 %11, %arg1, !insn.addr !44
  %13 = inttoptr i64 %12 to i64*, !insn.addr !39
  store i64 0, i64* %indvars.iv34.reg2mem
  br label %dec_label_pc_122a

dec_label_pc_127e:                                ; preds = %dec_label_pc_12db, %dec_label_pc_127e.lr.ph
  %stack_var_-28.112.reload = load i32, i32* %stack_var_-28.112.reg2mem
  %indvars.iv26.reload = load i64, i64* %indvars.iv26.reg2mem
  %14 = call i32 @rand(), !insn.addr !45
  %15 = srem i32 %14, 5
  %16 = icmp eq i32 %15, 0, !insn.addr !46
  %17 = icmp eq i1 %16, false, !insn.addr !47
  store i32 %stack_var_-28.112.reload, i32* %stack_var_-28.0.reg2mem, !insn.addr !47
  br i1 %17, label %dec_label_pc_12db, label %dec_label_pc_12ad, !insn.addr !47

dec_label_pc_12ad:                                ; preds = %dec_label_pc_127e
  %18 = load i64, i64* %25, align 8, !insn.addr !48
  %19 = mul i64 %indvars.iv26.reload, 4, !insn.addr !49
  %20 = add i64 %18, %19, !insn.addr !50
  %21 = inttoptr i64 %20 to i32*, !insn.addr !51
  store i32 1, i32* %21, align 4, !insn.addr !51
  %22 = add i32 %stack_var_-28.112.reload, 1, !insn.addr !52
  store i32 %22, i32* %stack_var_-28.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_12db, !insn.addr !52

dec_label_pc_12db:                                ; preds = %dec_label_pc_12ad, %dec_label_pc_127e
  %stack_var_-28.0.reload = load i32, i32* %stack_var_-28.0.reg2mem
  %indvars.iv.next27 = add nuw nsw i64 %indvars.iv26.reload, 1
  %exitcond29 = icmp eq i64 %indvars.iv.next27, %wide.trip.count36
  store i64 %indvars.iv.next27, i64* %indvars.iv26.reg2mem, !insn.addr !53
  store i32 %stack_var_-28.0.reload, i32* %stack_var_-28.112.reg2mem, !insn.addr !53
  store i32 %stack_var_-28.0.reload, i32* %stack_var_-28.1.lcssa.reg2mem, !insn.addr !53
  br i1 %exitcond29, label %dec_label_pc_12e7, label %dec_label_pc_127e, !insn.addr !53

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12df.preheader
  %stack_var_-28.1.lcssa.reload = load i32, i32* %stack_var_-28.1.lcssa.reg2mem
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %exitcond33 = icmp eq i64 %indvars.iv.next31, %wide.trip.count40
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !54
  store i32 %stack_var_-28.1.lcssa.reload, i32* %stack_var_-28.215.reg2mem, !insn.addr !54
  store i64 %wide.trip.count36, i64* %.pre-phi43.reg2mem, !insn.addr !54
  store i64 %wide.trip.count40, i64* %.pre-phi.reg2mem, !insn.addr !54
  store i32 %stack_var_-28.1.lcssa.reload, i32* %stack_var_-28.2.lcssa.reg2mem, !insn.addr !54
  br i1 %exitcond33, label %dec_label_pc_12f3, label %dec_label_pc_12df.preheader, !insn.addr !54

dec_label_pc_12df.preheader:                      ; preds = %dec_label_pc_1260, %dec_label_pc_12e7
  %stack_var_-28.215.reload = load i32, i32* %stack_var_-28.215.reg2mem
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  store i32 %stack_var_-28.215.reload, i32* %stack_var_-28.1.lcssa.reg2mem, !insn.addr !53
  br i1 %6, label %dec_label_pc_127e.lr.ph, label %dec_label_pc_12e7, !insn.addr !53

dec_label_pc_127e.lr.ph:                          ; preds = %dec_label_pc_12df.preheader
  %23 = mul i64 %indvars.iv30.reload, 8
  %24 = add i64 %23, %arg1
  %25 = inttoptr i64 %24 to i64*
  store i64 0, i64* %indvars.iv26.reg2mem
  store i32 %stack_var_-28.215.reload, i32* %stack_var_-28.112.reg2mem
  br label %dec_label_pc_127e

dec_label_pc_12f3:                                ; preds = %dec_label_pc_12e7, %dec_label_pc_11e9.dec_label_pc_12f3_crit_edge
  %stack_var_-28.2.lcssa.reload = load i32, i32* %stack_var_-28.2.lcssa.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %.pre-phi43.reload = load i64, i64* %.pre-phi43.reg2mem
  %26 = call i32 @rand(), !insn.addr !55
  %27 = ashr i32 %26, 31, !insn.addr !56
  %28 = zext i32 %26 to i64, !insn.addr !35
  %29 = zext i32 %27 to i64, !insn.addr !35
  %30 = mul i64 %29, 4294967296, !insn.addr !35
  %31 = or i64 %30, %28, !insn.addr !35
  %32 = srem i64 %31, %.pre-phi.reload, !insn.addr !35
  %sext3 = mul i64 %32, 4294967296
  %33 = ashr exact i64 %sext3, 29, !insn.addr !57
  %34 = add i64 %33, %arg1, !insn.addr !58
  %35 = inttoptr i64 %34 to i64*, !insn.addr !59
  %36 = load i64, i64* %35, align 8, !insn.addr !59
  %37 = call i32 @rand(), !insn.addr !60
  %38 = ashr i32 %37, 31, !insn.addr !61
  %39 = zext i32 %37 to i64, !insn.addr !36
  %40 = zext i32 %38 to i64, !insn.addr !36
  %41 = mul i64 %40, 4294967296, !insn.addr !36
  %42 = or i64 %41, %39, !insn.addr !36
  %43 = srem i64 %42, %.pre-phi43.reload, !insn.addr !36
  %sext4 = mul i64 %43, 4294967296
  %44 = ashr exact i64 %sext4, 30, !insn.addr !62
  %45 = add i64 %44, %36, !insn.addr !63
  %46 = inttoptr i64 %45 to i32*, !insn.addr !64
  store i32 2, i32* %46, align 4, !insn.addr !64
  br i1 %4, label %dec_label_pc_137e.preheader.lr.ph, label %dec_label_pc_139c, !insn.addr !65

dec_label_pc_137e.preheader.lr.ph:                ; preds = %dec_label_pc_12f3
  %47 = trunc i64 %1 to i32, !insn.addr !66
  %48 = icmp sgt i32 %47, 0, !insn.addr !67
  store i64 0, i64* %indvars.iv22.reg2mem
  br label %dec_label_pc_137e.preheader

dec_label_pc_133e:                                ; preds = %dec_label_pc_133e, %dec_label_pc_133e.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %49 = load i64, i64* %59, align 8, !insn.addr !68
  %50 = mul i64 %indvars.iv.reload, 4, !insn.addr !69
  %51 = add i64 %49, %50, !insn.addr !70
  %52 = inttoptr i64 %51 to i32*, !insn.addr !71
  %53 = load i32, i32* %52, align 4, !insn.addr !71
  %54 = zext i32 %53 to i64, !insn.addr !72
  %55 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %54), !insn.addr !73
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %.pre-phi43.reload
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !67
  br i1 %exitcond, label %dec_label_pc_1386, label %dec_label_pc_133e, !insn.addr !67

dec_label_pc_1386:                                ; preds = %dec_label_pc_133e, %dec_label_pc_137e.preheader
  %56 = call i32 @putchar(i32 10), !insn.addr !74
  %indvars.iv.next23 = add nuw nsw i64 %indvars.iv22.reload, 1
  %exitcond25 = icmp eq i64 %indvars.iv.next23, %.pre-phi.reload
  store i64 %indvars.iv.next23, i64* %indvars.iv22.reg2mem, !insn.addr !65
  br i1 %exitcond25, label %dec_label_pc_139c, label %dec_label_pc_137e.preheader, !insn.addr !65

dec_label_pc_137e.preheader:                      ; preds = %dec_label_pc_1386, %dec_label_pc_137e.preheader.lr.ph
  %indvars.iv22.reload = load i64, i64* %indvars.iv22.reg2mem
  br i1 %48, label %dec_label_pc_133e.lr.ph, label %dec_label_pc_1386, !insn.addr !67

dec_label_pc_133e.lr.ph:                          ; preds = %dec_label_pc_137e.preheader
  %57 = mul i64 %indvars.iv22.reload, 8, !insn.addr !75
  %58 = add i64 %57, %arg1, !insn.addr !76
  %59 = inttoptr i64 %58 to i64*, !insn.addr !68
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_133e

dec_label_pc_139c:                                ; preds = %dec_label_pc_1386, %dec_label_pc_12f3
  %60 = zext i32 %stack_var_-28.2.lcssa.reload to i64, !insn.addr !77
  %61 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2008, i64 0, i64 0), i64 %60), !insn.addr !78
  %62 = sext i32 %61 to i64, !insn.addr !78
  ret i64 %62, !insn.addr !79

; uselistorder directives
  uselistorder i64 %indvars.iv22.reload, { 1, 0 }
  uselistorder i64 %indvars.iv30.reload, { 1, 0 }
  uselistorder i32 %stack_var_-28.112.reload, { 1, 0 }
  uselistorder i64 %indvars.iv38.reload, { 1, 0 }
  uselistorder i64 %1, { 2, 1, 3, 0 }
  uselistorder i64 %0, { 1, 0, 2 }
  uselistorder i64* %indvars.iv34.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv26.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-28.112.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-28.1.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv30.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-28.215.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 4294967295, { 3, 2, 0, 1 }
  uselistorder i32 0, { 4, 2, 1, 6, 3, 0, 5 }
  uselistorder label %dec_label_pc_1386, { 1, 0 }
  uselistorder label %dec_label_pc_133e, { 1, 0 }
  uselistorder label %dec_label_pc_12df.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12e7, { 1, 0 }
  uselistorder label %dec_label_pc_127e, { 1, 0 }
  uselistorder label %dec_label_pc_1260, { 1, 0 }
  uselistorder label %dec_label_pc_122a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13bc:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !80
  %0 = call i64* @malloc(i32 160), !insn.addr !81
  %1 = ptrtoint i64* %0 to i64, !insn.addr !81
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13e0

dec_label_pc_13e0:                                ; preds = %dec_label_pc_13e0, %dec_label_pc_13bc
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = mul i64 %indvars.iv.reload, 8, !insn.addr !82
  %3 = add i64 %2, %1, !insn.addr !83
  %4 = call i64* @malloc(i32 80), !insn.addr !84
  %5 = ptrtoint i64* %4 to i64, !insn.addr !84
  %6 = inttoptr i64 %3 to i64*, !insn.addr !85
  store i64 %5, i64* %6, align 8, !insn.addr !85
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !86
  br i1 %exitcond, label %dec_label_pc_140c, label %dec_label_pc_13e0, !insn.addr !86

dec_label_pc_140c:                                ; preds = %dec_label_pc_13e0
  %7 = call i64 @generate_maze(i64 %1, i64 20, i64 20), !insn.addr !87
  ret i64 0, !insn.addr !88

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 20, { 2, 1, 0 }
  uselistorder i64 1, { 0, 5, 6, 3, 4, 1, 2 }
  uselistorder i64 0, { 8, 0, 12, 13, 2, 10, 11, 1, 4, 6, 3, 5, 15, 9, 7, 16, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1430:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !89

; uselistorder directives
  uselistorder i32 1, { 1, 2, 18, 19, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 0, 17, 16 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4602}
!30 = !{i64 4605}
!31 = !{i64 4620}
!32 = !{i64 4627}
!33 = !{i64 4711}
!34 = !{i64 4714}
!35 = !{i64 4857}
!36 = !{i64 4888}
!37 = !{i64 4699}
!38 = !{i64 4702}
!39 = !{i64 4670}
!40 = !{i64 4679}
!41 = !{i64 4683}
!42 = !{i64 4686}
!43 = !{i64 4655}
!44 = !{i64 4667}
!45 = !{i64 4734}
!46 = !{i64 4777}
!47 = !{i64 4779}
!48 = !{i64 4801}
!49 = !{i64 4810}
!50 = !{i64 4814}
!51 = !{i64 4817}
!52 = !{i64 4823}
!53 = !{i64 4837}
!54 = !{i64 4849}
!55 = !{i64 4851}
!56 = !{i64 4856}
!57 = !{i64 4864}
!58 = !{i64 4876}
!59 = !{i64 4879}
!60 = !{i64 4882}
!61 = !{i64 4887}
!62 = !{i64 4895}
!63 = !{i64 4899}
!64 = !{i64 4902}
!65 = !{i64 5018}
!66 = !{i64 4993}
!67 = !{i64 4996}
!68 = !{i64 4946}
!69 = !{i64 4955}
!70 = !{i64 4959}
!71 = !{i64 4962}
!72 = !{i64 4964}
!73 = !{i64 4981}
!74 = !{i64 5003}
!75 = !{i64 4931}
!76 = !{i64 4943}
!77 = !{i64 5023}
!78 = !{i64 5040}
!79 = !{i64 5051}
!80 = !{i64 5052}
!81 = !{i64 5070}
!82 = !{i64 5093}
!83 = !{i64 5105}
!84 = !{i64 5114}
!85 = !{i64 5119}
!86 = !{i64 5130}
!87 = !{i64 5149}
!88 = !{i64 5164}
!89 = !{i64 5180}
