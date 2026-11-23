source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4080 = global i64 0
@global_var_4020 = constant [29 x i8] c".,:;=+*#@%^&!<>-?/~`[]{}()|\5C\00"
@global_var_2008 = constant [35 x i8] c"Enter the name of the image file: \00"
@global_var_202b = constant [3 x i8] c"%s\00"
@global_var_202e = constant [3 x i8] c"rb\00"
@global_var_2031 = constant [28 x i8] c"Error: could not open file.\00"
@global_var_2050 = constant [34 x i8] c"Error: could not allocate memory.\00"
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

define void @function_1100(i64* %ptr) local_unnamed_addr {
dec_label_pc_1100:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1110(i32 %c) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1140(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1180(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define %_IO_FILE* @function_1190(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i32 @function_11a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_11b0(i32 %status) local_unnamed_addr {
dec_label_pc_11b0:
  call void @exit(i32 %status), !insn.addr !18
  ret void, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5054, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4080 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4080 to i8*), align 8, !insn.addr !23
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
  store i8 1, i8* bitcast (i64* @global_var_4080 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @print_char(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %0 = trunc i64 %arg1 to i32, !insn.addr !35
  %1 = and i64 %arg3, 4294967295, !insn.addr !36
  %2 = icmp slt i32 %0, 0, !insn.addr !37
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %2, label %dec_label_pc_12e3, label %dec_label_pc_12c6, !insn.addr !38

dec_label_pc_12c6:                                ; preds = %dec_label_pc_12a9
  %3 = trunc i64 %arg2 to i32, !insn.addr !39
  %4 = icmp sgt i32 %0, 99, !insn.addr !40
  %5 = icmp ugt i32 %3, 49
  %6 = or i1 %4, %5
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %6, label %dec_label_pc_12e3, label %dec_label_pc_12d8, !insn.addr !41

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12c6
  %arg3.tr = trunc i64 %arg3 to i32
  %sext6 = mul i32 %arg3.tr, 16777216
  %7 = ashr exact i32 %sext6, 24, !insn.addr !42
  %8 = call i32 @putchar(i32 %7), !insn.addr !43
  %9 = sext i32 %8 to i64, !insn.addr !43
  store i64 %9, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_12e3, !insn.addr !43

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12d8, %dec_label_pc_12c6, %dec_label_pc_12a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44
}

define i64 @print_row(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12e6:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !45
  %sext = mul i64 %arg1, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !46
  %1 = mul nsw i64 %0, 100, !insn.addr !47
  %2 = and i64 %0, 4294967295, !insn.addr !48
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1302

dec_label_pc_1302:                                ; preds = %dec_label_pc_1302, %dec_label_pc_12e6
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = add nsw i64 %indvars.iv.reload, %1, !insn.addr !49
  %sext4 = mul i64 %3, 4294967296
  %4 = ashr exact i64 %sext4, 30, !insn.addr !50
  %5 = add i64 %4, %arg2, !insn.addr !51
  %6 = inttoptr i64 %5 to i32*, !insn.addr !52
  %7 = load i32, i32* %6, align 4, !insn.addr !52
  %8 = srem i32 %7, 96
  %9 = sext i32 %8 to i64, !insn.addr !53
  %10 = add i64 %9, ptrtoint ([29 x i8]* @global_var_4020 to i64), !insn.addr !54
  %11 = inttoptr i64 %10 to i8*, !insn.addr !54
  %12 = load i8, i8* %11, align 1, !insn.addr !54
  %13 = sext i8 %12 to i64, !insn.addr !55
  %14 = call i64 @print_char(i64 %indvars.iv.reload, i64 %2, i64 %13), !insn.addr !56
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !57
  br i1 %exitcond, label %dec_label_pc_1378, label %dec_label_pc_1302, !insn.addr !57

dec_label_pc_1378:                                ; preds = %dec_label_pc_1302
  ret i64 %14, !insn.addr !58

; uselistorder directives
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 100, { 1, 0 }
}

define i64 @print_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_137c:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !59
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1395

dec_label_pc_1395:                                ; preds = %dec_label_pc_1395, %dec_label_pc_137c
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = call i64 @print_row(i64 %indvars.iv.reload, i64 %arg1), !insn.addr !60
  %1 = call i32 @putchar(i32 10), !insn.addr !61
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 50
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !62
  br i1 %exitcond, label %dec_label_pc_13ba, label %dec_label_pc_1395, !insn.addr !62

dec_label_pc_13ba:                                ; preds = %dec_label_pc_1395
  %2 = sext i32 %1 to i64, !insn.addr !61
  ret i64 %2, !insn.addr !63

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13be:
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %storemerge7.reg2mem = alloca i32, !insn.addr !64
  %.reg2mem14 = alloca i64, !insn.addr !64
  %.reg2mem12 = alloca i64, !insn.addr !64
  %.reg2mem10 = alloca i64, !insn.addr !64
  %.reg2mem = alloca i64, !insn.addr !64
  %storemerge56.reg2mem = alloca i32, !insn.addr !64
  %stack_var_-148 = alloca i64, align 8
  %stack_var_-152 = alloca i64, align 8
  %stack_var_-156 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !65
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !66
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202b, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !67
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !68
  %4 = call %_IO_FILE* @fopen(i8* nonnull %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202e, i64 0, i64 0)), !insn.addr !68
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !69
  %6 = icmp eq i1 %5, false, !insn.addr !70
  br i1 %6, label %dec_label_pc_1445, label %dec_label_pc_142c, !insn.addr !70

dec_label_pc_142c:                                ; preds = %dec_label_pc_13be
  %7 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2031, i64 0, i64 0)), !insn.addr !71
  call void @exit(i32 1), !insn.addr !72
  unreachable, !insn.addr !72

dec_label_pc_1445:                                ; preds = %dec_label_pc_13be
  %8 = call i32 @fseek(%_IO_FILE* %4, i32 18, i32 0), !insn.addr !73
  %9 = call i32 @fread(i64* nonnull %stack_var_-156, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !74
  %10 = call i32 @fread(i64* nonnull %stack_var_-152, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !75
  %11 = load i64, i64* %stack_var_-156, align 8, !insn.addr !76
  %12 = load i64, i64* %stack_var_-152, align 8, !insn.addr !77
  %sext = mul i64 %12, 4294967296
  %13 = ashr exact i64 %sext, 32, !insn.addr !78
  %sext2 = mul i64 %11, 4294967296
  %14 = ashr exact i64 %sext2, 32, !insn.addr !78
  %15 = mul nsw i64 %13, %14, !insn.addr !78
  %.tr = trunc i64 %15 to i32
  %16 = mul i32 %.tr, 4, !insn.addr !79
  %17 = call i64* @malloc(i32 %16), !insn.addr !79
  %18 = icmp eq i64* %17, null, !insn.addr !80
  %19 = icmp eq i1 %18, false, !insn.addr !81
  br i1 %19, label %dec_label_pc_1560.preheader, label %dec_label_pc_14c3, !insn.addr !81

dec_label_pc_1560.preheader:                      ; preds = %dec_label_pc_1445
  %20 = ptrtoint i64* %17 to i64, !insn.addr !79
  %21 = load i64, i64* %stack_var_-152, align 8, !insn.addr !82
  %22 = and i64 %21, 4294967295, !insn.addr !82
  %23 = icmp eq i64 %22, 0, !insn.addr !83
  br i1 %23, label %dec_label_pc_1572, label %dec_label_pc_154b.preheader.lr.ph, !insn.addr !83

dec_label_pc_154b.preheader.lr.ph:                ; preds = %dec_label_pc_1560.preheader
  %.pre = load i64, i64* %stack_var_-156, align 8
  store i64 %21, i64* %.reg2mem12
  store i64 %.pre, i64* %.reg2mem14
  store i32 0, i32* %storemerge7.reg2mem
  br label %dec_label_pc_154b.preheader

dec_label_pc_14c3:                                ; preds = %dec_label_pc_1445
  %24 = call i32 @puts(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !84
  call void @exit(i32 1), !insn.addr !85
  unreachable, !insn.addr !85

dec_label_pc_14f4:                                ; preds = %dec_label_pc_154b.preheader, %dec_label_pc_14f4
  %storemerge56.reload = load i32, i32* %storemerge56.reg2mem
  %25 = call i32 @fread(i64* nonnull %stack_var_-148, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !86
  %26 = load i64, i64* %stack_var_-156, align 8, !insn.addr !87
  %27 = trunc i64 %26 to i32
  %28 = mul i32 %storemerge7.reload, %27, !insn.addr !88
  %29 = add i32 %28, %storemerge56.reload, !insn.addr !89
  %30 = sext i32 %29 to i64, !insn.addr !90
  %31 = mul i64 %30, 4, !insn.addr !91
  %32 = add i64 %31, %20, !insn.addr !92
  %33 = load i64, i64* %stack_var_-148, align 8, !insn.addr !93
  %34 = trunc i64 %33 to i32, !insn.addr !93
  %35 = inttoptr i64 %32 to i32*, !insn.addr !94
  store i32 %34, i32* %35, align 4, !insn.addr !94
  %36 = add i32 %storemerge56.reload, 1, !insn.addr !95
  %37 = load i64, i64* %stack_var_-156, align 8, !insn.addr !96
  %38 = and i64 %37, 4294967295, !insn.addr !96
  %39 = sext i32 %36 to i64, !insn.addr !97
  %40 = icmp sgt i64 %38, %39, !insn.addr !97
  store i32 %36, i32* %storemerge56.reg2mem, !insn.addr !97
  br i1 %40, label %dec_label_pc_14f4, label %dec_label_pc_154b.dec_label_pc_1559_crit_edge, !insn.addr !97

dec_label_pc_154b.dec_label_pc_1559_crit_edge:    ; preds = %dec_label_pc_14f4
  %.pre9 = load i64, i64* %stack_var_-152, align 8
  store i64 %.pre9, i64* %.reg2mem
  store i64 %37, i64* %.reg2mem10
  br label %dec_label_pc_1559

dec_label_pc_1559:                                ; preds = %dec_label_pc_154b.preheader, %dec_label_pc_154b.dec_label_pc_1559_crit_edge
  %.reload11 = load i64, i64* %.reg2mem10
  %.reload = load i64, i64* %.reg2mem, !insn.addr !82
  %41 = add i32 %storemerge7.reload, 1, !insn.addr !98
  %42 = and i64 %.reload, 4294967295, !insn.addr !82
  %43 = sext i32 %41 to i64, !insn.addr !83
  %44 = icmp sgt i64 %42, %43, !insn.addr !83
  store i64 %.reload, i64* %.reg2mem12, !insn.addr !83
  store i64 %.reload11, i64* %.reg2mem14, !insn.addr !83
  store i32 %41, i32* %storemerge7.reg2mem, !insn.addr !83
  br i1 %44, label %dec_label_pc_154b.preheader, label %dec_label_pc_1572, !insn.addr !83

dec_label_pc_154b.preheader:                      ; preds = %dec_label_pc_154b.preheader.lr.ph, %dec_label_pc_1559
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  %.reload15 = load i64, i64* %.reg2mem14, !insn.addr !96
  %.reload13 = load i64, i64* %.reg2mem12
  %45 = and i64 %.reload15, 4294967295, !insn.addr !96
  %46 = icmp eq i64 %45, 0, !insn.addr !97
  store i32 0, i32* %storemerge56.reg2mem, !insn.addr !97
  store i64 %.reload13, i64* %.reg2mem, !insn.addr !97
  store i64 %.reload15, i64* %.reg2mem10, !insn.addr !97
  br i1 %46, label %dec_label_pc_1559, label %dec_label_pc_14f4, !insn.addr !97

dec_label_pc_1572:                                ; preds = %dec_label_pc_1559, %dec_label_pc_1560.preheader
  %47 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !99
  %48 = call i64 @print_image(i64 %20), !insn.addr !100
  call void @free(i64* %17), !insn.addr !101
  %49 = call i64 @__readfsqword(i64 40), !insn.addr !102
  %50 = icmp eq i64 %0, %49, !insn.addr !102
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !103
  br i1 %50, label %dec_label_pc_15af, label %dec_label_pc_15aa, !insn.addr !103

dec_label_pc_15aa:                                ; preds = %dec_label_pc_1572
  call void @__stack_chk_fail(), !insn.addr !104
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !104
  br label %dec_label_pc_15af, !insn.addr !104

dec_label_pc_15af:                                ; preds = %dec_label_pc_15aa, %dec_label_pc_1572
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !105

; uselistorder directives
  uselistorder i64 %.reload15, { 1, 0 }
  uselistorder i32 %storemerge7.reload, { 1, 0 }
  uselistorder i64 %20, { 1, 0 }
  uselistorder i64* %17, { 0, 2, 1 }
  uselistorder %_IO_FILE* %4, { 0, 1, 4, 3, 2, 5 }
  uselistorder i64* %stack_var_-120, { 1, 0 }
  uselistorder i64* %stack_var_-156, { 2, 3, 0, 4, 1 }
  uselistorder i64* %stack_var_-152, { 0, 1, 3, 2 }
  uselistorder i64* %stack_var_-148, { 1, 0 }
  uselistorder i32* %storemerge56.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem10, { 2, 0, 1 }
  uselistorder i64 4294967295, { 1, 3, 2, 0, 4, 5 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder i32 4, { 1, 0, 2, 3 }
  uselistorder i32 0, { 1, 0, 2, 3 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 0, { 0, 5, 7, 8, 6, 9, 10, 11, 12, 13, 14, 15, 16, 1, 2, 18, 4, 3, 19, 17 }
  uselistorder label %dec_label_pc_154b.preheader, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !106

; uselistorder directives
  uselistorder i32 1, { 1, 24, 23, 13, 14, 15, 16, 17, 21, 20, 19, 18, 8, 7, 6, 5, 4, 3, 2, 9, 10, 11, 0, 22, 12 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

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
!35 = !{i64 4789}
!36 = !{i64 4795}
!37 = !{i64 4800}
!38 = !{i64 4804}
!39 = !{i64 4806}
!40 = !{i64 4816}
!41 = !{i64 4810}
!42 = !{i64 4828}
!43 = !{i64 4830}
!44 = !{i64 4837}
!45 = !{i64 4838}
!46 = !{i64 4850}
!47 = !{i64 4869}
!48 = !{i64 4965}
!49 = !{i64 4875}
!50 = !{i64 4879}
!51 = !{i64 4891}
!52 = !{i64 4894}
!53 = !{i64 4943}
!54 = !{i64 4952}
!55 = !{i64 4956}
!56 = !{i64 4969}
!57 = !{i64 4982}
!58 = !{i64 4987}
!59 = !{i64 4988}
!60 = !{i64 5025}
!61 = !{i64 5035}
!62 = !{i64 5048}
!63 = !{i64 5053}
!64 = !{i64 5054}
!65 = !{i64 5069}
!66 = !{i64 5099}
!67 = !{i64 5126}
!68 = !{i64 5148}
!69 = !{i64 5157}
!70 = !{i64 5162}
!71 = !{i64 5174}
!72 = !{i64 5184}
!73 = !{i64 5206}
!74 = !{i64 5238}
!75 = !{i64 5270}
!76 = !{i64 5275}
!77 = !{i64 5281}
!78 = !{i64 5287}
!79 = !{i64 5299}
!80 = !{i64 5308}
!81 = !{i64 5313}
!82 = !{i64 5472}
!83 = !{i64 5484}
!84 = !{i64 5325}
!85 = !{i64 5335}
!86 = !{i64 5391}
!87 = !{i64 5396}
!88 = !{i64 5402}
!89 = !{i64 5417}
!90 = !{i64 5419}
!91 = !{i64 5421}
!92 = !{i64 5433}
!93 = !{i64 5436}
!94 = !{i64 5442}
!95 = !{i64 5444}
!96 = !{i64 5451}
!97 = !{i64 5463}
!98 = !{i64 5465}
!99 = !{i64 5497}
!100 = !{i64 5509}
!101 = !{i64 5521}
!102 = !{i64 5535}
!103 = !{i64 5544}
!104 = !{i64 5546}
!105 = !{i64 5552}
!106 = !{i64 5568}
