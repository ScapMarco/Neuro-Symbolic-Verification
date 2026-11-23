source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [24 x i8] c"Enter the image width: \00"
@global_var_2020 = constant [3 x i8] c"%d\00"
@global_var_2023 = constant [25 x i8] c"Enter the image height: \00"
@global_var_203c = constant [28 x i8] c"Enter the x minimum value: \00"
@global_var_2058 = constant [4 x i8] c"%lf\00"
@global_var_205c = constant [28 x i8] c"Enter the x maximum value: \00"
@global_var_2078 = constant [28 x i8] c"Enter the y minimum value: \00"
@global_var_2094 = constant [28 x i8] c"Enter the y maximum value: \00"
@global_var_2108 = local_unnamed_addr constant i64 4652007308841189376
@global_var_2110 = local_unnamed_addr constant i64 4643176031446892544
@global_var_20b0 = constant [21 x i8] c"mandelbrot_%dx%d.bmp\00"
@global_var_20c5 = constant [3 x i8] c"wb\00"
@global_var_20c8 = constant [35 x i8] c"Error: could not open output file.\00"
@global_var_20eb = constant [25 x i8] c"Image saved to file: %s\0A\00"
@0 = external global i32
@global_var_3e7 = global i1 false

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

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define %_IO_FILE* @function_1130(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1150(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define void @function_1160(i32 %status) local_unnamed_addr {
dec_label_pc_1160:
  call void @exit(i32 %status), !insn.addr !15
  ret void, !insn.addr !15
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
  %3 = call i32 @__libc_start_main(i64 4941, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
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

define i128 @mandelbrot() local_unnamed_addr {
dec_label_pc_1269:
  %0 = alloca i128
  %xmm0.1.reg2mem = alloca i128, !insn.addr !32
  %stack_var_-44.0.lcssa.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-40.01.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-32.02.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-44.03.reg2mem = alloca i32, !insn.addr !32
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = call i64 @__asm_movsd(i128 %2), !insn.addr !33
  %4 = call i64 @__asm_movsd(i128 %1), !insn.addr !34
  %5 = call i128 @__asm_pxor(i128 %2, i128 %2), !insn.addr !35
  %6 = call i64 @__asm_movsd(i128 %5), !insn.addr !36
  %7 = call i128 @__asm_pxor(i128 %5, i128 %5), !insn.addr !37
  %8 = call i64 @__asm_movsd(i128 %7), !insn.addr !38
  %9 = call i128 @__asm_movsd.1(i64 %3), !insn.addr !39
  %10 = call i64 @__asm_movsd(i128 %9), !insn.addr !40
  %11 = call i128 @__asm_movsd.1(i64 %4), !insn.addr !41
  %12 = call i64 @__asm_movsd(i128 %11), !insn.addr !42
  store i32 0, i32* %stack_var_-44.03.reg2mem, !insn.addr !43
  store i64 %12, i64* %stack_var_-32.02.reg2mem, !insn.addr !43
  store i64 %10, i64* %stack_var_-40.01.reg2mem, !insn.addr !43
  store i32 0, i32* %stack_var_-44.0.lcssa.reg2mem, !insn.addr !43
  store i128 %11, i128* %xmm0.1.reg2mem, !insn.addr !43
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3e7 to i32), i32 0), label %dec_label_pc_1342, label %dec_label_pc_1317, !insn.addr !43

dec_label_pc_12aa:                                ; preds = %dec_label_pc_1317
  %13 = call i128 @__asm_movsd.1(i64 %stack_var_-40.01.reload), !insn.addr !44
  %14 = call i128 @__asm_movapd(i128 %13), !insn.addr !45
  %15 = call i128 @__asm_mulsd(i128 %14, i128 %13), !insn.addr !46
  %16 = call i128 @__asm_movsd.1(i64 %stack_var_-32.02.reload), !insn.addr !47
  %17 = call i128 @__asm_movapd(i128 %16), !insn.addr !48
  %18 = call i128 @__asm_mulsd(i128 %17, i128 %16), !insn.addr !49
  %19 = call i128 @__asm_subsd(i128 %15, i128 %18), !insn.addr !50
  %20 = call i128 @__asm_movapd(i128 %19), !insn.addr !51
  %21 = call i128 @__asm_movsd.1(i64 %3), !insn.addr !52
  %22 = call i128 @__asm_addsd(i128 %20, i128 %21), !insn.addr !53
  %23 = call i64 @__asm_movsd(i128 %22), !insn.addr !54
  %24 = call i128 @__asm_movsd.1(i64 %stack_var_-40.01.reload), !insn.addr !55
  %25 = call i128 @__asm_addsd(i128 %24, i128 %24), !insn.addr !56
  %26 = call i128 @__asm_mulsd.2(i128 %25, i64 %stack_var_-32.02.reload), !insn.addr !57
  %27 = call i128 @__asm_movsd.1(i64 %4), !insn.addr !58
  %28 = call i128 @__asm_addsd(i128 %26, i128 %27), !insn.addr !59
  %29 = call i64 @__asm_movsd(i128 %28), !insn.addr !60
  %30 = call i128 @__asm_movsd.1(i64 %23), !insn.addr !61
  %31 = call i64 @__asm_movsd(i128 %30), !insn.addr !62
  %32 = call i128 @__asm_movsd.1(i64 %29), !insn.addr !63
  %33 = call i64 @__asm_movsd(i128 %32), !insn.addr !64
  %34 = add i32 %stack_var_-44.03.reload, 1, !insn.addr !65
  %35 = icmp sgt i32 %34, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !43
  store i32 %34, i32* %stack_var_-44.03.reg2mem, !insn.addr !43
  store i64 %33, i64* %stack_var_-32.02.reg2mem, !insn.addr !43
  store i64 %31, i64* %stack_var_-40.01.reg2mem, !insn.addr !43
  store i32 %34, i32* %stack_var_-44.0.lcssa.reg2mem, !insn.addr !43
  store i128 %32, i128* %xmm0.1.reg2mem, !insn.addr !43
  br i1 %35, label %dec_label_pc_1342, label %dec_label_pc_1317, !insn.addr !43

dec_label_pc_1317:                                ; preds = %dec_label_pc_1269, %dec_label_pc_12aa
  %stack_var_-40.01.reload = load i64, i64* %stack_var_-40.01.reg2mem
  %stack_var_-32.02.reload = load i64, i64* %stack_var_-32.02.reg2mem
  %stack_var_-44.03.reload = load i32, i32* %stack_var_-44.03.reg2mem
  %36 = call i128 @__asm_movsd.1(i64 %stack_var_-40.01.reload), !insn.addr !66
  %37 = call i32 @__asm_cvttsd2si(i128 %36), !insn.addr !67
  %38 = sub i32 0, %37, !insn.addr !68
  %39 = icmp slt i32 %37, 0, !insn.addr !68
  %40 = select i1 %39, i32 %38, i32 %37, !insn.addr !69
  %41 = call i128 @__asm_movsd.1(i64 %stack_var_-32.02.reload), !insn.addr !70
  %42 = call i32 @__asm_cvttsd2si(i128 %41), !insn.addr !71
  %43 = sub i32 0, %42, !insn.addr !72
  %44 = icmp slt i32 %43, 0, !insn.addr !72
  %45 = icmp eq i1 %44, false, !insn.addr !73
  %46 = select i1 %45, i32 %43, i32 %42, !insn.addr !73
  %47 = add i32 %46, %40, !insn.addr !74
  %48 = icmp slt i32 %47, 4, !insn.addr !75
  store i32 %stack_var_-44.03.reload, i32* %stack_var_-44.0.lcssa.reg2mem, !insn.addr !75
  store i128 %41, i128* %xmm0.1.reg2mem, !insn.addr !75
  br i1 %48, label %dec_label_pc_12aa, label %dec_label_pc_1342, !insn.addr !75

dec_label_pc_1342:                                ; preds = %dec_label_pc_12aa, %dec_label_pc_1317, %dec_label_pc_1269
  %xmm0.1.reload = load i128, i128* %xmm0.1.reg2mem
  %stack_var_-44.0.lcssa.reload = load i32, i32* %stack_var_-44.0.lcssa.reg2mem
  %49 = call i128 @__asm_pxor(i128 %xmm0.1.reload, i128 %xmm0.1.reload), !insn.addr !76
  %50 = call i128 @__asm_cvtsi2sd(i32 %stack_var_-44.0.lcssa.reload), !insn.addr !77
  ret i128 %50, !insn.addr !78

; uselistorder directives
  uselistorder i64 %stack_var_-32.02.reload, { 2, 1, 0 }
  uselistorder i64 %stack_var_-40.01.reload, { 2, 1, 0 }
  uselistorder i128 %24, { 1, 0 }
  uselistorder i128 %16, { 1, 0 }
  uselistorder i128 %13, { 1, 0 }
  uselistorder i128 %5, { 2, 1, 0 }
  uselistorder i32* %stack_var_-44.03.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-32.02.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-40.01.reg2mem, { 0, 2, 1 }
  uselistorder i128* %0, { 1, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e7 to i32), { 1, 0 }
  uselistorder label %dec_label_pc_1342, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1317, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_134d:
  %rax.0.reg2mem = alloca i64, !insn.addr !79
  %.lcssa.reg2mem = alloca i64, !insn.addr !79
  %.reg2mem31 = alloca i64, !insn.addr !79
  %xmm0.19.reg2mem = alloca i128, !insn.addr !79
  %storemerge10.reg2mem = alloca i32, !insn.addr !79
  %.reg2mem29 = alloca i64, !insn.addr !79
  %.reg2mem27 = alloca i64, !insn.addr !79
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !79
  %.reg2mem25 = alloca i64, !insn.addr !79
  %.reg2mem = alloca i64, !insn.addr !79
  %xmm0.07.reg2mem = alloca i128, !insn.addr !79
  %storemerge68.reg2mem = alloca i32, !insn.addr !79
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-144 = alloca i64, align 8
  %stack_var_-152 = alloca i64, align 8
  %stack_var_-160 = alloca i64, align 8
  %stack_var_-176 = alloca i64, align 8
  %stack_var_-180 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !80
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !81
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-180), !insn.addr !82
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2023, i64 0, i64 0)), !insn.addr !83
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-176), !insn.addr !84
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_203c, i64 0, i64 0)), !insn.addr !85
  %6 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2058, i64 0, i64 0), i64* nonnull %stack_var_-160), !insn.addr !86
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_205c, i64 0, i64 0)), !insn.addr !87
  %8 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2058, i64 0, i64 0), i64* nonnull %stack_var_-152), !insn.addr !88
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2078, i64 0, i64 0)), !insn.addr !89
  %10 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2058, i64 0, i64 0), i64* nonnull %stack_var_-144), !insn.addr !90
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2094, i64 0, i64 0)), !insn.addr !91
  %12 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2058, i64 0, i64 0), i64* nonnull %stack_var_-136), !insn.addr !92
  %13 = load i64, i64* %stack_var_-152, align 8, !insn.addr !93
  %14 = call i128 @__asm_movsd.1(i64 %13), !insn.addr !93
  %15 = load i64, i64* %stack_var_-160, align 8, !insn.addr !94
  %16 = call i128 @__asm_movsd.1(i64 %15), !insn.addr !94
  %17 = call i128 @__asm_subsd(i128 %14, i128 %16), !insn.addr !95
  %18 = load i64, i64* %stack_var_-180, align 8, !insn.addr !96
  %19 = trunc i64 %18 to i32, !insn.addr !96
  %20 = call i128 @__asm_pxor(i128 %16, i128 %16), !insn.addr !97
  %21 = call i128 @__asm_cvtsi2sd(i32 %19), !insn.addr !98
  %22 = call i128 @__asm_divsd(i128 %17, i128 %21), !insn.addr !99
  %23 = call i64 @__asm_movsd(i128 %22), !insn.addr !100
  %24 = load i64, i64* %stack_var_-136, align 8, !insn.addr !101
  %25 = call i128 @__asm_movsd.1(i64 %24), !insn.addr !101
  %26 = load i64, i64* %stack_var_-144, align 8, !insn.addr !102
  %27 = call i128 @__asm_movsd.1(i64 %26), !insn.addr !102
  %28 = call i128 @__asm_subsd(i128 %25, i128 %27), !insn.addr !103
  %29 = load i64, i64* %stack_var_-176, align 8, !insn.addr !104
  %30 = trunc i64 %29 to i32, !insn.addr !104
  %31 = call i128 @__asm_pxor(i128 %27, i128 %27), !insn.addr !105
  %32 = call i128 @__asm_cvtsi2sd(i32 %30), !insn.addr !106
  %33 = call i128 @__asm_divsd(i128 %28, i128 %32), !insn.addr !107
  %34 = call i64 @__asm_movsd(i128 %33), !insn.addr !108
  %35 = load i64, i64* %stack_var_-180, align 8, !insn.addr !109
  %36 = load i64, i64* %stack_var_-176, align 8, !insn.addr !110
  %sext = mul i64 %36, 4294967296
  %37 = ashr exact i64 %sext, 32, !insn.addr !111
  %sext2 = mul i64 %35, 4294967296
  %38 = ashr exact i64 %sext2, 32, !insn.addr !111
  %39 = mul nsw i64 %37, %38, !insn.addr !111
  %40 = trunc i64 %39 to i32, !insn.addr !111
  %41 = call i64* @malloc(i32 %40), !insn.addr !112
  %42 = ptrtoint i64* %41 to i64, !insn.addr !112
  %43 = load i64, i64* %stack_var_-176, align 8, !insn.addr !113
  %44 = and i64 %43, 4294967295, !insn.addr !113
  %45 = icmp eq i64 %44, 0, !insn.addr !114
  %.pre16 = load i64, i64* %stack_var_-180, align 8
  store i64 %43, i64* %.reg2mem27, !insn.addr !114
  store i64 %.pre16, i64* %.reg2mem29, !insn.addr !114
  store i32 0, i32* %storemerge10.reg2mem, !insn.addr !114
  store i128 %33, i128* %xmm0.19.reg2mem, !insn.addr !114
  store i64 %.pre16, i64* %.reg2mem31, !insn.addr !114
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !114
  br i1 %45, label %dec_label_pc_1623, label %dec_label_pc_15f8.preheader, !insn.addr !114

