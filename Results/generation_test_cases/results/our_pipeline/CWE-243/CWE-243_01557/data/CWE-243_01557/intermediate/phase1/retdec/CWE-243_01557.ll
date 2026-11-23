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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10a0(i8* %path) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(i8* %path) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @getgid(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i32 %gid) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i32 %uid) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4695, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %1 = call i32 @chroot(i8* %0), !insn.addr !28
  %2 = sext i32 %1 to i64, !insn.addr !28
  ret i64 %2, !insn.addr !29
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !30
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %1 = call i32 @chroot(i8* %0), !insn.addr !31
  %2 = icmp eq i32 %1, 0, !insn.addr !32
  %3 = icmp eq i1 %2, false, !insn.addr !33
  store i32 %1, i32* %rax.0.in.reg2mem, !insn.addr !33
  br i1 %3, label %dec_label_pc_1254, label %dec_label_pc_1229, !insn.addr !33

dec_label_pc_1229:                                ; preds = %dec_label_pc_1209
  %4 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %5 = icmp eq i32 %4, 0, !insn.addr !35
  %6 = icmp eq i1 %5, false, !insn.addr !36
  store i32 %4, i32* %rax.0.in.reg2mem, !insn.addr !36
  br i1 %6, label %dec_label_pc_1254, label %dec_label_pc_123c, !insn.addr !36

dec_label_pc_123c:                                ; preds = %dec_label_pc_1229
  %7 = call i32 @getuid(), !insn.addr !37
  %8 = call i32 @setuid(i32 %7), !insn.addr !38
  %9 = call i32 @getgid(), !insn.addr !39
  %10 = call i32 @setgid(i32 %9), !insn.addr !40
  store i32 %10, i32* %rax.0.in.reg2mem, !insn.addr !40
  br label %dec_label_pc_1254, !insn.addr !40

dec_label_pc_1254:                                ; preds = %dec_label_pc_123c, %dec_label_pc_1229, %dec_label_pc_1209
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !41

; uselistorder directives
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1257:
  %storemerge.reg2mem = alloca i64, !insn.addr !42
  %0 = trunc i64 %argc to i32, !insn.addr !43
  %1 = icmp sgt i32 %0, 1, !insn.addr !44
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !44
  br i1 %1, label %dec_label_pc_1277, label %dec_label_pc_12a2, !insn.addr !44

dec_label_pc_1277:                                ; preds = %dec_label_pc_1257
  %2 = ptrtoint i8** %argv to i64, !insn.addr !45
  %3 = add i64 %2, 8, !insn.addr !46
  %4 = inttoptr i64 %3 to i64*, !insn.addr !47
  %5 = load i64, i64* %4, align 8, !insn.addr !47
  %6 = call i64 @function_bad(i64 %5), !insn.addr !48
  %7 = load i64, i64* %4, align 8, !insn.addr !49
  %8 = call i64 @function_good(i64 %7), !insn.addr !50
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !51
  br label %dec_label_pc_12a2, !insn.addr !51

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1257, %dec_label_pc_1277
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 8, 4, 1, 9, 5, 6, 7 }
  uselistorder label %dec_label_pc_12a2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12a4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !53

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 3, 0, 6, 4 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4608}
!29 = !{i64 4616}
!30 = !{i64 4617}
!31 = !{i64 4640}
!32 = !{i64 4645}
!33 = !{i64 4647}
!34 = !{i64 4659}
!35 = !{i64 4664}
!36 = !{i64 4666}
!37 = !{i64 4668}
!38 = !{i64 4675}
!39 = !{i64 4680}
!40 = !{i64 4687}
!41 = !{i64 4694}
!42 = !{i64 4695}
!43 = !{i64 4707}
!44 = !{i64 4718}
!45 = !{i64 4727}
!46 = !{i64 4731}
!47 = !{i64 4735}
!48 = !{i64 4741}
!49 = !{i64 4754}
!50 = !{i64 4760}
!51 = !{i64 4765}
!52 = !{i64 4771}
!53 = !{i64 4784}
