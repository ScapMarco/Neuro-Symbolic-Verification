source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2010 = local_unnamed_addr constant i64 4621819117588971520
@global_var_2008 = constant [6 x i8] c"%.2f \00"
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
  %3 = call i32 @__libc_start_main(i64 5423, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @mat_mult(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i64 %arg5, i64 %arg6, i64 %arg7) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = alloca i64
  %rax.0.in.reg2mem = alloca i32, !insn.addr !26
  %storemerge513.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv22.reg2mem = alloca i64, !insn.addr !26
  %storemerge217.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv27.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %.reg2mem = alloca i32, !insn.addr !26
  %r8 = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = trunc i64 %arg1 to i32
  %3 = icmp eq i32 %2, 1, !insn.addr !27
  %4 = icmp eq i32 %arg2, 1, !insn.addr !28
  %5 = icmp eq i1 %3, %4
  br i1 %5, label %dec_label_pc_121a.preheader, label %dec_label_pc_1227, !insn.addr !29

dec_label_pc_121a.preheader:                      ; preds = %dec_label_pc_11a9
  %6 = icmp sgt i32 %arg4, 0, !insn.addr !30
  store i32 0, i32* %rax.0.in.reg2mem, !insn.addr !30
  br i1 %6, label %dec_label_pc_11da.lr.ph, label %dec_label_pc_135a, !insn.addr !30

dec_label_pc_11da.lr.ph:                          ; preds = %dec_label_pc_121a.preheader
  %7 = trunc i64 %1 to i32
  %8 = bitcast i64* %r8 to i32*
  %wide.trip.count = zext i32 %arg4 to i64
  store i32 %7, i32* %.reg2mem
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11da

dec_label_pc_11da:                                ; preds = %dec_label_pc_11da.dec_label_pc_11da_crit_edge, %dec_label_pc_11da.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %.reload = load i32, i32* %.reg2mem, !insn.addr !31
  %9 = call i128 @__asm_movss(i32 %.reload), !insn.addr !31
  %10 = mul i64 %indvars.iv.reload, 4, !insn.addr !32
  %11 = add i64 %10, %arg6, !insn.addr !33
  %12 = inttoptr i64 %11 to i32*, !insn.addr !34
  %13 = load i32, i32* %12, align 4, !insn.addr !34
  %14 = call i128 @__asm_movss(i32 %13), !insn.addr !34
  %15 = add i64 %10, %arg7, !insn.addr !35
  %16 = call i128 @__asm_mulss(i128 %14, i128 %9), !insn.addr !36
  %17 = call i64 @__asm_movss.1(i128 %16), !insn.addr !37
  %18 = trunc i64 %17 to i32, !insn.addr !37
  %19 = inttoptr i64 %15 to i32*, !insn.addr !37
  store i32 %18, i32* %19, align 4, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i32 %arg4, i32* %rax.0.in.reg2mem, !insn.addr !30
  br i1 %exitcond, label %dec_label_pc_135a, label %dec_label_pc_11da.dec_label_pc_11da_crit_edge, !insn.addr !30

dec_label_pc_11da.dec_label_pc_11da_crit_edge:    ; preds = %dec_label_pc_11da
  %.pre = load i32, i32* %8, align 8
  store i32 %.pre, i32* %.reg2mem
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11da

dec_label_pc_1227:                                ; preds = %dec_label_pc_11a9
  %20 = icmp eq i32 %2, %arg2, !insn.addr !38
  %21 = icmp eq i1 %20, false, !insn.addr !39
  %22 = icmp sgt i32 %arg3, 0
  br i1 %21, label %dec_label_pc_134c.preheader, label %dec_label_pc_12b7.preheader, !insn.addr !39

dec_label_pc_12b7.preheader:                      ; preds = %dec_label_pc_1227
  store i32 0, i32* %rax.0.in.reg2mem, !insn.addr !40
  br i1 %22, label %dec_label_pc_12ab.preheader.lr.ph, label %dec_label_pc_135a, !insn.addr !40

dec_label_pc_12ab.preheader.lr.ph:                ; preds = %dec_label_pc_12b7.preheader
  %23 = icmp sgt i32 %arg4, 0, !insn.addr !41
  %wide.trip.count29 = zext i32 %arg4 to i64
  store i32 0, i32* %storemerge217.reg2mem
  br label %dec_label_pc_12ab.preheader

dec_label_pc_134c.preheader:                      ; preds = %dec_label_pc_1227
  store i32 0, i32* %rax.0.in.reg2mem, !insn.addr !42
  br i1 %22, label %dec_label_pc_1340.preheader.lr.ph, label %dec_label_pc_135a, !insn.addr !42

dec_label_pc_1340.preheader.lr.ph:                ; preds = %dec_label_pc_134c.preheader
  %24 = icmp sgt i32 %arg4, 0, !insn.addr !43
  %wide.trip.count24 = zext i32 %arg4 to i64
  store i32 0, i32* %storemerge513.reg2mem
  br label %dec_label_pc_1340.preheader

dec_label_pc_1245:                                ; preds = %dec_label_pc_12ab.preheader, %dec_label_pc_1245
  %indvars.iv27.reload = load i64, i64* %indvars.iv27.reg2mem
  %25 = trunc i64 %indvars.iv27.reload to i32
  %26 = mul i32 %25, %2, !insn.addr !44
  %27 = add i32 %26, %storemerge217.reload, !insn.addr !45
  %28 = sext i32 %27 to i64, !insn.addr !46
  %29 = mul i64 %28, 4, !insn.addr !47
  %30 = add i64 %29, %arg5, !insn.addr !48
  %31 = inttoptr i64 %30 to i32*, !insn.addr !49
  %32 = load i32, i32* %31, align 4, !insn.addr !49
  %33 = call i128 @__asm_movss(i32 %32), !insn.addr !49
  %34 = mul i64 %indvars.iv27.reload, 4, !insn.addr !50
  %35 = add i64 %34, %arg6, !insn.addr !51
  %36 = inttoptr i64 %35 to i32*, !insn.addr !52
  %37 = load i32, i32* %36, align 4, !insn.addr !52
  %38 = call i128 @__asm_movss(i32 %37), !insn.addr !52
  %39 = mul i32 %25, %arg3, !insn.addr !53
  %40 = add i32 %39, %storemerge217.reload, !insn.addr !54
  %41 = sext i32 %40 to i64, !insn.addr !55
  %42 = mul i64 %41, 4, !insn.addr !56
  %43 = add i64 %42, %arg7, !insn.addr !57
  %44 = call i128 @__asm_mulss(i128 %38, i128 %33), !insn.addr !58
  %45 = call i64 @__asm_movss.1(i128 %44), !insn.addr !59
  %46 = trunc i64 %45 to i32, !insn.addr !59
  %47 = inttoptr i64 %43 to i32*, !insn.addr !59
  store i32 %46, i32* %47, align 4, !insn.addr !59
  %indvars.iv.next28 = add nuw nsw i64 %indvars.iv27.reload, 1
  %exitcond30 = icmp eq i64 %indvars.iv.next28, %wide.trip.count29
  store i64 %indvars.iv.next28, i64* %indvars.iv27.reg2mem, !insn.addr !41
  br i1 %exitcond30, label %dec_label_pc_12b3, label %dec_label_pc_1245, !insn.addr !41

dec_label_pc_12b3:                                ; preds = %dec_label_pc_1245, %dec_label_pc_12ab.preheader
  %48 = add nuw nsw i32 %storemerge217.reload, 1, !insn.addr !60
  %exitcond31 = icmp eq i32 %48, %arg3
  store i32 %48, i32* %storemerge217.reg2mem, !insn.addr !40
  store i32 %arg3, i32* %rax.0.in.reg2mem, !insn.addr !40
  br i1 %exitcond31, label %dec_label_pc_135a, label %dec_label_pc_12ab.preheader, !insn.addr !40

dec_label_pc_12ab.preheader:                      ; preds = %dec_label_pc_12b3, %dec_label_pc_12ab.preheader.lr.ph
  %storemerge217.reload = load i32, i32* %storemerge217.reg2mem
  store i64 0, i64* %indvars.iv27.reg2mem, !insn.addr !41
  br i1 %23, label %dec_label_pc_1245, label %dec_label_pc_12b3, !insn.addr !41

dec_label_pc_12da:                                ; preds = %dec_label_pc_1340.preheader, %dec_label_pc_12da
  %indvars.iv22.reload = load i64, i64* %indvars.iv22.reg2mem
  %49 = trunc i64 %indvars.iv22.reload to i32
  %50 = mul i32 %49, %2, !insn.addr !61
  %51 = add i32 %50, %storemerge513.reload, !insn.addr !62
  %52 = sext i32 %51 to i64, !insn.addr !63
  %53 = mul i64 %52, 4, !insn.addr !64
  %54 = add i64 %53, %arg5, !insn.addr !65
  %55 = inttoptr i64 %54 to i32*, !insn.addr !66
  %56 = load i32, i32* %55, align 4, !insn.addr !66
  %57 = call i128 @__asm_movss(i32 %56), !insn.addr !66
  %58 = mul i64 %indvars.iv22.reload, 4, !insn.addr !67
  %59 = add i64 %58, %arg6, !insn.addr !68
  %60 = inttoptr i64 %59 to i32*, !insn.addr !69
  %61 = load i32, i32* %60, align 4, !insn.addr !69
  %62 = call i128 @__asm_movss(i32 %61), !insn.addr !69
  %63 = mul i32 %49, %arg3, !insn.addr !70
  %64 = add i32 %63, %storemerge513.reload, !insn.addr !71
  %65 = sext i32 %64 to i64, !insn.addr !72
  %66 = mul i64 %65, 4, !insn.addr !73
  %67 = add i64 %66, %arg7, !insn.addr !74
  %68 = call i128 @__asm_mulss(i128 %62, i128 %57), !insn.addr !75
  %69 = call i64 @__asm_movss.1(i128 %68), !insn.addr !76
  %70 = trunc i64 %69 to i32, !insn.addr !76
  %71 = inttoptr i64 %67 to i32*, !insn.addr !76
  store i32 %70, i32* %71, align 4, !insn.addr !76
  %indvars.iv.next23 = add nuw nsw i64 %indvars.iv22.reload, 1
  %exitcond25 = icmp eq i64 %indvars.iv.next23, %wide.trip.count24
  store i64 %indvars.iv.next23, i64* %indvars.iv22.reg2mem, !insn.addr !43
  br i1 %exitcond25, label %dec_label_pc_1348, label %dec_label_pc_12da, !insn.addr !43

dec_label_pc_1348:                                ; preds = %dec_label_pc_12da, %dec_label_pc_1340.preheader
  %72 = add nuw nsw i32 %storemerge513.reload, 1, !insn.addr !77
  %exitcond26 = icmp eq i32 %72, %arg3
  store i32 %72, i32* %storemerge513.reg2mem, !insn.addr !42
  store i32 %arg3, i32* %rax.0.in.reg2mem, !insn.addr !42
  br i1 %exitcond26, label %dec_label_pc_135a, label %dec_label_pc_1340.preheader, !insn.addr !42

dec_label_pc_1340.preheader:                      ; preds = %dec_label_pc_1348, %dec_label_pc_1340.preheader.lr.ph
  %storemerge513.reload = load i32, i32* %storemerge513.reg2mem
  store i64 0, i64* %indvars.iv22.reg2mem, !insn.addr !43
  br i1 %24, label %dec_label_pc_12da, label %dec_label_pc_1348, !insn.addr !43

dec_label_pc_135a:                                ; preds = %dec_label_pc_12b3, %dec_label_pc_1348, %dec_label_pc_11da, %dec_label_pc_12b7.preheader, %dec_label_pc_134c.preheader, %dec_label_pc_121a.preheader
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = zext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !78

; uselistorder directives
  uselistorder i32 %storemerge513.reload, { 1, 2, 0 }
  uselistorder i64 %indvars.iv22.reload, { 0, 2, 1 }
  uselistorder i32 %storemerge217.reload, { 1, 2, 0 }
  uselistorder i64 %indvars.iv27.reload, { 0, 2, 1 }
  uselistorder i1 %22, { 1, 0 }
  uselistorder i64 %10, { 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv27.reg2mem, { 1, 2, 0 }
  uselistorder i64* %indvars.iv22.reg2mem, { 1, 2, 0 }
  uselistorder i32* %rax.0.in.reg2mem, { 0, 2, 1, 5, 4, 3, 6 }
  uselistorder i64 %arg7, { 1, 2, 0 }
  uselistorder i64 %arg6, { 1, 2, 0 }
  uselistorder i32 %arg4, { 2, 5, 1, 6, 0, 3, 4 }
  uselistorder i32 %arg3, { 1, 5, 2, 0, 4, 3, 6 }
  uselistorder i32 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_135a, { 1, 0, 4, 3, 2, 5 }
  uselistorder label %dec_label_pc_1348, { 1, 0 }
  uselistorder label %dec_label_pc_12b3, { 1, 0 }
}

define i64 @mat_add(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i64 %arg5, i64 %arg6, i64 %arg7) local_unnamed_addr {
dec_label_pc_135d:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !79
  %storemerge5.reg2mem = alloca i32, !insn.addr !79
  %indvars.iv.reg2mem = alloca i64, !insn.addr !79
  %0 = icmp sgt i32 %arg3, 0, !insn.addr !80
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !80
  br i1 %0, label %dec_label_pc_13ff.preheader.lr.ph, label %dec_label_pc_1417, !insn.addr !80

dec_label_pc_13ff.preheader.lr.ph:                ; preds = %dec_label_pc_135d
  %1 = icmp sgt i32 %arg4, 0, !insn.addr !81
  %2 = trunc i64 %arg1 to i32
  %wide.trip.count = zext i32 %arg4 to i64
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_13ff.preheader

dec_label_pc_138e:                                ; preds = %dec_label_pc_13ff.preheader, %dec_label_pc_138e
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = trunc i64 %indvars.iv.reload to i32
  %4 = mul i32 %3, %2, !insn.addr !82
  %5 = add i32 %4, %storemerge5.reload, !insn.addr !83
  %6 = sext i32 %5 to i64, !insn.addr !84
  %7 = mul i64 %6, 4, !insn.addr !85
  %8 = add i64 %7, %arg5, !insn.addr !86
  %9 = inttoptr i64 %8 to i32*, !insn.addr !87
  %10 = load i32, i32* %9, align 4, !insn.addr !87
  %11 = call i128 @__asm_movss(i32 %10), !insn.addr !87
  %12 = mul i32 %3, %arg2, !insn.addr !88
  %13 = add i32 %12, %storemerge5.reload, !insn.addr !89
  %14 = sext i32 %13 to i64, !insn.addr !90
  %15 = mul i64 %14, 4, !insn.addr !91
  %16 = add i64 %15, %arg6, !insn.addr !92
  %17 = inttoptr i64 %16 to i32*, !insn.addr !93
  %18 = load i32, i32* %17, align 4, !insn.addr !93
  %19 = call i128 @__asm_movss(i32 %18), !insn.addr !93
  %20 = mul i32 %3, %arg3, !insn.addr !94
  %21 = add i32 %20, %storemerge5.reload, !insn.addr !95
  %22 = sext i32 %21 to i64, !insn.addr !96
  %23 = mul i64 %22, 4, !insn.addr !97
  %24 = add i64 %23, %arg7, !insn.addr !98
  %25 = call i128 @__asm_addss(i128 %19, i128 %11), !insn.addr !99
  %26 = call i64 @__asm_movss.1(i128 %25), !insn.addr !100
  %27 = trunc i64 %26 to i32, !insn.addr !100
  %28 = inttoptr i64 %24 to i32*, !insn.addr !100
  store i32 %27, i32* %28, align 4, !insn.addr !100
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !81
  br i1 %exitcond, label %dec_label_pc_1407, label %dec_label_pc_138e, !insn.addr !81

dec_label_pc_1407:                                ; preds = %dec_label_pc_138e, %dec_label_pc_13ff.preheader
  %29 = add nuw nsw i32 %storemerge5.reload, 1, !insn.addr !101
  %exitcond7 = icmp eq i32 %29, %arg3
  store i32 %29, i32* %storemerge5.reg2mem, !insn.addr !80
  br i1 %exitcond7, label %dec_label_pc_140b.dec_label_pc_1417_crit_edge, label %dec_label_pc_13ff.preheader, !insn.addr !80

dec_label_pc_13ff.preheader:                      ; preds = %dec_label_pc_1407, %dec_label_pc_13ff.preheader.lr.ph
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !81
  br i1 %1, label %dec_label_pc_138e, label %dec_label_pc_1407, !insn.addr !81

dec_label_pc_140b.dec_label_pc_1417_crit_edge:    ; preds = %dec_label_pc_1407
  %phitmp = zext i32 %arg3 to i64
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1417

dec_label_pc_1417:                                ; preds = %dec_label_pc_140b.dec_label_pc_1417_crit_edge, %dec_label_pc_135d
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !102

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 1, 2, 3, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 2, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 %arg3, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_1407, { 1, 0 }
}

define i64 @mat_transpose(i64 %arg1, i32 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_141b:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !103
  %storemerge5.reg2mem = alloca i32, !insn.addr !103
  %indvars.iv.reg2mem = alloca i64, !insn.addr !103
  %0 = trunc i64 %arg1 to i32, !insn.addr !104
  %1 = icmp sgt i32 %0, 0, !insn.addr !105
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !105
  br i1 %1, label %dec_label_pc_148d.preheader.lr.ph, label %dec_label_pc_14a1, !insn.addr !105

dec_label_pc_148d.preheader.lr.ph:                ; preds = %dec_label_pc_141b
  %2 = icmp sgt i32 %arg2, 0, !insn.addr !106
  %wide.trip.count = zext i32 %arg2 to i64
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_148d.preheader

dec_label_pc_1443:                                ; preds = %dec_label_pc_1443, %dec_label_pc_1443.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = trunc i64 %indvars.iv.reload to i32
  %4 = mul i32 %3, %0, !insn.addr !107
  %5 = add i32 %4, %storemerge5.reload, !insn.addr !108
  %6 = sext i32 %5 to i64, !insn.addr !109
  %7 = mul i64 %6, 4, !insn.addr !110
  %8 = add i64 %7, %arg3, !insn.addr !111
  %9 = add i32 %20, %3, !insn.addr !112
  %10 = sext i32 %9 to i64, !insn.addr !113
  %11 = mul i64 %10, 4, !insn.addr !114
  %12 = add i64 %11, %arg4, !insn.addr !115
  %13 = inttoptr i64 %8 to i32*, !insn.addr !116
  %14 = load i32, i32* %13, align 4, !insn.addr !116
  %15 = call i128 @__asm_movss(i32 %14), !insn.addr !116
  %16 = call i64 @__asm_movss.1(i128 %15), !insn.addr !117
  %17 = trunc i64 %16 to i32, !insn.addr !117
  %18 = inttoptr i64 %12 to i32*, !insn.addr !117
  store i32 %17, i32* %18, align 4, !insn.addr !117
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !106
  br i1 %exitcond, label %dec_label_pc_1495, label %dec_label_pc_1443, !insn.addr !106

dec_label_pc_1495:                                ; preds = %dec_label_pc_1443, %dec_label_pc_148d.preheader
  %19 = add nuw nsw i32 %storemerge5.reload, 1, !insn.addr !118
  %exitcond7 = icmp eq i32 %19, %0
  store i32 %19, i32* %storemerge5.reg2mem, !insn.addr !105
  br i1 %exitcond7, label %dec_label_pc_1499.dec_label_pc_14a1_crit_edge, label %dec_label_pc_148d.preheader, !insn.addr !105

dec_label_pc_148d.preheader:                      ; preds = %dec_label_pc_1495, %dec_label_pc_148d.preheader.lr.ph
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  br i1 %2, label %dec_label_pc_1443.lr.ph, label %dec_label_pc_1495, !insn.addr !106

dec_label_pc_1443.lr.ph:                          ; preds = %dec_label_pc_148d.preheader
  %20 = mul i32 %storemerge5.reload, %arg2, !insn.addr !119
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1443

dec_label_pc_1499.dec_label_pc_14a1_crit_edge:    ; preds = %dec_label_pc_1495
  %phitmp = and i64 %arg1, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_14a1

dec_label_pc_14a1:                                ; preds = %dec_label_pc_1499.dec_label_pc_14a1_crit_edge, %dec_label_pc_141b
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !120

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 1, 2, 0 }
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1495, { 1, 0 }
  uselistorder label %dec_label_pc_1443, { 1, 0 }
}

