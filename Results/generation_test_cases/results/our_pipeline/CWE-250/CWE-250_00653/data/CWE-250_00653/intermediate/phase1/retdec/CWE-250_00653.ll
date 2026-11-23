source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [12 x i8] c"/etc/passwd\00"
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

define i32 @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @getuid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @geteuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i32 %fd) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @close(i32 %fd), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !11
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
  %3 = call i32 @__libc_start_main(i64 4771, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %rax.0.in.reg2mem = alloca i32, !insn.addr !28
  %0 = call i32 @geteuid(), !insn.addr !29
  %1 = icmp eq i32 %0, 0, !insn.addr !30
  %2 = icmp eq i1 %1, false, !insn.addr !31
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !31
  br i1 %2, label %dec_label_pc_123a, label %dec_label_pc_1202, !insn.addr !31

dec_label_pc_1202:                                ; preds = %dec_label_pc_11e9
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %4 = call i32 @chroot(i8* %3), !insn.addr !32
  %5 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !33
  %6 = icmp eq i32 %5, -1, !insn.addr !34
  store i32 -1, i32* %rax.0.in.reg2mem, !insn.addr !35
  br i1 %6, label %dec_label_pc_123a, label %dec_label_pc_1230, !insn.addr !35

dec_label_pc_1230:                                ; preds = %dec_label_pc_1202
  %7 = call i32 @close(i32 %5), !insn.addr !36
  store i32 %7, i32* %rax.0.in.reg2mem, !insn.addr !36
  br label %dec_label_pc_123a, !insn.addr !36

dec_label_pc_123a:                                ; preds = %dec_label_pc_1230, %dec_label_pc_1202, %dec_label_pc_11e9
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !37
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_123d:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !38
  %0 = call i32 @geteuid(), !insn.addr !39
  %1 = icmp eq i32 %0, 0, !insn.addr !40
  %2 = icmp eq i1 %1, false, !insn.addr !41
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !41
  br i1 %2, label %dec_label_pc_12a1, label %dec_label_pc_1256, !insn.addr !41

dec_label_pc_1256:                                ; preds = %dec_label_pc_123d
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %4 = call i32 @chroot(i8* %3), !insn.addr !42
  %5 = call i32 @getuid(), !insn.addr !43
  %6 = call i32 @setuid(i32 %5), !insn.addr !44
  %7 = icmp eq i32 %6, 0, !insn.addr !45
  %8 = icmp eq i1 %7, false, !insn.addr !46
  store i32 %6, i32* %rax.0.in.reg2mem, !insn.addr !46
  br i1 %8, label %dec_label_pc_12a1, label %dec_label_pc_1272, !insn.addr !46

dec_label_pc_1272:                                ; preds = %dec_label_pc_1256
  %9 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !47
  %10 = icmp eq i32 %9, -1, !insn.addr !48
  store i32 -1, i32* %rax.0.in.reg2mem, !insn.addr !49
  br i1 %10, label %dec_label_pc_12a1, label %dec_label_pc_1294, !insn.addr !49

dec_label_pc_1294:                                ; preds = %dec_label_pc_1272
  %11 = call i32 @close(i32 %9), !insn.addr !50
  store i32 %11, i32* %rax.0.in.reg2mem, !insn.addr !51
  br label %dec_label_pc_12a1, !insn.addr !51

dec_label_pc_12a1:                                ; preds = %dec_label_pc_1256, %dec_label_pc_1294, %dec_label_pc_1272, %dec_label_pc_123d
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !52

; uselistorder directives
  uselistorder i32 (i32)* @close, { 1, 0, 2 }
  uselistorder i32 -1, { 0, 2, 1, 3 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 3, 1, 4 }
  uselistorder i32 ()* @geteuid, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12a1, { 1, 2, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a3:
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp sgt i32 %0, 1, !insn.addr !55
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br i1 %1, label %dec_label_pc_12c3, label %dec_label_pc_12ee, !insn.addr !55

dec_label_pc_12c3:                                ; preds = %dec_label_pc_12a3
  %2 = ptrtoint i8** %argv to i64, !insn.addr !56
  %3 = add i64 %2, 8, !insn.addr !57
  %4 = inttoptr i64 %3 to i64*, !insn.addr !58
  %5 = load i64, i64* %4, align 8, !insn.addr !58
  %6 = call i64 @function_bad(i64 %5), !insn.addr !59
  %7 = load i64, i64* %4, align 8, !insn.addr !60
  %8 = call i64 @function_good(i64 %7), !insn.addr !61
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_12ee, !insn.addr !62

dec_label_pc_12ee:                                ; preds = %dec_label_pc_12a3, %dec_label_pc_12c3
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 6, 2, 1, 7, 5 }
  uselistorder label %dec_label_pc_12ee, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @geteuid() local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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
!28 = !{i64 4585}
!29 = !{i64 4601}
!30 = !{i64 4606}
!31 = !{i64 4608}
!32 = !{i64 4617}
!33 = !{i64 4642}
!34 = !{i64 4650}
!35 = !{i64 4654}
!36 = !{i64 4661}
!37 = !{i64 4668}
!38 = !{i64 4669}
!39 = !{i64 4685}
!40 = !{i64 4690}
!41 = !{i64 4692}
!42 = !{i64 4701}
!43 = !{i64 4706}
!44 = !{i64 4713}
!45 = !{i64 4718}
!46 = !{i64 4720}
!47 = !{i64 4742}
!48 = !{i64 4750}
!49 = !{i64 4754}
!50 = !{i64 4761}
!51 = !{i64 4766}
!52 = !{i64 4770}
!53 = !{i64 4771}
!54 = !{i64 4783}
!55 = !{i64 4794}
!56 = !{i64 4803}
!57 = !{i64 4807}
!58 = !{i64 4811}
!59 = !{i64 4817}
!60 = !{i64 4830}
!61 = !{i64 4836}
!62 = !{i64 4841}
!63 = !{i64 4847}
!64 = !{i64 4860}
