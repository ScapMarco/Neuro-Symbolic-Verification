source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"wb\00"
@global_var_200b = constant [6 x i8] c"fopen\00"
@global_var_2011 = constant [14 x i8] c"P6\0A%d %d\0A255\0A\00"
@global_var_2030 = local_unnamed_addr constant i64 4643211215818981376
@global_var_2038 = local_unnamed_addr constant i64 4640959416005296128
@global_var_2040 = local_unnamed_addr constant i64 4611686018427387904
@global_var_2048 = local_unnamed_addr constant i64 4643176031446892544
@global_var_201f = constant [13 x i8] c"gradient.ppm\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define %_IO_FILE* @function_10f0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !11
  ret %_IO_FILE* %0, !insn.addr !11
}

define void @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  call void @perror(i8* %s), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5304, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @new_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1209:
  %0 = trunc i64 %arg1 to i32, !insn.addr !29
  %1 = trunc i64 %arg2 to i32, !insn.addr !30
  %2 = call i64* @malloc(i32 16), !insn.addr !31
  %3 = ptrtoint i64* %2 to i64, !insn.addr !31
  %sext = mul i64 %arg1, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !32
  %sext1 = mul i64 %arg2, 4294967296
  %5 = ashr exact i64 %sext1, 32, !insn.addr !32
  %6 = mul nsw i64 %5, %4, !insn.addr !32
  %7 = trunc i64 %6 to i32, !insn.addr !33
  %8 = mul i32 %7, 3, !insn.addr !34
  %9 = call i64* @malloc(i32 %8), !insn.addr !35
  %10 = ptrtoint i64* %9 to i64, !insn.addr !35
  store i64 %10, i64* %2, align 8, !insn.addr !36
  %11 = add i64 %3, 8, !insn.addr !37
  %12 = inttoptr i64 %11 to i32*, !insn.addr !37
  store i32 %0, i32* %12, align 4, !insn.addr !37
  %13 = add i64 %3, 12, !insn.addr !38
  %14 = inttoptr i64 %13 to i32*, !insn.addr !38
  store i32 %1, i32* %14, align 4, !insn.addr !38
  ret i64 %3, !insn.addr !39

; uselistorder directives
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @free_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_1266:
  %0 = inttoptr i64 %arg1 to i64*, !insn.addr !40
  call void @free(i64* %0), !insn.addr !40
  call void @free(i64* %0), !insn.addr !41
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !42

; uselistorder directives
  uselistorder void (i64*)* @free, { 1, 0, 2 }
}

define i64 @set_pixel(i64 %arg1, i32 %arg2, i32 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1294:
  %0 = alloca i8
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %1 = load i8, i8* %0
  %2 = icmp slt i32 %arg2, 0, !insn.addr !44
  br i1 %2, label %dec_label_pc_1339, label %dec_label_pc_12b4, !insn.addr !45

dec_label_pc_12b4:                                ; preds = %dec_label_pc_1294
  %3 = add i64 %arg1, 8, !insn.addr !46
  %4 = inttoptr i64 %3 to i32*, !insn.addr !46
  %5 = load i32, i32* %4, align 4, !insn.addr !46
  %6 = zext i32 %5 to i64, !insn.addr !46
  %7 = sext i32 %arg2 to i64, !insn.addr !47
  %8 = icmp sge i64 %7, %6, !insn.addr !47
  %9 = icmp slt i32 %arg3, 0, !insn.addr !48
  %or.cond = or i1 %9, %8
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %or.cond, label %dec_label_pc_1339, label %dec_label_pc_12c6, !insn.addr !47

dec_label_pc_12c6:                                ; preds = %dec_label_pc_12b4
  %10 = add i64 %arg1, 12, !insn.addr !49
  %11 = inttoptr i64 %10 to i32*, !insn.addr !49
  %12 = load i32, i32* %11, align 4, !insn.addr !49
  %13 = zext i32 %12 to i64, !insn.addr !49
  %14 = sext i32 %arg3 to i64, !insn.addr !50
  %15 = icmp slt i64 %14, %13, !insn.addr !50
  store i64 %13, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %15, label %dec_label_pc_12d2, label %dec_label_pc_1339, !insn.addr !50

dec_label_pc_12d2:                                ; preds = %dec_label_pc_12c6
  %16 = mul i32 %5, %arg3, !insn.addr !51
  %17 = add i32 %16, %arg2, !insn.addr !52
  %18 = mul i32 %17, 3, !insn.addr !53
  %19 = sext i32 %18 to i64, !insn.addr !54
  %20 = add i64 %19, %arg1
  %21 = trunc i64 %arg4 to i8, !insn.addr !55
  %22 = inttoptr i64 %20 to i8*, !insn.addr !56
  store i8 %21, i8* %22, align 1, !insn.addr !56
  %23 = add i64 %20, 1, !insn.addr !57
  %24 = inttoptr i64 %23 to i8*, !insn.addr !58
  %25 = add i64 %20, 2, !insn.addr !59
  %26 = zext i8 %1 to i64, !insn.addr !60
  %27 = inttoptr i64 %25 to i8*, !insn.addr !61
  store i64 %26, i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_1339, !insn.addr !62

dec_label_pc_1339:                                ; preds = %dec_label_pc_1294, %dec_label_pc_12c6, %dec_label_pc_12b4, %dec_label_pc_12d2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1339, { 3, 1, 2, 0 }
}

