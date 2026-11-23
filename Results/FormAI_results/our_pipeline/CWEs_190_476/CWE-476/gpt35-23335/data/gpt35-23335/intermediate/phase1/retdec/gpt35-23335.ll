source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_200a = constant [20 x i8] c"Error reading file\0A\00"
@global_var_201e = constant [6 x i8] c"%d %d\00"
@global_var_2024 = constant [3 x i8] c"%d\00"
@global_var_2029 = constant [20 x i8] c"Error writing file\0A\00"
@global_var_203d = constant [4 x i8] c"P2\0A\00"
@global_var_2048 = constant [33 x i8] c"# Created by Linux Image Editor\0A\00"
@global_var_2069 = constant [7 x i8] c"%d %d\0A\00"
@global_var_2070 = constant [4 x i8] c"%d\0A\00"
@global_var_2074 = constant [4 x i8] c"%d \00"
@global_var_2078 = constant [22 x i8] c"Enter the file name: \00"
@global_var_2090 = constant [32 x i8] c"Image (%d x %d) read from file\0A\00"
@global_var_20b0 = constant [20 x i8] c"\0AEnter your choice:\00"
@global_var_20c4 = constant [18 x i8] c"1 - Invert colors\00"
@global_var_20d6 = constant [20 x i8] c"2 - Swap two colors\00"
@global_var_20ea = constant [18 x i8] c"3 - Save and exit\00"
@global_var_20fc = constant [16 x i8] c"Colors inverted\00"
@global_var_2110 = constant [32 x i8] c"Enter the first color to swap: \00"
@global_var_2130 = constant [33 x i8] c"Enter the second color to swap: \00"
@global_var_2151 = constant [15 x i8] c"Colors swapped\00"
@global_var_2160 = constant [30 x i8] c"Enter the file name to save: \00"
@global_var_217e = constant [3 x i8] c"%s\00"
@global_var_2181 = constant [24 x i8] c"Image saved to file %s\0A\00"
@global_var_2199 = constant [15 x i8] c"Invalid choice\00"
@0 = external global i32
@global_var_4048 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_4040 = local_unnamed_addr global %_IO_FILE* null
@3 = internal constant [2 x i8] c"w\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@5 = internal constant [2 x i8] c"\0A\00"
@6 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @5, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c"r\00"
@global_var_2027 = constant [2 x i8] c"w\00"
@global_var_208e = constant [2 x i8] c"\0A\00"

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

