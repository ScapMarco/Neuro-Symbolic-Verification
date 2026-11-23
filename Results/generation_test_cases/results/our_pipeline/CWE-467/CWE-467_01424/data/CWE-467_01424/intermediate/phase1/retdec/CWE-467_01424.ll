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
  %3 = call i32 @__libc_start_main(i64 4683, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1149:
  %rax.0.reg2mem = alloca i64, !insn.addr !23
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !24
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !25
  %2 = icmp eq i64 %0, %1, !insn.addr !25
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !26
  br i1 %2, label %dec_label_pc_119c, label %dec_label_pc_1197, !insn.addr !26

dec_label_pc_1197:                                ; preds = %dec_label_pc_1149
  call void @__stack_chk_fail(), !insn.addr !27
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !27
  br label %dec_label_pc_119c, !insn.addr !27

dec_label_pc_119c:                                ; preds = %dec_label_pc_1197, %dec_label_pc_1149
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !28
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_119e:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %2 = icmp eq i64 %0, %1, !insn.addr !31
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !32
  br i1 %2, label %dec_label_pc_1245, label %dec_label_pc_1240, !insn.addr !32

dec_label_pc_1240:                                ; preds = %dec_label_pc_119e
  call void @__stack_chk_fail(), !insn.addr !33
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !33
  br label %dec_label_pc_1245, !insn.addr !33

dec_label_pc_1245:                                ; preds = %dec_label_pc_1240, %dec_label_pc_119e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !34

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_124b:
  %storemerge.reg2mem = alloca i64, !insn.addr !35
  %0 = trunc i64 %argc to i32, !insn.addr !36
  %1 = icmp sgt i32 %0, 1, !insn.addr !37
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !37
  br i1 %1, label %dec_label_pc_126b, label %dec_label_pc_1296, !insn.addr !37

dec_label_pc_126b:                                ; preds = %dec_label_pc_124b
  %2 = ptrtoint i8** %argv to i64, !insn.addr !38
  %3 = add i64 %2, 8, !insn.addr !39
  %4 = inttoptr i64 %3 to i64*, !insn.addr !40
  %5 = load i64, i64* %4, align 8, !insn.addr !40
  %6 = call i64 @function_bad(i64 %5), !insn.addr !41
  %7 = load i64, i64* %4, align 8, !insn.addr !42
  %8 = call i64 @function_good(i64 %7), !insn.addr !43
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !44
  br label %dec_label_pc_1296, !insn.addr !44

dec_label_pc_1296:                                ; preds = %dec_label_pc_124b, %dec_label_pc_126b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_1296, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1298:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !46

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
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
!24 = !{i64 4447}
!25 = !{i64 4492}
!26 = !{i64 4501}
!27 = !{i64 4503}
!28 = !{i64 4509}
!29 = !{i64 4510}
!30 = !{i64 4533}
!31 = !{i64 4661}
!32 = !{i64 4670}
!33 = !{i64 4672}
!34 = !{i64 4682}
!35 = !{i64 4683}
!36 = !{i64 4695}
!37 = !{i64 4706}
!38 = !{i64 4715}
!39 = !{i64 4719}
!40 = !{i64 4723}
!41 = !{i64 4729}
!42 = !{i64 4742}
!43 = !{i64 4748}
!44 = !{i64 4753}
!45 = !{i64 4759}
!46 = !{i64 4772}
