source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [19 x i8] c"Copied string: %s\0A\00"
@global_var_2017 = constant [5 x i8] c"test\00"
@global_var_201c = constant [5 x i8] c"safe\00"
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

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32* @function_10b0(i32* %dest, i32* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32* @wcpncpy(i32* %dest, i32* %src, i32 %n), !insn.addr !10
  ret i32* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4817, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %1 = bitcast i64* %stack_var_-120 to i32*, !insn.addr !28
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !28
  %3 = call i32* @wcpncpy(i32* nonnull %1, i32* %2, i32 50), !insn.addr !28
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !29
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %6 = icmp eq i64 %0, %5, !insn.addr !30
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %6, label %dec_label_pc_1215, label %dec_label_pc_1210, !insn.addr !31

dec_label_pc_1210:                                ; preds = %dec_label_pc_11a9
  call void @__stack_chk_fail(), !insn.addr !32
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_1215, !insn.addr !32

dec_label_pc_1215:                                ; preds = %dec_label_pc_1210, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1217:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %2 = call i32 @strlen(i8* %1), !insn.addr !36
  %3 = icmp ult i32 %2, 50
  %4 = bitcast i64* %stack_var_-120 to i32*
  %5 = inttoptr i64 %arg1 to i32*
  br i1 %3, label %dec_label_pc_1256, label %dec_label_pc_127b, !insn.addr !37

dec_label_pc_1256:                                ; preds = %dec_label_pc_1217
  %6 = add i32 %2, 1, !insn.addr !38
  %7 = call i32* @wcpncpy(i32* nonnull %4, i32* %5, i32 %6), !insn.addr !38
  br label %dec_label_pc_129f, !insn.addr !39

dec_label_pc_127b:                                ; preds = %dec_label_pc_1217
  %8 = call i32* @wcpncpy(i32* nonnull %4, i32* %5, i32 50), !insn.addr !40
  br label %dec_label_pc_129f, !insn.addr !41

dec_label_pc_129f:                                ; preds = %dec_label_pc_127b, %dec_label_pc_1256
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !42
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %11 = icmp eq i64 %0, %10, !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %11, label %dec_label_pc_12cf, label %dec_label_pc_12ca, !insn.addr !44

dec_label_pc_12ca:                                ; preds = %dec_label_pc_129f
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_12cf, !insn.addr !45

dec_label_pc_12cf:                                ; preds = %dec_label_pc_12ca, %dec_label_pc_129f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wcpncpy, { 2, 0, 1, 3 }
  uselistorder i32 50, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12d1:
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp slt i32 %0, 2, !insn.addr !48
  br i1 %1, label %dec_label_pc_12ff, label %dec_label_pc_12ea, !insn.addr !48

dec_label_pc_12ea:                                ; preds = %dec_label_pc_12d1
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = call i64 @function_bad(i64 %5), !insn.addr !52
  br label %dec_label_pc_130e, !insn.addr !53

dec_label_pc_12ff:                                ; preds = %dec_label_pc_12d1
  %7 = call i64 @function_bad(i64 ptrtoint ([5 x i8]* @global_var_2017 to i64)), !insn.addr !54
  br label %dec_label_pc_130e, !insn.addr !54

dec_label_pc_130e:                                ; preds = %dec_label_pc_12ff, %dec_label_pc_12ea
  %8 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_201c to i64)), !insn.addr !55
  ret i64 0, !insn.addr !56

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 5, 6, 8, 4, 2, 9, 7 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1324:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 2, 7, 3, 0, 8, 4 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32* @wcpncpy(i32*, i32*, i32) local_unnamed_addr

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
!27 = !{i64 4537}
!28 = !{i64 4576}
!29 = !{i64 4603}
!30 = !{i64 4613}
!31 = !{i64 4622}
!32 = !{i64 4624}
!33 = !{i64 4630}
!34 = !{i64 4631}
!35 = !{i64 4653}
!36 = !{i64 4678}
!37 = !{i64 4692}
!38 = !{i64 4724}
!39 = !{i64 4729}
!40 = !{i64 4758}
!41 = !{i64 4763}
!42 = !{i64 4789}
!43 = !{i64 4799}
!44 = !{i64 4808}
!45 = !{i64 4810}
!46 = !{i64 4816}
!47 = !{i64 4829}
!48 = !{i64 4840}
!49 = !{i64 4842}
!50 = !{i64 4846}
!51 = !{i64 4850}
!52 = !{i64 4856}
!53 = !{i64 4861}
!54 = !{i64 4873}
!55 = !{i64 4888}
!56 = !{i64 4899}
!57 = !{i64 4912}
