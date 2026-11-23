source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [23 x i8] c"Error opening file %s\0A\00"
@global_var_2028 = constant [40 x i8] c"Error allocating memory for image data\0A\00"
@global_var_2050 = constant [3 x i8] c"wb\00"
@global_var_2053 = constant [6 x i8] c"%02X \00"
@global_var_2059 = constant [10 x i8] c"image.bmp\00"
@global_var_2063 = constant [14 x i8] c"Hello, world!\00"
@global_var_2071 = constant [16 x i8] c"stego_image.bmp\00"
@global_var_2081 = constant [23 x i8] c"Extracted message: %s\0A\00"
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

define void @function_10e0(i64* %d) local_unnamed_addr {
dec_label_pc_10e0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10f0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10f0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1100(i32 %c) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1160(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i32 @function_1190(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5941, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 16400, !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !22
  %3 = icmp eq i8 %2, 0, !insn.addr !22
  %4 = icmp eq i1 %3, false, !insn.addr !23
  br i1 %4, label %dec_label_pc_1278, label %dec_label_pc_124d, !insn.addr !23

dec_label_pc_124d:                                ; preds = %dec_label_pc_1240
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !24
  %6 = icmp eq i64 %5, 0, !insn.addr !24
  br i1 %6, label %dec_label_pc_1267, label %dec_label_pc_125b, !insn.addr !25

dec_label_pc_125b:                                ; preds = %dec_label_pc_124d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !26
  %8 = inttoptr i64 %7 to i64*, !insn.addr !27
  call void @__cxa_finalize(i64* %8), !insn.addr !27
  br label %dec_label_pc_1267, !insn.addr !27

dec_label_pc_1267:                                ; preds = %dec_label_pc_125b, %dec_label_pc_124d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !28
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @read_image(i64 %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1289:
  %0 = alloca i64
  %rax.1.reg2mem = alloca i64, !insn.addr !33
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-72 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !35
  %5 = call %_IO_FILE* @fopen(i8* %4, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !35
  %6 = icmp eq %_IO_FILE* %5, null, !insn.addr !36
  %7 = icmp eq i1 %6, false, !insn.addr !37
  br i1 %7, label %dec_label_pc_12fd, label %dec_label_pc_12d1, !insn.addr !37

dec_label_pc_12d1:                                ; preds = %dec_label_pc_1289
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !38
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %8, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_200b, i64 0, i64 0), i8* %4), !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_13d7, !insn.addr !40

dec_label_pc_12fd:                                ; preds = %dec_label_pc_1289
  %10 = trunc i64 %2 to i32
  %11 = trunc i64 %1 to i32
  %12 = call i32 @fread(i64* nonnull %stack_var_-72, i32 1, i32 54, %_IO_FILE* %5), !insn.addr !41
  %13 = bitcast i64* %arg2 to i32*, !insn.addr !42
  %14 = bitcast i64* %arg3 to i32*, !insn.addr !43
  %15 = mul i32 %11, 3
  %16 = mul i32 %15, %10
  %17 = call i64* @malloc(i32 %16), !insn.addr !44
  %18 = icmp eq i64* %17, null, !insn.addr !45
  %19 = icmp eq i1 %18, false, !insn.addr !46
  br i1 %19, label %dec_label_pc_139a, label %dec_label_pc_1364, !insn.addr !46

dec_label_pc_1364:                                ; preds = %dec_label_pc_12fd
  %20 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !47
  %21 = call i32 @fwrite(i64* bitcast ([40 x i8]* @global_var_2028 to i64*), i32 1, i32 39, %_IO_FILE* %20), !insn.addr !48
  %22 = call i32 @fclose(%_IO_FILE* %5), !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_13d7, !insn.addr !50

dec_label_pc_139a:                                ; preds = %dec_label_pc_12fd
  %23 = ptrtoint i64* %17 to i64, !insn.addr !44
  %24 = call i32 @fread(i64* %17, i32 1, i32 %16, %_IO_FILE* %5), !insn.addr !51
  %25 = call i32 @fclose(%_IO_FILE* %5), !insn.addr !52
  store i64 %23, i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_13d7, !insn.addr !53

dec_label_pc_13d7:                                ; preds = %dec_label_pc_139a, %dec_label_pc_1364, %dec_label_pc_12d1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %27 = icmp eq i64 %3, %26, !insn.addr !54
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !55
  br i1 %27, label %dec_label_pc_13eb, label %dec_label_pc_13e6, !insn.addr !55

dec_label_pc_13e6:                                ; preds = %dec_label_pc_13d7
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !56
  br label %dec_label_pc_13eb, !insn.addr !56

dec_label_pc_13eb:                                ; preds = %dec_label_pc_13e6, %dec_label_pc_13d7
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !57

; uselistorder directives
  uselistorder i64* %17, { 0, 2, 1 }
  uselistorder %_IO_FILE* %5, { 2, 1, 0, 3, 4 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
}

define i64 @write_image(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_13ed:
  %rax.0.reg2mem = alloca i64, !insn.addr !58
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !60
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !60
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !61
  %4 = icmp eq i1 %3, false, !insn.addr !62
  br i1 %4, label %dec_label_pc_145c, label %dec_label_pc_1438, !insn.addr !62

dec_label_pc_1438:                                ; preds = %dec_label_pc_13ed
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !63
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_200b, i64 0, i64 0), i8* %1), !insn.addr !64
  br label %dec_label_pc_14d0, !insn.addr !65

dec_label_pc_145c:                                ; preds = %dec_label_pc_13ed
  %sext4 = mul i64 %arg4, 4294967296
  %sext = mul i64 %arg3, 4294967296
  %7 = ashr exact i64 %sext, 32, !insn.addr !66
  %8 = ashr exact i64 %sext4, 32, !insn.addr !66
  %9 = mul nsw i64 %8, %7, !insn.addr !66
  %10 = trunc i64 %9 to i32, !insn.addr !67
  %11 = mul i32 %10, 3, !insn.addr !68
  %12 = add i64 %arg2, 54, !insn.addr !69
  %13 = inttoptr i64 %12 to i64*, !insn.addr !70
  %14 = call i32 @fwrite(i64* %13, i32 1, i32 %11, %_IO_FILE* %2), !insn.addr !70
  %15 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !71
  br label %dec_label_pc_14d0, !insn.addr !71

dec_label_pc_14d0:                                ; preds = %dec_label_pc_145c, %dec_label_pc_1438
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !72
  %17 = icmp eq i64 %0, %16, !insn.addr !72
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !73
  br i1 %17, label %dec_label_pc_14e4, label %dec_label_pc_14df, !insn.addr !73

dec_label_pc_14df:                                ; preds = %dec_label_pc_14d0
  call void @__stack_chk_fail(), !insn.addr !74
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_14e4, !insn.addr !74

dec_label_pc_14e4:                                ; preds = %dec_label_pc_14df, %dec_label_pc_14d0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !75

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
}

define i64 @embed_message(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_14ea:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !76
  %storemerge.off015.reg2mem = alloca i32, !insn.addr !76
  %storemerge.off01116.reg2mem = alloca i64, !insn.addr !76
  %indvars.iv.reg2mem = alloca i64, !insn.addr !76
  %1 = load i64, i64* %0
  %sext = mul i64 %arg2, 4294967296
  %sext4 = mul i64 %arg3, 4294967296
  %2 = inttoptr i64 %arg4 to i8*, !insn.addr !77
  %3 = call i32 @strlen(i8* %2), !insn.addr !77
  %4 = trunc i64 %1 to i8
  %5 = and i8 %4, -16
  %6 = trunc i32 %3 to i8
  %7 = urem i8 %6, 16
  %8 = or i8 %7, %5, !insn.addr !78
  %9 = inttoptr i64 %arg1 to i8*, !insn.addr !78
  store i8 %8, i8* %9, align 1, !insn.addr !78
  %10 = ashr exact i64 %sext, 32, !insn.addr !79
  %11 = ashr exact i64 %sext4, 32, !insn.addr !79
  %12 = mul nsw i64 %10, 3, !insn.addr !79
  %13 = mul i64 %12, %11, !insn.addr !80
  %14 = and i64 %13, 4294967295, !insn.addr !80
  %15 = icmp ugt i64 %14, 1, !insn.addr !81
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !81
  br i1 %15, label %dec_label_pc_15cd.lr.ph, label %dec_label_pc_15d9, !insn.addr !81

dec_label_pc_15cd.lr.ph:                          ; preds = %dec_label_pc_14ea
  %16 = sext i32 %3 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 1, i64* %storemerge.off01116.reg2mem
  store i32 1, i32* %storemerge.off015.reg2mem
  br label %dec_label_pc_15cd

dec_label_pc_153f:                                ; preds = %dec_label_pc_15cd
  %storemerge.off015.reload = load i32, i32* %storemerge.off015.reg2mem
  %storemerge.off01116.reload = load i64, i64* %storemerge.off01116.reg2mem
  %17 = add i64 %storemerge.off01116.reload, %arg1, !insn.addr !82
  %18 = inttoptr i64 %17 to i8*, !insn.addr !83
  %19 = load i8, i8* %18, align 1, !insn.addr !83
  %20 = and i8 %19, -2
  %21 = add i64 %indvars.iv.reload, %arg4, !insn.addr !84
  %22 = inttoptr i64 %21 to i8*, !insn.addr !85
  %23 = load i8, i8* %22, align 1, !insn.addr !85
  %24 = mul nsw i64 %storemerge.off01116.reload, 1431655766, !insn.addr !86
  %25 = udiv i64 %24, 4294967296, !insn.addr !87
  %26 = ashr i32 %storemerge.off015.reload, 31, !insn.addr !88
  %27 = trunc i64 %25 to i32, !insn.addr !89
  %28 = sub i32 %27, %26, !insn.addr !89
  %.neg = mul i32 %28, 3
  %.neg13 = sub i32 7, %storemerge.off015.reload, !insn.addr !90
  %29 = add i32 %.neg13, %.neg, !insn.addr !91
  %30 = urem i32 %29, 32, !insn.addr !91
  %31 = icmp eq i32 %30, 0, !insn.addr !91
  %32 = sext i8 %23 to i32
  %33 = lshr i32 %32, %30
  %34 = trunc i32 %33 to i8
  %rsi.0 = select i1 %31, i8 %23, i8 %34
  %35 = urem i8 %rsi.0, 2, !insn.addr !92
  %36 = or i8 %35, %20, !insn.addr !93
  store i8 %36, i8* %18, align 1, !insn.addr !94
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %37 = add nuw i32 %storemerge.off015.reload, 1, !insn.addr !95
  %extract.t12 = sext i32 %37 to i64
  %38 = icmp sgt i64 %14, %extract.t12, !insn.addr !81
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !81
  store i64 %extract.t12, i64* %storemerge.off01116.reg2mem, !insn.addr !81
  store i32 %37, i32* %storemerge.off015.reg2mem, !insn.addr !81
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !81
  br i1 %38, label %dec_label_pc_15cd, label %dec_label_pc_15d9, !insn.addr !81

dec_label_pc_15cd:                                ; preds = %dec_label_pc_15cd.lr.ph, %dec_label_pc_153f
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %39 = icmp slt i64 %indvars.iv.reload, %16, !insn.addr !96
  br i1 %39, label %dec_label_pc_153f, label %dec_label_pc_15cd.dec_label_pc_15d9_crit_edge, !insn.addr !96

dec_label_pc_15cd.dec_label_pc_15d9_crit_edge:    ; preds = %dec_label_pc_15cd
  %40 = and i64 %indvars.iv.reload, 4294967295, !insn.addr !97
  store i64 %40, i64* %rax.0.reg2mem
  br label %dec_label_pc_15d9

dec_label_pc_15d9:                                ; preds = %dec_label_pc_153f, %dec_label_pc_15cd.dec_label_pc_15d9_crit_edge, %dec_label_pc_14ea
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !98

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 3, 1, 2, 0 }
  uselistorder i32 %30, { 1, 0 }
  uselistorder i32 %storemerge.off015.reload, { 1, 2, 0 }
  uselistorder i64 %14, { 0, 2, 1, 3 }
  uselistorder i64* %storemerge.off01116.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off015.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder label %dec_label_pc_15d9, { 1, 0, 2 }
  uselistorder label %dec_label_pc_15cd, { 1, 0 }
}