define i64 @get_pixel(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_133b:
  %storemerge.reg2mem = alloca i64, !insn.addr !64
  %storemerge9.reg2mem = alloca i64, !insn.addr !64
  %0 = trunc i64 %arg2 to i32, !insn.addr !65
  %1 = icmp slt i32 %0, 0, !insn.addr !66
  store i64 0, i64* %storemerge9.reg2mem, !insn.addr !67
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !67
  br i1 %1, label %dec_label_pc_13e3, label %dec_label_pc_1353, !insn.addr !67

dec_label_pc_1353:                                ; preds = %dec_label_pc_133b
  %sext = mul i64 %arg2, 4294967296
  %2 = add i64 %arg1, 8, !insn.addr !68
  %3 = inttoptr i64 %2 to i32*, !insn.addr !68
  %4 = load i32, i32* %3, align 4, !insn.addr !68
  %5 = zext i32 %4 to i64, !insn.addr !68
  %6 = ashr exact i64 %sext, 32, !insn.addr !69
  %7 = icmp slt i64 %6, %5, !insn.addr !69
  store i64 0, i64* %storemerge9.reg2mem, !insn.addr !69
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !69
  br i1 %7, label %dec_label_pc_135f, label %dec_label_pc_13e3, !insn.addr !69

dec_label_pc_135f:                                ; preds = %dec_label_pc_1353
  %sext4 = mul i64 %arg3, 4294967296
  %8 = ashr exact i64 %sext4, 32, !insn.addr !70
  %9 = trunc i64 %8 to i32, !insn.addr !71
  %10 = icmp slt i32 %9, 0, !insn.addr !71
  store i64 0, i64* %storemerge9.reg2mem, !insn.addr !72
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !72
  br i1 %10, label %dec_label_pc_13e3, label %dec_label_pc_1365, !insn.addr !72

dec_label_pc_1365:                                ; preds = %dec_label_pc_135f
  %11 = add i64 %arg1, 12, !insn.addr !73
  %12 = inttoptr i64 %11 to i32*, !insn.addr !73
  %13 = load i32, i32* %12, align 4, !insn.addr !73
  %14 = zext i32 %13 to i64, !insn.addr !73
  %15 = icmp slt i64 %8, %14, !insn.addr !74
  store i64 0, i64* %storemerge9.reg2mem, !insn.addr !74
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !74
  br i1 %15, label %dec_label_pc_137f, label %dec_label_pc_13e3, !insn.addr !74

dec_label_pc_137f:                                ; preds = %dec_label_pc_1365
  %16 = mul i32 %4, %9, !insn.addr !75
  %17 = add i32 %16, %0, !insn.addr !76
  %18 = mul i32 %17, 3, !insn.addr !77
  %19 = sext i32 %18 to i64, !insn.addr !78
  %20 = add i64 %19, %arg1
  %21 = inttoptr i64 %20 to i8*, !insn.addr !79
  %22 = load i8, i8* %21, align 1, !insn.addr !79
  %23 = add i64 %20, 2, !insn.addr !80
  %24 = inttoptr i64 %23 to i8*, !insn.addr !81
  %25 = load i8, i8* %24, align 1, !insn.addr !81
  %phitmp10 = sext i8 %22 to i64
  %phitmp = urem i64 %phitmp10, 65536
  %phitmp11 = zext i8 %25 to i64
  %phitmp12 = mul i64 %phitmp11, 65536
  store i64 %phitmp, i64* %storemerge9.reg2mem, !insn.addr !82
  store i64 %phitmp12, i64* %storemerge.reg2mem, !insn.addr !82
  br label %dec_label_pc_13e3, !insn.addr !82

dec_label_pc_13e3:                                ; preds = %dec_label_pc_133b, %dec_label_pc_135f, %dec_label_pc_1365, %dec_label_pc_1353, %dec_label_pc_137f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %storemerge9.reload = load i64, i64* %storemerge9.reg2mem
  %26 = or i64 %storemerge.reload, %storemerge9.reload, !insn.addr !83
  ret i64 %26, !insn.addr !84

; uselistorder directives
  uselistorder i64* %storemerge9.reg2mem, { 0, 5, 3, 2, 4, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 5, 3, 2, 4, 1 }
  uselistorder i64 32, { 1, 0, 2, 3 }
  uselistorder i64 4294967296, { 1, 0, 2, 3 }
  uselistorder i64 %arg1, { 0, 2, 1 }
  uselistorder label %dec_label_pc_13e3, { 4, 2, 1, 3, 0 }
}

