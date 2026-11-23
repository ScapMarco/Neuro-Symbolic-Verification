source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [20 x i8] c"failed to open file\00"
@global_var_2020 = constant [36 x i8] c"failed to allocate memory for image\00"
@global_var_2044 = constant [4 x i8] c"P6\0A\00"
@global_var_2048 = constant [7 x i8] c"%d %d\0A\00"
@global_var_204f = constant [4 x i8] c"%d\0A\00"
@global_var_2058 = constant [41 x i8] c"failed to allocate memory for pixel data\00"
@global_var_2081 = constant [3 x i8] c"wb\00"
@global_var_2088 = constant [51 x i8] c"# Created using Image Compression Example program\0A\00"
@global_var_20c0 = constant [47 x i8] c"failed to allocate memory for compressed image\00"
@global_var_20f0 = constant [52 x i8] c"failed to allocate memory for compressed pixel data\00"
@global_var_2128 = constant [49 x i8] c"failed to allocate memory for decompressed image\00"
@global_var_2160 = constant [54 x i8] c"failed to allocate memory for decompressed pixel data\00"
@global_var_2196 = constant [12 x i8] c"myimage.ppm\00"
@global_var_21a2 = constant [21 x i8] c"failed to load image\00"
@global_var_21b7 = constant [25 x i8] c"failed to compress image\00"
@global_var_21d0 = constant [23 x i8] c"myimage-compressed.ppm\00"
@global_var_21e7 = constant [27 x i8] c"failed to decompress image\00"
@global_var_2202 = constant [25 x i8] c"myimage-decompressed.ppm\00"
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