define i64 @mat_inverse(i64 %arg1, i32 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_14a5:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !121
  %storemerge5.reg2mem = alloca i32, !insn.addr !121
  %indvars.iv.reg2mem = alloca i64, !insn.addr !121
  %0 = trunc i64 %arg1 to i32, !insn.addr !122
  %1 = icmp sgt i32 %0, 0, !insn.addr !123
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !123
  br i1 %1, label %dec_label_pc_1517.preheader.lr.ph, label %dec_label_pc_152b, !insn.addr !123

dec_label_pc_1517.preheader.lr.ph:                ; preds = %dec_label_pc_14a5
  %2 = icmp sgt i32 %arg2, 0, !insn.addr !124
  %wide.trip.count = zext i32 %arg2 to i64
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_1517.preheader

dec_label_pc_14cd:                                ; preds = %dec_label_pc_14cd, %dec_label_pc_14cd.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = trunc i64 %indvars.iv.reload to i32
  %4 = mul i32 %3, %0, !insn.addr !125
  %5 = add i32 %4, %storemerge5.reload, !insn.addr !126
  %6 = sext i32 %5 to i64, !insn.addr !127
  %7 = mul i64 %6, 4, !insn.addr !128
  %8 = add i64 %7, %arg3, !insn.addr !129
  %9 = add i32 %20, %3, !insn.addr !130
  %10 = sext i32 %9 to i64, !insn.addr !131
  %11 = mul i64 %10, 4, !insn.addr !132
  %12 = add i64 %11, %arg4, !insn.addr !133
  %13 = inttoptr i64 %8 to i32*, !insn.addr !134
  %14 = load i32, i32* %13, align 4, !insn.addr !134
  %15 = call i128 @__asm_movss(i32 %14), !insn.addr !134
  %16 = call i64 @__asm_movss.1(i128 %15), !insn.addr !135
  %17 = trunc i64 %16 to i32, !insn.addr !135
  %18 = inttoptr i64 %12 to i32*, !insn.addr !135
  store i32 %17, i32* %18, align 4, !insn.addr !135
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !124
  br i1 %exitcond, label %dec_label_pc_151f, label %dec_label_pc_14cd, !insn.addr !124

dec_label_pc_151f:                                ; preds = %dec_label_pc_14cd, %dec_label_pc_1517.preheader
  %19 = add nuw nsw i32 %storemerge5.reload, 1, !insn.addr !136
  %exitcond7 = icmp eq i32 %19, %0
  store i32 %19, i32* %storemerge5.reg2mem, !insn.addr !123
  br i1 %exitcond7, label %dec_label_pc_1523.dec_label_pc_152b_crit_edge, label %dec_label_pc_1517.preheader, !insn.addr !123

dec_label_pc_1517.preheader:                      ; preds = %dec_label_pc_151f, %dec_label_pc_1517.preheader.lr.ph
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  br i1 %2, label %dec_label_pc_14cd.lr.ph, label %dec_label_pc_151f, !insn.addr !124

dec_label_pc_14cd.lr.ph:                          ; preds = %dec_label_pc_1517.preheader
  %20 = mul i32 %storemerge5.reload, %arg2, !insn.addr !137
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14cd

dec_label_pc_1523.dec_label_pc_152b_crit_edge:    ; preds = %dec_label_pc_151f
  %phitmp = and i64 %arg1, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_152b

dec_label_pc_152b:                                ; preds = %dec_label_pc_1523.dec_label_pc_152b_crit_edge, %dec_label_pc_14a5
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !138

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 1, 2, 0 }
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_151f, { 1, 0 }
  uselistorder label %dec_label_pc_14cd, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_152f:
  %0 = alloca i32
  %xmm2.16.reg2mem = alloca i128, !insn.addr !139
  %storemerge7.reg2mem = alloca i32, !insn.addr !139
  %xmm2.0.lcssa.reg2mem = alloca i128, !insn.addr !139
  %xmm2.04.reg2mem = alloca i128, !insn.addr !139
  %indvars.iv.reg2mem = alloca i64, !insn.addr !139
  %.pre-phi.reg2mem = alloca i64, !insn.addr !139
  %xmm0.112.reg2mem = alloca i128, !insn.addr !139
  %indvars.iv21.reg2mem = alloca i64, !insn.addr !139
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !139
  %xmm0.09.reg2mem = alloca i128, !insn.addr !139
  %indvars.iv17.reg2mem = alloca i64, !insn.addr !139
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %4 = load i32, i32* %0
  %5 = mul i32 %3, 4, !insn.addr !140
  %6 = mul i32 %5, %4, !insn.addr !141
  %7 = call i64* @malloc(i32 %6), !insn.addr !142
  %8 = ptrtoint i64* %7 to i64, !insn.addr !142
  %9 = call i64* @malloc(i32 %6), !insn.addr !143
  %10 = ptrtoint i64* %9 to i64, !insn.addr !143
  %11 = call i64* @malloc(i32 %6), !insn.addr !144
  %12 = icmp sgt i32 %4, 0
  br i1 %12, label %dec_label_pc_1626.preheader.lr.ph, label %dec_label_pc_152f.dec_label_pc_1642_crit_edge, !insn.addr !145

