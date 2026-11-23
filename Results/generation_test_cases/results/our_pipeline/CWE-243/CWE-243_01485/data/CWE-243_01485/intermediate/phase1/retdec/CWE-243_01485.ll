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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10b0(i8* %path) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10c0(i8* %path) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @getgid(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10f0(i32 %gid) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1100(i32 %status) local_unnamed_addr {
dec_label_pc_1100:
  call void @exit(i32 %status), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1110(i32 %uid) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4788, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !29
  %1 = call i32 @chroot(i8* %0), !insn.addr !29
  %2 = icmp eq i32 %1, 0, !insn.addr !30
  br i1 %2, label %dec_label_pc_1233, label %dec_label_pc_1229, !insn.addr !31

dec_label_pc_1229:                                ; preds = %dec_label_pc_1209
  call void @exit(i32 1), !insn.addr !32
  unreachable, !insn.addr !32

dec_label_pc_1233:                                ; preds = %dec_label_pc_1209
  ret i64 0, !insn.addr !33
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1236:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %1 = call i32 @chroot(i8* %0), !insn.addr !34
  %2 = icmp eq i32 %1, 0, !insn.addr !35
  br i1 %2, label %dec_label_pc_1260, label %dec_label_pc_1256, !insn.addr !36

dec_label_pc_1256:                                ; preds = %dec_label_pc_1236
  call void @exit(i32 1), !insn.addr !37
  unreachable, !insn.addr !37

dec_label_pc_1260:                                ; preds = %dec_label_pc_1236
  %3 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !38
  %4 = icmp eq i32 %3, 0, !insn.addr !39
  br i1 %4, label %dec_label_pc_127d, label %dec_label_pc_1273, !insn.addr !40

dec_label_pc_1273:                                ; preds = %dec_label_pc_1260
  call void @exit(i32 1), !insn.addr !41
  unreachable, !insn.addr !41

dec_label_pc_127d:                                ; preds = %dec_label_pc_1260
  %5 = call i32 @getuid(), !insn.addr !42
  %6 = call i32 @setuid(i32 %5), !insn.addr !43
  %7 = icmp eq i32 %6, 0, !insn.addr !44
  br i1 %7, label %dec_label_pc_1297, label %dec_label_pc_128d, !insn.addr !45

dec_label_pc_128d:                                ; preds = %dec_label_pc_127d
  call void @exit(i32 1), !insn.addr !46
  unreachable, !insn.addr !46

dec_label_pc_1297:                                ; preds = %dec_label_pc_127d
  %8 = call i32 @getgid(), !insn.addr !47
  %9 = call i32 @setgid(i32 %8), !insn.addr !48
  %10 = icmp eq i32 %9, 0, !insn.addr !49
  br i1 %10, label %dec_label_pc_12b1, label %dec_label_pc_12a7, !insn.addr !50

dec_label_pc_12a7:                                ; preds = %dec_label_pc_1297
  call void @exit(i32 1), !insn.addr !51
  unreachable, !insn.addr !51

dec_label_pc_12b1:                                ; preds = %dec_label_pc_1297
  ret i64 0, !insn.addr !52

; uselistorder directives
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12b4:
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp eq i32 %0, 2, !insn.addr !55
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !56
  br i1 %1, label %dec_label_pc_12d4, label %dec_label_pc_12ff, !insn.addr !56

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12b4
  %2 = ptrtoint i8** %argv to i64, !insn.addr !57
  %3 = add i64 %2, 8, !insn.addr !58
  %4 = inttoptr i64 %3 to i64*, !insn.addr !59
  %5 = load i64, i64* %4, align 8, !insn.addr !59
  %6 = call i64 @function_bad(i64 %5), !insn.addr !60
  %7 = load i64, i64* %4, align 8, !insn.addr !61
  %8 = call i64 @function_good(i64 %7), !insn.addr !62
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !63
  br label %dec_label_pc_12ff, !insn.addr !63

dec_label_pc_12ff:                                ; preds = %dec_label_pc_12b4, %dec_label_pc_12d4
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !64

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 4, 5, 10, 6, 1, 11, 7, 8, 9 }
  uselistorder label %dec_label_pc_12ff, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !65

; uselistorder directives
  uselistorder i32 1, { 1, 2, 4, 5, 6, 7, 8, 0, 9, 3 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4640}
!30 = !{i64 4645}
!31 = !{i64 4647}
!32 = !{i64 4654}
!33 = !{i64 4661}
!34 = !{i64 4685}
!35 = !{i64 4690}
!36 = !{i64 4692}
!37 = !{i64 4699}
!38 = !{i64 4714}
!39 = !{i64 4719}
!40 = !{i64 4721}
!41 = !{i64 4728}
!42 = !{i64 4733}
!43 = !{i64 4740}
!44 = !{i64 4745}
!45 = !{i64 4747}
!46 = !{i64 4754}
!47 = !{i64 4759}
!48 = !{i64 4766}
!49 = !{i64 4771}
!50 = !{i64 4773}
!51 = !{i64 4780}
!52 = !{i64 4787}
!53 = !{i64 4788}
!54 = !{i64 4800}
!55 = !{i64 4807}
!56 = !{i64 4811}
!57 = !{i64 4820}
!58 = !{i64 4824}
!59 = !{i64 4828}
!60 = !{i64 4834}
!61 = !{i64 4847}
!62 = !{i64 4853}
!63 = !{i64 4858}
!64 = !{i64 4864}
!65 = !{i64 4880}
