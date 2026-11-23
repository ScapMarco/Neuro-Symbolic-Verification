source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [58 x i8] c"Usage: %s <disk_image_file> <start_sector> <num_sectors>\0A\00"
@global_var_2042 = constant [27 x i8] c"Example: %s /dev/sda 0 10\0A\00"
@global_var_205d = constant [26 x i8] c"Failed to open disk image\00"
@global_var_2077 = constant [26 x i8] c"Failed to allocate memory\00"
@global_var_2098 = constant [31 x i8] c"Failed to read from disk image\00"
@global_var_20b7 = constant [19 x i8] c"recovered_data.bin\00"
@global_var_20ca = constant [3 x i8] c"wb\00"
@global_var_20cd = constant [27 x i8] c"Failed to open output file\00"
@global_var_20e8 = constant [53 x i8] c"Data recovery successful. %ld bytes recovered to %s\0A\00"
@global_var_2120 = constant [49 x i8] c"Enter disk image file path (or 'exit' to quit): \00"
@global_var_2151 = constant [3 x i8] c"%s\00"
@global_var_2154 = constant [5 x i8] c"exit\00"
@global_var_2160 = constant [32 x i8] c"Enter start sector (0 to end): \00"
@global_var_2180 = constant [4 x i8] c"%ld\00"
@global_var_2188 = constant [35 x i8] c"Start sector must be non-negative.\00"
@global_var_21b0 = constant [37 x i8] c"Enter number of sectors to recover: \00"
@global_var_21d5 = constant [27 x i8] c"Invalid number of sectors.\00"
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