dec_label_pc_1522:                                ; preds = %dec_label_pc_15f8.preheader, %dec_label_pc_1522
  %xmm0.07.reload = load i128, i128* %xmm0.07.reg2mem
  %storemerge68.reload = load i32, i32* %storemerge68.reg2mem
  %46 = call i128 @__asm_pxor(i128 %xmm0.07.reload, i128 %xmm0.07.reload), !insn.addr !115
  %47 = call i128 @__asm_cvtsi2sd(i32 %storemerge68.reload), !insn.addr !116
  %48 = call i128 @__asm_movapd(i128 %47), !insn.addr !117
  %49 = call i128 @__asm_mulsd.2(i128 %48, i64 %23), !insn.addr !118
  %50 = load i64, i64* %stack_var_-160, align 8, !insn.addr !119
  %51 = call i128 @__asm_movsd.1(i64 %50), !insn.addr !119
  %52 = call i128 @__asm_addsd(i128 %51, i128 %49), !insn.addr !120
  %53 = call i64 @__asm_movsd(i128 %52), !insn.addr !121
  %54 = call i128 @__asm_pxor(i128 %52, i128 %52), !insn.addr !122
  %55 = call i128 @__asm_cvtsi2sd(i32 %storemerge10.reload), !insn.addr !123
  %56 = call i128 @__asm_movapd(i128 %55), !insn.addr !124
  %57 = call i128 @__asm_mulsd.2(i128 %56, i64 %34), !insn.addr !125
  %58 = load i64, i64* %stack_var_-144, align 8, !insn.addr !126
  %59 = call i128 @__asm_movsd.1(i64 %58), !insn.addr !126
  %60 = call i128 @__asm_addsd(i128 %59, i128 %57), !insn.addr !127
  %61 = call i64 @__asm_movsd(i128 %60), !insn.addr !128
  %62 = call i128 @__asm_movsd.1(i64 %61), !insn.addr !129
  %63 = call i128 @__asm_movapd(i128 %62), !insn.addr !130
  %64 = call i128 @__asm_movq(i64 %53), !insn.addr !131
  %65 = call i128 @mandelbrot(), !insn.addr !132
  %66 = call i32 @__asm_cvttsd2si(i128 %65), !insn.addr !133
  %67 = call i128 @__asm_pxor(i128 %65, i128 %65), !insn.addr !134
  %68 = call i128 @__asm_cvtsi2sd(i32 %66), !insn.addr !135
  %69 = call i128 @__asm_movsd.1(i64 4652007308841189376), !insn.addr !136
  %70 = call i128 @__asm_divsd(i128 %68, i128 %69), !insn.addr !137
  %71 = call i64 @__asm_movsd(i128 %70), !insn.addr !138
  %72 = call i128 @__asm_movsd.1(i64 %71), !insn.addr !139
  %73 = call i128 @__asm_movsd.1(i64 4643176031446892544), !insn.addr !140
  %74 = call i128 @__asm_mulsd(i128 %73, i128 %72), !insn.addr !141
  %75 = call i32 @__asm_cvttsd2si(i128 %74), !insn.addr !142
  %76 = trunc i32 %75 to i8, !insn.addr !143
  %77 = load i64, i64* %stack_var_-180, align 8, !insn.addr !144
  %78 = trunc i64 %77 to i32
  %79 = mul i32 %storemerge10.reload, %78, !insn.addr !145
  %80 = add i32 %79, %storemerge68.reload, !insn.addr !146
  %81 = sext i32 %80 to i64, !insn.addr !147
  %82 = add i64 %81, %42, !insn.addr !148
  %83 = inttoptr i64 %82 to i8*, !insn.addr !149
  store i8 %76, i8* %83, align 1, !insn.addr !149
  %84 = add i32 %storemerge68.reload, 1, !insn.addr !150
  %85 = load i64, i64* %stack_var_-180, align 8, !insn.addr !151
  %86 = and i64 %85, 4294967295, !insn.addr !151
  %87 = sext i32 %84 to i64, !insn.addr !152
  %88 = icmp sgt i64 %86, %87, !insn.addr !152
  store i32 %84, i32* %storemerge68.reg2mem, !insn.addr !152
  store i128 %74, i128* %xmm0.07.reg2mem, !insn.addr !152
  br i1 %88, label %dec_label_pc_1522, label %dec_label_pc_15f8.dec_label_pc_160a_crit_edge, !insn.addr !152

