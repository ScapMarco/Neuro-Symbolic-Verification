source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define void @function_1050() local_unnamed_addr {
dec_label_pc_1050:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1060:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !8
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !8
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !8
  %3 = call i32 @__libc_start_main(i64 4786, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @mdc2_init(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1149:
  %0 = alloca i64
  %storemerge12.reg2mem = alloca i32, !insn.addr !23
  %indvars.iv.next3.reg2mem = alloca i64, !insn.addr !23
  %.pre.reg2mem = alloca i8, !insn.addr !23
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = ptrtoint i64* %arg2 to i64
  %3 = bitcast i64* %rdi to i8*
  %4 = trunc i64 %1 to i8
  %5 = bitcast i64* %arg2 to i8*, !insn.addr !24
  store i8 %4, i8* %5, align 1, !insn.addr !24
  store i8 %4, i8* %.pre.reg2mem
  store i64 1, i64* %indvars.iv.next3.reg2mem
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_1162.dec_label_pc_1162_crit_edge

dec_label_pc_1162.dec_label_pc_1162_crit_edge:    ; preds = %dec_label_pc_1162.dec_label_pc_1162_crit_edge.dec_label_pc_1162.dec_label_pc_1162_crit_edge_crit_edge, %dec_label_pc_1149
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %indvars.iv.next3.reload = load i64, i64* %indvars.iv.next3.reg2mem
  %.pre.reload = load i8, i8* %.pre.reg2mem
  %6 = add nuw nsw i32 %storemerge12.reload, 1, !insn.addr !25
  %7 = add i64 %indvars.iv.next3.reload, %2, !insn.addr !26
  %8 = trunc i32 %6 to i8
  %9 = mul i8 %8, 17
  %10 = add i8 %9, %.pre.reload, !insn.addr !24
  %11 = inttoptr i64 %7 to i8*, !insn.addr !24
  store i8 %10, i8* %11, align 1, !insn.addr !24
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next3.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  br i1 %exitcond, label %dec_label_pc_1194, label %dec_label_pc_1162.dec_label_pc_1162_crit_edge.dec_label_pc_1162.dec_label_pc_1162_crit_edge_crit_edge, !insn.addr !27

dec_label_pc_1162.dec_label_pc_1162_crit_edge.dec_label_pc_1162.dec_label_pc_1162_crit_edge_crit_edge: ; preds = %dec_label_pc_1162.dec_label_pc_1162_crit_edge
  %.pre.pre = load i8, i8* %3, align 8
  store i8 %.pre.pre, i8* %.pre.reg2mem
  store i64 %indvars.iv.next, i64* %indvars.iv.next3.reg2mem
  store i32 %6, i32* %storemerge12.reg2mem
  br label %dec_label_pc_1162.dec_label_pc_1162_crit_edge

dec_label_pc_1194:                                ; preds = %dec_label_pc_1162.dec_label_pc_1162_crit_edge
  ret i64 %7, !insn.addr !28

; uselistorder directives
  uselistorder i64 %indvars.iv.next3.reload, { 1, 0 }
  uselistorder i8* %.pre.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next3.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge12.reg2mem, { 1, 0, 2 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1198:
  %0 = alloca i64
  %indvars.iv.next2.reg2mem = alloca i64, !insn.addr !29
  %.pre.reg2mem = alloca i8, !insn.addr !29
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = ptrtoint i64* %arg2 to i64
  %3 = bitcast i64* %rdi to i8*
  %4 = trunc i64 %1 to i8
  %5 = mul i8 %4, 7, !insn.addr !30
  %6 = bitcast i64* %arg2 to i8*, !insn.addr !31
  store i8 %5, i8* %6, align 1, !insn.addr !31
  store i8 %4, i8* %.pre.reg2mem
  store i64 1, i64* %indvars.iv.next2.reg2mem
  br label %dec_label_pc_11b1.dec_label_pc_11b1_crit_edge

dec_label_pc_11b1.dec_label_pc_11b1_crit_edge:    ; preds = %dec_label_pc_11b1.dec_label_pc_11b1_crit_edge.dec_label_pc_11b1.dec_label_pc_11b1_crit_edge_crit_edge, %dec_label_pc_1198
  %indvars.iv.next2.reload = load i64, i64* %indvars.iv.next2.reg2mem
  %.pre.reload = load i8, i8* %.pre.reg2mem
  %7 = mul i8 %.pre.reload, 7, !insn.addr !30
  %8 = add i64 %indvars.iv.next2.reload, %2, !insn.addr !32
  %9 = trunc i64 %indvars.iv.next2.reload to i8
  %10 = mul i8 %9, 23
  %11 = add i8 %10, %7, !insn.addr !33
  %12 = inttoptr i64 %8 to i8*, !insn.addr !31
  store i8 %11, i8* %12, align 1, !insn.addr !31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next2.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  br i1 %exitcond, label %dec_label_pc_11ec, label %dec_label_pc_11b1.dec_label_pc_11b1_crit_edge.dec_label_pc_11b1.dec_label_pc_11b1_crit_edge_crit_edge, !insn.addr !34

dec_label_pc_11b1.dec_label_pc_11b1_crit_edge.dec_label_pc_11b1.dec_label_pc_11b1_crit_edge_crit_edge: ; preds = %dec_label_pc_11b1.dec_label_pc_11b1_crit_edge
  %.pre.pre = load i8, i8* %3, align 8
  store i8 %.pre.pre, i8* %.pre.reg2mem
  store i64 %indvars.iv.next, i64* %indvars.iv.next2.reg2mem
  br label %dec_label_pc_11b1.dec_label_pc_11b1_crit_edge

dec_label_pc_11ec:                                ; preds = %dec_label_pc_11b1.dec_label_pc_11b1_crit_edge
  ret i64 %8, !insn.addr !35

; uselistorder directives
  uselistorder i64 %indvars.iv.next2.reload, { 2, 1, 0 }
  uselistorder i8* %.pre.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next2.reg2mem, { 1, 0, 2 }
  uselistorder i64 1, { 2, 0, 3, 1 }
  uselistorder i8 7, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11f0:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-55 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  store i64 8532478965287118195, i64* %stack_var_-55, align 8, !insn.addr !38
  %1 = call i64 @mdc2_init(i64* nonnull %stack_var_-55, i64* nonnull %stack_var_-40), !insn.addr !39
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %3 = icmp eq i64 %0, %2, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %3, label %dec_label_pc_124f, label %dec_label_pc_124a, !insn.addr !41

dec_label_pc_124a:                                ; preds = %dec_label_pc_11f0
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_124f, !insn.addr !42

dec_label_pc_124f:                                ; preds = %dec_label_pc_124a, %dec_label_pc_11f0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1251:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !46
  %1 = call i64 @sha256(i64* nonnull %stack_var_-71, i64* nonnull %stack_var_-56), !insn.addr !47
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %3 = icmp eq i64 %0, %2, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %3, label %dec_label_pc_12b0, label %dec_label_pc_12ab, !insn.addr !49

dec_label_pc_12ab:                                ; preds = %dec_label_pc_1251
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_12b0, !insn.addr !50

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_1251
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12b2:
  %0 = call i64 @function_bad(), !insn.addr !52
  %1 = call i64 @function_good(), !insn.addr !53
  ret i64 0, !insn.addr !54

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !55

; uselistorder directives
  uselistorder i32 1, { 3, 15, 14, 4, 17, 16, 5, 13, 7, 6, 2, 19, 12, 10, 9, 8, 1, 0, 18, 11 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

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
!24 = !{i64 4488}
!25 = !{i64 4490}
!26 = !{i64 4482}
!27 = !{i64 4498}
!28 = !{i64 4503}
!29 = !{i64 4504}
!30 = !{i64 4556}
!31 = !{i64 4576}
!32 = !{i64 4570}
!33 = !{i64 4573}
!34 = !{i64 4586}
!35 = !{i64 4591}
!36 = !{i64 4592}
!37 = !{i64 4604}
!38 = !{i64 4629}
!39 = !{i64 4661}
!40 = !{i64 4671}
!41 = !{i64 4680}
!42 = !{i64 4682}
!43 = !{i64 4688}
!44 = !{i64 4689}
!45 = !{i64 4701}
!46 = !{i64 4726}
!47 = !{i64 4758}
!48 = !{i64 4768}
!49 = !{i64 4777}
!50 = !{i64 4779}
!51 = !{i64 4785}
!52 = !{i64 4799}
!53 = !{i64 4809}
!54 = !{i64 4820}
!55 = !{i64 4836}
