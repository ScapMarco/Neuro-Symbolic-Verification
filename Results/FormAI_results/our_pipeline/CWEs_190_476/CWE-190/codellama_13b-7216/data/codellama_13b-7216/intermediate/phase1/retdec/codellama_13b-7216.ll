source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4024 = external local_unnamed_addr global i64
@global_var_2008 = constant [24 x i8] c"Usage: %s <image_file>\0A\00"
@global_var_2020 = constant [3 x i8] c"rb\00"
@global_var_2028 = constant [31 x i8] c"Failed to open image file: %s\0A\00"
@global_var_2047 = constant [9 x i8] c"%d %d %d\00"
@global_var_2050 = constant [24 x i8] c"Invalid image file: %s\0A\00"
@global_var_4010 = constant [11 x i8] c"I love you\00"
@global_var_2068 = constant [3 x i8] c"wb\00"
@global_var_206b = constant [11 x i8] c"output.bmp\00"
@global_var_2078 = constant [39 x i8] c"Failed to open output file: output.bmp\00"
@global_var_209f = constant [3 x i8] c"BM\00"
@global_var_20a2 = constant [3 x i8] c"%d\00"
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

define i32 @function_1110(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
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

define i32 @function_1150(i8* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @strlen(i8* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1160() local_unnamed_addr {
dec_label_pc_1160:
  call void @__stack_chk_fail(), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1170(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1180(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_1190(i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define %_IO_FILE* @function_11a0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define i32 @function_11b0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 4777, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 16424, !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* inttoptr (i64 16420 to i8*), align 4, !insn.addr !23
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
  store i8 1, i8* bitcast (i64* @global_var_4024 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.1.reg2mem = alloca i64, !insn.addr !34
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-80 = alloca i64, align 8
  %stack_var_-76 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !35
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %2 = icmp sgt i32 %0, 1, !insn.addr !37
  br i1 %2, label %dec_label_pc_12fa, label %dec_label_pc_12d2, !insn.addr !37

dec_label_pc_12d2:                                ; preds = %dec_label_pc_12a9
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2008, i64 0, i64 0), i8** %argv), !insn.addr !38
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_1713, !insn.addr !39

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12a9
  %4 = ptrtoint i8** %argv to i64, !insn.addr !40
  %5 = add i64 %4, 8, !insn.addr !41
  %6 = inttoptr i64 %5 to i64*, !insn.addr !42
  %7 = load i64, i64* %6, align 8, !insn.addr !42
  %8 = inttoptr i64 %7 to i8*, !insn.addr !43
  %9 = call %_IO_FILE* @fopen(i8* %8, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !43
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !44
  %11 = icmp eq i1 %10, false, !insn.addr !45
  br i1 %11, label %dec_label_pc_134e, label %dec_label_pc_1322, !insn.addr !45

dec_label_pc_1322:                                ; preds = %dec_label_pc_12fa
  %12 = load i64, i64* %6, align 8, !insn.addr !46
  %13 = inttoptr i64 %12 to i8*, !insn.addr !47
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0), i8* %13), !insn.addr !47
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_1713, !insn.addr !48

dec_label_pc_134e:                                ; preds = %dec_label_pc_12fa
  %15 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %9, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2047, i64 0, i64 0), i64* nonnull %stack_var_-80, i64* nonnull %stack_var_-76, i64* nonnull %stack_var_-72), !insn.addr !49
  %16 = load i64, i64* %stack_var_-80, align 8, !insn.addr !50
  %17 = trunc i64 %16 to i32, !insn.addr !51
  %18 = icmp slt i32 %17, 1
  br i1 %18, label %dec_label_pc_138b, label %dec_label_pc_137c, !insn.addr !52

dec_label_pc_137c:                                ; preds = %dec_label_pc_134e
  %19 = load i64, i64* %stack_var_-76, align 8, !insn.addr !53
  %20 = trunc i64 %19 to i32, !insn.addr !54
  %21 = icmp slt i32 %20, 1
  br i1 %21, label %dec_label_pc_138b, label %dec_label_pc_1383, !insn.addr !55

dec_label_pc_1383:                                ; preds = %dec_label_pc_137c
  %22 = load i64, i64* %stack_var_-72, align 8, !insn.addr !56
  %23 = trunc i64 %22 to i32, !insn.addr !56
  %24 = icmp eq i32 %23, 3, !insn.addr !57
  br i1 %24, label %dec_label_pc_13c3, label %dec_label_pc_138b, !insn.addr !58

dec_label_pc_138b:                                ; preds = %dec_label_pc_1383, %dec_label_pc_137c, %dec_label_pc_134e
  %25 = load i64, i64* %6, align 8, !insn.addr !59
  %26 = inttoptr i64 %25 to i8*, !insn.addr !60
  %27 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2050, i64 0, i64 0), i8* %26), !insn.addr !60
  %28 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !61
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_1713, !insn.addr !62

dec_label_pc_13c3:                                ; preds = %dec_label_pc_1383
  %sext = mul i64 %16, 4294967296
  %sext5 = mul i64 %19, 4294967296
  %29 = ashr exact i64 %sext5, 32, !insn.addr !63
  %sext6 = mul i64 %22, 4294967296
  %30 = ashr exact i64 %sext6, 32, !insn.addr !64
  %sext7 = mul i64 %sext, %29
  %31 = ashr exact i64 %sext7, 32, !insn.addr !64
  %32 = mul nsw i64 %30, %31, !insn.addr !64
  %.tr = trunc i64 %32 to i32
  %33 = mul i32 %.tr, 4, !insn.addr !65
  %34 = call i64* @malloc(i32 %33), !insn.addr !65
  %35 = load i64, i64* %stack_var_-80, align 8, !insn.addr !66
  %36 = load i64, i64* %stack_var_-76, align 8, !insn.addr !67
  %sext9 = mul i64 %35, 4294967296
  %sext10 = mul i64 %36, 4294967296
  %37 = ashr exact i64 %sext10, 32, !insn.addr !68
  %38 = load i64, i64* %stack_var_-72, align 8, !insn.addr !69
  %sext11 = mul i64 %38, 4294967296
  %39 = ashr exact i64 %sext11, 32, !insn.addr !70
  %sext12 = mul i64 %sext9, %37
  %40 = ashr exact i64 %sext12, 32, !insn.addr !70
  %41 = mul nsw i64 %40, %39, !insn.addr !70
  %42 = trunc i64 %41 to i32, !insn.addr !70
  %43 = call i32 @fread(i64* %34, i32 %42, i32 1, %_IO_FILE* %9), !insn.addr !71
  %44 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !72
  %45 = load i64, i64* %stack_var_-80, align 8, !insn.addr !73
  %46 = load i64, i64* %stack_var_-76, align 8, !insn.addr !74
  %sext13 = mul i64 %45, 4294967296
  %sext14 = mul i64 %46, 4294967296
  %47 = ashr exact i64 %sext14, 32, !insn.addr !75
  %48 = load i64, i64* %stack_var_-72, align 8, !insn.addr !76
  %sext15 = mul i64 %48, 4294967296
  %49 = ashr exact i64 %sext15, 32, !insn.addr !77
  %sext16 = mul i64 %sext13, %47
  %50 = ashr exact i64 %sext16, 32, !insn.addr !77
  %51 = mul nsw i64 %50, %49, !insn.addr !77
  %52 = trunc i64 %51 to i32, !insn.addr !77
  %53 = icmp sgt i32 %52, 0, !insn.addr !78
  br i1 %53, label %dec_label_pc_1438.preheader, label %dec_label_pc_14da, !insn.addr !78

dec_label_pc_1438.preheader:                      ; preds = %dec_label_pc_13c3
  %54 = ptrtoint i64* %34 to i64, !insn.addr !65
  %wide.trip.count = and i64 %51, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1438

dec_label_pc_1438:                                ; preds = %dec_label_pc_1438.preheader, %dec_label_pc_14ca
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %55 = load i32, i32* inttoptr (i64 16416 to i32*), align 32, !insn.addr !79
  %56 = trunc i64 %indvars.iv.reload to i32
  %57 = ashr i32 %56, 31, !insn.addr !80
  %58 = zext i32 %57 to i64, !insn.addr !81
  %59 = mul i64 %58, 4294967296, !insn.addr !81
  %60 = or i64 %59, %indvars.iv.reload, !insn.addr !81
  %61 = zext i32 %55 to i64, !insn.addr !81
  %62 = srem i64 %60, %61, !insn.addr !81
  %63 = trunc i64 %62 to i32, !insn.addr !82
  %64 = icmp eq i32 %63, 0, !insn.addr !82
  %65 = icmp eq i1 %64, false, !insn.addr !83
  br i1 %65, label %dec_label_pc_14ca, label %dec_label_pc_144c, !insn.addr !83

dec_label_pc_144c:                                ; preds = %dec_label_pc_1438
  %66 = mul i64 %indvars.iv.reload, 4, !insn.addr !84
  %67 = add i64 %66, %54, !insn.addr !85
  %68 = inttoptr i64 %67 to i32*, !insn.addr !86
  %69 = load i32, i32* %68, align 4, !insn.addr !86
  %70 = ashr i32 %69, 1, !insn.addr !87
  %71 = mul i32 %69, 128, !insn.addr !88
  %72 = or i32 %71, %70, !insn.addr !89
  %73 = call i32 @strlen(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_4010, i64 0, i64 0)), !insn.addr !90
  %74 = sext i32 %73 to i64, !insn.addr !90
  %75 = urem i64 %indvars.iv.reload, %74
  %76 = add i64 %75, ptrtoint ([11 x i8]* @global_var_4010 to i64), !insn.addr !91
  %77 = inttoptr i64 %76 to i8*, !insn.addr !91
  %78 = load i8, i8* %77, align 1, !insn.addr !91
  %79 = sext i8 %78 to i32, !insn.addr !92
  %80 = xor i32 %72, %79, !insn.addr !92
  store i32 %80, i32* %68, align 4, !insn.addr !93
  br label %dec_label_pc_14ca, !insn.addr !93

