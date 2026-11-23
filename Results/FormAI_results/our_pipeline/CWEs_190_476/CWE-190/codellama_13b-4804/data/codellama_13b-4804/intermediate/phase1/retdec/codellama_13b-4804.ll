source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_200a = constant [25 x i8] c"Error opening image file\00"
@global_var_2023 = constant [6 x i8] c"%d %d\00"
@global_var_2030 = constant [31 x i8] c"Image dimensions are too large\00"
@global_var_2050 = constant [39 x i8] c"Error allocating memory for image data\00"
@global_var_2077 = constant [3 x i8] c"%c\00"
@global_var_207c = constant [26 x i8] c"Error opening output file\00"
@global_var_2096 = constant [4 x i8] c"###\00"
@global_var_209a = constant [4 x i8] c"***\00"
@global_var_209e = constant [4 x i8] c"+++\00"
@global_var_20a2 = constant [5 x i8] c"====\00"
@global_var_20a7 = constant [5 x i8] c"@@@@\00"
@global_var_20ac = constant [5 x i8] c"$$$$\00"
@global_var_20b8 = constant [39 x i8] c"Usage: %s <input_image> <output_file>\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"w\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c"r\00"
@global_var_207a = constant [2 x i8] c"w\00"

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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10e0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10e0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10f0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1110(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1140(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define %_IO_FILE* @function_1160(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i32 @function_1170(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 5446, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @convert_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %storemerge11.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem15 = alloca i64, !insn.addr !32
  %storemerge814.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-52 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !34
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !35
  %4 = icmp eq i1 %3, false, !insn.addr !36
  br i1 %4, label %dec_label_pc_12c1, label %dec_label_pc_12ad, !insn.addr !36

dec_label_pc_12ad:                                ; preds = %dec_label_pc_1269
  %5 = call i32 @puts(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !37
  br label %dec_label_pc_1530, !insn.addr !38

dec_label_pc_12c1:                                ; preds = %dec_label_pc_1269
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2023, i64 0, i64 0), i64* nonnull %stack_var_-56, i64* nonnull %stack_var_-52), !insn.addr !39
  %7 = load i64, i64* %stack_var_-56, align 8, !insn.addr !40
  %8 = trunc i64 %7 to i32, !insn.addr !40
  %9 = icmp sgt i32 %8, 80, !insn.addr !41
  br i1 %9, label %dec_label_pc_12f1, label %dec_label_pc_12e9, !insn.addr !41

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12c1
  %10 = load i64, i64* %stack_var_-52, align 8, !insn.addr !42
  %11 = trunc i64 %10 to i32, !insn.addr !42
  %12 = icmp slt i32 %11, 25, !insn.addr !43
  br i1 %12, label %dec_label_pc_1311, label %dec_label_pc_12f1, !insn.addr !43

dec_label_pc_12f1:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_12c1
  %13 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !44
  %14 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !45
  br label %dec_label_pc_1530, !insn.addr !46

dec_label_pc_1311:                                ; preds = %dec_label_pc_12e9
  %sext = mul i64 %10, 4294967296
  %15 = ashr exact i64 %sext, 32, !insn.addr !47
  %sext3 = mul i64 %7, 4294967296
  %16 = ashr exact i64 %sext3, 32, !insn.addr !47
  %17 = mul nsw i64 %15, %16, !insn.addr !47
  %18 = trunc i64 %17 to i32, !insn.addr !47
  %19 = call i64* @malloc(i32 %18), !insn.addr !48
  %20 = icmp eq i64* %19, null, !insn.addr !49
  %21 = icmp eq i1 %20, false, !insn.addr !50
  br i1 %21, label %dec_label_pc_1384.preheader, label %dec_label_pc_132f, !insn.addr !50

dec_label_pc_1384.preheader:                      ; preds = %dec_label_pc_1311
  %22 = ptrtoint i64* %19 to i64, !insn.addr !48
  %23 = load i64, i64* %stack_var_-56, align 8, !insn.addr !51
  %24 = load i64, i64* %stack_var_-52, align 8, !insn.addr !52
  %sext412 = mul i64 %24, 4294967296
  %25 = ashr exact i64 %sext412, 32, !insn.addr !53
  %sext513 = mul i64 %23, 4294967296
  %26 = ashr exact i64 %sext513, 32, !insn.addr !53
  %27 = mul nsw i64 %25, %26, !insn.addr !53
  %28 = and i64 %27, 4294967295, !insn.addr !53
  %29 = icmp eq i64 %28, 0, !insn.addr !54
  store i64 0, i64* %.reg2mem, !insn.addr !54
  store i32 0, i32* %storemerge814.reg2mem, !insn.addr !54
  br i1 %29, label %dec_label_pc_1392, label %dec_label_pc_1358, !insn.addr !54

dec_label_pc_132f:                                ; preds = %dec_label_pc_1311
  %30 = call i32 @puts(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !55
  %31 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !56
  br label %dec_label_pc_1530, !insn.addr !57

dec_label_pc_1358:                                ; preds = %dec_label_pc_1384.preheader, %dec_label_pc_1358
  %storemerge814.reload = load i32, i32* %storemerge814.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %32 = add i64 %.reload, %22, !insn.addr !58
  %33 = inttoptr i64 %32 to i8*, !insn.addr !59
  %34 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2077, i64 0, i64 0), i8* %33), !insn.addr !59
  %35 = add i32 %storemerge814.reload, 1, !insn.addr !60
  %36 = load i64, i64* %stack_var_-56, align 8, !insn.addr !51
  %37 = load i64, i64* %stack_var_-52, align 8, !insn.addr !52
  %sext4 = mul i64 %37, 4294967296
  %38 = ashr exact i64 %sext4, 32, !insn.addr !53
  %sext5 = mul i64 %36, 4294967296
  %39 = ashr exact i64 %sext5, 32, !insn.addr !53
  %40 = mul nsw i64 %38, %39, !insn.addr !53
  %41 = and i64 %40, 4294967295, !insn.addr !53
  %42 = sext i32 %35 to i64, !insn.addr !54
  %43 = icmp sgt i64 %41, %42, !insn.addr !54
  store i64 %42, i64* %.reg2mem, !insn.addr !54
  store i32 %35, i32* %storemerge814.reg2mem, !insn.addr !54
  br i1 %43, label %dec_label_pc_1358, label %dec_label_pc_1392, !insn.addr !54

dec_label_pc_1392:                                ; preds = %dec_label_pc_1358, %dec_label_pc_1384.preheader
  %44 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !61
  %45 = inttoptr i64 %arg2 to i8*, !insn.addr !62
  %46 = call %_IO_FILE* @fopen(i8* %45, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_207a, i64 0, i64 0)), !insn.addr !62
  %47 = icmp eq %_IO_FILE* %46, null, !insn.addr !63
  %48 = icmp eq i1 %47, false, !insn.addr !64
  br i1 %48, label %dec_label_pc_1506.preheader, label %dec_label_pc_13bf, !insn.addr !64

dec_label_pc_1506.preheader:                      ; preds = %dec_label_pc_1392
  %49 = load i64, i64* %stack_var_-56, align 8, !insn.addr !65
  %50 = load i64, i64* %stack_var_-52, align 8, !insn.addr !66
  %sext69 = mul i64 %50, 4294967296
  %51 = ashr exact i64 %sext69, 32, !insn.addr !67
  %sext710 = mul i64 %49, 4294967296
  %52 = ashr exact i64 %sext710, 32, !insn.addr !67
  %53 = mul nsw i64 %51, %52, !insn.addr !67
  %54 = and i64 %53, 4294967295, !insn.addr !67
  %55 = icmp eq i64 %54, 0, !insn.addr !68
  store i64 0, i64* %.reg2mem15, !insn.addr !68
  store i32 0, i32* %storemerge11.reg2mem, !insn.addr !68
  br i1 %55, label %dec_label_pc_1518, label %dec_label_pc_13df, !insn.addr !68

dec_label_pc_13bf:                                ; preds = %dec_label_pc_1392
  %56 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_207c, i64 0, i64 0)), !insn.addr !69
  br label %dec_label_pc_1530, !insn.addr !70

