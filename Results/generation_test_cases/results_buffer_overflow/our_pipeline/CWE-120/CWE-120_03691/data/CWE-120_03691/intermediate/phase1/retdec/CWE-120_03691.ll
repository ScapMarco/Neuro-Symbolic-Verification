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
  %3 = call i32 @__libc_start_main(i64 4913, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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
  %.lcssa1.reg2mem = alloca i64, !insn.addr !23
  %storemerge2.reg2mem = alloca i32, !insn.addr !23
  %.reg2mem12 = alloca i8, !insn.addr !23
  %.reg2mem = alloca i8*, !insn.addr !23
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !24
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !25
  %2 = add i64 %0, -176, !insn.addr !26
  %3 = inttoptr i64 %2 to i8*, !insn.addr !26
  %4 = load i8, i8* %3, align 8, !insn.addr !26
  %5 = icmp eq i8 %4, 0, !insn.addr !27
  %6 = icmp eq i1 %5, false, !insn.addr !28
  %7 = add i64 %0, -64
  %8 = inttoptr i64 %7 to i8*
  store i8* %8, i8** %.reg2mem, !insn.addr !28
  store i8 %4, i8* %.reg2mem12, !insn.addr !28
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !28
  store i64 0, i64* %.lcssa1.reg2mem, !insn.addr !28
  store i8* %8, i8** %.lcssa.reg2mem, !insn.addr !28
  br i1 %6, label %dec_label_pc_123d, label %dec_label_pc_1268, !insn.addr !28

dec_label_pc_123d:                                ; preds = %dec_label_pc_1149, %dec_label_pc_123d
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload13 = load i8, i8* %.reg2mem12
  %.reload = load i8*, i8** %.reg2mem
  store i8 %.reload13, i8* %.reload, align 1, !insn.addr !29
  %9 = add i32 %storemerge2.reload, 1, !insn.addr !30
  %10 = sext i32 %9 to i64, !insn.addr !31
  %11 = add i64 %10, %0
  %12 = add i64 %11, -176, !insn.addr !26
  %13 = inttoptr i64 %12 to i8*, !insn.addr !26
  %14 = load i8, i8* %13, align 1, !insn.addr !26
  %15 = icmp eq i8 %14, 0, !insn.addr !27
  %16 = icmp eq i1 %15, false, !insn.addr !28
  %17 = add i64 %11, -64
  %18 = inttoptr i64 %17 to i8*
  store i8* %18, i8** %.reg2mem, !insn.addr !28
  store i8 %14, i8* %.reg2mem12, !insn.addr !28
  store i32 %9, i32* %storemerge2.reg2mem, !insn.addr !28
  store i64 %10, i64* %.lcssa1.reg2mem, !insn.addr !28
  store i8* %18, i8** %.lcssa.reg2mem, !insn.addr !28
  br i1 %16, label %dec_label_pc_123d, label %dec_label_pc_1268, !insn.addr !28

dec_label_pc_1268:                                ; preds = %dec_label_pc_123d, %dec_label_pc_1149
  %.lcssa.reload = load i8*, i8** %.lcssa.reg2mem
  %.lcssa1.reload = load i64, i64* %.lcssa1.reg2mem
  store i8 0, i8* %.lcssa.reload, align 1, !insn.addr !32
  ret i64 %.lcssa1.reload, !insn.addr !33

; uselistorder directives
  uselistorder i8** %.reg2mem, { 2, 0, 1 }
  uselistorder i8* %.reg2mem12, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64 -176, { 1, 0 }
  uselistorder label %dec_label_pc_123d, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1275:
  %.lcssa.reg2mem = alloca i8*, !insn.addr !34
  %.lcssa1.reg2mem = alloca i64, !insn.addr !34
  %storemerge2.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem12 = alloca i8, !insn.addr !34
  %.reg2mem = alloca i8*, !insn.addr !34
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !35
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !36
  %2 = add i64 %0, -128, !insn.addr !37
  %3 = inttoptr i64 %2 to i8*, !insn.addr !37
  %4 = load i8, i8* %3, align 8, !insn.addr !37
  %5 = icmp eq i8 %4, 0, !insn.addr !38
  %6 = icmp eq i1 %5, false, !insn.addr !39
  %7 = add i64 %0, -64
  %8 = inttoptr i64 %7 to i8*
  store i8* %8, i8** %.reg2mem, !insn.addr !39
  store i8 %4, i8* %.reg2mem12, !insn.addr !39
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !39
  store i64 0, i64* %.lcssa1.reg2mem, !insn.addr !39
  store i8* %8, i8** %.lcssa.reg2mem, !insn.addr !39
  br i1 %6, label %dec_label_pc_12ff, label %dec_label_pc_1324, !insn.addr !39

dec_label_pc_12ff:                                ; preds = %dec_label_pc_1275, %dec_label_pc_12ff
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload13 = load i8, i8* %.reg2mem12
  %.reload = load i8*, i8** %.reg2mem
  store i8 %.reload13, i8* %.reload, align 1, !insn.addr !40
  %9 = add i32 %storemerge2.reload, 1, !insn.addr !41
  %10 = sext i32 %9 to i64, !insn.addr !42
  %11 = add i64 %10, %0
  %12 = add i64 %11, -128, !insn.addr !37
  %13 = inttoptr i64 %12 to i8*, !insn.addr !37
  %14 = load i8, i8* %13, align 1, !insn.addr !37
  %15 = icmp eq i8 %14, 0, !insn.addr !38
  %16 = icmp eq i1 %15, false, !insn.addr !39
  %17 = add i64 %11, -64
  %18 = inttoptr i64 %17 to i8*
  store i8* %18, i8** %.reg2mem, !insn.addr !39
  store i8 %14, i8* %.reg2mem12, !insn.addr !39
  store i32 %9, i32* %storemerge2.reg2mem, !insn.addr !39
  store i64 %10, i64* %.lcssa1.reg2mem, !insn.addr !39
  store i8* %18, i8** %.lcssa.reg2mem, !insn.addr !39
  br i1 %16, label %dec_label_pc_12ff, label %dec_label_pc_1324, !insn.addr !39

dec_label_pc_1324:                                ; preds = %dec_label_pc_12ff, %dec_label_pc_1275
  %.lcssa.reload = load i8*, i8** %.lcssa.reg2mem
  %.lcssa1.reload = load i64, i64* %.lcssa1.reg2mem
  store i8 0, i8* %.lcssa.reload, align 1, !insn.addr !43
  ret i64 %.lcssa1.reload, !insn.addr !44

; uselistorder directives
  uselistorder i8** %.reg2mem, { 2, 0, 1 }
  uselistorder i8* %.reg2mem12, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64 -64, { 2, 0, 3, 1 }
  uselistorder i1 false, { 2, 0, 3, 1, 4 }
  uselistorder i8 0, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64 -128, { 1, 0 }
  uselistorder label %dec_label_pc_12ff, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1331:
  %0 = call i64 @function_bad(), !insn.addr !45
  %1 = call i64 @function_good(), !insn.addr !46
  ret i64 0, !insn.addr !47

; uselistorder directives
  uselistorder i64 0, { 3, 0, 5, 6, 1, 7, 8, 10, 4, 2, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1354:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !48

; uselistorder directives
  uselistorder i32 1, { 1, 18, 14, 13, 6, 5, 4, 3, 2, 19, 16, 15, 11, 10, 9, 8, 7, 0, 17, 12 }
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
!30 = !{i64 4691}
!31 = !{i64 4698}
!32 = !{i64 4717}
!33 = !{i64 4724}
!34 = !{i64 4725}
!35 = !{i64 4730}
!36 = !{i64 4849}
!37 = !{i64 4891}
!38 = !{i64 4896}
!39 = !{i64 4898}
!40 = !{i64 4878}
!41 = !{i64 4882}
!42 = !{i64 4889}
!43 = !{i64 4905}
!44 = !{i64 4912}
!45 = !{i64 4926}
!46 = !{i64 4936}
!47 = !{i64 4947}
!48 = !{i64 4960}