dec_label_pc_14ca:                                ; preds = %dec_label_pc_144c, %dec_label_pc_1438
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !78
  br i1 %exitcond, label %dec_label_pc_14da, label %dec_label_pc_1438, !insn.addr !78

dec_label_pc_14da:                                ; preds = %dec_label_pc_14ca, %dec_label_pc_13c3
  %81 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_206b, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !94
  %82 = icmp eq %_IO_FILE* %81, null, !insn.addr !95
  %83 = icmp eq i1 %82, false, !insn.addr !96
  br i1 %83, label %dec_label_pc_1523, label %dec_label_pc_14fe, !insn.addr !96

dec_label_pc_14fe:                                ; preds = %dec_label_pc_14da
  %84 = call i32 @puts(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2078, i64 0, i64 0)), !insn.addr !97
  call void @free(i64* %34), !insn.addr !98
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1713, !insn.addr !99

dec_label_pc_1523:                                ; preds = %dec_label_pc_14da
  %85 = call i32 @fwrite(i64* bitcast ([3 x i8]* @global_var_209f to i64*), i32 1, i32 2, %_IO_FILE* %81), !insn.addr !100
  %86 = load i64, i64* %stack_var_-80, align 8, !insn.addr !101
  %87 = load i64, i64* %stack_var_-76, align 8, !insn.addr !102
  %sext17 = mul i64 %86, 4294967296
  %88 = ashr exact i64 %sext17, 32, !insn.addr !103
  %sext18 = mul i64 %87, 4294967296
  %89 = ashr exact i64 %sext18, 32, !insn.addr !103
  %90 = mul nsw i64 %88, 3, !insn.addr !103
  %91 = mul i64 %90, %89, !insn.addr !104
  %92 = add i64 %91, 54, !insn.addr !105
  %93 = and i64 %92, 4294967295, !insn.addr !105
  %94 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 %93), !insn.addr !106
  %95 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 0), !insn.addr !107
  %96 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 54), !insn.addr !108
  %97 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 40), !insn.addr !109
  %98 = load i64, i64* %stack_var_-80, align 8, !insn.addr !110
  %99 = and i64 %98, 4294967295, !insn.addr !110
  %100 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 %99), !insn.addr !111
  %101 = load i64, i64* %stack_var_-76, align 8, !insn.addr !112
  %102 = and i64 %101, 4294967295, !insn.addr !112
  %103 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 %102), !insn.addr !113
  %104 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 1), !insn.addr !114
  %105 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 24), !insn.addr !115
  %106 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 0), !insn.addr !116
  %107 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 0), !insn.addr !117
  %108 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 0), !insn.addr !118
  %109 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %81, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a2, i64 0, i64 0), i64 0), !insn.addr !119
  %110 = load i64, i64* %stack_var_-80, align 8, !insn.addr !120
  %111 = load i64, i64* %stack_var_-76, align 8, !insn.addr !121
  %sext19 = mul i64 %110, 4294967296
  %sext20 = mul i64 %111, 4294967296
  %112 = ashr exact i64 %sext20, 32, !insn.addr !122
  %113 = load i64, i64* %stack_var_-72, align 8, !insn.addr !123
  %sext21 = mul i64 %113, 4294967296
  %114 = ashr exact i64 %sext21, 32, !insn.addr !124
  %sext22 = mul i64 %sext19, %112
  %115 = ashr exact i64 %sext22, 32, !insn.addr !124
  %116 = mul nsw i64 %115, %114, !insn.addr !124
  %117 = trunc i64 %116 to i32, !insn.addr !124
  %118 = call i32 @fwrite(i64* %34, i32 %117, i32 1, %_IO_FILE* %81), !insn.addr !125
  %119 = call i32 @fclose(%_IO_FILE* %81), !insn.addr !126
  call void @free(i64* %34), !insn.addr !127
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !128
  br label %dec_label_pc_1713, !insn.addr !128

