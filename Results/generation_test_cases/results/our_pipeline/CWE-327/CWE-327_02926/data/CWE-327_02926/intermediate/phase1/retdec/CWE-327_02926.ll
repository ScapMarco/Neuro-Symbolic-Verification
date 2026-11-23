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
  %3 = call i32 @__libc_start_main(i64 4797, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @des_ecb_encrypt(i64* %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1149:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg2 to i64
  %2 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1166

dec_label_pc_1166:                                ; preds = %dec_label_pc_1166, %dec_label_pc_1149
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = add i64 %indvars.iv.reload, %2, !insn.addr !24
  %4 = inttoptr i64 %3 to i8*, !insn.addr !25
  %5 = load i8, i8* %4, align 1, !insn.addr !25
  %6 = trunc i64 %indvars.iv.reload to i32
  %7 = srem i32 %6, 8, !insn.addr !26
  %8 = sext i32 %7 to i64, !insn.addr !27
  %9 = add i64 %8, %0, !insn.addr !28
  %10 = inttoptr i64 %9 to i8*, !insn.addr !29
  %11 = load i8, i8* %10, align 1, !insn.addr !29
  %12 = add i64 %indvars.iv.reload, %1, !insn.addr !30
  %13 = xor i8 %11, %5
  %14 = inttoptr i64 %12 to i8*, !insn.addr !31
  store i8 %13, i8* %14, align 1, !insn.addr !31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !32
  br i1 %exitcond, label %dec_label_pc_11b4, label %dec_label_pc_1166, !insn.addr !32

dec_label_pc_11b4:                                ; preds = %dec_label_pc_1166
  ret i64 %12, !insn.addr !33

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11b8:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %0 = ptrtoint i64* %arg2 to i64
  %1 = trunc i64 %arg3 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11d5

dec_label_pc_11d5:                                ; preds = %dec_label_pc_11d5, %dec_label_pc_11b8
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !35
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !36
  %5 = inttoptr i64 %2 to i8*, !insn.addr !37
  store i8 %4, i8* %5, align 1, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !38
  br i1 %exitcond, label %dec_label_pc_11fc, label %dec_label_pc_11d5, !insn.addr !38

dec_label_pc_11fc:                                ; preds = %dec_label_pc_11d5
  ret i64 %2, !insn.addr !39

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1200:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-24 = alloca i64, align 8
  %stack_var_-32 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !41
  store i64 5208208757389214273, i64* %stack_var_-40, align 8, !insn.addr !42
  store i64 -1167088091436534766, i64* %stack_var_-32, align 8, !insn.addr !43
  %1 = call i64 @des_ecb_encrypt(i64* nonnull %stack_var_-40, i64* nonnull %stack_var_-24, i64* nonnull %stack_var_-32), !insn.addr !44
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %3 = icmp eq i64 %0, %2, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %3, label %dec_label_pc_1263, label %dec_label_pc_125e, !insn.addr !46

dec_label_pc_125e:                                ; preds = %dec_label_pc_1200
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_1263, !insn.addr !47

dec_label_pc_1263:                                ; preds = %dec_label_pc_125e, %dec_label_pc_1200
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1265:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-64 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !50
  store i64 5208208757389214273, i64* %stack_var_-64, align 8, !insn.addr !51
  %1 = call i64 @sha256(i64* nonnull %stack_var_-64, i64* nonnull %stack_var_-56, i64 8), !insn.addr !52
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %3 = icmp eq i64 %0, %2, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %3, label %dec_label_pc_12bb, label %dec_label_pc_12b6, !insn.addr !54

dec_label_pc_12b6:                                ; preds = %dec_label_pc_1265
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_12bb, !insn.addr !55

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12b6, %dec_label_pc_1265
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 8, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12bd:
  %0 = call i64 @function_bad(), !insn.addr !57
  %1 = call i64 @function_good(), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 2, 3, 8, 6, 4, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 8, 7, 2, 11, 10, 9, 3, 4, 5, 0, 12, 6 }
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
!24 = !{i64 4464}
!25 = !{i64 4467}
!26 = !{i64 4486}
!27 = !{i64 4490}
!28 = !{i64 4497}
!29 = !{i64 4500}
!30 = !{i64 4513}
!31 = !{i64 4520}
!32 = !{i64 4530}
!33 = !{i64 4535}
!34 = !{i64 4536}
!35 = !{i64 4586}
!36 = !{i64 4589}
!37 = !{i64 4592}
!38 = !{i64 4602}
!39 = !{i64 4607}
!40 = !{i64 4608}
!41 = !{i64 4620}
!42 = !{i64 4645}
!43 = !{i64 4659}
!44 = !{i64 4681}
!45 = !{i64 4691}
!46 = !{i64 4700}
!47 = !{i64 4702}
!48 = !{i64 4708}
!49 = !{i64 4709}
!50 = !{i64 4721}
!51 = !{i64 4746}
!52 = !{i64 4769}
!53 = !{i64 4779}
!54 = !{i64 4788}
!55 = !{i64 4790}
!56 = !{i64 4796}
!57 = !{i64 4810}
!58 = !{i64 4820}
!59 = !{i64 4831}
!60 = !{i64 4844}
