source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"X \00"
@global_var_2007 = constant [3 x i8] c"  \00"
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

define i32 @function_10a0(i32 %c) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0(i32 %seed) local_unnamed_addr {
dec_label_pc_10c0:
  call void @srand(i32 %seed), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(i32* %timer) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @time(i32* %timer), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @rand(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5273, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @generateMaze(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !28
  %0 = call i32 @time(i32* null), !insn.addr !29
  call void @srand(i32 %0), !insn.addr !30
  %arg1.tr = trunc i64 %arg1 to i32
  %1 = mul i32 %arg1.tr, 8, !insn.addr !31
  %2 = call i64* @malloc(i32 %1), !insn.addr !31
  %3 = ptrtoint i64* %2 to i64, !insn.addr !31
  %4 = icmp sgt i32 %arg1.tr, 0
  br i1 %4, label %dec_label_pc_122b.preheader, label %dec_label_pc_13c2, !insn.addr !32

dec_label_pc_122b.preheader:                      ; preds = %dec_label_pc_11e9
  %wide.trip.count8 = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_122b

dec_label_pc_122b:                                ; preds = %dec_label_pc_122b.preheader, %dec_label_pc_122b
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %5 = mul i64 %indvars.iv6.reload, 8, !insn.addr !33
  %6 = add i64 %5, %3, !insn.addr !34
  %7 = call i64* @malloc(i32 40), !insn.addr !35
  %8 = ptrtoint i64* %7 to i64, !insn.addr !35
  %9 = inttoptr i64 %6 to i64*, !insn.addr !36
  store i64 %8, i64* %9, align 8, !insn.addr !36
  %10 = add i64 %8, 24, !insn.addr !37
  %11 = inttoptr i64 %10 to i64*, !insn.addr !37
  store i64 0, i64* %11, align 8, !insn.addr !37
  %12 = load i64, i64* %9, align 8, !insn.addr !38
  %13 = add i64 %12, 16, !insn.addr !39
  %14 = inttoptr i64 %13 to i64*, !insn.addr !39
  store i64 0, i64* %14, align 8, !insn.addr !39
  %15 = load i64, i64* %9, align 8, !insn.addr !40
  %16 = add i64 %15, 8, !insn.addr !41
  %17 = inttoptr i64 %16 to i64*, !insn.addr !41
  store i64 0, i64* %17, align 8, !insn.addr !41
  %18 = load i64, i64* %9, align 8, !insn.addr !42
  %19 = inttoptr i64 %18 to i64*, !insn.addr !43
  store i64 0, i64* %19, align 8, !insn.addr !43
  %20 = load i64, i64* %9, align 8, !insn.addr !44
  %21 = add i64 %20, 36, !insn.addr !45
  %22 = inttoptr i64 %21 to i32*, !insn.addr !45
  store i32 -1, i32* %22, align 4, !insn.addr !45
  %23 = load i64, i64* %9, align 8, !insn.addr !46
  %24 = add i64 %23, 32, !insn.addr !47
  %25 = inttoptr i64 %24 to i32*, !insn.addr !47
  store i32 -1, i32* %25, align 4, !insn.addr !47
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond9 = icmp eq i64 %indvars.iv.next7, %wide.trip.count8
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !32
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !32
  br i1 %exitcond9, label %dec_label_pc_1322, label %dec_label_pc_122b, !insn.addr !32

dec_label_pc_1322:                                ; preds = %dec_label_pc_122b, %dec_label_pc_1322
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %26 = call i32 @rand(), !insn.addr !48
  %27 = mul i64 %indvars.iv.reload, 8, !insn.addr !49
  %28 = add i64 %27, %3, !insn.addr !50
  %29 = inttoptr i64 %28 to i64*, !insn.addr !51
  %30 = load i64, i64* %29, align 8, !insn.addr !51
  %31 = srem i32 %26, 10
  %32 = add i64 %30, 32, !insn.addr !52
  %33 = inttoptr i64 %32 to i32*, !insn.addr !52
  store i32 %31, i32* %33, align 4, !insn.addr !52
  %34 = call i32 @rand(), !insn.addr !53
  %35 = load i64, i64* %29, align 8, !insn.addr !54
  %36 = srem i32 %34, 10
  %37 = add i64 %35, 36, !insn.addr !55
  %38 = inttoptr i64 %37 to i32*, !insn.addr !55
  store i32 %36, i32* %38, align 4, !insn.addr !55
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !56
  br i1 %exitcond, label %dec_label_pc_13c2, label %dec_label_pc_1322, !insn.addr !56

dec_label_pc_13c2:                                ; preds = %dec_label_pc_1322, %dec_label_pc_11e9
  ret i64 %3, !insn.addr !57

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i32 %arg1.tr, { 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1322, { 1, 0 }
  uselistorder label %dec_label_pc_122b, { 1, 0 }
}

define i64 @drawMaze(i64 %arg1) local_unnamed_addr {
dec_label_pc_13cc:
  %storemerge5.reg2mem = alloca i32, !insn.addr !58
  %storemerge14.reg2mem = alloca i32, !insn.addr !58
  %indvars.iv.reg2mem = alloca i64, !insn.addr !58
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_147d.preheader

dec_label_pc_13fd:                                ; preds = %dec_label_pc_1465, %dec_label_pc_1469.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = mul i64 %indvars.iv.reload, 8, !insn.addr !59
  %1 = add i64 %0, %arg1, !insn.addr !60
  %2 = inttoptr i64 %1 to i64*, !insn.addr !61
  %3 = load i64, i64* %2, align 8, !insn.addr !61
  %4 = add i64 %3, 32, !insn.addr !62
  %5 = inttoptr i64 %4 to i32*, !insn.addr !62
  %6 = load i32, i32* %5, align 4, !insn.addr !62
  %7 = icmp eq i32 %storemerge14.reload, %6, !insn.addr !63
  %8 = icmp eq i1 %7, false, !insn.addr !64
  br i1 %8, label %dec_label_pc_1451, label %dec_label_pc_141c, !insn.addr !64

dec_label_pc_141c:                                ; preds = %dec_label_pc_13fd
  %9 = add i64 %3, 36, !insn.addr !65
  %10 = inttoptr i64 %9 to i32*, !insn.addr !65
  %11 = load i32, i32* %10, align 4, !insn.addr !65
  %12 = icmp eq i32 %storemerge5.reload, %11, !insn.addr !66
  %13 = icmp eq i1 %12, false, !insn.addr !67
  br i1 %13, label %dec_label_pc_1451, label %dec_label_pc_143b, !insn.addr !67

dec_label_pc_143b:                                ; preds = %dec_label_pc_141c
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !68
  br label %dec_label_pc_1465, !insn.addr !69

dec_label_pc_1451:                                ; preds = %dec_label_pc_141c, %dec_label_pc_13fd
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !70
  br label %dec_label_pc_1465, !insn.addr !70

dec_label_pc_1465:                                ; preds = %dec_label_pc_1451, %dec_label_pc_143b
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !71
  br i1 %exitcond, label %dec_label_pc_146f, label %dec_label_pc_13fd, !insn.addr !71

dec_label_pc_146f:                                ; preds = %dec_label_pc_1465
  %16 = call i32 @putchar(i32 10), !insn.addr !72
  %17 = add nuw nsw i32 %storemerge14.reload, 1, !insn.addr !73
  %exitcond6 = icmp eq i32 %17, 10
  store i32 %17, i32* %storemerge14.reg2mem, !insn.addr !74
  br i1 %exitcond6, label %dec_label_pc_1487, label %dec_label_pc_1469.preheader, !insn.addr !74

dec_label_pc_1469.preheader:                      ; preds = %dec_label_pc_146f, %dec_label_pc_147d.preheader
  %storemerge14.reload = load i32, i32* %storemerge14.reg2mem
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13fd

dec_label_pc_1487:                                ; preds = %dec_label_pc_146f
  %18 = add nuw nsw i32 %storemerge5.reload, 1, !insn.addr !75
  %exitcond7 = icmp eq i32 %18, 10
  store i32 %18, i32* %storemerge5.reg2mem, !insn.addr !76
  br i1 %exitcond7, label %dec_label_pc_1495, label %dec_label_pc_147d.preheader, !insn.addr !76

dec_label_pc_147d.preheader:                      ; preds = %dec_label_pc_1487, %dec_label_pc_13cc
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  store i32 0, i32* %storemerge14.reg2mem
  br label %dec_label_pc_1469.preheader

dec_label_pc_1495:                                ; preds = %dec_label_pc_1487
  %19 = sext i32 %16 to i64, !insn.addr !72
  ret i64 %19, !insn.addr !77

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 1, 0 }
  uselistorder i32 %storemerge14.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge14.reg2mem, { 2, 0, 1 }
  uselistorder i32 10, { 2, 3, 4, 0, 1 }
  uselistorder i64 1, { 0, 2, 1 }
  uselistorder i64 8, { 0, 1, 3, 2 }
  uselistorder i32 0, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1469.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13fd, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1499:
  %0 = call i64 @generateMaze(i64 100), !insn.addr !78
  %1 = call i64 @drawMaze(i64 %0), !insn.addr !79
  ret i64 0, !insn.addr !80

; uselistorder directives
  uselistorder i64 0, { 4, 0, 9, 10, 11, 12, 1, 6, 7, 8, 14, 2, 15, 5, 3, 16, 13 }
  uselistorder i64 100, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14c8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !81

; uselistorder directives
  uselistorder i32 1, { 1, 10, 9, 4, 3, 2, 6, 5, 0, 8, 7 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!29 = !{i64 4606}
!30 = !{i64 4613}
!31 = !{i64 4630}
!32 = !{i64 4880}
!33 = !{i64 4656}
!34 = !{i64 4668}
!35 = !{i64 4677}
!36 = !{i64 4682}
!37 = !{i64 4708}
!38 = !{i64 4737}
!39 = !{i64 4744}
!40 = !{i64 4768}
!41 = !{i64 4775}
!42 = !{i64 4800}
!43 = !{i64 4807}
!44 = !{i64 4830}
!45 = !{i64 4833}
!46 = !{i64 4861}
!47 = !{i64 4867}
!48 = !{i64 4898}
!49 = !{i64 4910}
!50 = !{i64 4922}
!51 = !{i64 4925}
!52 = !{i64 4967}
!53 = !{i64 4970}
!54 = !{i64 4997}
!55 = !{i64 5039}
!56 = !{i64 5052}
!57 = !{i64 5067}
!58 = !{i64 5068}
!59 = !{i64 5122}
!60 = !{i64 5134}
!61 = !{i64 5137}
!62 = !{i64 5140}
!63 = !{i64 5143}
!64 = !{i64 5146}
!65 = !{i64 5171}
!66 = !{i64 5174}
!67 = !{i64 5177}
!68 = !{i64 5194}
!69 = !{i64 5199}
!70 = !{i64 5216}
!71 = !{i64 5229}
!72 = !{i64 5236}
!73 = !{i64 5241}
!74 = !{i64 5249}
!75 = !{i64 5255}
!76 = !{i64 5263}
!77 = !{i64 5272}
!78 = !{i64 5290}
!79 = !{i64 5306}
!80 = !{i64 5317}
!81 = !{i64 5332}
