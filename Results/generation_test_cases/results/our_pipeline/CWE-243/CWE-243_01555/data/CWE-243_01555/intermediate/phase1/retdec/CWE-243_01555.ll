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

define i32 @function_10b0(i8* %path, i32 %mode) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @mkdir(i8* %path, i32 %mode), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i32 %ruid, i32 %euid, i32 %suid) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @setresuid(i32 %ruid, i32 %euid, i32 %suid), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i8* %path) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i32 %fd) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @close(i32 %fd), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4804, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %rax.0.in.reg2mem = alloca i64, !insn.addr !28
  %0 = call i32 @mkdir(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), i32 493), !insn.addr !29
  %1 = icmp eq i32 %0, -1, !insn.addr !30
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !31
  br i1 %1, label %dec_label_pc_1249, label %dec_label_pc_1219, !insn.addr !31

dec_label_pc_1219:                                ; preds = %dec_label_pc_11e9
  %2 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %3 = icmp eq i32 %2, -1, !insn.addr !33
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !34
  br i1 %3, label %dec_label_pc_1249, label %dec_label_pc_122a, !insn.addr !34

dec_label_pc_122a:                                ; preds = %dec_label_pc_1219
  %4 = call i32 @setresuid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !35
  %phitmp = sext i32 %4 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !36
  br label %dec_label_pc_1249, !insn.addr !36

dec_label_pc_1249:                                ; preds = %dec_label_pc_1219, %dec_label_pc_11e9, %dec_label_pc_122a
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !37

; uselistorder directives
  uselistorder label %dec_label_pc_1249, { 2, 0, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_124b:
  %rax.0.in.reg2mem = alloca i64, !insn.addr !38
  %0 = call i32 @mkdir(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), i32 493), !insn.addr !39
  %1 = icmp eq i32 %0, -1, !insn.addr !40
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !41
  br i1 %1, label %dec_label_pc_12c2, label %dec_label_pc_127b, !insn.addr !41

dec_label_pc_127b:                                ; preds = %dec_label_pc_124b
  %2 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %3 = icmp eq i32 %2, -1, !insn.addr !43
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !44
  br i1 %3, label %dec_label_pc_12c2, label %dec_label_pc_128c, !insn.addr !44

dec_label_pc_128c:                                ; preds = %dec_label_pc_127b
  %4 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !45
  %5 = icmp eq i32 %4, -1, !insn.addr !46
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !47
  br i1 %5, label %dec_label_pc_12c2, label %dec_label_pc_12a0, !insn.addr !47

dec_label_pc_12a0:                                ; preds = %dec_label_pc_128c
  %6 = call i32 @setresuid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !48
  %phitmp = sext i32 %6 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !49
  br label %dec_label_pc_12c2, !insn.addr !49

dec_label_pc_12c2:                                ; preds = %dec_label_pc_128c, %dec_label_pc_127b, %dec_label_pc_124b, %dec_label_pc_12a0
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !50

; uselistorder directives
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder i32 (i8*, i32)* @mkdir, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_12c2, { 3, 0, 1, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c4:
  %storemerge.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp sgt i32 %0, 1, !insn.addr !53
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_12e4, label %dec_label_pc_1327, !insn.addr !53

dec_label_pc_12e4:                                ; preds = %dec_label_pc_12c4
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !56
  %5 = load i64, i64* %4, align 8, !insn.addr !56
  %6 = inttoptr i64 %5 to i8*, !insn.addr !57
  %7 = call i32 (i8*, i32, ...) @open(i8* %6, i32 0), !insn.addr !57
  %8 = zext i32 %7 to i64, !insn.addr !58
  %9 = call i64 @function_bad(i64 %8), !insn.addr !59
  %10 = call i64 @function_good(i64 %8), !insn.addr !60
  %11 = call i32 @close(i32 %7), !insn.addr !61
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_1327, !insn.addr !62

dec_label_pc_1327:                                ; preds = %dec_label_pc_12c4, %dec_label_pc_12e4
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 7, 8, 10, 4, 1, 11, 5, 6, 9 }
  uselistorder label %dec_label_pc_1327, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_132c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @mkdir(i8*, i32) local_unnamed_addr

declare i32 @setresuid(i32, i32, i32) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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
!29 = !{i64 4623}
!30 = !{i64 4628}
!31 = !{i64 4631}
!32 = !{i64 4640}
!33 = !{i64 4645}
!34 = !{i64 4648}
!35 = !{i64 4670}
!36 = !{i64 4675}
!37 = !{i64 4682}
!38 = !{i64 4683}
!39 = !{i64 4721}
!40 = !{i64 4726}
!41 = !{i64 4729}
!42 = !{i64 4738}
!43 = !{i64 4743}
!44 = !{i64 4746}
!45 = !{i64 4758}
!46 = !{i64 4763}
!47 = !{i64 4766}
!48 = !{i64 4788}
!49 = !{i64 4793}
!50 = !{i64 4803}
!51 = !{i64 4804}
!52 = !{i64 4816}
!53 = !{i64 4827}
!54 = !{i64 4836}
!55 = !{i64 4840}
!56 = !{i64 4844}
!57 = !{i64 4860}
!58 = !{i64 4871}
!59 = !{i64 4873}
!60 = !{i64 4883}
!61 = !{i64 4893}
!62 = !{i64 4898}
!63 = !{i64 4904}
!64 = !{i64 4920}