define i32 @function_1140(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1150(i8* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1190(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11a0(i8* %s, i8* %reject) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @strcspn(i8* %s, i8* %reject), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i8* @function_11b0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !15
  ret i8* %0, !insn.addr !15
}

define i32 @function_11c0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64* @function_11d0(i32 %size) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define %_IO_FILE* @function_11e0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define i32 @function_11f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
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
  %3 = call i32 @__libc_start_main(i64 6192, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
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
  %2 = load i8, i8* @global_var_4048, align 1, !insn.addr !26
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
  store i8 1, i8* @global_var_4048, align 1, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35

; uselistorder directives
  uselistorder i8* @global_var_4048, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64 @register_tm_clones(), !insn.addr !36
  ret i64 %0, !insn.addr !36
}

define i64 @read_image(i64* %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1309:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %.reg2mem9 = alloca i32, !insn.addr !37
  %.reg2mem7 = alloca i64, !insn.addr !37
  %storemerge4.reg2mem = alloca i32, !insn.addr !37
  %.reg2mem5 = alloca i64, !insn.addr !37
  %.reg2mem = alloca i32, !insn.addr !37
  %rsi = alloca i64, align 8
  %1 = load i64, i64* %0
  %rdx = alloca i64, align 8
  %2 = load i64, i64* %0
  %stack_var_-296 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %4 = bitcast i64* %arg1 to i8*, !insn.addr !39
  %5 = call %_IO_FILE* @fopen(i8* %4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !39
  %6 = icmp eq %_IO_FILE* %5, null, !insn.addr !40
  %7 = icmp eq i1 %6, false, !insn.addr !41
  br i1 %7, label %dec_label_pc_1394, label %dec_label_pc_1367, !insn.addr !41

dec_label_pc_1367:                                ; preds = %dec_label_pc_1309
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4040, align 8, !insn.addr !42
  %9 = call i32 @fwrite(i64* bitcast ([20 x i8]* @global_var_200a to i64*), i32 1, i32 19, %_IO_FILE* %8), !insn.addr !43
  call void @exit(i32 1), !insn.addr !44
  unreachable, !insn.addr !44

dec_label_pc_1394:                                ; preds = %dec_label_pc_1309
  %10 = trunc i64 %2 to i32
  %11 = bitcast i64* %stack_var_-296 to i8*, !insn.addr !45
  %12 = call i8* @fgets(i8* nonnull %11, i32 256, %_IO_FILE* %5), !insn.addr !45
  %13 = call i8* @fgets(i8* nonnull %11, i32 256, %_IO_FILE* %5), !insn.addr !46
  %14 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %5, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_201e, i64 0, i64 0), i64* %arg2, i64* %arg3), !insn.addr !47
  %15 = call i8* @fgets(i8* nonnull %11, i32 256, %_IO_FILE* %5), !insn.addr !48
  %16 = mul i32 %10, 8, !insn.addr !49
  %17 = call i64* @malloc(i32 %16), !insn.addr !50
  %18 = ptrtoint i64* %17 to i64, !insn.addr !50
  %19 = icmp eq i32 %10, 0, !insn.addr !51
  br i1 %19, label %dec_label_pc_14fc, label %dec_label_pc_143b.lr.ph, !insn.addr !51

dec_label_pc_143b.lr.ph:                          ; preds = %dec_label_pc_1394
  %20 = trunc i64 %1 to i32
  %21 = bitcast i64* %rdx to i32*
  %22 = bitcast i64* %rsi to i32*
  store i32 %20, i32* %.reg2mem
  store i64 0, i64* %.reg2mem5
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_143b

dec_label_pc_143b:                                ; preds = %dec_label_pc_143b.lr.ph, %dec_label_pc_14e0
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload6 = load i64, i64* %.reg2mem5
  %.reload = load i32, i32* %.reg2mem, !insn.addr !52
  %23 = mul i32 %.reload, 4, !insn.addr !53
  %24 = mul i64 %.reload6, 8, !insn.addr !54
  %25 = add i64 %24, %18, !insn.addr !55
  %26 = call i64* @malloc(i32 %23), !insn.addr !56
  %27 = ptrtoint i64* %26 to i64, !insn.addr !56
  %28 = inttoptr i64 %25 to i64*, !insn.addr !57
  store i64 %27, i64* %28, align 8, !insn.addr !57
  %29 = load i32, i32* %22, align 8, !insn.addr !58
  %30 = icmp eq i32 %29, 0, !insn.addr !59
  br i1 %30, label %dec_label_pc_14e0, label %dec_label_pc_147d.preheader, !insn.addr !59

dec_label_pc_147d.preheader:                      ; preds = %dec_label_pc_143b
  %31 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %5, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* %26), !insn.addr !60
  %32 = zext i32 %29 to i64, !insn.addr !58
  %33 = icmp eq i32 %29, 1, !insn.addr !59
  store i64 1, i64* %.reg2mem7, !insn.addr !59
  store i32 1, i32* %.reg2mem9, !insn.addr !59
  br i1 %33, label %dec_label_pc_14e0, label %dec_label_pc_147d.dec_label_pc_147d_crit_edge, !insn.addr !59

dec_label_pc_147d.dec_label_pc_147d_crit_edge:    ; preds = %dec_label_pc_147d.preheader, %dec_label_pc_147d.dec_label_pc_147d_crit_edge
  %.reload10 = load i32, i32* %.reg2mem9
  %.reload8 = load i64, i64* %.reg2mem7
  %.pre = load i64, i64* %28, align 8
  %34 = mul i64 %.reload8, 4, !insn.addr !61
  %35 = add i64 %34, %.pre, !insn.addr !62
  %36 = inttoptr i64 %35 to i64*, !insn.addr !60
  %37 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %5, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* %36), !insn.addr !60
  %38 = add i32 %.reload10, 1, !insn.addr !63
  %39 = sext i32 %38 to i64, !insn.addr !59
  %40 = icmp slt i64 %39, %32, !insn.addr !59
  store i64 %39, i64* %.reg2mem7, !insn.addr !59
  store i32 %38, i32* %.reg2mem9, !insn.addr !59
  br i1 %40, label %dec_label_pc_147d.dec_label_pc_147d_crit_edge, label %dec_label_pc_14e0, !insn.addr !59

dec_label_pc_14e0:                                ; preds = %dec_label_pc_147d.preheader, %dec_label_pc_147d.dec_label_pc_147d_crit_edge, %dec_label_pc_143b
  %41 = add i32 %storemerge4.reload, 1, !insn.addr !64
  %42 = load i32, i32* %21, align 8, !insn.addr !65
  %43 = zext i32 %42 to i64, !insn.addr !65
  %44 = sext i32 %41 to i64, !insn.addr !51
  %45 = icmp slt i64 %44, %43, !insn.addr !51
  store i32 %29, i32* %.reg2mem, !insn.addr !51
  store i64 %44, i64* %.reg2mem5, !insn.addr !51
  store i32 %41, i32* %storemerge4.reg2mem, !insn.addr !51
  br i1 %45, label %dec_label_pc_143b, label %dec_label_pc_14fc, !insn.addr !51

dec_label_pc_14fc:                                ; preds = %dec_label_pc_14e0, %dec_label_pc_1394
  %46 = call i32 @fclose(%_IO_FILE* %5), !insn.addr !66
  %47 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %48 = icmp eq i64 %3, %47, !insn.addr !67
  store i64 %18, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %48, label %dec_label_pc_1526, label %dec_label_pc_1521, !insn.addr !68

