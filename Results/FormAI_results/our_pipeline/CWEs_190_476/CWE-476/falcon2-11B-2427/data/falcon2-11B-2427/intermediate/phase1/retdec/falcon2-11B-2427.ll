source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"Queue is full.\00"
@global_var_2013 = constant [16 x i8] c"Queue is empty.\00"
@global_var_2023 = constant [7 x i8] c"Queue:\00"
@global_var_202a = constant [4 x i8] c"%d \00"
@global_var_202e = constant [22 x i8] c"Dequeued element: %d\0A\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i32 %c) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5001, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @initQueue(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = call i64* @malloc(i32 24), !insn.addr !27
  %2 = ptrtoint i64* %1 to i64, !insn.addr !27
  %3 = mul i32 %0, 4, !insn.addr !28
  %4 = call i64* @malloc(i32 %3), !insn.addr !28
  %5 = ptrtoint i64* %4 to i64, !insn.addr !28
  store i64 %5, i64* %1, align 8, !insn.addr !29
  %6 = add i64 %2, 8, !insn.addr !30
  %7 = inttoptr i64 %6 to i32*, !insn.addr !30
  store i32 -1, i32* %7, align 4, !insn.addr !30
  %8 = add i64 %2, 12, !insn.addr !31
  %9 = inttoptr i64 %8 to i32*, !insn.addr !31
  store i32 -1, i32* %9, align 4, !insn.addr !31
  %10 = add i64 %2, 16, !insn.addr !32
  %11 = inttoptr i64 %10 to i32*, !insn.addr !32
  store i32 %0, i32* %11, align 4, !insn.addr !32
  ret i64 %2, !insn.addr !33

; uselistorder directives
  uselistorder i32 %0, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @isEmpty(i64 %arg1) local_unnamed_addr {
dec_label_pc_1207:
  %0 = add i64 %arg1, 8, !insn.addr !34
  %1 = inttoptr i64 %0 to i32*, !insn.addr !34
  %2 = load i32, i32* %1, align 4, !insn.addr !34
  %3 = icmp eq i32 %2, -1, !insn.addr !35
  %4 = zext i1 %3 to i64, !insn.addr !36
  ret i64 %4, !insn.addr !37
}

