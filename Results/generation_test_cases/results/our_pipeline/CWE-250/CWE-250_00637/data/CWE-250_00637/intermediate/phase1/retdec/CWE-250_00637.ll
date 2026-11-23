source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [22 x i8] c"Running with uid: %d\0A\00"
@global_var_201a = constant [26 x i8] c"Failed to drop privileges\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i8* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(i8* %nptr) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1110(i32 %uid) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4840, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %0 = trunc i64 %arg1 to i32, !insn.addr !30
  %1 = call i32 @setuid(i32 %0), !insn.addr !31
  %2 = call i32 @getuid(), !insn.addr !32
  %3 = zext i32 %2 to i64, !insn.addr !33
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2004, i64 0, i64 0), i64 %3), !insn.addr !34
  %5 = call i64* @malloc(i32 100), !insn.addr !35
  %6 = ptrtoint i64* %5 to i64, !insn.addr !35
  %7 = icmp eq i64* %5, null, !insn.addr !36
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %7, label %dec_label_pc_126c, label %dec_label_pc_1252, !insn.addr !37

dec_label_pc_1252:                                ; preds = %dec_label_pc_1209
  %8 = bitcast i64* %5 to i32*, !insn.addr !38
  store i32 1953719668, i32* %8, align 4, !insn.addr !38
  %9 = add i64 %6, 4, !insn.addr !39
  %10 = inttoptr i64 %9 to i8*, !insn.addr !39
  store i8 0, i8* %10, align 1, !insn.addr !39
  call void @free(i64* nonnull %5), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_126c, !insn.addr !40

dec_label_pc_126c:                                ; preds = %dec_label_pc_1252, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41

; uselistorder directives
  uselistorder i64 %6, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_126f:
  %rax.0.in.reg2mem = alloca i64, !insn.addr !42
  %0 = call i32 @getuid(), !insn.addr !43
  %1 = zext i32 %0 to i64, !insn.addr !44
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !45
  %3 = call i64* @malloc(i32 100), !insn.addr !46
  %4 = icmp eq i64* %3, null, !insn.addr !47
  br i1 %4, label %dec_label_pc_12c8, label %dec_label_pc_12ae, !insn.addr !48

dec_label_pc_12ae:                                ; preds = %dec_label_pc_126f
  %5 = ptrtoint i64* %3 to i64, !insn.addr !46
  %6 = bitcast i64* %3 to i32*, !insn.addr !49
  store i32 1953719668, i32* %6, align 4, !insn.addr !49
  %7 = add i64 %5, 4, !insn.addr !50
  %8 = inttoptr i64 %7 to i8*, !insn.addr !50
  store i8 0, i8* %8, align 1, !insn.addr !50
  call void @free(i64* nonnull %3), !insn.addr !51
  br label %dec_label_pc_12c8, !insn.addr !51

dec_label_pc_12c8:                                ; preds = %dec_label_pc_12ae, %dec_label_pc_126f
  %9 = trunc i64 %arg1 to i32, !insn.addr !52
  %10 = call i32 @setuid(i32 %9), !insn.addr !53
  %11 = icmp eq i32 %10, 0, !insn.addr !54
  store i64 0, i64* %rax.0.in.reg2mem, !insn.addr !55
  br i1 %11, label %dec_label_pc_12e5, label %dec_label_pc_12d6, !insn.addr !55

dec_label_pc_12d6:                                ; preds = %dec_label_pc_12c8
  %12 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_201a, i64 0, i64 0)), !insn.addr !56
  %phitmp = sext i32 %12 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !56
  br label %dec_label_pc_12e5, !insn.addr !56

dec_label_pc_12e5:                                ; preds = %dec_label_pc_12d6, %dec_label_pc_12c8
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !57

; uselistorder directives
  uselistorder i64* %3, { 0, 1, 3, 2 }
  uselistorder i32 (i32)* @setuid, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 ()* @getuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e8:
  %storemerge.reg2mem = alloca i64, !insn.addr !58
  %0 = trunc i64 %argc to i32, !insn.addr !59
  %1 = icmp sgt i32 %0, 1, !insn.addr !60
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !60
  br i1 %1, label %dec_label_pc_1308, label %dec_label_pc_1337, !insn.addr !60

dec_label_pc_1308:                                ; preds = %dec_label_pc_12e8
  %2 = ptrtoint i8** %argv to i64, !insn.addr !61
  %3 = add i64 %2, 8, !insn.addr !62
  %4 = inttoptr i64 %3 to i64*, !insn.addr !63
  %5 = load i64, i64* %4, align 8, !insn.addr !63
  %6 = inttoptr i64 %5 to i8*, !insn.addr !64
  %7 = call i32 @atoi(i8* %6), !insn.addr !64
  %8 = zext i32 %7 to i64, !insn.addr !65
  %9 = call i64 @function_bad(i64 %8), !insn.addr !66
  %10 = call i64 @function_good(i64 %8), !insn.addr !67
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !68
  br label %dec_label_pc_1337, !insn.addr !68

dec_label_pc_1337:                                ; preds = %dec_label_pc_12e8, %dec_label_pc_1308
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !69

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 5, 1, 6, 7, 9, 3, 2, 10, 8 }
  uselistorder label %dec_label_pc_1337, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_133c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !70

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4629}
!31 = !{i64 4637}
!32 = !{i64 4642}
!33 = !{i64 4647}
!34 = !{i64 4664}
!35 = !{i64 4674}
!36 = !{i64 4683}
!37 = !{i64 4688}
!38 = !{i64 4694}
!39 = !{i64 4700}
!40 = !{i64 4711}
!41 = !{i64 4718}
!42 = !{i64 4719}
!43 = !{i64 4734}
!44 = !{i64 4739}
!45 = !{i64 4756}
!46 = !{i64 4766}
!47 = !{i64 4775}
!48 = !{i64 4780}
!49 = !{i64 4786}
!50 = !{i64 4792}
!51 = !{i64 4803}
!52 = !{i64 4808}
!53 = !{i64 4813}
!54 = !{i64 4818}
!55 = !{i64 4820}
!56 = !{i64 4832}
!57 = !{i64 4839}
!58 = !{i64 4840}
!59 = !{i64 4852}
!60 = !{i64 4863}
!61 = !{i64 4872}
!62 = !{i64 4876}
!63 = !{i64 4880}
!64 = !{i64 4886}
!65 = !{i64 4897}
!66 = !{i64 4899}
!67 = !{i64 4909}
!68 = !{i64 4914}
!69 = !{i64 4920}
!70 = !{i64 4936}