dec_label_pc_1521:                                ; preds = %dec_label_pc_14fc
  call void @__stack_chk_fail(), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_1526, !insn.addr !69

dec_label_pc_1526:                                ; preds = %dec_label_pc_1521, %dec_label_pc_14fc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder i32 %10, { 1, 0 }
  uselistorder %_IO_FILE* %5, { 1, 2, 0, 4, 3, 6, 5, 7 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem5, { 1, 0, 2 }
  uselistorder i32* %storemerge4.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem7, { 2, 0, 1 }
  uselistorder i32* %.reg2mem9, { 2, 0, 1 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2, 3 }
  uselistorder label %dec_label_pc_14e0, { 1, 0, 2 }
  uselistorder label %dec_label_pc_147d.dec_label_pc_147d_crit_edge, { 1, 0 }
  uselistorder label %dec_label_pc_143b, { 1, 0 }
}

define i64 @write_image(i64* %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_152c:
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !71
  %indvars.iv.reg2mem = alloca i64, !insn.addr !71
  %0 = bitcast i64* %arg1 to i8*, !insn.addr !72
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2027, i64 0, i64 0)), !insn.addr !72
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !73
  %3 = icmp eq i1 %2, false, !insn.addr !74
  br i1 %3, label %dec_label_pc_1594, label %dec_label_pc_1567, !insn.addr !74

dec_label_pc_1567:                                ; preds = %dec_label_pc_152c
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4040, align 8, !insn.addr !75
  %5 = call i32 @fwrite(i64* bitcast ([20 x i8]* @global_var_2029 to i64*), i32 1, i32 19, %_IO_FILE* %4), !insn.addr !76
  call void @exit(i32 1), !insn.addr !77
  unreachable, !insn.addr !77

dec_label_pc_1594:                                ; preds = %dec_label_pc_152c
  %sext = mul i64 %arg3, 4294967296
  %6 = ashr exact i64 %sext, 32, !insn.addr !78
  %sext4 = mul i64 %arg4, 4294967296
  %7 = ashr exact i64 %sext4, 32, !insn.addr !79
  %8 = call i32 @fwrite(i64* bitcast ([4 x i8]* @global_var_203d to i64*), i32 1, i32 3, %_IO_FILE* %1), !insn.addr !80
  %9 = call i32 @fwrite(i64* bitcast ([33 x i8]* @global_var_2048 to i64*), i32 1, i32 32, %_IO_FILE* %1), !insn.addr !81
  %10 = and i64 %7, 4294967295, !insn.addr !82
  %11 = and i64 %6, 4294967295, !insn.addr !83
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %1, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2069, i64 0, i64 0), i64 %11, i64 %10), !insn.addr !84
  %13 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %1, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2070, i64 0, i64 0), i64 255), !insn.addr !85
  %14 = trunc i64 %7 to i32, !insn.addr !86
  %15 = icmp sgt i32 %14, 0, !insn.addr !87
  br i1 %15, label %dec_label_pc_1669.preheader.lr.ph, label %dec_label_pc_168e, !insn.addr !87

dec_label_pc_1669.preheader.lr.ph:                ; preds = %dec_label_pc_1594
  %16 = trunc i64 %6 to i32, !insn.addr !88
  %17 = icmp sgt i32 %16, 0, !insn.addr !89
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_1669.preheader

dec_label_pc_1624:                                ; preds = %dec_label_pc_1624, %dec_label_pc_1624.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %18 = load i64, i64* %28, align 8, !insn.addr !90
  %19 = mul i64 %indvars.iv.reload, 4, !insn.addr !91
  %20 = add i64 %18, %19, !insn.addr !92
  %21 = inttoptr i64 %20 to i32*, !insn.addr !93
  %22 = load i32, i32* %21, align 4, !insn.addr !93
  %23 = zext i32 %22 to i64, !insn.addr !93
  %24 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %1, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2074, i64 0, i64 0), i64 %23), !insn.addr !94
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %11
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !89
  br i1 %exitcond, label %dec_label_pc_1671, label %dec_label_pc_1624, !insn.addr !89

dec_label_pc_1671:                                ; preds = %dec_label_pc_1624, %dec_label_pc_1669.preheader
  %25 = call i32 @fputc(i32 10, %_IO_FILE* %1), !insn.addr !95
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next9, %10
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !87
  br i1 %exitcond11, label %dec_label_pc_168e, label %dec_label_pc_1669.preheader, !insn.addr !87

dec_label_pc_1669.preheader:                      ; preds = %dec_label_pc_1671, %dec_label_pc_1669.preheader.lr.ph
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  br i1 %17, label %dec_label_pc_1624.lr.ph, label %dec_label_pc_1671, !insn.addr !89

dec_label_pc_1624.lr.ph:                          ; preds = %dec_label_pc_1669.preheader
  %26 = mul i64 %indvars.iv8.reload, 8, !insn.addr !96
  %27 = add i64 %26, %arg2, !insn.addr !97
  %28 = inttoptr i64 %27 to i64*, !insn.addr !90
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1624

