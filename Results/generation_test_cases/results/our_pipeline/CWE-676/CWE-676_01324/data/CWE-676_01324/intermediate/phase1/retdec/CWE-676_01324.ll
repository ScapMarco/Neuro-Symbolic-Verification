source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [5 x i8] c"NULL\00"
@global_var_200c = constant [5 x i8] c"test\00"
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

define i32 @function_1070(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4719, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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
  %rax.0.reg2mem = alloca i64, !insn.addr !24
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !25
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !26
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !26
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !26
  %4 = zext i32 %3 to i64, !insn.addr !27
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %6 = icmp eq i64 %0, %5, !insn.addr !28
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !29
  br i1 %6, label %dec_label_pc_11cf, label %dec_label_pc_11ca, !insn.addr !29

dec_label_pc_11ca:                                ; preds = %dec_label_pc_1169
  call void @__stack_chk_fail(), !insn.addr !30
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !30
  br label %dec_label_pc_11cf, !insn.addr !30

dec_label_pc_11cf:                                ; preds = %dec_label_pc_11ca, %dec_label_pc_1169
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !31
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11d1:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %storemerge.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %1 = icmp eq i64 %arg1, 0, !insn.addr !34
  %2 = bitcast i64* %stack_var_-120 to i8*
  br i1 %1, label %dec_label_pc_122c, label %dec_label_pc_1200, !insn.addr !35

dec_label_pc_1200:                                ; preds = %dec_label_pc_11d1
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %4 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %2, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %3), !insn.addr !36
  store i32 %4, i32* %storemerge.reg2mem, !insn.addr !37
  br label %dec_label_pc_1256, !insn.addr !37

dec_label_pc_122c:                                ; preds = %dec_label_pc_11d1
  %5 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %2, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !38
  store i32 %5, i32* %storemerge.reg2mem, !insn.addr !39
  br label %dec_label_pc_1256, !insn.addr !39

dec_label_pc_1256:                                ; preds = %dec_label_pc_122c, %dec_label_pc_1200
  %storemerge.reload = load i32, i32* %storemerge.reg2mem
  %6 = zext i32 %storemerge.reload to i64, !insn.addr !40
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %8 = icmp eq i64 %0, %7, !insn.addr !41
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !42
  br i1 %8, label %dec_label_pc_126d, label %dec_label_pc_1268, !insn.addr !42

dec_label_pc_1268:                                ; preds = %dec_label_pc_1256
  call void @__stack_chk_fail(), !insn.addr !43
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_126d, !insn.addr !43

dec_label_pc_126d:                                ; preds = %dec_label_pc_1268, %dec_label_pc_1256
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44

; uselistorder directives
  uselistorder i8* %2, { 1, 0 }
  uselistorder i32* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_126f:
  %storemerge.reg2mem = alloca i64, !insn.addr !45
  %0 = trunc i64 %argc to i32, !insn.addr !46
  %1 = icmp slt i32 %0, 2, !insn.addr !47
  store i64 ptrtoint ([5 x i8]* @global_var_200c to i64), i64* %storemerge.reg2mem, !insn.addr !47
  br i1 %1, label %dec_label_pc_1299, label %dec_label_pc_1288, !insn.addr !47

dec_label_pc_1288:                                ; preds = %dec_label_pc_126f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !48
  %3 = add i64 %2, 8, !insn.addr !49
  %4 = inttoptr i64 %3 to i64*, !insn.addr !49
  %5 = load i64, i64* %4, align 8, !insn.addr !49
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !50
  br label %dec_label_pc_1299, !insn.addr !50

dec_label_pc_1299:                                ; preds = %dec_label_pc_126f, %dec_label_pc_1288
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %6 = call i64 @function_bad(i64 %storemerge.reload), !insn.addr !51
  %7 = call i64 @function_good(i64 %storemerge.reload), !insn.addr !52
  ret i64 0, !insn.addr !53

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 1, 3, 4, 8, 5, 6, 9, 2, 0, 10, 7 }
  uselistorder label %dec_label_pc_1299, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12bc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !54

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 4, 3, 8, 5, 0, 9, 6 }
}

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
!24 = !{i64 4457}
!25 = !{i64 4479}
!26 = !{i64 4528}
!27 = !{i64 4536}
!28 = !{i64 4543}
!29 = !{i64 4552}
!30 = !{i64 4554}
!31 = !{i64 4560}
!32 = !{i64 4561}
!33 = !{i64 4583}
!34 = !{i64 4598}
!35 = !{i64 4606}
!36 = !{i64 4642}
!37 = !{i64 4650}
!38 = !{i64 4686}
!39 = !{i64 4691}
!40 = !{i64 4694}
!41 = !{i64 4701}
!42 = !{i64 4710}
!43 = !{i64 4712}
!44 = !{i64 4718}
!45 = !{i64 4719}
!46 = !{i64 4731}
!47 = !{i64 4742}
!48 = !{i64 4744}
!49 = !{i64 4748}
!50 = !{i64 4752}
!51 = !{i64 4772}
!52 = !{i64 4784}
!53 = !{i64 4795}
!54 = !{i64 4808}