define void @function_1140(i64* %d) local_unnamed_addr {
dec_label_pc_1140:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1150(i64* %ptr) local_unnamed_addr {
dec_label_pc_1150:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1160(i8* %s) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1170(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1180() local_unnamed_addr {
dec_label_pc_1180:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_11a0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_11b0(i32 %fd, i32 %offset, i32 %whence) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @lseek(i32 %fd, i32 %offset, i32 %whence), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11c0(i32 %fd) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11d0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_11e0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64* @function_11f0(i32 %size) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define i32 @function_1200(i8* %nptr) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @atol(i8* %nptr), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i32 @function_1210(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define %_IO_FILE* @function_1220(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !20
  ret %_IO_FILE* %0, !insn.addr !20
}

define void @function_1230(i8* %s) local_unnamed_addr {
dec_label_pc_1230:
  call void @perror(i8* %s), !insn.addr !21
  ret void, !insn.addr !21
}

define i32 @function_1240(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !22
  ret i32 %0, !insn.addr !22
}

define i32 @function_1250(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !23
  ret i32 %0, !insn.addr !23
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1260:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !24
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !24
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !24
  %3 = call i32 @__libc_start_main(i64 5942, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !24
  %4 = call i64 @__asm_hlt(), !insn.addr !25
  unreachable, !insn.addr !25
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1290:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !26
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12c0:
  ret i64 0, !insn.addr !27
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1300:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  %3 = icmp eq i8 %2, 0, !insn.addr !28
  %4 = icmp eq i1 %3, false, !insn.addr !29
  br i1 %4, label %dec_label_pc_1338, label %dec_label_pc_130d, !insn.addr !29

dec_label_pc_130d:                                ; preds = %dec_label_pc_1300
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !30
  %6 = icmp eq i64 %5, 0, !insn.addr !30
  br i1 %6, label %dec_label_pc_1327, label %dec_label_pc_131b, !insn.addr !31

dec_label_pc_131b:                                ; preds = %dec_label_pc_130d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !32
  %8 = inttoptr i64 %7 to i64*, !insn.addr !33
  call void @__cxa_finalize(i64* %8), !insn.addr !33
  br label %dec_label_pc_1327, !insn.addr !33

dec_label_pc_1327:                                ; preds = %dec_label_pc_131b, %dec_label_pc_130d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !34
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !35
  ret i64 %9, !insn.addr !36

dec_label_pc_1338:                                ; preds = %dec_label_pc_1300
  ret i64 %1, !insn.addr !37
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1340:
  %0 = call i64 @register_tm_clones(), !insn.addr !38
  ret i64 %0, !insn.addr !38
}

define i64 @print_usage(i64 %arg1) local_unnamed_addr {
dec_label_pc_1349:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([58 x i8], [58 x i8]* @global_var_2008, i64 0, i64 0), i8* %0), !insn.addr !39
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2042, i64 0, i64 0), i8* %0), !insn.addr !40
  %3 = sext i32 %2 to i64, !insn.addr !40
  ret i64 %3, !insn.addr !41
}

define i64 @recover_data(i64* %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1392:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !44
  %2 = call i32 (i8*, i32, ...) @open(i8* %1, i32 0), !insn.addr !44
  %3 = icmp slt i32 %2, 0, !insn.addr !45
  %4 = icmp eq i1 %3, false, !insn.addr !46
  br i1 %4, label %dec_label_pc_1401, label %dec_label_pc_13ed, !insn.addr !46

dec_label_pc_13ed:                                ; preds = %dec_label_pc_1392
  call void @perror(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_205d, i64 0, i64 0)), !insn.addr !47
  br label %dec_label_pc_15b8, !insn.addr !48

dec_label_pc_1401:                                ; preds = %dec_label_pc_1392
  %.tr = trunc i64 %arg3 to i32
  %5 = mul i32 %.tr, 512, !insn.addr !49
  %6 = call i64* @malloc(i32 %5), !insn.addr !49
  %7 = icmp eq i64* %6, null, !insn.addr !50
  %8 = icmp eq i1 %7, false, !insn.addr !51
  br i1 %8, label %dec_label_pc_1446, label %dec_label_pc_1425, !insn.addr !51

dec_label_pc_1425:                                ; preds = %dec_label_pc_1401
  call void @perror(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2077, i64 0, i64 0)), !insn.addr !52
  %9 = call i32 @close(i32 %2), !insn.addr !53
  br label %dec_label_pc_15b8, !insn.addr !54

dec_label_pc_1446:                                ; preds = %dec_label_pc_1401
  %.tr3 = trunc i64 %arg2 to i32
  %10 = mul i32 %.tr3, 512, !insn.addr !55
  %11 = call i32 @lseek(i32 %2, i32 %10, i32 0), !insn.addr !55
  %12 = call i32 @read(i32 %2, i64* %6, i32 %5), !insn.addr !56
  %13 = icmp slt i32 %12, 0, !insn.addr !57
  %14 = icmp eq i1 %13, false, !insn.addr !58
  br i1 %14, label %dec_label_pc_14cf, label %dec_label_pc_149f, !insn.addr !58

dec_label_pc_149f:                                ; preds = %dec_label_pc_1446
  call void @perror(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2098, i64 0, i64 0)), !insn.addr !59
  call void @free(i64* %6), !insn.addr !60
  %15 = call i32 @close(i32 %2), !insn.addr !61
  br label %dec_label_pc_15b8, !insn.addr !62

dec_label_pc_14cf:                                ; preds = %dec_label_pc_1446
  %16 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !63
  %17 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %16, i32 256, i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_20b7, i64 0, i64 0)), !insn.addr !63
  %18 = call %_IO_FILE* @fopen(i8* nonnull %16, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20ca, i64 0, i64 0)), !insn.addr !64
  %19 = icmp eq %_IO_FILE* %18, null, !insn.addr !65
  %20 = icmp eq i1 %19, false, !insn.addr !66
  br i1 %20, label %dec_label_pc_1546, label %dec_label_pc_1519, !insn.addr !66

dec_label_pc_1519:                                ; preds = %dec_label_pc_14cf
  call void @perror(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_20cd, i64 0, i64 0)), !insn.addr !67
  call void @free(i64* %6), !insn.addr !68
  %21 = call i32 @close(i32 %2), !insn.addr !69
  br label %dec_label_pc_15b8, !insn.addr !70

