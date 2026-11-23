source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [10 x i8] c"/tmp/jail\00"
@0 = external global i32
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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1090(i8* %path) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10a0(i8* %path) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10b0(i32 %fd) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @close(i32 %fd), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10c0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10d0(i32 %uid) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @seteuid(i32 %uid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4770, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c9:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !27
  %0 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), i32 64), !insn.addr !28
  %1 = icmp eq i32 %0, -1, !insn.addr !29
  store i32 -1, i32* %rax.0.in.reg2mem, !insn.addr !30
  br i1 %1, label %dec_label_pc_122b, label %dec_label_pc_1207, !insn.addr !30

dec_label_pc_1207:                                ; preds = %dec_label_pc_11c9
  %2 = call i32 @close(i32 %0), !insn.addr !31
  %3 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %4 = icmp eq i32 %3, 0, !insn.addr !33
  %5 = icmp eq i1 %4, false, !insn.addr !34
  store i32 %3, i32* %rax.0.in.reg2mem, !insn.addr !34
  br i1 %5, label %dec_label_pc_122b, label %dec_label_pc_1221, !insn.addr !34

dec_label_pc_1221:                                ; preds = %dec_label_pc_1207
  %6 = call i32 @seteuid(i32 0), !insn.addr !35
  store i32 %6, i32* %rax.0.in.reg2mem, !insn.addr !35
  br label %dec_label_pc_122b, !insn.addr !35

dec_label_pc_122b:                                ; preds = %dec_label_pc_1221, %dec_label_pc_1207, %dec_label_pc_11c9
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !36
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_122e:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !37
  %0 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), i32 64), !insn.addr !38
  %1 = icmp eq i32 %0, -1, !insn.addr !39
  store i32 -1, i32* %rax.0.in.reg2mem, !insn.addr !40
  br i1 %1, label %dec_label_pc_129f, label %dec_label_pc_126c, !insn.addr !40

dec_label_pc_126c:                                ; preds = %dec_label_pc_122e
  %2 = call i32 @close(i32 %0), !insn.addr !41
  %3 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %4 = icmp eq i32 %3, 0, !insn.addr !43
  %5 = icmp eq i1 %4, false, !insn.addr !44
  store i32 %3, i32* %rax.0.in.reg2mem, !insn.addr !44
  br i1 %5, label %dec_label_pc_129f, label %dec_label_pc_1286, !insn.addr !44

dec_label_pc_1286:                                ; preds = %dec_label_pc_126c
  %6 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !45
  %7 = call i32 @seteuid(i32 0), !insn.addr !46
  store i32 %7, i32* %rax.0.in.reg2mem, !insn.addr !46
  br label %dec_label_pc_129f, !insn.addr !46

dec_label_pc_129f:                                ; preds = %dec_label_pc_1286, %dec_label_pc_126c, %dec_label_pc_122e
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !47

; uselistorder directives
  uselistorder i32 (i32)* @seteuid, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder i32 (i32)* @close, { 1, 0, 2 }
  uselistorder i32 -1, { 0, 2, 1, 3 }
  uselistorder i32 (i8*, i32, ...)* @open, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), { 0, 2, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a2:
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = icmp slt i32 %0, 2, !insn.addr !49
  br i1 %1, label %dec_label_pc_12cf, label %dec_label_pc_12bb, !insn.addr !49

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12a2
  %2 = call i64 @function_bad(i64 0), !insn.addr !50
  %3 = call i64 @function_good(i64 0), !insn.addr !51
  br label %dec_label_pc_12cf, !insn.addr !51

dec_label_pc_12cf:                                ; preds = %dec_label_pc_12bb, %dec_label_pc_12a2
  ret i64 0, !insn.addr !52

; uselistorder directives
  uselistorder i64 0, { 1, 9, 10, 2, 3, 7, 8, 12, 4, 0, 13, 5, 6, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !53

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare i32 @seteuid(i32) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4553}
!28 = !{i64 4601}
!29 = !{i64 4609}
!30 = !{i64 4613}
!31 = !{i64 4620}
!32 = !{i64 4632}
!33 = !{i64 4637}
!34 = !{i64 4639}
!35 = !{i64 4646}
!36 = !{i64 4653}
!37 = !{i64 4654}
!38 = !{i64 4702}
!39 = !{i64 4710}
!40 = !{i64 4714}
!41 = !{i64 4721}
!42 = !{i64 4733}
!43 = !{i64 4738}
!44 = !{i64 4740}
!45 = !{i64 4752}
!46 = !{i64 4762}
!47 = !{i64 4769}
!48 = !{i64 4782}
!49 = !{i64 4793}
!50 = !{i64 4800}
!51 = !{i64 4810}
!52 = !{i64 4821}
!53 = !{i64 4836}
