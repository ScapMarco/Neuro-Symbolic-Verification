source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [34 x i8] c"Text too long to encode in image.\00"
@global_var_202a = constant [10 x i8] c"image.bmp\00"
@global_var_2034 = constant [3 x i8] c"rb\00"
@global_var_2037 = constant [17 x i8] c"Cannot open %s.\0A\00"
@global_var_2048 = constant [21 x i8] c"Invalid file format.\00"
@global_var_205d = constant [14 x i8] c"Hello, world!\00"
@global_var_206b = constant [27 x i8] c"Text encoded successfully.\00"
@global_var_2086 = constant [3 x i8] c"wb\00"
@global_var_2089 = constant [11 x i8] c"output.bmp\00"
@global_var_2094 = constant [27 x i8] c"Cannot create output file.\00"
@global_var_20b0 = constant [35 x i8] c"Wrote encoded image to output.bmp.\00"
@global_var_20d3 = constant [18 x i8] c"Decoded text: %s\0A\00"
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

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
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

define i64* @function_1190(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !16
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
  %3 = call i32 @__libc_start_main(i64 5751, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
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

define i64 @encode_text(i64 %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64, !insn.addr !34
  %.lcssa.reg2mem = alloca i8, !insn.addr !34
  %.lcssa3.reg2mem = alloca i8*, !insn.addr !34
  %.reg2mem17 = alloca i64, !insn.addr !34
  %.reg2mem15 = alloca i8*, !insn.addr !34
  %.reg2mem = alloca i8, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %1 = load i64, i64* %0
  %2 = ptrtoint i64* %arg3 to i64
  %sext = mul i64 %arg2, 4294967296
  %3 = ashr exact i64 %sext, 32, !insn.addr !35
  %4 = trunc i64 %1 to i32
  %5 = add i64 %2, 4, !insn.addr !36
  %6 = inttoptr i64 %5 to i32*, !insn.addr !36
  %7 = load i32, i32* %6, align 4, !insn.addr !36
  %8 = mul i32 %7, %4, !insn.addr !37
  %9 = zext i32 %8 to i64, !insn.addr !37
  %10 = icmp slt i64 %3, %9, !insn.addr !38
  br i1 %10, label %dec_label_pc_14d1.preheader, label %dec_label_pc_12d5, !insn.addr !38

dec_label_pc_14d1.preheader:                      ; preds = %dec_label_pc_12a9
  %11 = trunc i64 %3 to i32, !insn.addr !39
  %12 = icmp sgt i32 %11, 0, !insn.addr !40
  %13 = add i64 %2, 8
  %14 = inttoptr i64 %13 to i64*
  %15 = load i64, i64* %14, align 8
  %16 = inttoptr i64 %15 to i8*
  %17 = load i8, i8* %16, align 1
  %18 = and i8 %17, -2
  store i8 %18, i8* %16, align 1
  %19 = load i64, i64* %14, align 8
  %20 = inttoptr i64 %19 to i8*
  %21 = load i8, i8* %20, align 1
  store i8* %20, i8** %.lcssa3.reg2mem, !insn.addr !40
  store i8 %21, i8* %.lcssa.reg2mem, !insn.addr !40
  br i1 %12, label %dec_label_pc_1301.preheader, label %dec_label_pc_14dd, !insn.addr !40

dec_label_pc_1301.preheader:                      ; preds = %dec_label_pc_14d1.preheader
  %wide.trip.count = and i64 %3, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  store i8 %21, i8* %.reg2mem
  store i8* %20, i8** %.reg2mem15
  store i64 0, i64* %.reg2mem17
  br label %dec_label_pc_1301

dec_label_pc_12d5:                                ; preds = %dec_label_pc_12a9
  %22 = call i32 @puts(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !41
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !42
  br label %dec_label_pc_155e, !insn.addr !42

dec_label_pc_1301:                                ; preds = %dec_label_pc_1301.preheader, %dec_label_pc_1301
  %.reload18 = load i64, i64* %.reg2mem17
  %.reload16 = load i8*, i8** %.reg2mem15
  %.reload = load i8, i8* %.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %23 = add i64 %indvars.iv.reload, %arg1, !insn.addr !43
  %24 = inttoptr i64 %23 to i8*, !insn.addr !44
  %25 = load i8, i8* %24, align 1, !insn.addr !44
  %26 = lshr i8 %25, 7, !insn.addr !45
  %27 = or i8 %26, %.reload
  store i8 %27, i8* %.reload16, align 1, !insn.addr !46
  %28 = load i64, i64* %14, align 8, !insn.addr !47
  %29 = add nuw nsw i64 %.reload18, 1
  %30 = add i64 %28, %29, !insn.addr !48
  %31 = inttoptr i64 %30 to i8*, !insn.addr !48
  %32 = load i8, i8* %31, align 1, !insn.addr !48
  %33 = and i8 %32, -2
  store i8 %33, i8* %31, align 1, !insn.addr !49
  %34 = load i64, i64* %14, align 8, !insn.addr !50
  %35 = add i64 %34, %29, !insn.addr !51
  %36 = inttoptr i64 %35 to i8*, !insn.addr !51
  %37 = load i8, i8* %36, align 1, !insn.addr !51
  %38 = load i8, i8* %24, align 1, !insn.addr !52
  %39 = udiv i8 %38, 64
  %40 = urem i8 %39, 2
  %41 = or i8 %40, %37
  store i8 %41, i8* %36, align 1, !insn.addr !53
  %42 = load i64, i64* %14, align 8, !insn.addr !54
  %43 = add nuw nsw i64 %.reload18, 2
  %44 = add i64 %42, %43, !insn.addr !55
  %45 = inttoptr i64 %44 to i8*, !insn.addr !55
  %46 = load i8, i8* %45, align 1, !insn.addr !55
  %47 = and i8 %46, -2
  store i8 %47, i8* %45, align 1, !insn.addr !56
  %48 = load i64, i64* %14, align 8, !insn.addr !57
  %49 = add i64 %48, %43, !insn.addr !58
  %50 = inttoptr i64 %49 to i8*, !insn.addr !58
  %51 = load i8, i8* %50, align 1, !insn.addr !58
  %52 = load i8, i8* %24, align 1, !insn.addr !59
  %53 = udiv i8 %52, 32
  %54 = urem i8 %53, 2
  %55 = or i8 %54, %51
  store i8 %55, i8* %50, align 1, !insn.addr !60
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %56 = load i64, i64* %14, align 8
  %57 = mul nuw nsw i64 %indvars.iv.next, 3
  %58 = add i64 %56, %57
  %59 = inttoptr i64 %58 to i8*
  %60 = load i8, i8* %59, align 1
  %61 = and i8 %60, -2
  store i8 %61, i8* %59, align 1
  %62 = load i64, i64* %14, align 8
  %63 = add i64 %62, %57
  %64 = inttoptr i64 %63 to i8*
  %65 = load i8, i8* %64, align 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !40
  store i8 %65, i8* %.reg2mem, !insn.addr !40
  store i8* %64, i8** %.reg2mem15, !insn.addr !40
  store i64 %57, i64* %.reg2mem17, !insn.addr !40
  store i8* %64, i8** %.lcssa3.reg2mem, !insn.addr !40
  store i8 %65, i8* %.lcssa.reg2mem, !insn.addr !40
  br i1 %exitcond, label %dec_label_pc_14dd, label %dec_label_pc_1301, !insn.addr !40

dec_label_pc_14dd:                                ; preds = %dec_label_pc_1301, %dec_label_pc_14d1.preheader
  %.lcssa.reload = load i8, i8* %.lcssa.reg2mem
  %.lcssa3.reload = load i8*, i8** %.lcssa3.reg2mem
  %66 = or i8 %.lcssa.reload, 1
  store i8 %66, i8* %.lcssa3.reload, align 1, !insn.addr !61
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_155e, !insn.addr !62

dec_label_pc_155e:                                ; preds = %dec_label_pc_14dd, %dec_label_pc_12d5
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !63

; uselistorder directives
  uselistorder i8 %21, { 1, 0 }
  uselistorder i8* %20, { 1, 0, 2 }
  uselistorder i64* %14, { 6, 7, 2, 3, 4, 5, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i8* %.reg2mem, { 2, 0, 1 }
  uselistorder i8** %.reg2mem15, { 2, 0, 1 }
  uselistorder i64* %.reg2mem17, { 2, 0, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i8 -2, { 3, 1, 2, 0 }
  uselistorder label %dec_label_pc_1301, { 1, 0 }
}

define i64 @decode_text(i64* %arg1) local_unnamed_addr {
dec_label_pc_1560:
  %0 = alloca i64
  %stack_var_-16.0.lcssa.reg2mem = alloca i64, !insn.addr !64
  %stack_var_-16.02.reg2mem = alloca i64, !insn.addr !64
  %storemerge3.reg2mem = alloca i32, !insn.addr !64
  %.reg2mem = alloca i64, !insn.addr !64
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = ptrtoint i64* %arg1 to i64
  %3 = add i64 %2, 8
  %4 = inttoptr i64 %3 to i64*
  %5 = bitcast i64* %rdi to i32*
  %6 = trunc i64 %1 to i32
  %7 = add i64 %2, 4, !insn.addr !65
  %8 = inttoptr i64 %7 to i32*, !insn.addr !65
  %9 = load i32, i32* %8, align 4, !insn.addr !65
  %10 = mul i32 %9, %6, !insn.addr !66
  %11 = icmp eq i32 %10, 0, !insn.addr !67
  store i64 0, i64* %.reg2mem, !insn.addr !67
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !67
  store i64 0, i64* %stack_var_-16.02.reg2mem, !insn.addr !67
  store i64 0, i64* %stack_var_-16.0.lcssa.reg2mem, !insn.addr !67
  br i1 %11, label %dec_label_pc_1671, label %dec_label_pc_158b, !insn.addr !67

dec_label_pc_158b:                                ; preds = %dec_label_pc_1560, %dec_label_pc_161e
  %stack_var_-16.02.reload = load i64, i64* %stack_var_-16.02.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %12 = load i64, i64* %4, align 8, !insn.addr !68
  %13 = mul nsw i64 %.reload, 3, !insn.addr !69
  %14 = add i64 %12, %13, !insn.addr !70
  %15 = inttoptr i64 %14 to i8*, !insn.addr !71
  %16 = load i8, i8* %15, align 1, !insn.addr !71
  %17 = shl i8 %16, 7, !insn.addr !72
  %18 = add i64 %14, 1, !insn.addr !73
  %19 = inttoptr i64 %18 to i8*, !insn.addr !73
  %20 = load i8, i8* %19, align 1, !insn.addr !73
  %21 = mul i8 %20, 64, !insn.addr !74
  %22 = and i8 %21, 64, !insn.addr !75
  %23 = or i8 %22, %17, !insn.addr !76
  %24 = add i64 %14, 2, !insn.addr !77
  %25 = inttoptr i64 %24 to i8*, !insn.addr !77
  %26 = load i8, i8* %25, align 1, !insn.addr !77
  %27 = mul i8 %26, 32, !insn.addr !78
  %28 = and i8 %27, 32, !insn.addr !79
  %29 = or i8 %23, %28, !insn.addr !80
  %30 = icmp eq i8 %29, 0, !insn.addr !81
  store i64 %stack_var_-16.02.reload, i64* %stack_var_-16.0.lcssa.reg2mem, !insn.addr !82
  br i1 %30, label %dec_label_pc_1671, label %dec_label_pc_161e, !insn.addr !82

dec_label_pc_161e:                                ; preds = %dec_label_pc_158b
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %31 = add i32 %storemerge3.reload, 1, !insn.addr !83
  %32 = inttoptr i64 %stack_var_-16.02.reload to i64*, !insn.addr !84
  %33 = call i64* @realloc(i64* %32, i32 %31), !insn.addr !84
  %34 = ptrtoint i64* %33 to i64
  %35 = sext i32 %31 to i64
  %36 = add nsw i64 %35, -1, !insn.addr !85
  %37 = add i64 %36, %34, !insn.addr !86
  %38 = inttoptr i64 %37 to i8*, !insn.addr !87
  store i8 %29, i8* %38, align 1, !insn.addr !87
  %39 = load i32, i32* %5, align 8, !insn.addr !88
  %40 = load i32, i32* %8, align 4, !insn.addr !65
  %41 = mul i32 %40, %39, !insn.addr !66
  %42 = zext i32 %41 to i64, !insn.addr !66
  %43 = icmp slt i64 %35, %42, !insn.addr !67
  store i64 %35, i64* %.reg2mem, !insn.addr !67
  store i32 %31, i32* %storemerge3.reg2mem, !insn.addr !67
  store i64 %34, i64* %stack_var_-16.02.reg2mem, !insn.addr !67
  store i64 %34, i64* %stack_var_-16.0.lcssa.reg2mem, !insn.addr !67
  br i1 %43, label %dec_label_pc_158b, label %dec_label_pc_1671, !insn.addr !67

dec_label_pc_1671:                                ; preds = %dec_label_pc_158b, %dec_label_pc_161e, %dec_label_pc_1560
  %stack_var_-16.0.lcssa.reload = load i64, i64* %stack_var_-16.0.lcssa.reg2mem
  ret i64 %stack_var_-16.0.lcssa.reload, !insn.addr !89

; uselistorder directives
  uselistorder i32 %31, { 0, 2, 1 }
  uselistorder i64 %stack_var_-16.02.reload, { 1, 0 }
  uselistorder i32* %8, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-16.02.reg2mem, { 2, 0, 1 }
  uselistorder i8 32, { 2, 0, 1 }
  uselistorder i64 2, { 1, 0 }
  uselistorder i8 64, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1671, { 1, 0, 2 }
  uselistorder label %dec_label_pc_158b, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1677:
  %0 = alloca i8
  %rax.1.reg2mem = alloca i64, !insn.addr !90
  %rax.0.reg2mem = alloca i64, !insn.addr !90
  %stack_var_-36 = alloca i64, align 8
  %stack_var_-80 = alloca i32, align 4
  %1 = load i8, i8* %0
  %stack_var_-18 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !91
  store i64 0, i64* %stack_var_-40, align 8, !insn.addr !92
  %3 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_202a, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2034, i64 0, i64 0)), !insn.addr !93
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !94
  %5 = icmp eq i1 %4, false, !insn.addr !95
  br i1 %5, label %dec_label_pc_16f3, label %dec_label_pc_16ce, !insn.addr !95

dec_label_pc_16ce:                                ; preds = %dec_label_pc_1677
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2037, i64 0, i64 0), i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_202a, i64 0, i64 0)), !insn.addr !96
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !97
  br label %dec_label_pc_19fa, !insn.addr !97

dec_label_pc_16f3:                                ; preds = %dec_label_pc_1677
  %7 = call i32 @fread(i64* nonnull %stack_var_-18, i32 1, i32 2, %_IO_FILE* %3), !insn.addr !98
  %8 = load i64, i64* %stack_var_-18, align 8, !insn.addr !99
  %9 = trunc i64 %8 to i8, !insn.addr !99
  %10 = icmp eq i8 %9, 66, !insn.addr !100
  %11 = icmp eq i8 %1, 77, !insn.addr !101
  %or.cond = icmp eq i1 %11, %10
  br i1 %or.cond, label %dec_label_pc_1745, label %dec_label_pc_1720, !insn.addr !102

dec_label_pc_1720:                                ; preds = %dec_label_pc_16f3
  %12 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !103
  %13 = call i32 @fclose(%_IO_FILE* %3), !insn.addr !104
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !105
  br label %dec_label_pc_19fa, !insn.addr !105

dec_label_pc_1745:                                ; preds = %dec_label_pc_16f3
  %14 = call i32 @fseek(%_IO_FILE* %3, i32 8, i32 1), !insn.addr !106
  store i32 0, i32* %stack_var_-80, align 4, !insn.addr !107
  %15 = bitcast i32* %stack_var_-80 to i64*, !insn.addr !108
  %16 = call i32 @fread(i64* nonnull %15, i32 4, i32 1, %_IO_FILE* %3), !insn.addr !108
  %17 = call i32 @fseek(%_IO_FILE* %3, i32 4, i32 1), !insn.addr !109
  %18 = call i32 @fread(i64* nonnull %stack_var_-40, i32 4, i32 1, %_IO_FILE* %3), !insn.addr !110
  %19 = call i32 @fread(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* %3), !insn.addr !111
  %20 = load i32, i32* %stack_var_-80, align 4, !insn.addr !112
  %21 = call i32 @fseek(%_IO_FILE* %3, i32 %20, i32 0), !insn.addr !113
  %22 = load i64, i64* %stack_var_-40, align 8, !insn.addr !114
  %23 = load i64, i64* %stack_var_-36, align 8, !insn.addr !115
  %sext = mul i64 %23, 4294967296
  %24 = ashr exact i64 %sext, 32, !insn.addr !116
  %sext3 = mul i64 %22, 4294967296
  %25 = ashr exact i64 %sext3, 32, !insn.addr !116
  %26 = mul nsw i64 %24, %25, !insn.addr !116
  %27 = trunc i64 %26 to i32
  %28 = mul i32 %27, 3, !insn.addr !117
  %29 = call i64* @malloc(i32 %28), !insn.addr !117
  %30 = load i64, i64* %stack_var_-40, align 8, !insn.addr !118
  %31 = load i64, i64* %stack_var_-36, align 8, !insn.addr !119
  %sext5 = mul i64 %31, 4294967296
  %32 = ashr exact i64 %sext5, 32, !insn.addr !120
  %sext6 = mul i64 %30, 4294967296
  %33 = ashr exact i64 %sext6, 32, !insn.addr !120
  %34 = mul nsw i64 %32, %33, !insn.addr !120
  %35 = trunc i64 %34 to i32, !insn.addr !120
  %36 = call i32 @fread(i64* %29, i32 3, i32 %35, %_IO_FILE* %3), !insn.addr !121
  %37 = call i32 @fclose(%_IO_FILE* %3), !insn.addr !122
  %38 = call i32 @strlen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_205d, i64 0, i64 0)), !insn.addr !123
  %39 = zext i32 %38 to i64, !insn.addr !124
  %40 = call i64 @encode_text(i64 ptrtoint ([14 x i8]* @global_var_205d to i64), i64 %39, i64* nonnull %stack_var_-40), !insn.addr !125
  %41 = trunc i64 %40 to i8, !insn.addr !126
  %42 = icmp eq i8 %41, 0, !insn.addr !126
  br i1 %42, label %dec_label_pc_19b2, label %dec_label_pc_186f, !insn.addr !127

