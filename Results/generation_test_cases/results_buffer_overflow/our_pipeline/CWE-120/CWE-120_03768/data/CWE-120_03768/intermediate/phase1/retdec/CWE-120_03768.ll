source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [5 x i8] c"%49s\00"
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

define void @function_1040(i64* %d) local_unnamed_addr {
dec_label_pc_1040:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1050(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1050:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1060:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !8
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !8
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !8
  %3 = call i32 @__libc_start_main(i64 4923, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
  %4 = call i64 @__asm_hlt(), !insn.addr !9
  unreachable, !insn.addr !9
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1090:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !10
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10c0:
  ret i64 0, !insn.addr !11
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1100:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !12
  %3 = icmp eq i8 %2, 0, !insn.addr !12
  %4 = icmp eq i1 %3, false, !insn.addr !13
  br i1 %4, label %dec_label_pc_1138, label %dec_label_pc_110d, !insn.addr !13

dec_label_pc_110d:                                ; preds = %dec_label_pc_1100
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !14
  %6 = icmp eq i64 %5, 0, !insn.addr !14
  br i1 %6, label %dec_label_pc_1127, label %dec_label_pc_111b, !insn.addr !15

dec_label_pc_111b:                                ; preds = %dec_label_pc_110d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !16
  %8 = inttoptr i64 %7 to i64*, !insn.addr !17
  call void @__cxa_finalize(i64* %8), !insn.addr !17
  br label %dec_label_pc_1127, !insn.addr !17

dec_label_pc_1127:                                ; preds = %dec_label_pc_111b, %dec_label_pc_110d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !18
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  ret i64 %9, !insn.addr !20

dec_label_pc_1138:                                ; preds = %dec_label_pc_1100
  ret i64 %1, !insn.addr !21
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64 @register_tm_clones(), !insn.addr !22
  ret i64 %0, !insn.addr !22
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1149:
  %.lcssa.reg2mem = alloca i8*, !insn.addr !23
  %.lcssa2.reg2mem = alloca i64, !insn.addr !23
  %.reg2mem11 = alloca i8, !insn.addr !23
  %.reg2mem = alloca i8*, !insn.addr !23
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !24
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !25
  %2 = add i64 %0, -176, !insn.addr !26
  %3 = inttoptr i64 %2 to i8*, !insn.addr !26
  %4 = load i8, i8* %3, align 8, !insn.addr !26
  %5 = icmp eq i8 %4, 0, !insn.addr !27
  %6 = add i64 %0, -64
  %7 = inttoptr i64 %6 to i8*
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !28
  store i8* %7, i8** %.reg2mem, !insn.addr !28
  store i8 %4, i8* %.reg2mem11, !insn.addr !28
  store i64 0, i64* %.lcssa2.reg2mem, !insn.addr !28
  store i8* %7, i8** %.lcssa.reg2mem, !insn.addr !28
  br i1 %5, label %dec_label_pc_126e, label %dec_label_pc_123d, !insn.addr !28

dec_label_pc_123d:                                ; preds = %dec_label_pc_1149, %dec_label_pc_123d
  %.reload12 = load i8, i8* %.reg2mem11
  %.reload = load i8*, i8** %.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  store i8 %.reload12, i8* %.reload, align 1, !insn.addr !29
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %8 = add i64 %indvars.iv.next, %0
  %9 = add i64 %8, -176, !insn.addr !26
  %10 = inttoptr i64 %9 to i8*, !insn.addr !26
  %11 = load i8, i8* %10, align 1, !insn.addr !26
  %12 = icmp ne i8 %11, 0, !insn.addr !27
  %13 = icmp ult i64 %indvars.iv.next, 50, !insn.addr !30
  %or.cond = icmp eq i1 %13, %12
  %14 = add i64 %8, -64
  %15 = inttoptr i64 %14 to i8*
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !28
  store i8* %15, i8** %.reg2mem, !insn.addr !28
  store i8 %11, i8* %.reg2mem11, !insn.addr !28
  store i64 %indvars.iv.next, i64* %.lcssa2.reg2mem, !insn.addr !28
  store i8* %15, i8** %.lcssa.reg2mem, !insn.addr !28
  br i1 %or.cond, label %dec_label_pc_123d, label %dec_label_pc_126e, !insn.addr !28

dec_label_pc_126e:                                ; preds = %dec_label_pc_123d, %dec_label_pc_1149
  %.lcssa.reload = load i8*, i8** %.lcssa.reg2mem
  %.lcssa2.reload = load i64, i64* %.lcssa2.reg2mem
  store i8 0, i8* %.lcssa.reload, align 1, !insn.addr !31
  ret i64 %.lcssa2.reload, !insn.addr !32

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 1, 3, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i8** %.reg2mem, { 2, 0, 1 }
  uselistorder i8* %.reg2mem11, { 2, 0, 1 }
  uselistorder i64 -176, { 1, 0 }
  uselistorder label %dec_label_pc_123d, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_127b:
  %.lcssa.reg2mem = alloca i8*, !insn.addr !33
  %.lcssa2.reg2mem = alloca i64, !insn.addr !33
  %.reg2mem11 = alloca i8, !insn.addr !33
  %.reg2mem = alloca i8*, !insn.addr !33
  %indvars.iv.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !34
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !35
  %2 = add i64 %0, -128, !insn.addr !36
  %3 = inttoptr i64 %2 to i8*, !insn.addr !36
  %4 = load i8, i8* %3, align 8, !insn.addr !36
  %5 = icmp eq i8 %4, 0, !insn.addr !37
  %6 = add i64 %0, -64
  %7 = inttoptr i64 %6 to i8*
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !38
  store i8* %7, i8** %.reg2mem, !insn.addr !38
  store i8 %4, i8* %.reg2mem11, !insn.addr !38
  store i64 0, i64* %.lcssa2.reg2mem, !insn.addr !38
  store i8* %7, i8** %.lcssa.reg2mem, !insn.addr !38
  br i1 %5, label %dec_label_pc_132e, label %dec_label_pc_1303, !insn.addr !38

dec_label_pc_1303:                                ; preds = %dec_label_pc_127b, %dec_label_pc_1303
  %.reload12 = load i8, i8* %.reg2mem11
  %.reload = load i8*, i8** %.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  store i8 %.reload12, i8* %.reload, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %8 = add i64 %indvars.iv.next, %0
  %9 = add i64 %8, -128, !insn.addr !36
  %10 = inttoptr i64 %9 to i8*, !insn.addr !36
  %11 = load i8, i8* %10, align 1, !insn.addr !36
  %12 = icmp ne i8 %11, 0, !insn.addr !37
  %13 = icmp ult i64 %indvars.iv.next, 50, !insn.addr !40
  %or.cond = icmp eq i1 %13, %12
  %14 = add i64 %8, -64
  %15 = inttoptr i64 %14 to i8*
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !38
  store i8* %15, i8** %.reg2mem, !insn.addr !38
  store i8 %11, i8* %.reg2mem11, !insn.addr !38
  store i64 %indvars.iv.next, i64* %.lcssa2.reg2mem, !insn.addr !38
  store i8* %15, i8** %.lcssa.reg2mem, !insn.addr !38
  br i1 %or.cond, label %dec_label_pc_1303, label %dec_label_pc_132e, !insn.addr !38

dec_label_pc_132e:                                ; preds = %dec_label_pc_1303, %dec_label_pc_127b
  %.lcssa.reload = load i8*, i8** %.lcssa.reg2mem
  %.lcssa2.reload = load i64, i64* %.lcssa2.reg2mem
  store i8 0, i8* %.lcssa.reload, align 1, !insn.addr !41
  ret i64 %.lcssa2.reload, !insn.addr !42

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 1, 3, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i8** %.reg2mem, { 2, 0, 1 }
  uselistorder i8* %.reg2mem11, { 2, 0, 1 }
  uselistorder i64 -64, { 2, 0, 3, 1 }
  uselistorder i8 0, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 -128, { 1, 0 }
  uselistorder label %dec_label_pc_1303, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_133b:
  %0 = call i64 @function_bad(), !insn.addr !43
  %1 = call i64 @function_good(), !insn.addr !44
  ret i64 0, !insn.addr !45

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 7, 8, 2, 3, 9, 10, 12, 6, 4, 13, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1360:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !46

; uselistorder directives
  uselistorder i32 1, { 1, 14, 13, 6, 5, 4, 3, 2, 16, 15, 11, 10, 9, 8, 7, 0, 17, 12 }
}

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4164}
!7 = !{i64 4180}
!8 = !{i64 4223}
!9 = !{i64 4229}
!10 = !{i64 4280}
!11 = !{i64 4344}
!12 = !{i64 4356}
!13 = !{i64 4363}
!14 = !{i64 4366}
!15 = !{i64 4377}
!16 = !{i64 4379}
!17 = !{i64 4386}
!18 = !{i64 4391}
!19 = !{i64 4396}
!20 = !{i64 4404}
!21 = !{i64 4408}
!22 = !{i64 4420}
!23 = !{i64 4425}
!24 = !{i64 4430}
!25 = !{i64 4655}
!26 = !{i64 4700}
!27 = !{i64 4708}
!28 = !{i64 4710}
!29 = !{i64 4687}
!30 = !{i64 4716}
!31 = !{i64 4723}
!32 = !{i64 4730}
!33 = !{i64 4731}
!34 = !{i64 4736}
!35 = !{i64 4853}
!36 = !{i64 4895}
!37 = !{i64 4900}
!38 = !{i64 4902}
!39 = !{i64 4882}
!40 = !{i64 4908}
!41 = !{i64 4915}
!42 = !{i64 4922}
!43 = !{i64 4936}
!44 = !{i64 4946}
!45 = !{i64 4957}
!46 = !{i64 4972}
