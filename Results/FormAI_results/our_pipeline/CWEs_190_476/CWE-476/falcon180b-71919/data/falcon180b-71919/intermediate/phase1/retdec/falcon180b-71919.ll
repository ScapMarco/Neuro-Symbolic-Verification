source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [19 x i8] c"Error opening file\00"
@global_var_448 = local_unnamed_addr global i64 0
@global_var_201a = constant [9 x i8] c"%d %d %d\00"
@global_var_2023 = constant [22 x i8] c"Usage: %s <filename>\0A\00"
@0 = external global i32
@global_var_400 = global i32 0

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

define i32 @function_1100(i32 %c) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i8* @function_1150(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1180(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_1190(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define %_IO_FILE* @function_11a0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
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
  %3 = call i32 @__libc_start_main(i64 5584, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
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

define i64 @get_qrcode_size(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !35
  %3 = icmp eq i1 %2, false, !insn.addr !36
  br i1 %3, label %dec_label_pc_12f3, label %dec_label_pc_12da, !insn.addr !36

dec_label_pc_12da:                                ; preds = %dec_label_pc_12a9
  %4 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !37
  call void @exit(i32 1), !insn.addr !38
  unreachable, !insn.addr !38

dec_label_pc_12f3:                                ; preds = %dec_label_pc_12a9
  %5 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !39
  %6 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !40
  %7 = sdiv i32 %6, 8
  %8 = zext i32 %7 to i64
  %9 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !41
  ret i64 %8, !insn.addr !42

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 0, 2, 1, 3 }
}

define i64 @load_qrcode(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1338:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %indvars.iv.next8.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-1064 = alloca i64, align 8
  %stack_var_-1092 = alloca i64, align 8
  %stack_var_-1088 = alloca i64, align 8
  %stack_var_-1084 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !45
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !45
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !46
  %4 = icmp eq i1 %3, false, !insn.addr !47
  br i1 %4, label %dec_label_pc_13a8, label %dec_label_pc_138f, !insn.addr !47

dec_label_pc_138f:                                ; preds = %dec_label_pc_1338
  %5 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !48
  call void @exit(i32 1), !insn.addr !49
  unreachable, !insn.addr !49

dec_label_pc_13a8:                                ; preds = %dec_label_pc_1338
  %6 = ptrtoint i64* %arg2 to i64
  %7 = call i64 @get_qrcode_size(i64 %arg1), !insn.addr !50
  %8 = trunc i64 %7 to i32, !insn.addr !51
  %9 = bitcast i64* %arg2 to i32*, !insn.addr !52
  store i32 %8, i32* %9, align 4, !insn.addr !52
  %10 = mul i32 %8, 8, !insn.addr !53
  %11 = call i64* @malloc(i32 %10), !insn.addr !53
  %12 = ptrtoint i64* %11 to i64, !insn.addr !53
  %13 = add i64 %6, 8, !insn.addr !54
  %14 = inttoptr i64 %13 to i64*, !insn.addr !54
  store i64 %12, i64* %14, align 8, !insn.addr !54
  %15 = icmp sgt i32 %8, 0, !insn.addr !55
  br i1 %15, label %dec_label_pc_13fa.lr.ph, label %dec_label_pc_14ef.preheader, !insn.addr !55

dec_label_pc_13fa.lr.ph:                          ; preds = %dec_label_pc_13a8
  %16 = mul i32 %8, 4, !insn.addr !56
  %17 = call i64* @malloc(i32 %16), !insn.addr !57
  %18 = ptrtoint i64* %17 to i64, !insn.addr !57
  store i64 %18, i64* %11, align 8, !insn.addr !58
  %wide.trip.count = and i64 %7, 4294967295
  %exitcond7 = icmp eq i64 %wide.trip.count, 1
  store i64 1, i64* %indvars.iv.next8.reg2mem, !insn.addr !55
  br i1 %exitcond7, label %dec_label_pc_14ef.preheader, label %dec_label_pc_13fa.dec_label_pc_13fa_crit_edge, !insn.addr !55

dec_label_pc_13fa.dec_label_pc_13fa_crit_edge:    ; preds = %dec_label_pc_13fa.lr.ph, %dec_label_pc_13fa.dec_label_pc_13fa_crit_edge
  %indvars.iv.next8.reload = load i64, i64* %indvars.iv.next8.reg2mem
  %.pre = load i64, i64* %14, align 8
  %19 = mul i64 %indvars.iv.next8.reload, 8, !insn.addr !59
  %20 = add i64 %19, %.pre, !insn.addr !60
  %21 = call i64* @malloc(i32 %16), !insn.addr !57
  %22 = ptrtoint i64* %21 to i64, !insn.addr !57
  %23 = inttoptr i64 %20 to i64*, !insn.addr !58
  store i64 %22, i64* %23, align 8, !insn.addr !58
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next8.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.next8.reg2mem, !insn.addr !55
  br i1 %exitcond, label %dec_label_pc_14ef.preheader, label %dec_label_pc_13fa.dec_label_pc_13fa_crit_edge, !insn.addr !55

dec_label_pc_14ef.preheader:                      ; preds = %dec_label_pc_13fa.lr.ph, %dec_label_pc_13fa.dec_label_pc_13fa_crit_edge, %dec_label_pc_13a8
  %24 = bitcast i64* %stack_var_-1064 to i8*, !insn.addr !61
  %25 = call i8* @fgets(i8* nonnull %24, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %2), !insn.addr !61
  %26 = icmp eq i8* %25, null, !insn.addr !62
  %27 = icmp eq i1 %26, false, !insn.addr !63
  br i1 %27, label %dec_label_pc_1447, label %dec_label_pc_1513, !insn.addr !63

dec_label_pc_1447:                                ; preds = %dec_label_pc_14ef.preheader, %dec_label_pc_1447
  %28 = call i32 (i8*, i8*, ...) @sscanf(i8* nonnull %24, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_201a, i64 0, i64 0), i64* nonnull %stack_var_-1092, i64* nonnull %stack_var_-1088, i64* nonnull %stack_var_-1084), !insn.addr !64
  %29 = load i64, i64* %stack_var_-1084, align 8, !insn.addr !65
  %30 = trunc i64 %29 to i32, !insn.addr !65
  %31 = icmp eq i32 %30, 1, !insn.addr !66
  %32 = icmp eq i1 %31, false, !insn.addr !67
  %33 = load i64, i64* %14, align 8
  %34 = load i64, i64* %stack_var_-1092, align 8
  %sext4 = mul i64 %34, 4294967296
  %35 = ashr exact i64 %sext4, 29
  %36 = add i64 %35, %33
  %37 = inttoptr i64 %36 to i64*
  %38 = load i64, i64* %37, align 8
  %39 = load i64, i64* %stack_var_-1088, align 8
  %sext5 = mul i64 %39, 4294967296
  %40 = ashr exact i64 %sext5, 30
  %41 = add i64 %40, %38
  %42 = inttoptr i64 %41 to i32*
  %spec.select = zext i1 %32 to i32
  store i32 %spec.select, i32* %42, align 4
  %43 = call i8* @fgets(i8* nonnull %24, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %2), !insn.addr !61
  %44 = icmp eq i8* %43, null, !insn.addr !62
  %45 = icmp eq i1 %44, false, !insn.addr !63
  br i1 %45, label %dec_label_pc_1447, label %dec_label_pc_1513, !insn.addr !63

dec_label_pc_1513:                                ; preds = %dec_label_pc_1447, %dec_label_pc_14ef.preheader
  %46 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !68
  %47 = call i64 @__readfsqword(i64 40), !insn.addr !69
  %48 = icmp eq i64 %0, %47, !insn.addr !69
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !70
  br i1 %48, label %dec_label_pc_153b, label %dec_label_pc_1536, !insn.addr !70

dec_label_pc_1536:                                ; preds = %dec_label_pc_1513
  call void @__stack_chk_fail(), !insn.addr !71
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !71
  br label %dec_label_pc_153b, !insn.addr !71

dec_label_pc_153b:                                ; preds = %dec_label_pc_1536, %dec_label_pc_1513
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !72

; uselistorder directives
  uselistorder i8* %24, { 2, 1, 0 }
  uselistorder i64 %wide.trip.count, { 1, 0 }
  uselistorder i64* %14, { 1, 0, 2 }
  uselistorder i32 %8, { 0, 2, 1, 3 }
  uselistorder %_IO_FILE* %2, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-1084, { 1, 0 }
  uselistorder i64* %stack_var_-1088, { 1, 0 }
  uselistorder i64* %stack_var_-1092, { 1, 0 }
  uselistorder i64* %indvars.iv.next8.reg2mem, { 2, 0, 1 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i8* null, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 1, 0 }
  uselistorder i64 1, { 0, 3, 1, 2 }
  uselistorder i64* (i32)* @malloc, { 2, 0, 1, 3 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1447, { 1, 0 }
  uselistorder label %dec_label_pc_14ef.preheader, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13fa.dec_label_pc_13fa_crit_edge, { 1, 0 }
}

define i64 @print_qrcode(i64* %arg1) local_unnamed_addr {
dec_label_pc_1541:
  %0 = alloca i64
  %storemerge3.reg2mem = alloca i32, !insn.addr !73
  %.reg2mem5 = alloca i64, !insn.addr !73
  %storemerge12.reg2mem = alloca i32, !insn.addr !73
  %.reg2mem = alloca i64, !insn.addr !73
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i32
  %3 = and i64 %1, 4294967295
  %4 = icmp eq i32 %2, 0, !insn.addr !74
  br i1 %4, label %dec_label_pc_15cc, label %dec_label_pc_15a8.preheader.lr.ph, !insn.addr !74

dec_label_pc_15a8.preheader.lr.ph:                ; preds = %dec_label_pc_1541
  %5 = ptrtoint i64* %arg1 to i64
  %6 = add i64 %5, 8
  %7 = inttoptr i64 %6 to i64*
  store i64 0, i64* %.reg2mem5
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_1563.lr.ph

dec_label_pc_1563:                                ; preds = %dec_label_pc_1563.lr.ph, %dec_label_pc_15a4
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %8 = load i64, i64* %7, align 8, !insn.addr !75
  %9 = add i64 %8, %27, !insn.addr !76
  %10 = inttoptr i64 %9 to i64*, !insn.addr !77
  %11 = load i64, i64* %10, align 8, !insn.addr !77
  %12 = mul i64 %.reload, 4, !insn.addr !78
  %13 = add i64 %11, %12, !insn.addr !79
  %14 = inttoptr i64 %13 to i32*, !insn.addr !80
  %15 = load i32, i32* %14, align 4, !insn.addr !80
  %16 = icmp eq i32 %15, 0, !insn.addr !81
  %17 = icmp eq i1 %16, false, !insn.addr !82
  br i1 %17, label %dec_label_pc_159a, label %dec_label_pc_158e, !insn.addr !82

dec_label_pc_158e:                                ; preds = %dec_label_pc_1563
  %18 = call i32 @putchar(i32 35), !insn.addr !83
  br label %dec_label_pc_15a4, !insn.addr !84

dec_label_pc_159a:                                ; preds = %dec_label_pc_1563
  %19 = call i32 @putchar(i32 32), !insn.addr !85
  br label %dec_label_pc_15a4, !insn.addr !85

dec_label_pc_15a4:                                ; preds = %dec_label_pc_159a, %dec_label_pc_158e
  %20 = add i32 %storemerge12.reload, 1, !insn.addr !86
  %21 = sext i32 %20 to i64, !insn.addr !87
  %22 = icmp sgt i64 %3, %21, !insn.addr !87
  store i64 %21, i64* %.reg2mem, !insn.addr !87
  store i32 %20, i32* %storemerge12.reg2mem, !insn.addr !87
  br i1 %22, label %dec_label_pc_1563, label %dec_label_pc_15b3, !insn.addr !87

dec_label_pc_15b3:                                ; preds = %dec_label_pc_15a4
  %23 = call i32 @putchar(i32 10), !insn.addr !88
  %24 = add i32 %storemerge3.reload, 1, !insn.addr !89
  %25 = sext i32 %24 to i64, !insn.addr !74
  %26 = icmp sgt i64 %3, %25, !insn.addr !74
  store i64 %25, i64* %.reg2mem5, !insn.addr !74
  store i32 %24, i32* %storemerge3.reg2mem, !insn.addr !74
  br i1 %26, label %dec_label_pc_1563.lr.ph, label %dec_label_pc_15cc, !insn.addr !74

dec_label_pc_1563.lr.ph:                          ; preds = %dec_label_pc_15b3, %dec_label_pc_15a8.preheader.lr.ph
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload6 = load i64, i64* %.reg2mem5
  %27 = mul i64 %.reload6, 8, !insn.addr !90
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_1563

dec_label_pc_15cc:                                ; preds = %dec_label_pc_15b3, %dec_label_pc_1541
  ret i64 %3, !insn.addr !91

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 1, 0 }
  uselistorder i32 (i32)* @putchar, { 0, 2, 1, 3 }
  uselistorder i1 false, { 1, 3, 2, 0, 4, 5, 6 }
  uselistorder i32 0, { 1, 6, 0, 2, 3, 4, 5 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15d0:
  %rax.0.reg2mem = alloca i64, !insn.addr !92
  %stack_var_-40 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !93
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !94
  %2 = icmp eq i32 %0, 2, !insn.addr !95
  br i1 %2, label %dec_label_pc_1620, label %dec_label_pc_15f8, !insn.addr !96

dec_label_pc_15f8:                                ; preds = %dec_label_pc_15d0
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2023, i64 0, i64 0), i8** %argv), !insn.addr !97
  call void @exit(i32 1), !insn.addr !98
  unreachable, !insn.addr !98

dec_label_pc_1620:                                ; preds = %dec_label_pc_15d0
  %4 = ptrtoint i8** %argv to i64, !insn.addr !99
  %5 = add i64 %4, 8, !insn.addr !100
  %6 = inttoptr i64 %5 to i64*, !insn.addr !101
  %7 = load i64, i64* %6, align 8, !insn.addr !101
  %8 = call i64 @load_qrcode(i64 %7, i64* nonnull %stack_var_-40), !insn.addr !102
  %9 = call i64 @print_qrcode(i64* nonnull %stack_var_-40), !insn.addr !103
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !104
  %11 = icmp eq i64 %1, %10, !insn.addr !104
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !105
  br i1 %11, label %dec_label_pc_165f, label %dec_label_pc_165a, !insn.addr !105

dec_label_pc_165a:                                ; preds = %dec_label_pc_1620
  call void @__stack_chk_fail(), !insn.addr !106
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !106
  br label %dec_label_pc_165f, !insn.addr !106

dec_label_pc_165f:                                ; preds = %dec_label_pc_165a, %dec_label_pc_1620
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !107

; uselistorder directives
  uselistorder i64 8, { 2, 0, 3, 1, 4 }
  uselistorder void (i32)* @exit, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 5, 6, 2, 1, 7, 8, 9, 10, 11, 12, 15, 4, 3, 16, 13, 14 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1664:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !108

; uselistorder directives
  uselistorder i32 1, { 2, 11, 15, 3, 22, 21, 7, 6, 5, 4, 1, 12, 13, 19, 18, 17, 16, 9, 8, 14, 0, 20, 10 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!34 = !{i64 4810}
!35 = !{i64 4819}
!36 = !{i64 4824}
!37 = !{i64 4836}
!38 = !{i64 4846}
!39 = !{i64 4868}
!40 = !{i64 4880}
!41 = !{i64 4910}
!42 = !{i64 4919}
!43 = !{i64 4920}
!44 = !{i64 4950}
!45 = !{i64 4985}
!46 = !{i64 4997}
!47 = !{i64 5005}
!48 = !{i64 5017}
!49 = !{i64 5027}
!50 = !{i64 5042}
!51 = !{i64 5047}
!52 = !{i64 5066}
!53 = !{i64 5083}
!54 = !{i64 5098}
!55 = !{i64 5184}
!56 = !{i64 5122}
!57 = !{i64 5157}
!58 = !{i64 5162}
!59 = !{i64 5146}
!60 = !{i64 5150}
!61 = !{i64 5381}
!62 = !{i64 5386}
!63 = !{i64 5389}
!64 = !{i64 5237}
!65 = !{i64 5242}
!66 = !{i64 5248}
!67 = !{i64 5251}
!68 = !{i64 5405}
!69 = !{i64 5419}
!70 = !{i64 5428}
!71 = !{i64 5430}
!72 = !{i64 5440}
!73 = !{i64 5441}
!74 = !{i64 5578}
!75 = !{i64 5479}
!76 = !{i64 5493}
!77 = !{i64 5496}
!78 = !{i64 5505}
!79 = !{i64 5509}
!80 = !{i64 5512}
!81 = !{i64 5514}
!82 = !{i64 5516}
!83 = !{i64 5523}
!84 = !{i64 5528}
!85 = !{i64 5535}
!86 = !{i64 5540}
!87 = !{i64 5553}
!88 = !{i64 5560}
!89 = !{i64 5565}
!90 = !{i64 5489}
!91 = !{i64 5583}
!92 = !{i64 5584}
!93 = !{i64 5596}
!94 = !{i64 5603}
!95 = !{i64 5618}
!96 = !{i64 5622}
!97 = !{i64 5649}
!98 = !{i64 5659}
!99 = !{i64 5664}
!100 = !{i64 5668}
!101 = !{i64 5672}
!102 = !{i64 5685}
!103 = !{i64 5697}
!104 = !{i64 5711}
!105 = !{i64 5720}
!106 = !{i64 5722}
!107 = !{i64 5728}
!108 = !{i64 5744}