dec_label_pc_1546:                                ; preds = %dec_label_pc_14cf
  %22 = call i32 @fwrite(i64* %6, i32 1, i32 %12, %_IO_FILE* %18), !insn.addr !71
  %23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([53 x i8], [53 x i8]* @global_var_20e8, i64 0, i64 0), i32 %12, i64* nonnull %stack_var_-280), !insn.addr !72
  %24 = call i32 @fclose(%_IO_FILE* %18), !insn.addr !73
  call void @free(i64* %6), !insn.addr !74
  %25 = call i32 @close(i32 %2), !insn.addr !75
  br label %dec_label_pc_15b8, !insn.addr !75

dec_label_pc_15b8:                                ; preds = %dec_label_pc_1546, %dec_label_pc_1519, %dec_label_pc_149f, %dec_label_pc_1425, %dec_label_pc_13ed
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %27 = icmp eq i64 %0, %26, !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %27, label %dec_label_pc_15cc, label %dec_label_pc_15c7, !insn.addr !77

dec_label_pc_15c7:                                ; preds = %dec_label_pc_15b8
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_15cc, !insn.addr !78

dec_label_pc_15cc:                                ; preds = %dec_label_pc_15c7, %dec_label_pc_15b8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder %_IO_FILE* %18, { 1, 0, 2 }
  uselistorder i32 %12, { 1, 0, 2 }
  uselistorder i32 %5, { 1, 0 }
  uselistorder i32 %2, { 3, 2, 1, 5, 4, 0, 6 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder i32 (i32)* @close, { 3, 2, 1, 0, 4 }
  uselistorder void (i8*)* @perror, { 3, 2, 1, 0, 4 }
}

define i64 @interactive_mode() local_unnamed_addr {
dec_label_pc_15ce:
  %rax.0.reg2mem = alloca i64, !insn.addr !80
  %stack_var_-288 = alloca i64, align 8
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-296 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !81
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([49 x i8], [49 x i8]* @global_var_2120, i64 0, i64 0)), !insn.addr !82
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2151, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !83
  %3 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !84
  %4 = call i32 @strcmp(i8* nonnull %3, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2154, i64 0, i64 0)), !insn.addr !84
  %5 = icmp eq i32 %4, 0, !insn.addr !85
  br i1 %5, label %dec_label_pc_171e, label %dec_label_pc_163f, !insn.addr !86

dec_label_pc_163f:                                ; preds = %dec_label_pc_15ce, %dec_label_pc_1719
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2160, i64 0, i64 0)), !insn.addr !87
  %7 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2180, i64 0, i64 0), i64* nonnull %stack_var_-296), !insn.addr !88
  %8 = load i64, i64* %stack_var_-296, align 8, !insn.addr !89
  %9 = icmp slt i64 %8, 0, !insn.addr !90
  %10 = icmp eq i1 %9, false, !insn.addr !91
  br i1 %10, label %dec_label_pc_1691, label %dec_label_pc_167d, !insn.addr !91

dec_label_pc_167d:                                ; preds = %dec_label_pc_163f
  %11 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2188, i64 0, i64 0)), !insn.addr !92
  br label %dec_label_pc_1719, !insn.addr !93

dec_label_pc_1691:                                ; preds = %dec_label_pc_163f
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([37 x i8], [37 x i8]* @global_var_21b0, i64 0, i64 0)), !insn.addr !94
  %13 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2180, i64 0, i64 0), i64* nonnull %stack_var_-288), !insn.addr !95
  %14 = load i64, i64* %stack_var_-288, align 8, !insn.addr !96
  %15 = icmp slt i64 %14, 1
  br i1 %15, label %dec_label_pc_16e8, label %dec_label_pc_16cf, !insn.addr !97

