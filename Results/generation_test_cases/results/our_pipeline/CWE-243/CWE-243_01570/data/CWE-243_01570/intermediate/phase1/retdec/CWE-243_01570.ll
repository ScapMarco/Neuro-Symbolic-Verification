source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = external global i32
@1 = internal constant [2 x i8] c"/\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"/\00"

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

define i32 @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10c0(i32 %status) local_unnamed_addr {
dec_label_pc_10c0:
  call void @exit(i32 %status), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_10d0(i32 %uid) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4698, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %1 = call i32 @chroot(i8* %0), !insn.addr !27
  %2 = icmp eq i32 %1, 0, !insn.addr !28
  br i1 %2, label %dec_label_pc_11f3, label %dec_label_pc_11e9, !insn.addr !29

dec_label_pc_11e9:                                ; preds = %dec_label_pc_11c9
  call void @exit(i32 1), !insn.addr !30
  unreachable, !insn.addr !30

dec_label_pc_11f3:                                ; preds = %dec_label_pc_11c9
  ret i64 0, !insn.addr !31
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11f6:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %1 = call i32 @chroot(i8* %0), !insn.addr !32
  %2 = icmp eq i32 %1, 0, !insn.addr !33
  br i1 %2, label %dec_label_pc_1220, label %dec_label_pc_1216, !insn.addr !34

dec_label_pc_1216:                                ; preds = %dec_label_pc_11f6
  call void @exit(i32 1), !insn.addr !35
  unreachable, !insn.addr !35

dec_label_pc_1220:                                ; preds = %dec_label_pc_11f6
  %3 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !36
  %4 = icmp eq i32 %3, 0, !insn.addr !37
  br i1 %4, label %dec_label_pc_123d, label %dec_label_pc_1233, !insn.addr !38

dec_label_pc_1233:                                ; preds = %dec_label_pc_1220
  call void @exit(i32 1), !insn.addr !39
  unreachable, !insn.addr !39

dec_label_pc_123d:                                ; preds = %dec_label_pc_1220
  %5 = call i32 @getuid(), !insn.addr !40
  %6 = call i32 @setuid(i32 %5), !insn.addr !41
  %7 = icmp eq i32 %6, 0, !insn.addr !42
  br i1 %7, label %dec_label_pc_1257, label %dec_label_pc_124d, !insn.addr !43

dec_label_pc_124d:                                ; preds = %dec_label_pc_123d
  call void @exit(i32 1), !insn.addr !44
  unreachable, !insn.addr !44

dec_label_pc_1257:                                ; preds = %dec_label_pc_123d
  ret i64 0, !insn.addr !45

; uselistorder directives
  uselistorder void (i32)* @exit, { 3, 2, 1, 0, 4 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_125a:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp sgt i32 %0, 1, !insn.addr !48
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_127a, label %dec_label_pc_12a5, !insn.addr !48

dec_label_pc_127a:                                ; preds = %dec_label_pc_125a
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = call i64 @function_bad(i64 %5), !insn.addr !52
  %7 = load i64, i64* %4, align 8, !insn.addr !53
  %8 = call i64 @function_good(i64 %7), !insn.addr !54
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !55
  br label %dec_label_pc_12a5, !insn.addr !55

dec_label_pc_12a5:                                ; preds = %dec_label_pc_125a, %dec_label_pc_127a
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !56

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 4, 5, 10, 6, 1, 11, 7, 8, 9 }
  uselistorder label %dec_label_pc_12a5, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 4, 5, 6, 7, 0, 9, 3 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!27 = !{i64 4576}
!28 = !{i64 4581}
!29 = !{i64 4583}
!30 = !{i64 4590}
!31 = !{i64 4597}
!32 = !{i64 4621}
!33 = !{i64 4626}
!34 = !{i64 4628}
!35 = !{i64 4635}
!36 = !{i64 4650}
!37 = !{i64 4655}
!38 = !{i64 4657}
!39 = !{i64 4664}
!40 = !{i64 4669}
!41 = !{i64 4676}
!42 = !{i64 4681}
!43 = !{i64 4683}
!44 = !{i64 4690}
!45 = !{i64 4697}
!46 = !{i64 4698}
!47 = !{i64 4710}
!48 = !{i64 4721}
!49 = !{i64 4730}
!50 = !{i64 4734}
!51 = !{i64 4738}
!52 = !{i64 4744}
!53 = !{i64 4757}
!54 = !{i64 4763}
!55 = !{i64 4768}
!56 = !{i64 4774}
!57 = !{i64 4788}