define i64 @extract_message(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_15dc:
  %0 = alloca i64
  %indvars.iv.reg2mem = alloca i64, !insn.addr !99
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !99
  %1 = load i64, i64* %0
  %sext = mul i64 %arg2, 4294967296
  %sext2 = mul i64 %arg3, 4294967296
  %2 = trunc i64 %1 to i8
  %3 = urem i8 %2, 16
  %narrow = add nuw nsw i8 %3, 1
  %4 = zext i8 %narrow to i32, !insn.addr !100
  %5 = call i64* @malloc(i32 %4), !insn.addr !101
  %6 = ptrtoint i64* %5 to i64, !insn.addr !101
  %7 = ashr exact i64 %sext, 32, !insn.addr !102
  %8 = ashr exact i64 %sext2, 32, !insn.addr !102
  %9 = mul nsw i64 %7, 3, !insn.addr !102
  %10 = mul i64 %9, %8, !insn.addr !103
  %11 = and i64 %10, 4294967295, !insn.addr !103
  %12 = icmp ugt i64 %11, 1, !insn.addr !104
  %13 = icmp ne i8 %3, 0, !insn.addr !105
  %or.cond5 = icmp eq i1 %12, %13
  %14 = zext i8 %3 to i64
  store i64 0, i64* %indvars.iv8.reg2mem, !insn.addr !104
  store i64 1, i64* %indvars.iv.reg2mem, !insn.addr !104
  br i1 %or.cond5, label %dec_label_pc_1626, label %dec_label_pc_1685, !insn.addr !104

dec_label_pc_1626:                                ; preds = %dec_label_pc_15dc, %dec_label_pc_1626
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  %15 = add i64 %indvars.iv8.reload, %6, !insn.addr !106
  %16 = inttoptr i64 %15 to i8*, !insn.addr !107
  %17 = load i8, i8* %16, align 1, !insn.addr !107
  %18 = mul i8 %17, 2, !insn.addr !108
  %19 = add i64 %indvars.iv.reload, %arg1, !insn.addr !109
  %20 = inttoptr i64 %19 to i8*, !insn.addr !110
  %21 = load i8, i8* %20, align 1, !insn.addr !110
  %22 = urem i8 %21, 2
  %23 = or i8 %22, %18, !insn.addr !111
  store i8 %23, i8* %16, align 1, !insn.addr !112
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %24 = icmp ugt i64 %11, %indvars.iv.next, !insn.addr !104
  %25 = icmp ult i64 %indvars.iv.next9, %14, !insn.addr !105
  %or.cond = icmp eq i1 %25, %24
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !104
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !104
  br i1 %or.cond, label %dec_label_pc_1626, label %dec_label_pc_1685, !insn.addr !104

dec_label_pc_1685:                                ; preds = %dec_label_pc_15dc, %dec_label_pc_1626
  %26 = add i64 %14, %6, !insn.addr !113
  %27 = inttoptr i64 %26 to i8*, !insn.addr !114
  store i8 0, i8* %27, align 1, !insn.addr !114
  ret i64 %6, !insn.addr !115

; uselistorder directives
  uselistorder i64 %11, { 1, 0 }
  uselistorder i64 %6, { 2, 0, 1 }
  uselistorder i8 %3, { 1, 0, 2 }
  uselistorder i64* %indvars.iv8.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i8 2, { 1, 0, 2 }
  uselistorder i8 0, { 2, 0, 3, 1 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1685, { 1, 0 }
  uselistorder label %dec_label_pc_1626, { 1, 0 }
}

define i64 @print_image_data(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_169b:
  %storemerge5.reg2mem = alloca i32, !insn.addr !116
  %sext = mul i64 %arg2, 4294967296
  %sext2 = mul i64 %arg3, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !117
  %1 = ashr exact i64 %sext2, 32, !insn.addr !117
  %2 = mul nsw i64 %0, 3, !insn.addr !117
  %3 = mul i64 %2, %1, !insn.addr !118
  %4 = and i64 %3, 4294967295, !insn.addr !118
  %5 = icmp eq i64 %4, 0, !insn.addr !119
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !119
  br i1 %5, label %dec_label_pc_1731, label %dec_label_pc_16ba, !insn.addr !119

dec_label_pc_16ba:                                ; preds = %dec_label_pc_169b, %dec_label_pc_1719
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %6 = inttoptr i64 %arg1 to i8*, !insn.addr !120
  %7 = load i8, i8* %6, align 1, !insn.addr !120
  %8 = zext i8 %7 to i32, !insn.addr !121
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2053, i64 0, i64 0), i32 %8), !insn.addr !122
  %10 = add i32 %storemerge5.reload, 1, !insn.addr !123
  %11 = srem i32 %10, 3
  %12 = icmp eq i32 %11, 0, !insn.addr !124
  %13 = icmp eq i1 %12, false, !insn.addr !125
  br i1 %13, label %dec_label_pc_1719, label %dec_label_pc_170f, !insn.addr !125

