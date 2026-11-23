source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [30 x i8] c"Setting effective UID to root\00"
@global_var_2026 = constant [29 x i8] c"Setting effective UID to %d\0A\00"
@global_var_2048 = constant [53 x i8] c"Performing privileged operation with root privileges\00"
@global_var_3e8 = global i64 0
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
  %3 = call i32 @__libc_start_main(i64 4655, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @seteuid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = icmp eq i32 %0, 0, !insn.addr !26
  %2 = icmp eq i1 %1, false, !insn.addr !27
  br i1 %2, label %dec_label_pc_11af, label %dec_label_pc_119e, !insn.addr !27

dec_label_pc_119e:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @puts(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !28
  br label %dec_label_pc_11c8, !insn.addr !29

dec_label_pc_11af:                                ; preds = %dec_label_pc_1189
  %4 = and i64 %arg1, 4294967295
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2026, i64 0, i64 0), i64 %4), !insn.addr !30
  br label %dec_label_pc_11c8, !insn.addr !30

dec_label_pc_11c8:                                ; preds = %dec_label_pc_11af, %dec_label_pc_119e
  ret i64 0, !insn.addr !31
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11cf:
  %0 = call i64 @seteuid(i64 0), !insn.addr !32
  %1 = call i32 @puts(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !33
  %2 = sext i32 %1 to i64, !insn.addr !33
  ret i64 %2, !insn.addr !34
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11fa:
  %0 = call i64 @seteuid(i64 0), !insn.addr !35
  %1 = call i32 @puts(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !36
  %2 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !37
  ret i64 %2, !insn.addr !38

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 (i64)* @seteuid, { 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_122f:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !39
  %0 = trunc i64 %argc to i32, !insn.addr !40
  %1 = icmp slt i32 %0, 2, !insn.addr !41
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !41
  br i1 %1, label %dec_label_pc_1265, label %dec_label_pc_124f, !insn.addr !41

dec_label_pc_124f:                                ; preds = %dec_label_pc_122f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !42
  %3 = add i64 %2, 8, !insn.addr !43
  %4 = inttoptr i64 %3 to i64*, !insn.addr !44
  %5 = load i64, i64* %4, align 8, !insn.addr !44
  %6 = inttoptr i64 %5 to i8*, !insn.addr !45
  %7 = call i32 @atoi(i8* %6), !insn.addr !45
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1265, !insn.addr !46

dec_label_pc_1265:                                ; preds = %dec_label_pc_124f, %dec_label_pc_122f
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !47
  %9 = call i64 @function_good(i64 %stack_var_-12.0.reload), !insn.addr !48
  ret i64 0, !insn.addr !49

; uselistorder directives
  uselistorder i64 0, { 2, 0, 11, 5, 6, 12, 3, 7, 8, 9, 10, 15, 4, 1, 16, 13, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !50

; uselistorder directives
  uselistorder i32 1, { 1, 2, 0, 4, 3 }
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
!32 = !{i64 4579}
!33 = !{i64 4594}
!34 = !{i64 4601}
!35 = !{i64 4622}
!36 = !{i64 4637}
!37 = !{i64 4647}
!38 = !{i64 4654}
!39 = !{i64 4655}
!40 = !{i64 4667}
!41 = !{i64 4685}
!42 = !{i64 4687}
!43 = !{i64 4691}
!44 = !{i64 4695}
!45 = !{i64 4701}
!46 = !{i64 4706}
!47 = !{i64 4714}
!48 = !{i64 4724}
!49 = !{i64 4735}
!50 = !{i64 4748}
