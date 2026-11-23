source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [5 x i8] c"open\00"
@global_var_200d = constant [5 x i8] c"mmap\00"
@global_var_2012 = constant [20 x i8] c"Invalid coordinates\00"
@global_var_2026 = constant [7 x i8] c"malloc\00"
@global_var_2030 = constant [49 x i8] c"Usage: %s <image_file> <x> <y> <width> <height>\0A\00"
@global_var_2061 = constant [11 x i8] c"load_image\00"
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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1110(i32 %fd, i64* %buf, i32 %n) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @write(i32 %fd, i64* %buf, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i64* @function_1130(i64* %addr, i32 %len, i32 %prot, i32 %flags, i32 %fd, i32 %offset) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @mmap(i64* %addr, i32 %len, i32 %prot, i32 %flags, i32 %fd, i32 %offset), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1150(i32 %fd) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @close(i32 %fd), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1160(i32 %size) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1170(i64* %addr, i32 %len) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @munmap(i64* %addr, i32 %len), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1180(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define void @function_1190(i8* %s) local_unnamed_addr {
dec_label_pc_1190:
  call void @perror(i8* %s), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_11a0(i8* %nptr) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11b0(i32 %fd, %stat* %buf) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @fstat(i32 %fd, %stat* %buf), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5625, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @load_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !34
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %3 = call i64* @malloc(i32 24), !insn.addr !36
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !37
  %5 = call i32 (i8*, i32, ...) @open(i8* %4, i32 0), !insn.addr !37
  %6 = icmp eq i32 %5, -1, !insn.addr !38
  %7 = icmp eq i1 %6, false, !insn.addr !39
  br i1 %7, label %dec_label_pc_1320, label %dec_label_pc_1307, !insn.addr !39

dec_label_pc_1307:                                ; preds = %dec_label_pc_12a9
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1420, !insn.addr !41

dec_label_pc_1320:                                ; preds = %dec_label_pc_12a9
  %8 = ptrtoint i64* %3 to i64, !insn.addr !36
  %9 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !42
  %10 = call i32 @fstat(i32 %5, %stat* nonnull %9), !insn.addr !42
  %11 = icmp slt i32 %1, 0
  %narrow = zext i1 %11 to i32
  %12 = add i64 %8, 12, !insn.addr !43
  %13 = inttoptr i64 %12 to i32*, !insn.addr !43
  store i32 %narrow, i32* %13, align 4, !insn.addr !43
  %14 = call i64* @mmap(i64* null, i32 %1, i32 1, i32 2, i32 %5, i32 0), !insn.addr !44
  %15 = ptrtoint i64* %14 to i64, !insn.addr !44
  store i64 %15, i64* %3, align 8, !insn.addr !45
  %16 = icmp eq i64* %14, inttoptr (i64 -1 to i64*), !insn.addr !46
  %17 = icmp eq i1 %16, false, !insn.addr !47
  br i1 %17, label %dec_label_pc_1407, label %dec_label_pc_13df, !insn.addr !47

dec_label_pc_13df:                                ; preds = %dec_label_pc_1320
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_200d, i64 0, i64 0)), !insn.addr !48
  %18 = call i32 @close(i32 %5), !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_1420, !insn.addr !50

dec_label_pc_1407:                                ; preds = %dec_label_pc_1320
  %19 = call i32 @close(i32 %5), !insn.addr !51
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1420, !insn.addr !52

dec_label_pc_1420:                                ; preds = %dec_label_pc_1407, %dec_label_pc_13df, %dec_label_pc_1307
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %21 = icmp eq i64 %2, %20, !insn.addr !53
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !54
  br i1 %21, label %dec_label_pc_1434, label %dec_label_pc_142f, !insn.addr !54

dec_label_pc_142f:                                ; preds = %dec_label_pc_1420
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !55
  br label %dec_label_pc_1434, !insn.addr !55

dec_label_pc_1434:                                ; preds = %dec_label_pc_142f, %dec_label_pc_1420
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !56

; uselistorder directives
  uselistorder i32 %5, { 1, 0, 2, 3, 4 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
}

define i64 @save_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1436:
  %storemerge.reg2mem = alloca i64, !insn.addr !57
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !58
  %1 = call i32 (i8*, i32, ...) @open(i8* %0, i32 65), !insn.addr !58
  %2 = icmp eq i32 %1, -1, !insn.addr !59
  %3 = icmp eq i1 %2, false, !insn.addr !60
  br i1 %3, label %dec_label_pc_147f, label %dec_label_pc_146e, !insn.addr !60

dec_label_pc_146e:                                ; preds = %dec_label_pc_1436
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_14c0, !insn.addr !62

dec_label_pc_147f:                                ; preds = %dec_label_pc_1436
  %4 = call i32 @write(i32 %1, i64* inttoptr (i64 65 to i64*), i32 1228800), !insn.addr !63
  %5 = call i32 @munmap(i64* inttoptr (i64 65 to i64*), i32 1228800), !insn.addr !64
  %6 = call i32 @close(i32 %1), !insn.addr !65
  %7 = sext i32 %6 to i64, !insn.addr !65
  store i64 %7, i64* %storemerge.reg2mem, !insn.addr !65
  br label %dec_label_pc_14c0, !insn.addr !65

dec_label_pc_14c0:                                ; preds = %dec_label_pc_147f, %dec_label_pc_146e
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !66

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i64* inttoptr (i64 65 to i64*), { 1, 0 }
  uselistorder i32 (i8*, i32, ...)* @open, { 1, 0, 2 }
}

