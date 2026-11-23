source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [33 x i8] c"Number of percolation sites: %d\0A\00"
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

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_10a0(i32 %size) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @rand(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4521, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11a9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv11.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !26
  %0 = call i64* @malloc(i32 160), !insn.addr !27
  %1 = ptrtoint i64* %0 to i64, !insn.addr !27
  store i64 0, i64* %indvars.iv14.reg2mem
  br label %dec_label_pc_11ea

dec_label_pc_11ea:                                ; preds = %dec_label_pc_11ea, %dec_label_pc_11a9
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  %2 = mul i64 %indvars.iv14.reload, 8, !insn.addr !28
  %3 = add i64 %2, %1, !insn.addr !29
  %4 = call i64* @malloc(i32 80), !insn.addr !30
  %5 = ptrtoint i64* %4 to i64, !insn.addr !30
  %6 = inttoptr i64 %3 to i64*, !insn.addr !31
  store i64 %5, i64* %6, align 8, !insn.addr !31
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %exitcond16 = icmp eq i64 %indvars.iv.next15, 20
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !32
  store i64 0, i64* %indvars.iv11.reg2mem, !insn.addr !32
  br i1 %exitcond16, label %dec_label_pc_1260.preheader, label %dec_label_pc_11ea, !insn.addr !32

dec_label_pc_1232:                                ; preds = %dec_label_pc_1232, %dec_label_pc_1260.preheader
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  %7 = load i64, i64* %13, align 8, !insn.addr !33
  %8 = mul i64 %indvars.iv8.reload, 4, !insn.addr !34
  %9 = add i64 %7, %8, !insn.addr !35
  %10 = inttoptr i64 %9 to i32*, !insn.addr !36
  store i32 0, i32* %10, align 4, !insn.addr !36
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %exitcond10 = icmp eq i64 %indvars.iv.next9, 20
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !37
  br i1 %exitcond10, label %dec_label_pc_1268, label %dec_label_pc_1232, !insn.addr !37

dec_label_pc_1268:                                ; preds = %dec_label_pc_1232
  %indvars.iv.next12 = add nuw nsw i64 %indvars.iv11.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next12, 20
  store i64 %indvars.iv.next12, i64* %indvars.iv11.reg2mem, !insn.addr !38
  br i1 %exitcond13, label %dec_label_pc_1274, label %dec_label_pc_1260.preheader, !insn.addr !38

dec_label_pc_1260.preheader:                      ; preds = %dec_label_pc_11ea, %dec_label_pc_1268
  %indvars.iv11.reload = load i64, i64* %indvars.iv11.reg2mem
  %11 = mul i64 %indvars.iv11.reload, 8, !insn.addr !39
  %12 = add i64 %11, %1, !insn.addr !40
  %13 = inttoptr i64 %12 to i64*, !insn.addr !33
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_1232

dec_label_pc_1274:                                ; preds = %dec_label_pc_1268
  %14 = call i64 @simulate_percolation(i64 %1, i64 20), !insn.addr !41
  %15 = and i64 %14, 4294967295, !insn.addr !42
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2008, i64 0, i64 0), i64 %15), !insn.addr !43
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12af

dec_label_pc_12af:                                ; preds = %dec_label_pc_12af, %dec_label_pc_1274
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %17 = mul i64 %indvars.iv.reload, 8, !insn.addr !44
  %18 = add i64 %17, %1, !insn.addr !45
  %19 = inttoptr i64 %18 to i64*, !insn.addr !46
  %20 = load i64, i64* %19, align 8, !insn.addr !46
  %21 = inttoptr i64 %20 to i64*, !insn.addr !47
  call void @free(i64* %21), !insn.addr !47
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !48
  br i1 %exitcond, label %dec_label_pc_12da, label %dec_label_pc_12af, !insn.addr !48

