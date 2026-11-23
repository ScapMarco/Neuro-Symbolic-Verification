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
  %3 = call i32 @__libc_start_main(i64 5508, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @generatePixel(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = trunc i64 %arg6 to i32, !insn.addr !26
  %sext = mul i64 %arg2, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !27
  %sext1 = mul i64 %arg4, 4294967296
  %2 = ashr exact i64 %sext1, 32, !insn.addr !28
  %3 = inttoptr i64 %arg1 to i64*, !insn.addr !29
  store i64 %1, i64* %3, align 8, !insn.addr !29
  %4 = add i64 %arg1, 8, !insn.addr !30
  %5 = inttoptr i64 %4 to i64*, !insn.addr !30
  store i64 %2, i64* %5, align 8, !insn.addr !30
  %6 = add i64 %arg1, 16, !insn.addr !31
  %7 = inttoptr i64 %6 to i32*, !insn.addr !31
  store i32 %0, i32* %7, align 4, !insn.addr !31
  ret i64 %arg1, !insn.addr !32

; uselistorder directives
  uselistorder i64 %arg1, { 0, 3, 2, 1 }
}

define i64 @drawQRCode(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1203:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv22.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv18.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv26.reg2mem = alloca i64, !insn.addr !33
  %0 = trunc i64 %arg2 to i32, !insn.addr !34
  %1 = icmp sgt i32 %0, 0
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !35
  br i1 %1, label %dec_label_pc_122a.lr.ph.preheader, label %dec_label_pc_1580, !insn.addr !35

dec_label_pc_122a.lr.ph.preheader:                ; preds = %dec_label_pc_1203
  %wide.trip.count28 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv30.reg2mem
  br label %dec_label_pc_122a.lr.ph

dec_label_pc_122a:                                ; preds = %dec_label_pc_122a, %dec_label_pc_122a.lr.ph
  %indvars.iv26.reload = load i64, i64* %indvars.iv26.reg2mem
  %2 = mul i64 %indvars.iv26.reload, 8, !insn.addr !36
  %3 = add i64 %2, %arg1, !insn.addr !37
  %4 = inttoptr i64 %3 to i64*, !insn.addr !38
  %5 = load i64, i64* %4, align 8, !insn.addr !38
  %6 = add i64 %15, %5, !insn.addr !39
  %7 = inttoptr i64 %6 to i32*, !insn.addr !39
  store i32 255, i32* %7, align 4, !insn.addr !39
  %8 = load i64, i64* %4, align 8, !insn.addr !40
  %9 = add i64 %16, %8, !insn.addr !41
  %10 = inttoptr i64 %9 to i32*, !insn.addr !41
  store i32 255, i32* %10, align 4, !insn.addr !41
  %11 = load i64, i64* %4, align 8, !insn.addr !42
  %12 = add i64 %17, %11, !insn.addr !43
  %13 = inttoptr i64 %12 to i32*, !insn.addr !43
  store i32 255, i32* %13, align 4, !insn.addr !43
  %indvars.iv.next27 = add nuw nsw i64 %indvars.iv26.reload, 1
  %exitcond29 = icmp eq i64 %indvars.iv.next27, %wide.trip.count28
  store i64 %indvars.iv.next27, i64* %indvars.iv26.reg2mem, !insn.addr !44
  br i1 %exitcond29, label %dec_label_pc_12d9, label %dec_label_pc_122a, !insn.addr !44

dec_label_pc_12d9:                                ; preds = %dec_label_pc_122a
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %exitcond33 = icmp eq i64 %indvars.iv.next31, %wide.trip.count28
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !35
  store i64 0, i64* %indvars.iv22.reg2mem, !insn.addr !35
  br i1 %exitcond33, label %dec_label_pc_1301.lr.ph, label %dec_label_pc_122a.lr.ph, !insn.addr !35

dec_label_pc_122a.lr.ph:                          ; preds = %dec_label_pc_122a.lr.ph.preheader, %dec_label_pc_12d9
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  %14 = mul nuw nsw i64 %indvars.iv30.reload, 20, !insn.addr !45
  %15 = add nuw nsw i64 %14, 16, !insn.addr !46
  %16 = add nuw nsw i64 %14, 12, !insn.addr !47
  %17 = add nuw nsw i64 %14, 8, !insn.addr !48
  store i64 0, i64* %indvars.iv26.reg2mem
  br label %dec_label_pc_122a

dec_label_pc_1301:                                ; preds = %dec_label_pc_1301, %dec_label_pc_1301.lr.ph
  %indvars.iv18.reload = load i64, i64* %indvars.iv18.reg2mem
  %18 = mul i64 %indvars.iv18.reload, 8, !insn.addr !49
  %19 = add i64 %18, %arg1, !insn.addr !50
  %20 = inttoptr i64 %19 to i64*, !insn.addr !51
  %21 = load i64, i64* %20, align 8, !insn.addr !51
  %22 = add i64 %31, %21, !insn.addr !52
  %23 = inttoptr i64 %22 to i32*, !insn.addr !52
  store i32 0, i32* %23, align 4, !insn.addr !52
  %24 = load i64, i64* %20, align 8, !insn.addr !53
  %25 = add i64 %32, %24, !insn.addr !54
  %26 = inttoptr i64 %25 to i32*, !insn.addr !54
  store i32 0, i32* %26, align 4, !insn.addr !54
  %27 = load i64, i64* %20, align 8, !insn.addr !55
  %28 = add i64 %33, %27, !insn.addr !56
  %29 = inttoptr i64 %28 to i32*, !insn.addr !56
  store i32 0, i32* %29, align 4, !insn.addr !56
  %indvars.iv.next19 = add nuw nsw i64 %indvars.iv18.reload, 1
  %exitcond21 = icmp eq i64 %indvars.iv.next19, %wide.trip.count28
  store i64 %indvars.iv.next19, i64* %indvars.iv18.reg2mem, !insn.addr !57
  br i1 %exitcond21, label %dec_label_pc_13b0, label %dec_label_pc_1301, !insn.addr !57

dec_label_pc_13b0:                                ; preds = %dec_label_pc_1301
  %indvars.iv.next23 = add nuw nsw i64 %indvars.iv22.reload, 1
  %exitcond25 = icmp eq i64 %indvars.iv.next23, %wide.trip.count28
  store i64 %indvars.iv.next23, i64* %indvars.iv22.reg2mem, !insn.addr !58
  store i64 0, i64* %indvars.iv14.reg2mem, !insn.addr !58
  br i1 %exitcond25, label %dec_label_pc_13d8.lr.ph, label %dec_label_pc_1301.lr.ph, !insn.addr !58

dec_label_pc_1301.lr.ph:                          ; preds = %dec_label_pc_12d9, %dec_label_pc_13b0
  %indvars.iv22.reload = load i64, i64* %indvars.iv22.reg2mem
  %30 = mul nuw nsw i64 %indvars.iv22.reload, 20, !insn.addr !59
  %31 = add nuw nsw i64 %30, 16, !insn.addr !60
  %32 = add nuw nsw i64 %30, 12, !insn.addr !61
  %33 = add nuw nsw i64 %30, 8, !insn.addr !62
  store i64 0, i64* %indvars.iv18.reg2mem
  br label %dec_label_pc_1301

dec_label_pc_13d8:                                ; preds = %dec_label_pc_1560, %dec_label_pc_13d8.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %34 = mul i64 %indvars.iv.reload, 8, !insn.addr !63
  %35 = add i64 %34, %arg1, !insn.addr !64
  %36 = inttoptr i64 %35 to i64*, !insn.addr !65
  %37 = load i64, i64* %36, align 8, !insn.addr !65
  %38 = add i64 %37, %61, !insn.addr !66
  %39 = add i64 %38, 8, !insn.addr !67
  %40 = inttoptr i64 %39 to i32*, !insn.addr !67
  %41 = load i32, i32* %40, align 4, !insn.addr !67
  %42 = icmp eq i32 %41, 0, !insn.addr !68
  br i1 %42, label %dec_label_pc_14c0, label %dec_label_pc_1411, !insn.addr !69

dec_label_pc_1411:                                ; preds = %dec_label_pc_13d8
  %43 = icmp eq i32 %41, 255, !insn.addr !70
  %44 = icmp eq i1 %43, false, !insn.addr !71
  br i1 %44, label %dec_label_pc_1560, label %dec_label_pc_141c, !insn.addr !71

dec_label_pc_141c:                                ; preds = %dec_label_pc_1411
  %45 = add i64 %38, 16, !insn.addr !72
  %46 = inttoptr i64 %45 to i32*, !insn.addr !72
  store i32 0, i32* %46, align 4, !insn.addr !72
  %47 = load i64, i64* %36, align 8, !insn.addr !73
  %48 = add i64 %47, %62, !insn.addr !74
  %49 = inttoptr i64 %48 to i32*, !insn.addr !74
  store i32 0, i32* %49, align 4, !insn.addr !74
  %50 = load i64, i64* %36, align 8, !insn.addr !75
  %51 = add i64 %50, %63, !insn.addr !76
  %52 = inttoptr i64 %51 to i32*, !insn.addr !76
  store i32 0, i32* %52, align 4, !insn.addr !76
  br label %dec_label_pc_1560, !insn.addr !77

dec_label_pc_14c0:                                ; preds = %dec_label_pc_13d8
  %53 = add i64 %38, 16, !insn.addr !78
  %54 = inttoptr i64 %53 to i32*, !insn.addr !78
  store i32 255, i32* %54, align 4, !insn.addr !78
  %55 = load i64, i64* %36, align 8, !insn.addr !79
  %56 = add i64 %55, %62, !insn.addr !80
  %57 = inttoptr i64 %56 to i32*, !insn.addr !80
  store i32 255, i32* %57, align 4, !insn.addr !80
  %58 = load i64, i64* %36, align 8, !insn.addr !81
  %59 = add i64 %58, %63, !insn.addr !82
  %60 = inttoptr i64 %59 to i32*, !insn.addr !82
  store i32 255, i32* %60, align 4, !insn.addr !82
  br label %dec_label_pc_1560, !insn.addr !83

dec_label_pc_1560:                                ; preds = %dec_label_pc_14c0, %dec_label_pc_141c, %dec_label_pc_1411
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count28
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !84
  br i1 %exitcond, label %dec_label_pc_1570, label %dec_label_pc_13d8, !insn.addr !84

dec_label_pc_1570:                                ; preds = %dec_label_pc_1560
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %exitcond17 = icmp eq i64 %indvars.iv.next15, %wide.trip.count28
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !85
  store i64 %wide.trip.count28, i64* %storemerge.lcssa.reg2mem, !insn.addr !85
  br i1 %exitcond17, label %dec_label_pc_1580, label %dec_label_pc_13d8.lr.ph, !insn.addr !85

dec_label_pc_13d8.lr.ph:                          ; preds = %dec_label_pc_13b0, %dec_label_pc_1570
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  %61 = mul nuw nsw i64 %indvars.iv14.reload, 20, !insn.addr !86
  %62 = add nuw nsw i64 %61, 12
  %63 = add nuw nsw i64 %61, 8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13d8

dec_label_pc_1580:                                ; preds = %dec_label_pc_1570, %dec_label_pc_1203
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !87

; uselistorder directives
  uselistorder i64 %63, { 1, 0 }
  uselistorder i64 %62, { 1, 0 }
  uselistorder i64 %61, { 1, 2, 0 }
  uselistorder i64 %indvars.iv14.reload, { 1, 0 }
  uselistorder i64 %38, { 1, 0, 2 }
  uselistorder i64* %36, { 2, 3, 0, 1, 4 }
  uselistorder i64 %indvars.iv22.reload, { 1, 0 }
  uselistorder i64 %indvars.iv30.reload, { 1, 0 }
  uselistorder i64 %wide.trip.count28, { 0, 3, 4, 1, 2, 5, 6 }
  uselistorder i64* %indvars.iv26.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv30.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv18.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv22.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv14.reg2mem, { 0, 2, 1 }
  uselistorder i64 12, { 2, 1, 0 }
  uselistorder i64 16, { 2, 3, 1, 0, 4 }
  uselistorder i32 255, { 0, 1, 5, 4, 2, 3, 6 }
  uselistorder i32 0, { 1, 2, 5, 6, 3, 4, 7, 0 }
  uselistorder label %dec_label_pc_13d8.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_13d8, { 1, 0 }
  uselistorder label %dec_label_pc_1301.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_1301, { 1, 0 }
  uselistorder label %dec_label_pc_122a.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_122a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1584:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !88
  %indvars.iv11.reg2mem = alloca i64, !insn.addr !88
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !88
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !88
  %0 = call i64* @malloc(i32 2048), !insn.addr !89
  %1 = ptrtoint i64* %0 to i64, !insn.addr !89
  store i64 0, i64* %indvars.iv14.reg2mem
  br label %dec_label_pc_15a8

dec_label_pc_15a8:                                ; preds = %dec_label_pc_15a8, %dec_label_pc_1584
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  %2 = mul i64 %indvars.iv14.reload, 8, !insn.addr !90
  %3 = add i64 %2, %1, !insn.addr !91
  %4 = call i64* @malloc(i32 5120), !insn.addr !92
  %5 = ptrtoint i64* %4 to i64, !insn.addr !92
  %6 = inttoptr i64 %3 to i64*, !insn.addr !93
  store i64 %5, i64* %6, align 8, !insn.addr !93
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %exitcond16 = icmp eq i64 %indvars.iv.next15, 256
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !94
  br i1 %exitcond16, label %dec_label_pc_15d7, label %dec_label_pc_15a8, !insn.addr !94

dec_label_pc_15d7:                                ; preds = %dec_label_pc_15a8
  %7 = call i64 @drawQRCode(i64 %1, i64 256), !insn.addr !95
  store i64 0, i64* %indvars.iv11.reg2mem
  br label %dec_label_pc_1645.preheader

dec_label_pc_15fa:                                ; preds = %dec_label_pc_15fa, %dec_label_pc_1645.preheader
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  %8 = mul i64 %indvars.iv8.reload, 8, !insn.addr !96
  %9 = add i64 %8, %1, !insn.addr !97
  %10 = inttoptr i64 %9 to i64*, !insn.addr !98
  %11 = load i64, i64* %10, align 8, !insn.addr !98
  %12 = add i64 %19, %11, !insn.addr !99
  %13 = inttoptr i64 %12 to i32*, !insn.addr !99
  %14 = load i32, i32* %13, align 4, !insn.addr !99
  %15 = zext i32 %14 to i64, !insn.addr !100
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %15), !insn.addr !101
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %exitcond10 = icmp eq i64 %indvars.iv.next9, 256
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !102
  br i1 %exitcond10, label %dec_label_pc_164e, label %dec_label_pc_15fa, !insn.addr !102

dec_label_pc_164e:                                ; preds = %dec_label_pc_15fa
  %17 = call i32 @putchar(i32 10), !insn.addr !103
  %indvars.iv.next12 = add nuw nsw i64 %indvars.iv11.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next12, 256
  store i64 %indvars.iv.next12, i64* %indvars.iv11.reg2mem, !insn.addr !104
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !104
  br i1 %exitcond13, label %dec_label_pc_166e, label %dec_label_pc_1645.preheader, !insn.addr !104

dec_label_pc_1645.preheader:                      ; preds = %dec_label_pc_164e, %dec_label_pc_15d7
  %indvars.iv11.reload = load i64, i64* %indvars.iv11.reg2mem
  %18 = mul nuw nsw i64 %indvars.iv11.reload, 20, !insn.addr !105
  %19 = add nuw nsw i64 %18, 8, !insn.addr !106
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_15fa

dec_label_pc_166e:                                ; preds = %dec_label_pc_164e, %dec_label_pc_166e
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %20 = mul i64 %indvars.iv.reload, 8, !insn.addr !107
  %21 = add i64 %20, %1, !insn.addr !108
  %22 = inttoptr i64 %21 to i64*, !insn.addr !109
  %23 = load i64, i64* %22, align 8, !insn.addr !109
  %24 = inttoptr i64 %23 to i64*, !insn.addr !110
  call void @free(i64* %24), !insn.addr !110
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 256
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !111
  br i1 %exitcond, label %dec_label_pc_169a, label %dec_label_pc_166e, !insn.addr !111

dec_label_pc_169a:                                ; preds = %dec_label_pc_166e
  call void @free(i64* %0), !insn.addr !112
  ret i64 0, !insn.addr !113

; uselistorder directives
  uselistorder i64 %indvars.iv11.reload, { 1, 0 }
  uselistorder i64 %1, { 0, 1, 3, 2 }
  uselistorder i64* %indvars.iv14.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv8.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 20, { 0, 3, 2, 1 }
  uselistorder i64 256, { 3, 1, 2, 4, 0 }
  uselistorder i64 1, { 3, 1, 2, 0, 8, 9, 6, 7, 4, 5 }
  uselistorder i64 8, { 0, 6, 1, 2, 9, 10, 3, 8, 4, 7, 5, 11 }
  uselistorder i64 0, { 12, 2, 0, 14, 15, 1, 3, 6, 8, 5, 10, 7, 9, 4, 17, 13, 11, 18, 16 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_166e, { 1, 0 }
  uselistorder label %dec_label_pc_15fa, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !114

; uselistorder directives
  uselistorder i32 1, { 1, 5, 4, 3, 2, 12, 11, 10, 9, 8, 7, 6, 0, 14, 13 }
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
!26 = !{i64 4546}
!27 = !{i64 4584}
!28 = !{i64 4588}
!29 = !{i64 4592}
!30 = !{i64 4595}
!31 = !{i64 4602}
!32 = !{i64 4610}
!33 = !{i64 4611}
!34 = !{i64 4832}
!35 = !{i64 4835}
!36 = !{i64 4655}
!37 = !{i64 4667}
!38 = !{i64 4670}
!39 = !{i64 4696}
!40 = !{i64 4723}
!41 = !{i64 4753}
!42 = !{i64 4776}
!43 = !{i64 4806}
!44 = !{i64 4819}
!45 = !{i64 4689}
!46 = !{i64 4693}
!47 = !{i64 4746}
!48 = !{i64 4799}
!49 = !{i64 4870}
!50 = !{i64 4882}
!51 = !{i64 4885}
!52 = !{i64 4911}
!53 = !{i64 4938}
!54 = !{i64 4968}
!55 = !{i64 4991}
!56 = !{i64 5021}
!57 = !{i64 5034}
!58 = !{i64 5050}
!59 = !{i64 4904}
!60 = !{i64 4908}
!61 = !{i64 4961}
!62 = !{i64 5014}
!63 = !{i64 5085}
!64 = !{i64 5097}
!65 = !{i64 5100}
!66 = !{i64 5123}
!67 = !{i64 5126}
!68 = !{i64 5129}
!69 = !{i64 5131}
!70 = !{i64 5137}
!71 = !{i64 5142}
!72 = !{i64 5194}
!73 = !{i64 5221}
!74 = !{i64 5251}
!75 = !{i64 5274}
!76 = !{i64 5304}
!77 = !{i64 5307}
!78 = !{i64 5358}
!79 = !{i64 5385}
!80 = !{i64 5415}
!81 = !{i64 5438}
!82 = !{i64 5468}
!83 = !{i64 5471}
!84 = !{i64 5482}
!85 = !{i64 5498}
!86 = !{i64 5119}
!87 = !{i64 5507}
!88 = !{i64 5508}
!89 = !{i64 5526}
!90 = !{i64 5549}
!91 = !{i64 5561}
!92 = !{i64 5570}
!93 = !{i64 5575}
!94 = !{i64 5589}
!95 = !{i64 5603}
!96 = !{i64 5631}
!97 = !{i64 5643}
!98 = !{i64 5646}
!99 = !{i64 5672}
!100 = !{i64 5675}
!101 = !{i64 5692}
!102 = !{i64 5708}
!103 = !{i64 5715}
!104 = !{i64 5731}
!105 = !{i64 5665}
!106 = !{i64 5669}
!107 = !{i64 5747}
!108 = !{i64 5759}
!109 = !{i64 5762}
!110 = !{i64 5768}
!111 = !{i64 5784}
!112 = !{i64 5793}
!113 = !{i64 5808}
!114 = !{i64 5824}