dec_label_pc_152f.dec_label_pc_1642_crit_edge:    ; preds = %dec_label_pc_152f
  %.pre = zext i32 %4 to i64, !insn.addr !146
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1642

dec_label_pc_1626.preheader.lr.ph:                ; preds = %dec_label_pc_152f
  %13 = icmp sgt i32 %3, 0, !insn.addr !147
  %wide.trip.count19 = zext i32 %3 to i64
  %wide.trip.count23 = zext i32 %4 to i64
  store i64 0, i64* %indvars.iv21.reg2mem
  br label %dec_label_pc_1626.preheader

dec_label_pc_159e:                                ; preds = %dec_label_pc_159e.preheader, %dec_label_pc_159e
  %xmm0.09.reload = load i128, i128* %xmm0.09.reg2mem
  %indvars.iv17.reload = load i64, i64* %indvars.iv17.reg2mem
  %14 = add nuw nsw i64 %indvars.iv17.reload, %indvars.iv21.reload
  %15 = call i128 @__asm_pxor(i128 %xmm0.09.reload, i128 %xmm0.09.reload), !insn.addr !148
  %16 = trunc i64 %14 to i32
  %17 = call i128 @__asm_cvtsi2sd(i32 %16), !insn.addr !149
  %18 = call i128 @__asm_movsd(i64 4621819117588971520), !insn.addr !150
  %19 = call i128 @__asm_divsd(i128 %17, i128 %18), !insn.addr !151
  %20 = trunc i64 %indvars.iv17.reload to i32
  %21 = mul i32 %4, %20, !insn.addr !152
  %22 = add i32 %21, %41, !insn.addr !153
  %23 = sext i32 %22 to i64, !insn.addr !154
  %24 = mul i64 %23, 4, !insn.addr !155
  %25 = add i64 %24, %8, !insn.addr !156
  %26 = call i128 @__asm_cvtsd2ss(i128 %19), !insn.addr !157
  %27 = call i64 @__asm_movss.1(i128 %26), !insn.addr !158
  %28 = trunc i64 %27 to i32, !insn.addr !158
  %29 = inttoptr i64 %25 to i32*, !insn.addr !158
  store i32 %28, i32* %29, align 4, !insn.addr !158
  %30 = sub nsw i64 %indvars.iv21.reload, %indvars.iv17.reload
  %31 = call i128 @__asm_pxor(i128 %26, i128 %26), !insn.addr !159
  %32 = trunc i64 %30 to i32
  %33 = call i128 @__asm_cvtsi2sd(i32 %32), !insn.addr !160
  %34 = call i128 @__asm_movsd(i64 4621819117588971520), !insn.addr !161
  %35 = call i128 @__asm_divsd(i128 %33, i128 %34), !insn.addr !162
  %36 = add i64 %24, %10, !insn.addr !163
  %37 = call i128 @__asm_cvtsd2ss(i128 %35), !insn.addr !164
  %38 = call i64 @__asm_movss.1(i128 %37), !insn.addr !165
  %39 = trunc i64 %38 to i32, !insn.addr !165
  %40 = inttoptr i64 %36 to i32*, !insn.addr !165
  store i32 %39, i32* %40, align 4, !insn.addr !165
  %indvars.iv.next18 = add nuw nsw i64 %indvars.iv17.reload, 1
  %exitcond20 = icmp eq i64 %indvars.iv.next18, %wide.trip.count19
  store i64 %indvars.iv.next18, i64* %indvars.iv17.reg2mem, !insn.addr !147
  store i128 %37, i128* %xmm0.09.reg2mem, !insn.addr !147
  store i128 %37, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !147
  br i1 %exitcond20, label %dec_label_pc_1632, label %dec_label_pc_159e, !insn.addr !147