dec_label_pc_13df:                                ; preds = %dec_label_pc_1506.preheader, %dec_label_pc_1502
  %storemerge11.reload = load i32, i32* %storemerge11.reg2mem
  %.reload16 = load i64, i64* %.reg2mem15
  %57 = add i64 %.reload16, %22, !insn.addr !71
  %58 = inttoptr i64 %57 to i8*, !insn.addr !72
  %59 = load i8, i8* %58, align 1, !insn.addr !72
  %60 = icmp eq i8 %59, 32, !insn.addr !73
  %61 = icmp eq i1 %60, false, !insn.addr !74
  br i1 %61, label %dec_label_pc_140e, label %dec_label_pc_13f8, !insn.addr !74

dec_label_pc_13f8:                                ; preds = %dec_label_pc_13df
  %62 = call i32 @fputc(i32 32, %_IO_FILE* %46), !insn.addr !75
  br label %dec_label_pc_1502, !insn.addr !76

dec_label_pc_140e:                                ; preds = %dec_label_pc_13df
  %63 = icmp eq i8 %59, 35, !insn.addr !77
  %64 = icmp eq i1 %63, false, !insn.addr !78
  br i1 %64, label %dec_label_pc_1439, label %dec_label_pc_1414, !insn.addr !78

dec_label_pc_1414:                                ; preds = %dec_label_pc_140e
  %65 = call i32 @fwrite(i64* bitcast ([4 x i8]* @global_var_2096 to i64*), i32 1, i32 3, %_IO_FILE* %46), !insn.addr !79
  br label %dec_label_pc_1502, !insn.addr !80