dec_label_pc_186f:                                ; preds = %dec_label_pc_1745
  %43 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_206b, i64 0, i64 0)), !insn.addr !128
  %44 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2089, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2086, i64 0, i64 0)), !insn.addr !129
  %45 = icmp eq %_IO_FILE* %44, null, !insn.addr !130
  %46 = icmp eq i1 %45, false, !insn.addr !131
  br i1 %46, label %dec_label_pc_18bb, label %dec_label_pc_18a2, !insn.addr !131

dec_label_pc_18a2:                                ; preds = %dec_label_pc_186f
  %47 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2094, i64 0, i64 0)), !insn.addr !132
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !133
  br label %dec_label_pc_19fa, !insn.addr !133

dec_label_pc_18bb:                                ; preds = %dec_label_pc_186f
  %48 = call i32 @fwrite(i64* nonnull %stack_var_-18, i32 1, i32 2, %_IO_FILE* %44), !insn.addr !134
  %49 = call i32 @fseek(%_IO_FILE* %44, i32 8, i32 1), !insn.addr !135
  %50 = call i32 @fwrite(i64* nonnull %15, i32 4, i32 1, %_IO_FILE* %44), !insn.addr !136
  %51 = call i32 @fseek(%_IO_FILE* %44, i32 4, i32 1), !insn.addr !137
  %52 = call i32 @fwrite(i64* nonnull %stack_var_-40, i32 4, i32 1, %_IO_FILE* %44), !insn.addr !138
  %53 = call i32 @fwrite(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* %44), !insn.addr !139
  %54 = load i32, i32* %stack_var_-80, align 4, !insn.addr !140
  %55 = call i32 @fseek(%_IO_FILE* %44, i32 %54, i32 0), !insn.addr !141
  %56 = load i64, i64* %stack_var_-40, align 8, !insn.addr !142
  %57 = load i64, i64* %stack_var_-36, align 8, !insn.addr !143
  %sext7 = mul i64 %57, 4294967296
  %58 = ashr exact i64 %sext7, 32, !insn.addr !144
  %sext8 = mul i64 %56, 4294967296
  %59 = ashr exact i64 %sext8, 32, !insn.addr !144
  %60 = mul nsw i64 %58, %59, !insn.addr !144
  %61 = trunc i64 %60 to i32, !insn.addr !144
  %62 = call i32 @fwrite(i64* %29, i32 3, i32 %61, %_IO_FILE* %44), !insn.addr !145
  %63 = call i32 @fclose(%_IO_FILE* %44), !insn.addr !146
  %64 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_20b0, i64 0, i64 0)), !insn.addr !147
  br label %dec_label_pc_19b2, !insn.addr !147

