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
  %3 = call i32 @__libc_start_main(i64 4779, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1162

dec_label_pc_1162:                                ; preds = %dec_label_pc_1162, %dec_label_pc_1149
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %1, !insn.addr !24
  %3 = inttoptr i64 %2 to i8*, !insn.addr !25
  %4 = load i8, i8* %3, align 1, !insn.addr !25
  %5 = add i64 %indvars.iv.reload, %0, !insn.addr !26
  %6 = xor i8 %4, 85
  %7 = inttoptr i64 %5 to i8*, !insn.addr !27
  store i8 %6, i8* %7, align 1, !insn.addr !27
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !28
  br i1 %exitcond, label %dec_label_pc_118e, label %dec_label_pc_1162, !insn.addr !28

dec_label_pc_118e:                                ; preds = %dec_label_pc_1162
  ret i64 %5, !insn.addr !29

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1192:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11ab

dec_label_pc_11ab:                                ; preds = %dec_label_pc_11ab, %dec_label_pc_1192
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %1, !insn.addr !31
  %3 = inttoptr i64 %2 to i8*, !insn.addr !32
  %4 = load i8, i8* %3, align 1, !insn.addr !32
  %5 = add i64 %indvars.iv.reload, %0, !insn.addr !33
  %6 = xor i8 %4, -86, !insn.addr !34
  %7 = inttoptr i64 %5 to i8*, !insn.addr !35
  store i8 %6, i8* %7, align 1, !insn.addr !35
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_11d7, label %dec_label_pc_11ab, !insn.addr !36

dec_label_pc_11d7:                                ; preds = %dec_label_pc_11ab
  ret i64 %5, !insn.addr !37

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11db:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  store i64 8532478965287118195, i64* %stack_var_-40, align 8, !insn.addr !40
  %1 = call i64 @mdc2_init(i64* nonnull %stack_var_-40, i64* nonnull %stack_var_-56), !insn.addr !41
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %3 = icmp eq i64 %0, %2, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %3, label %dec_label_pc_1241, label %dec_label_pc_123c, !insn.addr !43

dec_label_pc_123c:                                ; preds = %dec_label_pc_11db
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1241, !insn.addr !44

dec_label_pc_1241:                                ; preds = %dec_label_pc_123c, %dec_label_pc_11db
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1243:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !47
  store i64 8532478965287118195, i64* %stack_var_-88, align 8, !insn.addr !48
  %1 = call i64 @sha256(i64* nonnull %stack_var_-88, i64* nonnull %stack_var_-56), !insn.addr !49
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %3 = icmp eq i64 %0, %2, !insn.addr !50
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %3, label %dec_label_pc_12a9, label %dec_label_pc_12a4, !insn.addr !51

dec_label_pc_12a4:                                ; preds = %dec_label_pc_1243
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_12a9, !insn.addr !52

dec_label_pc_12a9:                                ; preds = %dec_label_pc_12a4, %dec_label_pc_1243
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ab:
  %0 = call i64 @function_bad(), !insn.addr !54
  %1 = call i64 @function_good(), !insn.addr !55
  ret i64 0, !insn.addr !56

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 2, 3, 8, 6, 4, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 8, 7, 2, 10, 9, 3, 4, 5, 0, 11, 6 }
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
!24 = !{i64 4460}
!25 = !{i64 4463}
!26 = !{i64 4476}
!27 = !{i64 4482}
!28 = !{i64 4492}
!29 = !{i64 4497}
!30 = !{i64 4498}
!31 = !{i64 4533}
!32 = !{i64 4536}
!33 = !{i64 4549}
!34 = !{i64 4552}
!35 = !{i64 4555}
!36 = !{i64 4565}
!37 = !{i64 4570}
!38 = !{i64 4571}
!39 = !{i64 4583}
!40 = !{i64 4618}
!41 = !{i64 4647}
!42 = !{i64 4657}
!43 = !{i64 4666}
!44 = !{i64 4668}
!45 = !{i64 4674}
!46 = !{i64 4675}
!47 = !{i64 4687}
!48 = !{i64 4722}
!49 = !{i64 4751}
!50 = !{i64 4761}
!51 = !{i64 4770}
!52 = !{i64 4772}
!53 = !{i64 4778}
!54 = !{i64 4792}
!55 = !{i64 4802}
!56 = !{i64 4813}
!57 = !{i64 4828}
