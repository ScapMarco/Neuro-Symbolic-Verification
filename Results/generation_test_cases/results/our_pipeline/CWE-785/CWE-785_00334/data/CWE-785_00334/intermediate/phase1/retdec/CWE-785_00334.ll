source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"Real path: %s\0A\00"
@global_var_2013 = constant [16 x i8] c"realpath failed\00"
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

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10d0(i8* %name, i8* %resolved) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @realpath(i8* %name, i8* %resolved), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define void @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  call void @perror(i8* %s), !insn.addr !12
  ret void, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4850, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !30
  %3 = call i8* @realpath(i8* %1, i8* nonnull %2), !insn.addr !30
  %4 = icmp eq i8* %3, null, !insn.addr !31
  br i1 %4, label %dec_label_pc_124c, label %dec_label_pc_122f, !insn.addr !32

dec_label_pc_122f:                                ; preds = %dec_label_pc_11e9
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i8* nonnull %3), !insn.addr !33
  br label %dec_label_pc_125b, !insn.addr !34

dec_label_pc_124c:                                ; preds = %dec_label_pc_11e9
  call void @perror(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !35
  br label %dec_label_pc_125b, !insn.addr !35

dec_label_pc_125b:                                ; preds = %dec_label_pc_124c, %dec_label_pc_122f
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %7 = icmp eq i64 %0, %6, !insn.addr !36
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %7, label %dec_label_pc_1270, label %dec_label_pc_126b, !insn.addr !37

dec_label_pc_126b:                                ; preds = %dec_label_pc_125b
  call void @__stack_chk_fail(), !insn.addr !38
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_1270, !insn.addr !38

dec_label_pc_1270:                                ; preds = %dec_label_pc_126b, %dec_label_pc_125b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1272:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %0 = call i64* @malloc(i32 4096), !insn.addr !41
  %1 = ptrtoint i64* %0 to i64, !insn.addr !41
  %2 = icmp eq i64* %0, null, !insn.addr !42
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %2, label %dec_label_pc_12f0, label %dec_label_pc_1297, !insn.addr !43

dec_label_pc_1297:                                ; preds = %dec_label_pc_1272
  %3 = bitcast i64* %0 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %5 = call i8* @realpath(i8* %4, i8* %3), !insn.addr !44
  %6 = icmp eq i8* %5, null, !insn.addr !45
  br i1 %6, label %dec_label_pc_12d2, label %dec_label_pc_12b5, !insn.addr !46

dec_label_pc_12b5:                                ; preds = %dec_label_pc_1297
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i8* nonnull %5), !insn.addr !47
  br label %dec_label_pc_12e1, !insn.addr !48

dec_label_pc_12d2:                                ; preds = %dec_label_pc_1297
  call void @perror(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !49
  br label %dec_label_pc_12e1, !insn.addr !49

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12d2, %dec_label_pc_12b5
  call void @free(i64* nonnull %0), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_12f0, !insn.addr !51

dec_label_pc_12f0:                                ; preds = %dec_label_pc_1272, %dec_label_pc_12e1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1, 3 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12f0, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f2:
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp sgt i32 %0, 1, !insn.addr !55
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br i1 %1, label %dec_label_pc_1312, label %dec_label_pc_133d, !insn.addr !55

dec_label_pc_1312:                                ; preds = %dec_label_pc_12f2
  %2 = ptrtoint i8** %argv to i64, !insn.addr !56
  %3 = add i64 %2, 8, !insn.addr !57
  %4 = inttoptr i64 %3 to i64*, !insn.addr !58
  %5 = load i64, i64* %4, align 8, !insn.addr !58
  %6 = call i64 @function_bad(i64 %5), !insn.addr !59
  %7 = load i64, i64* %4, align 8, !insn.addr !60
  %8 = call i64 @function_good(i64 %7), !insn.addr !61
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_133d, !insn.addr !62

dec_label_pc_133d:                                ; preds = %dec_label_pc_12f2, %dec_label_pc_1312
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 4, 5, 6, 7, 9, 3, 2, 10, 8 }
  uselistorder label %dec_label_pc_133d, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1340:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 7, 4, 0, 8, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @realpath(i8*, i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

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
!29 = !{i64 4607}
!30 = !{i64 4639}
!31 = !{i64 4648}
!32 = !{i64 4653}
!33 = !{i64 4677}
!34 = !{i64 4682}
!35 = !{i64 4694}
!36 = !{i64 4704}
!37 = !{i64 4713}
!38 = !{i64 4715}
!39 = !{i64 4721}
!40 = !{i64 4722}
!41 = !{i64 4743}
!42 = !{i64 4752}
!43 = !{i64 4757}
!44 = !{i64 4773}
!45 = !{i64 4782}
!46 = !{i64 4787}
!47 = !{i64 4811}
!48 = !{i64 4816}
!49 = !{i64 4828}
!50 = !{i64 4840}
!51 = !{i64 4845}
!52 = !{i64 4849}
!53 = !{i64 4850}
!54 = !{i64 4862}
!55 = !{i64 4873}
!56 = !{i64 4882}
!57 = !{i64 4886}
!58 = !{i64 4890}
!59 = !{i64 4896}
!60 = !{i64 4909}
!61 = !{i64 4915}
!62 = !{i64 4920}
!63 = !{i64 4926}
!64 = !{i64 4940}