dec_label_pc_19b2:                                ; preds = %dec_label_pc_18bb, %dec_label_pc_1745
  %65 = call i64 @decode_text(i64* nonnull %stack_var_-40), !insn.addr !148
  %66 = inttoptr i64 %65 to i8*, !insn.addr !149
  %67 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_20d3, i64 0, i64 0), i8* %66), !insn.addr !149
  call void @free(i64* %29), !insn.addr !150
  %68 = inttoptr i64 %65 to i64*, !insn.addr !151
  call void @free(i64* %68), !insn.addr !151
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !152
  br label %dec_label_pc_19fa, !insn.addr !152

dec_label_pc_19fa:                                ; preds = %dec_label_pc_19b2, %dec_label_pc_18a2, %dec_label_pc_1720, %dec_label_pc_16ce
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %69 = call i64 @__readfsqword(i64 40), !insn.addr !153
  %70 = icmp eq i64 %2, %69, !insn.addr !153
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !154
  br i1 %70, label %dec_label_pc_1a0e, label %dec_label_pc_1a09, !insn.addr !154

dec_label_pc_1a09:                                ; preds = %dec_label_pc_19fa
  call void @__stack_chk_fail(), !insn.addr !155
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !155
  br label %dec_label_pc_1a0e, !insn.addr !155

