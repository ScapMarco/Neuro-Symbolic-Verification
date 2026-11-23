source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [6 x i8] c"%d %d\00"
@global_var_200c = constant [4 x i8] c"%c \00"
@global_var_2010 = constant [10 x i8] c"image.txt\00"
@global_var_201a = constant [11 x i8] c"Label: %d\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"r\00"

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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(i32 %c) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define %_IO_FILE* @function_1130(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5013, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @loadData(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %storemerge.reg2mem = alloca i64, !insn.addr !30
  %.reg2mem12 = alloca i64, !insn.addr !30
  %storemerge56.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem10 = alloca i64, !insn.addr !30
  %storemerge47.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem8 = alloca i64, !insn.addr !30
  %.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-64 = alloca i64, align 8
  %stack_var_-60 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !33
  %4 = icmp eq i1 %3, false, !insn.addr !34
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !34
  br i1 %4, label %dec_label_pc_1274, label %dec_label_pc_137b, !insn.addr !34

dec_label_pc_1274:                                ; preds = %dec_label_pc_1229
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2006, i64 0, i64 0), i64* nonnull %stack_var_-64, i64* nonnull %stack_var_-60), !insn.addr !35
  %6 = call i64* @malloc(i32 24), !insn.addr !36
  %7 = ptrtoint i64* %6 to i64, !insn.addr !36
  %8 = load i64, i64* %stack_var_-60, align 8, !insn.addr !37
  %9 = load i64, i64* %stack_var_-64, align 8, !insn.addr !38
  %sext = mul i64 %9, 4294967296
  %10 = ashr exact i64 %sext, 32, !insn.addr !39
  %sext2 = mul i64 %8, 4294967296
  %11 = ashr exact i64 %sext2, 32, !insn.addr !39
  %12 = mul nsw i64 %10, %11, !insn.addr !39
  %.tr = trunc i64 %12 to i32
  %13 = mul i32 %.tr, 8, !insn.addr !40
  %14 = call i64* @malloc(i32 %13), !insn.addr !40
  %15 = ptrtoint i64* %14 to i64, !insn.addr !40
  store i64 %15, i64* %6, align 8, !insn.addr !41
  %16 = load i64, i64* %stack_var_-64, align 8, !insn.addr !42
  %17 = trunc i64 %16 to i32, !insn.addr !42
  %18 = add i64 %7, 8, !insn.addr !43
  %19 = inttoptr i64 %18 to i32*, !insn.addr !43
  store i32 %17, i32* %19, align 4, !insn.addr !43
  %20 = load i64, i64* %stack_var_-60, align 8, !insn.addr !44
  %21 = trunc i64 %20 to i32, !insn.addr !44
  %22 = add i64 %7, 12, !insn.addr !45
  %23 = inttoptr i64 %22 to i32*, !insn.addr !45
  store i32 %21, i32* %23, align 4, !insn.addr !45
  %24 = add i64 %7, 16, !insn.addr !46
  %25 = inttoptr i64 %24 to i32*, !insn.addr !46
  store i32 -1, i32* %25, align 4, !insn.addr !46
  %26 = load i64, i64* %stack_var_-60, align 8, !insn.addr !47
  %27 = and i64 %26, 4294967295, !insn.addr !47
  %28 = icmp eq i64 %27, 0, !insn.addr !48
  br i1 %28, label %dec_label_pc_136b, label %dec_label_pc_12eb.lr.ph, !insn.addr !48

dec_label_pc_12eb.lr.ph:                          ; preds = %dec_label_pc_1274
  %.pre = load i64, i64* %stack_var_-64, align 8
  store i64 %.pre, i64* %.reg2mem
  store i64 0, i64* %.reg2mem8
  store i32 0, i32* %storemerge47.reg2mem
  br label %dec_label_pc_12eb