dec_label_pc_15f8.dec_label_pc_160a_crit_edge:    ; preds = %dec_label_pc_1522
  %.pre15 = load i64, i64* %stack_var_-176, align 8
  store i64 %.pre15, i64* %.reg2mem
  store i64 %85, i64* %.reg2mem25
  store i128 %74, i128* %xmm0.0.lcssa.reg2mem
  br label %dec_label_pc_160a

dec_label_pc_160a:                                ; preds = %dec_label_pc_15f8.preheader, %dec_label_pc_15f8.dec_label_pc_160a_crit_edge
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %.reload26 = load i64, i64* %.reg2mem25
  %.reload = load i64, i64* %.reg2mem, !insn.addr !113
  %89 = add i32 %storemerge10.reload, 1, !insn.addr !153
  %90 = and i64 %.reload, 4294967295, !insn.addr !113
  %91 = sext i32 %89 to i64, !insn.addr !114
  %92 = icmp sgt i64 %90, %91, !insn.addr !114
  store i64 %.reload, i64* %.reg2mem27, !insn.addr !114
  store i64 %.reload26, i64* %.reg2mem29, !insn.addr !114
  store i32 %89, i32* %storemerge10.reg2mem, !insn.addr !114
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.19.reg2mem, !insn.addr !114
  store i64 %.reload26, i64* %.reg2mem31, !insn.addr !114
  store i64 %90, i64* %.lcssa.reg2mem, !insn.addr !114
  br i1 %92, label %dec_label_pc_15f8.preheader, label %dec_label_pc_1623, !insn.addr !114