dec_label_pc_1713:                                ; preds = %dec_label_pc_1523, %dec_label_pc_14fe, %dec_label_pc_138b, %dec_label_pc_1322, %dec_label_pc_12d2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %120 = call i64 @__readfsqword(i64 40), !insn.addr !129
  %121 = icmp eq i64 %1, %120, !insn.addr !129
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !130
  br i1 %121, label %dec_label_pc_1727, label %dec_label_pc_1722, !insn.addr !130

dec_label_pc_1722:                                ; preds = %dec_label_pc_1713
  call void @__stack_chk_fail(), !insn.addr !131
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !131
  br label %dec_label_pc_1727, !insn.addr !131

dec_label_pc_1727:                                ; preds = %dec_label_pc_1722, %dec_label_pc_1713
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !132

; uselistorder directives
  uselistorder %_IO_FILE* %81, { 1, 0, 5, 4, 3, 2, 9, 8, 7, 6, 13, 12, 11, 10, 14, 15 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 4, 3, 1 }
  uselistorder i64* %34, { 0, 1, 2, 4, 3 }
  uselistorder %_IO_FILE* %9, { 1, 0, 2, 3, 4 }
  uselistorder i64* %6, { 1, 0, 2 }
  uselistorder i64* %stack_var_-72, { 1, 2, 3, 4, 0 }
  uselistorder i64* %stack_var_-76, { 1, 2, 3, 4, 5, 6, 0 }
  uselistorder i64* %stack_var_-80, { 1, 2, 3, 4, 5, 6, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 5, 2, 1 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 10, 11, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 12 }
  uselistorder i64 54, { 1, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder [11 x i8]* @global_var_4010, { 1, 0 }
  uselistorder i64 4294967295, { 1, 2, 3, 0 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i1 false, { 1, 0, 2, 3 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 1, { 5, 2, 4, 3, 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 24, 25, 26, 27, 28, 6, 7, 8, 9, 10, 11, 12, 13, 4, 5, 1, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 29, 3, 2, 30 }
  uselistorder i64 40, { 1, 0, 2 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1438, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1730:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !133

; uselistorder directives
  uselistorder i32 1, { 1, 8, 9, 16, 10, 6, 7, 11, 14, 13, 12, 4, 3, 2, 0, 15, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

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
!35 = !{i64 4790}
!36 = !{i64 4797}
!37 = !{i64 4816}
!38 = !{i64 4843}
!39 = !{i64 4853}
!40 = !{i64 4858}
!41 = !{i64 4862}
!42 = !{i64 4866}
!43 = !{i64 4882}
!44 = !{i64 4891}
!45 = !{i64 4896}
!46 = !{i64 4906}
!47 = !{i64 4927}
!48 = !{i64 4937}
!49 = !{i64 4976}
!50 = !{i64 4981}
!51 = !{i64 4984}
!52 = !{i64 4986}
!53 = !{i64 4988}
!54 = !{i64 4991}
!55 = !{i64 4993}
!56 = !{i64 4995}
!57 = !{i64 4998}
!58 = !{i64 5001}
!59 = !{i64 5011}
!60 = !{i64 5032}
!61 = !{i64 5044}
!62 = !{i64 5054}
!63 = !{i64 5065}
!64 = !{i64 5071}
!65 = !{i64 5083}
!66 = !{i64 5092}
!67 = !{i64 5095}
!68 = !{i64 5098}
!69 = !{i64 5101}
!70 = !{i64 5104}
!71 = !{i64 5129}
!72 = !{i64 5141}
!73 = !{i64 5146}
!74 = !{i64 5149}
!75 = !{i64 5152}
!76 = !{i64 5155}
!77 = !{i64 5158}
!78 = !{i64 5332}
!79 = !{i64 5176}
!80 = !{i64 5185}
!81 = !{i64 5186}
!82 = !{i64 5192}
!83 = !{i64 5194}
!84 = !{i64 5201}
!85 = !{i64 5213}
!86 = !{i64 5216}
!87 = !{i64 5224}
!88 = !{i64 5231}
!89 = !{i64 5234}
!90 = !{i64 5255}
!91 = !{i64 5287}
!92 = !{i64 5294}
!93 = !{i64 5320}
!94 = !{i64 5358}
!95 = !{i64 5367}
!96 = !{i64 5372}
!97 = !{i64 5384}
!98 = !{i64 5396}
!99 = !{i64 5406}
!100 = !{i64 5438}
!101 = !{i64 5443}
!102 = !{i64 5446}
!103 = !{i64 5449}
!104 = !{i64 5456}
!105 = !{i64 5458}
!106 = !{i64 5483}
!107 = !{i64 5515}
!108 = !{i64 5547}
!109 = !{i64 5579}
!110 = !{i64 5584}
!111 = !{i64 5609}
!112 = !{i64 5614}
!113 = !{i64 5639}
!114 = !{i64 5671}
!115 = !{i64 5703}
!116 = !{i64 5735}
!117 = !{i64 5767}
!118 = !{i64 5799}
!119 = !{i64 5831}
!120 = !{i64 5836}
!121 = !{i64 5839}
!122 = !{i64 5842}
!123 = !{i64 5845}
!124 = !{i64 5848}
!125 = !{i64 5873}
!126 = !{i64 5885}
!127 = !{i64 5897}
!128 = !{i64 5902}
!129 = !{i64 5911}
!130 = !{i64 5920}
!131 = !{i64 5922}
!132 = !{i64 5932}
!133 = !{i64 5948}
