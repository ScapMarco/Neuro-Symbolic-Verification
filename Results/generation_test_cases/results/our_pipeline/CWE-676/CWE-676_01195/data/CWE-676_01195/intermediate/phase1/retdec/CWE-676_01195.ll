source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [11 x i8] c"safe_input\00"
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

define i32 @function_1090(i8* %s, i32 %flag, i32 %slen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, i32, i32, i8*, ...) @__sprintf_chk(i8* %s, i32 %flag, i32 %slen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4788, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %stack_var_-128.0.reg2mem = alloca i64, !insn.addr !25
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  store i64 %arg1, i64* %stack_var_-128.0.reg2mem, !insn.addr !27
  br label %dec_label_pc_11d2, !insn.addr !27

dec_label_pc_11d2:                                ; preds = %dec_label_pc_11d2, %dec_label_pc_1189
  %stack_var_-128.0.reload = load i64, i64* %stack_var_-128.0.reg2mem
  %1 = inttoptr i64 %stack_var_-128.0.reload to i8*, !insn.addr !28
  %2 = load i8, i8* %1, align 1, !insn.addr !28
  %3 = icmp eq i8 %2, 0, !insn.addr !29
  %4 = icmp eq i1 %3, false, !insn.addr !30
  %5 = add i64 %stack_var_-128.0.reload, 1
  store i64 %5, i64* %stack_var_-128.0.reg2mem, !insn.addr !30
  br i1 %4, label %dec_label_pc_11d2, label %dec_label_pc_11dd, !insn.addr !30

dec_label_pc_11dd:                                ; preds = %dec_label_pc_11d2
  %6 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !31
  %7 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %8 = call i32 (i8*, i32, i32, i8*, ...) @__sprintf_chk(i8* nonnull %6, i32 0, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %7), !insn.addr !31
  %9 = zext i32 %8 to i64, !insn.addr !32
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %11 = icmp eq i64 %0, %10, !insn.addr !33
  store i64 %9, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %11, label %dec_label_pc_1226, label %dec_label_pc_1221, !insn.addr !34

dec_label_pc_1221:                                ; preds = %dec_label_pc_11dd
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1226, !insn.addr !35

dec_label_pc_1226:                                ; preds = %dec_label_pc_1221, %dec_label_pc_11dd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64* %stack_var_-128.0.reg2mem, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1228:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %storemerge.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %2 = call i32 @strlen(i8* %1), !insn.addr !39
  %3 = icmp ult i32 %2, 100
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !40
  br i1 %3, label %dec_label_pc_1269, label %dec_label_pc_129e, !insn.addr !40

dec_label_pc_1269:                                ; preds = %dec_label_pc_1228
  %4 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !41
  %5 = call i32 (i8*, i32, i32, i8*, ...) @__sprintf_chk(i8* nonnull %4, i32 0, i32 99, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %1), !insn.addr !41
  %6 = zext i32 %5 to i64, !insn.addr !42
  store i64 %6, i64* %storemerge.reg2mem, !insn.addr !42
  br label %dec_label_pc_129e, !insn.addr !42

dec_label_pc_129e:                                ; preds = %dec_label_pc_1228, %dec_label_pc_1269
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %8 = icmp eq i64 %0, %7, !insn.addr !43
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %8, label %dec_label_pc_12b2, label %dec_label_pc_12ad, !insn.addr !44

dec_label_pc_12ad:                                ; preds = %dec_label_pc_129e
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_12b2, !insn.addr !45

dec_label_pc_12b2:                                ; preds = %dec_label_pc_12ad, %dec_label_pc_129e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder label %dec_label_pc_129e, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12b4:
  %storemerge.reg2mem = alloca i64, !insn.addr !47
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = icmp sgt i32 %0, 1, !insn.addr !49
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !49
  br i1 %1, label %dec_label_pc_12d4, label %dec_label_pc_12fb, !insn.addr !49

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12b4
  %2 = ptrtoint i8** %argv to i64, !insn.addr !50
  %3 = add i64 %2, 8, !insn.addr !51
  %4 = inttoptr i64 %3 to i64*, !insn.addr !52
  %5 = load i64, i64* %4, align 8, !insn.addr !52
  %6 = call i64 @function_bad(i64 %5), !insn.addr !53
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2007 to i64)), !insn.addr !54
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !55
  br label %dec_label_pc_12fb, !insn.addr !55

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12b4, %dec_label_pc_12d4
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !56

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 6, 2, 1, 7, 5 }
  uselistorder label %dec_label_pc_12fb, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1300:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 9, 4, 3, 10, 6, 5, 0, 11, 7 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @__sprintf_chk(i8*, i32, i32, i8*, ...) local_unnamed_addr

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
!27 = !{i64 4537}
!28 = !{i64 4566}
!29 = !{i64 4569}
!30 = !{i64 4571}
!31 = !{i64 4615}
!32 = !{i64 4623}
!33 = !{i64 4630}
!34 = !{i64 4639}
!35 = !{i64 4641}
!36 = !{i64 4647}
!37 = !{i64 4648}
!38 = !{i64 4670}
!39 = !{i64 4695}
!40 = !{i64 4704}
!41 = !{i64 4755}
!42 = !{i64 4763}
!43 = !{i64 4770}
!44 = !{i64 4779}
!45 = !{i64 4781}
!46 = !{i64 4787}
!47 = !{i64 4788}
!48 = !{i64 4800}
!49 = !{i64 4811}
!50 = !{i64 4820}
!51 = !{i64 4824}
!52 = !{i64 4828}
!53 = !{i64 4834}
!54 = !{i64 4849}
!55 = !{i64 4854}
!56 = !{i64 4860}
!57 = !{i64 4876}
