source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [10 x i8] c"/tmp/jail\00"
@0 = external global i32
@global_var_3e8 = global i32 0
@1 = internal constant [2 x i8] c"/\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_200e = constant [2 x i8] c"/\00"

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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i8* %path) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i8* %path) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i32 %ruid, i32 %euid) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @setreuid(i32 %ruid, i32 %euid), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4594, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !25
  %0 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !26
  %1 = icmp eq i32 %0, 0, !insn.addr !27
  %2 = icmp eq i1 %1, false, !insn.addr !28
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !28
  br i1 %2, label %dec_label_pc_11b3, label %dec_label_pc_11a4, !insn.addr !28

dec_label_pc_11a4:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @setreuid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !29
  store i32 %3, i32* %rax.0.in.reg2mem, !insn.addr !29
  br label %dec_label_pc_11b3, !insn.addr !29

dec_label_pc_11b3:                                ; preds = %dec_label_pc_11a4, %dec_label_pc_1189
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !30
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_11b6:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !31
  %0 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %1 = icmp eq i32 %0, 0, !insn.addr !33
  %2 = icmp eq i1 %1, false, !insn.addr !34
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !34
  br i1 %2, label %dec_label_pc_11ef, label %dec_label_pc_11d1, !insn.addr !34

dec_label_pc_11d1:                                ; preds = %dec_label_pc_11b6
  %3 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !35
  %4 = call i32 @setreuid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !36
  store i32 %4, i32* %rax.0.in.reg2mem, !insn.addr !36
  br label %dec_label_pc_11ef, !insn.addr !36

dec_label_pc_11ef:                                ; preds = %dec_label_pc_11d1, %dec_label_pc_11b6
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !37

; uselistorder directives
  uselistorder i32 0, { 1, 2, 0 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11f2:
  %storemerge.reg2mem = alloca i64, !insn.addr !38
  %0 = trunc i64 %argc to i32, !insn.addr !39
  %1 = icmp sgt i32 %0, 1, !insn.addr !40
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !40
  br i1 %1, label %dec_label_pc_1212, label %dec_label_pc_122b, !insn.addr !40

dec_label_pc_1212:                                ; preds = %dec_label_pc_11f2
  %2 = call i64 @function_bad(), !insn.addr !41
  %3 = call i64 @function_good(), !insn.addr !42
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !43
  br label %dec_label_pc_122b, !insn.addr !43

dec_label_pc_122b:                                ; preds = %dec_label_pc_11f2, %dec_label_pc_1212
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !44

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 7, 8, 10, 4, 1, 11, 5, 6, 9 }
  uselistorder label %dec_label_pc_122b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1230:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !45

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @setreuid(i32, i32) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4507}
!27 = !{i64 4512}
!28 = !{i64 4514}
!29 = !{i64 4526}
!30 = !{i64 4533}
!31 = !{i64 4534}
!32 = !{i64 4552}
!33 = !{i64 4557}
!34 = !{i64 4559}
!35 = !{i64 4571}
!36 = !{i64 4586}
!37 = !{i64 4593}
!38 = !{i64 4594}
!39 = !{i64 4606}
!40 = !{i64 4617}
!41 = !{i64 4631}
!42 = !{i64 4641}
!43 = !{i64 4646}
!44 = !{i64 4652}
!45 = !{i64 4668}