dec_label_pc_1632:                                ; preds = %dec_label_pc_159e, %dec_label_pc_1626.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %indvars.iv.next22 = add nuw nsw i64 %indvars.iv21.reload, 1
  %exitcond24 = icmp eq i64 %indvars.iv.next22, %wide.trip.count23
  store i64 %indvars.iv.next22, i64* %indvars.iv21.reg2mem, !insn.addr !145
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.112.reg2mem, !insn.addr !145
  store i64 %wide.trip.count23, i64* %.pre-phi.reg2mem, !insn.addr !145
  br i1 %exitcond24, label %dec_label_pc_1642, label %dec_label_pc_1626.preheader, !insn.addr !145

dec_label_pc_1626.preheader:                      ; preds = %dec_label_pc_1632, %dec_label_pc_1626.preheader.lr.ph
  %xmm0.112.reload = load i128, i128* %xmm0.112.reg2mem
  %indvars.iv21.reload = load i64, i64* %indvars.iv21.reg2mem
  store i128 %xmm0.112.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !147
  br i1 %13, label %dec_label_pc_159e.preheader, label %dec_label_pc_1632, !insn.addr !147

dec_label_pc_159e.preheader:                      ; preds = %dec_label_pc_1626.preheader
  %41 = trunc i64 %indvars.iv21.reload to i32
  store i64 0, i64* %indvars.iv17.reg2mem
  store i128 %xmm0.112.reload, i128* %xmm0.09.reg2mem
  br label %dec_label_pc_159e

