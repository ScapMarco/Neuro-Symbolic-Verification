source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [13 x i8] c"/dev/urandom\00"
@global_var_4020 = global i64 0
@global_var_2011 = constant [16 x i8] c"Bad token: %ld\0A\00"
@global_var_2021 = constant [17 x i8] c"Good token: %ld\0A\00"
@0 = external global i32
@global_var_4018 = local_unnamed_addr global i32 0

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

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10a0(i32 %fd) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @close(i32 %fd), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10b0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @lrand48(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10d0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4674, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11c9:
  %0 = call i32 @lrand48(), !insn.addr !27
  %1 = sext i32 %0 to i64, !insn.addr !27
  store i32 %0, i32* @global_var_4018, align 4, !insn.addr !28
  ret i64 %1, !insn.addr !29
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_11e0:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %0 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !31
  %1 = icmp eq i32 %0, -1, !insn.addr !32
  br i1 %1, label %dec_label_pc_1233, label %dec_label_pc_120e, !insn.addr !33

dec_label_pc_120e:                                ; preds = %dec_label_pc_11e0
  %2 = call i32 @read(i32 %0, i64* nonnull @global_var_4020, i32 8), !insn.addr !34
  %3 = call i32 @close(i32 %0), !insn.addr !35
  %4 = sext i32 %3 to i64, !insn.addr !35
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_123f, !insn.addr !36

dec_label_pc_1233:                                ; preds = %dec_label_pc_11e0
  %5 = call i32 @lrand48(), !insn.addr !37
  %6 = sext i32 %5 to i64, !insn.addr !37
  store i64 %6, i64* @global_var_4020, align 8, !insn.addr !38
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_123f, !insn.addr !38

dec_label_pc_123f:                                ; preds = %dec_label_pc_1233, %dec_label_pc_120e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39

; uselistorder directives
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
  uselistorder i32 ()* @lrand48, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1242:
  %0 = call i64 @function_bad(), !insn.addr !40
  %1 = call i64 @function_good(), !insn.addr !41
  %2 = load i32, i32* @global_var_4018, align 4, !insn.addr !42
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2011, i64 0, i64 0), i32 %2), !insn.addr !43
  %4 = load i64, i64* @global_var_4020, align 8, !insn.addr !44
  %5 = trunc i64 %4 to i32, !insn.addr !45
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2021, i64 0, i64 0), i32 %5), !insn.addr !45
  ret i64 0, !insn.addr !46

; uselistorder directives
  uselistorder i64* @global_var_4020, { 1, 2, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 11, 2, 0, 12, 9, 10 }
  uselistorder i32* @global_var_4018, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12a4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !47

; uselistorder directives
  uselistorder i32 1, { 1, 2, 0, 4, 3 }
}

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @lrand48() local_unnamed_addr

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
!27 = !{i64 4561}
!28 = !{i64 4566}
!29 = !{i64 4575}
!30 = !{i64 4576}
!31 = !{i64 4608}
!32 = !{i64 4616}
!33 = !{i64 4620}
!34 = !{i64 4642}
!35 = !{i64 4652}
!36 = !{i64 4657}
!37 = !{i64 4659}
!38 = !{i64 4664}
!39 = !{i64 4673}
!40 = !{i64 4687}
!41 = !{i64 4697}
!42 = !{i64 4702}
!43 = !{i64 4727}
!44 = !{i64 4732}
!45 = !{i64 4757}
!46 = !{i64 4768}
!47 = !{i64 4784}