dec_label_pc_168e:                                ; preds = %dec_label_pc_1671, %dec_label_pc_1594
  %29 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !98
  %30 = sext i32 %29 to i64, !insn.addr !98
  ret i64 %30, !insn.addr !99

; uselistorder directives
  uselistorder i64 %indvars.iv8.reload, { 1, 0 }
  uselistorder %_IO_FILE* %1, { 0, 1, 2, 4, 3, 6, 5, 7 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2, 3 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 3, 2, 1, 0, 4 }
  uselistorder %_IO_FILE** @global_var_4040, { 1, 0 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1671, { 1, 0 }
  uselistorder label %dec_label_pc_1624, { 1, 0 }
}

define i64 @invert_colors(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_169d:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !100
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !100
  %indvars.iv.reg2mem = alloca i64, !insn.addr !100
  %0 = trunc i64 %arg3 to i32, !insn.addr !101
  %1 = icmp sgt i32 %0, 0, !insn.addr !102
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !102
  br i1 %1, label %dec_label_pc_1719.preheader.lr.ph, label %dec_label_pc_172d, !insn.addr !102

dec_label_pc_1719.preheader.lr.ph:                ; preds = %dec_label_pc_169d
  %2 = trunc i64 %arg2 to i32, !insn.addr !103
  %3 = icmp sgt i32 %2, 0, !insn.addr !104
  %wide.trip.count = and i64 %arg2, 4294967295
  %wide.trip.count10 = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_1719.preheader

dec_label_pc_16c1:                                ; preds = %dec_label_pc_16c1, %dec_label_pc_16c1.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = load i64, i64* %12, align 8, !insn.addr !105
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !106
  %6 = add i64 %4, %5, !insn.addr !107
  %7 = inttoptr i64 %6 to i32*, !insn.addr !108
  %8 = load i32, i32* %7, align 4, !insn.addr !108
  %9 = sub i32 255, %8, !insn.addr !109
  store i32 %9, i32* %7, align 4, !insn.addr !110
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !104
  br i1 %exitcond, label %dec_label_pc_1721, label %dec_label_pc_16c1, !insn.addr !104

dec_label_pc_1721:                                ; preds = %dec_label_pc_16c1, %dec_label_pc_1719.preheader
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next9, %wide.trip.count10
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !102
  store i64 %wide.trip.count10, i64* %storemerge.lcssa.reg2mem, !insn.addr !102
  br i1 %exitcond11, label %dec_label_pc_172d, label %dec_label_pc_1719.preheader, !insn.addr !102

dec_label_pc_1719.preheader:                      ; preds = %dec_label_pc_1721, %dec_label_pc_1719.preheader.lr.ph
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  br i1 %3, label %dec_label_pc_16c1.lr.ph, label %dec_label_pc_1721, !insn.addr !104

dec_label_pc_16c1.lr.ph:                          ; preds = %dec_label_pc_1719.preheader
  %10 = mul i64 %indvars.iv8.reload, 8, !insn.addr !111
  %11 = add i64 %10, %arg1, !insn.addr !112
  %12 = inttoptr i64 %11 to i64*, !insn.addr !105
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_16c1

dec_label_pc_172d:                                ; preds = %dec_label_pc_1721, %dec_label_pc_169d
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !113

; uselistorder directives
  uselistorder i64 %indvars.iv8.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder label %dec_label_pc_1721, { 1, 0 }
  uselistorder label %dec_label_pc_16c1, { 1, 0 }
}

