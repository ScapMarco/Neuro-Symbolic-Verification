source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [28 x i8] c"Privilege escalated to root\00"
@global_var_2024 = constant [24 x i8] c"Changed group ID to %d\0A\00"
@global_var_2040 = constant [52 x i8] c"Performing privileged task with elevated privileges\00"
@global_var_2074 = constant [30 x i8] c"Root privileges used for task\00"
@global_var_3e8 = global i64 0
@global_var_2098 = constant [33 x i8] c"Privileges dropped to user group\00"
@global_var_20c0 = constant [44 x i8] c"Performing task with appropriate privileges\00"
@global_var_20ec = constant [17 x i8] c"Usage: %s <gid>\0A\00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i8* %nptr) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4697, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @setgid_mock(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = icmp eq i32 %0, 0, !insn.addr !26
  %2 = icmp eq i1 %1, false, !insn.addr !27
  br i1 %2, label %dec_label_pc_11af, label %dec_label_pc_119e, !insn.addr !27

dec_label_pc_119e:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !28
  br label %dec_label_pc_11c8, !insn.addr !29

dec_label_pc_11af:                                ; preds = %dec_label_pc_1189
  %4 = and i64 %arg1, 4294967295
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2024, i64 0, i64 0), i64 %4), !insn.addr !30
  br label %dec_label_pc_11c8, !insn.addr !30

dec_label_pc_11c8:                                ; preds = %dec_label_pc_11af, %dec_label_pc_119e
  ret i64 0, !insn.addr !31
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11cf:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !32
  %0 = trunc i64 %arg1 to i32, !insn.addr !33
  %1 = and i64 %arg1, 4294967295, !insn.addr !34
  %2 = call i64 @setgid_mock(i64 %1), !insn.addr !35
  %3 = call i32 @puts(i8* getelementptr inbounds ([52 x i8], [52 x i8]* @global_var_2040, i64 0, i64 0)), !insn.addr !36
  %4 = icmp eq i32 %0, 0, !insn.addr !37
  %5 = icmp eq i1 %4, false, !insn.addr !38
  store i32 %3, i32* %rax.0.in.reg2mem, !insn.addr !38
  br i1 %5, label %dec_label_pc_120c, label %dec_label_pc_11fd, !insn.addr !38

dec_label_pc_11fd:                                ; preds = %dec_label_pc_11cf
  %6 = call i32 @puts(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2074, i64 0, i64 0)), !insn.addr !39
  store i32 %6, i32* %rax.0.in.reg2mem, !insn.addr !39
  br label %dec_label_pc_120c, !insn.addr !39

dec_label_pc_120c:                                ; preds = %dec_label_pc_11fd, %dec_label_pc_11cf
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !40
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_120f:
  %0 = trunc i64 %arg1 to i32, !insn.addr !41
  %1 = and i64 %arg1, 4294967295, !insn.addr !42
  %2 = call i64 @setgid_mock(i64 %1), !insn.addr !43
  %3 = icmp eq i32 %0, 0, !insn.addr !44
  %4 = icmp eq i1 %3, false, !insn.addr !45
  br i1 %4, label %dec_label_pc_1247, label %dec_label_pc_122e, !insn.addr !45

dec_label_pc_122e:                                ; preds = %dec_label_pc_120f
  %5 = call i64 @setgid_mock(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !46
  %6 = call i32 @puts(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2098, i64 0, i64 0)), !insn.addr !47
  br label %dec_label_pc_1247, !insn.addr !47

dec_label_pc_1247:                                ; preds = %dec_label_pc_122e, %dec_label_pc_120f
  %7 = call i32 @puts(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_20c0, i64 0, i64 0)), !insn.addr !48
  %8 = sext i32 %7 to i64, !insn.addr !48
  ret i64 %8, !insn.addr !49

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 (i64)* @setgid_mock, { 2, 1, 0 }
  uselistorder i64 4294967295, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1259:
  %storemerge.reg2mem = alloca i64, !insn.addr !50
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp eq i32 %0, 2, !insn.addr !52
  br i1 %1, label %dec_label_pc_1297, label %dec_label_pc_1272, !insn.addr !53

dec_label_pc_1272:                                ; preds = %dec_label_pc_1259
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_20ec, i64 0, i64 0), i8** %argv), !insn.addr !54
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br label %dec_label_pc_12c6, !insn.addr !55

dec_label_pc_1297:                                ; preds = %dec_label_pc_1259
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 8, !insn.addr !56
  %5 = inttoptr i64 %4 to i64*, !insn.addr !57
  %6 = load i64, i64* %5, align 8, !insn.addr !57
  %7 = inttoptr i64 %6 to i8*, !insn.addr !58
  %8 = call i32 @atoi(i8* %7), !insn.addr !58
  %9 = zext i32 %8 to i64, !insn.addr !59
  %10 = call i64 @function_bad(i64 %9), !insn.addr !60
  %11 = call i64 @function_good(i64 %9), !insn.addr !61
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_12c6, !insn.addr !62

dec_label_pc_12c6:                                ; preds = %dec_label_pc_1297, %dec_label_pc_1272
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 2, 14, 15, 16, 17, 20, 3, 1, 21, 18, 19 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12c8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!25 = !{i64 4501}
!26 = !{i64 4504}
!27 = !{i64 4508}
!28 = !{i64 4520}
!29 = !{i64 4525}
!30 = !{i64 4547}
!31 = !{i64 4558}
!32 = !{i64 4559}
!33 = !{i64 4571}
!34 = !{i64 4577}
!35 = !{i64 4579}
!36 = !{i64 4594}
!37 = !{i64 4599}
!38 = !{i64 4603}
!39 = !{i64 4615}
!40 = !{i64 4622}
!41 = !{i64 4635}
!42 = !{i64 4641}
!43 = !{i64 4643}
!44 = !{i64 4648}
!45 = !{i64 4652}
!46 = !{i64 4659}
!47 = !{i64 4674}
!48 = !{i64 4689}
!49 = !{i64 4696}
!50 = !{i64 4697}
!51 = !{i64 4709}
!52 = !{i64 4716}
!53 = !{i64 4720}
!54 = !{i64 4747}
!55 = !{i64 4757}
!56 = !{i64 4763}
!57 = !{i64 4767}
!58 = !{i64 4773}
!59 = !{i64 4784}
!60 = !{i64 4786}
!61 = !{i64 4796}
!62 = !{i64 4801}
!63 = !{i64 4807}
!64 = !{i64 4820}
