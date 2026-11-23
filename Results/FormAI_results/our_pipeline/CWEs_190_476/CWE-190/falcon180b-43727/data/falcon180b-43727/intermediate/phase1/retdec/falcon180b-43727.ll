source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [9 x i8] c".:-=+*#@\00"
@global_var_2018 = constant [34 x i8] c"Usage: %s input_file output_file\0A\00"
@global_var_203a = constant [3 x i8] c"rb\00"
@global_var_203d = constant [26 x i8] c"Error opening input file.\00"
@global_var_2059 = constant [27 x i8] c"Error opening output file.\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"w\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2057 = constant [2 x i8] c"w\00"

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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1130(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define %_IO_FILE* @function_1150(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5135, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @image_to_ascii(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %xmm0.111.reg2mem = alloca i128, !insn.addr !31
  %storemerge12.reg2mem = alloca i32, !insn.addr !31
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !31
  %storemerge78.reg2mem = alloca i32, !insn.addr !31
  %xmm0.09.reg2mem = alloca i128, !insn.addr !31
  %storemerge510.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem = alloca i64, !insn.addr !31
  %stack_var_-52 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-60 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %1 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !33
  %2 = call i32 @fread(i64* nonnull %stack_var_-60, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !33
  %3 = call i32 @fread(i64* nonnull %stack_var_-56, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !34
  %4 = call i32 @fread(i64* nonnull %stack_var_-52, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !35
  %5 = load i64, i64* %stack_var_-60, align 8, !insn.addr !36
  %6 = load i64, i64* %stack_var_-56, align 8, !insn.addr !37
  %sext = mul i64 %6, 4294967296
  %7 = ashr exact i64 %sext, 32, !insn.addr !38
  %sext1 = mul i64 %5, 4294967296
  %8 = ashr exact i64 %sext1, 32, !insn.addr !38
  %9 = mul nsw i64 %7, %8, !insn.addr !38
  %10 = trunc i64 %9 to i32, !insn.addr !38
  %11 = call i64* @malloc(i32 %10), !insn.addr !39
  %12 = ptrtoint i64* %11 to i64, !insn.addr !39
  %13 = load i64, i64* %stack_var_-60, align 8, !insn.addr !40
  %14 = load i64, i64* %stack_var_-56, align 8, !insn.addr !41
  %sext2 = mul i64 %14, 4294967296
  %15 = ashr exact i64 %sext2, 32, !insn.addr !42
  %sext3 = mul i64 %13, 4294967296
  %16 = ashr exact i64 %sext3, 32, !insn.addr !42
  %17 = mul nsw i64 %15, %16, !insn.addr !42
  %18 = trunc i64 %17 to i32, !insn.addr !42
  %19 = call i32 @fread(i64* %11, i32 %18, i32 1, %_IO_FILE* %1), !insn.addr !43
  %20 = load i64, i64* %stack_var_-56, align 8, !insn.addr !44
  %21 = and i64 %20, 4294967295, !insn.addr !44
  %22 = icmp eq i64 %21, 0, !insn.addr !45
  %.pre = inttoptr i64 %arg2 to %_IO_FILE*
  store i32 0, i32* %storemerge12.reg2mem, !insn.addr !45
  br i1 %22, label %dec_label_pc_13d4, label %dec_label_pc_13a7.preheader, !insn.addr !45

dec_label_pc_1316:                                ; preds = %dec_label_pc_13a7.preheader, %dec_label_pc_13a3
  %xmm0.09.reload = load i128, i128* %xmm0.09.reg2mem
  %storemerge510.reload = load i32, i32* %storemerge510.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %23 = trunc i64 %.reload to i32
  %24 = mul i32 %storemerge12.reload, %23, !insn.addr !46
  %25 = add i32 %24, %storemerge510.reload, !insn.addr !47
  %26 = sext i32 %25 to i64, !insn.addr !48
  %27 = add i64 %26, %12, !insn.addr !49
  %28 = inttoptr i64 %27 to i8*, !insn.addr !50
  %29 = load i8, i8* %28, align 1, !insn.addr !50
  %30 = load i64, i64* %stack_var_-52, align 8, !insn.addr !51
  %.lhs.trunc = zext i8 %29 to i32
  %.rhs.trunc = trunc i64 %30 to i32
  %31 = udiv i32 %.lhs.trunc, %.rhs.trunc
  %32 = mul i32 %31, 256, !insn.addr !52
  %33 = call i128 @__asm_pxor(i128 %xmm0.09.reload, i128 %xmm0.09.reload), !insn.addr !53
  %34 = call i128 @__asm_cvtsi2sd(i32 %32), !insn.addr !54
  %35 = call i32 @__asm_cvttsd2si(i128 %34), !insn.addr !55
  store i32 0, i32* %storemerge78.reg2mem
  br label %dec_label_pc_135b

dec_label_pc_135b:                                ; preds = %dec_label_pc_135b, %dec_label_pc_1316
  %storemerge78.reload = load i32, i32* %storemerge78.reg2mem
  %36 = mul nuw nsw i32 %storemerge78.reload, 3, !insn.addr !56
  %37 = ashr i32 %35, %36
  %38 = urem i32 %37, 8, !insn.addr !57
  %39 = zext i32 %38 to i64
  %40 = add i64 %39, ptrtoint ([9 x i8]* @global_var_2008 to i64), !insn.addr !58
  %41 = inttoptr i64 %40 to i8*, !insn.addr !58
  %42 = load i8, i8* %41, align 1, !insn.addr !58
  %43 = sext i8 %42 to i32, !insn.addr !59
  %44 = call i32 @fputc(i32 %43, %_IO_FILE* %.pre), !insn.addr !60
  %45 = add nuw nsw i32 %storemerge78.reload, 1, !insn.addr !61
  %exitcond = icmp eq i32 %45, 8
  store i32 %45, i32* %storemerge78.reg2mem, !insn.addr !62
  br i1 %exitcond, label %dec_label_pc_13a3, label %dec_label_pc_135b, !insn.addr !62

dec_label_pc_13a3:                                ; preds = %dec_label_pc_135b
  %46 = add i32 %storemerge510.reload, 1, !insn.addr !63
  %47 = load i64, i64* %stack_var_-60, align 8, !insn.addr !64
  %48 = and i64 %47, 4294967295, !insn.addr !64
  %49 = sext i32 %46 to i64, !insn.addr !65
  %50 = icmp sgt i64 %48, %49, !insn.addr !65
  store i64 %47, i64* %.reg2mem, !insn.addr !65
  store i32 %46, i32* %storemerge510.reg2mem, !insn.addr !65
  store i128 %34, i128* %xmm0.09.reg2mem, !insn.addr !65
  store i128 %34, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !65
  br i1 %50, label %dec_label_pc_1316, label %dec_label_pc_13b3, !insn.addr !65

dec_label_pc_13b3:                                ; preds = %dec_label_pc_13a3, %dec_label_pc_13a7.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %51 = call i32 @fputc(i32 10, %_IO_FILE* %.pre), !insn.addr !66
  %52 = add i32 %storemerge12.reload, 1, !insn.addr !67
  %53 = load i64, i64* %stack_var_-56, align 8, !insn.addr !44
  %54 = and i64 %53, 4294967295, !insn.addr !44
  %55 = sext i32 %52 to i64, !insn.addr !45
  %56 = icmp sgt i64 %54, %55, !insn.addr !45
  store i32 %52, i32* %storemerge12.reg2mem, !insn.addr !45
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.111.reg2mem, !insn.addr !45
  br i1 %56, label %dec_label_pc_13a7.preheader, label %dec_label_pc_13d4, !insn.addr !45

dec_label_pc_13a7.preheader:                      ; preds = %dec_label_pc_1249, %dec_label_pc_13b3
  %xmm0.111.reload = load i128, i128* %xmm0.111.reg2mem
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %57 = load i64, i64* %stack_var_-60, align 8, !insn.addr !64
  %58 = and i64 %57, 4294967295, !insn.addr !64
  %59 = icmp eq i64 %58, 0, !insn.addr !65
  store i64 %57, i64* %.reg2mem, !insn.addr !65
  store i32 0, i32* %storemerge510.reg2mem, !insn.addr !65
  store i128 %xmm0.111.reload, i128* %xmm0.09.reg2mem, !insn.addr !65
  store i128 %xmm0.111.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !65
  br i1 %59, label %dec_label_pc_13b3, label %dec_label_pc_1316, !insn.addr !65

dec_label_pc_13d4:                                ; preds = %dec_label_pc_13b3, %dec_label_pc_1249
  call void @free(i64* %11), !insn.addr !68
  %60 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !69
  %61 = call i32 @fclose(%_IO_FILE* %.pre), !insn.addr !70
  %62 = call i64 @__readfsqword(i64 40), !insn.addr !71
  %63 = icmp eq i64 %0, %62, !insn.addr !71
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !72
  br i1 %63, label %dec_label_pc_140d, label %dec_label_pc_1408, !insn.addr !72

dec_label_pc_1408:                                ; preds = %dec_label_pc_13d4
  call void @__stack_chk_fail(), !insn.addr !73
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !73
  br label %dec_label_pc_140d, !insn.addr !73

dec_label_pc_140d:                                ; preds = %dec_label_pc_1408, %dec_label_pc_13d4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !74

; uselistorder directives
  uselistorder i32 %storemerge12.reload, { 1, 0 }
  uselistorder i128 %xmm0.111.reload, { 1, 0 }
  uselistorder i128 %xmm0.09.reload, { 1, 0 }
  uselistorder %_IO_FILE* %.pre, { 0, 2, 1 }
  uselistorder i64* %stack_var_-60, { 0, 2, 3, 4, 1 }
  uselistorder i64* %stack_var_-56, { 2, 0, 3, 4, 1 }
  uselistorder i64* %stack_var_-52, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge510.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm0.09.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge78.reg2mem, { 1, 0, 2 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge12.reg2mem, { 0, 2, 1 }
  uselistorder i32 8, { 1, 0 }
  uselistorder i32 0, { 2, 1, 0 }
  uselistorder i64 4294967295, { 1, 3, 2, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_13a7.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13b3, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_140f:
  %rax.0.reg2mem = alloca i64, !insn.addr !75
  %0 = trunc i64 %argc to i32, !insn.addr !76
  %1 = icmp eq i32 %0, 3, !insn.addr !77
  br i1 %1, label %dec_label_pc_1450, label %dec_label_pc_1428, !insn.addr !78

dec_label_pc_1428:                                ; preds = %dec_label_pc_140f
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2018, i64 0, i64 0), i8** %argv), !insn.addr !79
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !80
  br label %dec_label_pc_1508, !insn.addr !80

dec_label_pc_1450:                                ; preds = %dec_label_pc_140f
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 8, !insn.addr !81
  %5 = inttoptr i64 %4 to i64*, !insn.addr !82
  %6 = load i64, i64* %5, align 8, !insn.addr !82
  %7 = inttoptr i64 %6 to i8*, !insn.addr !83
  %8 = call %_IO_FILE* @fopen(i8* %7, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_203a, i64 0, i64 0)), !insn.addr !83
  %9 = icmp eq %_IO_FILE* %8, null, !insn.addr !84
  %10 = icmp eq i1 %9, false, !insn.addr !85
  br i1 %10, label %dec_label_pc_148e, label %dec_label_pc_1478, !insn.addr !85

dec_label_pc_1478:                                ; preds = %dec_label_pc_1450
  %11 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_203d, i64 0, i64 0)), !insn.addr !86
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !87
  br label %dec_label_pc_1508, !insn.addr !87

dec_label_pc_148e:                                ; preds = %dec_label_pc_1450
  %12 = add i64 %3, 16, !insn.addr !88
  %13 = inttoptr i64 %12 to i64*, !insn.addr !89
  %14 = load i64, i64* %13, align 8, !insn.addr !89
  %15 = inttoptr i64 %14 to i8*, !insn.addr !90
  %16 = call %_IO_FILE* @fopen(i8* %15, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2057, i64 0, i64 0)), !insn.addr !90
  %17 = icmp eq %_IO_FILE* %16, null, !insn.addr !91
  %18 = icmp eq i1 %17, false, !insn.addr !92
  br i1 %18, label %dec_label_pc_14d8, label %dec_label_pc_14b6, !insn.addr !92

dec_label_pc_14b6:                                ; preds = %dec_label_pc_148e
  %19 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2059, i64 0, i64 0)), !insn.addr !93
  %20 = call i32 @fclose(%_IO_FILE* %8), !insn.addr !94
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !95
  br label %dec_label_pc_1508, !insn.addr !95