define i64 @enqueue(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1225:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %0 = add i64 %arg1, 12, !insn.addr !39
  %1 = inttoptr i64 %0 to i32*, !insn.addr !39
  %2 = load i32, i32* %1, align 4, !insn.addr !39
  %3 = add i64 %arg1, 16, !insn.addr !40
  %4 = inttoptr i64 %3 to i32*, !insn.addr !40
  %5 = load i32, i32* %4, align 4, !insn.addr !40
  %6 = add i32 %5, -1, !insn.addr !41
  %7 = icmp eq i32 %2, %6, !insn.addr !42
  %8 = icmp eq i1 %7, false, !insn.addr !43
  br i1 %8, label %dec_label_pc_125e, label %dec_label_pc_124d, !insn.addr !43

dec_label_pc_124d:                                ; preds = %dec_label_pc_1225
  %9 = call i32 @puts(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !44
  %10 = sext i32 %9 to i64, !insn.addr !44
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_128b, !insn.addr !45

dec_label_pc_125e:                                ; preds = %dec_label_pc_1225
  %sext = mul i64 %arg2, 4294967296
  %11 = ashr exact i64 %sext, 32, !insn.addr !46
  %12 = add i32 %2, 1, !insn.addr !47
  store i32 %12, i32* %1, align 4, !insn.addr !48
  %13 = sext i32 %12 to i64, !insn.addr !49
  %14 = mul i64 %13, 4, !insn.addr !50
  %15 = add i64 %14, %arg1, !insn.addr !51
  %16 = and i64 %11, 4294967295, !insn.addr !52
  %17 = trunc i64 %11 to i32, !insn.addr !53
  %18 = inttoptr i64 %15 to i32*, !insn.addr !53
  store i32 %17, i32* %18, align 4, !insn.addr !53
  store i64 %16, i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_128b, !insn.addr !53

dec_label_pc_128b:                                ; preds = %dec_label_pc_125e, %dec_label_pc_124d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54

; uselistorder directives
  uselistorder i64 %11, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
}

define i64 @dequeue(i64 %arg1) local_unnamed_addr {
dec_label_pc_128d:
  %storemerge.reg2mem = alloca i64, !insn.addr !55
  %0 = call i64 @isEmpty(i64 %arg1), !insn.addr !56
  %1 = trunc i64 %0 to i32, !insn.addr !57
  %2 = icmp eq i32 %1, 0, !insn.addr !57
  br i1 %2, label %dec_label_pc_12c3, label %dec_label_pc_12ad, !insn.addr !58

dec_label_pc_12ad:                                ; preds = %dec_label_pc_128d
  %3 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !59
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !60
  br label %dec_label_pc_12f3, !insn.addr !60

dec_label_pc_12c3:                                ; preds = %dec_label_pc_128d
  %4 = add i64 %arg1, 8, !insn.addr !61
  %5 = inttoptr i64 %4 to i32*, !insn.addr !61
  %6 = load i32, i32* %5, align 4, !insn.addr !61
  %7 = sext i32 %6 to i64, !insn.addr !62
  %8 = mul i64 %7, 4, !insn.addr !63
  %9 = add i64 %8, %arg1, !insn.addr !64
  %10 = inttoptr i64 %9 to i32*, !insn.addr !65
  %11 = load i32, i32* %10, align 4, !insn.addr !65
  %12 = add i32 %6, 1, !insn.addr !66
  store i32 %12, i32* %5, align 4, !insn.addr !67
  %13 = zext i32 %11 to i64, !insn.addr !68
  store i64 %13, i64* %storemerge.reg2mem, !insn.addr !68
  br label %dec_label_pc_12f3, !insn.addr !68

dec_label_pc_12f3:                                ; preds = %dec_label_pc_12c3, %dec_label_pc_12ad
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !69

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
}

define i64 @displayQueue(i64 %arg1) local_unnamed_addr {
dec_label_pc_12f5:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !70
  %rdi.02.reg2mem = alloca i64, !insn.addr !70
  %storemerge13.reg2mem = alloca i32, !insn.addr !70
  %.reg2mem = alloca i64, !insn.addr !70
  %0 = call i64 @isEmpty(i64 %arg1), !insn.addr !71
  %1 = trunc i64 %0 to i32, !insn.addr !72
  %2 = icmp eq i32 %1, 0, !insn.addr !72
  br i1 %2, label %dec_label_pc_1326, label %dec_label_pc_1315, !insn.addr !73

dec_label_pc_1315:                                ; preds = %dec_label_pc_12f5
  %3 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !74
  store i32 %3, i32* %storemerge.in.reg2mem, !insn.addr !75
  br label %dec_label_pc_1387, !insn.addr !75

dec_label_pc_1326:                                ; preds = %dec_label_pc_12f5
  %4 = call i32 @puts(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2023, i64 0, i64 0)), !insn.addr !76
  %5 = add i64 %arg1, 8, !insn.addr !77
  %6 = inttoptr i64 %5 to i32*, !insn.addr !77
  %7 = load i32, i32* %6, align 4, !insn.addr !77
  %8 = add i64 %arg1, 12, !insn.addr !78
  %9 = inttoptr i64 %8 to i32*, !insn.addr !78
  %10 = load i32, i32* %9, align 4, !insn.addr !78
  %11 = zext i32 %10 to i64, !insn.addr !78
  %12 = sext i32 %7 to i64, !insn.addr !79
  %13 = icmp sgt i64 %12, %11, !insn.addr !79
  store i64 %12, i64* %.reg2mem, !insn.addr !79
  store i32 %7, i32* %storemerge13.reg2mem, !insn.addr !79
  store i64 ptrtoint ([7 x i8]* @global_var_2023 to i64), i64* %rdi.02.reg2mem, !insn.addr !79
  br i1 %13, label %dec_label_pc_137d, label %dec_label_pc_1341, !insn.addr !79

dec_label_pc_1341:                                ; preds = %dec_label_pc_1326, %dec_label_pc_1341
  %rdi.02.reload = load i64, i64* %rdi.02.reg2mem
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %14 = mul i64 %.reload, 4, !insn.addr !80
  %15 = add i64 %rdi.02.reload, %14, !insn.addr !81
  %16 = inttoptr i64 %15 to i32*, !insn.addr !82
  %17 = load i32, i32* %16, align 4, !insn.addr !82
  %18 = zext i32 %17 to i64, !insn.addr !83
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_202a, i64 0, i64 0), i64 %18), !insn.addr !84
  %20 = add i32 %storemerge13.reload, 1, !insn.addr !85
  %21 = load i32, i32* %9, align 4, !insn.addr !78
  %22 = zext i32 %21 to i64, !insn.addr !78
  %23 = sext i32 %20 to i64, !insn.addr !79
  %24 = icmp sgt i64 %23, %22, !insn.addr !79
  store i64 %23, i64* %.reg2mem, !insn.addr !79
  store i32 %20, i32* %storemerge13.reg2mem, !insn.addr !79
  store i64 ptrtoint ([4 x i8]* @global_var_202a to i64), i64* %rdi.02.reg2mem, !insn.addr !79
  br i1 %24, label %dec_label_pc_137d, label %dec_label_pc_1341, !insn.addr !79

