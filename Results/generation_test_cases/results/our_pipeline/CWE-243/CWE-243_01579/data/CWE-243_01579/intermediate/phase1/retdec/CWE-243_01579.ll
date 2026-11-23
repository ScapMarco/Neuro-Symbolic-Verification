source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [10 x i8] c"/tmp/jail\00"
@global_var_2010 = constant [10 x i8] c"/dev/null\00"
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

define i32 @function_10c0(i8* %path) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !9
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
  %0 = call i32 @seteuid(i32 %uid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4794, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  br i1 %1, label %dec_label_pc_1244, label %dec_label_pc_1219, !insn.addr !31

dec_label_pc_1219:                                ; preds = %dec_label_pc_11e9
  %2 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %3 = icmp eq i32 %2, -1, !insn.addr !33
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !34
  br i1 %3, label %dec_label_pc_1244, label %dec_label_pc_122a, !insn.addr !34

dec_label_pc_122a:                                ; preds = %dec_label_pc_1219
  %4 = call i32 @seteuid(i32 0), !insn.addr !35
  %5 = trunc i64 %arg1 to i32, !insn.addr !36
  %6 = call i32 @close(i32 %5), !insn.addr !37
  %phitmp = sext i32 %6 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !38
  br label %dec_label_pc_1244, !insn.addr !38

dec_label_pc_1244:                                ; preds = %dec_label_pc_1219, %dec_label_pc_11e9, %dec_label_pc_122a
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !39

; uselistorder directives
  uselistorder label %dec_label_pc_1244, { 2, 0, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1246:
  %rax.0.in.reg2mem = alloca i64, !insn.addr !40
  %0 = call i32 @mkdir(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), i32 493), !insn.addr !41
  %1 = icmp eq i32 %0, -1, !insn.addr !42
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !43
  br i1 %1, label %dec_label_pc_12b8, label %dec_label_pc_1276, !insn.addr !43

dec_label_pc_1276:                                ; preds = %dec_label_pc_1246
  %2 = call i32 @chroot(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !44
  %3 = icmp eq i32 %2, -1, !insn.addr !45
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !46
  br i1 %3, label %dec_label_pc_12b8, label %dec_label_pc_1287, !insn.addr !46

dec_label_pc_1287:                                ; preds = %dec_label_pc_1276
  %4 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !47
  %5 = icmp eq i32 %4, -1, !insn.addr !48
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !49
  br i1 %5, label %dec_label_pc_12b8, label %dec_label_pc_129b, !insn.addr !49

dec_label_pc_129b:                                ; preds = %dec_label_pc_1287
  %6 = call i32 @seteuid(i32 0), !insn.addr !50
  %7 = trunc i64 %arg1 to i32, !insn.addr !51
  %8 = call i32 @close(i32 %7), !insn.addr !52
  %phitmp = sext i32 %8 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !53
  br label %dec_label_pc_12b8, !insn.addr !53

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1287, %dec_label_pc_1276, %dec_label_pc_1246, %dec_label_pc_129b
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !54

; uselistorder directives
  uselistorder i32 (i32)* @close, { 1, 0, 2 }
  uselistorder i32 (i32)* @seteuid, { 1, 0, 2 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder i32 (i8*, i32)* @mkdir, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0), { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_12b8, { 3, 0, 1, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ba:
  %0 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2010, i64 0, i64 0), i32 0), !insn.addr !55
  %1 = zext i32 %0 to i64, !insn.addr !56
  %2 = call i64 @function_bad(i64 %1), !insn.addr !57
  %3 = call i64 @function_good(i64 %1), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64 0, { 1, 7, 8, 2, 3, 9, 10, 12, 4, 0, 13, 5, 6, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @mkdir(i8*, i32) local_unnamed_addr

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
!35 = !{i64 4655}
!36 = !{i64 4660}
!37 = !{i64 4665}
!38 = !{i64 4670}
!39 = !{i64 4677}
!40 = !{i64 4678}
!41 = !{i64 4716}
!42 = !{i64 4721}
!43 = !{i64 4724}
!44 = !{i64 4733}
!45 = !{i64 4738}
!46 = !{i64 4741}
!47 = !{i64 4753}
!48 = !{i64 4758}
!49 = !{i64 4761}
!50 = !{i64 4768}
!51 = !{i64 4773}
!52 = !{i64 4778}
!53 = !{i64 4783}
!54 = !{i64 4793}
!55 = !{i64 4833}
!56 = !{i64 4844}
!57 = !{i64 4846}
!58 = !{i64 4856}
!59 = !{i64 4867}
!60 = !{i64 4880}
