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
  %3 = call i32 @__libc_start_main(i64 5048, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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
  %.pre-phi.reg2mem = alloca i64, !insn.addr !23
  %storemerge1.reg2mem = alloca i32, !insn.addr !23
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !24
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !25
  store i64 0, i64* %stack_var_-72, align 8, !insn.addr !26
  %2 = add i64 %0, -64
  %3 = add i64 %0, -176, !insn.addr !27
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_1241

dec_label_pc_1241:                                ; preds = %dec_label_pc_1149, %dec_label_pc_1252
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %4 = sext i32 %storemerge1.reload to i64
  %5 = add i64 %3, %4, !insn.addr !27
  %6 = inttoptr i64 %5 to i8*, !insn.addr !27
  %7 = load i8, i8* %6, align 1, !insn.addr !27
  %8 = icmp eq i8 %7, 0, !insn.addr !28
  store i64 %4, i64* %.pre-phi.reg2mem, !insn.addr !29
  br i1 %8, label %dec_label_pc_1275, label %dec_label_pc_1252, !insn.addr !29

dec_label_pc_1252:                                ; preds = %dec_label_pc_1241
  %9 = add i64 %2, %4, !insn.addr !30
  %10 = inttoptr i64 %9 to i8*, !insn.addr !30
  store i8 %7, i8* %10, align 1, !insn.addr !30
  %11 = add nuw i32 %storemerge1.reload, 1, !insn.addr !31
  %12 = icmp ult i32 %11, 100, !insn.addr !32
  store i32 %11, i32* %storemerge1.reg2mem, !insn.addr !32
  store i64 100, i64* %.pre-phi.reg2mem, !insn.addr !32
  br i1 %12, label %dec_label_pc_1241, label %dec_label_pc_1275, !insn.addr !32

dec_label_pc_1275:                                ; preds = %dec_label_pc_1252, %dec_label_pc_1241
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %13 = add i64 %.pre-phi.reload, %2, !insn.addr !33
  %14 = inttoptr i64 %13 to i8*, !insn.addr !33
  store i8 0, i8* %14, align 1, !insn.addr !33
  ret i64 %.pre-phi.reload, !insn.addr !34

; uselistorder directives
  uselistorder i64 %4, { 1, 0, 2 }
  uselistorder i64 %2, { 1, 0 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1241, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1282:
  %.pre-phi.reg2mem = alloca i64, !insn.addr !35
  %storemerge1.reg2mem = alloca i32, !insn.addr !35
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !36
  %1 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !37
  store i64 0, i64* %stack_var_-72, align 8, !insn.addr !38
  %2 = add i64 %0, -64
  %3 = add i64 %0, -176, !insn.addr !39
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_139a

dec_label_pc_137a:                                ; preds = %dec_label_pc_139a
  %4 = add i64 %2, %8, !insn.addr !40
  %5 = inttoptr i64 %4 to i8*, !insn.addr !40
  store i8 %11, i8* %5, align 1, !insn.addr !40
  %6 = add nuw i32 %storemerge1.reload, 1, !insn.addr !41
  %7 = icmp ugt i32 %storemerge1.reload, 47, !insn.addr !42
  store i32 %6, i32* %storemerge1.reg2mem, !insn.addr !42
  br i1 %7, label %dec_label_pc_137a.dec_label_pc_13ab_crit_edge, label %dec_label_pc_139a, !insn.addr !42

dec_label_pc_137a.dec_label_pc_13ab_crit_edge:    ; preds = %dec_label_pc_137a
  %.pre = sext i32 %6 to i64, !insn.addr !43
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_13ab

dec_label_pc_139a:                                ; preds = %dec_label_pc_1282, %dec_label_pc_137a
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %8 = sext i32 %storemerge1.reload to i64
  %9 = add i64 %3, %8, !insn.addr !39
  %10 = inttoptr i64 %9 to i8*, !insn.addr !39
  %11 = load i8, i8* %10, align 1, !insn.addr !39
  %12 = icmp eq i8 %11, 0, !insn.addr !44
  %13 = icmp eq i1 %12, false, !insn.addr !45
  store i64 %8, i64* %.pre-phi.reg2mem, !insn.addr !45
  br i1 %13, label %dec_label_pc_137a, label %dec_label_pc_13ab, !insn.addr !45

dec_label_pc_13ab:                                ; preds = %dec_label_pc_139a, %dec_label_pc_137a.dec_label_pc_13ab_crit_edge
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %14 = add i64 %.pre-phi.reload, %2, !insn.addr !46
  %15 = inttoptr i64 %14 to i8*, !insn.addr !46
  store i8 0, i8* %15, align 1, !insn.addr !46
  ret i64 %.pre-phi.reload, !insn.addr !47

; uselistorder directives
  uselistorder i8 %11, { 1, 0 }
  uselistorder i64 %8, { 0, 2, 1 }
  uselistorder i32 %storemerge1.reload, { 1, 0, 2 }
  uselistorder i32 %6, { 1, 0 }
  uselistorder i64 %2, { 1, 0 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_139a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13b8:
  %0 = call i64 @function_bad(), !insn.addr !48
  %1 = call i64 @function_good(), !insn.addr !49
  ret i64 0, !insn.addr !50

; uselistorder directives
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 10, 2, 0, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13dc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !51

; uselistorder directives
  uselistorder i32 1, { 1, 12, 8, 7, 3, 2, 13, 10, 9, 5, 4, 0, 11, 6 }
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
!26 = !{i64 4660}
!27 = !{i64 4678}
!28 = !{i64 4686}
!29 = !{i64 4688}
!30 = !{i64 4708}
!31 = !{i64 4712}
!32 = !{i64 4720}
!33 = !{i64 4730}
!34 = !{i64 4737}
!35 = !{i64 4738}
!36 = !{i64 4743}
!37 = !{i64 4968}
!38 = !{i64 4973}
!39 = !{i64 5023}
!40 = !{i64 5004}
!41 = !{i64 5008}
!42 = !{i64 5016}
!43 = !{i64 5038}
!44 = !{i64 5031}
!45 = !{i64 5033}
!46 = !{i64 5040}
!47 = !{i64 5047}
!48 = !{i64 5061}
!49 = !{i64 5071}
!50 = !{i64 5082}
!51 = !{i64 5096}