dec_label_pc_15f8.preheader:                      ; preds = %dec_label_pc_134d, %dec_label_pc_160a
  %xmm0.19.reload = load i128, i128* %xmm0.19.reg2mem
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  %.reload30 = load i64, i64* %.reg2mem29, !insn.addr !151
  %.reload28 = load i64, i64* %.reg2mem27
  %93 = and i64 %.reload30, 4294967295, !insn.addr !151
  %94 = icmp eq i64 %93, 0, !insn.addr !152
  store i32 0, i32* %storemerge68.reg2mem, !insn.addr !152
  store i128 %xmm0.19.reload, i128* %xmm0.07.reg2mem, !insn.addr !152
  store i64 %.reload28, i64* %.reg2mem, !insn.addr !152
  store i64 %.reload30, i64* %.reg2mem25, !insn.addr !152
  store i128 %xmm0.19.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !152
  br i1 %94, label %dec_label_pc_160a, label %dec_label_pc_1522, !insn.addr !152

dec_label_pc_1623:                                ; preds = %dec_label_pc_160a, %dec_label_pc_134d
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %.reload32 = load i64, i64* %.reg2mem31, !insn.addr !154
  %95 = and i64 %.reload32, 4294967295, !insn.addr !154
  %96 = bitcast i64* %stack_var_-72 to i8*, !insn.addr !155
  %97 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %96, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_20b0, i64 0, i64 0), i64 %95, i64 %.lcssa.reload), !insn.addr !155
  %98 = call %_IO_FILE* @fopen(i8* nonnull %96, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20c5, i64 0, i64 0)), !insn.addr !156
  %99 = icmp eq %_IO_FILE* %98, null, !insn.addr !157
  %100 = icmp eq i1 %99, false, !insn.addr !158
  br i1 %100, label %dec_label_pc_1681, label %dec_label_pc_1668, !insn.addr !158

