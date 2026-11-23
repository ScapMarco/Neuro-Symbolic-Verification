source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [12 x i8] c"/etc/passwd\00"
@global_var_2010 = constant [5 x i8] c"/tmp\00"
@0 = external global i32
@global_var_3e8 = global i32 0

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

define i32 @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @geteuid(), !insn.addr !8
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
  %0 = call i32 @setuid(i32 %uid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4731, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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
  %0 = call i32 @geteuid(), !insn.addr !28
  %1 = icmp eq i32 %0, 0, !insn.addr !29
  %2 = icmp eq i1 %1, false, !insn.addr !30
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !30
  br i1 %2, label %dec_label_pc_121a, label %dec_label_pc_11e2, !insn.addr !30

dec_label_pc_11e2:                                ; preds = %dec_label_pc_11c9
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %4 = call i32 @chroot(i8* %3), !insn.addr !31
  %5 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !32
  %6 = icmp eq i32 %5, -1, !insn.addr !33
  store i32 -1, i32* %rax.0.in.reg2mem, !insn.addr !34
  br i1 %6, label %dec_label_pc_121a, label %dec_label_pc_1210, !insn.addr !34

dec_label_pc_1210:                                ; preds = %dec_label_pc_11e2
  %7 = call i32 @close(i32 %5), !insn.addr !35
  store i32 %7, i32* %rax.0.in.reg2mem, !insn.addr !35
  br label %dec_label_pc_121a, !insn.addr !35

dec_label_pc_121a:                                ; preds = %dec_label_pc_1210, %dec_label_pc_11e2, %dec_label_pc_11c9
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !36
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_121d:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !37
  %0 = call i32 @geteuid(), !insn.addr !38
  %1 = icmp eq i32 %0, 0, !insn.addr !39
  %2 = icmp eq i1 %1, false, !insn.addr !40
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !40
  br i1 %2, label %dec_label_pc_1278, label %dec_label_pc_1236, !insn.addr !40

dec_label_pc_1236:                                ; preds = %dec_label_pc_121d
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !41
  %4 = call i32 @chroot(i8* %3), !insn.addr !41
  %5 = call i32 @setuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !42
  %6 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !43
  %7 = icmp eq i32 %6, -1, !insn.addr !44
  store i32 -1, i32* %rax.0.in.reg2mem, !insn.addr !45
  br i1 %7, label %dec_label_pc_1278, label %dec_label_pc_126e, !insn.addr !45

dec_label_pc_126e:                                ; preds = %dec_label_pc_1236
  %8 = call i32 @close(i32 %6), !insn.addr !46
  store i32 %8, i32* %rax.0.in.reg2mem, !insn.addr !46
  br label %dec_label_pc_1278, !insn.addr !46

dec_label_pc_1278:                                ; preds = %dec_label_pc_126e, %dec_label_pc_1236, %dec_label_pc_121d
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !47

; uselistorder directives
  uselistorder i32 (i32)* @close, { 1, 0, 2 }
  uselistorder i32 -1, { 0, 2, 1, 3 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder i32 0, { 0, 3, 1, 4, 2 }
  uselistorder i32 ()* @geteuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_127b:
  %storemerge.reg2mem = alloca i64, !insn.addr !48
  %0 = trunc i64 %argc to i32, !insn.addr !49
  %1 = icmp sgt i32 %0, 1, !insn.addr !50
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !50
  br i1 %1, label %dec_label_pc_129b, label %dec_label_pc_12c2, !insn.addr !50

dec_label_pc_129b:                                ; preds = %dec_label_pc_127b
  %2 = ptrtoint i8** %argv to i64, !insn.addr !51
  %3 = add i64 %2, 8, !insn.addr !52
  %4 = inttoptr i64 %3 to i64*, !insn.addr !53
  %5 = load i64, i64* %4, align 8, !insn.addr !53
  %6 = call i64 @function_bad(i64 %5), !insn.addr !54
  %7 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_2010 to i64)), !insn.addr !55
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !56
  br label %dec_label_pc_12c2, !insn.addr !56

dec_label_pc_12c2:                                ; preds = %dec_label_pc_127b, %dec_label_pc_129b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !57

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 6, 2, 1, 7, 5 }
  uselistorder label %dec_label_pc_12c2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !58

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare i32 @chroot(i8*) local_unnamed_addr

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
!28 = !{i64 4569}
!29 = !{i64 4574}
!30 = !{i64 4576}
!31 = !{i64 4585}
!32 = !{i64 4610}
!33 = !{i64 4618}
!34 = !{i64 4622}
!35 = !{i64 4629}
!36 = !{i64 4636}
!37 = !{i64 4637}
!38 = !{i64 4653}
!39 = !{i64 4658}
!40 = !{i64 4660}
!41 = !{i64 4669}
!42 = !{i64 4679}
!43 = !{i64 4704}
!44 = !{i64 4712}
!45 = !{i64 4716}
!46 = !{i64 4723}
!47 = !{i64 4730}
!48 = !{i64 4731}
!49 = !{i64 4743}
!50 = !{i64 4754}
!51 = !{i64 4763}
!52 = !{i64 4767}
!53 = !{i64 4771}
!54 = !{i64 4777}
!55 = !{i64 4792}
!56 = !{i64 4797}
!57 = !{i64 4803}
!58 = !{i64 4816}