dec_label_pc_170f:                                ; preds = %dec_label_pc_16ba
  %14 = call i32 @putchar(i32 10), !insn.addr !126
  br label %dec_label_pc_1719, !insn.addr !126

dec_label_pc_1719:                                ; preds = %dec_label_pc_170f, %dec_label_pc_16ba
  store i32 %10, i32* %storemerge5.reg2mem, !insn.addr !119
  br i1 false, label %dec_label_pc_16ba, label %dec_label_pc_1731, !insn.addr !119

dec_label_pc_1731:                                ; preds = %dec_label_pc_1719, %dec_label_pc_169b
  ret i64 %4, !insn.addr !127

; uselistorder directives
  uselistorder i32* %storemerge5.reg2mem, { 2, 0, 1 }
  uselistorder i32 3, { 0, 1, 3, 2 }
  uselistorder i32 0, { 1, 0, 2 }
  uselistorder i64 4294967295, { 1, 2, 0, 3 }
  uselistorder i64 4294967296, { 0, 1, 2, 3, 8, 4, 5, 6, 7 }
  uselistorder label %dec_label_pc_16ba, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1735:
  %rax.1.reg2mem = alloca i64, !insn.addr !128
  %rax.0.reg2mem = alloca i64, !insn.addr !128
  %stack_var_-48 = alloca i32, align 4
  %stack_var_-44 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !129
  %1 = bitcast i32* %stack_var_-48 to i64*, !insn.addr !130
  %2 = bitcast i32* %stack_var_-44 to i64*, !insn.addr !130
  %3 = call i64 @read_image(i64 ptrtoint ([10 x i8]* @global_var_2059 to i64), i64* nonnull %1, i64* nonnull %2), !insn.addr !130
  %4 = icmp eq i64 %3, 0, !insn.addr !131
  %5 = icmp eq i1 %4, false, !insn.addr !132
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !132
  br i1 %5, label %dec_label_pc_177f, label %dec_label_pc_1844, !insn.addr !132