dec_label_pc_1668:                                ; preds = %dec_label_pc_1623
  %101 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_20c8, i64 0, i64 0)), !insn.addr !159
  call void @exit(i32 1), !insn.addr !160
  unreachable, !insn.addr !160

dec_label_pc_1681:                                ; preds = %dec_label_pc_1623
  %102 = call i32 @fwrite(i64* nonnull %stack_var_-180, i32 4, i32 1, %_IO_FILE* %98), !insn.addr !161
  %103 = call i32 @fwrite(i64* nonnull %stack_var_-176, i32 4, i32 1, %_IO_FILE* %98), !insn.addr !162
  %104 = load i64, i64* %stack_var_-180, align 8, !insn.addr !163
  %105 = load i64, i64* %stack_var_-176, align 8, !insn.addr !164
  %sext3 = mul i64 %105, 4294967296
  %106 = ashr exact i64 %sext3, 32, !insn.addr !165
  %sext4 = mul i64 %104, 4294967296
  %107 = ashr exact i64 %sext4, 32, !insn.addr !165
  %108 = mul nsw i64 %106, %107, !insn.addr !165
  %109 = trunc i64 %108 to i32, !insn.addr !165
  %110 = call i32 @fwrite(i64* %41, i32 1, i32 %109, %_IO_FILE* %98), !insn.addr !166
  %111 = call i32 @fclose(%_IO_FILE* %98), !insn.addr !167
  %112 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_20eb, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !168
  %113 = call i64 @__readfsqword(i64 40), !insn.addr !169
  %114 = icmp eq i64 %0, %113, !insn.addr !169
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !170
  br i1 %114, label %dec_label_pc_1728, label %dec_label_pc_1723, !insn.addr !170

