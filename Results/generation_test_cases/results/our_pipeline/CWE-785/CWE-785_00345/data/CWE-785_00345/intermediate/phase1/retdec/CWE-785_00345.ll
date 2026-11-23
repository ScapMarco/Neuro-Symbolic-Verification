source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [23 x i8] c"Current directory: %s\0A\00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %path) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_10e0(i8* %buf) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i8* @getwd(i8* %buf), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4823, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-26 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %2 = call i32 @chdir(i8* %1), !insn.addr !30
  %3 = icmp eq i32 %2, 0, !insn.addr !31
  %4 = icmp eq i1 %3, false, !insn.addr !32
  br i1 %4, label %dec_label_pc_124a, label %dec_label_pc_1218, !insn.addr !32

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e9
  %5 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !33
  %6 = call i8* @getwd(i8* nonnull %5), !insn.addr !33
  %7 = icmp eq i8* %6, null, !insn.addr !34
  br i1 %7, label %dec_label_pc_124a, label %dec_label_pc_122f, !insn.addr !35

dec_label_pc_122f:                                ; preds = %dec_label_pc_1218
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !36
  br label %dec_label_pc_124a, !insn.addr !36

dec_label_pc_124a:                                ; preds = %dec_label_pc_122f, %dec_label_pc_1218, %dec_label_pc_11e9
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %10 = icmp eq i64 %0, %9, !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %10, label %dec_label_pc_125f, label %dec_label_pc_125a, !insn.addr !38

dec_label_pc_125a:                                ; preds = %dec_label_pc_124a
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_125f, !insn.addr !39

dec_label_pc_125f:                                ; preds = %dec_label_pc_125a, %dec_label_pc_124a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1261:
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %1 = call i32 @chdir(i8* %0), !insn.addr !42
  %2 = sext i32 %1 to i64, !insn.addr !42
  %3 = icmp eq i32 %1, 0, !insn.addr !43
  %4 = icmp eq i1 %3, false, !insn.addr !44
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %4, label %dec_label_pc_12d4, label %dec_label_pc_1281, !insn.addr !44

dec_label_pc_1281:                                ; preds = %dec_label_pc_1261
  %5 = call i64* @malloc(i32 4096), !insn.addr !45
  %6 = ptrtoint i64* %5 to i64, !insn.addr !45
  %7 = icmp eq i64* %5, null, !insn.addr !46
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %7, label %dec_label_pc_12d4, label %dec_label_pc_1296, !insn.addr !47

dec_label_pc_1296:                                ; preds = %dec_label_pc_1281
  %8 = bitcast i64* %5 to i8*
  %9 = call i8* @getwd(i8* %8), !insn.addr !48
  %10 = icmp eq i8* %9, null, !insn.addr !49
  br i1 %10, label %dec_label_pc_12c8, label %dec_label_pc_12ad, !insn.addr !50

dec_label_pc_12ad:                                ; preds = %dec_label_pc_1296
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %5), !insn.addr !51
  br label %dec_label_pc_12c8, !insn.addr !51

dec_label_pc_12c8:                                ; preds = %dec_label_pc_12ad, %dec_label_pc_1296
  call void @free(i64* nonnull %5), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_12d4, !insn.addr !52

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12c8, %dec_label_pc_1281, %dec_label_pc_1261
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i64* %5, { 0, 1, 3, 2, 4 }
  uselistorder i8* (i8*)* @getwd, { 1, 0, 2 }
  uselistorder i32 (i8*)* @chdir, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12d7:
  %storemerge.reg2mem = alloca i64, !insn.addr !54
  %0 = trunc i64 %argc to i32, !insn.addr !55
  %1 = icmp sgt i32 %0, 1, !insn.addr !56
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !56
  br i1 %1, label %dec_label_pc_12f7, label %dec_label_pc_1322, !insn.addr !56

dec_label_pc_12f7:                                ; preds = %dec_label_pc_12d7
  %2 = ptrtoint i8** %argv to i64, !insn.addr !57
  %3 = add i64 %2, 8, !insn.addr !58
  %4 = inttoptr i64 %3 to i64*, !insn.addr !59
  %5 = load i64, i64* %4, align 8, !insn.addr !59
  %6 = call i64 @function_bad(i64 %5), !insn.addr !60
  %7 = load i64, i64* %4, align 8, !insn.addr !61
  %8 = call i64 @function_good(i64 %7), !insn.addr !62
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !63
  br label %dec_label_pc_1322, !insn.addr !63

dec_label_pc_1322:                                ; preds = %dec_label_pc_12d7, %dec_label_pc_12f7
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !64

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 4, 5, 7, 3, 2, 8, 6 }
  uselistorder label %dec_label_pc_1322, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1324:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !65

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 7, 4, 0, 8, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @getwd(i8*) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4601}
!30 = !{i64 4623}
!31 = !{i64 4628}
!32 = !{i64 4630}
!33 = !{i64 4639}
!34 = !{i64 4648}
!35 = !{i64 4653}
!36 = !{i64 4677}
!37 = !{i64 4687}
!38 = !{i64 4696}
!39 = !{i64 4698}
!40 = !{i64 4704}
!41 = !{i64 4705}
!42 = !{i64 4728}
!43 = !{i64 4733}
!44 = !{i64 4735}
!45 = !{i64 4742}
!46 = !{i64 4751}
!47 = !{i64 4756}
!48 = !{i64 4765}
!49 = !{i64 4774}
!50 = !{i64 4779}
!51 = !{i64 4803}
!52 = !{i64 4815}
!53 = !{i64 4822}
!54 = !{i64 4823}
!55 = !{i64 4835}
!56 = !{i64 4846}
!57 = !{i64 4855}
!58 = !{i64 4859}
!59 = !{i64 4863}
!60 = !{i64 4869}
!61 = !{i64 4882}
!62 = !{i64 4888}
!63 = !{i64 4893}
!64 = !{i64 4899}
!65 = !{i64 4912}