dec_label_pc_16cf:                                ; preds = %dec_label_pc_1691
  %16 = load i64, i64* %stack_var_-296, align 8, !insn.addr !98
  %17 = add i64 %16, %14, !insn.addr !99
  %18 = icmp slt i64 %17, 10001, !insn.addr !100
  br i1 %18, label %dec_label_pc_16f9, label %dec_label_pc_16e8, !insn.addr !100

dec_label_pc_16e8:                                ; preds = %dec_label_pc_16cf, %dec_label_pc_1691
  %19 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_21d5, i64 0, i64 0)), !insn.addr !101
  br label %dec_label_pc_1719, !insn.addr !102

dec_label_pc_16f9:                                ; preds = %dec_label_pc_16cf
  %20 = call i64 @recover_data(i64* nonnull %stack_var_-280, i64 %16, i64 %14), !insn.addr !103
  br label %dec_label_pc_1719, !insn.addr !103

dec_label_pc_1719:                                ; preds = %dec_label_pc_16f9, %dec_label_pc_16e8, %dec_label_pc_167d
  %21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([49 x i8], [49 x i8]* @global_var_2120, i64 0, i64 0)), !insn.addr !82
  %22 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2151, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !83
  %23 = call i32 @strcmp(i8* nonnull %3, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2154, i64 0, i64 0)), !insn.addr !84
  %24 = icmp eq i32 %23, 0, !insn.addr !85
  br i1 %24, label %dec_label_pc_171e, label %dec_label_pc_163f, !insn.addr !86

dec_label_pc_171e:                                ; preds = %dec_label_pc_1719, %dec_label_pc_15ce
  %25 = call i64 @__readfsqword(i64 40), !insn.addr !104
  %26 = icmp eq i64 %0, %25, !insn.addr !104
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !105
  br i1 %26, label %dec_label_pc_1734, label %dec_label_pc_172f, !insn.addr !105

dec_label_pc_172f:                                ; preds = %dec_label_pc_171e
  call void @__stack_chk_fail(), !insn.addr !106
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !106
  br label %dec_label_pc_1734, !insn.addr !106

dec_label_pc_1734:                                ; preds = %dec_label_pc_172f, %dec_label_pc_171e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !107

; uselistorder directives
  uselistorder i64 %16, { 1, 0 }
  uselistorder i64 %14, { 1, 0, 2 }
  uselistorder i8* %3, { 1, 0 }
  uselistorder i64* %stack_var_-296, { 1, 2, 0 }
  uselistorder i64* %stack_var_-280, { 1, 2, 3, 0 }
  uselistorder i64* %stack_var_-288, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, i8*)* @strcmp, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2154, i64 0, i64 0), { 1, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 3, 2, 0, 4 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2151, i64 0, i64 0), { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 4, 6, 5, 0, 3, 2, 1, 7 }
  uselistorder i8* getelementptr inbounds ([49 x i8], [49 x i8]* @global_var_2120, i64 0, i64 0), { 1, 0 }
  uselistorder label %dec_label_pc_163f, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1736:
  %rax.0.reg2mem = alloca i64, !insn.addr !108
  %0 = ptrtoint i8** %argv to i64
  %1 = trunc i64 %argc to i32, !insn.addr !109
  %2 = icmp eq i32 %1, 4, !insn.addr !110
  %3 = icmp eq i1 %2, false, !insn.addr !111
  br i1 %3, label %dec_label_pc_17dd, label %dec_label_pc_1753, !insn.addr !111