dec_label_pc_1723:                                ; preds = %dec_label_pc_1681
  call void @__stack_chk_fail(), !insn.addr !171
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !171
  br label %dec_label_pc_1728, !insn.addr !171

dec_label_pc_1728:                                ; preds = %dec_label_pc_1723, %dec_label_pc_1681
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !172

; uselistorder directives
  uselistorder %_IO_FILE* %98, { 1, 0, 3, 2, 4 }
  uselistorder i64 %.reload30, { 1, 0 }
  uselistorder i32 %storemerge10.reload, { 0, 2, 1 }
  uselistorder i128 %xmm0.19.reload, { 1, 0 }
  uselistorder i128 %65, { 2, 1, 0 }
  uselistorder i128 %52, { 2, 1, 0 }
  uselistorder i32 %storemerge68.reload, { 0, 2, 1 }
  uselistorder i128 %xmm0.07.reload, { 1, 0 }
  uselistorder i128 %27, { 2, 1, 0 }
  uselistorder i128 %16, { 2, 1, 0 }
  uselistorder i64* %stack_var_-180, { 3, 1, 4, 5, 0, 6, 7, 2 }
  uselistorder i64* %stack_var_-176, { 4, 2, 0, 1, 5, 6, 3 }
  uselistorder i64* %stack_var_-160, { 1, 2, 0 }
  uselistorder i64* %stack_var_-152, { 1, 0 }
  uselistorder i64* %stack_var_-144, { 1, 2, 0 }
  uselistorder i64* %stack_var_-136, { 1, 0 }
  uselistorder i32* %storemerge68.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm0.07.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem25, { 1, 0, 2 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem27, { 0, 2, 1 }
  uselistorder i64* %.reg2mem29, { 0, 2, 1 }
  uselistorder i32* %storemerge10.reg2mem, { 0, 2, 1 }
  uselistorder i128* %xmm0.19.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 2, 1, 0, 3 }
  uselistorder i1 false, { 1, 2, 3, 0 }
  uselistorder i32 0, { 1, 0, 6, 7, 5, 8, 4, 2, 3 }
  uselistorder i64 4294967295, { 3, 1, 4, 2, 0 }
  uselistorder i128 (i64)* @__asm_movsd.1, { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 17, 18, 10, 11, 12, 13, 14, 15, 16, 19, 20 }
  uselistorder i32 (i8*, ...)* @scanf, { 5, 3, 0, 1, 4, 2, 6 }
  uselistorder i32 (i8*, ...)* @printf, { 4, 3, 2, 0, 6, 5, 1, 7 }
  uselistorder i64 0, { 0, 6, 7, 8, 9, 10, 11, 12, 13, 4, 1, 5, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 31, 3, 2, 32, 30 }
  uselistorder label %dec_label_pc_15f8.preheader, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_172c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !173

