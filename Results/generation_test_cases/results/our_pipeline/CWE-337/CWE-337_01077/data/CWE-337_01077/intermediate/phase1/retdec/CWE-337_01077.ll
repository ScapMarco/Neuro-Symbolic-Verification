source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [21 x i8] c"Bad seed result: %d\0A\00"
@global_var_2019 = constant [13 x i8] c"/dev/urandom\00"
@global_var_2026 = constant [22 x i8] c"Good seed result: %d\0A\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(i32 %fd) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @close(i32 %fd), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10e0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_10f0(i32 %seed) local_unnamed_addr {
dec_label_pc_10f0:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1100(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @rand(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4834, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1209:
  call void @srand(i32 12345), !insn.addr !29
  %0 = call i32 @rand(), !insn.addr !30
  %1 = zext i32 %0 to i64, !insn.addr !31
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !32
  %3 = sext i32 %2 to i64, !insn.addr !32
  ret i64 %3, !insn.addr !33
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1243:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2019, i64 0, i64 0), i32 0), !insn.addr !36
  %2 = icmp eq i32 %1, -1, !insn.addr !37
  br i1 %2, label %dec_label_pc_12cb, label %dec_label_pc_1280, !insn.addr !38

dec_label_pc_1280:                                ; preds = %dec_label_pc_1243
  %3 = call i32 @read(i32 %1, i64* nonnull %stack_var_-28, i32 4), !insn.addr !39
  %4 = call i32 @close(i32 %1), !insn.addr !40
  %5 = load i64, i64* %stack_var_-28, align 8, !insn.addr !41
  %6 = trunc i64 %5 to i32, !insn.addr !41
  call void @srand(i32 %6), !insn.addr !42
  %7 = call i32 @rand(), !insn.addr !43
  %8 = zext i32 %7 to i64, !insn.addr !44
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2026, i64 0, i64 0), i64 %8), !insn.addr !45
  br label %dec_label_pc_12cb, !insn.addr !45

dec_label_pc_12cb:                                ; preds = %dec_label_pc_1280, %dec_label_pc_1243
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %11 = icmp eq i64 %0, %10, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %11, label %dec_label_pc_12e0, label %dec_label_pc_12db, !insn.addr !47

dec_label_pc_12db:                                ; preds = %dec_label_pc_12cb
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12e0, !insn.addr !48

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12cb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder void (i32)* @srand, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e2:
  %0 = call i64 @function_bad(), !insn.addr !50
  %1 = call i64 @function_good(), !insn.addr !51
  ret i64 0, !insn.addr !52

; uselistorder directives
  uselistorder i64 0, { 2, 0, 4, 5, 6, 7, 8, 9, 11, 3, 1, 12, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1308:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !53

; uselistorder directives
  uselistorder i32 1, { 1, 4, 2, 0, 5, 3 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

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
!29 = !{i64 4634}
!30 = !{i64 4639}
!31 = !{i64 4650}
!32 = !{i64 4667}
!33 = !{i64 4674}
!34 = !{i64 4675}
!35 = !{i64 4687}
!36 = !{i64 4722}
!37 = !{i64 4730}
!38 = !{i64 4734}
!39 = !{i64 4753}
!40 = !{i64 4763}
!41 = !{i64 4768}
!42 = !{i64 4773}
!43 = !{i64 4778}
!44 = !{i64 4789}
!45 = !{i64 4806}
!46 = !{i64 4816}
!47 = !{i64 4825}
!48 = !{i64 4827}
!49 = !{i64 4833}
!50 = !{i64 4847}
!51 = !{i64 4857}
!52 = !{i64 4868}
!53 = !{i64 4884}
