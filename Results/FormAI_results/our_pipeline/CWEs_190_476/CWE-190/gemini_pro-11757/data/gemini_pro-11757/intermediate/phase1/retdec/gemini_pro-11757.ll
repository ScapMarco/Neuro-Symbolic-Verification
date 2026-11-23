source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [4 x i8] c"rb+\00"
@global_var_200c = constant [25 x i8] c"Error opening image file\00"
@global_var_2028 = constant [48 x i8] c"Error: Message is too long to fit in the image\0A\00"
@global_var_2058 = constant [3 x i8] c"rb\00"
@global_var_2060 = constant [36 x i8] c"Error allocating memory for message\00"
@global_var_2088 = constant [50 x i8] c"Usage: %s <input image> <output image> <message>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define void @function_1120(i64* %d) local_unnamed_addr {
dec_label_pc_1120:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1130(i64* %ptr) local_unnamed_addr {
dec_label_pc_1130:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1150(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1180() local_unnamed_addr {
dec_label_pc_1180:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1190(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fgetc(%_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11a0(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11b0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11c0(i32 %size) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_11d0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define %_IO_FILE* @function_11e0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define void @function_11f0(i8* %s) local_unnamed_addr {
dec_label_pc_11f0:
  call void @perror(i8* %s), !insn.addr !19
  ret void, !insn.addr !19
}

define void @function_1200(i32 %status) local_unnamed_addr {
dec_label_pc_1200:
  call void @exit(i32 %status), !insn.addr !20
  ret void, !insn.addr !20
}

define i32 @function_1210(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1220:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !22
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !22
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !22
  %3 = call i32 @__libc_start_main(i64 5827, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
  %4 = call i64 @__asm_hlt(), !insn.addr !23
  unreachable, !insn.addr !23
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 16400, !insn.addr !24
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1280:
  ret i64 0, !insn.addr !25
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !26
  %3 = icmp eq i8 %2, 0, !insn.addr !26
  %4 = icmp eq i1 %3, false, !insn.addr !27
  br i1 %4, label %dec_label_pc_12f8, label %dec_label_pc_12cd, !insn.addr !27

dec_label_pc_12cd:                                ; preds = %dec_label_pc_12c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !28
  %6 = icmp eq i64 %5, 0, !insn.addr !28
  br i1 %6, label %dec_label_pc_12e7, label %dec_label_pc_12db, !insn.addr !29

dec_label_pc_12db:                                ; preds = %dec_label_pc_12cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !30
  %8 = inttoptr i64 %7 to i64*, !insn.addr !31
  call void @__cxa_finalize(i64* %8), !insn.addr !31
  br label %dec_label_pc_12e7, !insn.addr !31

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !32
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64 @register_tm_clones(), !insn.addr !36
  ret i64 %0, !insn.addr !36
}

define i64 @embedMessage(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1309:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %storemerge10.reg2mem = alloca i32, !insn.addr !37
  %storemerge69.reg2mem = alloca i32, !insn.addr !37
  %indvars.iv.reg2mem = alloca i64, !insn.addr !37
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %4 = load i32, i32* %0
  %stack_var_-72 = alloca i64, align 8
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %6 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %7 = call %_IO_FILE* @fopen(i8* %6, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !39
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !40
  %9 = icmp eq i1 %8, false, !insn.addr !41
  br i1 %9, label %dec_label_pc_1366, label %dec_label_pc_134d, !insn.addr !41

dec_label_pc_134d:                                ; preds = %dec_label_pc_1309
  call void @perror(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_200c, i64 0, i64 0)), !insn.addr !42
  call void @exit(i32 1), !insn.addr !43
  unreachable, !insn.addr !43

dec_label_pc_1366:                                ; preds = %dec_label_pc_1309
  %10 = call i32 @fread(i64* nonnull %stack_var_-72, i32 54, i32 1, %_IO_FILE* %7), !insn.addr !44
  %11 = mul i32 %3, 256, !insn.addr !45
  %12 = and i32 %11, 65280, !insn.addr !45
  %13 = urem i32 %4, 256, !insn.addr !46
  %14 = or i32 %13, %12, !insn.addr !46
  %15 = mul i32 %1, 256, !insn.addr !47
  %16 = and i32 %15, 65280, !insn.addr !47
  %17 = urem i32 %2, 256, !insn.addr !48
  %18 = or i32 %17, %16, !insn.addr !48
  %19 = inttoptr i64 %arg2 to i8*, !insn.addr !49
  %20 = call i32 @strlen(i8* %19), !insn.addr !49
  %narrow = mul nuw nsw i32 %18, 3
  %21 = mul i32 %narrow, %14, !insn.addr !50
  %22 = zext i32 %21 to i64, !insn.addr !50
  %23 = sext i32 %20 to i64, !insn.addr !51
  %24 = icmp sgt i64 %23, %22, !insn.addr !51
  br i1 %24, label %dec_label_pc_13d2, label %dec_label_pc_14d6.preheader, !insn.addr !51

dec_label_pc_14d6.preheader:                      ; preds = %dec_label_pc_1366
  %25 = icmp eq i32 %18, 0, !insn.addr !52
  br i1 %25, label %dec_label_pc_14e2, label %dec_label_pc_14c6.preheader.lr.ph, !insn.addr !52

dec_label_pc_14c6.preheader.lr.ph:                ; preds = %dec_label_pc_14d6.preheader
  %26 = icmp eq i32 %14, 0, !insn.addr !53
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_14c6.preheader

dec_label_pc_13d2:                                ; preds = %dec_label_pc_1366
  %27 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !54
  %28 = call i32 @fwrite(i64* bitcast ([48 x i8]* @global_var_2028 to i64*), i32 1, i32 47, %_IO_FILE* %27), !insn.addr !55
  call void @exit(i32 1), !insn.addr !56
  unreachable, !insn.addr !56

dec_label_pc_1438:                                ; preds = %dec_label_pc_1438, %dec_label_pc_14b8.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %29 = call i32 @fgetc(%_IO_FILE* %7), !insn.addr !57
  %30 = and i32 %29, 254, !insn.addr !58
  %31 = trunc i64 %indvars.iv.reload to i32
  %32 = add i32 %45, %31, !insn.addr !59
  %33 = sext i32 %32 to i64, !insn.addr !60
  %34 = add i64 %33, %arg2, !insn.addr !61
  %35 = inttoptr i64 %34 to i8*, !insn.addr !62
  %36 = load i8, i8* %35, align 1, !insn.addr !62
  %37 = sext i8 %36 to i32, !insn.addr !63
  %38 = lshr i32 %37, %31
  %39 = urem i32 %38, 2, !insn.addr !64
  %40 = call i32 @fseek(%_IO_FILE* %7, i32 -1, i32 1), !insn.addr !65
  %41 = or i32 %39, %30, !insn.addr !66
  %42 = call i32 @fputc(i32 %41, %_IO_FILE* %7), !insn.addr !67
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !68
  br i1 %exitcond, label %dec_label_pc_14c2, label %dec_label_pc_1438, !insn.addr !68

dec_label_pc_14c2:                                ; preds = %dec_label_pc_1438
  %43 = add nuw nsw i32 %storemerge69.reload, 1, !insn.addr !69
  %exitcond12 = icmp eq i32 %43, %14
  store i32 %43, i32* %storemerge69.reg2mem, !insn.addr !53
  br i1 %exitcond12, label %dec_label_pc_14d2, label %dec_label_pc_14b8.preheader, !insn.addr !53

dec_label_pc_14b8.preheader:                      ; preds = %dec_label_pc_14c2, %dec_label_pc_14b8.preheader.lr.ph
  %storemerge69.reload = load i32, i32* %storemerge69.reg2mem
  %44 = add nuw i32 %storemerge69.reload, %47
  %45 = mul i32 %44, 3
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1438

dec_label_pc_14d2:                                ; preds = %dec_label_pc_14c2, %dec_label_pc_14c6.preheader
  %46 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !70
  %exitcond13 = icmp eq i32 %46, %18
  store i32 %46, i32* %storemerge10.reg2mem, !insn.addr !52
  br i1 %exitcond13, label %dec_label_pc_14e2, label %dec_label_pc_14c6.preheader, !insn.addr !52

dec_label_pc_14c6.preheader:                      ; preds = %dec_label_pc_14d2, %dec_label_pc_14c6.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %26, label %dec_label_pc_14d2, label %dec_label_pc_14b8.preheader.lr.ph, !insn.addr !53

dec_label_pc_14b8.preheader.lr.ph:                ; preds = %dec_label_pc_14c6.preheader
  %47 = mul nuw i32 %storemerge10.reload, %14
  store i32 0, i32* %storemerge69.reg2mem
  br label %dec_label_pc_14b8.preheader

dec_label_pc_14e2:                                ; preds = %dec_label_pc_14d2, %dec_label_pc_14d6.preheader
  %48 = call i32 @fclose(%_IO_FILE* %7), !insn.addr !71
  %49 = call i64 @__readfsqword(i64 40), !insn.addr !72
  %50 = icmp eq i64 %5, %49, !insn.addr !72
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !73
  br i1 %50, label %dec_label_pc_1503, label %dec_label_pc_14fe, !insn.addr !73

dec_label_pc_14fe:                                ; preds = %dec_label_pc_14e2
  call void @__stack_chk_fail(), !insn.addr !74
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_1503, !insn.addr !74

dec_label_pc_1503:                                ; preds = %dec_label_pc_14fe, %dec_label_pc_14e2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !75

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i32 %storemerge69.reload, { 1, 0 }
  uselistorder i32 %31, { 1, 0 }
  uselistorder i32 %14, { 1, 0, 2, 3 }
  uselistorder %_IO_FILE* %7, { 0, 2, 1, 3, 4, 5 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge69.reg2mem, { 2, 0, 1 }
  uselistorder i32* %0, { 3, 2, 1, 0 }
  uselistorder label %dec_label_pc_14d2, { 1, 0 }
  uselistorder label %dec_label_pc_14b8.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1438, { 1, 0 }
}

define i64 @extractMessage(i64 %arg1) local_unnamed_addr {
dec_label_pc_1505:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !76
  %storemerge10.reg2mem = alloca i32, !insn.addr !76
  %storemerge69.reg2mem = alloca i32, !insn.addr !76
  %indvars.iv.reg2mem = alloca i64, !insn.addr !76
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %4 = load i32, i32* %0
  %stack_var_-72 = alloca i64, align 8
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !77
  %6 = inttoptr i64 %arg1 to i8*, !insn.addr !78
  %7 = call %_IO_FILE* @fopen(i8* %6, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !78
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !79
  %9 = icmp eq i1 %8, false, !insn.addr !80
  br i1 %9, label %dec_label_pc_155e, label %dec_label_pc_1545, !insn.addr !80

dec_label_pc_1545:                                ; preds = %dec_label_pc_1505
  call void @perror(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_200c, i64 0, i64 0)), !insn.addr !81
  call void @exit(i32 1), !insn.addr !82
  unreachable, !insn.addr !82

dec_label_pc_155e:                                ; preds = %dec_label_pc_1505
  %10 = call i32 @fread(i64* nonnull %stack_var_-72, i32 54, i32 1, %_IO_FILE* %7), !insn.addr !83
  %11 = mul i32 %3, 256, !insn.addr !84
  %12 = and i32 %11, 65280, !insn.addr !84
  %13 = urem i32 %4, 256, !insn.addr !85
  %14 = or i32 %13, %12, !insn.addr !85
  %15 = mul i32 %1, 256, !insn.addr !86
  %16 = and i32 %15, 65280, !insn.addr !86
  %17 = urem i32 %2, 256, !insn.addr !87
  %18 = or i32 %17, %16, !insn.addr !87
  %narrow = mul nuw nsw i32 %18, 3
  %19 = mul i32 %narrow, %14, !insn.addr !88
  %20 = add i32 %19, 1, !insn.addr !89
  %21 = call i64* @malloc(i32 %20), !insn.addr !90
  %22 = icmp eq i64* %21, null, !insn.addr !91
  %23 = icmp eq i1 %22, false, !insn.addr !92
  br i1 %23, label %dec_label_pc_1679.preheader, label %dec_label_pc_15ce, !insn.addr !92

dec_label_pc_1679.preheader:                      ; preds = %dec_label_pc_155e
  %24 = ptrtoint i64* %21 to i64, !insn.addr !90
  %25 = icmp eq i32 %18, 0, !insn.addr !93
  br i1 %25, label %dec_label_pc_1681, label %dec_label_pc_166d.preheader.lr.ph, !insn.addr !93

dec_label_pc_166d.preheader.lr.ph:                ; preds = %dec_label_pc_1679.preheader
  %26 = icmp eq i32 %14, 0, !insn.addr !94
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_166d.preheader

dec_label_pc_15ce:                                ; preds = %dec_label_pc_155e
  call void @perror(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !95
  call void @exit(i32 1), !insn.addr !96
  unreachable, !insn.addr !96

dec_label_pc_1617:                                ; preds = %dec_label_pc_1617, %dec_label_pc_1663.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %27 = call i32 @fgetc(%_IO_FILE* %7), !insn.addr !97
  %28 = urem i32 %27, 2, !insn.addr !98
  %29 = trunc i64 %indvars.iv.reload to i32
  %30 = shl i32 %28, %29
  %31 = add i32 %38, %29, !insn.addr !99
  %32 = sext i32 %31 to i64, !insn.addr !100
  %33 = add i64 %32, %24, !insn.addr !101
  %34 = trunc i32 %30 to i8, !insn.addr !102
  %35 = inttoptr i64 %33 to i8*, !insn.addr !102
  store i8 %34, i8* %35, align 1, !insn.addr !102
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !103
  br i1 %exitcond, label %dec_label_pc_1669, label %dec_label_pc_1617, !insn.addr !103

dec_label_pc_1669:                                ; preds = %dec_label_pc_1617
  %36 = add nuw nsw i32 %storemerge69.reload, 1, !insn.addr !104
  %exitcond12 = icmp eq i32 %36, %14
  store i32 %36, i32* %storemerge69.reg2mem, !insn.addr !94
  br i1 %exitcond12, label %dec_label_pc_1675, label %dec_label_pc_1663.preheader, !insn.addr !94

dec_label_pc_1663.preheader:                      ; preds = %dec_label_pc_1669, %dec_label_pc_1663.preheader.lr.ph
  %storemerge69.reload = load i32, i32* %storemerge69.reg2mem
  %37 = add nuw i32 %storemerge69.reload, %40
  %38 = mul i32 %37, 3
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1617

dec_label_pc_1675:                                ; preds = %dec_label_pc_1669, %dec_label_pc_166d.preheader
  %39 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !105
  %exitcond13 = icmp eq i32 %39, %18
  store i32 %39, i32* %storemerge10.reg2mem, !insn.addr !93
  br i1 %exitcond13, label %dec_label_pc_1681, label %dec_label_pc_166d.preheader, !insn.addr !93

dec_label_pc_166d.preheader:                      ; preds = %dec_label_pc_1675, %dec_label_pc_166d.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %26, label %dec_label_pc_1675, label %dec_label_pc_1663.preheader.lr.ph, !insn.addr !94

dec_label_pc_1663.preheader.lr.ph:                ; preds = %dec_label_pc_166d.preheader
  %40 = mul nuw i32 %storemerge10.reload, %14
  store i32 0, i32* %storemerge69.reg2mem
  br label %dec_label_pc_1663.preheader

dec_label_pc_1681:                                ; preds = %dec_label_pc_1675, %dec_label_pc_1679.preheader
  %41 = sext i32 %19 to i64, !insn.addr !106
  %42 = add i64 %24, %41, !insn.addr !107
  %43 = inttoptr i64 %42 to i8*, !insn.addr !108
  store i8 0, i8* %43, align 1, !insn.addr !108
  %44 = call i32 @fclose(%_IO_FILE* %7), !insn.addr !109
  %45 = call i64 @__readfsqword(i64 40), !insn.addr !110
  %46 = icmp eq i64 %5, %45, !insn.addr !110
  store i64 %24, i64* %rax.0.reg2mem, !insn.addr !111
  br i1 %46, label %dec_label_pc_16c1, label %dec_label_pc_16bc, !insn.addr !111

dec_label_pc_16bc:                                ; preds = %dec_label_pc_1681
  call void @__stack_chk_fail(), !insn.addr !112
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !112
  br label %dec_label_pc_16c1, !insn.addr !112

dec_label_pc_16c1:                                ; preds = %dec_label_pc_16bc, %dec_label_pc_1681
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !113

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i32 %storemerge69.reload, { 1, 0 }
  uselistorder i64* %21, { 1, 0 }
  uselistorder i32 %14, { 1, 0, 2, 3 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge69.reg2mem, { 2, 0, 1 }
  uselistorder i32* %0, { 3, 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i32 (%_IO_FILE*)* @fgetc, { 1, 0, 2 }
  uselistorder i32 0, { 1, 0, 4, 5, 3, 2, 6, 7 }
  uselistorder i32 3, { 2, 0, 3, 1 }
  uselistorder i32 256, { 4, 0, 5, 1, 6, 2, 7, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 2, 1, 0, 3 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1675, { 1, 0 }
  uselistorder label %dec_label_pc_1663.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1617, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_16c3:
  %0 = trunc i64 %argc to i32, !insn.addr !114
  %1 = icmp eq i32 %0, 4, !insn.addr !115
  br i1 %1, label %dec_label_pc_170b, label %dec_label_pc_16dc, !insn.addr !116

dec_label_pc_16dc:                                ; preds = %dec_label_pc_16c3
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !117
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([50 x i8], [50 x i8]* @global_var_2088, i64 0, i64 0), i8** %argv), !insn.addr !118
  call void @exit(i32 1), !insn.addr !119
  unreachable, !insn.addr !119

dec_label_pc_170b:                                ; preds = %dec_label_pc_16c3
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 24, !insn.addr !120
  %6 = inttoptr i64 %5 to i64*, !insn.addr !121
  %7 = load i64, i64* %6, align 8, !insn.addr !121
  %8 = add i64 %4, 8, !insn.addr !122
  %9 = inttoptr i64 %8 to i64*, !insn.addr !123
  %10 = load i64, i64* %9, align 8, !insn.addr !123
  %11 = call i64 @embedMessage(i64 %10, i64 %7), !insn.addr !124
  %12 = add i64 %4, 16, !insn.addr !125
  %13 = inttoptr i64 %12 to i64*, !insn.addr !126
  %14 = load i64, i64* %13, align 8, !insn.addr !126
  %15 = call i64 @extractMessage(i64 %14), !insn.addr !127
  %16 = inttoptr i64 %15 to i8*, !insn.addr !128
  %17 = call i32 @puts(i8* %16), !insn.addr !128
  %18 = inttoptr i64 %15 to i64*, !insn.addr !129
  call void @free(i64* %18), !insn.addr !129
  ret i64 0, !insn.addr !130

; uselistorder directives
  uselistorder void (i32)* @exit, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 0, { 4, 6, 7, 0, 8, 9, 10, 11, 1, 2, 12, 13, 14, 15, 16, 5, 3, 17 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1764:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !131

; uselistorder directives
  uselistorder i32 1, { 1, 13, 26, 25, 14, 27, 15, 16, 22, 7, 6, 5, 4, 3, 29, 28, 17, 18, 19, 20, 21, 23, 11, 10, 9, 8, 2, 0, 24, 12 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @fgetc(%_IO_FILE*) local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4388}
!7 = !{i64 4404}
!8 = !{i64 4420}
!9 = !{i64 4436}
!10 = !{i64 4452}
!11 = !{i64 4468}
!12 = !{i64 4484}
!13 = !{i64 4500}
!14 = !{i64 4516}
!15 = !{i64 4532}
!16 = !{i64 4548}
!17 = !{i64 4564}
!18 = !{i64 4580}
!19 = !{i64 4596}
!20 = !{i64 4612}
!21 = !{i64 4628}
!22 = !{i64 4671}
!23 = !{i64 4677}
!24 = !{i64 4728}
!25 = !{i64 4792}
!26 = !{i64 4804}
!27 = !{i64 4811}
!28 = !{i64 4814}
!29 = !{i64 4825}
!30 = !{i64 4827}
!31 = !{i64 4834}
!32 = !{i64 4839}
!33 = !{i64 4844}
!34 = !{i64 4852}
!35 = !{i64 4856}
!36 = !{i64 4868}
!37 = !{i64 4873}
!38 = !{i64 4893}
!39 = !{i64 4925}
!40 = !{i64 4934}
!41 = !{i64 4939}
!42 = !{i64 4951}
!43 = !{i64 4961}
!44 = !{i64 4990}
!45 = !{i64 5009}
!46 = !{i64 5012}
!47 = !{i64 5031}
!48 = !{i64 5034}
!49 = !{i64 5046}
!50 = !{i64 5067}
!51 = !{i64 5072}
!52 = !{i64 5340}
!53 = !{i64 5324}
!54 = !{i64 5074}
!55 = !{i64 5104}
!56 = !{i64 5114}
!57 = !{i64 5183}
!58 = !{i64 5195}
!59 = !{i64 5223}
!60 = !{i64 5225}
!61 = !{i64 5232}
!62 = !{i64 5235}
!63 = !{i64 5238}
!64 = !{i64 5250}
!65 = !{i64 5277}
!66 = !{i64 5293}
!67 = !{i64 5295}
!68 = !{i64 5308}
!69 = !{i64 5314}
!70 = !{i64 5330}
!71 = !{i64 5353}
!72 = !{i64 5363}
!73 = !{i64 5372}
!74 = !{i64 5374}
!75 = !{i64 5380}
!76 = !{i64 5381}
!77 = !{i64 5397}
!78 = !{i64 5429}
!79 = !{i64 5438}
!80 = !{i64 5443}
!81 = !{i64 5455}
!82 = !{i64 5465}
!83 = !{i64 5494}
!84 = !{i64 5513}
!85 = !{i64 5516}
!86 = !{i64 5535}
!87 = !{i64 5538}
!88 = !{i64 5556}
!89 = !{i64 5558}
!90 = !{i64 5566}
!91 = !{i64 5575}
!92 = !{i64 5580}
!93 = !{i64 5759}
!94 = !{i64 5747}
!95 = !{i64 5592}
!96 = !{i64 5602}
!97 = !{i64 5662}
!98 = !{i64 5674}
!99 = !{i64 5711}
!100 = !{i64 5713}
!101 = !{i64 5720}
!102 = !{i64 5725}
!103 = !{i64 5735}
!104 = !{i64 5737}
!105 = !{i64 5749}
!106 = !{i64 5776}
!107 = !{i64 5783}
!108 = !{i64 5786}
!109 = !{i64 5796}
!110 = !{i64 5809}
!111 = !{i64 5818}
!112 = !{i64 5820}
!113 = !{i64 5826}
!114 = !{i64 5839}
!115 = !{i64 5846}
!116 = !{i64 5850}
!117 = !{i64 5859}
!118 = !{i64 5884}
!119 = !{i64 5894}
!120 = !{i64 5903}
!121 = !{i64 5907}
!122 = !{i64 5914}
!123 = !{i64 5918}
!124 = !{i64 5927}
!125 = !{i64 5936}
!126 = !{i64 5940}
!127 = !{i64 5946}
!128 = !{i64 5962}
!129 = !{i64 5974}
!130 = !{i64 5985}
!131 = !{i64 6000}