dec_label_pc_12eb:                                ; preds = %dec_label_pc_12eb.lr.ph, %dec_label_pc_135f
  %storemerge47.reload = load i32, i32* %storemerge47.reg2mem
  %.reload9 = load i64, i64* %.reg2mem8
  %.reload = load i64, i64* %.reg2mem, !insn.addr !49
  %29 = trunc i64 %.reload to i32, !insn.addr !49
  %30 = load i64, i64* %6, align 8, !insn.addr !50
  %31 = mul i64 %.reload9, 8, !insn.addr !51
  %32 = add i64 %30, %31, !insn.addr !52
  %33 = call i64* @malloc(i32 %29), !insn.addr !53
  %34 = ptrtoint i64* %33 to i64, !insn.addr !53
  %35 = inttoptr i64 %32 to i64*, !insn.addr !54
  store i64 %34, i64* %35, align 8, !insn.addr !54
  %36 = load i64, i64* %stack_var_-64, align 8, !insn.addr !55
  %37 = and i64 %36, 4294967295, !insn.addr !55
  %38 = icmp eq i64 %37, 0, !insn.addr !56
  store i64 0, i64* %.reg2mem10, !insn.addr !56
  store i32 0, i32* %storemerge56.reg2mem, !insn.addr !56
  store i64 %36, i64* %.reg2mem12, !insn.addr !56
  br i1 %38, label %dec_label_pc_135f, label %dec_label_pc_1319, !insn.addr !56

dec_label_pc_1319:                                ; preds = %dec_label_pc_12eb, %dec_label_pc_1319
  %storemerge56.reload = load i32, i32* %storemerge56.reg2mem
  %.reload11 = load i64, i64* %.reg2mem10
  %39 = load i64, i64* %6, align 8, !insn.addr !57
  %40 = add i64 %39, %31, !insn.addr !58
  %41 = inttoptr i64 %40 to i64*, !insn.addr !59
  %42 = load i64, i64* %41, align 8, !insn.addr !59
  %43 = add i64 %42, %.reload11, !insn.addr !60
  %44 = inttoptr i64 %43 to i8*, !insn.addr !61
  %45 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_200c, i64 0, i64 0), i8* %44), !insn.addr !61
  %46 = add i32 %storemerge56.reload, 1, !insn.addr !62
  %47 = load i64, i64* %stack_var_-64, align 8, !insn.addr !55
  %48 = and i64 %47, 4294967295, !insn.addr !55
  %49 = sext i32 %46 to i64, !insn.addr !56
  %50 = icmp sgt i64 %48, %49, !insn.addr !56
  store i64 %49, i64* %.reg2mem10, !insn.addr !56
  store i32 %46, i32* %storemerge56.reg2mem, !insn.addr !56
  store i64 %47, i64* %.reg2mem12, !insn.addr !56
  br i1 %50, label %dec_label_pc_1319, label %dec_label_pc_135f, !insn.addr !56

dec_label_pc_135f:                                ; preds = %dec_label_pc_1319, %dec_label_pc_12eb
  %.reload13 = load i64, i64* %.reg2mem12
  %51 = add i32 %storemerge47.reload, 1, !insn.addr !63
  %52 = load i64, i64* %stack_var_-60, align 8, !insn.addr !47
  %53 = and i64 %52, 4294967295, !insn.addr !47
  %54 = sext i32 %51 to i64, !insn.addr !48
  %55 = icmp sgt i64 %53, %54, !insn.addr !48
  store i64 %.reload13, i64* %.reg2mem, !insn.addr !48
  store i64 %54, i64* %.reg2mem8, !insn.addr !48
  store i32 %51, i32* %storemerge47.reg2mem, !insn.addr !48
  br i1 %55, label %dec_label_pc_12eb, label %dec_label_pc_136b, !insn.addr !48

dec_label_pc_136b:                                ; preds = %dec_label_pc_135f, %dec_label_pc_1274
  %56 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !64
  store i64 %7, i64* %storemerge.reg2mem, !insn.addr !65
  br label %dec_label_pc_137b, !insn.addr !65

dec_label_pc_137b:                                ; preds = %dec_label_pc_1229, %dec_label_pc_136b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %57 = call i64 @__readfsqword(i64 40), !insn.addr !66
  %58 = icmp eq i64 %0, %57, !insn.addr !66
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !67
  br i1 %58, label %dec_label_pc_138f, label %dec_label_pc_138a, !insn.addr !67

dec_label_pc_138a:                                ; preds = %dec_label_pc_137b
  call void @__stack_chk_fail(), !insn.addr !68
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_138f, !insn.addr !68

dec_label_pc_138f:                                ; preds = %dec_label_pc_138a, %dec_label_pc_137b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !69