define i32 @function_1100(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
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

define i32 @function_1130(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1150(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @ungetc(i32 %c, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define %_IO_FILE* @function_1160(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define void @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  call void @perror(i8* %s), !insn.addr !15
  ret void, !insn.addr !15
}

define i32 @function_1180(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_1190(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @getc(%_IO_FILE* %stream), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 7227, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @load_ppm(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %storemerge8.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem22 = alloca i32, !insn.addr !33
  %.reg2mem20 = alloca i32, !insn.addr !33
  %.reg2mem18 = alloca i32, !insn.addr !33
  %.reg2mem16 = alloca i32, !insn.addr !33
  %storemerge47.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem = alloca i32, !insn.addr !33
  %storemerge6.lcssa.reg2mem = alloca i32, !insn.addr !33
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !34
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !35
  %3 = icmp eq i1 %2, false, !insn.addr !36
  br i1 %3, label %dec_label_pc_12d3, label %dec_label_pc_12ba, !insn.addr !36

dec_label_pc_12ba:                                ; preds = %dec_label_pc_1289
  call void @perror(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_1500, !insn.addr !38

dec_label_pc_12d3:                                ; preds = %dec_label_pc_1289
  %4 = call i64* @malloc(i32 24), !insn.addr !39
  %5 = icmp eq i64* %4, null, !insn.addr !40
  %6 = icmp eq i1 %5, false, !insn.addr !41
  br i1 %6, label %dec_label_pc_1301, label %dec_label_pc_12e8, !insn.addr !41

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12d3
  call void @perror(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_1500, !insn.addr !43

dec_label_pc_1301:                                ; preds = %dec_label_pc_12d3
  %7 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %1, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2044, i64 0, i64 0)), !insn.addr !44
  %8 = call i32 @getc(%_IO_FILE* %1), !insn.addr !45
  %storemerge6.in10 = mul i32 %8, 16777216
  %storemerge611 = ashr exact i32 %storemerge6.in10, 24
  %9 = trunc i32 %storemerge611 to i8, !insn.addr !46
  %10 = icmp eq i8 %9, 35, !insn.addr !46
  store i32 %storemerge611, i32* %storemerge6.lcssa.reg2mem, !insn.addr !47
  br i1 %10, label %dec_label_pc_132e.preheader, label %dec_label_pc_1354, !insn.addr !47

dec_label_pc_132e:                                ; preds = %dec_label_pc_132e.preheader, %dec_label_pc_132e
  %11 = call i32 @getc(%_IO_FILE* %1), !insn.addr !48
  %12 = icmp eq i32 %11, 10, !insn.addr !49
  %13 = icmp eq i1 %12, false, !insn.addr !50
  br i1 %13, label %dec_label_pc_132e, label %dec_label_pc_133f, !insn.addr !50

dec_label_pc_133f:                                ; preds = %dec_label_pc_132e
  %14 = call i32 @getc(%_IO_FILE* %1), !insn.addr !51
  %storemerge6.in = mul i32 %14, 16777216
  %storemerge6 = ashr exact i32 %storemerge6.in, 24
  %15 = trunc i32 %storemerge6 to i8, !insn.addr !46
  %16 = icmp eq i8 %15, 35, !insn.addr !46
  store i32 %storemerge6, i32* %storemerge6.lcssa.reg2mem, !insn.addr !47
  br i1 %16, label %dec_label_pc_132e.preheader, label %dec_label_pc_1354, !insn.addr !47

dec_label_pc_132e.preheader:                      ; preds = %dec_label_pc_1301, %dec_label_pc_133f
  br label %dec_label_pc_132e

dec_label_pc_1354:                                ; preds = %dec_label_pc_133f, %dec_label_pc_1301
  %17 = ptrtoint i64* %4 to i64, !insn.addr !39
  %storemerge6.lcssa.reload = load i32, i32* %storemerge6.lcssa.reg2mem
  %18 = call i32 @ungetc(i32 %storemerge6.lcssa.reload, %_IO_FILE* %1), !insn.addr !52
  %19 = add i64 %17, 4, !insn.addr !53
  %20 = inttoptr i64 %19 to i64*, !insn.addr !54
  %21 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %1, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2048, i64 0, i64 0), i64* %4, i64* %20), !insn.addr !54
  %22 = add i64 %17, 8, !insn.addr !55
  %23 = inttoptr i64 %22 to i64*, !insn.addr !56
  %24 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %1, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_204f, i64 0, i64 0), i64* %23), !insn.addr !56
  %25 = bitcast i64* %4 to i32*, !insn.addr !57
  %26 = load i32, i32* %25, align 4, !insn.addr !57
  %27 = inttoptr i64 %19 to i32*, !insn.addr !58
  %28 = load i32, i32* %27, align 4, !insn.addr !58
  %29 = mul i32 %26, 3, !insn.addr !59
  %30 = mul i32 %29, %28, !insn.addr !60
  %31 = call i64* @malloc(i32 %30), !insn.addr !61
  %32 = ptrtoint i64* %31 to i64, !insn.addr !61
  %33 = add i64 %17, 16, !insn.addr !62
  %34 = inttoptr i64 %33 to i64*, !insn.addr !62
  store i64 %32, i64* %34, align 8, !insn.addr !62
  %35 = icmp eq i64* %31, null, !insn.addr !63
  %36 = icmp eq i1 %35, false, !insn.addr !64
  br i1 %36, label %dec_label_pc_14e0.preheader, label %dec_label_pc_13e9, !insn.addr !64

dec_label_pc_14e0.preheader:                      ; preds = %dec_label_pc_1354
  %37 = load i32, i32* %27, align 4, !insn.addr !65
  %38 = icmp eq i32 %37, 0, !insn.addr !66
  br i1 %38, label %dec_label_pc_14f0, label %dec_label_pc_14cd.preheader.lr.ph, !insn.addr !66

dec_label_pc_14cd.preheader.lr.ph:                ; preds = %dec_label_pc_14e0.preheader
  %.pre = load i32, i32* %25, align 4
  store i32 %37, i32* %.reg2mem20
  store i32 %.pre, i32* %.reg2mem22
  store i32 0, i32* %storemerge8.reg2mem
  br label %dec_label_pc_14cd.preheader

dec_label_pc_13e9:                                ; preds = %dec_label_pc_1354
  call void @perror(i8* getelementptr inbounds ([41 x i8], [41 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !67
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_1500, !insn.addr !68

dec_label_pc_141a:                                ; preds = %dec_label_pc_14cd.preheader, %dec_label_pc_141a
  %storemerge47.reload = load i32, i32* %storemerge47.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %39 = mul i32 %.reload, %storemerge8.reload, !insn.addr !69
  %40 = add i32 %39, %storemerge47.reload, !insn.addr !70
  %41 = load i64, i64* %34, align 8, !insn.addr !71
  %42 = sext i32 %40 to i64, !insn.addr !72
  %43 = mul nsw i64 %42, 3, !insn.addr !73
  %44 = add i64 %43, %41, !insn.addr !74
  %45 = inttoptr i64 %44 to i64*, !insn.addr !75
  %46 = call i32 @fread(i64* %45, i32 1, i32 1, %_IO_FILE* %1), !insn.addr !75
  %47 = load i64, i64* %34, align 8, !insn.addr !76
  %48 = add nsw i64 %43, 1, !insn.addr !77
  %49 = add i64 %48, %47, !insn.addr !78
  %50 = inttoptr i64 %49 to i64*, !insn.addr !79
  %51 = call i32 @fread(i64* %50, i32 1, i32 1, %_IO_FILE* %1), !insn.addr !79
  %52 = load i64, i64* %34, align 8, !insn.addr !80
  %53 = add nsw i64 %43, 2, !insn.addr !81
  %54 = add i64 %53, %52, !insn.addr !82
  %55 = inttoptr i64 %54 to i64*, !insn.addr !83
  %56 = call i32 @fread(i64* %55, i32 1, i32 1, %_IO_FILE* %1), !insn.addr !83
  %57 = add i32 %storemerge47.reload, 1, !insn.addr !84
  %58 = load i32, i32* %25, align 4, !insn.addr !85
  %59 = zext i32 %58 to i64, !insn.addr !85
  %60 = sext i32 %57 to i64, !insn.addr !86
  %61 = icmp slt i64 %60, %59, !insn.addr !86
  store i32 %58, i32* %.reg2mem, !insn.addr !86
  store i32 %57, i32* %storemerge47.reg2mem, !insn.addr !86
  br i1 %61, label %dec_label_pc_141a, label %dec_label_pc_14cd.dec_label_pc_14dc_crit_edge, !insn.addr !86

dec_label_pc_14cd.dec_label_pc_14dc_crit_edge:    ; preds = %dec_label_pc_141a
  %.pre13 = load i32, i32* %27, align 4
  store i32 %.pre13, i32* %.reg2mem16
  store i32 %58, i32* %.reg2mem18
  br label %dec_label_pc_14dc

dec_label_pc_14dc:                                ; preds = %dec_label_pc_14cd.preheader, %dec_label_pc_14cd.dec_label_pc_14dc_crit_edge
  %.reload19 = load i32, i32* %.reg2mem18
  %.reload17 = load i32, i32* %.reg2mem16, !insn.addr !65
  %62 = add i32 %storemerge8.reload, 1, !insn.addr !87
  %63 = zext i32 %.reload17 to i64, !insn.addr !65
  %64 = sext i32 %62 to i64, !insn.addr !66
  %65 = icmp slt i64 %64, %63, !insn.addr !66
  store i32 %.reload17, i32* %.reg2mem20, !insn.addr !66
  store i32 %.reload19, i32* %.reg2mem22, !insn.addr !66
  store i32 %62, i32* %storemerge8.reg2mem, !insn.addr !66
  br i1 %65, label %dec_label_pc_14cd.preheader, label %dec_label_pc_14f0, !insn.addr !66

dec_label_pc_14cd.preheader:                      ; preds = %dec_label_pc_14cd.preheader.lr.ph, %dec_label_pc_14dc
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload23 = load i32, i32* %.reg2mem22, !insn.addr !85
  %.reload21 = load i32, i32* %.reg2mem20
  %66 = icmp eq i32 %.reload23, 0, !insn.addr !86
  store i32 %.reload23, i32* %.reg2mem, !insn.addr !86
  store i32 0, i32* %storemerge47.reg2mem, !insn.addr !86
  store i32 %.reload21, i32* %.reg2mem16, !insn.addr !86
  store i32 0, i32* %.reg2mem18, !insn.addr !86
  br i1 %66, label %dec_label_pc_14dc, label %dec_label_pc_141a, !insn.addr !86

dec_label_pc_14f0:                                ; preds = %dec_label_pc_14dc, %dec_label_pc_14e0.preheader
  %67 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !88
  store i64 %17, i64* %rax.0.reg2mem, !insn.addr !89
  br label %dec_label_pc_1500, !insn.addr !89

dec_label_pc_1500:                                ; preds = %dec_label_pc_14f0, %dec_label_pc_13e9, %dec_label_pc_12e8, %dec_label_pc_12ba
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !90

; uselistorder directives
  uselistorder i32 %.reload23, { 1, 0 }
  uselistorder i32 %storemerge8.reload, { 1, 0 }
  uselistorder i64 %43, { 1, 2, 0 }
  uselistorder i32 %storemerge47.reload, { 1, 0 }
  uselistorder i32* %25, { 1, 0, 2 }
  uselistorder i64 %17, { 0, 1, 3, 2 }
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder %_IO_FILE* %1, { 0, 1, 2, 3, 4, 6, 5, 7, 8, 10, 9, 11 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge47.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem16, { 2, 0, 1 }
  uselistorder i32* %.reg2mem18, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder i8 35, { 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @getc, { 2, 1, 0, 3 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_14cd.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_132e.preheader, { 1, 0 }
}

define i64 @save_ppm(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1502:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64, !insn.addr !91
  %storemerge25.reg2mem = alloca i32, !insn.addr !91
  %.reg2mem13 = alloca i32, !insn.addr !91
  %.reg2mem11 = alloca i32, !insn.addr !91
  %.reg2mem9 = alloca i32, !insn.addr !91
  %.reg2mem7 = alloca i32, !insn.addr !91
  %storemerge34.reg2mem = alloca i32, !insn.addr !91
  %.reg2mem = alloca i32, !insn.addr !91
  %1 = load i64, i64* %0
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !92
  %3 = call %_IO_FILE* @fopen(i8* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2081, i64 0, i64 0)), !insn.addr !92
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !93
  %5 = icmp eq i1 %4, false, !insn.addr !94
  br i1 %5, label %dec_label_pc_154b, label %dec_label_pc_1537, !insn.addr !94

dec_label_pc_1537:                                ; preds = %dec_label_pc_1502
  call void @perror(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !95
  store i64 ptrtoint (i32* @0 to i64), i64* %storemerge.reg2mem, !insn.addr !96
  br label %dec_label_pc_16cc, !insn.addr !96

dec_label_pc_154b:                                ; preds = %dec_label_pc_1502
  %6 = call i32 @fwrite(i64* bitcast ([4 x i8]* @global_var_2044 to i64*), i32 1, i32 3, %_IO_FILE* %3), !insn.addr !97
  %7 = call i32 @fwrite(i64* bitcast ([51 x i8]* @global_var_2088 to i64*), i32 1, i32 50, %_IO_FILE* %3), !insn.addr !98
  %8 = add i64 %arg2, 4, !insn.addr !99
  %9 = inttoptr i64 %8 to i32*, !insn.addr !99
  %10 = load i32, i32* %9, align 4, !insn.addr !99
  %11 = zext i32 %10 to i64, !insn.addr !99
  %12 = and i64 %1, 4294967295
  %13 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2048, i64 0, i64 0), i64 %12, i64 %11), !insn.addr !100
  %14 = add i64 %arg2, 8, !insn.addr !101
  %15 = inttoptr i64 %14 to i32*, !insn.addr !101
  %16 = load i32, i32* %15, align 4, !insn.addr !101
  %17 = zext i32 %16 to i64, !insn.addr !101
  %18 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_204f, i64 0, i64 0), i64 %17), !insn.addr !102
  %19 = load i32, i32* %9, align 4, !insn.addr !103
  %20 = icmp eq i32 %19, 0, !insn.addr !104
  br i1 %20, label %dec_label_pc_16c0, label %dec_label_pc_169d.preheader.lr.ph, !insn.addr !104

dec_label_pc_169d.preheader.lr.ph:                ; preds = %dec_label_pc_154b
  %21 = trunc i64 %1 to i32
  %22 = add i64 %arg2, 16
  %23 = inttoptr i64 %22 to i64*
  store i32 %19, i32* %.reg2mem11
  store i32 %21, i32* %.reg2mem13
  store i32 0, i32* %storemerge25.reg2mem
  br label %dec_label_pc_169d.preheader

dec_label_pc_15ea:                                ; preds = %dec_label_pc_169d.preheader, %dec_label_pc_15ea
  %storemerge34.reload = load i32, i32* %storemerge34.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %24 = mul i32 %.reload, %storemerge25.reload, !insn.addr !105
  %25 = add i32 %24, %storemerge34.reload, !insn.addr !106
  %26 = load i64, i64* %23, align 8, !insn.addr !107
  %27 = sext i32 %25 to i64, !insn.addr !108
  %28 = mul nsw i64 %27, 3, !insn.addr !109
  %29 = add i64 %28, %26, !insn.addr !110
  %30 = inttoptr i64 %29 to i64*, !insn.addr !111
  %31 = call i32 @fwrite(i64* %30, i32 1, i32 1, %_IO_FILE* %3), !insn.addr !111
  %32 = load i64, i64* %23, align 8, !insn.addr !112
  %33 = add nsw i64 %28, 1, !insn.addr !113
  %34 = add i64 %33, %32, !insn.addr !114
  %35 = inttoptr i64 %34 to i64*, !insn.addr !115
  %36 = call i32 @fwrite(i64* %35, i32 1, i32 1, %_IO_FILE* %3), !insn.addr !115
  %37 = load i64, i64* %23, align 8, !insn.addr !116
  %38 = add nsw i64 %28, 2, !insn.addr !117
  %39 = add i64 %38, %37, !insn.addr !118
  %40 = inttoptr i64 %39 to i64*, !insn.addr !119
  %41 = call i32 @fwrite(i64* %40, i32 1, i32 1, %_IO_FILE* %3), !insn.addr !119
  %42 = add i32 %storemerge34.reload, 1, !insn.addr !120
  %43 = sext i32 %42 to i64, !insn.addr !121
  %44 = icmp sgt i64 %12, %43, !insn.addr !121
  store i32 %21, i32* %.reg2mem, !insn.addr !121
  store i32 %42, i32* %storemerge34.reg2mem, !insn.addr !121
  br i1 %44, label %dec_label_pc_15ea, label %dec_label_pc_169d.dec_label_pc_16ac_crit_edge, !insn.addr !121

dec_label_pc_169d.dec_label_pc_16ac_crit_edge:    ; preds = %dec_label_pc_15ea
  %.pre = load i32, i32* %9, align 4
  store i32 %.pre, i32* %.reg2mem7
  store i32 %21, i32* %.reg2mem9
  br label %dec_label_pc_16ac

dec_label_pc_16ac:                                ; preds = %dec_label_pc_169d.preheader, %dec_label_pc_169d.dec_label_pc_16ac_crit_edge
  %.reload10 = load i32, i32* %.reg2mem9
  %.reload8 = load i32, i32* %.reg2mem7, !insn.addr !103
  %45 = add i32 %storemerge25.reload, 1, !insn.addr !122
  %46 = zext i32 %.reload8 to i64, !insn.addr !103
  %47 = sext i32 %45 to i64, !insn.addr !104
  %48 = icmp slt i64 %47, %46, !insn.addr !104
  store i32 %.reload8, i32* %.reg2mem11, !insn.addr !104
  store i32 %.reload10, i32* %.reg2mem13, !insn.addr !104
  store i32 %45, i32* %storemerge25.reg2mem, !insn.addr !104
  br i1 %48, label %dec_label_pc_169d.preheader, label %dec_label_pc_16c0, !insn.addr !104

dec_label_pc_169d.preheader:                      ; preds = %dec_label_pc_169d.preheader.lr.ph, %dec_label_pc_16ac
  %storemerge25.reload = load i32, i32* %storemerge25.reg2mem
  %.reload14 = load i32, i32* %.reg2mem13, !insn.addr !123
  %.reload12 = load i32, i32* %.reg2mem11
  %49 = icmp eq i32 %.reload14, 0, !insn.addr !121
  store i32 %.reload14, i32* %.reg2mem, !insn.addr !121
  store i32 0, i32* %storemerge34.reg2mem, !insn.addr !121
  store i32 %.reload12, i32* %.reg2mem7, !insn.addr !121
  store i32 0, i32* %.reg2mem9, !insn.addr !121
  br i1 %49, label %dec_label_pc_16ac, label %dec_label_pc_15ea, !insn.addr !121

dec_label_pc_16c0:                                ; preds = %dec_label_pc_16ac, %dec_label_pc_154b
  %50 = call i32 @fclose(%_IO_FILE* %3), !insn.addr !124
  %51 = sext i32 %50 to i64, !insn.addr !124
  store i64 %51, i64* %storemerge.reg2mem, !insn.addr !124
  br label %dec_label_pc_16cc, !insn.addr !124

dec_label_pc_16cc:                                ; preds = %dec_label_pc_16c0, %dec_label_pc_1537
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !125

; uselistorder directives
  uselistorder i32 %.reload14, { 1, 0 }
  uselistorder i32 %storemerge25.reload, { 1, 0 }
  uselistorder i64 %28, { 1, 2, 0 }
  uselistorder i32 %storemerge34.reload, { 1, 0 }
  uselistorder i32 %21, { 1, 2, 0 }
  uselistorder %_IO_FILE* %3, { 0, 1, 2, 3, 4, 5, 7, 6, 8 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge34.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem7, { 2, 0, 1 }
  uselistorder i32* %.reg2mem9, { 2, 0, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 4, 3, 2, 1, 0, 5 }
  uselistorder [4 x i8]* @global_var_2044, { 1, 0 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_169d.preheader, { 1, 0 }
}

define i64 @compress_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_16ce:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !126
  %storemerge10.reg2mem = alloca i32, !insn.addr !126
  %.reg2mem40 = alloca i32, !insn.addr !126
  %.reg2mem38 = alloca i32, !insn.addr !126
  %.reg2mem36 = alloca i32, !insn.addr !126
  %.reg2mem34 = alloca i32, !insn.addr !126
  %.reg2mem32 = alloca i32, !insn.addr !126
  %.reg2mem30 = alloca i32, !insn.addr !126
  %stack_var_-20.0.lcssa.reg2mem = alloca i32, !insn.addr !126
  %.pre-phi24.reg2mem = alloca i64, !insn.addr !126
  %stack_var_-20.04.reg2mem = alloca i32, !insn.addr !126
  %storemerge35.reg2mem = alloca i32, !insn.addr !126
  %.reg2mem28 = alloca i64, !insn.addr !126
  %storemerge29.reg2mem = alloca i32, !insn.addr !126
  %.reg2mem26 = alloca i32, !insn.addr !126
  %.reg2mem = alloca i32, !insn.addr !126
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = call i64* @malloc(i32 24), !insn.addr !127
  %3 = icmp eq i64* %2, null, !insn.addr !128
  %4 = icmp eq i1 %3, false, !insn.addr !129
  br i1 %4, label %dec_label_pc_170c, label %dec_label_pc_16f3, !insn.addr !129

dec_label_pc_16f3:                                ; preds = %dec_label_pc_16ce
  call void @perror(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_20c0, i64 0, i64 0)), !insn.addr !130
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !131
  br label %dec_label_pc_19d6, !insn.addr !131

dec_label_pc_170c:                                ; preds = %dec_label_pc_16ce
  %5 = trunc i64 %1 to i32
  %6 = bitcast i64* %2 to i32*
  %7 = bitcast i64* %rdi to i32*
  store i32 %5, i32* %6, align 4, !insn.addr !132
  %8 = add i64 %arg1, 4, !insn.addr !133
  %9 = inttoptr i64 %8 to i32*, !insn.addr !133
  %10 = load i32, i32* %9, align 4, !insn.addr !133
  %11 = ptrtoint i64* %2 to i64, !insn.addr !134
  %12 = add i64 %11, 4, !insn.addr !135
  %13 = inttoptr i64 %12 to i32*, !insn.addr !135
  store i32 %10, i32* %13, align 4, !insn.addr !135
  %14 = add i64 %arg1, 8, !insn.addr !136
  %15 = inttoptr i64 %14 to i32*, !insn.addr !136
  %16 = load i32, i32* %15, align 4, !insn.addr !136
  %17 = add i64 %11, 8, !insn.addr !137
  %18 = inttoptr i64 %17 to i32*, !insn.addr !137
  store i32 %16, i32* %18, align 4, !insn.addr !137
  %19 = load i32, i32* %7, align 8, !insn.addr !138
  %20 = load i32, i32* %9, align 4, !insn.addr !139
  %21 = mul i32 %19, 3, !insn.addr !140
  %22 = mul i32 %21, %20, !insn.addr !141
  %23 = call i64* @malloc(i32 %22), !insn.addr !142
  %24 = ptrtoint i64* %23 to i64, !insn.addr !142
  %25 = add i64 %11, 16, !insn.addr !143
  %26 = inttoptr i64 %25 to i64*, !insn.addr !143
  store i64 %24, i64* %26, align 8, !insn.addr !143
  %27 = icmp eq i64* %23, null, !insn.addr !144
  %28 = icmp eq i1 %27, false, !insn.addr !145
  br i1 %28, label %dec_label_pc_19c2.preheader, label %dec_label_pc_1770, !insn.addr !145

dec_label_pc_19c2.preheader:                      ; preds = %dec_label_pc_170c
  %29 = load i32, i32* %9, align 4, !insn.addr !146
  %30 = icmp eq i32 %29, 0, !insn.addr !147
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !147
  br i1 %30, label %dec_label_pc_19d6, label %dec_label_pc_19af.preheader.lr.ph, !insn.addr !147

dec_label_pc_19af.preheader.lr.ph:                ; preds = %dec_label_pc_19c2.preheader
  %31 = add i64 %arg1, 16
  %32 = inttoptr i64 %31 to i64*
  %.pre = load i32, i32* %7, align 8
  store i32 %29, i32* %.reg2mem36
  store i32 %.pre, i32* %.reg2mem38
  store i32 %.pre, i32* %.reg2mem40
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_19af.preheader

dec_label_pc_1770:                                ; preds = %dec_label_pc_170c
  call void @perror(i8* getelementptr inbounds ([52 x i8], [52 x i8]* @global_var_20f0, i64 0, i64 0)), !insn.addr !148
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !149
  br label %dec_label_pc_19d6, !insn.addr !149

dec_label_pc_17a1:                                ; preds = %dec_label_pc_19af.preheader, %dec_label_pc_18ce
  %storemerge29.reload = load i32, i32* %storemerge29.reg2mem
  %.reload27 = load i32, i32* %.reg2mem26
  %.reload = load i32, i32* %.reg2mem, !insn.addr !150
  %33 = mul i32 %.reload27, %storemerge10.reload, !insn.addr !151
  %34 = add i32 %33, %storemerge29.reload, !insn.addr !152
  %35 = mul i32 %.reload, %.pre16
  %36 = zext i32 %35 to i64
  %37 = sext i32 %34 to i64, !insn.addr !153
  %38 = icmp slt i64 %37, %36, !insn.addr !153
  br i1 %38, label %dec_label_pc_17de.lr.ph, label %dec_label_pc_17a1.dec_label_pc_18ce_crit_edge, !insn.addr !153

dec_label_pc_17a1.dec_label_pc_18ce_crit_edge:    ; preds = %dec_label_pc_17a1
  %.pre17 = mul i32 %.reload, %storemerge10.reload, !insn.addr !154
  %.pre19 = add i32 %storemerge29.reload, %.pre17, !insn.addr !155
  %.pre21 = sext i32 %.pre19 to i64, !insn.addr !156
  %.pre23 = mul nsw i64 %.pre21, 3, !insn.addr !157
  store i64 %.pre23, i64* %.pre-phi24.reg2mem
  store i32 0, i32* %stack_var_-20.0.lcssa.reg2mem
  br label %dec_label_pc_18ce

dec_label_pc_17de.lr.ph:                          ; preds = %dec_label_pc_17a1
  %39 = load i64, i64* %32, align 8, !insn.addr !158
  %40 = mul i32 %.reload, %storemerge10.reload
  %41 = add i32 %storemerge29.reload, %40
  %42 = sext i32 %41 to i64
  %43 = mul nsw i64 %42, 3
  %44 = add i64 %39, %43, !insn.addr !159
  %45 = inttoptr i64 %44 to i8*, !insn.addr !160
  %46 = load i8, i8* %45, align 1, !insn.addr !160
  %47 = add i64 %44, 1
  %48 = inttoptr i64 %47 to i8*
  %49 = add i64 %44, 2
  %50 = inttoptr i64 %49 to i8*
  store i64 %37, i64* %.reg2mem28
  store i32 %34, i32* %storemerge35.reg2mem
  store i32 0, i32* %stack_var_-20.04.reg2mem
  br label %dec_label_pc_17de

dec_label_pc_17be:                                ; preds = %dec_label_pc_187c
  %storemerge35.reload = load i32, i32* %storemerge35.reg2mem
  %51 = add i32 %stack_var_-20.04.reload, 1, !insn.addr !161
  %52 = add i32 %storemerge35.reload, 1, !insn.addr !162
  %53 = sext i32 %52 to i64, !insn.addr !153
  %54 = icmp slt i64 %53, %36, !insn.addr !153
  store i64 %53, i64* %.reg2mem28, !insn.addr !153
  store i32 %52, i32* %storemerge35.reg2mem, !insn.addr !153
  store i32 %51, i32* %stack_var_-20.04.reg2mem, !insn.addr !153
  store i64 %43, i64* %.pre-phi24.reg2mem, !insn.addr !153
  store i32 %51, i32* %stack_var_-20.0.lcssa.reg2mem, !insn.addr !153
  br i1 %54, label %dec_label_pc_17de, label %dec_label_pc_18ce, !insn.addr !153

dec_label_pc_17de:                                ; preds = %dec_label_pc_17de.lr.ph, %dec_label_pc_17be
  %stack_var_-20.04.reload = load i32, i32* %stack_var_-20.04.reg2mem
  %.reload29 = load i64, i64* %.reg2mem28
  %55 = mul nsw i64 %.reload29, 3, !insn.addr !163
  %56 = add i64 %55, %39, !insn.addr !164
  %57 = inttoptr i64 %56 to i8*, !insn.addr !165
  %58 = load i8, i8* %57, align 1, !insn.addr !165
  %59 = icmp eq i8 %58, %46, !insn.addr !166
  %60 = icmp eq i1 %59, false, !insn.addr !167
  store i64 %43, i64* %.pre-phi24.reg2mem, !insn.addr !167
  store i32 %stack_var_-20.04.reload, i32* %stack_var_-20.0.lcssa.reg2mem, !insn.addr !167
  br i1 %60, label %dec_label_pc_18ce, label %dec_label_pc_182e, !insn.addr !167

dec_label_pc_182e:                                ; preds = %dec_label_pc_17de
  %61 = add i64 %56, 1, !insn.addr !168
  %62 = inttoptr i64 %61 to i8*, !insn.addr !168
  %63 = load i8, i8* %62, align 1, !insn.addr !168
  %64 = load i8, i8* %48, align 1, !insn.addr !169
  %65 = icmp eq i8 %63, %64, !insn.addr !170
  %66 = icmp eq i1 %65, false, !insn.addr !171
  store i64 %43, i64* %.pre-phi24.reg2mem, !insn.addr !171
  store i32 %stack_var_-20.04.reload, i32* %stack_var_-20.0.lcssa.reg2mem, !insn.addr !171
  br i1 %66, label %dec_label_pc_18ce, label %dec_label_pc_187c, !insn.addr !171

dec_label_pc_187c:                                ; preds = %dec_label_pc_182e
  %67 = add i64 %56, 2, !insn.addr !172
  %68 = inttoptr i64 %67 to i8*, !insn.addr !172
  %69 = load i8, i8* %68, align 1, !insn.addr !172
  %70 = load i8, i8* %50, align 1, !insn.addr !173
  %71 = icmp eq i8 %69, %70, !insn.addr !174
  store i64 %43, i64* %.pre-phi24.reg2mem, !insn.addr !175
  store i32 %stack_var_-20.04.reload, i32* %stack_var_-20.0.lcssa.reg2mem, !insn.addr !175
  br i1 %71, label %dec_label_pc_17be, label %dec_label_pc_18ce, !insn.addr !175

dec_label_pc_18ce:                                ; preds = %dec_label_pc_17de, %dec_label_pc_182e, %dec_label_pc_187c, %dec_label_pc_17be, %dec_label_pc_17a1.dec_label_pc_18ce_crit_edge
  %stack_var_-20.0.lcssa.reload = load i32, i32* %stack_var_-20.0.lcssa.reg2mem
  %.pre-phi24.reload = load i64, i64* %.pre-phi24.reg2mem
  %72 = load i64, i64* %26, align 8, !insn.addr !176
  %73 = add i64 %72, %.pre-phi24.reload, !insn.addr !177
  %74 = trunc i32 %stack_var_-20.0.lcssa.reload to i8, !insn.addr !178
  %75 = inttoptr i64 %73 to i8*, !insn.addr !178
  store i8 %74, i8* %75, align 1, !insn.addr !178
  %76 = load i64, i64* %32, align 8, !insn.addr !179
  %77 = load i32, i32* %7, align 8, !insn.addr !180
  %78 = mul i32 %77, %storemerge10.reload, !insn.addr !181
  %79 = add i32 %78, %storemerge29.reload, !insn.addr !182
  %80 = sext i32 %79 to i64, !insn.addr !183
  %81 = mul nsw i64 %80, 3, !insn.addr !184
  %82 = add i64 %81, %76, !insn.addr !185
  %83 = load i64, i64* %26, align 8, !insn.addr !186
  %84 = inttoptr i64 %82 to i8*, !insn.addr !187
  %85 = load i8, i8* %84, align 1, !insn.addr !187
  %86 = add i64 %83, 1, !insn.addr !188
  %87 = add i64 %86, %81, !insn.addr !189
  %88 = inttoptr i64 %87 to i8*, !insn.addr !189
  store i8 %85, i8* %88, align 1, !insn.addr !189
  %89 = load i64, i64* %32, align 8, !insn.addr !190
  %90 = load i32, i32* %7, align 8, !insn.addr !191
  %91 = mul i32 %90, %storemerge10.reload, !insn.addr !192
  %92 = add i32 %91, %storemerge29.reload, !insn.addr !193
  %93 = sext i32 %92 to i64, !insn.addr !194
  %94 = mul nsw i64 %93, 3, !insn.addr !195
  %95 = add i64 %94, %89, !insn.addr !196
  %96 = load i64, i64* %26, align 8, !insn.addr !197
  %97 = inttoptr i64 %95 to i8*, !insn.addr !198
  %98 = load i8, i8* %97, align 1, !insn.addr !198
  %99 = add i64 %96, 2, !insn.addr !199
  %100 = add i64 %99, %94, !insn.addr !200
  %101 = inttoptr i64 %100 to i8*, !insn.addr !200
  store i8 %98, i8* %101, align 1, !insn.addr !200
  %102 = add i32 %stack_var_-20.0.lcssa.reload, %storemerge29.reload, !insn.addr !201
  %103 = load i32, i32* %7, align 8, !insn.addr !202
  %104 = zext i32 %103 to i64, !insn.addr !202
  %105 = sext i32 %102 to i64, !insn.addr !203
  %106 = icmp slt i64 %105, %104, !insn.addr !203
  store i32 %103, i32* %.reg2mem, !insn.addr !203
  store i32 %103, i32* %.reg2mem26, !insn.addr !203
  store i32 %102, i32* %storemerge29.reg2mem, !insn.addr !203
  br i1 %106, label %dec_label_pc_17a1, label %dec_label_pc_19af.dec_label_pc_19be_crit_edge, !insn.addr !203

dec_label_pc_19af.dec_label_pc_19be_crit_edge:    ; preds = %dec_label_pc_18ce
  %.pre15 = load i32, i32* %9, align 4
  store i32 %.pre15, i32* %.reg2mem30
  store i32 %103, i32* %.reg2mem32
  store i32 %103, i32* %.reg2mem34
  br label %dec_label_pc_19be

dec_label_pc_19be:                                ; preds = %dec_label_pc_19af.preheader, %dec_label_pc_19af.dec_label_pc_19be_crit_edge
  %.reload35 = load i32, i32* %.reg2mem34
  %.reload33 = load i32, i32* %.reg2mem32
  %.reload31 = load i32, i32* %.reg2mem30, !insn.addr !146
  %107 = zext i32 %.reload31 to i64, !insn.addr !146
  %108 = sext i32 %.pre16 to i64, !insn.addr !147
  %109 = icmp slt i64 %108, %107, !insn.addr !147
  store i32 %.reload31, i32* %.reg2mem36, !insn.addr !147
  store i32 %.reload33, i32* %.reg2mem38, !insn.addr !147
  store i32 %.reload35, i32* %.reg2mem40, !insn.addr !147
  store i32 %.pre16, i32* %storemerge10.reg2mem, !insn.addr !147
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !147
  br i1 %109, label %dec_label_pc_19af.preheader, label %dec_label_pc_19d6, !insn.addr !147

dec_label_pc_19af.preheader:                      ; preds = %dec_label_pc_19af.preheader.lr.ph, %dec_label_pc_19be
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  %.reload41 = load i32, i32* %.reg2mem40, !insn.addr !202
  %.reload39 = load i32, i32* %.reg2mem38
  %.reload37 = load i32, i32* %.reg2mem36
  %110 = icmp eq i32 %.reload41, 0, !insn.addr !203
  %.pre16 = add i32 %storemerge10.reload, 1
  store i32 %.reload39, i32* %.reg2mem, !insn.addr !203
  store i32 %.reload41, i32* %.reg2mem26, !insn.addr !203
  store i32 0, i32* %storemerge29.reg2mem, !insn.addr !203
  store i32 %.reload37, i32* %.reg2mem30, !insn.addr !203
  store i32 %.reload39, i32* %.reg2mem32, !insn.addr !203
  store i32 0, i32* %.reg2mem34, !insn.addr !203
  br i1 %110, label %dec_label_pc_19be, label %dec_label_pc_17a1, !insn.addr !203

dec_label_pc_19d6:                                ; preds = %dec_label_pc_19be, %dec_label_pc_19c2.preheader, %dec_label_pc_1770, %dec_label_pc_16f3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !204

; uselistorder directives
  uselistorder i32 %.pre16, { 1, 2, 0 }
  uselistorder i32 %.reload39, { 1, 0 }
  uselistorder i32 %.reload41, { 1, 0 }
  uselistorder i64 %94, { 1, 0 }
  uselistorder i64 %81, { 1, 0 }
  uselistorder i32 %stack_var_-20.0.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-20.04.reload, { 2, 1, 0, 3 }
  uselistorder i64 %43, { 2, 1, 0, 3, 4 }
  uselistorder i64 %39, { 1, 0 }
  uselistorder i32 %.reload, { 2, 1, 0 }
  uselistorder i32 %storemerge29.reload, { 5, 4, 3, 2, 1, 0 }
  uselistorder i64* %32, { 1, 0, 2 }
  uselistorder i32* %7, { 3, 1, 2, 0, 4 }
  uselistorder i64* %2, { 0, 2, 1 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem26, { 1, 2, 0 }
  uselistorder i32* %storemerge29.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge35.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.pre-phi24.reg2mem, { 0, 3, 2, 1, 4, 5 }
  uselistorder i32* %stack_var_-20.0.lcssa.reg2mem, { 0, 3, 2, 1, 4, 5 }
  uselistorder i32* %.reg2mem30, { 1, 0, 2 }
  uselistorder i32* %.reg2mem32, { 1, 0, 2 }
  uselistorder i32* %.reg2mem34, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 4, 2, 3 }
  uselistorder label %dec_label_pc_19d6, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_19af.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_18ce, { 2, 1, 0, 3, 4 }
  uselistorder label %dec_label_pc_17de, { 1, 0 }
}

define i64 @decompress_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_19d8:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !205
  %storemerge7.reg2mem = alloca i32, !insn.addr !205
  %.reg2mem37 = alloca i32, !insn.addr !205
  %.reg2mem35 = alloca i32, !insn.addr !205
  %.reg2mem33 = alloca i32, !insn.addr !205
  %.reg2mem31 = alloca i32, !insn.addr !205
  %.reg2mem29 = alloca i32, !insn.addr !205
  %.reg2mem27 = alloca i32, !insn.addr !205
  %.reg2mem25 = alloca i32, !insn.addr !205
  %.reg2mem23 = alloca i32, !insn.addr !205
  %.reg2mem21 = alloca i32, !insn.addr !205
  %storemerge34.reg2mem = alloca i32, !insn.addr !205
  %.reg2mem19 = alloca i64, !insn.addr !205
  %.reg2mem17 = alloca i32, !insn.addr !205
  %storemerge25.reg2mem = alloca i32, !insn.addr !205
  %.reg2mem15 = alloca i32, !insn.addr !205
  %.reg2mem13 = alloca i32, !insn.addr !205
  %.reg2mem = alloca i32, !insn.addr !205
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = call i64* @malloc(i32 24), !insn.addr !206
  %3 = icmp eq i64* %2, null, !insn.addr !207
  %4 = icmp eq i1 %3, false, !insn.addr !208
  br i1 %4, label %dec_label_pc_1a16, label %dec_label_pc_19fd, !insn.addr !208

dec_label_pc_19fd:                                ; preds = %dec_label_pc_19d8
  call void @perror(i8* getelementptr inbounds ([49 x i8], [49 x i8]* @global_var_2128, i64 0, i64 0)), !insn.addr !209
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !210
  br label %dec_label_pc_1c39, !insn.addr !210

dec_label_pc_1a16:                                ; preds = %dec_label_pc_19d8
  %5 = bitcast i64* %2 to i32*
  %6 = trunc i64 %1 to i32
  store i32 %6, i32* %5, align 4, !insn.addr !211
  %7 = add i64 %arg1, 4, !insn.addr !212
  %8 = inttoptr i64 %7 to i32*, !insn.addr !212
  %9 = load i32, i32* %8, align 4, !insn.addr !212
  %10 = ptrtoint i64* %2 to i64, !insn.addr !213
  %11 = add i64 %10, 4, !insn.addr !214
  %12 = inttoptr i64 %11 to i32*, !insn.addr !214
  store i32 %9, i32* %12, align 4, !insn.addr !214
  %13 = add i64 %arg1, 8, !insn.addr !215
  %14 = inttoptr i64 %13 to i32*, !insn.addr !215
  %15 = load i32, i32* %14, align 4, !insn.addr !215
  %16 = add i64 %10, 8, !insn.addr !216
  %17 = inttoptr i64 %16 to i32*, !insn.addr !216
  store i32 %15, i32* %17, align 4, !insn.addr !216
  %18 = load i32, i32* %5, align 4, !insn.addr !217
  %19 = load i32, i32* %12, align 4, !insn.addr !218
  %20 = mul i32 %18, 3, !insn.addr !219
  %21 = mul i32 %20, %19, !insn.addr !220
  %22 = call i64* @malloc(i32 %21), !insn.addr !221
  %23 = ptrtoint i64* %22 to i64, !insn.addr !221
  %24 = add i64 %10, 16, !insn.addr !222
  %25 = inttoptr i64 %24 to i64*, !insn.addr !222
  store i64 %23, i64* %25, align 8, !insn.addr !222
  %26 = icmp eq i64* %22, null, !insn.addr !223
  %27 = icmp eq i1 %26, false, !insn.addr !224
  br i1 %27, label %dec_label_pc_1c25.preheader, label %dec_label_pc_1a7a, !insn.addr !224

dec_label_pc_1c25.preheader:                      ; preds = %dec_label_pc_1a16
  %28 = load i32, i32* %8, align 4, !insn.addr !225
  %29 = icmp eq i32 %28, 0, !insn.addr !226
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !226
  br i1 %29, label %dec_label_pc_1c39, label %dec_label_pc_1c12.preheader.lr.ph, !insn.addr !226

dec_label_pc_1c12.preheader.lr.ph:                ; preds = %dec_label_pc_1c25.preheader
  %30 = bitcast i64* %rdi to i32*
  %31 = add i64 %arg1, 16
  %32 = inttoptr i64 %31 to i64*
  %.pre = load i32, i32* %30, align 8
  store i32 %28, i32* %.reg2mem31
  store i32 %.pre, i32* %.reg2mem33
  store i32 %.pre, i32* %.reg2mem35
  store i32 %.pre, i32* %.reg2mem37
  store i32 0, i32* %storemerge7.reg2mem
  br label %dec_label_pc_1c12.preheader

dec_label_pc_1a7a:                                ; preds = %dec_label_pc_1a16
  call void @perror(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @global_var_2160, i64 0, i64 0)), !insn.addr !227
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !228
  br label %dec_label_pc_1c39, !insn.addr !228

dec_label_pc_1aab:                                ; preds = %dec_label_pc_1c12.preheader, %dec_label_pc_1c0e
  %storemerge25.reload = load i32, i32* %storemerge25.reg2mem
  %.reload16 = load i32, i32* %.reg2mem15
  %.reload14 = load i32, i32* %.reg2mem13
  %.reload = load i32, i32* %.reg2mem
  %33 = load i64, i64* %32, align 8, !insn.addr !229
  %34 = mul i32 %.reload16, %storemerge7.reload, !insn.addr !230
  %35 = add i32 %34, %storemerge25.reload, !insn.addr !231
  %36 = sext i32 %35 to i64, !insn.addr !232
  %37 = mul nsw i64 %36, 3, !insn.addr !233
  %38 = add i64 %37, %33, !insn.addr !234
  %39 = inttoptr i64 %38 to i8*, !insn.addr !235
  %40 = load i8, i8* %39, align 1, !insn.addr !235
  %41 = zext i8 %40 to i32, !insn.addr !236
  %42 = icmp eq i8 %40, 0, !insn.addr !237
  store i32 %.reload14, i32* %.reg2mem17, !insn.addr !237
  store i64 %33, i64* %.reg2mem19, !insn.addr !237
  store i32 0, i32* %storemerge34.reg2mem, !insn.addr !237
  store i32 %.reload, i32* %.reg2mem21, !insn.addr !237
  br i1 %42, label %dec_label_pc_1c0e, label %dec_label_pc_1ae8, !insn.addr !237

dec_label_pc_1ae8:                                ; preds = %dec_label_pc_1aab, %dec_label_pc_1ae8.dec_label_pc_1ae8_crit_edge
  %storemerge34.reload = load i32, i32* %storemerge34.reg2mem
  %.reload20 = load i64, i64* %.reg2mem19, !insn.addr !238
  %.reload18 = load i32, i32* %.reg2mem17, !insn.addr !239
  %43 = mul i32 %.reload18, %storemerge7.reload, !insn.addr !240
  %44 = add i32 %43, %storemerge25.reload, !insn.addr !241
  %45 = sext i32 %44 to i64, !insn.addr !242
  %46 = mul nsw i64 %45, 3, !insn.addr !243
  %47 = load i64, i64* %25, align 8, !insn.addr !244
  %48 = load i32, i32* %5, align 4, !insn.addr !245
  %49 = mul i32 %48, %storemerge7.reload, !insn.addr !246
  %50 = add i32 %storemerge34.reload, %storemerge25.reload
  %51 = add i32 %49, %50, !insn.addr !247
  %52 = sext i32 %51 to i64, !insn.addr !248
  %53 = mul nsw i64 %52, 3, !insn.addr !249
  %54 = add i64 %53, %47, !insn.addr !250
  %55 = add i64 %.reload20, 1, !insn.addr !251
  %56 = add i64 %55, %46, !insn.addr !252
  %57 = inttoptr i64 %56 to i8*, !insn.addr !252
  %58 = load i8, i8* %57, align 1, !insn.addr !252
  %59 = inttoptr i64 %54 to i8*, !insn.addr !253
  store i8 %58, i8* %59, align 1, !insn.addr !253
  %60 = load i64, i64* %32, align 8, !insn.addr !254
  %61 = load i32, i32* %30, align 8, !insn.addr !255
  %62 = mul i32 %61, %storemerge7.reload, !insn.addr !256
  %63 = add i32 %62, %storemerge25.reload, !insn.addr !257
  %64 = sext i32 %63 to i64, !insn.addr !258
  %65 = mul nsw i64 %64, 3, !insn.addr !259
  %66 = load i64, i64* %25, align 8, !insn.addr !260
  %67 = load i32, i32* %5, align 4, !insn.addr !261
  %68 = mul i32 %67, %storemerge7.reload, !insn.addr !262
  %69 = add i32 %68, %50, !insn.addr !263
  %70 = sext i32 %69 to i64, !insn.addr !264
  %71 = mul nsw i64 %70, 3, !insn.addr !265
  %72 = add i64 %60, 2, !insn.addr !266
  %73 = add i64 %72, %65, !insn.addr !267
  %74 = inttoptr i64 %73 to i8*, !insn.addr !267
  %75 = load i8, i8* %74, align 1, !insn.addr !267
  %76 = add i64 %66, 1, !insn.addr !268
  %77 = add i64 %76, %71, !insn.addr !269
  %78 = inttoptr i64 %77 to i8*, !insn.addr !269
  store i8 %75, i8* %78, align 1, !insn.addr !269
  %79 = load i64, i64* %32, align 8, !insn.addr !270
  %80 = load i32, i32* %30, align 8, !insn.addr !271
  %81 = mul i32 %80, %storemerge7.reload, !insn.addr !272
  %82 = add i32 %81, %storemerge25.reload, !insn.addr !273
  %83 = sext i32 %82 to i64, !insn.addr !274
  %84 = mul nsw i64 %83, 3, !insn.addr !275
  %85 = load i64, i64* %25, align 8, !insn.addr !276
  %86 = load i32, i32* %5, align 4, !insn.addr !277
  %87 = mul i32 %86, %storemerge7.reload, !insn.addr !278
  %88 = add i32 %87, %50, !insn.addr !279
  %89 = sext i32 %88 to i64, !insn.addr !280
  %90 = mul nsw i64 %89, 3, !insn.addr !281
  %91 = add i64 %79, 2, !insn.addr !282
  %92 = add i64 %91, %84, !insn.addr !283
  %93 = inttoptr i64 %92 to i8*, !insn.addr !283
  %94 = load i8, i8* %93, align 1, !insn.addr !283
  %95 = add i64 %85, 2, !insn.addr !284
  %96 = add i64 %95, %90, !insn.addr !285
  %97 = inttoptr i64 %96 to i8*, !insn.addr !285
  store i8 %94, i8* %97, align 1, !insn.addr !285
  %98 = add nuw nsw i32 %storemerge34.reload, 1, !insn.addr !286
  %exitcond = icmp eq i32 %98, %41
  br i1 %exitcond, label %dec_label_pc_1c02.dec_label_pc_1c0e_crit_edge, label %dec_label_pc_1ae8.dec_label_pc_1ae8_crit_edge, !insn.addr !237

dec_label_pc_1ae8.dec_label_pc_1ae8_crit_edge:    ; preds = %dec_label_pc_1ae8
  %.pre9 = load i64, i64* %32, align 8
  %.pre10 = load i32, i32* %30, align 8
  store i32 %.pre10, i32* %.reg2mem17
  store i64 %.pre9, i64* %.reg2mem19
  store i32 %98, i32* %storemerge34.reg2mem
  br label %dec_label_pc_1ae8

dec_label_pc_1c02.dec_label_pc_1c0e_crit_edge:    ; preds = %dec_label_pc_1ae8
  %.pre11 = load i32, i32* %30, align 8
  store i32 %.pre11, i32* %.reg2mem21
  br label %dec_label_pc_1c0e

dec_label_pc_1c0e:                                ; preds = %dec_label_pc_1aab, %dec_label_pc_1c02.dec_label_pc_1c0e_crit_edge
  %.reload22 = load i32, i32* %.reg2mem21, !insn.addr !287
  %99 = add i32 %storemerge25.reload, 1, !insn.addr !288
  %100 = zext i32 %.reload22 to i64, !insn.addr !287
  %101 = sext i32 %99 to i64, !insn.addr !289
  %102 = icmp slt i64 %101, %100, !insn.addr !289
  store i32 %.reload22, i32* %.reg2mem, !insn.addr !289
  store i32 %.reload22, i32* %.reg2mem13, !insn.addr !289
  store i32 %.reload22, i32* %.reg2mem15, !insn.addr !289
  store i32 %99, i32* %storemerge25.reg2mem, !insn.addr !289
  br i1 %102, label %dec_label_pc_1aab, label %dec_label_pc_1c12.dec_label_pc_1c21_crit_edge, !insn.addr !289

dec_label_pc_1c12.dec_label_pc_1c21_crit_edge:    ; preds = %dec_label_pc_1c0e
  %.pre12 = load i32, i32* %8, align 4
  store i32 %.pre12, i32* %.reg2mem23
  store i32 %.reload22, i32* %.reg2mem25
  store i32 %.reload22, i32* %.reg2mem27
  store i32 %.reload22, i32* %.reg2mem29
  br label %dec_label_pc_1c21

dec_label_pc_1c21:                                ; preds = %dec_label_pc_1c12.preheader, %dec_label_pc_1c12.dec_label_pc_1c21_crit_edge
  %.reload30 = load i32, i32* %.reg2mem29
  %.reload28 = load i32, i32* %.reg2mem27
  %.reload26 = load i32, i32* %.reg2mem25
  %.reload24 = load i32, i32* %.reg2mem23, !insn.addr !225
  %103 = add i32 %storemerge7.reload, 1, !insn.addr !290
  %104 = zext i32 %.reload24 to i64, !insn.addr !225
  %105 = sext i32 %103 to i64, !insn.addr !226
  %106 = icmp slt i64 %105, %104, !insn.addr !226
  store i32 %.reload24, i32* %.reg2mem31, !insn.addr !226
  store i32 %.reload26, i32* %.reg2mem33, !insn.addr !226
  store i32 %.reload28, i32* %.reg2mem35, !insn.addr !226
  store i32 %.reload30, i32* %.reg2mem37, !insn.addr !226
  store i32 %103, i32* %storemerge7.reg2mem, !insn.addr !226
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !226
  br i1 %106, label %dec_label_pc_1c12.preheader, label %dec_label_pc_1c39, !insn.addr !226

dec_label_pc_1c12.preheader:                      ; preds = %dec_label_pc_1c12.preheader.lr.ph, %dec_label_pc_1c21
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  %.reload38 = load i32, i32* %.reg2mem37, !insn.addr !287
  %.reload36 = load i32, i32* %.reg2mem35
  %.reload34 = load i32, i32* %.reg2mem33
  %.reload32 = load i32, i32* %.reg2mem31
  %107 = icmp eq i32 %.reload38, 0, !insn.addr !289
  store i32 %.reload34, i32* %.reg2mem, !insn.addr !289
  store i32 %.reload36, i32* %.reg2mem13, !insn.addr !289
  store i32 %.reload38, i32* %.reg2mem15, !insn.addr !289
  store i32 0, i32* %storemerge25.reg2mem, !insn.addr !289
  store i32 %.reload32, i32* %.reg2mem23, !insn.addr !289
  store i32 %.reload34, i32* %.reg2mem25, !insn.addr !289
  store i32 %.reload36, i32* %.reg2mem27, !insn.addr !289
  store i32 0, i32* %.reg2mem29, !insn.addr !289
  br i1 %107, label %dec_label_pc_1c21, label %dec_label_pc_1aab, !insn.addr !289

dec_label_pc_1c39:                                ; preds = %dec_label_pc_1c21, %dec_label_pc_1c25.preheader, %dec_label_pc_1a7a, %dec_label_pc_19fd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !291

; uselistorder directives
  uselistorder i32 %.reload34, { 1, 0 }
  uselistorder i32 %.reload36, { 1, 0 }
  uselistorder i32 %.reload38, { 1, 0 }
  uselistorder i32 %storemerge7.reload, { 1, 2, 3, 4, 5, 6, 7, 0 }
  uselistorder i32 %.reload22, { 0, 1, 2, 6, 5, 4, 3 }
  uselistorder i32 %storemerge25.reload, { 1, 5, 4, 3, 2, 0 }
  uselistorder i32* %30, { 0, 1, 3, 4, 2 }
  uselistorder i64* %2, { 0, 2, 1 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem13, { 1, 2, 0 }
  uselistorder i32* %.reg2mem15, { 1, 2, 0 }
  uselistorder i32* %storemerge25.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem17, { 2, 0, 1 }
  uselistorder i64* %.reg2mem19, { 2, 0, 1 }
  uselistorder i32* %storemerge34.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem23, { 2, 0, 1 }
  uselistorder i32* %.reg2mem25, { 2, 0, 1 }
  uselistorder i32* %.reg2mem27, { 2, 0, 1 }
  uselistorder i32* %.reg2mem29, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 4, 2, 3 }
  uselistorder i64 2, { 0, 1, 2, 3, 7, 6, 4, 5 }
  uselistorder i64 3, { 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 10, 0, 12, 13 }
  uselistorder i32 0, { 1, 3, 15, 2, 0, 16, 5, 8, 17, 7, 6, 4, 18, 10, 11, 19, 9, 20, 13, 14, 21, 12, 22 }
  uselistorder i32 3, { 0, 1, 3, 2 }
  uselistorder i64* null, { 0, 3, 1, 4, 2, 5 }
  uselistorder i64* (i32)* @malloc, { 1, 5, 3, 4, 2, 0, 6 }
  uselistorder i32 24, { 1, 2, 3, 0, 4 }
  uselistorder label %dec_label_pc_1c39, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1c12.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1c0e, { 1, 0 }
  uselistorder label %dec_label_pc_1ae8, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1c3b:
  %rax.0.reg2mem = alloca i64, !insn.addr !292
  %0 = call i64 @load_ppm(i64 ptrtoint ([12 x i8]* @global_var_2196 to i64)), !insn.addr !293
  %1 = icmp eq i64 %0, 0, !insn.addr !294
  %2 = icmp eq i1 %1, false, !insn.addr !295
  br i1 %2, label %dec_label_pc_1c7a, label %dec_label_pc_1c61, !insn.addr !295

dec_label_pc_1c61:                                ; preds = %dec_label_pc_1c3b
  call void @perror(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_21a2, i64 0, i64 0)), !insn.addr !296
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !297
  br label %dec_label_pc_1d5c, !insn.addr !297

dec_label_pc_1c7a:                                ; preds = %dec_label_pc_1c3b
  %3 = call i64 @compress_image(i64 %0), !insn.addr !298
  %4 = icmp eq i64 %3, 0, !insn.addr !299
  %5 = icmp eq i1 %4, false, !insn.addr !300
  br i1 %5, label %dec_label_pc_1caa, label %dec_label_pc_1c91, !insn.addr !300

dec_label_pc_1c91:                                ; preds = %dec_label_pc_1c7a
  call void @perror(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_21b7, i64 0, i64 0)), !insn.addr !301
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !302
  br label %dec_label_pc_1d5c, !insn.addr !302

dec_label_pc_1caa:                                ; preds = %dec_label_pc_1c7a
  %6 = call i64 @save_ppm(i64 ptrtoint ([23 x i8]* @global_var_21d0 to i64), i64 %3), !insn.addr !303
  %7 = call i64 @decompress_image(i64 %3), !insn.addr !304
  %8 = icmp eq i64 %7, 0, !insn.addr !305
  %9 = icmp eq i1 %8, false, !insn.addr !306
  br i1 %9, label %dec_label_pc_1ced, label %dec_label_pc_1cd7, !insn.addr !306

dec_label_pc_1cd7:                                ; preds = %dec_label_pc_1caa
  call void @perror(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_21e7, i64 0, i64 0)), !insn.addr !307
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !308
  br label %dec_label_pc_1d5c, !insn.addr !308