dec_label_pc_1439:                                ; preds = %dec_label_pc_140e
  %66 = icmp eq i8 %59, 42, !insn.addr !81
  %67 = icmp eq i1 %66, false, !insn.addr !82
  br i1 %67, label %dec_label_pc_1464, label %dec_label_pc_143f, !insn.addr !82

dec_label_pc_143f:                                ; preds = %dec_label_pc_1439
  %68 = call i32 @fwrite(i64* bitcast ([4 x i8]* @global_var_209a to i64*), i32 1, i32 3, %_IO_FILE* %46), !insn.addr !83
  br label %dec_label_pc_1502, !insn.addr !84

dec_label_pc_1464:                                ; preds = %dec_label_pc_1439
  %69 = icmp eq i8 %59, 43, !insn.addr !85
  %70 = icmp eq i1 %69, false, !insn.addr !86
  br i1 %70, label %dec_label_pc_148c, label %dec_label_pc_146a, !insn.addr !86

dec_label_pc_146a:                                ; preds = %dec_label_pc_1464
  %71 = call i32 @fwrite(i64* bitcast ([4 x i8]* @global_var_209e to i64*), i32 1, i32 3, %_IO_FILE* %46), !insn.addr !87
  br label %dec_label_pc_1502, !insn.addr !88

dec_label_pc_148c:                                ; preds = %dec_label_pc_1464
  %72 = icmp eq i8 %59, 61, !insn.addr !89
  %73 = icmp eq i1 %72, false, !insn.addr !90
  br i1 %73, label %dec_label_pc_14b4, label %dec_label_pc_1492, !insn.addr !90

dec_label_pc_1492:                                ; preds = %dec_label_pc_148c
  %74 = call i32 @fwrite(i64* bitcast ([5 x i8]* @global_var_20a2 to i64*), i32 1, i32 4, %_IO_FILE* %46), !insn.addr !91
  br label %dec_label_pc_1502, !insn.addr !92

dec_label_pc_14b4:                                ; preds = %dec_label_pc_148c
  %75 = icmp eq i8 %59, 64, !insn.addr !93
  %76 = icmp eq i1 %75, false, !insn.addr !94
  br i1 %76, label %dec_label_pc_14dc, label %dec_label_pc_14ba, !insn.addr !94

dec_label_pc_14ba:                                ; preds = %dec_label_pc_14b4
  %77 = call i32 @fwrite(i64* bitcast ([5 x i8]* @global_var_20a7 to i64*), i32 1, i32 4, %_IO_FILE* %46), !insn.addr !95
  br label %dec_label_pc_1502, !insn.addr !96

dec_label_pc_14dc:                                ; preds = %dec_label_pc_14b4
  %78 = icmp eq i8 %59, 36, !insn.addr !97
  %79 = icmp eq i1 %78, false, !insn.addr !98
  br i1 %79, label %dec_label_pc_1502, label %dec_label_pc_14e2, !insn.addr !98