; uselistorder directives
  uselistorder i64 %31, { 1, 0 }
  uselistorder i64* %stack_var_-60, { 2, 0, 3, 4, 1 }
  uselistorder i64* %stack_var_-64, { 3, 1, 0, 4, 5, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem8, { 1, 0, 2 }
  uselistorder i32* %storemerge47.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem10, { 2, 0, 1 }
  uselistorder i32* %storemerge56.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 4294967295, { 3, 2, 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_137b, { 1, 0 }
  uselistorder label %dec_label_pc_1319, { 1, 0 }
  uselistorder label %dec_label_pc_12eb, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1395:
  %.pre-phi.reg2mem = alloca i64*, !insn.addr !70
  %storemerge4.reg2mem = alloca i32, !insn.addr !70
  %.reg2mem5 = alloca i64, !insn.addr !70
  %storemerge23.reg2mem = alloca i32, !insn.addr !70
  %.reg2mem = alloca i64, !insn.addr !70
  %0 = call i64 @loadData(i64 ptrtoint ([10 x i8]* @global_var_2010 to i64)), !insn.addr !71
  %1 = add i64 %0, 12, !insn.addr !72
  %2 = inttoptr i64 %1 to i32*, !insn.addr !72
  %3 = load i32, i32* %2, align 4, !insn.addr !72
  %4 = icmp eq i32 %3, 0, !insn.addr !73
  br i1 %4, label %dec_label_pc_1395.dec_label_pc_142b_crit_edge, label %dec_label_pc_1405.preheader.lr.ph, !insn.addr !73

dec_label_pc_1395.dec_label_pc_142b_crit_edge:    ; preds = %dec_label_pc_1395
  %.pre = inttoptr i64 %0 to i64*, !insn.addr !74
  store i64* %.pre, i64** %.pre-phi.reg2mem
  br label %dec_label_pc_142b

dec_label_pc_1405.preheader.lr.ph:                ; preds = %dec_label_pc_1395
  %5 = add i64 %0, 8, !insn.addr !75
  %6 = inttoptr i64 %5 to i32*, !insn.addr !75
  %7 = inttoptr i64 %0 to i64*
  store i64 0, i64* %.reg2mem5
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_1405.preheader

dec_label_pc_13c6:                                ; preds = %dec_label_pc_13c6.lr.ph, %dec_label_pc_13c6
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %8 = load i64, i64* %7, align 8, !insn.addr !76
  %9 = add i64 %8, %29, !insn.addr !77
  %10 = inttoptr i64 %9 to i64*, !insn.addr !78
  %11 = load i64, i64* %10, align 8, !insn.addr !78
  %12 = add i64 %11, %.reload, !insn.addr !79
  %13 = inttoptr i64 %12 to i8*, !insn.addr !80
  %14 = load i8, i8* %13, align 1, !insn.addr !80
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_200c, i64 0, i64 0), i8 %14), !insn.addr !81
  %16 = add i32 %storemerge23.reload, 1, !insn.addr !82
  %17 = load i32, i32* %6, align 4, !insn.addr !75
  %18 = zext i32 %17 to i64, !insn.addr !75
  %19 = sext i32 %16 to i64, !insn.addr !83
  %20 = icmp slt i64 %19, %18, !insn.addr !83
  store i64 %19, i64* %.reg2mem, !insn.addr !83
  store i32 %16, i32* %storemerge23.reg2mem, !insn.addr !83
  br i1 %20, label %dec_label_pc_13c6, label %dec_label_pc_1411, !insn.addr !83

dec_label_pc_1411:                                ; preds = %dec_label_pc_13c6, %dec_label_pc_1405.preheader
  %21 = call i32 @putchar(i32 10), !insn.addr !84
  %22 = add i32 %storemerge4.reload, 1, !insn.addr !85
  %23 = load i32, i32* %2, align 4, !insn.addr !72
  %24 = zext i32 %23 to i64, !insn.addr !72
  %25 = sext i32 %22 to i64, !insn.addr !73
  %26 = icmp slt i64 %25, %24, !insn.addr !73
  store i64 %25, i64* %.reg2mem5, !insn.addr !73
  store i32 %22, i32* %storemerge4.reg2mem, !insn.addr !73
  store i64* %7, i64** %.pre-phi.reg2mem, !insn.addr !73
  br i1 %26, label %dec_label_pc_1405.preheader, label %dec_label_pc_142b, !insn.addr !73