dec_label_pc_1642:                                ; preds = %dec_label_pc_1632, %dec_label_pc_152f.dec_label_pc_1642_crit_edge
  %42 = ptrtoint i64* %11 to i64, !insn.addr !144
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %43 = call i64 @mat_mult(i64 %.pre-phi.reload, i32 %3, i32 %1, i32 %2, i64 %8, i64 %10, i64 %42), !insn.addr !166
  %44 = call i64 @mat_add(i64 %.pre-phi.reload, i32 %3, i32 %1, i32 %2, i64 %8, i64 %10, i64 %42), !insn.addr !167
  %45 = call i64 @mat_transpose(i64 %.pre-phi.reload, i32 %3, i64 %8, i64 %10), !insn.addr !168
  %46 = call i64 @mat_inverse(i64 %.pre-phi.reload, i32 %3, i64 %8, i64 %10), !insn.addr !169
  br i1 %12, label %dec_label_pc_1723.preheader.lr.ph, label %dec_label_pc_1741, !insn.addr !170

dec_label_pc_1723.preheader.lr.ph:                ; preds = %dec_label_pc_1642
  %47 = icmp sgt i32 %3, 0, !insn.addr !171
  %wide.trip.count = zext i32 %3 to i64
  store i32 0, i32* %storemerge7.reg2mem
  br label %dec_label_pc_1723.preheader