dec_label_pc_14d8:                                ; preds = %dec_label_pc_148e
  %21 = ptrtoint %_IO_FILE* %16 to i64, !insn.addr !96
  %22 = ptrtoint %_IO_FILE* %8 to i64, !insn.addr !97
  %23 = call i64 @image_to_ascii(i64 %22, i64 %21), !insn.addr !98
  %24 = call i32 @fclose(%_IO_FILE* %8), !insn.addr !99
  %25 = call i32 @fclose(%_IO_FILE* %16), !insn.addr !100
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !101
  br label %dec_label_pc_1508, !insn.addr !101

dec_label_pc_1508:                                ; preds = %dec_label_pc_14d8, %dec_label_pc_14b6, %dec_label_pc_1478, %dec_label_pc_1428
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !102

; uselistorder directives
  uselistorder %_IO_FILE* %16, { 1, 0, 2 }
  uselistorder %_IO_FILE* %8, { 2, 1, 0, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 1, { 2, 1, 0 }
  uselistorder i64 0, { 0, 10, 11, 3, 4, 12, 13, 14, 15, 16, 17, 1, 6, 7, 19, 5, 2, 20, 8, 9, 18 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_150c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !103

; uselistorder directives
  uselistorder i32 1, { 1, 2, 22, 21, 20, 12, 13, 14, 15, 18, 17, 16, 10, 9, 8, 7, 6, 5, 4, 3, 0, 19, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i32 @__asm_cvttsd2si(i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4701}
!33 = !{i64 4740}
!34 = !{i64 4769}
!35 = !{i64 4798}
!36 = !{i64 4803}
!37 = !{i64 4806}
!38 = !{i64 4809}
!39 = !{i64 4817}
!40 = !{i64 4826}
!41 = !{i64 4829}
!42 = !{i64 4832}
!43 = !{i64 4857}
!44 = !{i64 5064}
!45 = !{i64 5070}
!46 = !{i64 4889}
!47 = !{i64 4898}
!48 = !{i64 4900}
!49 = !{i64 4907}
!50 = !{i64 4910}
!51 = !{i64 4919}
!52 = !{i64 4928}
!53 = !{i64 4931}
!54 = !{i64 4935}
!55 = !{i64 4939}
!56 = !{i64 4980}
!57 = !{i64 4984}
!58 = !{i64 4996}
!59 = !{i64 5010}
!60 = !{i64 5012}
!61 = !{i64 5017}
!62 = !{i64 5025}
!63 = !{i64 5027}
!64 = !{i64 5031}
!65 = !{i64 5037}
!66 = !{i64 5055}
!67 = !{i64 5060}
!68 = !{i64 5083}
!69 = !{i64 5095}
!70 = !{i64 5107}
!71 = !{i64 5117}
!72 = !{i64 5126}
!73 = !{i64 5128}
!74 = !{i64 5134}
!75 = !{i64 5135}
!76 = !{i64 5147}
!77 = !{i64 5154}
!78 = !{i64 5158}
!79 = !{i64 5185}
!80 = !{i64 5195}
!81 = !{i64 5204}
!82 = !{i64 5208}
!83 = !{i64 5224}
!84 = !{i64 5233}
!85 = !{i64 5238}
!86 = !{i64 5250}
!87 = !{i64 5260}
!88 = !{i64 5266}
!89 = !{i64 5270}
!90 = !{i64 5286}
!91 = !{i64 5295}
!92 = !{i64 5300}
!93 = !{i64 5312}
!94 = !{i64 5324}
!95 = !{i64 5334}
!96 = !{i64 5336}
!97 = !{i64 5340}
!98 = !{i64 5350}
!99 = !{i64 5362}
!100 = !{i64 5374}
!101 = !{i64 5379}
!102 = !{i64 5385}
!103 = !{i64 5400}