dec_label_pc_14e2:                                ; preds = %dec_label_pc_14dc
  %80 = call i32 @fwrite(i64* bitcast ([5 x i8]* @global_var_20ac to i64*), i32 1, i32 4, %_IO_FILE* %46), !insn.addr !99
  br label %dec_label_pc_1502, !insn.addr !99

dec_label_pc_1502:                                ; preds = %dec_label_pc_14e2, %dec_label_pc_14dc, %dec_label_pc_14ba, %dec_label_pc_1492, %dec_label_pc_146a, %dec_label_pc_143f, %dec_label_pc_1414, %dec_label_pc_13f8
  %81 = add i32 %storemerge11.reload, 1, !insn.addr !100
  %82 = load i64, i64* %stack_var_-56, align 8, !insn.addr !65
  %83 = load i64, i64* %stack_var_-52, align 8, !insn.addr !66
  %sext6 = mul i64 %83, 4294967296
  %84 = ashr exact i64 %sext6, 32, !insn.addr !67
  %sext7 = mul i64 %82, 4294967296
  %85 = ashr exact i64 %sext7, 32, !insn.addr !67
  %86 = mul nsw i64 %84, %85, !insn.addr !67
  %87 = and i64 %86, 4294967295, !insn.addr !67
  %88 = sext i32 %81 to i64, !insn.addr !68
  %89 = icmp sgt i64 %87, %88, !insn.addr !68
  store i64 %88, i64* %.reg2mem15, !insn.addr !68
  store i32 %81, i32* %storemerge11.reg2mem, !insn.addr !68
  br i1 %89, label %dec_label_pc_13df, label %dec_label_pc_1518, !insn.addr !68

dec_label_pc_1518:                                ; preds = %dec_label_pc_1502, %dec_label_pc_1506.preheader
  %90 = call i32 @fclose(%_IO_FILE* %46), !insn.addr !101
  call void @free(i64* %19), !insn.addr !102
  br label %dec_label_pc_1530, !insn.addr !102

dec_label_pc_1530:                                ; preds = %dec_label_pc_1518, %dec_label_pc_13bf, %dec_label_pc_132f, %dec_label_pc_12f1, %dec_label_pc_12ad
  %91 = call i64 @__readfsqword(i64 40), !insn.addr !103
  %92 = icmp eq i64 %0, %91, !insn.addr !103
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !104
  br i1 %92, label %dec_label_pc_1544, label %dec_label_pc_153f, !insn.addr !104

dec_label_pc_153f:                                ; preds = %dec_label_pc_1530
  call void @__stack_chk_fail(), !insn.addr !105
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !105
  br label %dec_label_pc_1544, !insn.addr !105

dec_label_pc_1544:                                ; preds = %dec_label_pc_153f, %dec_label_pc_1530
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !106

; uselistorder directives
  uselistorder %_IO_FILE* %46, { 0, 7, 6, 5, 4, 3, 2, 1, 8 }
  uselistorder i64* %19, { 0, 2, 1 }
  uselistorder %_IO_FILE* %2, { 1, 2, 0, 3, 4, 5 }
  uselistorder i64* %stack_var_-52, { 3, 1, 4, 0, 5, 2 }
  uselistorder i64* %stack_var_-56, { 3, 1, 4, 0, 5, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge814.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem15, { 2, 0, 1 }
  uselistorder i32* %storemerge11.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 5, 4, 3, 2, 1, 0, 6 }
  uselistorder i64 4294967295, { 2, 1, 3, 0 }
  uselistorder i64 32, { 4, 5, 2, 3, 6, 7, 0, 1, 8, 9 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 3, 2, 1, 0, 4 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 2, 0, 3, 1, 4 }
  uselistorder label %dec_label_pc_13df, { 1, 0 }
  uselistorder label %dec_label_pc_1358, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1546:
  %storemerge.reg2mem = alloca i64, !insn.addr !107
  %0 = trunc i64 %argc to i32, !insn.addr !108
  %1 = icmp eq i32 %0, 3, !insn.addr !109
  br i1 %1, label %dec_label_pc_1584, label %dec_label_pc_155f, !insn.addr !110