dec_label_pc_16d6:                                ; preds = %dec_label_pc_1723.preheader, %dec_label_pc_16d6
  %xmm2.04.reload = load i128, i128* %xmm2.04.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %48 = trunc i64 %indvars.iv.reload to i32
  %49 = mul i32 %1, %48, !insn.addr !172
  %50 = add i32 %49, %storemerge7.reload, !insn.addr !173
  %51 = sext i32 %50 to i64, !insn.addr !174
  %52 = mul i64 %51, 4, !insn.addr !175
  %53 = add i64 %52, %42, !insn.addr !176
  %54 = inttoptr i64 %53 to i32*, !insn.addr !177
  %55 = load i32, i32* %54, align 4, !insn.addr !177
  %56 = call i128 @__asm_movss(i32 %55), !insn.addr !177
  %57 = call i128 @__asm_pxor(i128 %xmm2.04.reload, i128 %xmm2.04.reload), !insn.addr !178
  %58 = call i128 @__asm_cvtss2sd(i128 %56), !insn.addr !179
  %59 = call i64 @__asm_movq(i128 %58), !insn.addr !180
  %60 = call i128 @__asm_movq.2(i64 %59), !insn.addr !181
  %61 = trunc i128 %60 to i64, !insn.addr !182
  %62 = bitcast i64 %61 to double, !insn.addr !182
  %63 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2008, i64 0, i64 0), double %62), !insn.addr !182
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !171
  store i128 %58, i128* %xmm2.04.reg2mem, !insn.addr !171
  store i128 %58, i128* %xmm2.0.lcssa.reg2mem, !insn.addr !171
  br i1 %exitcond, label %dec_label_pc_172b, label %dec_label_pc_16d6, !insn.addr !171