dec_label_pc_137d:                                ; preds = %dec_label_pc_1341, %dec_label_pc_1326
  %25 = call i32 @putchar(i32 10), !insn.addr !86
  store i32 %25, i32* %storemerge.in.reg2mem, !insn.addr !86
  br label %dec_label_pc_1387, !insn.addr !86

dec_label_pc_1387:                                ; preds = %dec_label_pc_137d, %dec_label_pc_1315
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !87

; uselistorder directives
  uselistorder i32* %9, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.02.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder [4 x i8]* @global_var_202a, { 1, 0 }
  uselistorder [7 x i8]* @global_var_2023, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 3, 2, 1, 0, 4 }
  uselistorder i64 (i64)* @isEmpty, { 1, 0 }
  uselistorder label %dec_label_pc_1341, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1389:
  %0 = call i64 @initQueue(i64 10), !insn.addr !88
  %1 = call i64 @enqueue(i64 %0, i64 5), !insn.addr !89
  %2 = call i64 @enqueue(i64 %0, i64 10), !insn.addr !90
  %3 = call i64 @enqueue(i64 %0, i64 15), !insn.addr !91
  %4 = call i64 @enqueue(i64 %0, i64 20), !insn.addr !92
  %5 = call i64 @displayQueue(i64 %0), !insn.addr !93
  %6 = call i64 @dequeue(i64 %0), !insn.addr !94
  %7 = and i64 %6, 4294967295, !insn.addr !95
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_202e, i64 0, i64 0), i64 %7), !insn.addr !96
  %9 = call i64 @displayQueue(i64 %0), !insn.addr !97
  ret i64 0, !insn.addr !98

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 2, 0, 15, 13 }
  uselistorder i64 4294967295, { 1, 0, 2 }
  uselistorder i64 (i64)* @displayQueue, { 1, 0 }
  uselistorder i64 (i64, i64)* @enqueue, { 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1428:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !99

; uselistorder directives
  uselistorder i32 1, { 1, 12, 5, 4, 3, 2, 9, 6, 10, 7, 0, 11, 8 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!26 = !{i64 4533}
!27 = !{i64 4541}
!28 = !{i64 4562}
!29 = !{i64 4574}
!30 = !{i64 4581}
!31 = !{i64 4592}
!32 = !{i64 4606}
!33 = !{i64 4614}
!34 = !{i64 4631}
!35 = !{i64 4634}
!36 = !{i64 4640}
!37 = !{i64 4644}
!38 = !{i64 4645}
!39 = !{i64 4668}
!40 = !{i64 4675}
!41 = !{i64 4678}
!42 = !{i64 4681}
!43 = !{i64 4683}
!44 = !{i64 4695}
!45 = !{i64 4700}
!46 = !{i64 4661}
!47 = !{i64 4709}
!48 = !{i64 4716}
!49 = !{i64 4733}
!50 = !{i64 4735}
!51 = !{i64 4739}
!52 = !{i64 4742}
!53 = !{i64 4745}
!54 = !{i64 4748}
!55 = !{i64 4749}
!56 = !{i64 4772}
!57 = !{i64 4777}
!58 = !{i64 4779}
!59 = !{i64 4791}
!60 = !{i64 4801}
!61 = !{i64 4814}
!62 = !{i64 4817}
!63 = !{i64 4819}
!64 = !{i64 4823}
!65 = !{i64 4826}
!66 = !{i64 4838}
!67 = !{i64 4845}
!68 = !{i64 4848}
!69 = !{i64 4852}
!70 = !{i64 4853}
!71 = !{i64 4876}
!72 = !{i64 4881}
!73 = !{i64 4883}
!74 = !{i64 4895}
!75 = !{i64 4900}
!76 = !{i64 4912}
!77 = !{i64 4921}
!78 = !{i64 4981}
!79 = !{i64 4987}
!80 = !{i64 4942}
!81 = !{i64 4946}
!82 = !{i64 4949}
!83 = !{i64 4951}
!84 = !{i64 4968}
!85 = !{i64 4973}
!86 = !{i64 4994}
!87 = !{i64 5000}
!88 = !{i64 5018}
!89 = !{i64 5039}
!90 = !{i64 5056}
!91 = !{i64 5073}
!92 = !{i64 5090}
!93 = !{i64 5102}
!94 = !{i64 5114}
!95 = !{i64 5119}
!96 = !{i64 5136}
!97 = !{i64 5148}
!98 = !{i64 5159}
!99 = !{i64 5172}