dec_label_pc_1405.preheader:                      ; preds = %dec_label_pc_1405.preheader.lr.ph, %dec_label_pc_1411
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %27 = load i32, i32* %6, align 4, !insn.addr !75
  %28 = icmp eq i32 %27, 0, !insn.addr !83
  br i1 %28, label %dec_label_pc_1411, label %dec_label_pc_13c6.lr.ph, !insn.addr !83

dec_label_pc_13c6.lr.ph:                          ; preds = %dec_label_pc_1405.preheader
  %.reload6 = load i64, i64* %.reg2mem5
  %29 = mul i64 %.reload6, 8, !insn.addr !86
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge23.reg2mem
  br label %dec_label_pc_13c6

dec_label_pc_142b:                                ; preds = %dec_label_pc_1411, %dec_label_pc_1395.dec_label_pc_142b_crit_edge
  %.pre-phi.reload = load i64*, i64** %.pre-phi.reg2mem
  %30 = add i64 %0, 16, !insn.addr !87
  %31 = inttoptr i64 %30 to i32*, !insn.addr !87
  %32 = load i32, i32* %31, align 4, !insn.addr !87
  %33 = zext i32 %32 to i64, !insn.addr !88
  %34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_201a, i64 0, i64 0), i64 %33), !insn.addr !89
  %35 = load i64, i64* %.pre-phi.reload, align 8, !insn.addr !74
  %36 = inttoptr i64 %35 to i64*, !insn.addr !90
  call void @free(i64* %36), !insn.addr !90
  call void @free(i64* %.pre-phi.reload), !insn.addr !91
  ret i64 0, !insn.addr !92

; uselistorder directives
  uselistorder i32* %2, { 1, 0 }
  uselistorder i64 %0, { 4, 2, 1, 0, 3 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 1, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 0, { 6, 14, 15, 1, 0, 16, 17, 3, 10, 4, 11, 18, 19, 2, 7, 8, 21, 9, 5, 22, 12, 13, 20 }
  uselistorder i64 8, { 0, 2, 1, 3 }
  uselistorder i32 0, { 1, 4, 0, 5, 2, 3 }
  uselistorder label %dec_label_pc_1405.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1411, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_146c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !93

; uselistorder directives
  uselistorder i32 1, { 1, 20, 19, 6, 5, 4, 3, 2, 22, 21, 17, 16, 14, 13, 12, 11, 10, 9, 8, 7, 0, 18, 15 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4666}
!32 = !{i64 4698}
!33 = !{i64 4707}
!34 = !{i64 4712}
!35 = !{i64 4751}
!36 = !{i64 4761}
!37 = !{i64 4770}
!38 = !{i64 4773}
!39 = !{i64 4776}
!40 = !{i64 4788}
!41 = !{i64 4800}
!42 = !{i64 4803}
!43 = !{i64 4810}
!44 = !{i64 4813}
!45 = !{i64 4820}
!46 = !{i64 4827}
!47 = !{i64 4963}
!48 = !{i64 4969}
!49 = !{i64 4843}
!50 = !{i64 4852}
!51 = !{i64 4861}
!52 = !{i64 4865}
!53 = !{i64 4872}
!54 = !{i64 4877}
!55 = !{i64 4951}
!56 = !{i64 4957}
!57 = !{i64 4893}
!58 = !{i64 4906}
!59 = !{i64 4909}
!60 = !{i64 4917}
!61 = !{i64 4942}
!62 = !{i64 4947}
!63 = !{i64 4959}
!64 = !{i64 4978}
!65 = !{i64 4983}
!66 = !{i64 4991}
!67 = !{i64 5000}
!68 = !{i64 5002}
!69 = !{i64 5012}
!70 = !{i64 5013}
!71 = !{i64 5035}
!72 = !{i64 5155}
!73 = !{i64 5161}
!74 = !{i64 5196}
!75 = !{i64 5129}
!76 = !{i64 5066}
!77 = !{i64 5079}
!78 = !{i64 5082}
!79 = !{i64 5090}
!80 = !{i64 5093}
!81 = !{i64 5116}
!82 = !{i64 5121}
!83 = !{i64 5135}
!84 = !{i64 5142}
!85 = !{i64 5147}
!86 = !{i64 5075}
!87 = !{i64 5167}
!88 = !{i64 5170}
!89 = !{i64 5187}
!90 = !{i64 5202}
!91 = !{i64 5214}
!92 = !{i64 5225}
!93 = !{i64 5240}