dec_label_pc_177f:                                ; preds = %dec_label_pc_1735
  %6 = load i32, i32* %stack_var_-44, align 4, !insn.addr !133
  %7 = zext i32 %6 to i64, !insn.addr !133
  %8 = load i32, i32* %stack_var_-48, align 4, !insn.addr !134
  %9 = zext i32 %8 to i64, !insn.addr !134
  %10 = call i64 @embed_message(i64 %3, i64 %9, i64 %7, i64 ptrtoint ([14 x i8]* @global_var_2063 to i64)), !insn.addr !135
  %11 = load i32, i32* %stack_var_-44, align 4, !insn.addr !136
  %12 = zext i32 %11 to i64, !insn.addr !136
  %13 = load i32, i32* %stack_var_-48, align 4, !insn.addr !137
  %14 = zext i32 %13 to i64, !insn.addr !137
  %15 = call i64 @write_image(i64 ptrtoint ([16 x i8]* @global_var_2071 to i64), i64 %3, i64 %14, i64 %12), !insn.addr !138
  %16 = inttoptr i64 %3 to i64*, !insn.addr !139
  call void @free(i64* %16), !insn.addr !139
  %17 = call i64 @read_image(i64 ptrtoint ([16 x i8]* @global_var_2071 to i64), i64* nonnull %1, i64* nonnull %2), !insn.addr !140
  %18 = icmp eq i64 %17, 0, !insn.addr !141
  %19 = icmp eq i1 %18, false, !insn.addr !142
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !142
  br i1 %19, label %dec_label_pc_17f4, label %dec_label_pc_1844, !insn.addr !142

