source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [3 x i8] c"%d\00"
@global_var_200a = constant [4 x i8] c"123\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1080(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10a0(i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @vscanf(i8* %format, i64 %arg), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4780, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = icmp eq i64 %arg1, 0, !insn.addr !28
  br i1 %1, label %dec_label_pc_11fa, label %dec_label_pc_11d8, !insn.addr !29

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a9
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %3 = call i32 (i8*, i8*, ...) @sscanf(i8* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !30
  br label %dec_label_pc_11fa, !insn.addr !30

dec_label_pc_11fa:                                ; preds = %dec_label_pc_11d8, %dec_label_pc_11a9
  %4 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !31
  %5 = call i32 @vscanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0), i64 %4), !insn.addr !32
  %6 = zext i32 %5 to i64, !insn.addr !33
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %8 = icmp eq i64 %0, %7, !insn.addr !34
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %8, label %dec_label_pc_122a, label %dec_label_pc_1225, !insn.addr !35

dec_label_pc_1225:                                ; preds = %dec_label_pc_11fa
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_122a, !insn.addr !36

dec_label_pc_122a:                                ; preds = %dec_label_pc_1225, %dec_label_pc_11fa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37

; uselistorder directives
  uselistorder i64* %stack_var_-120, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_122c:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %1 = icmp eq i64 %arg1, 0, !insn.addr !40
  br i1 %1, label %dec_label_pc_127a, label %dec_label_pc_125b, !insn.addr !41

dec_label_pc_125b:                                ; preds = %dec_label_pc_122c
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !42
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %4 = call i8* @strncpy(i8* nonnull %2, i8* %3, i32 99), !insn.addr !42
  br label %dec_label_pc_127a, !insn.addr !43

dec_label_pc_127a:                                ; preds = %dec_label_pc_125b, %dec_label_pc_122c
  %5 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !44
  %6 = call i32 @vscanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0), i64 %5), !insn.addr !45
  %7 = zext i32 %6 to i64, !insn.addr !46
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %9 = icmp eq i64 %0, %8, !insn.addr !47
  store i64 %7, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %9, label %dec_label_pc_12aa, label %dec_label_pc_12a5, !insn.addr !48

dec_label_pc_12a5:                                ; preds = %dec_label_pc_127a
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_12aa, !insn.addr !49

dec_label_pc_12aa:                                ; preds = %dec_label_pc_12a5, %dec_label_pc_127a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64* %stack_var_-120, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, i64)* @vscanf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ac:
  %storemerge.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp slt i32 %0, 2, !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_12d4, label %dec_label_pc_12c5, !insn.addr !53

dec_label_pc_12c5:                                ; preds = %dec_label_pc_12ac
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !55
  %5 = load i64, i64* %4, align 8, !insn.addr !55
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !56
  br label %dec_label_pc_12d4, !insn.addr !56

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12ac, %dec_label_pc_12c5
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %6 = call i64 @function_bad(i64 %storemerge.reload), !insn.addr !57
  %7 = call i64 @function_good(i64 ptrtoint ([4 x i8]* @global_var_200a to i64)), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 2, 0, 9, 4, 5, 6, 7, 10, 11, 3, 1, 12, 8 }
  uselistorder label %dec_label_pc_12d4, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @vscanf(i8*, i64) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4521}
!27 = !{i64 4543}
!28 = !{i64 4558}
!29 = !{i64 4566}
!30 = !{i64 4597}
!31 = !{i64 4606}
!32 = !{i64 4619}
!33 = !{i64 4627}
!34 = !{i64 4634}
!35 = !{i64 4643}
!36 = !{i64 4645}
!37 = !{i64 4651}
!38 = !{i64 4652}
!39 = !{i64 4674}
!40 = !{i64 4689}
!41 = !{i64 4697}
!42 = !{i64 4721}
!43 = !{i64 4726}
!44 = !{i64 4734}
!45 = !{i64 4747}
!46 = !{i64 4755}
!47 = !{i64 4762}
!48 = !{i64 4771}
!49 = !{i64 4773}
!50 = !{i64 4779}
!51 = !{i64 4780}
!52 = !{i64 4792}
!53 = !{i64 4803}
!54 = !{i64 4805}
!55 = !{i64 4809}
!56 = !{i64 4813}
!57 = !{i64 4831}
!58 = !{i64 4846}
!59 = !{i64 4857}
!60 = !{i64 4872}