dec_label_pc_155f:                                ; preds = %dec_label_pc_1546
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_20b8, i64 0, i64 0), i8** %argv), !insn.addr !111
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !112
  br label %dec_label_pc_15aa, !insn.addr !112

dec_label_pc_1584:                                ; preds = %dec_label_pc_1546
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 16, !insn.addr !113
  %5 = inttoptr i64 %4 to i64*, !insn.addr !114
  %6 = load i64, i64* %5, align 8, !insn.addr !114
  %7 = add i64 %3, 8, !insn.addr !115
  %8 = inttoptr i64 %7 to i64*, !insn.addr !116
  %9 = load i64, i64* %8, align 8, !insn.addr !116
  %10 = call i64 @convert_image(i64 %9, i64 %6), !insn.addr !117
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !118
  br label %dec_label_pc_15aa, !insn.addr !118

dec_label_pc_15aa:                                ; preds = %dec_label_pc_1584, %dec_label_pc_155f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !119

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 16, 17, 1, 20, 21, 2, 10, 5, 6, 18, 19, 22, 23, 3, 11, 24, 25, 26, 27, 28, 29, 7, 8, 31, 9, 4, 32, 12, 13, 14, 15, 30 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !120

; uselistorder directives
  uselistorder i32 1, { 1, 2, 18, 9, 10, 11, 12, 13, 14, 19, 16, 15, 7, 6, 5, 4, 3, 0, 17, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4733}
!34 = !{i64 4765}
!35 = !{i64 4774}
!36 = !{i64 4779}
!37 = !{i64 4791}
!38 = !{i64 4796}
!39 = !{i64 4828}
!40 = !{i64 4833}
!41 = !{i64 4839}
!42 = !{i64 4841}
!43 = !{i64 4847}
!44 = !{i64 4859}
!45 = !{i64 4871}
!46 = !{i64 4876}
!47 = !{i64 4887}
!48 = !{i64 4895}
!49 = !{i64 4904}
!50 = !{i64 4909}
!51 = !{i64 4996}
!52 = !{i64 4999}
!53 = !{i64 5002}
!54 = !{i64 5008}
!55 = !{i64 4921}
!56 = !{i64 4933}
!57 = !{i64 4938}
!58 = !{i64 4962}
!59 = !{i64 4987}
!60 = !{i64 4992}
!61 = !{i64 5017}
!62 = !{i64 5039}
!63 = !{i64 5048}
!64 = !{i64 5053}
!65 = !{i64 5382}
!66 = !{i64 5385}
!67 = !{i64 5388}
!68 = !{i64 5394}
!69 = !{i64 5065}
!70 = !{i64 5070}
!71 = !{i64 5097}
!72 = !{i64 5100}
!73 = !{i64 5106}
!74 = !{i64 5110}
!75 = !{i64 5124}
!76 = !{i64 5129}
!77 = !{i64 5134}
!78 = !{i64 5138}
!79 = !{i64 5167}
!80 = !{i64 5172}
!81 = !{i64 5177}
!82 = !{i64 5181}
!83 = !{i64 5210}
!84 = !{i64 5215}
!85 = !{i64 5220}
!86 = !{i64 5224}
!87 = !{i64 5253}
!88 = !{i64 5258}
!89 = !{i64 5260}
!90 = !{i64 5264}
!91 = !{i64 5293}
!92 = !{i64 5298}
!93 = !{i64 5300}
!94 = !{i64 5304}
!95 = !{i64 5333}
!96 = !{i64 5338}
!97 = !{i64 5340}
!98 = !{i64 5344}
!99 = !{i64 5373}
!100 = !{i64 5378}
!101 = !{i64 5407}
!102 = !{i64 5419}
!103 = !{i64 5428}
!104 = !{i64 5437}
!105 = !{i64 5439}
!106 = !{i64 5445}
!107 = !{i64 5446}
!108 = !{i64 5458}
!109 = !{i64 5465}
!110 = !{i64 5469}
!111 = !{i64 5496}
!112 = !{i64 5506}
!113 = !{i64 5512}
!114 = !{i64 5516}
!115 = !{i64 5523}
!116 = !{i64 5527}
!117 = !{i64 5536}
!118 = !{i64 5541}
!119 = !{i64 5547}
!120 = !{i64 5560}