define i64 @save_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_140c:
  %storemerge.reg2mem = alloca i64, !insn.addr !85
  %0 = inttoptr i64 %arg2 to i8*, !insn.addr !86
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !86
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !87
  %3 = icmp eq i1 %2, false, !insn.addr !88
  br i1 %3, label %dec_label_pc_1452, label %dec_label_pc_1441, !insn.addr !88

dec_label_pc_1441:                                ; preds = %dec_label_pc_140c
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !89
  store i64 ptrtoint (i32* @0 to i64), i64* %storemerge.reg2mem, !insn.addr !90
  br label %dec_label_pc_14b6, !insn.addr !90

dec_label_pc_1452:                                ; preds = %dec_label_pc_140c
  %4 = add i64 %arg1, 12, !insn.addr !91
  %5 = inttoptr i64 %4 to i32*, !insn.addr !91
  %6 = load i32, i32* %5, align 4, !insn.addr !91
  %7 = zext i32 %6 to i64, !insn.addr !91
  %8 = add i64 %arg1, 8, !insn.addr !92
  %9 = inttoptr i64 %8 to i32*, !insn.addr !92
  %10 = load i32, i32* %9, align 4, !insn.addr !92
  %11 = zext i32 %10 to i64, !insn.addr !92
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %1, i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2011, i64 0, i64 0), i64 %11, i64 %7), !insn.addr !93
  %13 = load i32, i32* %9, align 4, !insn.addr !94
  %14 = load i32, i32* %5, align 4, !insn.addr !95
  %15 = mul i32 %13, 3, !insn.addr !96
  %16 = mul i32 %15, %14, !insn.addr !97
  %17 = bitcast %_IO_FILE* %1 to i64*
  %18 = call i32 @fwrite(i64* %17, i32 1, i32 %16, %_IO_FILE* %1), !insn.addr !98
  %19 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !99
  %20 = sext i32 %19 to i64, !insn.addr !99
  store i64 %20, i64* %storemerge.reg2mem, !insn.addr !99
  br label %dec_label_pc_14b6, !insn.addr !99

