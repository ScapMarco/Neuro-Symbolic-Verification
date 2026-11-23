source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_430 = local_unnamed_addr global i64 0
@global_var_2004 = constant [8 x i8] c"default\00"
@0 = external global i32
@global_var_3ff = global i32 0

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

define i8* @function_1090(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i8* @function_10b0(i8* %buf) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @getwd(i8* %buf), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4834, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %.pre-phi.reg2mem = alloca i8*, !insn.addr !26
  %stack_var_-1048 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = icmp eq i64 %arg1, 0, !insn.addr !28
  br i1 %1, label %dec_label_pc_11f3, label %dec_label_pc_11d8, !insn.addr !29

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a9
  %2 = bitcast i64* %stack_var_-1048 to i8*
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %4 = call i8* @strcpy(i8* nonnull %2, i8* %3), !insn.addr !30
  store i8* %2, i8** %.pre-phi.reg2mem, !insn.addr !31
  br label %dec_label_pc_1207, !insn.addr !31

dec_label_pc_11f3:                                ; preds = %dec_label_pc_11a9
  store i64 32770348699510116, i64* %stack_var_-1048, align 8, !insn.addr !32
  %.pre = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !33
  store i8* %.pre, i8** %.pre-phi.reg2mem, !insn.addr !32
  br label %dec_label_pc_1207, !insn.addr !32

dec_label_pc_1207:                                ; preds = %dec_label_pc_11f3, %dec_label_pc_11d8
  %.pre-phi.reload = load i8*, i8** %.pre-phi.reg2mem
  %5 = call i8* @getwd(i8* nonnull %.pre-phi.reload), !insn.addr !33
  %6 = ptrtoint i8* %5 to i64, !insn.addr !33
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %8 = icmp eq i64 %0, %7, !insn.addr !34
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %8, label %dec_label_pc_1238, label %dec_label_pc_1233, !insn.addr !35

dec_label_pc_1233:                                ; preds = %dec_label_pc_1207
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_1238, !insn.addr !36

dec_label_pc_1238:                                ; preds = %dec_label_pc_1233, %dec_label_pc_1207
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37

; uselistorder directives
  uselistorder i64* %stack_var_-1048, { 0, 2, 1 }
  uselistorder i8** %.pre-phi.reg2mem, { 0, 2, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_123a:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-1048 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %1 = icmp eq i64 %arg1, 0, !insn.addr !40
  %2 = bitcast i64* %stack_var_-1048 to i8*
  br i1 %1, label %dec_label_pc_128d, label %dec_label_pc_1269, !insn.addr !41

dec_label_pc_1269:                                ; preds = %dec_label_pc_123a
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %4 = call i8* @strncpy(i8* nonnull %2, i8* %3, i32 ptrtoint (i32* @global_var_3ff to i32)), !insn.addr !42
  br label %dec_label_pc_12af, !insn.addr !43

dec_label_pc_128d:                                ; preds = %dec_label_pc_123a
  %5 = call i8* @strncpy(i8* nonnull %2, i8* getelementptr inbounds ([8 x i8], [8 x i8]* @global_var_2004, i64 0, i64 0), i32 ptrtoint (i32* @global_var_3ff to i32)), !insn.addr !44
  br label %dec_label_pc_12af, !insn.addr !45

dec_label_pc_12af:                                ; preds = %dec_label_pc_128d, %dec_label_pc_1269
  %6 = call i8* @getwd(i8* nonnull %2), !insn.addr !46
  %7 = ptrtoint i8* %6 to i64, !insn.addr !46
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %9 = icmp eq i64 %0, %8, !insn.addr !47
  store i64 %7, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %9, label %dec_label_pc_12e0, label %dec_label_pc_12db, !insn.addr !48

dec_label_pc_12db:                                ; preds = %dec_label_pc_12af
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_12e0, !insn.addr !49

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12af
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i8* %2, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i8* (i8*)* @getwd, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e2:
  %storemerge.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp slt i32 %0, 2, !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_130a, label %dec_label_pc_12fb, !insn.addr !53

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12e2
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !55
  %5 = load i64, i64* %4, align 8, !insn.addr !55
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !56
  br label %dec_label_pc_130a, !insn.addr !56

dec_label_pc_130a:                                ; preds = %dec_label_pc_12e2, %dec_label_pc_12fb
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %6 = call i64 @function_bad(i64 %storemerge.reload), !insn.addr !57
  %7 = call i64 @function_good(i64 %storemerge.reload), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 2, 0, 4, 5, 8, 9, 10, 3, 1, 11, 6, 7 }
  uselistorder label %dec_label_pc_130a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1330:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 3, 8, 5, 4, 0, 9, 6 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @getwd(i8*) local_unnamed_addr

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
!30 = !{i64 4588}
!31 = !{i64 4593}
!32 = !{i64 4612}
!33 = !{i64 4625}
!34 = !{i64 4648}
!35 = !{i64 4657}
!36 = !{i64 4659}
!37 = !{i64 4665}
!38 = !{i64 4666}
!39 = !{i64 4688}
!40 = !{i64 4703}
!41 = !{i64 4711}
!42 = !{i64 4738}
!43 = !{i64 4747}
!44 = !{i64 4774}
!45 = !{i64 4779}
!46 = !{i64 4793}
!47 = !{i64 4816}
!48 = !{i64 4825}
!49 = !{i64 4827}
!50 = !{i64 4833}
!51 = !{i64 4834}
!52 = !{i64 4846}
!53 = !{i64 4857}
!54 = !{i64 4859}
!55 = !{i64 4863}
!56 = !{i64 4867}
!57 = !{i64 4885}
!58 = !{i64 4897}
!59 = !{i64 4908}
!60 = !{i64 4924}