dec_label_pc_172b:                                ; preds = %dec_label_pc_16d6, %dec_label_pc_1723.preheader
  %xmm2.0.lcssa.reload = load i128, i128* %xmm2.0.lcssa.reg2mem
  %64 = call i32 @putchar(i32 10), !insn.addr !183
  %65 = add nuw nsw i32 %storemerge7.reload, 1, !insn.addr !184
  %exitcond16 = icmp eq i32 %65, %4
  store i32 %65, i32* %storemerge7.reg2mem, !insn.addr !170
  store i128 %xmm2.0.lcssa.reload, i128* %xmm2.16.reg2mem, !insn.addr !170
  br i1 %exitcond16, label %dec_label_pc_1741, label %dec_label_pc_1723.preheader, !insn.addr !170

dec_label_pc_1723.preheader:                      ; preds = %dec_label_pc_172b, %dec_label_pc_1723.preheader.lr.ph
  %xmm2.16.reload = load i128, i128* %xmm2.16.reg2mem
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !171
  store i128 %xmm2.16.reload, i128* %xmm2.04.reg2mem, !insn.addr !171
  store i128 %xmm2.16.reload, i128* %xmm2.0.lcssa.reg2mem, !insn.addr !171
  br i1 %47, label %dec_label_pc_16d6, label %dec_label_pc_172b, !insn.addr !171

dec_label_pc_1741:                                ; preds = %dec_label_pc_172b, %dec_label_pc_1642
  call void @free(i64* %7), !insn.addr !185
  call void @free(i64* %9), !insn.addr !186
  call void @free(i64* %11), !insn.addr !187
  ret i64 0, !insn.addr !188

; uselistorder directives
  uselistorder i32 %storemerge7.reload, { 1, 0 }
  uselistorder i128 %xmm2.16.reload, { 1, 0 }
  uselistorder i128 %xmm2.04.reload, { 1, 0 }
  uselistorder i64 %.pre-phi.reload, { 1, 0, 2, 3 }
  uselistorder i64 %indvars.iv21.reload, { 1, 3, 2, 0 }
  uselistorder i128 %26, { 2, 1, 0 }
  uselistorder i64 %24, { 1, 0 }
  uselistorder i64 %indvars.iv17.reload, { 0, 2, 1, 3 }
  uselistorder i128 %xmm0.09.reload, { 1, 0 }
  uselistorder i64 %10, { 2, 1, 3, 4, 0 }
  uselistorder i64 %8, { 2, 1, 3, 4, 0 }
  uselistorder i32 %6, { 2, 1, 0 }
  uselistorder i32 %4, { 2, 5, 3, 4, 1, 0 }
  uselistorder i32 %3, { 6, 4, 0, 1, 2, 3, 7, 5, 8 }
  uselistorder i32 %1, { 2, 0, 1 }
  uselistorder i64* %indvars.iv17.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm0.09.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm2.04.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm2.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i32* %0, { 3, 2, 1, 0 }
  uselistorder void (i64*)* @free, { 0, 2, 1, 3 }
  uselistorder i64 1, { 2, 0, 1, 3, 4, 5, 7, 6, 8 }
  uselistorder i64 0, { 13, 0, 15, 16, 2, 1, 4, 3, 6, 5, 8, 7, 9, 10, 11, 18, 14, 12, 19, 17 }
  uselistorder i32 0, { 0, 10, 9, 11, 1, 12, 13, 2, 14, 15, 3, 16, 17, 7, 19, 5, 8, 21, 4, 20, 6, 18 }
  uselistorder label %dec_label_pc_172b, { 1, 0 }
  uselistorder label %dec_label_pc_1632, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_176c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !189