; uselistorder directives
  uselistorder i32 1, { 2, 21, 22, 23, 24, 34, 33, 31, 30, 29, 28, 27, 26, 25, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 35, 19, 18, 17, 16, 15, 0, 1, 32, 20 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_movsd.1(i64) local_unnamed_addr

declare i32 @__asm_cvttsd2si(i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movapd(i128) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i128 @__asm_subsd(i128, i128) local_unnamed_addr

declare i128 @__asm_addsd(i128, i128) local_unnamed_addr

declare i128 @__asm_mulsd.2(i128, i64) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i128 @__asm_movq(i64) local_unnamed_addr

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
!33 = !{i64 4721}
!34 = !{i64 4726}
!35 = !{i64 4731}
!36 = !{i64 4735}
!37 = !{i64 4740}
!38 = !{i64 4744}
!39 = !{i64 4756}
!40 = !{i64 4761}
!41 = !{i64 4766}
!42 = !{i64 4771}
!43 = !{i64 4885}
!44 = !{i64 4778}
!45 = !{i64 4783}
!46 = !{i64 4787}
!47 = !{i64 4791}
!48 = !{i64 4796}
!49 = !{i64 4800}
!50 = !{i64 4804}
!51 = !{i64 4808}
!52 = !{i64 4812}
!53 = !{i64 4817}
!54 = !{i64 4821}
!55 = !{i64 4826}
!56 = !{i64 4831}
!57 = !{i64 4835}
!58 = !{i64 4840}
!59 = !{i64 4845}
!60 = !{i64 4849}
!61 = !{i64 4854}
!62 = !{i64 4859}
!63 = !{i64 4864}
!64 = !{i64 4869}
!65 = !{i64 4874}
!66 = !{i64 4887}
!67 = !{i64 4892}
!68 = !{i64 4898}
!69 = !{i64 4900}
!70 = !{i64 4903}
!71 = !{i64 4908}
!72 = !{i64 4914}
!73 = !{i64 4916}
!74 = !{i64 4919}
!75 = !{i64 4924}
!76 = !{i64 4930}
!77 = !{i64 4934}
!78 = !{i64 4940}
!79 = !{i64 4941}
!80 = !{i64 4956}
!81 = !{i64 4986}
!82 = !{i64 5016}
!83 = !{i64 5036}
!84 = !{i64 5066}
!85 = !{i64 5086}
!86 = !{i64 5116}
!87 = !{i64 5136}
!88 = !{i64 5166}
!89 = !{i64 5186}
!90 = !{i64 5216}
!91 = !{i64 5236}
!92 = !{i64 5263}
!93 = !{i64 5268}
!94 = !{i64 5276}
!95 = !{i64 5284}
!96 = !{i64 5288}
!97 = !{i64 5294}
!98 = !{i64 5298}
!99 = !{i64 5302}
!100 = !{i64 5306}
!101 = !{i64 5311}
!102 = !{i64 5316}
!103 = !{i64 5324}
!104 = !{i64 5328}
!105 = !{i64 5334}
!106 = !{i64 5338}
!107 = !{i64 5342}
!108 = !{i64 5346}
!109 = !{i64 5351}
!110 = !{i64 5357}
!111 = !{i64 5363}
!112 = !{i64 5371}
!113 = !{i64 5649}
!114 = !{i64 5661}
!115 = !{i64 5410}
!116 = !{i64 5414}
!117 = !{i64 5422}
!118 = !{i64 5426}
!119 = !{i64 5431}
!120 = !{i64 5439}
!121 = !{i64 5443}
!122 = !{i64 5448}
!123 = !{i64 5452}
!124 = !{i64 5460}
!125 = !{i64 5464}
!126 = !{i64 5469}
!127 = !{i64 5477}
!128 = !{i64 5481}
!129 = !{i64 5486}
!130 = !{i64 5495}
!131 = !{i64 5499}
!132 = !{i64 5504}
!133 = !{i64 5509}
!134 = !{i64 5519}
!135 = !{i64 5523}
!136 = !{i64 5531}
!137 = !{i64 5539}
!138 = !{i64 5543}
!139 = !{i64 5548}
!140 = !{i64 5553}
!141 = !{i64 5561}
!142 = !{i64 5565}
!143 = !{i64 5569}
!144 = !{i64 5575}
!145 = !{i64 5581}
!146 = !{i64 5596}
!147 = !{i64 5598}
!148 = !{i64 5605}
!149 = !{i64 5615}
!150 = !{i64 5617}
!151 = !{i64 5624}
!152 = !{i64 5636}
!153 = !{i64 5642}
!154 = !{i64 5673}
!155 = !{i64 5698}
!156 = !{i64 5720}
!157 = !{i64 5729}
!158 = !{i64 5734}
!159 = !{i64 5746}
!160 = !{i64 5756}
!161 = !{i64 5788}
!162 = !{i64 5820}
!163 = !{i64 5825}
!164 = !{i64 5831}
!165 = !{i64 5837}
!166 = !{i64 5859}
!167 = !{i64 5871}
!168 = !{i64 5898}
!169 = !{i64 5912}
!170 = !{i64 5921}
!171 = !{i64 5923}
!172 = !{i64 5929}
!173 = !{i64 5944}
