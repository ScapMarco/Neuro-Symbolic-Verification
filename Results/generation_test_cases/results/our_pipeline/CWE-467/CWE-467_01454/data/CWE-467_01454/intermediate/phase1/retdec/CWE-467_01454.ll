source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i32] %wide-string
@0 = constant [3 x i32] %wide-string
@1 = external global i32
@global_var_2018 = constant [3 x i32] %wide-string

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 16360 to i64*), align 8, !insn.addr !1
  %1 = icmp eq i64 %0, 0, !insn.addr !2
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !3
  br i1 %1, label %dec_label_pc_1016, label %dec_label_pc_1014, !insn.addr !3

dec_label_pc_1014:                                ; preds = %dec_label_pc_1000
  call void @__gmon_start__(), !insn.addr !4
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !4
  br label %dec_label_pc_1016, !insn.addr !4

dec_label_pc_1016:                                ; preds = %dec_label_pc_1014, %dec_label_pc_1000
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !5
}

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1090(i64* %ptr) local_unnamed_addr {
dec_label_pc_1090:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32* @function_10b0(i32* %dest, i32* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32* @wcsncpy(i32* %dest, i32* %src, i32 %n), !insn.addr !9
  ret i32* %0, !insn.addr !9
}

define i32 @function_10c0(i32* %s, i32 %n, i32* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i32*, i32, i32*, ...) @swprintf(i32* %s, i32 %n, i32* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10d0(i32 %size) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4747, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !27
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !29
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !29
  %3 = call i32* @wcsncpy(i32* nonnull %1, i32* %2, i32 8), !insn.addr !29
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %5 = icmp eq i64 %0, %4, !insn.addr !30
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %5, label %dec_label_pc_122f, label %dec_label_pc_122a, !insn.addr !31

dec_label_pc_122a:                                ; preds = %dec_label_pc_11c9
  call void @__stack_chk_fail(), !insn.addr !32
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_122f, !insn.addr !32

dec_label_pc_122f:                                ; preds = %dec_label_pc_122a, %dec_label_pc_11c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1231:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !36
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !36
  %3 = call i32* @wcsncpy(i32* nonnull %1, i32* %2, i32 400), !insn.addr !36
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %5 = icmp eq i64 %0, %4, !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %5, label %dec_label_pc_1289, label %dec_label_pc_1284, !insn.addr !38

dec_label_pc_1284:                                ; preds = %dec_label_pc_1231
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_1289, !insn.addr !39

dec_label_pc_1289:                                ; preds = %dec_label_pc_1284, %dec_label_pc_1231
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_128b:
  %stack_var_-16.0.reg2mem = alloca i64, !insn.addr !41
  %0 = trunc i64 %argc to i32, !insn.addr !42
  %1 = icmp slt i32 %0, 2, !insn.addr !43
  store i64 ptrtoint ([5 x i32]* @global_var_2004 to i64), i64* %stack_var_-16.0.reg2mem, !insn.addr !43
  br i1 %1, label %dec_label_pc_12e8, label %dec_label_pc_12af, !insn.addr !43

dec_label_pc_12af:                                ; preds = %dec_label_pc_128b
  %2 = call i64* @malloc(i32 400), !insn.addr !44
  %3 = ptrtoint i64* %2 to i64, !insn.addr !44
  %4 = bitcast i64* %2 to i32*, !insn.addr !45
  %5 = call i32 (i32*, i32, i32*, ...) @swprintf(i32* %4, i32 100, i32* getelementptr inbounds ([3 x i32], [3 x i32]* @global_var_2018, i64 0, i64 0)), !insn.addr !45
  store i64 %3, i64* %stack_var_-16.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_12e8, !insn.addr !45

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12af, %dec_label_pc_128b
  %stack_var_-16.0.reload = load i64, i64* %stack_var_-16.0.reg2mem
  %6 = call i64 @function_bad(i64 %stack_var_-16.0.reload), !insn.addr !46
  %7 = call i64 @function_good(i64 %stack_var_-16.0.reload), !insn.addr !47
  br i1 %1, label %dec_label_pc_1312, label %dec_label_pc_1306, !insn.addr !48

dec_label_pc_1306:                                ; preds = %dec_label_pc_12e8
  %8 = inttoptr i64 %stack_var_-16.0.reload to i64*, !insn.addr !49
  call void @free(i64* %8), !insn.addr !49
  br label %dec_label_pc_1312, !insn.addr !49

dec_label_pc_1312:                                ; preds = %dec_label_pc_1306, %dec_label_pc_12e8
  ret i64 0, !insn.addr !50

; uselistorder directives
  uselistorder i64 %stack_var_-16.0.reload, { 2, 0, 1 }
  uselistorder i64 0, { 3, 4, 5, 0, 1, 8, 6, 2, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_131c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !51

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32* @wcsncpy(i32*, i32*, i32) local_unnamed_addr

declare i32 @swprintf(i32*, i32, i32*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4553}
!28 = !{i64 4575}
!29 = !{i64 4629}
!30 = !{i64 4639}
!31 = !{i64 4648}
!32 = !{i64 4650}
!33 = !{i64 4656}
!34 = !{i64 4657}
!35 = !{i64 4679}
!36 = !{i64 4719}
!37 = !{i64 4729}
!38 = !{i64 4738}
!39 = !{i64 4740}
!40 = !{i64 4746}
!41 = !{i64 4747}
!42 = !{i64 4759}
!43 = !{i64 4781}
!44 = !{i64 4788}
!45 = !{i64 4835}
!46 = !{i64 4847}
!47 = !{i64 4859}
!48 = !{i64 4868}
!49 = !{i64 4877}
!50 = !{i64 4888}
!51 = !{i64 4904}
