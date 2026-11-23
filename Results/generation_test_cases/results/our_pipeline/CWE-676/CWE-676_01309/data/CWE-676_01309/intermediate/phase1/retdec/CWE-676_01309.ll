source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [23 x i8] c"Current directory: %s\0A\00"
@global_var_201b = constant [5 x i8] c"test\00"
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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1090(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i8* @function_10a0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_10d0(i8* %buf) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @getwd(i8* %buf), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4856, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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
  %stack_var_-152 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %1 = bitcast i64* %stack_var_-152 to i8*, !insn.addr !29
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !29
  %3 = call i8* @strcpy(i8* nonnull %1, i8* %2), !insn.addr !29
  %4 = call i8* @getwd(i8* nonnull %1), !insn.addr !30
  %5 = icmp eq i8* %4, null, !insn.addr !31
  br i1 %5, label %dec_label_pc_1245, label %dec_label_pc_1227, !insn.addr !32

dec_label_pc_1227:                                ; preds = %dec_label_pc_11c9
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i8* nonnull %4), !insn.addr !33
  br label %dec_label_pc_1245, !insn.addr !33

dec_label_pc_1245:                                ; preds = %dec_label_pc_1227, %dec_label_pc_11c9
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %8 = icmp eq i64 %0, %7, !insn.addr !34
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %8, label %dec_label_pc_125a, label %dec_label_pc_1255, !insn.addr !35

dec_label_pc_1255:                                ; preds = %dec_label_pc_1245
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_125a, !insn.addr !36

dec_label_pc_125a:                                ; preds = %dec_label_pc_1255, %dec_label_pc_1245
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_125c:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-152 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %1 = bitcast i64* %stack_var_-152 to i8*, !insn.addr !40
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !40
  %3 = call i8* @strncpy(i8* nonnull %1, i8* %2, i32 127), !insn.addr !40
  %4 = call i8* @getwd(i8* nonnull %1), !insn.addr !41
  %5 = icmp eq i8* %4, null, !insn.addr !42
  br i1 %5, label %dec_label_pc_12e1, label %dec_label_pc_12c3, !insn.addr !43

dec_label_pc_12c3:                                ; preds = %dec_label_pc_125c
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i8* nonnull %4), !insn.addr !44
  br label %dec_label_pc_12e1, !insn.addr !44

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12c3, %dec_label_pc_125c
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %8 = icmp eq i64 %0, %7, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %8, label %dec_label_pc_12f6, label %dec_label_pc_12f1, !insn.addr !46

dec_label_pc_12f1:                                ; preds = %dec_label_pc_12e1
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_12f6, !insn.addr !47

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12f1, %dec_label_pc_12e1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i8* (i8*)* @getwd, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f8:
  %storemerge.reg2mem = alloca i64, !insn.addr !49
  %0 = trunc i64 %argc to i32, !insn.addr !50
  %1 = icmp sgt i32 %0, 1, !insn.addr !51
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !51
  br i1 %1, label %dec_label_pc_1318, label %dec_label_pc_133f, !insn.addr !51

dec_label_pc_1318:                                ; preds = %dec_label_pc_12f8
  %2 = ptrtoint i8** %argv to i64, !insn.addr !52
  %3 = add i64 %2, 8, !insn.addr !53
  %4 = inttoptr i64 %3 to i64*, !insn.addr !54
  %5 = load i64, i64* %4, align 8, !insn.addr !54
  %6 = call i64 @function_bad(i64 %5), !insn.addr !55
  %7 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_201b to i64)), !insn.addr !56
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !57
  br label %dec_label_pc_133f, !insn.addr !57

dec_label_pc_133f:                                ; preds = %dec_label_pc_12f8, %dec_label_pc_1318
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !58

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 8, 4, 3, 9, 7 }
  uselistorder label %dec_label_pc_133f, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1344:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !59

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!29 = !{i64 4610}
!30 = !{i64 4625}
!31 = !{i64 4637}
!32 = !{i64 4645}
!33 = !{i64 4672}
!34 = !{i64 4682}
!35 = !{i64 4691}
!36 = !{i64 4693}
!37 = !{i64 4699}
!38 = !{i64 4700}
!39 = !{i64 4722}
!40 = !{i64 4762}
!41 = !{i64 4781}
!42 = !{i64 4793}
!43 = !{i64 4801}
!44 = !{i64 4828}
!45 = !{i64 4838}
!46 = !{i64 4847}
!47 = !{i64 4849}
!48 = !{i64 4855}
!49 = !{i64 4856}
!50 = !{i64 4868}
!51 = !{i64 4879}
!52 = !{i64 4888}
!53 = !{i64 4892}
!54 = !{i64 4896}
!55 = !{i64 4902}
!56 = !{i64 4917}
!57 = !{i64 4922}
!58 = !{i64 4928}
!59 = !{i64 4944}
