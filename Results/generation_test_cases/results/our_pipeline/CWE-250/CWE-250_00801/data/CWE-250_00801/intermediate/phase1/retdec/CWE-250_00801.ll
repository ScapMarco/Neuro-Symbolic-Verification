source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [30 x i8] c"Setting effective UID to root\00"
@global_var_2026 = constant [29 x i8] c"Setting effective UID to %d\0A\00"
@global_var_2048 = constant [31 x i8] c"Privileged operation performed\00"
@global_var_2067 = constant [22 x i8] c"Processing input: %s\0A\00"
@global_var_207d = constant [19 x i8] c"Privileges dropped\00"
@global_var_2090 = constant [26 x i8] c"Usage: %s <input_string>\0A\00"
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

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4959, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @mock_seteuid(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !26
  %0 = trunc i64 %arg1 to i32, !insn.addr !27
  %1 = icmp eq i32 %0, 0, !insn.addr !28
  %2 = icmp eq i1 %1, false, !insn.addr !29
  br i1 %2, label %dec_label_pc_11cf, label %dec_label_pc_11be, !insn.addr !29

dec_label_pc_11be:                                ; preds = %dec_label_pc_11a9
  %3 = call i32 @puts(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !30
  store i32 %3, i32* %storemerge.in.reg2mem, !insn.addr !31
  br label %dec_label_pc_11e8, !insn.addr !31

dec_label_pc_11cf:                                ; preds = %dec_label_pc_11a9
  %4 = and i64 %arg1, 4294967295
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2026, i64 0, i64 0), i64 %4), !insn.addr !32
  store i32 %5, i32* %storemerge.in.reg2mem, !insn.addr !32
  br label %dec_label_pc_11e8, !insn.addr !32

dec_label_pc_11e8:                                ; preds = %dec_label_pc_11cf, %dec_label_pc_11be
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !33

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11eb:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call i64 @mock_seteuid(i64 0), !insn.addr !36
  %2 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !37
  %3 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !38
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %5 = call i8* @strncpy(i8* nonnull %3, i8* %4, i32 255), !insn.addr !38
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2067, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !39
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %8 = icmp eq i64 %0, %7, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %8, label %dec_label_pc_1295, label %dec_label_pc_1290, !insn.addr !41

dec_label_pc_1290:                                ; preds = %dec_label_pc_11eb
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_1295, !insn.addr !42

dec_label_pc_1295:                                ; preds = %dec_label_pc_1290, %dec_label_pc_11eb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1297:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %1 = call i64 @mock_seteuid(i64 0), !insn.addr !46
  %2 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !47
  %3 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !48
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !48
  %5 = call i8* @strncpy(i8* nonnull %3, i8* %4, i32 255), !insn.addr !48
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2067, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !49
  %7 = call i64 @mock_seteuid(i64 zext (i32 ptrtoint (i32* @global_var_3e8 to i32) to i64)), !insn.addr !50
  %8 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_207d, i64 0, i64 0)), !insn.addr !51
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %10 = icmp eq i64 %0, %9, !insn.addr !52
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %10, label %dec_label_pc_135d, label %dec_label_pc_1358, !insn.addr !53

dec_label_pc_1358:                                ; preds = %dec_label_pc_1297
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_135d, !insn.addr !54

dec_label_pc_135d:                                ; preds = %dec_label_pc_1358, %dec_label_pc_1297
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !55

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 3, 2, 1, 0, 4 }
  uselistorder i64 (i64)* @mock_seteuid, { 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_135f:
  %storemerge.reg2mem = alloca i64, !insn.addr !56
  %0 = trunc i64 %argc to i32, !insn.addr !57
  %1 = icmp sgt i32 %0, 1, !insn.addr !58
  br i1 %1, label %dec_label_pc_139d, label %dec_label_pc_1378, !insn.addr !58

dec_label_pc_1378:                                ; preds = %dec_label_pc_135f
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2090, i64 0, i64 0), i8** %argv), !insn.addr !59
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !60
  br label %dec_label_pc_13c8, !insn.addr !60

dec_label_pc_139d:                                ; preds = %dec_label_pc_135f
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 8, !insn.addr !61
  %5 = inttoptr i64 %4 to i64*, !insn.addr !62
  %6 = load i64, i64* %5, align 8, !insn.addr !62
  %7 = call i64 @function_bad(i64 %6), !insn.addr !63
  %8 = load i64, i64* %5, align 8, !insn.addr !64
  %9 = call i64 @function_good(i64 %8), !insn.addr !65
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !66
  br label %dec_label_pc_13c8, !insn.addr !66

dec_label_pc_13c8:                                ; preds = %dec_label_pc_139d, %dec_label_pc_1378
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 0, 1, 3, 4 }
  uselistorder i64 0, { 0, 5, 6, 1, 7, 8, 9, 2, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20, 4, 3, 21, 19 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13cc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !68

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 8, 3, 9, 4, 5, 0, 10, 6 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!27 = !{i64 4533}
!28 = !{i64 4536}
!29 = !{i64 4540}
!30 = !{i64 4552}
!31 = !{i64 4557}
!32 = !{i64 4579}
!33 = !{i64 4586}
!34 = !{i64 4587}
!35 = !{i64 4609}
!36 = !{i64 4652}
!37 = !{i64 4667}
!38 = !{i64 4697}
!39 = !{i64 4731}
!40 = !{i64 4741}
!41 = !{i64 4750}
!42 = !{i64 4752}
!43 = !{i64 4758}
!44 = !{i64 4759}
!45 = !{i64 4781}
!46 = !{i64 4824}
!47 = !{i64 4839}
!48 = !{i64 4869}
!49 = !{i64 4903}
!50 = !{i64 4916}
!51 = !{i64 4931}
!52 = !{i64 4941}
!53 = !{i64 4950}
!54 = !{i64 4952}
!55 = !{i64 4958}
!56 = !{i64 4959}
!57 = !{i64 4971}
!58 = !{i64 4982}
!59 = !{i64 5009}
!60 = !{i64 5019}
!61 = !{i64 5025}
!62 = !{i64 5029}
!63 = !{i64 5035}
!64 = !{i64 5048}
!65 = !{i64 5054}
!66 = !{i64 5059}
!67 = !{i64 5065}
!68 = !{i64 5080}