define i64 @swap_colors(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_1731:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !114
  %indvars.iv12.reg2mem = alloca i64, !insn.addr !114
  %indvars.iv.reg2mem = alloca i64, !insn.addr !114
  %0 = trunc i64 %arg3 to i32, !insn.addr !115
  %1 = icmp sgt i32 %0, 0, !insn.addr !116
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !116
  br i1 %1, label %dec_label_pc_1810.preheader.lr.ph, label %dec_label_pc_182c, !insn.addr !116

dec_label_pc_1810.preheader.lr.ph:                ; preds = %dec_label_pc_1731
  %2 = trunc i64 %arg2 to i32, !insn.addr !117
  %3 = icmp sgt i32 %2, 0, !insn.addr !118
  %4 = trunc i64 %arg4 to i32
  %5 = trunc i64 %arg5 to i32
  %wide.trip.count = and i64 %arg2, 4294967295
  %wide.trip.count14 = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv12.reg2mem
  br label %dec_label_pc_1810.preheader

dec_label_pc_1762:                                ; preds = %dec_label_pc_180c, %dec_label_pc_1762.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = load i64, i64* %17, align 8, !insn.addr !119
  %7 = mul i64 %indvars.iv.reload, 4, !insn.addr !120
  %8 = add i64 %6, %7, !insn.addr !121
  %9 = inttoptr i64 %8 to i32*, !insn.addr !122
  %10 = load i32, i32* %9, align 4, !insn.addr !122
  %11 = icmp eq i32 %10, %4, !insn.addr !123
  %12 = icmp eq i1 %11, false, !insn.addr !124
  br i1 %12, label %dec_label_pc_17b8, label %dec_label_pc_178d, !insn.addr !124

dec_label_pc_178d:                                ; preds = %dec_label_pc_1762
  store i32 %5, i32* %9, align 4, !insn.addr !125
  br label %dec_label_pc_180c, !insn.addr !126

dec_label_pc_17b8:                                ; preds = %dec_label_pc_1762
  %13 = icmp eq i32 %10, %5, !insn.addr !127
  %14 = icmp eq i1 %13, false, !insn.addr !128
  br i1 %14, label %dec_label_pc_180c, label %dec_label_pc_17e3, !insn.addr !128

dec_label_pc_17e3:                                ; preds = %dec_label_pc_17b8
  store i32 %4, i32* %9, align 4, !insn.addr !129
  br label %dec_label_pc_180c, !insn.addr !129

dec_label_pc_180c:                                ; preds = %dec_label_pc_17e3, %dec_label_pc_17b8, %dec_label_pc_178d
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !118
  br i1 %exitcond, label %dec_label_pc_181c, label %dec_label_pc_1762, !insn.addr !118

dec_label_pc_181c:                                ; preds = %dec_label_pc_180c, %dec_label_pc_1810.preheader
  %indvars.iv.next13 = add nuw nsw i64 %indvars.iv12.reload, 1
  %exitcond15 = icmp eq i64 %indvars.iv.next13, %wide.trip.count14
  store i64 %indvars.iv.next13, i64* %indvars.iv12.reg2mem, !insn.addr !116
  store i64 %wide.trip.count14, i64* %storemerge.lcssa.reg2mem, !insn.addr !116
  br i1 %exitcond15, label %dec_label_pc_182c, label %dec_label_pc_1810.preheader, !insn.addr !116

dec_label_pc_1810.preheader:                      ; preds = %dec_label_pc_181c, %dec_label_pc_1810.preheader.lr.ph
  %indvars.iv12.reload = load i64, i64* %indvars.iv12.reg2mem
  br i1 %3, label %dec_label_pc_1762.lr.ph, label %dec_label_pc_181c, !insn.addr !118

dec_label_pc_1762.lr.ph:                          ; preds = %dec_label_pc_1810.preheader
  %15 = mul i64 %indvars.iv12.reload, 8, !insn.addr !130
  %16 = add i64 %15, %arg1, !insn.addr !131
  %17 = inttoptr i64 %16 to i64*, !insn.addr !119
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1762

dec_label_pc_182c:                                ; preds = %dec_label_pc_181c, %dec_label_pc_1731
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !132

; uselistorder directives
  uselistorder i64 %indvars.iv12.reload, { 1, 0 }
  uselistorder i32* %9, { 1, 0, 2 }
  uselistorder i32 %5, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64 1, { 1, 2, 3, 4, 5, 6, 0 }
  uselistorder label %dec_label_pc_181c, { 1, 0 }
  uselistorder label %dec_label_pc_1762, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1830:
  %rax.0.reg2mem = alloca i64, !insn.addr !133
  %storemerge3.reg2mem = alloca i32, !insn.addr !133
  %.reg2mem = alloca i64, !insn.addr !133
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-552 = alloca i64, align 8
  %stack_var_-556 = alloca i64, align 8
  %stack_var_-560 = alloca i64, align 8
  %stack_var_-564 = alloca i32, align 4
  %stack_var_-536 = alloca i64, align 8
  %stack_var_-568 = alloca i32, align 4
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !134
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !135
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2078, i64 0, i64 0)), !insn.addr !136
  %3 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !137
  %4 = bitcast i64* %stack_var_-536 to i8*, !insn.addr !138
  %5 = call i8* @fgets(i8* nonnull %4, i32 256, %_IO_FILE* %3), !insn.addr !138
  %6 = call i32 @strcspn(i8* nonnull %4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_208e, i64 0, i64 0)), !insn.addr !139
  %7 = sext i32 %6 to i64, !insn.addr !139
  %8 = add i64 %0, -528, !insn.addr !140
  %9 = add i64 %8, %7, !insn.addr !140
  %10 = inttoptr i64 %9 to i8*, !insn.addr !140
  store i8 0, i8* %10, align 1, !insn.addr !140
  %11 = bitcast i32* %stack_var_-564 to i64*, !insn.addr !141
  %12 = bitcast i32* %stack_var_-568 to i64*, !insn.addr !141
  %13 = call i64 @read_image(i64* nonnull %stack_var_-536, i64* nonnull %12, i64* nonnull %11), !insn.addr !141
  %14 = load i32, i32* %stack_var_-564, align 4, !insn.addr !142
  %15 = zext i32 %14 to i64, !insn.addr !142
  %16 = load i32, i32* %stack_var_-568, align 4, !insn.addr !143
  %17 = zext i32 %16 to i64, !insn.addr !144
  %18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2090, i64 0, i64 0), i64 %17, i64 %15), !insn.addr !145
  br label %dec_label_pc_18e7, !insn.addr !145