define i64 @edit_image(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_14c2:
  %rax.0.reg2mem = alloca i64, !insn.addr !67
  %storemerge5.reg2mem = alloca i32, !insn.addr !67
  %indvars.iv.reg2mem = alloca i64, !insn.addr !67
  %0 = icmp slt i32 %arg2, 0, !insn.addr !68
  %1 = icmp slt i32 %arg3, 0, !insn.addr !69
  %or.cond = or i1 %0, %1
  br i1 %or.cond, label %dec_label_pc_1503, label %dec_label_pc_14eb, !insn.addr !70

dec_label_pc_14eb:                                ; preds = %dec_label_pc_14c2
  %2 = add i64 %arg1, 8, !insn.addr !71
  %3 = inttoptr i64 %2 to i32*, !insn.addr !71
  %4 = load i32, i32* %3, align 4, !insn.addr !71
  %5 = zext i32 %4 to i64, !insn.addr !71
  %6 = sext i32 %arg2 to i64, !insn.addr !72
  %7 = icmp slt i64 %6, %5, !insn.addr !72
  br i1 %7, label %dec_label_pc_14f7, label %dec_label_pc_1503, !insn.addr !72

dec_label_pc_14f7:                                ; preds = %dec_label_pc_14eb
  %8 = add i64 %arg1, 12, !insn.addr !73
  %9 = inttoptr i64 %8 to i32*, !insn.addr !73
  %10 = load i32, i32* %9, align 4, !insn.addr !73
  %11 = zext i32 %10 to i64, !insn.addr !73
  %12 = sext i32 %arg3 to i64, !insn.addr !74
  %13 = icmp slt i64 %12, %11, !insn.addr !74
  br i1 %13, label %dec_label_pc_1517, label %dec_label_pc_1503, !insn.addr !74

dec_label_pc_1503:                                ; preds = %dec_label_pc_14eb, %dec_label_pc_14f7, %dec_label_pc_14c2
  %14 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2012, i64 0, i64 0)), !insn.addr !75
  %15 = sext i32 %14 to i64, !insn.addr !75
  store i64 %15, i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_15f7, !insn.addr !76

dec_label_pc_1517:                                ; preds = %dec_label_pc_14f7
  %16 = sub i32 %4, %arg4, !insn.addr !77
  %17 = trunc i64 %arg5 to i32, !insn.addr !78
  %18 = sub i32 %10, %17, !insn.addr !78
  %19 = mul i32 %16, 4, !insn.addr !79
  %20 = mul i32 %18, %19, !insn.addr !80
  %21 = call i64* @malloc(i32 %20), !insn.addr !81
  %22 = icmp eq i64* %21, null, !insn.addr !82
  %23 = icmp eq i1 %22, false, !insn.addr !83
  br i1 %23, label %dec_label_pc_15d0.preheader, label %dec_label_pc_1550, !insn.addr !83

