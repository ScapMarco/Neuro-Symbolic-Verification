source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [28 x i8] c"Weak encryption result: %s\0A\00"
@global_var_2020 = constant [24 x i8] c"Strong hash result: %s\0A\00"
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

define void @function_1060() local_unnamed_addr {
dec_label_pc_1060:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1070(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4819, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @des_encrypt2(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1169:
  %0 = ptrtoint i64* %arg2 to i64
  store i64 7164775517690881399, i64* %arg2, align 8, !insn.addr !24
  %1 = add i64 %0, 8, !insn.addr !25
  %2 = inttoptr i64 %1 to i64*, !insn.addr !25
  store i64 7232609913488308594, i64* %2, align 8, !insn.addr !25
  %3 = add i64 %0, 16, !insn.addr !26
  %4 = inttoptr i64 %3 to i32*, !insn.addr !26
  store i32 6386785, i32* %4, align 4, !insn.addr !26
  ret i64 %0, !insn.addr !27

; uselistorder directives
  uselistorder i64 %0, { 2, 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11a2:
  %0 = ptrtoint i64* %arg2 to i64
  store i64 7520843626745853043, i64* %arg2, align 8, !insn.addr !28
  %1 = add i64 %0, 8, !insn.addr !29
  %2 = inttoptr i64 %1 to i64*, !insn.addr !29
  store i64 7017839004152787809, i64* %2, align 8, !insn.addr !29
  %3 = add i64 %0, 15, !insn.addr !30
  %4 = inttoptr i64 %3 to i32*, !insn.addr !30
  store i32 6386785, i32* %4, align 4, !insn.addr !30
  ret i64 %0, !insn.addr !31

; uselistorder directives
  uselistorder i64 %0, { 2, 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11db:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-135 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  store i64 8532478965287118195, i64* %stack_var_-135, align 8, !insn.addr !34
  %1 = call i64 @des_encrypt2(i64* nonnull %stack_var_-135, i64* nonnull %stack_var_-120), !insn.addr !35
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !36
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %4 = icmp eq i64 %0, %3, !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %4, label %dec_label_pc_1255, label %dec_label_pc_1250, !insn.addr !38

dec_label_pc_1250:                                ; preds = %dec_label_pc_11db
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_1255, !insn.addr !39

dec_label_pc_1255:                                ; preds = %dec_label_pc_1250, %dec_label_pc_11db
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1257:
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-135 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !42
  store i64 8532478965287118195, i64* %stack_var_-135, align 8, !insn.addr !43
  %1 = call i64 @sha256(i64* nonnull %stack_var_-135, i64* nonnull %stack_var_-120), !insn.addr !44
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !45
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %4 = icmp eq i64 %0, %3, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %4, label %dec_label_pc_12d1, label %dec_label_pc_12cc, !insn.addr !47

dec_label_pc_12cc:                                ; preds = %dec_label_pc_1257
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12d1, !insn.addr !48

dec_label_pc_12d1:                                ; preds = %dec_label_pc_12cc, %dec_label_pc_1257
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12d3:
  %0 = call i64 @function_bad(), !insn.addr !50
  %1 = call i64 @function_good(), !insn.addr !51
  ret i64 0, !insn.addr !52

; uselistorder directives
  uselistorder i64 0, { 3, 0, 5, 6, 1, 7, 8, 10, 4, 2, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12f8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !53

; uselistorder directives
  uselistorder i32 1, { 1, 6, 5, 2, 8, 7, 3, 0, 9, 4 }
}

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
!24 = !{i64 4497}
!25 = !{i64 4500}
!26 = !{i64 4504}
!27 = !{i64 4513}
!28 = !{i64 4554}
!29 = !{i64 4557}
!30 = !{i64 4561}
!31 = !{i64 4570}
!32 = !{i64 4571}
!33 = !{i64 4583}
!34 = !{i64 4608}
!35 = !{i64 4640}
!36 = !{i64 4667}
!37 = !{i64 4677}
!38 = !{i64 4686}
!39 = !{i64 4688}
!40 = !{i64 4694}
!41 = !{i64 4695}
!42 = !{i64 4707}
!43 = !{i64 4732}
!44 = !{i64 4764}
!45 = !{i64 4791}
!46 = !{i64 4801}
!47 = !{i64 4810}
!48 = !{i64 4812}
!49 = !{i64 4818}
!50 = !{i64 4832}
!51 = !{i64 4842}
!52 = !{i64 4853}
!53 = !{i64 4868}