dec_label_pc_17f4:                                ; preds = %dec_label_pc_177f
  %20 = load i32, i32* %stack_var_-44, align 4, !insn.addr !143
  %21 = zext i32 %20 to i64, !insn.addr !143
  %22 = load i32, i32* %stack_var_-48, align 4, !insn.addr !144
  %23 = zext i32 %22 to i64, !insn.addr !145
  %24 = call i64 @extract_message(i64 %17, i64 %23, i64 %21), !insn.addr !146
  %25 = inttoptr i64 %24 to i8*, !insn.addr !147
  %26 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2081, i64 0, i64 0), i8* %25), !insn.addr !147
  %27 = inttoptr i64 %24 to i64*, !insn.addr !148
  call void @free(i64* %27), !insn.addr !148
  %28 = inttoptr i64 %17 to i64*, !insn.addr !149
  call void @free(i64* %28), !insn.addr !149
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !150
  br label %dec_label_pc_1844, !insn.addr !150

dec_label_pc_1844:                                ; preds = %dec_label_pc_177f, %dec_label_pc_1735, %dec_label_pc_17f4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %29 = call i64 @__readfsqword(i64 40), !insn.addr !151
  %30 = icmp eq i64 %0, %29, !insn.addr !151
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !152
  br i1 %30, label %dec_label_pc_1858, label %dec_label_pc_1853, !insn.addr !152

