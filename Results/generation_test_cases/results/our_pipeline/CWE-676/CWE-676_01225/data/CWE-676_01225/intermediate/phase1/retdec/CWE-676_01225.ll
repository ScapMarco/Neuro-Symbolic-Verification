source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i8] c"test\00"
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

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10a0(i64* %s1, i64* %s2, i32 %n) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @memcmp(i64* %s1, i64* %s2, i32 %n), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10b0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4840, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !27
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !29
  %3 = call i32 @strlen(i8* %2), !insn.addr !29
  %4 = inttoptr i64 %arg1 to i64*, !insn.addr !30
  %5 = call i64* @memcpy(i64* nonnull %stack_var_-120, i64* %4, i32 %3), !insn.addr !30
  %6 = call i32 @strlen(i8* %2), !insn.addr !31
  %7 = sext i32 %6 to i64, !insn.addr !31
  %8 = add i64 %0, -112, !insn.addr !32
  %9 = add i64 %8, %7, !insn.addr !32
  %10 = inttoptr i64 %9 to i8*, !insn.addr !32
  store i8 0, i8* %10, align 1, !insn.addr !32
  %11 = call i32 @memcmp(i64* nonnull %stack_var_-120, i64* bitcast ([5 x i8]* @global_var_2004 to i64*), i32 4), !insn.addr !33
  %12 = zext i32 %11 to i64, !insn.addr !34
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %14 = icmp eq i64 %1, %13, !insn.addr !35
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %14, label %dec_label_pc_123f, label %dec_label_pc_123a, !insn.addr !36

dec_label_pc_123a:                                ; preds = %dec_label_pc_11a9
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_123f, !insn.addr !37

dec_label_pc_123f:                                ; preds = %dec_label_pc_123a, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1241:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %storemerge.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !41
  %2 = call i32 @strlen(i8* %1), !insn.addr !41
  %3 = icmp ult i32 %2, 100
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !42
  br i1 %3, label %dec_label_pc_1280, label %dec_label_pc_12cf, !insn.addr !42

dec_label_pc_1280:                                ; preds = %dec_label_pc_1241
  %4 = inttoptr i64 %arg1 to i64*, !insn.addr !43
  %5 = call i64* @memcpy(i64* nonnull %stack_var_-120, i64* %4, i32 %2), !insn.addr !43
  %6 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !44
  %7 = sext i32 %2 to i64, !insn.addr !45
  %8 = add i64 %7, %6, !insn.addr !46
  %9 = inttoptr i64 %8 to i8*, !insn.addr !47
  store i8 0, i8* %9, align 1, !insn.addr !47
  %10 = call i32 @memcmp(i64* nonnull %stack_var_-120, i64* bitcast ([5 x i8]* @global_var_2004 to i64*), i32 4), !insn.addr !48
  %phitmp = zext i32 %10 to i64
  store i64 %phitmp, i64* %storemerge.reg2mem, !insn.addr !49
  br label %dec_label_pc_12cf, !insn.addr !49

dec_label_pc_12cf:                                ; preds = %dec_label_pc_1241, %dec_label_pc_1280
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %12 = icmp eq i64 %0, %11, !insn.addr !50
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %12, label %dec_label_pc_12e6, label %dec_label_pc_12e1, !insn.addr !51

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12cf
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_12e6, !insn.addr !52

dec_label_pc_12e6:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_12cf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i32 %2, { 1, 0, 2 }
  uselistorder i64* %stack_var_-120, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i64*, i64*, i32)* @memcmp, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_12cf, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e8:
  %storemerge.reg2mem = alloca i64, !insn.addr !54
  %0 = trunc i64 %argc to i32, !insn.addr !55
  %1 = icmp slt i32 %0, 2, !insn.addr !56
  store i64 ptrtoint ([5 x i8]* @global_var_2004 to i64), i64* %storemerge.reg2mem, !insn.addr !56
  br i1 %1, label %dec_label_pc_131a, label %dec_label_pc_1301, !insn.addr !56

dec_label_pc_1301:                                ; preds = %dec_label_pc_12e8
  %2 = ptrtoint i8** %argv to i64, !insn.addr !57
  %3 = add i64 %2, 8, !insn.addr !58
  %4 = inttoptr i64 %3 to i64*, !insn.addr !58
  %5 = load i64, i64* %4, align 8, !insn.addr !58
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !59
  br label %dec_label_pc_131a, !insn.addr !59

dec_label_pc_131a:                                ; preds = %dec_label_pc_12e8, %dec_label_pc_1301
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %6 = call i64 @function_bad(i64 %storemerge.reload), !insn.addr !60
  %7 = call i64 @function_good(i64 %storemerge.reload), !insn.addr !61
  ret i64 0, !insn.addr !62

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 1, 4, 2, 0, 5, 3 }
  uselistorder label %dec_label_pc_131a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_133c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 4, 3, 9, 8, 5, 0, 10, 6 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @memcmp(i64*, i64*, i32) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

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
!27 = !{i64 4526}
!28 = !{i64 4543}
!29 = !{i64 4568}
!30 = !{i64 4593}
!31 = !{i64 4608}
!32 = !{i64 4613}
!33 = !{i64 4640}
!34 = !{i64 4648}
!35 = !{i64 4655}
!36 = !{i64 4664}
!37 = !{i64 4666}
!38 = !{i64 4672}
!39 = !{i64 4673}
!40 = !{i64 4695}
!41 = !{i64 4720}
!42 = !{i64 4734}
!43 = !{i64 4757}
!44 = !{i64 4762}
!45 = !{i64 4766}
!46 = !{i64 4770}
!47 = !{i64 4773}
!48 = !{i64 4798}
!49 = !{i64 4806}
!50 = !{i64 4822}
!51 = !{i64 4831}
!52 = !{i64 4833}
!53 = !{i64 4839}
!54 = !{i64 4840}
!55 = !{i64 4852}
!56 = !{i64 4863}
!57 = !{i64 4865}
!58 = !{i64 4869}
!59 = !{i64 4877}
!60 = !{i64 4897}
!61 = !{i64 4909}
!62 = !{i64 4920}
!63 = !{i64 4936}