dec_label_pc_1ced:                                ; preds = %dec_label_pc_1caa
  %10 = call i64 @save_ppm(i64 ptrtoint ([25 x i8]* @global_var_2202 to i64), i64 %7), !insn.addr !309
  %11 = add i64 %0, 16, !insn.addr !310
  %12 = inttoptr i64 %11 to i64*, !insn.addr !310
  %13 = load i64, i64* %12, align 8, !insn.addr !310
  %14 = inttoptr i64 %13 to i64*, !insn.addr !311
  call void @free(i64* %14), !insn.addr !311
  %15 = inttoptr i64 %0 to i64*, !insn.addr !312
  call void @free(i64* %15), !insn.addr !312
  %16 = add i64 %3, 16, !insn.addr !313
  %17 = inttoptr i64 %16 to i64*, !insn.addr !313
  %18 = load i64, i64* %17, align 8, !insn.addr !313
  %19 = inttoptr i64 %18 to i64*, !insn.addr !314
  call void @free(i64* %19), !insn.addr !314
  %20 = inttoptr i64 %3 to i64*, !insn.addr !315
  call void @free(i64* %20), !insn.addr !315
  %21 = add i64 %7, 16, !insn.addr !316
  %22 = inttoptr i64 %21 to i64*, !insn.addr !316
  %23 = load i64, i64* %22, align 8, !insn.addr !316
  %24 = inttoptr i64 %23 to i64*, !insn.addr !317
  call void @free(i64* %24), !insn.addr !317
  %25 = inttoptr i64 %7 to i64*, !insn.addr !318
  call void @free(i64* %25), !insn.addr !318
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !319
  br label %dec_label_pc_1d5c, !insn.addr !319