dec_label_pc_14b6:                                ; preds = %dec_label_pc_1452, %dec_label_pc_1441
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !100

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 3, 2, 4 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 3, { 0, 2, 3, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 1 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14b8:
  %xmm0.14.reg2mem = alloca i128, !insn.addr !101
  %storemerge5.reg2mem = alloca i32, !insn.addr !101
  %xmm0.02.reg2mem = alloca i128, !insn.addr !101
  %storemerge13.reg2mem = alloca i32, !insn.addr !101
  %0 = call i64 @new_image(i64 256, i64 192), !insn.addr !102
  store i32 0, i32* %storemerge5.reg2mem
  br label %dec_label_pc_15b6.preheader

dec_label_pc_14ef:                                ; preds = %dec_label_pc_14ef, %dec_label_pc_15b6.preheader
  %xmm0.02.reload = load i128, i128* %xmm0.02.reg2mem
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %1 = call i128 @__asm_pxor(i128 %xmm0.02.reload, i128 %xmm0.02.reload), !insn.addr !103
  %2 = call i128 @__asm_cvtsi2sd(i32 %storemerge13.reload), !insn.addr !104
  %3 = call i128 @__asm_movsd(i64 4643211215818981376), !insn.addr !105
  %4 = call i128 @__asm_divsd(i128 %2, i128 %3), !insn.addr !106
  %5 = call i64 @__asm_movsd.1(i128 %4), !insn.addr !107
  %6 = call i128 @__asm_pxor(i128 %4, i128 %4), !insn.addr !108
  %7 = call i128 @__asm_cvtsi2sd(i32 %storemerge5.reload), !insn.addr !109
  %8 = call i128 @__asm_movsd(i64 4640959416005296128), !insn.addr !110
  %9 = call i128 @__asm_divsd(i128 %7, i128 %8), !insn.addr !111
  %10 = call i64 @__asm_movsd.1(i128 %9), !insn.addr !112
  %11 = call i128 @__asm_movsd(i64 %5), !insn.addr !113
  %12 = call i128 @__asm_addsd(i128 %11, i64 %10), !insn.addr !114
  %13 = call i128 @__asm_movsd(i64 4611686018427387904), !insn.addr !115
  %14 = call i128 @__asm_divsd(i128 %12, i128 %13), !insn.addr !116
  %15 = call i64 @__asm_movsd.1(i128 %14), !insn.addr !117
  %16 = call i128 @__asm_movsd(i64 %5), !insn.addr !118
  %17 = call i128 @__asm_movsd(i64 4643176031446892544), !insn.addr !119
  %18 = call i128 @__asm_mulsd(i128 %17, i128 %16), !insn.addr !120
  %19 = call i32 @__asm_cvttsd2si(i128 %18), !insn.addr !121
  %20 = call i128 @__asm_movsd(i64 %10), !insn.addr !122
  %21 = call i128 @__asm_movsd(i64 4643176031446892544), !insn.addr !123
  %22 = call i128 @__asm_mulsd(i128 %21, i128 %20), !insn.addr !124
  %23 = call i32 @__asm_cvttsd2si(i128 %22), !insn.addr !125
  %24 = call i128 @__asm_movsd(i64 %15), !insn.addr !126
  %25 = call i128 @__asm_movsd(i64 4643176031446892544), !insn.addr !127
  %26 = call i128 @__asm_mulsd(i128 %25, i128 %24), !insn.addr !128
  %27 = call i32 @__asm_cvttsd2si(i128 %26), !insn.addr !129
  %28 = urem i32 %19, 256
  %29 = mul i32 %23, 256
  %30 = and i32 %29, 65280
  %31 = or i32 %30, %28
  %32 = mul i32 %27, 65536
  %33 = and i32 %32, 16711680
  %34 = or i32 %31, %33
  %35 = zext i32 %34 to i64, !insn.addr !130
  %36 = call i64 @set_pixel(i64 %0, i32 %storemerge13.reload, i32 %storemerge5.reload, i64 %35), !insn.addr !131
  %37 = add nuw nsw i32 %storemerge13.reload, 1, !insn.addr !132
  %exitcond = icmp eq i32 %37, 256
  store i32 %37, i32* %storemerge13.reg2mem, !insn.addr !133
  store i128 %26, i128* %xmm0.02.reg2mem, !insn.addr !133
  br i1 %exitcond, label %dec_label_pc_15c3, label %dec_label_pc_14ef, !insn.addr !133

dec_label_pc_15c3:                                ; preds = %dec_label_pc_14ef
  %38 = add nuw nsw i32 %storemerge5.reload, 1, !insn.addr !134
  %exitcond6 = icmp eq i32 %38, 192
  store i32 %38, i32* %storemerge5.reg2mem, !insn.addr !135
  store i128 %26, i128* %xmm0.14.reg2mem, !insn.addr !135
  br i1 %exitcond6, label %dec_label_pc_15d4, label %dec_label_pc_15b6.preheader, !insn.addr !135

dec_label_pc_15b6.preheader:                      ; preds = %dec_label_pc_15c3, %dec_label_pc_14b8
  %xmm0.14.reload = load i128, i128* %xmm0.14.reg2mem
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  store i32 0, i32* %storemerge13.reg2mem
  store i128 %xmm0.14.reload, i128* %xmm0.02.reg2mem
  br label %dec_label_pc_14ef

dec_label_pc_15d4:                                ; preds = %dec_label_pc_15c3
  %39 = call i64 @save_image(i64 %0, i64 ptrtoint ([13 x i8]* @global_var_201f to i64)), !insn.addr !136
  %40 = call i64 @free_image(i64 %0), !insn.addr !137
  ret i64 0, !insn.addr !138

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 2, 1, 0 }
  uselistorder i64 %10, { 1, 0 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i128 %4, { 2, 1, 0 }
  uselistorder i128 %xmm0.02.reload, { 1, 0 }
  uselistorder i64 %0, { 1, 0, 2 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.02.reg2mem, { 2, 1, 0 }
  uselistorder i64 0, { 9, 11, 12, 13, 14, 15, 16, 2, 6, 1, 5, 3, 7, 0, 4, 18, 10, 8, 19, 17 }
  uselistorder i32 256, { 2, 0, 1 }
  uselistorder i32 0, { 1, 0, 3, 4, 2, 5 }
  uselistorder label %dec_label_pc_14ef, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1600:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !139

; uselistorder directives
  uselistorder i32 1, { 1, 15, 14, 6, 5, 4, 3, 12, 7, 9, 8, 10, 2, 0, 13, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i64 @__asm_movsd.1(i128) local_unnamed_addr

declare i128 @__asm_addsd(i128, i64) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttsd2si(i128) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4629}
!30 = !{i64 4632}
!31 = !{i64 4640}
!32 = !{i64 4652}
!33 = !{i64 4660}
!34 = !{i64 4662}
!35 = !{i64 4669}
!36 = !{i64 4681}
!37 = !{i64 4691}
!38 = !{i64 4701}
!39 = !{i64 4709}
!40 = !{i64 4736}
!41 = !{i64 4748}
!42 = !{i64 4755}
!43 = !{i64 4756}
!44 = !{i64 4778}
!45 = !{i64 4782}
!46 = !{i64 4792}
!47 = !{i64 4798}
!48 = !{i64 4800}
!49 = !{i64 4810}
!50 = !{i64 4816}
!51 = !{i64 4825}
!52 = !{i64 4834}
!53 = !{i64 4840}
!54 = !{i64 4855}
!55 = !{i64 4860}
!56 = !{i64 4864}
!57 = !{i64 4883}
!58 = !{i64 4890}
!59 = !{i64 4909}
!60 = !{i64 4912}
!61 = !{i64 4916}
!62 = !{i64 4918}
!63 = !{i64 4922}
!64 = !{i64 4923}
!65 = !{i64 4935}
!66 = !{i64 4941}
!67 = !{i64 4945}
!68 = !{i64 4951}
!69 = !{i64 4957}
!70 = !{i64 4938}
!71 = !{i64 4959}
!72 = !{i64 4963}
!73 = !{i64 4969}
!74 = !{i64 4975}
!75 = !{i64 4998}
!76 = !{i64 5007}
!77 = !{i64 5013}
!78 = !{i64 5028}
!79 = !{i64 5033}
!80 = !{i64 5076}
!81 = !{i64 5079}
!82 = !{i64 5088}
!83 = !{i64 5127}
!84 = !{i64 5131}
!85 = !{i64 5132}
!86 = !{i64 5169}
!87 = !{i64 5178}
!88 = !{i64 5183}
!89 = !{i64 5195}
!90 = !{i64 5200}
!91 = !{i64 5206}
!92 = !{i64 5213}
!93 = !{i64 5235}
!94 = !{i64 5244}
!95 = !{i64 5251}
!96 = !{i64 5254}
!97 = !{i64 5261}
!98 = !{i64 5285}
!99 = !{i64 5297}
!100 = !{i64 5303}
!101 = !{i64 5304}
!102 = !{i64 5326}
!103 = !{i64 5359}
!104 = !{i64 5363}
!105 = !{i64 5368}
!106 = !{i64 5376}
!107 = !{i64 5380}
!108 = !{i64 5385}
!109 = !{i64 5389}
!110 = !{i64 5394}
!111 = !{i64 5402}
!112 = !{i64 5406}
!113 = !{i64 5411}
!114 = !{i64 5416}
!115 = !{i64 5421}
!116 = !{i64 5429}
!117 = !{i64 5433}
!118 = !{i64 5438}
!119 = !{i64 5443}
!120 = !{i64 5451}
!121 = !{i64 5455}
!122 = !{i64 5462}
!123 = !{i64 5467}
!124 = !{i64 5475}
!125 = !{i64 5479}
!126 = !{i64 5486}
!127 = !{i64 5491}
!128 = !{i64 5499}
!129 = !{i64 5503}
!130 = !{i64 5543}
!131 = !{i64 5549}
!132 = !{i64 5554}
!133 = !{i64 5565}
!134 = !{i64 5571}
!135 = !{i64 5582}
!136 = !{i64 5605}
!137 = !{i64 5617}
!138 = !{i64 5628}
!139 = !{i64 5644}