dec_label_pc_1753:                                ; preds = %dec_label_pc_1736
  %4 = add i64 %0, 8, !insn.addr !112
  %5 = inttoptr i64 %4 to i64*, !insn.addr !112
  %6 = load i64, i64* %5, align 8, !insn.addr !112
  %7 = add i64 %0, 16, !insn.addr !113
  %8 = inttoptr i64 %7 to i64*, !insn.addr !114
  %9 = load i64, i64* %8, align 8, !insn.addr !114
  %10 = inttoptr i64 %9 to i8*, !insn.addr !115
  %11 = call i32 @atol(i8* %10), !insn.addr !115
  %12 = sext i32 %11 to i64, !insn.addr !115
  %13 = add i64 %0, 24, !insn.addr !116
  %14 = inttoptr i64 %13 to i64*, !insn.addr !117
  %15 = load i64, i64* %14, align 8, !insn.addr !117
  %16 = inttoptr i64 %15 to i8*, !insn.addr !118
  %17 = call i32 @atol(i8* %16), !insn.addr !118
  %18 = sext i32 %17 to i64, !insn.addr !118
  %19 = icmp sgt i32 %11, -1, !insn.addr !119
  %20 = icmp sgt i32 %17, 0, !insn.addr !120
  %or.cond.not = icmp eq i1 %19, %20
  %21 = add nsw i64 %18, %12, !insn.addr !121
  %22 = icmp slt i64 %21, 10001, !insn.addr !122
  %or.cond5 = icmp eq i1 %or.cond.not, %22
  br i1 %or.cond5, label %dec_label_pc_17c4, label %dec_label_pc_17ae, !insn.addr !123

dec_label_pc_17ae:                                ; preds = %dec_label_pc_1753
  %23 = call i64 @print_usage(i64 %0), !insn.addr !124
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !125
  br label %dec_label_pc_180a, !insn.addr !125

dec_label_pc_17c4:                                ; preds = %dec_label_pc_1753
  %24 = inttoptr i64 %6 to i64*, !insn.addr !126
  %25 = call i64 @recover_data(i64* %24, i64 %12, i64 %18), !insn.addr !126
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !127
  br label %dec_label_pc_180a, !insn.addr !127

dec_label_pc_17dd:                                ; preds = %dec_label_pc_1736
  %26 = icmp eq i32 %1, 1, !insn.addr !128
  %27 = icmp eq i1 %26, false, !insn.addr !129
  br i1 %27, label %dec_label_pc_17ef, label %dec_label_pc_17e3, !insn.addr !129

dec_label_pc_17e3:                                ; preds = %dec_label_pc_17dd
  %28 = call i64 @interactive_mode(), !insn.addr !130
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !131
  br label %dec_label_pc_180a, !insn.addr !131

dec_label_pc_17ef:                                ; preds = %dec_label_pc_17dd
  %29 = call i64 @print_usage(i64 %0), !insn.addr !132
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !133
  br label %dec_label_pc_180a, !insn.addr !133

dec_label_pc_180a:                                ; preds = %dec_label_pc_17c4, %dec_label_pc_17e3, %dec_label_pc_17ef, %dec_label_pc_17ae
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !134