dec_label_pc_1d5c:                                ; preds = %dec_label_pc_1ced, %dec_label_pc_1cd7, %dec_label_pc_1c91, %dec_label_pc_1c61
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !320

; uselistorder directives
  uselistorder i64 %7, { 1, 0, 2, 3 }
  uselistorder i64 %3, { 1, 0, 3, 2, 4 }
  uselistorder i64 %0, { 1, 0, 2, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 3, 2, 5, 4, 6 }
  uselistorder i64 (i64, i64)* @save_ppm, { 1, 0 }
  uselistorder i64 1, { 2, 1, 0, 3, 4, 5, 9, 8, 6, 7 }
  uselistorder void (i8*)* @perror, { 10, 5, 0, 8, 1, 9, 6, 4, 7, 2, 3, 11 }
  uselistorder i1 false, { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 10, 12, 13, 14 }
  uselistorder i64 0, { 0, 10, 11, 41, 12, 13, 42, 14, 15, 43, 2, 16, 17, 1, 18, 19, 4, 20, 21, 3, 22, 23, 24, 25, 7, 26, 27, 28, 29, 30, 31, 32, 33, 6, 34, 35, 5, 36, 37, 38, 39, 44, 9, 8, 45, 40 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1d60:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !321

; uselistorder directives
  uselistorder i32 1, { 4, 5, 78, 77, 76, 74, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 3, 58, 79, 80, 73, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 2, 82, 81, 59, 60, 61, 62, 63, 64, 65, 66, 47, 46, 45, 44, 43, 42, 41, 40, 1, 84, 83, 67, 68, 69, 70, 71, 72, 56, 55, 54, 53, 52, 51, 50, 49, 48, 0, 75, 57 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @ungetc(i32, %_IO_FILE*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @getc(%_IO_FILE*) local_unnamed_addr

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
!34 = !{i64 4778}
!35 = !{i64 4787}
!36 = !{i64 4792}
!37 = !{i64 4804}
!38 = !{i64 4814}
!39 = !{i64 4824}
!40 = !{i64 4833}
!41 = !{i64 4838}
!42 = !{i64 4850}
!43 = !{i64 4860}
!44 = !{i64 4887}
!45 = !{i64 4899}
!46 = !{i64 4942}
!47 = !{i64 4946}
!48 = !{i64 4917}
!49 = !{i64 4922}
!50 = !{i64 4925}
!51 = !{i64 4934}
!52 = !{i64 4961}
!53 = !{i64 4970}
!54 = !{i64 4997}
!55 = !{i64 5006}
!56 = !{i64 5032}
!57 = !{i64 5041}
!58 = !{i64 5047}
!59 = !{i64 5050}
!60 = !{i64 5062}
!61 = !{i64 5068}
!62 = !{i64 5080}
!63 = !{i64 5092}
!64 = !{i64 5095}
!65 = !{i64 5348}
!66 = !{i64 5354}
!67 = !{i64 5107}
!68 = !{i64 5117}
!69 = !{i64 5152}
!70 = !{i64 5161}
!71 = !{i64 5170}
!72 = !{i64 5177}
!73 = !{i64 5186}
!74 = !{i64 5189}
!75 = !{i64 5212}
!76 = !{i64 5221}
!77 = !{i64 5240}
!78 = !{i64 5243}
!79 = !{i64 5264}
!80 = !{i64 5273}
!81 = !{i64 5292}
!82 = !{i64 5295}
!83 = !{i64 5316}
!84 = !{i64 5321}
!85 = !{i64 5329}
!86 = !{i64 5334}
!87 = !{i64 5340}
!88 = !{i64 5367}
!89 = !{i64 5372}
!90 = !{i64 5377}
!91 = !{i64 5378}
!92 = !{i64 5415}
!93 = !{i64 5424}
!94 = !{i64 5429}
!95 = !{i64 5441}
!96 = !{i64 5446}
!97 = !{i64 5478}
!98 = !{i64 5510}
!99 = !{i64 5519}
!100 = !{i64 5547}
!101 = !{i64 5556}
!102 = !{i64 5581}
!103 = !{i64 5812}
!104 = !{i64 5818}
!105 = !{i64 5616}
!106 = !{i64 5625}
!107 = !{i64 5634}
!108 = !{i64 5641}
!109 = !{i64 5650}
!110 = !{i64 5653}
!111 = !{i64 5676}
!112 = !{i64 5685}
!113 = !{i64 5704}
!114 = !{i64 5707}
!115 = !{i64 5728}
!116 = !{i64 5737}
!117 = !{i64 5756}
!118 = !{i64 5759}
!119 = !{i64 5780}
!120 = !{i64 5785}
!121 = !{i64 5798}
!122 = !{i64 5804}
!123 = !{i64 5793}
!124 = !{i64 5831}
!125 = !{i64 5837}
!126 = !{i64 5838}
!127 = !{i64 5859}
!128 = !{i64 5868}
!129 = !{i64 5873}
!130 = !{i64 5885}
!131 = !{i64 5895}
!132 = !{i64 5910}
!133 = !{i64 5916}
!134 = !{i64 5919}
!135 = !{i64 5923}
!136 = !{i64 5930}
!137 = !{i64 5937}
!138 = !{i64 5944}
!139 = !{i64 5950}
!140 = !{i64 5953}
!141 = !{i64 5965}
!142 = !{i64 5971}
!143 = !{i64 5983}
!144 = !{i64 5995}
!145 = !{i64 5998}
!146 = !{i64 6598}
!147 = !{i64 6604}
!148 = !{i64 6010}
!149 = !{i64 6020}
!150 = !{i64 6362}
!151 = !{i64 6062}
!152 = !{i64 6071}
!153 = !{i64 6104}
!154 = !{i64 6364}
!155 = !{i64 6373}
!156 = !{i64 6375}
!157 = !{i64 6384}
!158 = !{i64 6114}
!159 = !{i64 6176}
!160 = !{i64 6179}
!161 = !{i64 6078}
!162 = !{i64 6082}
!163 = !{i64 6130}
!164 = !{i64 6133}
!165 = !{i64 6136}
!166 = !{i64 6182}
!167 = !{i64 6184}
!168 = !{i64 6216}
!169 = !{i64 6260}
!170 = !{i64 6264}
!171 = !{i64 6266}
!172 = !{i64 6294}
!173 = !{i64 6338}
!174 = !{i64 6342}
!175 = !{i64 6344}
!176 = !{i64 6354}
!177 = !{i64 6387}
!178 = !{i64 6393}
!179 = !{i64 6399}
!180 = !{i64 6407}
!181 = !{i64 6409}
!182 = !{i64 6418}
!183 = !{i64 6420}
!184 = !{i64 6429}
!185 = !{i64 6432}
!186 = !{i64 6439}
!187 = !{i64 6476}
!188 = !{i64 6472}
!189 = !{i64 6479}
!190 = !{i64 6486}
!191 = !{i64 6494}
!192 = !{i64 6496}
!193 = !{i64 6505}
!194 = !{i64 6507}
!195 = !{i64 6516}
!196 = !{i64 6519}
!197 = !{i64 6526}
!198 = !{i64 6563}
!199 = !{i64 6559}
!200 = !{i64 6566}
!201 = !{i64 6572}
!202 = !{i64 6579}
!203 = !{i64 6584}
!204 = !{i64 6615}
!205 = !{i64 6616}
!206 = !{i64 6637}
!207 = !{i64 6646}
!208 = !{i64 6651}
!209 = !{i64 6663}
!210 = !{i64 6673}
!211 = !{i64 6688}
!212 = !{i64 6694}
!213 = !{i64 6697}
!214 = !{i64 6701}
!215 = !{i64 6708}
!216 = !{i64 6715}
!217 = !{i64 6722}
!218 = !{i64 6728}
!219 = !{i64 6731}
!220 = !{i64 6743}
!221 = !{i64 6749}
!222 = !{i64 6761}
!223 = !{i64 6773}
!224 = !{i64 6776}
!225 = !{i64 7209}
!226 = !{i64 7215}
!227 = !{i64 6788}
!228 = !{i64 6798}
!229 = !{i64 6831}
!230 = !{i64 6841}
!231 = !{i64 6850}
!232 = !{i64 6852}
!233 = !{i64 6861}
!234 = !{i64 6864}
!235 = !{i64 6867}
!236 = !{i64 6873}
!237 = !{i64 7176}
!238 = !{i64 6892}
!239 = !{i64 6900}
!240 = !{i64 6902}
!241 = !{i64 6911}
!242 = !{i64 6913}
!243 = !{i64 6922}
!244 = !{i64 6932}
!245 = !{i64 6940}
!246 = !{i64 6942}
!247 = !{i64 6956}
!248 = !{i64 6958}
!249 = !{i64 6967}
!250 = !{i64 6970}
!251 = !{i64 6925}
!252 = !{i64 6974}
!253 = !{i64 6978}
!254 = !{i64 6984}
!255 = !{i64 6992}
!256 = !{i64 6994}
!257 = !{i64 7003}
!258 = !{i64 7005}
!259 = !{i64 7014}
!260 = !{i64 7024}
!261 = !{i64 7032}
!262 = !{i64 7034}
!263 = !{i64 7048}
!264 = !{i64 7050}
!265 = !{i64 7059}
!266 = !{i64 7017}
!267 = !{i64 7066}
!268 = !{i64 7062}
!269 = !{i64 7070}
!270 = !{i64 7077}
!271 = !{i64 7085}
!272 = !{i64 7087}
!273 = !{i64 7096}
!274 = !{i64 7098}
!275 = !{i64 7107}
!276 = !{i64 7117}
!277 = !{i64 7125}
!278 = !{i64 7127}
!279 = !{i64 7141}
!280 = !{i64 7143}
!281 = !{i64 7152}
!282 = !{i64 7110}
!283 = !{i64 7159}
!284 = !{i64 7155}
!285 = !{i64 7163}
!286 = !{i64 7166}
!287 = !{i64 7190}
!288 = !{i64 7182}
!289 = !{i64 7195}
!290 = !{i64 7201}
!291 = !{i64 7226}
!292 = !{i64 7227}
!293 = !{i64 7249}
!294 = !{i64 7258}
!295 = !{i64 7263}
!296 = !{i64 7275}
!297 = !{i64 7285}
!298 = !{i64 7297}
!299 = !{i64 7306}
!300 = !{i64 7311}
!301 = !{i64 7323}
!302 = !{i64 7333}
!303 = !{i64 7355}
!304 = !{i64 7367}
!305 = !{i64 7376}
!306 = !{i64 7381}
!307 = !{i64 7393}
!308 = !{i64 7403}
!309 = !{i64 7422}
!310 = !{i64 7431}
!311 = !{i64 7438}
!312 = !{i64 7450}
!313 = !{i64 7459}
!314 = !{i64 7466}
!315 = !{i64 7478}
!316 = !{i64 7487}
!317 = !{i64 7494}
!318 = !{i64 7506}
!319 = !{i64 7511}
!320 = !{i64 7517}
!321 = !{i64 7532}