dec_label_pc_15d0.preheader:                      ; preds = %dec_label_pc_1517
  %24 = ptrtoint i64* %21 to i64, !insn.addr !81
  %25 = icmp sgt i32 %16, 0, !insn.addr !84
  br i1 %25, label %dec_label_pc_15c4.preheader.lr.ph, label %dec_label_pc_15d8, !insn.addr !84

dec_label_pc_15c4.preheader.lr.ph:                ; preds = %dec_label_pc_15d0.preheader
  %26 = sext i32 %20 to i64, !insn.addr !85
  %27 = icmp sgt i32 %18, 0, !insn.addr !86
  %wide.trip.count = zext i32 %18 to i64
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_15c4.preheader

dec_label_pc_1550:                                ; preds = %dec_label_pc_1517
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2026, i64 0, i64 0)), !insn.addr !87
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !88
  br label %dec_label_pc_15f7, !insn.addr !88

dec_label_pc_1576:                                ; preds = %dec_label_pc_1576, %dec_label_pc_1576.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %28 = load i32, i32* %3, align 4, !insn.addr !89
  %29 = mul i32 %28, %storemerge5.reload, !insn.addr !90
  %30 = trunc i64 %indvars.iv.reload to i32
  %31 = add i32 %29, %30, !insn.addr !91
  %32 = mul i32 %31, 4, !insn.addr !92
  %33 = sext i32 %32 to i64, !insn.addr !93
  %34 = add nsw i64 %33, %26, !insn.addr !94
  %35 = inttoptr i64 %34 to i8*, !insn.addr !95
  %36 = load i8, i8* %35, align 4, !insn.addr !95
  %37 = add i32 %43, %30, !insn.addr !96
  %38 = mul i32 %37, 4, !insn.addr !97
  %39 = sext i32 %38 to i64, !insn.addr !98
  %40 = add i64 %39, %24, !insn.addr !99
  %41 = inttoptr i64 %40 to i8*, !insn.addr !100
  store i8 %36, i8* %41, align 1, !insn.addr !100
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !86
  br i1 %exitcond, label %dec_label_pc_15cc, label %dec_label_pc_1576, !insn.addr !86

dec_label_pc_15cc:                                ; preds = %dec_label_pc_1576, %dec_label_pc_15c4.preheader
  %42 = add nuw nsw i32 %storemerge5.reload, 1, !insn.addr !101
  %exitcond7 = icmp eq i32 %42, %16
  store i32 %42, i32* %storemerge5.reg2mem, !insn.addr !84
  br i1 %exitcond7, label %dec_label_pc_15d8, label %dec_label_pc_15c4.preheader, !insn.addr !84

dec_label_pc_15c4.preheader:                      ; preds = %dec_label_pc_15cc, %dec_label_pc_15c4.preheader.lr.ph
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  br i1 %27, label %dec_label_pc_1576.lr.ph, label %dec_label_pc_15cc, !insn.addr !86

dec_label_pc_1576.lr.ph:                          ; preds = %dec_label_pc_15c4.preheader
  %43 = mul i32 %storemerge5.reload, %18, !insn.addr !102
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1576

dec_label_pc_15d8:                                ; preds = %dec_label_pc_15cc, %dec_label_pc_15d0.preheader
  %44 = inttoptr i64 %arg1 to i64*, !insn.addr !103
  store i64 %24, i64* %44, align 8, !insn.addr !103
  store i32 %16, i32* %3, align 4, !insn.addr !104
  store i32 %18, i32* %9, align 4, !insn.addr !105
  store i64 %arg1, i64* %rax.0.reg2mem, !insn.addr !105
  br label %dec_label_pc_15f7, !insn.addr !105

