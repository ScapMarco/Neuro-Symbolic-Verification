source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1060(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4596, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1169:
  %stack_var_-24 = alloca i64, align 8
  %0 = bitcast i64* %stack_var_-24 to i8*, !insn.addr !24
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !24
  %2 = call i8* @strncpy(i8* nonnull %0, i8* %1, i32 20), !insn.addr !24
  %3 = ptrtoint i8* %2 to i64, !insn.addr !24
  ret i64 %3, !insn.addr !25
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1198:
  %stack_var_-40 = alloca i64, align 8
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !26
  %1 = call i32 @strlen(i8* %0), !insn.addr !26
  %2 = sext i32 %1 to i64, !insn.addr !26
  %3 = icmp ult i64 %2, 15
  %4 = select i1 %3, i64 %2, i64 15, !insn.addr !27
  %5 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !28
  %6 = trunc i64 %4 to i32, !insn.addr !28
  %7 = call i8* @strncpy(i8* nonnull %5, i8* %0, i32 %6), !insn.addr !28
  %8 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !29
  %9 = add i64 %4, %8, !insn.addr !30
  %10 = inttoptr i64 %9 to i8*, !insn.addr !31
  store i8 0, i8* %10, align 1, !insn.addr !31
  ret i64 %9, !insn.addr !32

; uselistorder directives
  uselistorder i64 %9, { 1, 0 }
  uselistorder i64* %stack_var_-40, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11f4:
  %0 = trunc i64 %argc to i32, !insn.addr !33
  %1 = icmp slt i32 %0, 2, !insn.addr !34
  br i1 %1, label %dec_label_pc_1233, label %dec_label_pc_120d, !insn.addr !34

dec_label_pc_120d:                                ; preds = %dec_label_pc_11f4
  %2 = ptrtoint i8** %argv to i64, !insn.addr !35
  %3 = add i64 %2, 8, !insn.addr !36
  %4 = inttoptr i64 %3 to i64*, !insn.addr !37
  %5 = load i64, i64* %4, align 8, !insn.addr !37
  %6 = call i64 @function_bad(i64 %5), !insn.addr !38
  %7 = load i64, i64* %4, align 8, !insn.addr !39
  %8 = call i64 @function_good(i64 %7), !insn.addr !40
  br label %dec_label_pc_1233, !insn.addr !40

dec_label_pc_1233:                                ; preds = %dec_label_pc_120d, %dec_label_pc_11f4
  ret i64 0, !insn.addr !41

; uselistorder directives
  uselistorder i64 0, { 1, 4, 2, 0, 5, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_123c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !42

; uselistorder directives
  uselistorder i32 1, { 1, 3, 4, 0, 5, 2 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4492}
!25 = !{i64 4503}
!26 = !{i64 4527}
!27 = !{i64 4548}
!28 = !{i64 4574}
!29 = !{i64 4579}
!30 = !{i64 4587}
!31 = !{i64 4590}
!32 = !{i64 4595}
!33 = !{i64 4608}
!34 = !{i64 4619}
!35 = !{i64 4621}
!36 = !{i64 4625}
!37 = !{i64 4629}
!38 = !{i64 4635}
!39 = !{i64 4648}
!40 = !{i64 4654}
!41 = !{i64 4665}
!42 = !{i64 4680}