dec_label_pc_18e7:                                ; preds = %dec_label_pc_1abe, %dec_label_pc_1830
  %19 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_20b0, i64 0, i64 0)), !insn.addr !146
  %20 = call i32 @puts(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_20c4, i64 0, i64 0)), !insn.addr !147
  %21 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_20d6, i64 0, i64 0)), !insn.addr !148
  %22 = call i32 @puts(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_20ea, i64 0, i64 0)), !insn.addr !149
  %23 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* nonnull %stack_var_-560), !insn.addr !150
  %24 = load i64, i64* %stack_var_-560, align 8, !insn.addr !151
  %25 = trunc i64 %24 to i32, !insn.addr !152
  %26 = icmp eq i32 %25, 3, !insn.addr !152
  br i1 %26, label %dec_label_pc_1a3b, label %dec_label_pc_1950, !insn.addr !153

dec_label_pc_1950:                                ; preds = %dec_label_pc_18e7
  %27 = icmp sgt i32 %25, 3, !insn.addr !154
  br i1 %27, label %dec_label_pc_1aaf, label %dec_label_pc_1959, !insn.addr !154

dec_label_pc_1959:                                ; preds = %dec_label_pc_1950
  switch i32 %25, label %dec_label_pc_1aaf [
    i32 1, label %dec_label_pc_1968
    i32 2, label %dec_label_pc_1999
  ]

dec_label_pc_1968:                                ; preds = %dec_label_pc_1959
  %28 = load i32, i32* %stack_var_-564, align 4, !insn.addr !155
  %29 = zext i32 %28 to i64, !insn.addr !155
  %30 = load i32, i32* %stack_var_-568, align 4, !insn.addr !156
  %31 = zext i32 %30 to i64, !insn.addr !157
  %32 = call i64 @invert_colors(i64 %13, i64 %31, i64 %29), !insn.addr !158
  %33 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_20fc, i64 0, i64 0)), !insn.addr !159
  br label %dec_label_pc_1abe, !insn.addr !160

dec_label_pc_1999:                                ; preds = %dec_label_pc_1959
  %34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2110, i64 0, i64 0)), !insn.addr !161
  %35 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* nonnull %stack_var_-556), !insn.addr !162
  %36 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2130, i64 0, i64 0)), !insn.addr !163
  %37 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* nonnull %stack_var_-552), !insn.addr !164
  %38 = load i64, i64* %stack_var_-552, align 8, !insn.addr !165
  %39 = load i64, i64* %stack_var_-556, align 8, !insn.addr !166
  %40 = and i64 %39, 4294967295, !insn.addr !166
  %41 = load i32, i32* %stack_var_-564, align 4, !insn.addr !167
  %42 = zext i32 %41 to i64, !insn.addr !167
  %43 = load i32, i32* %stack_var_-568, align 4, !insn.addr !168
  %44 = zext i32 %43 to i64, !insn.addr !168
  %45 = and i64 %38, 4294967295, !insn.addr !169
  %46 = call i64 @swap_colors(i64 %13, i64 %44, i64 %42, i64 %40, i64 %45), !insn.addr !170
  %47 = call i32 @puts(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2151, i64 0, i64 0)), !insn.addr !171
  br label %dec_label_pc_1abe, !insn.addr !172

dec_label_pc_1a3b:                                ; preds = %dec_label_pc_18e7
  %48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2160, i64 0, i64 0)), !insn.addr !173
  %49 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_217e, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !174
  %50 = load i32, i32* %stack_var_-564, align 4, !insn.addr !175
  %51 = zext i32 %50 to i64, !insn.addr !175
  %52 = load i32, i32* %stack_var_-568, align 4, !insn.addr !176
  %53 = zext i32 %52 to i64, !insn.addr !176
  %54 = call i64 @write_image(i64* nonnull %stack_var_-280, i64 %13, i64 %53, i64 %51), !insn.addr !177
  %55 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2181, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !178
  br label %dec_label_pc_1abe, !insn.addr !179

dec_label_pc_1aaf:                                ; preds = %dec_label_pc_1959, %dec_label_pc_1950
  %56 = call i32 @puts(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2199, i64 0, i64 0)), !insn.addr !180
  br label %dec_label_pc_1abe, !insn.addr !180

dec_label_pc_1abe:                                ; preds = %dec_label_pc_1aaf, %dec_label_pc_1a3b, %dec_label_pc_1999, %dec_label_pc_1968
  %57 = load i64, i64* %stack_var_-560, align 8, !insn.addr !181
  %58 = trunc i64 %57 to i32, !insn.addr !181
  %59 = icmp eq i32 %58, 3, !insn.addr !182
  %60 = icmp eq i1 %59, false, !insn.addr !183
  br i1 %60, label %dec_label_pc_18e7, label %dec_label_pc_1b05.preheader, !insn.addr !183

