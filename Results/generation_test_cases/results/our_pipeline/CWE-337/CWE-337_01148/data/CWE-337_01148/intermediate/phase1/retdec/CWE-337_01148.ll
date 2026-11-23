source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%random_data = type { i32*, i32*, i32*, i32, i32, i32, i32* }

@global_var_4010 = global i64 0
@global_var_450 = local_unnamed_addr global i64 77309411351
@global_var_2004 = constant [13 x i8] c"/dev/urandom\00"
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

define i32 @function_10c0(i32 %fd) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10e0(%random_data* %buf, i32* %result) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @random_r(%random_data* %buf, i32* %result), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10f0(i32* %timer) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @time(i32* %timer), !insn.addr !11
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
  %3 = call i32 @__libc_start_main(i64 4930, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-1100 = alloca i64, align 8
  %stack_var_-1096 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = bitcast i64* %stack_var_-1096 to %random_data*, !insn.addr !31
  %2 = call i32 @srandom_r(i32 12345, %random_data* nonnull %1), !insn.addr !31
  %3 = bitcast i64* %stack_var_-1100 to i32*, !insn.addr !32
  %4 = call i32 @random_r(%random_data* nonnull %1, i32* nonnull %3), !insn.addr !32
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %6 = icmp eq i64 %0, %5, !insn.addr !33
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %6, label %dec_label_pc_1269, label %dec_label_pc_1264, !insn.addr !34

dec_label_pc_1264:                                ; preds = %dec_label_pc_1209
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1269, !insn.addr !35

dec_label_pc_1269:                                ; preds = %dec_label_pc_1264, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_126b:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %.pre-phi.reg2mem = alloca %random_data*, !insn.addr !37
  %stack_var_-1104 = alloca i64, align 8
  %stack_var_-1096 = alloca i64, align 8
  %stack_var_-1108 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !39
  %2 = icmp eq i32 %1, -1, !insn.addr !40
  br i1 %2, label %dec_label_pc_12f5, label %dec_label_pc_12b1, !insn.addr !41

dec_label_pc_12b1:                                ; preds = %dec_label_pc_126b
  %3 = call i32 @read(i32 %1, i64* nonnull %stack_var_-1108, i32 4), !insn.addr !42
  %4 = call i32 @close(i32 %1), !insn.addr !43
  %5 = load i64, i64* %stack_var_-1108, align 8, !insn.addr !44
  %6 = trunc i64 %5 to i32, !insn.addr !44
  %7 = bitcast i64* %stack_var_-1096 to %random_data*
  %8 = call i32 @srandom_r(i32 %6, %random_data* nonnull %7), !insn.addr !45
  store %random_data* %7, %random_data** %.pre-phi.reg2mem, !insn.addr !46
  br label %dec_label_pc_1312, !insn.addr !46

dec_label_pc_12f5:                                ; preds = %dec_label_pc_126b
  %9 = call i32 @time(i32* null), !insn.addr !47
  %10 = bitcast i64* %stack_var_-1096 to %random_data*
  %11 = call i32 @srandom_r(i32 %9, %random_data* nonnull %10), !insn.addr !48
  store %random_data* %10, %random_data** %.pre-phi.reg2mem, !insn.addr !48
  br label %dec_label_pc_1312, !insn.addr !48

dec_label_pc_1312:                                ; preds = %dec_label_pc_12f5, %dec_label_pc_12b1
  %.pre-phi.reload = load %random_data*, %random_data** %.pre-phi.reg2mem
  %12 = bitcast i64* %stack_var_-1104 to i32*, !insn.addr !49
  %13 = call i32 @random_r(%random_data* nonnull %.pre-phi.reload, i32* nonnull %12), !insn.addr !49
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %15 = icmp eq i64 %0, %14, !insn.addr !50
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %15, label %dec_label_pc_1340, label %dec_label_pc_133b, !insn.addr !51

dec_label_pc_133b:                                ; preds = %dec_label_pc_1312
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1340, !insn.addr !52

dec_label_pc_1340:                                ; preds = %dec_label_pc_133b, %dec_label_pc_1312
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-1108, { 1, 0 }
  uselistorder %random_data** %.pre-phi.reg2mem, { 0, 2, 1 }
  uselistorder i32 (%random_data*, i32*)* @random_r, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1342:
  %0 = call i64 @function_bad(), !insn.addr !54
  %1 = call i64 @function_good(), !insn.addr !55
  ret i64 0, !insn.addr !56

; uselistorder directives
  uselistorder i64 0, { 3, 0, 5, 6, 1, 8, 4, 2, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1368:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 8, 7, 6, 3, 2, 10, 9, 4, 0, 11, 5 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @random_r(%random_data*, i32*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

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
!29 = !{i64 4617}
!30 = !{i64 4632}
!31 = !{i64 4662}
!32 = !{i64 4687}
!33 = !{i64 4697}
!34 = !{i64 4706}
!35 = !{i64 4708}
!36 = !{i64 4714}
!37 = !{i64 4715}
!38 = !{i64 4730}
!39 = !{i64 4765}
!40 = !{i64 4776}
!41 = !{i64 4783}
!42 = !{i64 4808}
!43 = !{i64 4821}
!44 = !{i64 4826}
!45 = !{i64 4846}
!46 = !{i64 4851}
!47 = !{i64 4858}
!48 = !{i64 4877}
!49 = !{i64 4902}
!50 = !{i64 4912}
!51 = !{i64 4921}
!52 = !{i64 4923}
!53 = !{i64 4929}
!54 = !{i64 4943}
!55 = !{i64 4953}
!56 = !{i64 4964}
!57 = !{i64 4980}