; uselistorder directives
  uselistorder i64 %18, { 1, 0 }
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64 %0, { 2, 1, 0, 3, 4 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 2, 1, 3 }
  uselistorder i64 0, { 1, 0, 2, 6, 7, 8, 9, 10, 11, 41, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 3, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 42, 5, 4, 43, 40 }
  uselistorder i64 (i64*, i64, i64)* @recover_data, { 1, 0 }
  uselistorder i64 1, { 1, 0, 2 }
  uselistorder i64 (i64)* @print_usage, { 1, 0 }
  uselistorder i32 0, { 1, 5, 0, 2, 3, 6, 4 }
  uselistorder i32 (i8*)* @atol, { 1, 0, 2 }
  uselistorder label %dec_label_pc_180a, { 2, 1, 0, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_180c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !135

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 10, 9, 8, 3, 7, 11, 4, 0, 12, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i32 @lseek(i32, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @atol(i8*) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4420}
!7 = !{i64 4436}
!8 = !{i64 4452}
!9 = !{i64 4468}
!10 = !{i64 4484}
!11 = !{i64 4500}
!12 = !{i64 4516}
!13 = !{i64 4532}
!14 = !{i64 4548}
!15 = !{i64 4564}
!16 = !{i64 4580}
!17 = !{i64 4596}
!18 = !{i64 4612}
!19 = !{i64 4628}
!20 = !{i64 4644}
!21 = !{i64 4660}
!22 = !{i64 4676}
!23 = !{i64 4692}
!24 = !{i64 4735}
!25 = !{i64 4741}
!26 = !{i64 4792}
!27 = !{i64 4856}
!28 = !{i64 4868}
!29 = !{i64 4875}
!30 = !{i64 4878}
!31 = !{i64 4889}
!32 = !{i64 4891}
!33 = !{i64 4898}
!34 = !{i64 4903}
!35 = !{i64 4908}
!36 = !{i64 4916}
!37 = !{i64 4920}
!38 = !{i64 4932}
!39 = !{i64 4975}
!40 = !{i64 5002}
!41 = !{i64 5009}
!42 = !{i64 5010}
!43 = !{i64 5046}
!44 = !{i64 5081}
!45 = !{i64 5092}
!46 = !{i64 5099}
!47 = !{i64 5111}
!48 = !{i64 5116}
!49 = !{i64 5135}
!50 = !{i64 5147}
!51 = !{i64 5155}
!52 = !{i64 5167}
!53 = !{i64 5180}
!54 = !{i64 5185}
!55 = !{i64 5220}
!56 = !{i64 5257}
!57 = !{i64 5269}
!58 = !{i64 5277}
!59 = !{i64 5289}
!60 = !{i64 5304}
!61 = !{i64 5317}
!62 = !{i64 5322}
!63 = !{i64 5354}
!64 = !{i64 5379}
!65 = !{i64 5391}
!66 = !{i64 5399}
!67 = !{i64 5411}
!68 = !{i64 5426}
!69 = !{i64 5439}
!70 = !{i64 5444}
!71 = !{i64 5475}
!72 = !{i64 5512}
!73 = !{i64 5527}
!74 = !{i64 5542}
!75 = !{i64 5555}
!76 = !{i64 5564}
!77 = !{i64 5573}
!78 = !{i64 5575}
!79 = !{i64 5581}
!80 = !{i64 5582}
!81 = !{i64 5597}
!82 = !{i64 5627}
!83 = !{i64 5657}
!84 = !{i64 5682}
!85 = !{i64 5687}
!86 = !{i64 5689}
!87 = !{i64 5710}
!88 = !{i64 5740}
!89 = !{i64 5745}
!90 = !{i64 5752}
!91 = !{i64 5755}
!92 = !{i64 5767}
!93 = !{i64 5772}
!94 = !{i64 5792}
!95 = !{i64 5822}
!96 = !{i64 5827}
!97 = !{i64 5837}
!98 = !{i64 5839}
!99 = !{i64 5853}
!100 = !{i64 5862}
!101 = !{i64 5874}
!102 = !{i64 5879}
!103 = !{i64 5908}
!104 = !{i64 5924}
!105 = !{i64 5933}
!106 = !{i64 5935}
!107 = !{i64 5941}
!108 = !{i64 5942}
!109 = !{i64 5954}
!110 = !{i64 5961}
!111 = !{i64 5965}
!112 = !{i64 5975}
!113 = !{i64 5987}
!114 = !{i64 5991}
!115 = !{i64 5997}
!116 = !{i64 6010}
!117 = !{i64 6014}
!118 = !{i64 6020}
!119 = !{i64 6029}
!120 = !{i64 6041}
!121 = !{i64 6051}
!122 = !{i64 6060}
!123 = !{i64 6034}
!124 = !{i64 6072}
!125 = !{i64 6082}
!126 = !{i64 6102}
!127 = !{i64 6107}
!128 = !{i64 6109}
!129 = !{i64 6113}
!130 = !{i64 6120}
!131 = !{i64 6125}
!132 = !{i64 6137}
!133 = !{i64 6147}
!134 = !{i64 6155}
!135 = !{i64 6168}