dec_label_pc_15f7:                                ; preds = %dec_label_pc_15d8, %dec_label_pc_1550, %dec_label_pc_1503
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !106

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 1, 2, 0 }
  uselistorder i64 %24, { 1, 0 }
  uselistorder i64* %21, { 1, 0 }
  uselistorder i32 %18, { 4, 0, 2, 3, 1 }
  uselistorder i32 %16, { 3, 1, 2, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 3, 4, 7, 5, 1, 6 }
  uselistorder i32 %arg3, { 1, 0 }
  uselistorder i64 %arg1, { 0, 1, 3, 2 }
  uselistorder label %dec_label_pc_15cc, { 1, 0 }
  uselistorder label %dec_label_pc_1576, { 1, 0 }
  uselistorder label %dec_label_pc_1503, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15f9:
  %rax.0.reg2mem = alloca i64, !insn.addr !107
  %0 = trunc i64 %argc to i32, !insn.addr !108
  %1 = icmp eq i32 %0, 3, !insn.addr !109
  br i1 %1, label %dec_label_pc_163a, label %dec_label_pc_1612, !insn.addr !110

dec_label_pc_1612:                                ; preds = %dec_label_pc_15f9
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([49 x i8], [49 x i8]* @global_var_2030, i64 0, i64 0), i8** %argv), !insn.addr !111
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !112
  br label %dec_label_pc_1703, !insn.addr !112

dec_label_pc_163a:                                ; preds = %dec_label_pc_15f9
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 8, !insn.addr !113
  %5 = inttoptr i64 %4 to i64*, !insn.addr !114
  %6 = load i64, i64* %5, align 8, !insn.addr !114
  %7 = call i64 @load_image(i64 %6), !insn.addr !115
  %8 = icmp eq i64 %7, 0, !insn.addr !116
  %9 = icmp eq i1 %8, false, !insn.addr !117
  br i1 %9, label %dec_label_pc_1671, label %dec_label_pc_1658, !insn.addr !117

dec_label_pc_1658:                                ; preds = %dec_label_pc_163a
  call void @perror(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2061, i64 0, i64 0)), !insn.addr !118
  store i64 2, i64* %rax.0.reg2mem, !insn.addr !119
  br label %dec_label_pc_1703, !insn.addr !119

dec_label_pc_1671:                                ; preds = %dec_label_pc_163a
  %10 = add i64 %3, 16, !insn.addr !120
  %11 = inttoptr i64 %10 to i64*, !insn.addr !121
  %12 = load i64, i64* %11, align 8, !insn.addr !121
  %13 = inttoptr i64 %12 to i8*, !insn.addr !122
  %14 = call i32 @atoi(i8* %13), !insn.addr !122
  %15 = add i64 %3, 24, !insn.addr !123
  %16 = inttoptr i64 %15 to i64*, !insn.addr !124
  %17 = load i64, i64* %16, align 8, !insn.addr !124
  %18 = inttoptr i64 %17 to i8*, !insn.addr !125
  %19 = call i32 @atoi(i8* %18), !insn.addr !125
  %20 = add i64 %3, 32, !insn.addr !126
  %21 = inttoptr i64 %20 to i64*, !insn.addr !127
  %22 = load i64, i64* %21, align 8, !insn.addr !127
  %23 = inttoptr i64 %22 to i8*, !insn.addr !128
  %24 = call i32 @atoi(i8* %23), !insn.addr !128
  %25 = add i64 %3, 40, !insn.addr !129
  %26 = inttoptr i64 %25 to i64*, !insn.addr !130
  %27 = load i64, i64* %26, align 8, !insn.addr !130
  %28 = inttoptr i64 %27 to i8*, !insn.addr !131
  %29 = call i32 @atoi(i8* %28), !insn.addr !131
  %30 = zext i32 %29 to i64, !insn.addr !132
  %31 = call i64 @edit_image(i64 %7, i32 %14, i32 %19, i32 %24, i64 %30), !insn.addr !133
  %32 = load i64, i64* %5, align 8, !insn.addr !134
  %33 = call i64 @save_image(i64 %32, i64 %7), !insn.addr !135
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !136
  br label %dec_label_pc_1703, !insn.addr !136

