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
  %3 = call i32 @__libc_start_main(i64 4799, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @percolate(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11a9:
  %rax.3.reg2mem = alloca i64, !insn.addr !26
  %.pre-phi9.reg2mem = alloca i64, !insn.addr !26
  %.pre-phi.reg2mem = alloca i64, !insn.addr !26
  %sext = mul i64 %arg2, 4294967296
  %sext2 = mul i64 %arg3, 4294967296
  %0 = ashr exact i64 %sext, 29, !insn.addr !27
  %1 = add i64 %0, %arg1, !insn.addr !28
  %2 = inttoptr i64 %1 to i64*, !insn.addr !29
  %3 = load i64, i64* %2, align 8, !insn.addr !29
  %4 = ashr exact i64 %sext2, 30, !insn.addr !30
  %5 = add i64 %3, %4, !insn.addr !31
  %6 = inttoptr i64 %5 to i32*, !insn.addr !32
  %7 = load i32, i32* %6, align 4, !insn.addr !32
  %8 = zext i32 %7 to i64, !insn.addr !32
  %9 = icmp eq i32 %7, 0, !insn.addr !33
  %10 = icmp eq i1 %9, false, !insn.addr !34
  store i64 %8, i64* %rax.3.reg2mem, !insn.addr !34
  br i1 %10, label %dec_label_pc_12bd, label %dec_label_pc_11ed, !insn.addr !34

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11a9
  %11 = icmp eq i32 %7, 2, !insn.addr !35
  store i64 2, i64* %rax.3.reg2mem, !insn.addr !36
  br i1 %11, label %dec_label_pc_12bd, label %dec_label_pc_121c, !insn.addr !36

dec_label_pc_121c:                                ; preds = %dec_label_pc_11ed
  %12 = ashr exact i64 %sext, 32, !insn.addr !37
  %13 = ashr exact i64 %sext2, 32, !insn.addr !38
  store i32 2, i32* %6, align 4, !insn.addr !39
  %14 = trunc i64 %12 to i32, !insn.addr !40
  %15 = icmp slt i32 %14, 1, !insn.addr !41
  br i1 %15, label %dec_label_pc_121c.dec_label_pc_1269_crit_edge, label %dec_label_pc_1263, !insn.addr !41

dec_label_pc_121c.dec_label_pc_1269_crit_edge:    ; preds = %dec_label_pc_121c
  %.pre = and i64 %13, 4294967295, !insn.addr !42
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_1269

dec_label_pc_1263:                                ; preds = %dec_label_pc_121c
  %16 = add nsw i64 %12, 4294967295, !insn.addr !43
  %17 = and i64 %13, 4294967295
  %18 = and i64 %16, 4294967295, !insn.addr !44
  %19 = call i64 @percolate(i64 %arg1, i64 %18, i64 %17), !insn.addr !45
  %20 = icmp sgt i32 %14, 18, !insn.addr !46
  store i64 %17, i64* %.pre-phi.reg2mem, !insn.addr !46
  br i1 %20, label %dec_label_pc_1280, label %dec_label_pc_1269, !insn.addr !46

dec_label_pc_1269:                                ; preds = %dec_label_pc_121c.dec_label_pc_1269_crit_edge, %dec_label_pc_1263
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %21 = add nsw i64 %12, 1, !insn.addr !47
  %22 = and i64 %21, 4294967295, !insn.addr !48
  %23 = call i64 @percolate(i64 %arg1, i64 %22, i64 %.pre-phi.reload), !insn.addr !49
  br label %dec_label_pc_1280, !insn.addr !49

dec_label_pc_1280:                                ; preds = %dec_label_pc_1269, %dec_label_pc_1263
  %24 = trunc i64 %13 to i32, !insn.addr !50
  %25 = icmp slt i32 %24, 1, !insn.addr !51
  br i1 %25, label %dec_label_pc_1280.dec_label_pc_12a3_crit_edge, label %dec_label_pc_129d, !insn.addr !51

dec_label_pc_1280.dec_label_pc_12a3_crit_edge:    ; preds = %dec_label_pc_1280
  %.pre8 = and i64 %12, 4294967295, !insn.addr !52
  store i64 %.pre8, i64* %.pre-phi9.reg2mem
  br label %dec_label_pc_12a3

dec_label_pc_129d:                                ; preds = %dec_label_pc_1280
  %26 = add nsw i64 %13, 4294967295, !insn.addr !53
  %27 = and i64 %26, 4294967295, !insn.addr !53
  %28 = and i64 %12, 4294967295
  %29 = call i64 @percolate(i64 %arg1, i64 %28, i64 %27), !insn.addr !54
  %30 = icmp sgt i32 %24, 18, !insn.addr !55
  store i64 %28, i64* %.pre-phi9.reg2mem, !insn.addr !55
  store i64 %29, i64* %rax.3.reg2mem, !insn.addr !55
  br i1 %30, label %dec_label_pc_12bd, label %dec_label_pc_12a3, !insn.addr !55

dec_label_pc_12a3:                                ; preds = %dec_label_pc_1280.dec_label_pc_12a3_crit_edge, %dec_label_pc_129d
  %.pre-phi9.reload = load i64, i64* %.pre-phi9.reg2mem
  %31 = add nsw i64 %13, 1, !insn.addr !56
  %32 = and i64 %31, 4294967295, !insn.addr !56
  %33 = call i64 @percolate(i64 %arg1, i64 %.pre-phi9.reload, i64 %32), !insn.addr !57
  store i64 %33, i64* %rax.3.reg2mem, !insn.addr !58
  br label %dec_label_pc_12bd, !insn.addr !58

dec_label_pc_12bd:                                ; preds = %dec_label_pc_11a9, %dec_label_pc_11ed, %dec_label_pc_12a3, %dec_label_pc_129d
  %rax.3.reload = load i64, i64* %rax.3.reg2mem
  ret i64 %rax.3.reload, !insn.addr !59

; uselistorder directives
  uselistorder i64 %13, { 2, 4, 3, 1, 0 }
  uselistorder i64 %12, { 1, 0, 2, 4, 3 }
  uselistorder i64 4294967295, { 2, 3, 4, 5, 0, 6, 7, 9, 8, 1 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i64 %arg1, { 4, 3, 2, 1, 0 }
  uselistorder label %dec_label_pc_12bd, { 2, 3, 1, 0 }
  uselistorder label %dec_label_pc_12a3, { 1, 0 }
  uselistorder label %dec_label_pc_1269, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12bf:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !60
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !60
  %indvars.iv13.reg2mem = alloca i64, !insn.addr !60
  %indvars.iv22.reg2mem = alloca i64, !insn.addr !60
  %indvars.iv19.reg2mem = alloca i64, !insn.addr !60
  %indvars.iv25.reg2mem = alloca i64, !insn.addr !60
  %0 = call i64* @malloc(i32 160), !insn.addr !61
  %1 = ptrtoint i64* %0 to i64, !insn.addr !61
  store i64 0, i64* %indvars.iv25.reg2mem
  br label %dec_label_pc_12e3

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12e3, %dec_label_pc_12bf
  %indvars.iv25.reload = load i64, i64* %indvars.iv25.reg2mem
  %2 = mul i64 %indvars.iv25.reload, 8, !insn.addr !62
  %3 = add i64 %2, %1, !insn.addr !63
  %4 = call i64* @malloc(i32 80), !insn.addr !64
  %5 = ptrtoint i64* %4 to i64, !insn.addr !64
  %6 = inttoptr i64 %3 to i64*, !insn.addr !65
  store i64 %5, i64* %6, align 8, !insn.addr !65
  %indvars.iv.next26 = add nuw nsw i64 %indvars.iv25.reload, 1
  %exitcond27 = icmp eq i64 %indvars.iv.next26, 20
  store i64 %indvars.iv.next26, i64* %indvars.iv25.reg2mem, !insn.addr !66
  store i64 0, i64* %indvars.iv22.reg2mem, !insn.addr !66
  br i1 %exitcond27, label %dec_label_pc_134f.preheader, label %dec_label_pc_12e3, !insn.addr !66

dec_label_pc_1321:                                ; preds = %dec_label_pc_1321, %dec_label_pc_134f.preheader
  %indvars.iv19.reload = load i64, i64* %indvars.iv19.reg2mem
  %7 = load i64, i64* %13, align 8, !insn.addr !67
  %8 = mul i64 %indvars.iv19.reload, 4, !insn.addr !68
  %9 = add i64 %7, %8, !insn.addr !69
  %10 = inttoptr i64 %9 to i32*, !insn.addr !70
  store i32 0, i32* %10, align 4, !insn.addr !70
  %indvars.iv.next20 = add nuw nsw i64 %indvars.iv19.reload, 1
  %exitcond21 = icmp eq i64 %indvars.iv.next20, 20
  store i64 %indvars.iv.next20, i64* %indvars.iv19.reg2mem, !insn.addr !71
  br i1 %exitcond21, label %dec_label_pc_1355, label %dec_label_pc_1321, !insn.addr !71

dec_label_pc_1355:                                ; preds = %dec_label_pc_1321
  %indvars.iv.next23 = add nuw nsw i64 %indvars.iv22.reload, 1
  %exitcond24 = icmp eq i64 %indvars.iv.next23, 20
  store i64 %indvars.iv.next23, i64* %indvars.iv22.reg2mem, !insn.addr !72
  br i1 %exitcond24, label %dec_label_pc_135f, label %dec_label_pc_134f.preheader, !insn.addr !72

dec_label_pc_134f.preheader:                      ; preds = %dec_label_pc_12e3, %dec_label_pc_1355
  %indvars.iv22.reload = load i64, i64* %indvars.iv22.reg2mem
  %11 = mul i64 %indvars.iv22.reload, 8, !insn.addr !73
  %12 = add i64 %11, %1, !insn.addr !74
  %13 = inttoptr i64 %12 to i64*, !insn.addr !67
  store i64 0, i64* %indvars.iv19.reg2mem
  br label %dec_label_pc_1321

dec_label_pc_135f:                                ; preds = %dec_label_pc_1355
  %14 = call i64 @percolate(i64 %1, i64 5, i64 5), !insn.addr !75
  store i64 0, i64* %indvars.iv16.reg2mem
  br label %dec_label_pc_13c7.preheader

dec_label_pc_1387:                                ; preds = %dec_label_pc_1387, %dec_label_pc_13c7.preheader
  %indvars.iv13.reload = load i64, i64* %indvars.iv13.reg2mem
  %15 = load i64, i64* %25, align 8, !insn.addr !76
  %16 = mul i64 %indvars.iv13.reload, 4, !insn.addr !77
  %17 = add i64 %15, %16, !insn.addr !78
  %18 = inttoptr i64 %17 to i32*, !insn.addr !79
  %19 = load i32, i32* %18, align 4, !insn.addr !79
  %20 = zext i32 %19 to i64, !insn.addr !80
  %21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %20), !insn.addr !81
  %indvars.iv.next14 = add nuw nsw i64 %indvars.iv13.reload, 1
  %exitcond15 = icmp eq i64 %indvars.iv.next14, 20
  store i64 %indvars.iv.next14, i64* %indvars.iv13.reg2mem, !insn.addr !82
  br i1 %exitcond15, label %dec_label_pc_13cd, label %dec_label_pc_1387, !insn.addr !82

dec_label_pc_13cd:                                ; preds = %dec_label_pc_1387
  %22 = call i32 @putchar(i32 10), !insn.addr !83
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %exitcond18 = icmp eq i64 %indvars.iv.next17, 20
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !84
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !84
  br i1 %exitcond18, label %dec_label_pc_13ea, label %dec_label_pc_13c7.preheader, !insn.addr !84

dec_label_pc_13c7.preheader:                      ; preds = %dec_label_pc_13cd, %dec_label_pc_135f
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  %23 = mul i64 %indvars.iv16.reload, 8, !insn.addr !85
  %24 = add i64 %23, %1, !insn.addr !86
  %25 = inttoptr i64 %24 to i64*, !insn.addr !76
  store i64 0, i64* %indvars.iv13.reg2mem
  br label %dec_label_pc_1387

dec_label_pc_13ea:                                ; preds = %dec_label_pc_13cd, %dec_label_pc_13ea
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %26 = mul i64 %indvars.iv.reload, 8, !insn.addr !87
  %27 = add i64 %26, %1, !insn.addr !88
  %28 = inttoptr i64 %27 to i64*, !insn.addr !89
  %29 = load i64, i64* %28, align 8, !insn.addr !89
  %30 = inttoptr i64 %29 to i64*, !insn.addr !90
  call void @free(i64* %30), !insn.addr !90
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !91
  br i1 %exitcond, label %dec_label_pc_1413, label %dec_label_pc_13ea, !insn.addr !91

dec_label_pc_1413:                                ; preds = %dec_label_pc_13ea
  call void @free(i64* %0), !insn.addr !92
  ret i64 0, !insn.addr !93

; uselistorder directives
  uselistorder i64 %indvars.iv16.reload, { 1, 0 }
  uselistorder i64 %indvars.iv22.reload, { 1, 0 }
  uselistorder i64 %1, { 0, 1, 4, 2, 3 }
  uselistorder i64* %indvars.iv25.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv19.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv22.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv13.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 (i64, i64, i64)* @percolate, { 4, 3, 2, 1, 0 }
  uselistorder i64 5, { 1, 0 }
  uselistorder i64 20, { 5, 3, 4, 1, 2, 0 }
  uselistorder i64 1, { 5, 3, 4, 1, 2, 0, 6, 7 }
  uselistorder i64 0, { 7, 2, 0, 9, 10, 1, 4, 3, 5, 12, 8, 6, 13, 11 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13ea, { 1, 0 }
  uselistorder label %dec_label_pc_1387, { 1, 0 }
  uselistorder label %dec_label_pc_134f.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1321, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_142c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !94

; uselistorder directives
  uselistorder i32 1, { 1, 7, 6, 5, 4, 3, 2, 12, 13, 10, 9, 8, 0, 14, 11 }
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
!26 = !{i64 4521}
!27 = !{i64 4548}
!28 = !{i64 4560}
!29 = !{i64 4563}
!30 = !{i64 4572}
!31 = !{i64 4576}
!32 = !{i64 4579}
!33 = !{i64 4581}
!34 = !{i64 4583}
!35 = !{i64 4627}
!36 = !{i64 4630}
!37 = !{i64 4537}
!38 = !{i64 4540}
!39 = !{i64 4672}
!40 = !{i64 4678}
!41 = !{i64 4682}
!42 = !{i64 4719}
!43 = !{i64 4687}
!44 = !{i64 4697}
!45 = !{i64 4702}
!46 = !{i64 4711}
!47 = !{i64 4716}
!48 = !{i64 4726}
!49 = !{i64 4731}
!50 = !{i64 4736}
!51 = !{i64 4740}
!52 = !{i64 4784}
!53 = !{i64 4745}
!54 = !{i64 4760}
!55 = !{i64 4769}
!56 = !{i64 4774}
!57 = !{i64 4789}
!58 = !{i64 4794}
!59 = !{i64 4798}
!60 = !{i64 4799}
!61 = !{i64 4817}
!62 = !{i64 4840}
!63 = !{i64 4852}
!64 = !{i64 4861}
!65 = !{i64 4866}
!66 = !{i64 4877}
!67 = !{i64 4917}
!68 = !{i64 4926}
!69 = !{i64 4930}
!70 = !{i64 4933}
!71 = !{i64 4947}
!72 = !{i64 4957}
!73 = !{i64 4902}
!74 = !{i64 4914}
!75 = !{i64 4976}
!76 = !{i64 5019}
!77 = !{i64 5028}
!78 = !{i64 5032}
!79 = !{i64 5035}
!80 = !{i64 5037}
!81 = !{i64 5054}
!82 = !{i64 5067}
!83 = !{i64 5074}
!84 = !{i64 5087}
!85 = !{i64 5004}
!86 = !{i64 5016}
!87 = !{i64 5103}
!88 = !{i64 5115}
!89 = !{i64 5118}
!90 = !{i64 5124}
!91 = !{i64 5137}
!92 = !{i64 5146}
!93 = !{i64 5161}
!94 = !{i64 5176}
