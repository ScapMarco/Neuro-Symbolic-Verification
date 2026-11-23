source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%random_data = type { i32*, i32*, i32*, i32, i32, i32, i32* }

@global_var_2004 = constant [21 x i8] c"Bad seed result: %d\0A\00"
@global_var_2019 = constant [13 x i8] c"/dev/urandom\00"
@global_var_2026 = constant [22 x i8] c"Good seed result: %d\0A\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@global_var_4440 = global %random_data* null
@global_var_4040 = global i32* null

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

define i32 @function_10f0(%random_data* %buf, i32* %result) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @random_r(%random_data* %buf, i32* %result), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1100(i32 %seed, %random_data* %buf) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @srandom_r(i32 %seed, %random_data* %buf), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1110(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4902, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 16400, !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4020, align 1, !insn.addr !18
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
  store i8 1, i8* @global_var_4020, align 1, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4020, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1209:
  %0 = call i32 @srandom_r(i32 12345, %random_data* bitcast (%random_data** @global_var_4440 to %random_data*)), !insn.addr !29
  %1 = call i32 @random_r(%random_data* bitcast (%random_data** @global_var_4440 to %random_data*), i32* bitcast (i32** @global_var_4040 to i32*)), !insn.addr !30
  %2 = zext i32 %1 to i64, !insn.addr !31
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2004, i64 0, i64 0), i64 %2), !insn.addr !32
  %4 = sext i32 %3 to i64, !insn.addr !32
  ret i64 %4, !insn.addr !33
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1261:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2019, i64 0, i64 0), i32 0), !insn.addr !36
  %2 = icmp eq i32 %1, -1, !insn.addr !37
  br i1 %2, label %dec_label_pc_130f, label %dec_label_pc_129e, !insn.addr !38

dec_label_pc_129e:                                ; preds = %dec_label_pc_1261
  %3 = call i32 @read(i32 %1, i64* nonnull %stack_var_-28, i32 4), !insn.addr !39
  %4 = icmp eq i32 %3, 4, !insn.addr !40
  %5 = icmp eq i1 %4, false, !insn.addr !41
  br i1 %5, label %dec_label_pc_1305, label %dec_label_pc_12ba, !insn.addr !41

dec_label_pc_12ba:                                ; preds = %dec_label_pc_129e
  %6 = load i64, i64* %stack_var_-28, align 8, !insn.addr !42
  %7 = trunc i64 %6 to i32, !insn.addr !42
  %8 = call i32 @srandom_r(i32 %7, %random_data* bitcast (%random_data** @global_var_4440 to %random_data*)), !insn.addr !43
  %9 = call i32 @random_r(%random_data* bitcast (%random_data** @global_var_4440 to %random_data*), i32* bitcast (i32** @global_var_4040 to i32*)), !insn.addr !44
  %10 = zext i32 %9 to i64, !insn.addr !45
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2026, i64 0, i64 0), i64 %10), !insn.addr !46
  br label %dec_label_pc_1305, !insn.addr !46

dec_label_pc_1305:                                ; preds = %dec_label_pc_12ba, %dec_label_pc_129e
  %12 = call i32 @close(i32 %1), !insn.addr !47
  br label %dec_label_pc_130f, !insn.addr !47

dec_label_pc_130f:                                ; preds = %dec_label_pc_1305, %dec_label_pc_1261
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %14 = icmp eq i64 %0, %13, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %14, label %dec_label_pc_1324, label %dec_label_pc_131f, !insn.addr !49

dec_label_pc_131f:                                ; preds = %dec_label_pc_130f
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_1324, !insn.addr !50

dec_label_pc_1324:                                ; preds = %dec_label_pc_131f, %dec_label_pc_130f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 (%random_data*, i32*)* @random_r, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1326:
  %0 = call i64 @function_bad(), !insn.addr !52
  %1 = call i64 @function_good(), !insn.addr !53
  ret i64 0, !insn.addr !54

; uselistorder directives
  uselistorder i64 0, { 2, 0, 4, 5, 6, 7, 8, 9, 10, 3, 1, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_134c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !55

; uselistorder directives
  uselistorder i32 1, { 1, 4, 2, 0, 5, 3 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @random_r(%random_data*, i32*) local_unnamed_addr

declare i32 @srandom_r(i32, %random_data*) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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
!29 = !{i64 4644}
!30 = !{i64 4669}
!31 = !{i64 4680}
!32 = !{i64 4697}
!33 = !{i64 4704}
!34 = !{i64 4705}
!35 = !{i64 4717}
!36 = !{i64 4752}
!37 = !{i64 4760}
!38 = !{i64 4764}
!39 = !{i64 4783}
!40 = !{i64 4788}
!41 = !{i64 4792}
!42 = !{i64 4794}
!43 = !{i64 4811}
!44 = !{i64 4836}
!45 = !{i64 4847}
!46 = !{i64 4864}
!47 = !{i64 4874}
!48 = !{i64 4884}
!49 = !{i64 4893}
!50 = !{i64 4895}
!51 = !{i64 4901}
!52 = !{i64 4915}
!53 = !{i64 4925}
!54 = !{i64 4936}
!55 = !{i64 4952}