dec_label_pc_1b05.preheader:                      ; preds = %dec_label_pc_1abe
  %61 = load i32, i32* %stack_var_-564, align 4, !insn.addr !184
  %62 = icmp eq i32 %61, 0, !insn.addr !185
  store i64 0, i64* %.reg2mem, !insn.addr !185
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !185
  br i1 %62, label %dec_label_pc_1b13, label %dec_label_pc_1ad9, !insn.addr !185

dec_label_pc_1ad9:                                ; preds = %dec_label_pc_1b05.preheader, %dec_label_pc_1ad9
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %63 = mul i64 %.reload, 8, !insn.addr !186
  %64 = add i64 %63, %13, !insn.addr !187
  %65 = inttoptr i64 %64 to i64*, !insn.addr !188
  %66 = load i64, i64* %65, align 8, !insn.addr !188
  %67 = inttoptr i64 %66 to i64*, !insn.addr !189
  call void @free(i64* %67), !insn.addr !189
  %68 = add i32 %storemerge3.reload, 1, !insn.addr !190
  %69 = load i32, i32* %stack_var_-564, align 4, !insn.addr !184
  %70 = zext i32 %69 to i64, !insn.addr !184
  %71 = sext i32 %68 to i64, !insn.addr !185
  %72 = icmp slt i64 %71, %70, !insn.addr !185
  store i64 %71, i64* %.reg2mem, !insn.addr !185
  store i32 %68, i32* %storemerge3.reg2mem, !insn.addr !185
  br i1 %72, label %dec_label_pc_1ad9, label %dec_label_pc_1b13, !insn.addr !185

dec_label_pc_1b13:                                ; preds = %dec_label_pc_1ad9, %dec_label_pc_1b05.preheader
  %73 = inttoptr i64 %13 to i64*, !insn.addr !191
  call void @free(i64* %73), !insn.addr !191
  %74 = call i64 @__readfsqword(i64 40), !insn.addr !192
  %75 = icmp eq i64 %1, %74, !insn.addr !192
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !193
  br i1 %75, label %dec_label_pc_1b3b, label %dec_label_pc_1b36, !insn.addr !193

dec_label_pc_1b36:                                ; preds = %dec_label_pc_1b13
  call void @__stack_chk_fail(), !insn.addr !194
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !194
  br label %dec_label_pc_1b3b, !insn.addr !194

dec_label_pc_1b3b:                                ; preds = %dec_label_pc_1b36, %dec_label_pc_1b13
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !195

; uselistorder directives
  uselistorder i32 %25, { 1, 0, 2 }
  uselistorder i64 %13, { 3, 0, 4, 1, 2 }
  uselistorder i32* %stack_var_-568, { 3, 2, 1, 0, 4 }
  uselistorder i32* %stack_var_-564, { 5, 0, 4, 3, 2, 1, 6 }
  uselistorder i64* %stack_var_-560, { 1, 2, 0 }
  uselistorder i64* %stack_var_-556, { 1, 0 }
  uselistorder i64* %stack_var_-552, { 1, 0 }
  uselistorder i64* %stack_var_-280, { 0, 2, 1 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 3, 4, 5, 6, 7, 8, 9, 1, 10 }
  uselistorder i64 4294967295, { 4, 5, 1, 0, 3, 2, 6, 7 }
  uselistorder i32 3, { 0, 3, 1, 2 }
  uselistorder i32 (i8*, ...)* @scanf, { 3, 2, 1, 0, 4 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), { 1, 2, 3, 4, 0 }
  uselistorder i32 (i8*)* @puts, { 6, 5, 4, 3, 2, 1, 0, 7 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 3, 2, 1, 0, 4 }
  uselistorder i32 (i8*, ...)* @printf, { 5, 4, 3, 2, 1, 0, 6 }
  uselistorder i64 0, { 0, 1, 39, 40, 25, 26, 27, 28, 29, 30, 33, 34, 35, 36, 37, 38, 31, 32, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 12, 13, 51, 52, 4, 3, 2, 7, 6, 5, 9, 53, 54, 8, 55, 56, 57, 58, 14, 15, 59, 60, 10, 61, 62, 16, 17, 63, 18, 11, 64, 19, 20, 21, 22, 23, 24 }
  uselistorder label %dec_label_pc_1ad9, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1b40:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !196