dec_label_pc_12da:                                ; preds = %dec_label_pc_12af
  call void @free(i64* %0), !insn.addr !49
  ret i64 0, !insn.addr !50

; uselistorder directives
  uselistorder i64 %indvars.iv11.reload, { 1, 0 }
  uselistorder i64 %1, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv14.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv8.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv11.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 20, { 3, 4, 1, 2, 0 }
  uselistorder label %dec_label_pc_1260.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1232, { 1, 0 }
}

define i64 @simulate_percolation(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12f1:
  %stack_var_-16.2.lcssa.reg2mem = alloca i32, !insn.addr !51
  %stack_var_-16.25.reg2mem = alloca i32, !insn.addr !51
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !51
  %stack_var_-16.0.reg2mem = alloca i32, !insn.addr !51
  %stack_var_-16.13.reg2mem = alloca i32, !insn.addr !51
  %indvars.iv.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %arg2 to i32, !insn.addr !52
  %1 = icmp sgt i32 %0, 0, !insn.addr !53
  store i32 0, i32* %stack_var_-16.2.lcssa.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_132a.lr.ph.preheader, label %dec_label_pc_13cb, !insn.addr !53

dec_label_pc_132a.lr.ph.preheader:                ; preds = %dec_label_pc_12f1
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv9.reg2mem
  store i32 0, i32* %stack_var_-16.25.reg2mem
  br label %dec_label_pc_132a.lr.ph

dec_label_pc_132a:                                ; preds = %dec_label_pc_13ab, %dec_label_pc_132a.lr.ph
  %stack_var_-16.13.reload = load i32, i32* %stack_var_-16.13.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = load i64, i64* %18, align 8, !insn.addr !54
  %3 = mul i64 %indvars.iv.reload, 4, !insn.addr !55
  %4 = add i64 %2, %3, !insn.addr !56
  %5 = inttoptr i64 %4 to i32*, !insn.addr !57
  %6 = load i32, i32* %5, align 4, !insn.addr !57
  %7 = icmp eq i32 %6, 0, !insn.addr !58
  %8 = icmp eq i1 %7, false, !insn.addr !59
  store i32 %stack_var_-16.13.reload, i32* %stack_var_-16.0.reg2mem, !insn.addr !59
  br i1 %8, label %dec_label_pc_13ab, label %dec_label_pc_1354, !insn.addr !59

dec_label_pc_1354:                                ; preds = %dec_label_pc_132a
  %9 = call i32 @rand(), !insn.addr !60
  %10 = srem i32 %9, 100
  %11 = icmp ult i32 %10, 50, !insn.addr !61
  store i32 %stack_var_-16.13.reload, i32* %stack_var_-16.0.reg2mem, !insn.addr !61
  br i1 %11, label %dec_label_pc_137d, label %dec_label_pc_13ab, !insn.addr !61

dec_label_pc_137d:                                ; preds = %dec_label_pc_1354
  %12 = load i64, i64* %18, align 8, !insn.addr !62
  %13 = add i64 %12, %3, !insn.addr !63
  %14 = inttoptr i64 %13 to i32*, !insn.addr !64
  store i32 1, i32* %14, align 4, !insn.addr !64
  %15 = add i32 %stack_var_-16.13.reload, 1, !insn.addr !65
  store i32 %15, i32* %stack_var_-16.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_13ab, !insn.addr !65

dec_label_pc_13ab:                                ; preds = %dec_label_pc_1354, %dec_label_pc_137d, %dec_label_pc_132a
  %stack_var_-16.0.reload = load i32, i32* %stack_var_-16.0.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !66
  store i32 %stack_var_-16.0.reload, i32* %stack_var_-16.13.reg2mem, !insn.addr !66
  br i1 %exitcond, label %dec_label_pc_13bb, label %dec_label_pc_132a, !insn.addr !66

dec_label_pc_13bb:                                ; preds = %dec_label_pc_13ab
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond12 = icmp eq i64 %indvars.iv.next10, %wide.trip.count
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !53
  store i32 %stack_var_-16.0.reload, i32* %stack_var_-16.25.reg2mem, !insn.addr !53
  store i32 %stack_var_-16.0.reload, i32* %stack_var_-16.2.lcssa.reg2mem, !insn.addr !53
  br i1 %exitcond12, label %dec_label_pc_13cb, label %dec_label_pc_132a.lr.ph, !insn.addr !53

dec_label_pc_132a.lr.ph:                          ; preds = %dec_label_pc_132a.lr.ph.preheader, %dec_label_pc_13bb
  %stack_var_-16.25.reload = load i32, i32* %stack_var_-16.25.reg2mem
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %16 = mul i64 %indvars.iv9.reload, 8, !insn.addr !67
  %17 = add i64 %16, %arg1, !insn.addr !68
  %18 = inttoptr i64 %17 to i64*, !insn.addr !54
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 %stack_var_-16.25.reload, i32* %stack_var_-16.13.reg2mem
  br label %dec_label_pc_132a

dec_label_pc_13cb:                                ; preds = %dec_label_pc_13bb, %dec_label_pc_12f1
  %stack_var_-16.2.lcssa.reload = load i32, i32* %stack_var_-16.2.lcssa.reg2mem
  %19 = zext i32 %stack_var_-16.2.lcssa.reload to i64, !insn.addr !69
  ret i64 %19, !insn.addr !70

; uselistorder directives
  uselistorder i64* %18, { 1, 0 }
  uselistorder i64 %indvars.iv9.reload, { 1, 0 }
  uselistorder i64 %3, { 1, 0 }
  uselistorder i32 %stack_var_-16.13.reload, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-16.13.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-16.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %indvars.iv9.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-16.25.reg2mem, { 0, 2, 1 }
  uselistorder i64 1, { 0, 1, 5, 3, 4, 2 }
  uselistorder i64 0, { 1, 0, 7, 2, 9, 10, 4, 3, 5, 12, 8, 6, 13, 11 }
  uselistorder i32 0, { 3, 1, 0, 2, 4 }
  uselistorder label %dec_label_pc_132a.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_13ab, { 1, 0, 2 }
  uselistorder label %dec_label_pc_132a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !71

; uselistorder directives
  uselistorder i32 1, { 1, 14, 15, 7, 6, 5, 4, 3, 2, 11, 10, 9, 8, 0, 13, 12 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!27 = !{i64 4568}
!28 = !{i64 4601}
!29 = !{i64 4613}
!30 = !{i64 4620}
!31 = !{i64 4625}
!32 = !{i64 4638}
!33 = !{i64 4678}
!34 = !{i64 4687}
!35 = !{i64 4691}
!36 = !{i64 4694}
!37 = !{i64 4710}
!38 = !{i64 4722}
!39 = !{i64 4663}
!40 = !{i64 4675}
!41 = !{i64 4741}
!42 = !{i64 4752}
!43 = !{i64 4769}
!44 = !{i64 4788}
!45 = !{i64 4800}
!46 = !{i64 4803}
!47 = !{i64 4809}
!48 = !{i64 4824}
!49 = !{i64 4833}
!50 = !{i64 4848}
!51 = !{i64 4849}
!52 = !{i64 5058}
!53 = !{i64 5061}
!54 = !{i64 4926}
!55 = !{i64 4935}
!56 = !{i64 4939}
!57 = !{i64 4942}
!58 = !{i64 4944}
!59 = !{i64 4946}
!60 = !{i64 4948}
!61 = !{i64 4987}
!62 = !{i64 5009}
!63 = !{i64 5022}
!64 = !{i64 5025}
!65 = !{i64 5031}
!66 = !{i64 5045}
!67 = !{i64 4911}
!68 = !{i64 4923}
!69 = !{i64 5067}
!70 = !{i64 5071}
!71 = !{i64 5084}