dec_label_pc_1853:                                ; preds = %dec_label_pc_1844
  call void @__stack_chk_fail(), !insn.addr !153
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !153
  br label %dec_label_pc_1858, !insn.addr !153

dec_label_pc_1858:                                ; preds = %dec_label_pc_1853, %dec_label_pc_1844
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !154

; uselistorder directives
  uselistorder i64 %3, { 0, 2, 1, 3 }
  uselistorder i32* %stack_var_-44, { 2, 1, 0, 3 }
  uselistorder i32* %stack_var_-48, { 2, 1, 0, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder i64 1, { 0, 1, 5, 4, 2, 7, 6, 3, 8 }
  uselistorder i1 false, { 1, 2, 0, 3, 4, 5, 6, 7 }
  uselistorder i64 0, { 0, 9, 10, 19, 20, 11, 12, 8, 1, 2, 3, 13, 14, 5, 4, 15, 16, 17, 18, 21, 7, 6, 22 }
  uselistorder i64 (i64, i64*, i64*)* @read_image, { 1, 0 }
  uselistorder label %dec_label_pc_1844, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_185c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !155

; uselistorder directives
  uselistorder i32 1, { 4, 24, 25, 6, 5, 19, 7, 9, 8, 3, 28, 11, 14, 13, 12, 10, 2, 20, 15, 21, 22, 23, 26, 17, 16, 1, 0, 27, 18 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4324}
!7 = !{i64 4340}
!8 = !{i64 4356}
!9 = !{i64 4372}
!10 = !{i64 4388}
!11 = !{i64 4404}
!12 = !{i64 4420}
!13 = !{i64 4436}
!14 = !{i64 4452}
!15 = !{i64 4468}
!16 = !{i64 4484}
!17 = !{i64 4500}
!18 = !{i64 4543}
!19 = !{i64 4549}
!20 = !{i64 4600}
!21 = !{i64 4664}
!22 = !{i64 4676}
!23 = !{i64 4683}
!24 = !{i64 4686}
!25 = !{i64 4697}
!26 = !{i64 4699}
!27 = !{i64 4706}
!28 = !{i64 4711}
!29 = !{i64 4716}
!30 = !{i64 4724}
!31 = !{i64 4728}
!32 = !{i64 4740}
!33 = !{i64 4745}
!34 = !{i64 4769}
!35 = !{i64 4801}
!36 = !{i64 4810}
!37 = !{i64 4815}
!38 = !{i64 4817}
!39 = !{i64 4846}
!40 = !{i64 4856}
!41 = !{i64 4885}
!42 = !{i64 4904}
!43 = !{i64 4920}
!44 = !{i64 4948}
!45 = !{i64 4957}
!46 = !{i64 4962}
!47 = !{i64 4964}
!48 = !{i64 4994}
!49 = !{i64 5006}
!50 = !{i64 5016}
!51 = !{i64 5058}
!52 = !{i64 5070}
!53 = !{i64 5075}
!54 = !{i64 5083}
!55 = !{i64 5092}
!56 = !{i64 5094}
!57 = !{i64 5100}
!58 = !{i64 5101}
!59 = !{i64 5128}
!60 = !{i64 5160}
!61 = !{i64 5169}
!62 = !{i64 5174}
!63 = !{i64 5176}
!64 = !{i64 5205}
!65 = !{i64 5210}
!66 = !{i64 5274}
!67 = !{i64 5282}
!68 = !{i64 5284}
!69 = !{i64 5292}
!70 = !{i64 5311}
!71 = !{i64 5323}
!72 = !{i64 5332}
!73 = !{i64 5341}
!74 = !{i64 5343}
!75 = !{i64 5353}
!76 = !{i64 5354}
!77 = !{i64 5387}
!78 = !{i64 5428}
!79 = !{i64 5564}
!80 = !{i64 5574}
!81 = !{i64 5579}
!82 = !{i64 5449}
!83 = !{i64 5452}
!84 = !{i64 5470}
!85 = !{i64 5473}
!86 = !{i64 5485}
!87 = !{i64 5492}
!88 = !{i64 5501}
!89 = !{i64 5504}
!90 = !{i64 5512}
!91 = !{i64 5525}
!92 = !{i64 5529}
!93 = !{i64 5532}
!94 = !{i64 5551}
!95 = !{i64 5557}
!96 = !{i64 5587}
!97 = !{i64 5581}
!98 = !{i64 5595}
!99 = !{i64 5596}
!100 = !{i64 5637}
!101 = !{i64 5645}
!102 = !{i64 5740}
!103 = !{i64 5750}
!104 = !{i64 5755}
!105 = !{i64 5763}
!106 = !{i64 5680}
!107 = !{i64 5683}
!108 = !{i64 5686}
!109 = !{i64 5699}
!110 = !{i64 5702}
!111 = !{i64 5723}
!112 = !{i64 5727}
!113 = !{i64 5775}
!114 = !{i64 5778}
!115 = !{i64 5786}
!116 = !{i64 5787}
!117 = !{i64 5920}
!118 = !{i64 5930}
!119 = !{i64 5935}
!120 = !{i64 5831}
!121 = !{i64 5837}
!122 = !{i64 5854}
!123 = !{i64 5862}
!124 = !{i64 5899}
!125 = !{i64 5901}
!126 = !{i64 5908}
!127 = !{i64 5940}
!128 = !{i64 5941}
!129 = !{i64 5953}
!130 = !{i64 5989}
!131 = !{i64 5998}
!132 = !{i64 6003}
!133 = !{i64 6026}
!134 = !{i64 6029}
!135 = !{i64 6043}
!136 = !{i64 6048}
!137 = !{i64 6051}
!138 = !{i64 6071}
!139 = !{i64 6083}
!140 = !{i64 6109}
!141 = !{i64 6118}
!142 = !{i64 6123}
!143 = !{i64 6132}
!144 = !{i64 6135}
!145 = !{i64 6142}
!146 = !{i64 6147}
!147 = !{i64 6178}
!148 = !{i64 6190}
!149 = !{i64 6202}
!150 = !{i64 6207}
!151 = !{i64 6216}
!152 = !{i64 6225}
!153 = !{i64 6227}
!154 = !{i64 6233}
!155 = !{i64 6248}