; uselistorder directives
  uselistorder i32 1, { 2, 36, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 37, 17, 16, 15, 38, 20, 19, 18, 39, 23, 22, 21, 40, 41, 32, 33, 34, 30, 29, 28, 27, 26, 25, 24, 1, 0, 35, 31 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movss(i32) local_unnamed_addr

declare i128 @__asm_mulss(i128, i128) local_unnamed_addr

declare i64 @__asm_movss.1(i128) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsd2ss(i128) local_unnamed_addr

declare i128 @__asm_cvtss2sd(i128) local_unnamed_addr

declare i64 @__asm_movq(i128) local_unnamed_addr

declare i128 @__asm_movq.2(i64) local_unnamed_addr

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
!26 = !{i64 4521}
!27 = !{i64 4549}
!28 = !{i64 4555}
!29 = !{i64 4553}
!30 = !{i64 4640}
!31 = !{i64 4574}
!32 = !{i64 4583}
!33 = !{i64 4595}
!34 = !{i64 4598}
!35 = !{i64 4619}
!36 = !{i64 4622}
!37 = !{i64 4626}
!38 = !{i64 4650}
!39 = !{i64 4653}
!40 = !{i64 4797}
!41 = !{i64 4785}
!42 = !{i64 4946}
!43 = !{i64 4934}
!44 = !{i64 4680}
!45 = !{i64 4689}
!46 = !{i64 4691}
!47 = !{i64 4693}
!48 = !{i64 4705}
!49 = !{i64 4708}
!50 = !{i64 4717}
!51 = !{i64 4729}
!52 = !{i64 4732}
!53 = !{i64 4739}
!54 = !{i64 4748}
!55 = !{i64 4750}
!56 = !{i64 4752}
!57 = !{i64 4764}
!58 = !{i64 4767}
!59 = !{i64 4771}
!60 = !{i64 4787}
!61 = !{i64 4829}
!62 = !{i64 4838}
!63 = !{i64 4840}
!64 = !{i64 4842}
!65 = !{i64 4854}
!66 = !{i64 4857}
!67 = !{i64 4866}
!68 = !{i64 4878}
!69 = !{i64 4881}
!70 = !{i64 4888}
!71 = !{i64 4897}
!72 = !{i64 4899}
!73 = !{i64 4901}
!74 = !{i64 4913}
!75 = !{i64 4916}
!76 = !{i64 4920}
!77 = !{i64 4936}
!78 = !{i64 4956}
!79 = !{i64 4957}
!80 = !{i64 5137}
!81 = !{i64 5125}
!82 = !{i64 5009}
!83 = !{i64 5018}
!84 = !{i64 5020}
!85 = !{i64 5022}
!86 = !{i64 5034}
!87 = !{i64 5037}
!88 = !{i64 5044}
!89 = !{i64 5053}
!90 = !{i64 5055}
!91 = !{i64 5057}
!92 = !{i64 5069}
!93 = !{i64 5072}
!94 = !{i64 5079}
!95 = !{i64 5088}
!96 = !{i64 5090}
!97 = !{i64 5092}
!98 = !{i64 5104}
!99 = !{i64 5107}
!100 = !{i64 5111}
!101 = !{i64 5127}
!102 = !{i64 5146}
!103 = !{i64 5147}
!104 = !{i64 5276}
!105 = !{i64 5279}
!106 = !{i64 5267}
!107 = !{i64 5190}
!108 = !{i64 5199}
!109 = !{i64 5201}
!110 = !{i64 5203}
!111 = !{i64 5215}
!112 = !{i64 5230}
!113 = !{i64 5232}
!114 = !{i64 5234}
!115 = !{i64 5246}
!116 = !{i64 5249}
!117 = !{i64 5253}
!118 = !{i64 5269}
!119 = !{i64 5221}
!120 = !{i64 5284}
!121 = !{i64 5285}
!122 = !{i64 5414}
!123 = !{i64 5417}
!124 = !{i64 5405}
!125 = !{i64 5328}
!126 = !{i64 5337}
!127 = !{i64 5339}
!128 = !{i64 5341}
!129 = !{i64 5353}
!130 = !{i64 5368}
!131 = !{i64 5370}
!132 = !{i64 5372}
!133 = !{i64 5384}
!134 = !{i64 5387}
!135 = !{i64 5391}
!136 = !{i64 5407}
!137 = !{i64 5359}
!138 = !{i64 5422}
!139 = !{i64 5423}
!140 = !{i64 5438}
!141 = !{i64 5444}
!142 = !{i64 5451}
!143 = !{i64 5476}
!144 = !{i64 5501}
!145 = !{i64 5692}
!146 = !{i64 5731}
!147 = !{i64 5676}
!148 = !{i64 5542}
!149 = !{i64 5546}
!150 = !{i64 5550}
!151 = !{i64 5558}
!152 = !{i64 5565}
!153 = !{i64 5574}
!154 = !{i64 5576}
!155 = !{i64 5578}
!156 = !{i64 5590}
!157 = !{i64 5593}
!158 = !{i64 5597}
!159 = !{i64 5607}
!160 = !{i64 5611}
!161 = !{i64 5615}
!162 = !{i64 5623}
!163 = !{i64 5655}
!164 = !{i64 5658}
!165 = !{i64 5662}
!166 = !{i64 5733}
!167 = !{i64 5777}
!168 = !{i64 5802}
!169 = !{i64 5823}
!170 = !{i64 5951}
!171 = !{i64 5929}
!172 = !{i64 5849}
!173 = !{i64 5858}
!174 = !{i64 5860}
!175 = !{i64 5862}
!176 = !{i64 5874}
!177 = !{i64 5877}
!178 = !{i64 5881}
!179 = !{i64 5885}
!180 = !{i64 5889}
!181 = !{i64 5894}
!182 = !{i64 5914}
!183 = !{i64 5936}
!184 = !{i64 5941}
!185 = !{i64 5960}
!186 = !{i64 5972}
!187 = !{i64 5984}
!188 = !{i64 5995}
!189 = !{i64 6008}
