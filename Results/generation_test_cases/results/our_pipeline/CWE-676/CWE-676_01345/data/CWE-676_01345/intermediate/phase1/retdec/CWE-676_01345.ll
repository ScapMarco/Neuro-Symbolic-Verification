source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = constant [5 x i32] %wide-string
@global_var_2020 = constant [11 x i32] %wide-string
@1 = external global i32
@global_var_2008 = constant [5 x i32] %wide-string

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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32* @function_1080(i32* %s1, i32* %s2, i32 %n) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32* @wmemcpy(i32* %s1, i32* %s2, i32 %n), !insn.addr !7
  ret i32* %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10a0(i32* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4798, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = bitcast i64* %stack_var_-56 to i32*, !insn.addr !28
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !28
  %3 = call i32* @wmemcpy(i32* nonnull %1, i32* %2, i32 15), !insn.addr !28
  %4 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !29
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %6 = icmp eq i64 %0, %5, !insn.addr !30
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %6, label %dec_label_pc_1210, label %dec_label_pc_120b, !insn.addr !31

dec_label_pc_120b:                                ; preds = %dec_label_pc_11a9
  call void @__stack_chk_fail(), !insn.addr !32
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_1210, !insn.addr !32

dec_label_pc_1210:                                ; preds = %dec_label_pc_120b, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1212:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !36
  %2 = call i32 @wcslen(i32* %1), !insn.addr !36
  %3 = icmp ult i32 %2, 10
  br i1 %3, label %dec_label_pc_1248, label %dec_label_pc_126d, !insn.addr !37

dec_label_pc_1248:                                ; preds = %dec_label_pc_1212
  %4 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !38
  %5 = bitcast i64* %stack_var_-56 to i32*, !insn.addr !39
  %6 = call i32* @wmemcpy(i32* nonnull %5, i32* %1, i32 %2), !insn.addr !39
  %7 = sext i32 %2 to i64, !insn.addr !40
  %8 = mul i64 %7, 4, !insn.addr !41
  %9 = add i64 %4, -48, !insn.addr !41
  %10 = add i64 %9, %8, !insn.addr !41
  %11 = inttoptr i64 %10 to i32*, !insn.addr !41
  store i32 0, i32* %11, align 4, !insn.addr !41
  br label %dec_label_pc_128c, !insn.addr !42

dec_label_pc_126d:                                ; preds = %dec_label_pc_1212
  %12 = bitcast i64* %stack_var_-56 to i32*, !insn.addr !43
  %13 = call i32* @wmemcpy(i32* nonnull %12, i32* %1, i32 9), !insn.addr !43
  br label %dec_label_pc_128c, !insn.addr !44

dec_label_pc_128c:                                ; preds = %dec_label_pc_126d, %dec_label_pc_1248
  %14 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !45
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %16 = icmp eq i64 %0, %15, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %16, label %dec_label_pc_12bc, label %dec_label_pc_12b7, !insn.addr !47

dec_label_pc_12b7:                                ; preds = %dec_label_pc_128c
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12bc, !insn.addr !48

dec_label_pc_12bc:                                ; preds = %dec_label_pc_12b7, %dec_label_pc_128c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder i32 %2, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32*, ...)* @wprintf, { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wmemcpy, { 2, 0, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12be:
  %storemerge.reg2mem = alloca i64, !insn.addr !50
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp sgt i32 %0, 1, !insn.addr !52
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !52
  br i1 %1, label %dec_label_pc_12de, label %dec_label_pc_1305, !insn.addr !52

dec_label_pc_12de:                                ; preds = %dec_label_pc_12be
  %2 = ptrtoint i8** %argv to i64, !insn.addr !53
  %3 = add i64 %2, 8, !insn.addr !54
  %4 = inttoptr i64 %3 to i64*, !insn.addr !55
  %5 = load i64, i64* %4, align 8, !insn.addr !55
  %6 = call i64 @function_bad(i64 %5), !insn.addr !56
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i32]* @global_var_2020 to i64)), !insn.addr !57
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !58
  br label %dec_label_pc_1305, !insn.addr !58

dec_label_pc_1305:                                ; preds = %dec_label_pc_12be, %dec_label_pc_12de
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !59

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 4, 5, 8, 6, 3, 9, 7 }
  uselistorder label %dec_label_pc_1305, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1308:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 8, 7, 3, 9, 4, 0, 10, 5 }
}

declare i32* @wmemcpy(i32*, i32*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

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
!28 = !{i64 4571}
!29 = !{i64 4598}
!30 = !{i64 4608}
!31 = !{i64 4617}
!32 = !{i64 4619}
!33 = !{i64 4625}
!34 = !{i64 4626}
!35 = !{i64 4642}
!36 = !{i64 4664}
!37 = !{i64 4678}
!38 = !{i64 4631}
!39 = !{i64 4698}
!40 = !{i64 4703}
!41 = !{i64 4707}
!42 = !{i64 4715}
!43 = !{i64 4736}
!44 = !{i64 4741}
!45 = !{i64 4770}
!46 = !{i64 4780}
!47 = !{i64 4789}
!48 = !{i64 4791}
!49 = !{i64 4797}
!50 = !{i64 4798}
!51 = !{i64 4810}
!52 = !{i64 4821}
!53 = !{i64 4830}
!54 = !{i64 4834}
!55 = !{i64 4838}
!56 = !{i64 4844}
!57 = !{i64 4859}
!58 = !{i64 4864}
!59 = !{i64 4870}
!60 = !{i64 4884}