dec_label_pc_1a0e:                                ; preds = %dec_label_pc_1a09, %dec_label_pc_19fa
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !156

; uselistorder directives
  uselistorder %_IO_FILE* %3, { 1, 2, 3, 4, 5, 6, 7, 8, 0, 9, 10 }
  uselistorder i64* %stack_var_-40, { 0, 4, 1, 2, 5, 6, 3, 7 }
  uselistorder i64* %stack_var_-18, { 0, 2, 1 }
  uselistorder i32* %stack_var_-80, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-36, { 2, 0, 3, 4, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 0, 4, 1, 3, 2, 5 }
  uselistorder [14 x i8]* @global_var_205d, { 1, 0 }
  uselistorder i32 3, { 1, 2, 0 }
  uselistorder i32 0, { 3, 4, 5, 0, 1, 2 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 5, 4, 3, 2, 1, 0, 6 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @puts, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 1, { 2, 1, 0, 6, 3, 4, 5 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 0, { 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 34, 1, 2, 3, 4, 31, 32, 5, 6, 35, 8, 7, 36, 33 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1a10:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !157

; uselistorder directives
  uselistorder i32 1, { 3, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 35, 34, 33, 32, 6, 5, 4, 37, 31, 10, 9, 8, 7, 2, 17, 16, 15, 14, 13, 12, 11, 1, 0, 36, 18 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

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
!35 = !{i64 4793}
!36 = !{i64 4810}
!37 = !{i64 4813}
!38 = !{i64 4819}
!39 = !{i64 5332}
!40 = !{i64 5335}
!41 = !{i64 4831}
!42 = !{i64 4841}
!43 = !{i64 4966}
!44 = !{i64 4969}
!45 = !{i64 4972}
!46 = !{i64 5007}
!47 = !{i64 5013}
!48 = !{i64 5035}
!49 = !{i64 5070}
!50 = !{i64 5077}
!51 = !{i64 5099}
!52 = !{i64 5118}
!53 = !{i64 5162}
!54 = !{i64 5169}
!55 = !{i64 5191}
!56 = !{i64 5226}
!57 = !{i64 5233}
!58 = !{i64 5255}
!59 = !{i64 5274}
!60 = !{i64 5318}
!61 = !{i64 5463}
!62 = !{i64 5465}
!63 = !{i64 5471}
!64 = !{i64 5472}
!65 = !{i64 5727}
!66 = !{i64 5730}
!67 = !{i64 5736}
!68 = !{i64 5523}
!69 = !{i64 5539}
!70 = !{i64 5542}
!71 = !{i64 5545}
!72 = !{i64 5548}
!73 = !{i64 5588}
!74 = !{i64 5592}
!75 = !{i64 5595}
!76 = !{i64 5604}
!77 = !{i64 5635}
!78 = !{i64 5639}
!79 = !{i64 5642}
!80 = !{i64 5651}
!81 = !{i64 5656}
!82 = !{i64 5660}
!83 = !{i64 5713}
!84 = !{i64 5682}
!85 = !{i64 5696}
!86 = !{i64 5704}
!87 = !{i64 5711}
!88 = !{i64 5721}
!89 = !{i64 5750}
!90 = !{i64 5751}
!91 = !{i64 5763}
!92 = !{i64 5789}
!93 = !{i64 5822}
!94 = !{i64 5831}
!95 = !{i64 5836}
!96 = !{i64 5860}
!97 = !{i64 5870}
!98 = !{i64 5899}
!99 = !{i64 5904}
!100 = !{i64 5908}
!101 = !{i64 5916}
!102 = !{i64 5910}
!103 = !{i64 5930}
!104 = !{i64 5942}
!105 = !{i64 5952}
!106 = !{i64 5974}
!107 = !{i64 5979}
!108 = !{i64 6010}
!109 = !{i64 6032}
!110 = !{i64 6061}
!111 = !{i64 6091}
!112 = !{i64 6096}
!113 = !{i64 6117}
!114 = !{i64 6122}
!115 = !{i64 6125}
!116 = !{i64 6128}
!117 = !{i64 6146}
!118 = !{i64 6155}
!119 = !{i64 6158}
!120 = !{i64 6161}
!121 = !{i64 6183}
!122 = !{i64 6195}
!123 = !{i64 6218}
!124 = !{i64 6237}
!125 = !{i64 6242}
!126 = !{i64 6247}
!127 = !{i64 6249}
!128 = !{i64 6265}
!129 = !{i64 6290}
!130 = !{i64 6299}
!131 = !{i64 6304}
!132 = !{i64 6316}
!133 = !{i64 6326}
!134 = !{i64 6355}
!135 = !{i64 6377}
!136 = !{i64 6406}
!137 = !{i64 6428}
!138 = !{i64 6457}
!139 = !{i64 6487}
!140 = !{i64 6492}
!141 = !{i64 6513}
!142 = !{i64 6518}
!143 = !{i64 6521}
!144 = !{i64 6524}
!145 = !{i64 6546}
!146 = !{i64 6558}
!147 = !{i64 6573}
!148 = !{i64 6585}
!149 = !{i64 6616}
!150 = !{i64 6628}
!151 = !{i64 6640}
!152 = !{i64 6645}
!153 = !{i64 6654}
!154 = !{i64 6663}
!155 = !{i64 6665}
!156 = !{i64 6671}
!157 = !{i64 6684}