dec_label_pc_1703:                                ; preds = %dec_label_pc_1671, %dec_label_pc_1658, %dec_label_pc_1612
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !137

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64 40, { 2, 0, 1 }
  uselistorder i32 (i8*)* @atoi, { 0, 3, 2, 1, 4 }
  uselistorder void (i8*)* @perror, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 0, { 0, 6, 7, 19, 8, 9, 1, 10, 11, 12, 13, 3, 14, 15, 2, 16, 17, 20, 5, 4, 21, 18 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1708:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !138

; uselistorder directives
  uselistorder i32 1, { 1, 3, 14, 6, 5, 4, 7, 11, 12, 9, 8, 2, 0, 13, 10 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @write(i32, i64*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @mmap(i64*, i32, i32, i32, i32, i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @munmap(i64*, i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @fstat(i32, %stat*) local_unnamed_addr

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
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 4799}
!36 = !{i64 4819}
!37 = !{i64 4851}
!38 = !{i64 4862}
!39 = !{i64 4869}
!40 = !{i64 4881}
!41 = !{i64 4891}
!42 = !{i64 4919}
!43 = !{i64 5016}
!44 = !{i64 5056}
!45 = !{i64 5068}
!46 = !{i64 5081}
!47 = !{i64 5085}
!48 = !{i64 5097}
!49 = !{i64 5115}
!50 = !{i64 5125}
!51 = !{i64 5140}
!52 = !{i64 5145}
!53 = !{i64 5156}
!54 = !{i64 5165}
!55 = !{i64 5167}
!56 = !{i64 5173}
!57 = !{i64 5174}
!58 = !{i64 5216}
!59 = !{i64 5224}
!60 = !{i64 5228}
!61 = !{i64 5240}
!62 = !{i64 5245}
!63 = !{i64 5272}
!64 = !{i64 5292}
!65 = !{i64 5307}
!66 = !{i64 5313}
!67 = !{i64 5314}
!68 = !{i64 5343}
!69 = !{i64 5349}
!70 = !{i64 5347}
!71 = !{i64 5359}
!72 = !{i64 5365}
!73 = !{i64 5371}
!74 = !{i64 5377}
!75 = !{i64 5389}
!76 = !{i64 5394}
!77 = !{i64 5406}
!78 = !{i64 5419}
!79 = !{i64 5428}
!80 = !{i64 5432}
!81 = !{i64 5440}
!82 = !{i64 5449}
!83 = !{i64 5454}
!84 = !{i64 5590}
!85 = !{i64 5435}
!86 = !{i64 5578}
!87 = !{i64 5466}
!88 = !{i64 5471}
!89 = !{i64 5505}
!90 = !{i64 5508}
!91 = !{i64 5517}
!92 = !{i64 5519}
!93 = !{i64 5522}
!94 = !{i64 5524}
!95 = !{i64 5527}
!96 = !{i64 5548}
!97 = !{i64 5550}
!98 = !{i64 5553}
!99 = !{i64 5560}
!100 = !{i64 5566}
!101 = !{i64 5580}
!102 = !{i64 5539}
!103 = !{i64 5600}
!104 = !{i64 5610}
!105 = !{i64 5620}
!106 = !{i64 5624}
!107 = !{i64 5625}
!108 = !{i64 5637}
!109 = !{i64 5644}
!110 = !{i64 5648}
!111 = !{i64 5675}
!112 = !{i64 5685}
!113 = !{i64 5694}
!114 = !{i64 5698}
!115 = !{i64 5704}
!116 = !{i64 5713}
!117 = !{i64 5718}
!118 = !{i64 5730}
!119 = !{i64 5740}
!120 = !{i64 5749}
!121 = !{i64 5753}
!122 = !{i64 5759}
!123 = !{i64 5771}
!124 = !{i64 5775}
!125 = !{i64 5781}
!126 = !{i64 5793}
!127 = !{i64 5797}
!128 = !{i64 5803}
!129 = !{i64 5815}
!130 = !{i64 5819}
!131 = !{i64 5825}
!132 = !{i64 5849}
!133 = !{i64 5855}
!134 = !{i64 5868}
!135 = !{i64 5881}
!136 = !{i64 5886}
!137 = !{i64 5892}
!138 = !{i64 5908}
