source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [4 x i8] c"%d \00"
@global_var_200e = constant [25 x i8] c"Error opening file '%s'\0A\00"
@global_var_2027 = constant [6 x i8] c"%d %d\00"
@global_var_202d = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [42 x i8] c"Enter the width and height of the image: \00"
@global_var_2060 = constant [35 x i8] c"Enter the name of the image file: \00"
@global_var_2083 = constant [3 x i8] c"%s\00"
@global_var_2086 = constant [17 x i8] c"\0AOriginal Image:\00"
@global_var_2097 = constant [16 x i8] c"\0AFlipped Image:\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_200c = constant [2 x i8] c"r\00"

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

define void @function_1100(i64* %d) local_unnamed_addr {
dec_label_pc_1100:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1110(i64* %ptr) local_unnamed_addr {
dec_label_pc_1110:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1120(i32 %c) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @puts(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1150(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1160() local_unnamed_addr {
dec_label_pc_1160:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1170(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_1180(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i64* @function_1190(i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_11a0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define %_IO_FILE* @function_11b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define i32 @function_11c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define void @function_11d0(i32 %status) local_unnamed_addr {
dec_label_pc_11d0:
  call void @exit(i32 %status), !insn.addr !19
  ret void, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 5494, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  %3 = icmp eq i8 %2, 0, !insn.addr !24
  %4 = icmp eq i1 %3, false, !insn.addr !25
  br i1 %4, label %dec_label_pc_12b8, label %dec_label_pc_128d, !insn.addr !25

dec_label_pc_128d:                                ; preds = %dec_label_pc_1280
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !26
  br i1 %6, label %dec_label_pc_12a7, label %dec_label_pc_129b, !insn.addr !27

dec_label_pc_129b:                                ; preds = %dec_label_pc_128d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !28
  %8 = inttoptr i64 %7 to i64*, !insn.addr !29
  call void @__cxa_finalize(i64* %8), !insn.addr !29
  br label %dec_label_pc_12a7, !insn.addr !29

dec_label_pc_12a7:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !30
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @flipImage(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12c9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !35
  %storemerge10.reg2mem = alloca i32, !insn.addr !35
  %indvars.iv.reg2mem = alloca i64, !insn.addr !35
  %0 = trunc i64 %arg3 to i32, !insn.addr !36
  %1 = icmp sgt i32 %0, 0, !insn.addr !37
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !37
  br i1 %1, label %dec_label_pc_138e.preheader.lr.ph, label %dec_label_pc_13aa, !insn.addr !37

dec_label_pc_138e.preheader.lr.ph:                ; preds = %dec_label_pc_12c9
  %2 = trunc i64 %arg2 to i32, !insn.addr !38
  %3 = icmp sgt i32 %2, 0, !insn.addr !39
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_138e.preheader

dec_label_pc_12f3:                                ; preds = %dec_label_pc_12f3, %dec_label_pc_12f3.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = trunc i64 %indvars.iv.reload to i32
  %5 = add i32 %18, %4, !insn.addr !40
  %6 = sext i32 %5 to i64, !insn.addr !41
  %7 = mul i64 %6, 4, !insn.addr !42
  %8 = add i64 %7, %arg1, !insn.addr !43
  %9 = inttoptr i64 %8 to i32*, !insn.addr !44
  %10 = load i32, i32* %9, align 4, !insn.addr !44
  %11 = add i32 %22, %4, !insn.addr !45
  %12 = sext i32 %11 to i64, !insn.addr !46
  %13 = mul i64 %12, 4, !insn.addr !47
  %14 = add i64 %13, %arg1, !insn.addr !48
  %15 = inttoptr i64 %14 to i32*, !insn.addr !49
  %16 = load i32, i32* %15, align 4, !insn.addr !49
  store i32 %16, i32* %9, align 4, !insn.addr !50
  store i32 %10, i32* %15, align 4, !insn.addr !51
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !39
  br i1 %exitcond, label %dec_label_pc_139a, label %dec_label_pc_12f3, !insn.addr !39

dec_label_pc_139a:                                ; preds = %dec_label_pc_12f3, %dec_label_pc_138e.preheader
  %17 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !52
  %exitcond12 = icmp eq i32 %17, %0
  store i32 %17, i32* %storemerge10.reg2mem, !insn.addr !37
  br i1 %exitcond12, label %dec_label_pc_139e.dec_label_pc_13aa_crit_edge, label %dec_label_pc_138e.preheader, !insn.addr !37

dec_label_pc_138e.preheader:                      ; preds = %dec_label_pc_139a, %dec_label_pc_138e.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %3, label %dec_label_pc_12f3.lr.ph, label %dec_label_pc_139a, !insn.addr !39

dec_label_pc_12f3.lr.ph:                          ; preds = %dec_label_pc_138e.preheader
  %18 = mul i32 %storemerge10.reload, %2, !insn.addr !53
  %19 = sub i32 0, %storemerge10.reload
  %20 = sub i32 %19, 1
  %21 = add i32 %20, %0, !insn.addr !54
  %22 = mul i32 %21, %2, !insn.addr !55
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12f3

dec_label_pc_139e.dec_label_pc_13aa_crit_edge:    ; preds = %dec_label_pc_139a
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_13aa

dec_label_pc_13aa:                                ; preds = %dec_label_pc_139e.dec_label_pc_13aa_crit_edge, %dec_label_pc_12c9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !56

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_139a, { 1, 0 }
  uselistorder label %dec_label_pc_12f3, { 1, 0 }
}

define i64 @displayImage(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_13ae:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !57
  %storemerge6.reg2mem = alloca i32, !insn.addr !57
  %indvars.iv.reg2mem = alloca i64, !insn.addr !57
  %0 = trunc i64 %arg3 to i32, !insn.addr !58
  %1 = icmp sgt i32 %0, 0, !insn.addr !59
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !59
  br i1 %1, label %dec_label_pc_1411.preheader.lr.ph, label %dec_label_pc_142f, !insn.addr !59

dec_label_pc_1411.preheader.lr.ph:                ; preds = %dec_label_pc_13ae
  %2 = trunc i64 %arg2 to i32, !insn.addr !60
  %3 = icmp sgt i32 %2, 0, !insn.addr !61
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge6.reg2mem
  br label %dec_label_pc_1411.preheader

dec_label_pc_13d6:                                ; preds = %dec_label_pc_13d6, %dec_label_pc_13d6.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = trunc i64 %indvars.iv.reload to i32
  %5 = add i32 %15, %4, !insn.addr !62
  %6 = sext i32 %5 to i64, !insn.addr !63
  %7 = mul i64 %6, 4, !insn.addr !64
  %8 = add i64 %7, %arg1, !insn.addr !65
  %9 = inttoptr i64 %8 to i32*, !insn.addr !66
  %10 = load i32, i32* %9, align 4, !insn.addr !66
  %11 = zext i32 %10 to i64, !insn.addr !67
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2008, i64 0, i64 0), i64 %11), !insn.addr !68
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !61
  br i1 %exitcond, label %dec_label_pc_1419, label %dec_label_pc_13d6, !insn.addr !61

dec_label_pc_1419:                                ; preds = %dec_label_pc_13d6, %dec_label_pc_1411.preheader
  %13 = call i32 @putchar(i32 10), !insn.addr !69
  %14 = add nuw nsw i32 %storemerge6.reload, 1, !insn.addr !70
  %exitcond8 = icmp eq i32 %14, %0
  store i32 %14, i32* %storemerge6.reg2mem, !insn.addr !59
  br i1 %exitcond8, label %dec_label_pc_1427.dec_label_pc_142f_crit_edge, label %dec_label_pc_1411.preheader, !insn.addr !59

dec_label_pc_1411.preheader:                      ; preds = %dec_label_pc_1419, %dec_label_pc_1411.preheader.lr.ph
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  br i1 %3, label %dec_label_pc_13d6.lr.ph, label %dec_label_pc_1419, !insn.addr !61

dec_label_pc_13d6.lr.ph:                          ; preds = %dec_label_pc_1411.preheader
  %15 = mul i32 %storemerge6.reload, %2, !insn.addr !71
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13d6

dec_label_pc_1427.dec_label_pc_142f_crit_edge:    ; preds = %dec_label_pc_1419
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_142f

dec_label_pc_142f:                                ; preds = %dec_label_pc_1427.dec_label_pc_142f_crit_edge, %dec_label_pc_13ae
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !72

; uselistorder directives
  uselistorder i32 %storemerge6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1419, { 1, 0 }
  uselistorder label %dec_label_pc_13d6, { 1, 0 }
}

define i64 @readImage(i64* %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1433:
  %rax.0.reg2mem = alloca i64, !insn.addr !73
  %storemerge8.reg2mem = alloca i32, !insn.addr !73
  %.reg2mem17 = alloca i64, !insn.addr !73
  %.reg2mem15 = alloca i64, !insn.addr !73
  %.reg2mem13 = alloca i64, !insn.addr !73
  %.reg2mem11 = alloca i64, !insn.addr !73
  %storemerge67.reg2mem = alloca i32, !insn.addr !73
  %.reg2mem = alloca i64, !insn.addr !73
  %stack_var_-104 = alloca i64, align 8
  %stack_var_-144 = alloca i64, align 8
  %stack_var_-140 = alloca i64, align 8
  %sext = mul i64 %arg3, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !74
  store i64 %0, i64* %stack_var_-140, align 8, !insn.addr !74
  %sext4 = mul i64 %arg4, 4294967296
  %1 = ashr exact i64 %sext4, 32, !insn.addr !75
  store i64 %1, i64* %stack_var_-144, align 8, !insn.addr !75
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %3 = bitcast i64* %arg1 to i8*, !insn.addr !77
  %4 = call %_IO_FILE* @fopen(i8* %3, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200c, i64 0, i64 0)), !insn.addr !77
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !78
  %6 = icmp eq i1 %5, false, !insn.addr !79
  br i1 %6, label %dec_label_pc_14ab, label %dec_label_pc_1486, !insn.addr !79

dec_label_pc_1486:                                ; preds = %dec_label_pc_1433
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_200e, i64 0, i64 0), i64* %arg1), !insn.addr !80
  call void @exit(i32 1), !insn.addr !81
  unreachable, !insn.addr !81

dec_label_pc_14ab:                                ; preds = %dec_label_pc_1433
  %8 = bitcast i64* %stack_var_-104 to i8*, !insn.addr !82
  %9 = call i8* @fgets(i8* nonnull %8, i32 80, %_IO_FILE* %4), !insn.addr !82
  %10 = call i32 (i8*, i8*, ...) @sscanf(i8* nonnull %8, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2027, i64 0, i64 0), i64* nonnull %stack_var_-140, i64* nonnull %stack_var_-144), !insn.addr !83
  %11 = load i64, i64* %stack_var_-144, align 8, !insn.addr !84
  %12 = and i64 %11, 4294967295, !insn.addr !84
  %13 = icmp eq i64 %12, 0, !insn.addr !85
  br i1 %13, label %dec_label_pc_1553, label %dec_label_pc_1539.preheader.lr.ph, !insn.addr !85

dec_label_pc_1539.preheader.lr.ph:                ; preds = %dec_label_pc_14ab
  %.pre = load i64, i64* %stack_var_-140, align 8
  store i64 %11, i64* %.reg2mem15
  store i64 %.pre, i64* %.reg2mem17
  store i32 0, i32* %storemerge8.reg2mem
  br label %dec_label_pc_1539.preheader

dec_label_pc_14f8:                                ; preds = %dec_label_pc_1539.preheader, %dec_label_pc_14f8
  %storemerge67.reload = load i32, i32* %storemerge67.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %14 = trunc i64 %.reload to i32
  %15 = mul i32 %storemerge8.reload, %14, !insn.addr !86
  %16 = add i32 %15, %storemerge67.reload, !insn.addr !87
  %17 = sext i32 %16 to i64, !insn.addr !88
  %18 = mul i64 %17, 4, !insn.addr !89
  %19 = add i64 %18, %arg2, !insn.addr !90
  %20 = inttoptr i64 %19 to i64*, !insn.addr !91
  %21 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %4, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202d, i64 0, i64 0), i64* %20), !insn.addr !91
  %22 = add i32 %storemerge67.reload, 1, !insn.addr !92
  %23 = load i64, i64* %stack_var_-140, align 8, !insn.addr !93
  %24 = and i64 %23, 4294967295, !insn.addr !93
  %25 = sext i32 %22 to i64, !insn.addr !94
  %26 = icmp sgt i64 %24, %25, !insn.addr !94
  store i64 %23, i64* %.reg2mem, !insn.addr !94
  store i32 %22, i32* %storemerge67.reg2mem, !insn.addr !94
  br i1 %26, label %dec_label_pc_14f8, label %dec_label_pc_1539.dec_label_pc_1544_crit_edge, !insn.addr !94

dec_label_pc_1539.dec_label_pc_1544_crit_edge:    ; preds = %dec_label_pc_14f8
  %.pre10 = load i64, i64* %stack_var_-144, align 8
  store i64 %.pre10, i64* %.reg2mem11
  store i64 %23, i64* %.reg2mem13
  br label %dec_label_pc_1544

dec_label_pc_1544:                                ; preds = %dec_label_pc_1539.preheader, %dec_label_pc_1539.dec_label_pc_1544_crit_edge
  %.reload14 = load i64, i64* %.reg2mem13
  %.reload12 = load i64, i64* %.reg2mem11, !insn.addr !84
  %27 = add i32 %storemerge8.reload, 1, !insn.addr !95
  %28 = and i64 %.reload12, 4294967295, !insn.addr !84
  %29 = sext i32 %27 to i64, !insn.addr !85
  %30 = icmp sgt i64 %28, %29, !insn.addr !85
  store i64 %.reload12, i64* %.reg2mem15, !insn.addr !85
  store i64 %.reload14, i64* %.reg2mem17, !insn.addr !85
  store i32 %27, i32* %storemerge8.reg2mem, !insn.addr !85
  br i1 %30, label %dec_label_pc_1539.preheader, label %dec_label_pc_1553, !insn.addr !85

dec_label_pc_1539.preheader:                      ; preds = %dec_label_pc_1539.preheader.lr.ph, %dec_label_pc_1544
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload18 = load i64, i64* %.reg2mem17, !insn.addr !93
  %.reload16 = load i64, i64* %.reg2mem15
  %31 = and i64 %.reload18, 4294967295, !insn.addr !93
  %32 = icmp eq i64 %31, 0, !insn.addr !94
  store i64 %.reload18, i64* %.reg2mem, !insn.addr !94
  store i32 0, i32* %storemerge67.reg2mem, !insn.addr !94
  store i64 %.reload16, i64* %.reg2mem11, !insn.addr !94
  store i64 %.reload18, i64* %.reg2mem13, !insn.addr !94
  br i1 %32, label %dec_label_pc_1544, label %dec_label_pc_14f8, !insn.addr !94

dec_label_pc_1553:                                ; preds = %dec_label_pc_1544, %dec_label_pc_14ab
  %33 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !96
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !97
  %35 = icmp eq i64 %2, %34, !insn.addr !97
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !98
  br i1 %35, label %dec_label_pc_1574, label %dec_label_pc_156f, !insn.addr !98

dec_label_pc_156f:                                ; preds = %dec_label_pc_1553
  call void @__stack_chk_fail(), !insn.addr !99
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1574, !insn.addr !99

dec_label_pc_1574:                                ; preds = %dec_label_pc_156f, %dec_label_pc_1553
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !100

; uselistorder directives
  uselistorder i64 %.reload18, { 2, 1, 0 }
  uselistorder i32 %storemerge8.reload, { 1, 0 }
  uselistorder i64* %stack_var_-140, { 2, 0, 3, 1 }
  uselistorder i64* %stack_var_-144, { 0, 1, 3, 2 }
  uselistorder i64* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge67.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem11, { 2, 0, 1 }
  uselistorder i64* %.reg2mem13, { 2, 0, 1 }
  uselistorder i32 0, { 1, 0, 2, 5, 6, 4, 3, 7, 8 }
  uselistorder label %dec_label_pc_1539.preheader, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1576:
  %rax.0.reg2mem = alloca i64, !insn.addr !101
  %stack_var_-104 = alloca i64, align 8
  %stack_var_-116 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !102
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !103
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2027, i64 0, i64 0), i64* nonnull %stack_var_-120, i64* nonnull %stack_var_-116), !insn.addr !104
  %3 = load i64, i64* %stack_var_-120, align 8, !insn.addr !105
  %4 = load i64, i64* %stack_var_-116, align 8, !insn.addr !106
  %sext = mul i64 %4, 4294967296
  %5 = ashr exact i64 %sext, 32, !insn.addr !107
  %sext1 = mul i64 %3, 4294967296
  %6 = ashr exact i64 %sext1, 32, !insn.addr !107
  %7 = mul nsw i64 %5, %6, !insn.addr !107
  %.tr = trunc i64 %7 to i32
  %8 = mul i32 %.tr, 4, !insn.addr !108
  %9 = call i64* @malloc(i32 %8), !insn.addr !108
  %10 = ptrtoint i64* %9 to i64, !insn.addr !108
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !109
  %12 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2083, i64 0, i64 0), i64* nonnull %stack_var_-104), !insn.addr !110
  %13 = load i64, i64* %stack_var_-116, align 8, !insn.addr !111
  %14 = and i64 %13, 4294967295, !insn.addr !111
  %15 = load i64, i64* %stack_var_-120, align 8, !insn.addr !112
  %16 = and i64 %15, 4294967295, !insn.addr !112
  %17 = call i64 @readImage(i64* nonnull %stack_var_-104, i64 %10, i64 %16, i64 %14), !insn.addr !113
  %18 = load i64, i64* %stack_var_-116, align 8, !insn.addr !114
  %19 = and i64 %18, 4294967295, !insn.addr !114
  %20 = load i64, i64* %stack_var_-120, align 8, !insn.addr !115
  %21 = and i64 %20, 4294967295, !insn.addr !116
  %22 = call i64 @flipImage(i64 %10, i64 %21, i64 %19), !insn.addr !117
  %23 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2086, i64 0, i64 0)), !insn.addr !118
  %24 = load i64, i64* %stack_var_-116, align 8, !insn.addr !119
  %25 = and i64 %24, 4294967295, !insn.addr !119
  %26 = load i64, i64* %stack_var_-120, align 8, !insn.addr !120
  %27 = and i64 %26, 4294967295, !insn.addr !121
  %28 = call i64 @displayImage(i64 %10, i64 %27, i64 %25), !insn.addr !122
  %29 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2097, i64 0, i64 0)), !insn.addr !123
  %30 = load i64, i64* %stack_var_-116, align 8, !insn.addr !124
  %31 = and i64 %30, 4294967295, !insn.addr !124
  %32 = load i64, i64* %stack_var_-120, align 8, !insn.addr !125
  %33 = and i64 %32, 4294967295, !insn.addr !126
  %34 = call i64 @displayImage(i64 %10, i64 %33, i64 %31), !insn.addr !127
  call void @free(i64* %9), !insn.addr !128
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !129
  %36 = icmp eq i64 %0, %35, !insn.addr !129
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !130
  br i1 %36, label %dec_label_pc_16a3, label %dec_label_pc_169e, !insn.addr !130

