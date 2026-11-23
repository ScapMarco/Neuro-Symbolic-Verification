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
  %3 = call i32 @__libc_start_main(i64 4774, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @rc2_set_key(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1149:
  %rax.0.reg2mem = alloca i64, !insn.addr !23
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %0 = trunc i64 %arg2 to i32
  %.off = add i32 %0, -5
  %1 = icmp ugt i32 %.off, 123
  br i1 %1, label %dec_label_pc_11a1, label %dec_label_pc_1170.preheader, !insn.addr !24

dec_label_pc_1170.preheader:                      ; preds = %dec_label_pc_1149
  %2 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1170

dec_label_pc_1170:                                ; preds = %dec_label_pc_1170.preheader, %dec_label_pc_1170
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = add i64 %indvars.iv.reload, %2, !insn.addr !25
  %4 = inttoptr i64 %3 to i8*, !insn.addr !26
  %5 = load i8, i8* %4, align 1, !insn.addr !26
  %6 = xor i8 %5, 85
  store i8 %6, i8* %4, align 1, !insn.addr !27
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !28
  store i64 %wide.trip.count, i64* %rax.0.reg2mem, !insn.addr !28
  br i1 %exitcond, label %dec_label_pc_11a1, label %dec_label_pc_1170, !insn.addr !28

dec_label_pc_11a1:                                ; preds = %dec_label_pc_1170, %dec_label_pc_1149
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !29

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1170, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11a3:
  %storemerge1.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %0 = ptrtoint i64* %arg3 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_11bf

dec_label_pc_11bf:                                ; preds = %dec_label_pc_11bf, %dec_label_pc_11a3
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %1 = add i64 %indvars.iv.reload, %0, !insn.addr !31
  %2 = trunc i32 %storemerge1.reload to i8
  %3 = add i8 %2, 1, !insn.addr !32
  %4 = inttoptr i64 %1 to i8*, !insn.addr !32
  store i8 %3, i8* %4, align 1, !insn.addr !32
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %5 = add nuw nsw i32 %storemerge1.reload, 1, !insn.addr !33
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !34
  store i32 %5, i32* %storemerge1.reg2mem, !insn.addr !34
  br i1 %exitcond, label %dec_label_pc_11e0, label %dec_label_pc_11bf, !insn.addr !34

dec_label_pc_11e0:                                ; preds = %dec_label_pc_11bf
  ret i64 %1, !insn.addr !35

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11e4:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  store i64 578437695752307201, i64* %stack_var_-40, align 8, !insn.addr !38
  %1 = call i64 @rc2_set_key(i64* nonnull %stack_var_-40, i64 16), !insn.addr !39
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %3 = icmp eq i64 %0, %2, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %3, label %dec_label_pc_1241, label %dec_label_pc_123c, !insn.addr !41

dec_label_pc_123c:                                ; preds = %dec_label_pc_11e4
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_1241, !insn.addr !42

dec_label_pc_1241:                                ; preds = %dec_label_pc_123c, %dec_label_pc_11e4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1243:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 578437695752307201, i64* %stack_var_-72, align 8, !insn.addr !46
  %1 = call i64 @sha256(i64* nonnull %stack_var_-72, i64 16, i64* nonnull %stack_var_-56), !insn.addr !47
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %3 = icmp eq i64 %0, %2, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %3, label %dec_label_pc_12a4, label %dec_label_pc_129f, !insn.addr !49

dec_label_pc_129f:                                ; preds = %dec_label_pc_1243
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_12a4, !insn.addr !50

dec_label_pc_12a4:                                ; preds = %dec_label_pc_129f, %dec_label_pc_1243
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a6:
  %0 = call i64 @function_bad(), !insn.addr !52
  %1 = call i64 @function_good(), !insn.addr !53
  ret i64 0, !insn.addr !54

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 2, 3, 8, 6, 4, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12cc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !55

; uselistorder directives
  uselistorder i32 1, { 1, 10, 9, 2, 11, 3, 13, 5, 4, 7, 6, 0, 12, 8 }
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
!24 = !{i64 4444}
!25 = !{i64 4474}
!26 = !{i64 4477}
!27 = !{i64 4496}
!28 = !{i64 4508}
!29 = !{i64 4514}
!30 = !{i64 4515}
!31 = !{i64 4558}
!32 = !{i64 4564}
!33 = !{i64 4566}
!34 = !{i64 4574}
!35 = !{i64 4579}
!36 = !{i64 4580}
!37 = !{i64 4592}
!38 = !{i64 4627}
!39 = !{i64 4647}
!40 = !{i64 4657}
!41 = !{i64 4666}
!42 = !{i64 4668}
!43 = !{i64 4674}
!44 = !{i64 4675}
!45 = !{i64 4687}
!46 = !{i64 4722}
!47 = !{i64 4746}
!48 = !{i64 4756}
!49 = !{i64 4765}
!50 = !{i64 4767}
!51 = !{i64 4773}
!52 = !{i64 4787}
!53 = !{i64 4797}
!54 = !{i64 4808}
!55 = !{i64 4824}