; uselistorder directives
  uselistorder i32 1, { 2, 42, 23, 39, 32, 38, 33, 37, 36, 35, 34, 5, 4, 3, 8, 7, 6, 11, 10, 9, 24, 25, 26, 27, 13, 12, 44, 43, 15, 22, 28, 29, 40, 31, 30, 20, 19, 18, 17, 16, 14, 1, 0, 41, 21 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

declare i32 @strcspn(i8*, i8*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!38 = !{i64 4910}
!39 = !{i64 4945}
!40 = !{i64 4957}
!41 = !{i64 4965}
!42 = !{i64 4967}
!43 = !{i64 4997}
!44 = !{i64 5007}
!45 = !{i64 5034}
!46 = !{i64 5061}
!47 = !{i64 5102}
!48 = !{i64 5129}
!49 = !{i64 5145}
!50 = !{i64 5152}
!51 = !{i64 5366}
!52 = !{i64 5186}
!53 = !{i64 5190}
!54 = !{i64 5203}
!55 = !{i64 5218}
!56 = !{i64 5225}
!57 = !{i64 5230}
!58 = !{i64 5334}
!59 = !{i64 5342}
!60 = !{i64 5315}
!61 = !{i64 5283}
!62 = !{i64 5287}
!63 = !{i64 5320}
!64 = !{i64 5344}
!65 = !{i64 5358}
!66 = !{i64 5382}
!67 = !{i64 5398}
!68 = !{i64 5407}
!69 = !{i64 5409}
!70 = !{i64 5419}
!71 = !{i64 5420}
!72 = !{i64 5463}
!73 = !{i64 5472}
!74 = !{i64 5477}
!75 = !{i64 5479}
!76 = !{i64 5509}
!77 = !{i64 5519}
!78 = !{i64 5440}
!79 = !{i64 5443}
!80 = !{i64 5551}
!81 = !{i64 5583}
!82 = !{i64 5588}
!83 = !{i64 5591}
!84 = !{i64 5613}
!85 = !{i64 5645}
!86 = !{i64 5769}
!87 = !{i64 5772}
!88 = !{i64 5740}
!89 = !{i64 5743}
!90 = !{i64 5688}
!91 = !{i64 5697}
!92 = !{i64 5701}
!93 = !{i64 5704}
!94 = !{i64 5728}
!95 = !{i64 5757}
!96 = !{i64 5673}
!97 = !{i64 5685}
!98 = !{i64 5781}
!99 = !{i64 5788}
!100 = !{i64 5789}
!101 = !{i64 5928}
!102 = !{i64 5931}
!103 = !{i64 5916}
!104 = !{i64 5919}
!105 = !{i64 5845}
!106 = !{i64 5854}
!107 = !{i64 5858}
!108 = !{i64 5861}
!109 = !{i64 5905}
!110 = !{i64 5907}
!111 = !{i64 5830}
!112 = !{i64 5842}
!113 = !{i64 5936}
!114 = !{i64 5937}
!115 = !{i64 6179}
!116 = !{i64 6182}
!117 = !{i64 6163}
!118 = !{i64 6166}
!119 = !{i64 6006}
!120 = !{i64 6015}
!121 = !{i64 6019}
!122 = !{i64 6022}
!123 = !{i64 6024}
!124 = !{i64 6027}
!125 = !{i64 6068}
!126 = !{i64 6070}
!127 = !{i64 6110}
!128 = !{i64 6113}
!129 = !{i64 6154}
!130 = !{i64 5991}
!131 = !{i64 6003}
!132 = !{i64 6191}
!133 = !{i64 6192}
!134 = !{i64 6197}
!135 = !{i64 6207}
!136 = !{i64 6237}
!137 = !{i64 6242}
!138 = !{i64 6264}
!139 = !{i64 6289}
!140 = !{i64 6294}
!141 = !{i64 6329}
!142 = !{i64 6341}
!143 = !{i64 6347}
!144 = !{i64 6353}
!145 = !{i64 6370}
!146 = !{i64 6385}
!147 = !{i64 6400}
!148 = !{i64 6415}
!149 = !{i64 6430}
!150 = !{i64 6460}
!151 = !{i64 6465}
!152 = !{i64 6471}
!153 = !{i64 6474}
!154 = !{i64 6483}
!155 = !{i64 6504}
!156 = !{i64 6510}
!157 = !{i64 6523}
!158 = !{i64 6528}
!159 = !{i64 6543}
!160 = !{i64 6548}
!161 = !{i64 6568}
!162 = !{i64 6598}
!163 = !{i64 6618}
!164 = !{i64 6648}
!165 = !{i64 6653}
!166 = !{i64 6659}
!167 = !{i64 6665}
!168 = !{i64 6671}
!169 = !{i64 6684}
!170 = !{i64 6690}
!171 = !{i64 6705}
!172 = !{i64 6710}
!173 = !{i64 6730}
!174 = !{i64 6760}
!175 = !{i64 6765}
!176 = !{i64 6771}
!177 = !{i64 6794}
!178 = !{i64 6824}
!179 = !{i64 6829}
!180 = !{i64 6841}
!181 = !{i64 6846}
!182 = !{i64 6852}
!183 = !{i64 6855}
!184 = !{i64 6917}
!185 = !{i64 6929}
!186 = !{i64 6881}
!187 = !{i64 6896}
!188 = !{i64 6899}
!189 = !{i64 6905}
!190 = !{i64 6910}
!191 = !{i64 6941}
!192 = !{i64 6955}
!193 = !{i64 6964}
!194 = !{i64 6966}
!195 = !{i64 6972}
!196 = !{i64 6988}