dec_label_pc_169e:                                ; preds = %dec_label_pc_1576
  call void @__stack_chk_fail(), !insn.addr !131
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !131
  br label %dec_label_pc_16a3, !insn.addr !131

dec_label_pc_16a3:                                ; preds = %dec_label_pc_169e, %dec_label_pc_1576
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !132

; uselistorder directives
  uselistorder i64* %stack_var_-120, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64* %stack_var_-116, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64* %stack_var_-104, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 (i64, i64, i64)* @displayImage, { 1, 0 }
  uselistorder i64 4294967295, { 6, 7, 8, 9, 10, 11, 12, 13, 5, 15, 14, 4, 1, 0, 3, 2 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 1, 10, 24, 25, 11, 26, 27, 28, 29, 7, 8, 3, 30, 31, 2, 5, 4, 33, 9, 6, 34, 12, 13, 32 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !133

; uselistorder directives
  uselistorder i32 1, { 1, 24, 23, 22, 2, 28, 27, 19, 21, 20, 25, 10, 9, 8, 7, 6, 5, 4, 3, 29, 13, 12, 11, 18, 30, 16, 15, 14, 0, 26, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!6 = !{i64 4356}
!7 = !{i64 4372}
!8 = !{i64 4388}
!9 = !{i64 4404}
!10 = !{i64 4420}
!11 = !{i64 4436}
!12 = !{i64 4452}
!13 = !{i64 4468}
!14 = !{i64 4484}
!15 = !{i64 4500}
!16 = !{i64 4516}
!17 = !{i64 4532}
!18 = !{i64 4548}
!19 = !{i64 4564}
!20 = !{i64 4607}
!21 = !{i64 4613}
!22 = !{i64 4664}
!23 = !{i64 4728}
!24 = !{i64 4740}
!25 = !{i64 4747}
!26 = !{i64 4750}
!27 = !{i64 4761}
!28 = !{i64 4763}
!29 = !{i64 4770}
!30 = !{i64 4775}
!31 = !{i64 4780}
!32 = !{i64 4788}
!33 = !{i64 4792}
!34 = !{i64 4804}
!35 = !{i64 4809}
!36 = !{i64 5025}
!37 = !{i64 5028}
!38 = !{i64 5009}
!39 = !{i64 5012}
!40 = !{i64 4863}
!41 = !{i64 4865}
!42 = !{i64 4867}
!43 = !{i64 4879}
!44 = !{i64 4882}
!45 = !{i64 4905}
!46 = !{i64 4907}
!47 = !{i64 4909}
!48 = !{i64 4921}
!49 = !{i64 4956}
!50 = !{i64 4958}
!51 = !{i64 5000}
!52 = !{i64 5018}
!53 = !{i64 4854}
!54 = !{i64 4893}
!55 = !{i64 4896}
!56 = !{i64 5037}
!57 = !{i64 5038}
!58 = !{i64 5162}
!59 = !{i64 5165}
!60 = !{i64 5140}
!61 = !{i64 5143}
!62 = !{i64 5090}
!63 = !{i64 5092}
!64 = !{i64 5094}
!65 = !{i64 5106}
!66 = !{i64 5109}
!67 = !{i64 5111}
!68 = !{i64 5128}
!69 = !{i64 5150}
!70 = !{i64 5155}
!71 = !{i64 5081}
!72 = !{i64 5170}
!73 = !{i64 5171}
!74 = !{i64 5194}
!75 = !{i64 5200}
!76 = !{i64 5206}
!77 = !{i64 5238}
!78 = !{i64 5247}
!79 = !{i64 5252}
!80 = !{i64 5276}
!81 = !{i64 5286}
!82 = !{i64 5307}
!83 = !{i64 5345}
!84 = !{i64 5448}
!85 = !{i64 5457}
!86 = !{i64 5374}
!87 = !{i64 5383}
!88 = !{i64 5385}
!89 = !{i64 5387}
!90 = !{i64 5399}
!91 = !{i64 5424}
!92 = !{i64 5429}
!93 = !{i64 5433}
!94 = !{i64 5442}
!95 = !{i64 5444}
!96 = !{i64 5466}
!97 = !{i64 5476}
!98 = !{i64 5485}
!99 = !{i64 5487}
!100 = !{i64 5493}
!101 = !{i64 5494}
!102 = !{i64 5506}
!103 = !{i64 5536}
!104 = !{i64 5567}
!105 = !{i64 5572}
!106 = !{i64 5575}
!107 = !{i64 5578}
!108 = !{i64 5590}
!109 = !{i64 5614}
!110 = !{i64 5641}
!111 = !{i64 5646}
!112 = !{i64 5649}
!113 = !{i64 5663}
!114 = !{i64 5668}
!115 = !{i64 5671}
!116 = !{i64 5678}
!117 = !{i64 5683}
!118 = !{i64 5698}
!119 = !{i64 5703}
!120 = !{i64 5706}
!121 = !{i64 5713}
!122 = !{i64 5718}
!123 = !{i64 5733}
!124 = !{i64 5738}
!125 = !{i64 5741}
!126 = !{i64 5748}
!127 = !{i64 5753}
!128 = !{i64 5765}
!129 = !{i64 5779}
!130 = !{i64 5788}
!131 = !{i64 5790}
!132 = !{i64 5796}
!133 = !{i64 5812}
