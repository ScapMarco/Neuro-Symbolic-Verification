source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [5 x i8] c"test\00"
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
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_1090(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4763, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !27
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !27
  %4 = icmp slt i32 %3, 0, !insn.addr !28
  %5 = icmp eq i1 %4, false, !insn.addr !29
  %. = select i1 %5, i64 0, i64 4294967295
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %7 = icmp eq i64 %0, %6, !insn.addr !30
  store i64 %., i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %7, label %dec_label_pc_11fe, label %dec_label_pc_11f9, !insn.addr !31

dec_label_pc_11f9:                                ; preds = %dec_label_pc_1189
  call void @__stack_chk_fail(), !insn.addr !32
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_11fe, !insn.addr !32

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11f9, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1200:
  %rax.1.reg2mem = alloca i64, !insn.addr !34
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %2 = call i32 @strlen(i8* %1), !insn.addr !36
  %3 = icmp ult i32 %2, 100
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %3, label %dec_label_pc_1241, label %dec_label_pc_1285, !insn.addr !37

dec_label_pc_1241:                                ; preds = %dec_label_pc_1200
  %4 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !38
  %5 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %4, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %1), !insn.addr !38
  %6 = icmp ult i32 %5, 100
  %. = select i1 %6, i64 0, i64 4294967295
  store i64 %., i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_1285, !insn.addr !39

dec_label_pc_1285:                                ; preds = %dec_label_pc_1241, %dec_label_pc_1200
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %8 = icmp eq i64 %0, %7, !insn.addr !40
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !41
  br i1 %8, label %dec_label_pc_1299, label %dec_label_pc_1294, !insn.addr !41

dec_label_pc_1294:                                ; preds = %dec_label_pc_1285
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !42
  br label %dec_label_pc_1299, !insn.addr !42

dec_label_pc_1299:                                ; preds = %dec_label_pc_1294, %dec_label_pc_1285
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !43

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 1, 0, 2 }
  uselistorder i64 4294967295, { 1, 0, 2 }
  uselistorder i32 100, { 0, 2, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_129b:
  %0 = ptrtoint i8** %argv to i64, !insn.addr !44
  %1 = add i64 %0, 8, !insn.addr !45
  %2 = inttoptr i64 %1 to i64*, !insn.addr !45
  %3 = load i64, i64* %2, align 8, !insn.addr !45
  %4 = icmp eq i64 %3, 0, !insn.addr !46
  %5 = icmp eq i1 %4, false, !insn.addr !47
  %6 = select i1 %5, i64 %3, i64 ptrtoint ([5 x i8]* @global_var_2007 to i64), !insn.addr !48
  %7 = call i64 @function_bad(i64 %6), !insn.addr !49
  %8 = call i64 @function_good(i64 %6), !insn.addr !50
  ret i64 0, !insn.addr !51

; uselistorder directives
  uselistorder i64 %6, { 1, 0 }
  uselistorder i64 0, { 1, 8, 3, 4, 5, 6, 9, 2, 0, 10, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !52

; uselistorder directives
  uselistorder i32 1, { 1, 6, 3, 2, 7, 4, 0, 8, 5 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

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
!25 = !{i64 4489}
!26 = !{i64 4511}
!27 = !{i64 4560}
!28 = !{i64 4568}
!29 = !{i64 4572}
!30 = !{i64 4590}
!31 = !{i64 4599}
!32 = !{i64 4601}
!33 = !{i64 4607}
!34 = !{i64 4608}
!35 = !{i64 4630}
!36 = !{i64 4655}
!37 = !{i64 4664}
!38 = !{i64 4707}
!39 = !{i64 4736}
!40 = !{i64 4745}
!41 = !{i64 4754}
!42 = !{i64 4756}
!43 = !{i64 4762}
!44 = !{i64 4782}
!45 = !{i64 4786}
!46 = !{i64 4794}
!47 = !{i64 4799}
!48 = !{i64 4812}
!49 = !{i64 4819}
!50 = !{i64 4831}
!51 = !{i64 4842}
!52 = !{i64 4856}
