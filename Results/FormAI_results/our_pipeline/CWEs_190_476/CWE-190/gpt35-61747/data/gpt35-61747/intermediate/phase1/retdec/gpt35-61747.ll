source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [26 x i8] c"Error opening image file!\00"
@global_var_401c = global i64 0
@global_var_4018 = global i64 0
@global_var_2021 = constant [6 x i8] c"%d %d\00"
@global_var_4020 = local_unnamed_addr global i64 0
@global_var_2027 = constant [11 x i8] c" .:-=+*#%@\00"
@global_var_2032 = constant [10 x i8] c"image.pgm\00"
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

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fgetc(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i8* @function_1130(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1150(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %_IO_FILE* @function_1160(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define void @function_1170(i32 %status) local_unnamed_addr {
dec_label_pc_1170:
  call void @exit(i32 %status), !insn.addr !16
  ret void, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 5384, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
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

define i64 @toAscii(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-148.36.reg2mem = alloca i32, !insn.addr !32
  %storemerge7.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-148.2.lcssa.reg2mem = alloca i32, !insn.addr !32
  %.pre-phi.reg2mem = alloca i64, !insn.addr !32
  %storemerge25.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem32 = alloca i32, !insn.addr !32
  %stack_var_-148.1.lcssa.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-148.111.reg2mem = alloca i32, !insn.addr !32
  %storemerge312.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem30 = alloca i32, !insn.addr !32
  %.reg2mem28 = alloca i32, !insn.addr !32
  %stack_var_-148.0.lcssa.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem26 = alloca i32, !insn.addr !32
  %.reg2mem24 = alloca i32, !insn.addr !32
  %storemerge49.reg2mem = alloca i32, !insn.addr !32
  %.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !35
  %4 = icmp eq i1 %3, false, !insn.addr !36
  br i1 %4, label %dec_label_pc_12cb, label %dec_label_pc_12b2, !insn.addr !36

dec_label_pc_12b2:                                ; preds = %dec_label_pc_1269
  %5 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !37
  call void @exit(i32 1), !insn.addr !38
  unreachable, !insn.addr !38

dec_label_pc_12cb:                                ; preds = %dec_label_pc_1269
  %6 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !39
  %7 = call i8* @fgets(i8* nonnull %6, i32 100, %_IO_FILE* %2), !insn.addr !39
  %8 = call i8* @fgets(i8* nonnull %6, i32 100, %_IO_FILE* %2), !insn.addr !40
  %9 = call i32 (i8*, i8*, ...) @sscanf(i8* nonnull %6, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2021, i64 0, i64 0), i64* nonnull @global_var_4018, i64* nonnull @global_var_401c), !insn.addr !41
  %10 = load i32, i32* bitcast (i64* @global_var_4018 to i32*), align 8, !insn.addr !42
  %11 = load i32, i32* bitcast (i64* @global_var_401c to i32*), align 8, !insn.addr !43
  %12 = mul i32 %11, %10, !insn.addr !44
  %13 = call i64* @malloc(i32 %12), !insn.addr !45
  %14 = ptrtoint i64* %13 to i64, !insn.addr !45
  store i64 %14, i64* @global_var_4020, align 8, !insn.addr !46
  %15 = load i32, i32* bitcast (i64* @global_var_401c to i32*), align 8, !insn.addr !47
  %16 = icmp eq i32 %15, 0, !insn.addr !48
  br i1 %16, label %dec_label_pc_13c1, label %dec_label_pc_139e.preheader.lr.ph, !insn.addr !48

dec_label_pc_139e.preheader.lr.ph:                ; preds = %dec_label_pc_12cb
  %.pre = load i32, i32* bitcast (i64* @global_var_4018 to i32*), align 8
  store i32 %15, i32* %.reg2mem28
  store i32 %.pre, i32* %.reg2mem30
  store i32 0, i32* %storemerge312.reg2mem
  br label %dec_label_pc_139e.preheader

dec_label_pc_1356:                                ; preds = %dec_label_pc_139e.preheader, %dec_label_pc_1356
  %storemerge49.reload = load i32, i32* %storemerge49.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %17 = mul i32 %.reload, %storemerge312.reload, !insn.addr !49
  %18 = add i32 %17, %storemerge49.reload, !insn.addr !50
  %19 = call i32 @fgetc(%_IO_FILE* %2), !insn.addr !51
  %20 = load i64, i64* @global_var_4020, align 8, !insn.addr !52
  %21 = sext i32 %18 to i64, !insn.addr !53
  %22 = add i64 %20, %21, !insn.addr !54
  %23 = trunc i32 %19 to i8, !insn.addr !55
  %24 = inttoptr i64 %22 to i8*, !insn.addr !55
  store i8 %23, i8* %24, align 1, !insn.addr !55
  %25 = add i32 %storemerge49.reload, 1, !insn.addr !56
  %26 = load i32, i32* bitcast (i64* @global_var_4018 to i32*), align 8, !insn.addr !57
  %27 = zext i32 %26 to i64, !insn.addr !57
  %28 = sext i32 %25 to i64, !insn.addr !58
  %29 = icmp slt i64 %28, %27, !insn.addr !58
  store i32 %26, i32* %.reg2mem, !insn.addr !58
  store i32 %25, i32* %storemerge49.reg2mem, !insn.addr !58
  br i1 %29, label %dec_label_pc_1356, label %dec_label_pc_139e.dec_label_pc_13ac_crit_edge, !insn.addr !58

dec_label_pc_139e.dec_label_pc_13ac_crit_edge:    ; preds = %dec_label_pc_1356
  %.pre16 = load i32, i32* bitcast (i64* @global_var_401c to i32*), align 8
  store i32 %.pre16, i32* %.reg2mem24
  store i32 %26, i32* %.reg2mem26
  store i32 %18, i32* %stack_var_-148.0.lcssa.reg2mem
  br label %dec_label_pc_13ac

dec_label_pc_13ac:                                ; preds = %dec_label_pc_139e.preheader, %dec_label_pc_139e.dec_label_pc_13ac_crit_edge
  %stack_var_-148.0.lcssa.reload = load i32, i32* %stack_var_-148.0.lcssa.reg2mem
  %.reload27 = load i32, i32* %.reg2mem26
  %.reload25 = load i32, i32* %.reg2mem24, !insn.addr !47
  %30 = add i32 %storemerge312.reload, 1, !insn.addr !59
  %31 = zext i32 %.reload25 to i64, !insn.addr !47
  %32 = sext i32 %30 to i64, !insn.addr !48
  %33 = icmp slt i64 %32, %31, !insn.addr !48
  store i32 %.reload25, i32* %.reg2mem28, !insn.addr !48
  store i32 %.reload27, i32* %.reg2mem30, !insn.addr !48
  store i32 %30, i32* %storemerge312.reg2mem, !insn.addr !48
  store i32 %stack_var_-148.0.lcssa.reload, i32* %stack_var_-148.111.reg2mem, !insn.addr !48
  store i32 %stack_var_-148.0.lcssa.reload, i32* %stack_var_-148.1.lcssa.reg2mem, !insn.addr !48
  br i1 %33, label %dec_label_pc_139e.preheader, label %dec_label_pc_13c1, !insn.addr !48

dec_label_pc_139e.preheader:                      ; preds = %dec_label_pc_139e.preheader.lr.ph, %dec_label_pc_13ac
  %stack_var_-148.111.reload = load i32, i32* %stack_var_-148.111.reg2mem
  %storemerge312.reload = load i32, i32* %storemerge312.reg2mem
  %.reload31 = load i32, i32* %.reg2mem30, !insn.addr !57
  %.reload29 = load i32, i32* %.reg2mem28
  %34 = icmp eq i32 %.reload31, 0, !insn.addr !58
  store i32 %.reload31, i32* %.reg2mem, !insn.addr !58
  store i32 0, i32* %storemerge49.reg2mem, !insn.addr !58
  store i32 %.reload29, i32* %.reg2mem24, !insn.addr !58
  store i32 0, i32* %.reg2mem26, !insn.addr !58
  store i32 %stack_var_-148.111.reload, i32* %stack_var_-148.0.lcssa.reg2mem, !insn.addr !58
  br i1 %34, label %dec_label_pc_13ac, label %dec_label_pc_1356, !insn.addr !58

dec_label_pc_13c1:                                ; preds = %dec_label_pc_13ac, %dec_label_pc_12cb
  %35 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !60
  %36 = load i32, i32* bitcast (i64* @global_var_401c to i32*), align 8, !insn.addr !61
  %37 = load i32, i32* bitcast (i64* @global_var_4018 to i32*), align 8, !insn.addr !62
  %38 = mul i32 %37, %36, !insn.addr !63
  %39 = call i64* @malloc(i32 %38), !insn.addr !64
  %40 = ptrtoint i64* %39 to i64, !insn.addr !64
  %41 = load i32, i32* bitcast (i64* @global_var_401c to i32*), align 8, !insn.addr !65
  %42 = icmp eq i32 %41, 0, !insn.addr !66
  br i1 %42, label %dec_label_pc_14df, label %dec_label_pc_149e.preheader.lr.ph, !insn.addr !66

dec_label_pc_149e.preheader.lr.ph:                ; preds = %dec_label_pc_13c1
  %stack_var_-148.1.lcssa.reload = load i32, i32* %stack_var_-148.1.lcssa.reg2mem
  %43 = add i64 %40, 1, !insn.addr !67
  store i32 0, i32* %storemerge7.reg2mem
  store i32 %stack_var_-148.1.lcssa.reload, i32* %stack_var_-148.36.reg2mem
  br label %dec_label_pc_149e.preheader

dec_label_pc_1408:                                ; preds = %dec_label_pc_149e.preheader, %dec_label_pc_1408
  %storemerge25.reload = load i32, i32* %storemerge25.reg2mem
  %.reload33 = load i32, i32* %.reg2mem32
  %44 = mul i32 %.reload33, %storemerge7.reload, !insn.addr !68
  %45 = add i32 %44, %storemerge25.reload, !insn.addr !69
  %46 = load i64, i64* @global_var_4020, align 8, !insn.addr !70
  %47 = sext i32 %45 to i64
  %48 = add i64 %46, %47, !insn.addr !71
  %49 = inttoptr i64 %48 to i8*, !insn.addr !72
  %50 = load i8, i8* %49, align 1, !insn.addr !72
  %51 = sext i8 %50 to i64, !insn.addr !73
  %narrow = mul nsw i64 %51, -21390621430
  %52 = udiv i64 %narrow, 4294967296, !insn.addr !74
  %53 = trunc i64 %52 to i32, !insn.addr !75
  %54 = sext i8 %50 to i32
  %55 = mul nsw i32 %54, 10, !insn.addr !75
  %56 = add i32 %55, %53, !insn.addr !75
  %57 = ashr i32 %56, 7, !insn.addr !76
  %58 = ashr i32 %55, 31, !insn.addr !77
  %59 = sub nsw i32 %57, %58, !insn.addr !78
  %60 = add i64 %47, %40, !insn.addr !79
  %61 = sext i32 %59 to i64, !insn.addr !80
  %62 = add i64 %61, ptrtoint ([11 x i8]* @global_var_2027 to i64), !insn.addr !81
  %63 = inttoptr i64 %62 to i8*, !insn.addr !81
  %64 = load i8, i8* %63, align 1, !insn.addr !81
  %65 = inttoptr i64 %60 to i8*, !insn.addr !82
  store i8 %64, i8* %65, align 1, !insn.addr !82
  %66 = add i32 %storemerge25.reload, 1, !insn.addr !83
  %67 = load i32, i32* bitcast (i64* @global_var_4018 to i32*), align 8, !insn.addr !84
  %68 = zext i32 %67 to i64, !insn.addr !84
  %69 = sext i32 %66 to i64, !insn.addr !85
  %70 = icmp slt i64 %69, %68, !insn.addr !85
  store i32 %67, i32* %.reg2mem32, !insn.addr !85
  store i32 %66, i32* %storemerge25.reg2mem, !insn.addr !85
  store i64 %47, i64* %.pre-phi.reg2mem, !insn.addr !85
  store i32 %45, i32* %stack_var_-148.2.lcssa.reg2mem, !insn.addr !85
  br i1 %70, label %dec_label_pc_1408, label %dec_label_pc_14b0, !insn.addr !85

dec_label_pc_14b0:                                ; preds = %dec_label_pc_1408, %dec_label_pc_149e.preheader.dec_label_pc_14b0_crit_edge
  %stack_var_-148.2.lcssa.reload = load i32, i32* %stack_var_-148.2.lcssa.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %71 = add i64 %43, %.pre-phi.reload, !insn.addr !86
  %72 = inttoptr i64 %71 to i8*, !insn.addr !87
  store i8 10, i8* %72, align 1, !insn.addr !87
  %73 = add i32 %storemerge7.reload, 1, !insn.addr !88
  %74 = load i32, i32* bitcast (i64* @global_var_401c to i32*), align 8, !insn.addr !65
  %75 = zext i32 %74 to i64, !insn.addr !65
  %76 = sext i32 %73 to i64, !insn.addr !66
  %77 = icmp slt i64 %76, %75, !insn.addr !66
  store i32 %73, i32* %storemerge7.reg2mem, !insn.addr !66
  store i32 %stack_var_-148.2.lcssa.reload, i32* %stack_var_-148.36.reg2mem, !insn.addr !66
  br i1 %77, label %dec_label_pc_149e.preheader, label %dec_label_pc_14df, !insn.addr !66

dec_label_pc_149e.preheader:                      ; preds = %dec_label_pc_149e.preheader.lr.ph, %dec_label_pc_14b0
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  %78 = load i32, i32* bitcast (i64* @global_var_4018 to i32*), align 8, !insn.addr !84
  %79 = icmp eq i32 %78, 0, !insn.addr !85
  store i32 %78, i32* %.reg2mem32, !insn.addr !85
  store i32 0, i32* %storemerge25.reg2mem, !insn.addr !85
  br i1 %79, label %dec_label_pc_149e.preheader.dec_label_pc_14b0_crit_edge, label %dec_label_pc_1408, !insn.addr !85

dec_label_pc_149e.preheader.dec_label_pc_14b0_crit_edge: ; preds = %dec_label_pc_149e.preheader
  %stack_var_-148.36.reload = load i32, i32* %stack_var_-148.36.reg2mem
  %.pre17 = sext i32 %stack_var_-148.36.reload to i64, !insn.addr !89
  store i64 %.pre17, i64* %.pre-phi.reg2mem
  store i32 %stack_var_-148.36.reload, i32* %stack_var_-148.2.lcssa.reg2mem
  br label %dec_label_pc_14b0

dec_label_pc_14df:                                ; preds = %dec_label_pc_14b0, %dec_label_pc_13c1
  %80 = load i64, i64* @global_var_4020, align 8, !insn.addr !90
  %81 = inttoptr i64 %80 to i64*, !insn.addr !91
  call void @free(i64* %81), !insn.addr !91
  %82 = call i64 @__readfsqword(i64 40), !insn.addr !92
  %83 = icmp eq i64 %0, %82, !insn.addr !92
  store i64 %40, i64* %rax.0.reg2mem, !insn.addr !93
  br i1 %83, label %dec_label_pc_1506, label %dec_label_pc_1501, !insn.addr !93

dec_label_pc_1501:                                ; preds = %dec_label_pc_14df
  call void @__stack_chk_fail(), !insn.addr !94
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !94
  br label %dec_label_pc_1506, !insn.addr !94

dec_label_pc_1506:                                ; preds = %dec_label_pc_1501, %dec_label_pc_14df
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !95

; uselistorder directives
  uselistorder i32 %stack_var_-148.36.reload, { 1, 0 }
  uselistorder i32 %storemerge7.reload, { 1, 0 }
  uselistorder i32 %55, { 1, 0 }
  uselistorder i64 %47, { 0, 2, 1 }
  uselistorder i32 %storemerge25.reload, { 1, 0 }
  uselistorder i32 %.reload31, { 1, 0 }
  uselistorder i32 %storemerge312.reload, { 1, 0 }
  uselistorder i32 %storemerge49.reload, { 1, 0 }
  uselistorder %_IO_FILE* %2, { 0, 1, 3, 2, 4 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge49.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem24, { 1, 0, 2 }
  uselistorder i32* %.reg2mem26, { 1, 0, 2 }
  uselistorder i32* %stack_var_-148.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i32* %.reg2mem32, { 1, 2, 0 }
  uselistorder i32* %storemerge25.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.pre-phi.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-148.2.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i32 0, { 1, 6, 0, 7, 3, 4, 5, 2, 8 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32* bitcast (i64* @global_var_401c to i32*), { 3, 2, 4, 0, 1, 5 }
  uselistorder i32* bitcast (i64* @global_var_4018 to i32*), { 1, 2, 3, 4, 0, 5 }
  uselistorder i64* @global_var_401c, { 1, 0 }
  uselistorder i64* @global_var_4018, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder label %dec_label_pc_149e.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_14b0, { 1, 0 }
  uselistorder label %dec_label_pc_139e.preheader, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1508:
  %0 = call i64 @toAscii(i64 ptrtoint ([10 x i8]* @global_var_2032 to i64)), !insn.addr !96
  %1 = inttoptr i64 %0 to i8*, !insn.addr !97
  %2 = call i32 @puts(i8* %1), !insn.addr !97
  ret i64 0, !insn.addr !98

; uselistorder directives
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 13, 2, 0, 14, 9, 10, 11, 12 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_153c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !99

; uselistorder directives
  uselistorder i32 1, { 1, 24, 23, 26, 25, 20, 21, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 22, 19 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @fgetc(%_IO_FILE*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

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
!33 = !{i64 4735}
!34 = !{i64 4770}
!35 = !{i64 4779}
!36 = !{i64 4784}
!37 = !{i64 4796}
!38 = !{i64 4806}
!39 = !{i64 4827}
!40 = !{i64 4848}
!41 = !{i64 4889}
!42 = !{i64 4894}
!43 = !{i64 4900}
!44 = !{i64 4906}
!45 = !{i64 4914}
!46 = !{i64 4919}
!47 = !{i64 5043}
!48 = !{i64 5055}
!49 = !{i64 4956}
!50 = !{i64 4971}
!51 = !{i64 4986}
!52 = !{i64 4993}
!53 = !{i64 5006}
!54 = !{i64 5008}
!55 = !{i64 5013}
!56 = !{i64 5015}
!57 = !{i64 5022}
!58 = !{i64 5034}
!59 = !{i64 5036}
!60 = !{i64 5064}
!61 = !{i64 5069}
!62 = !{i64 5075}
!63 = !{i64 5081}
!64 = !{i64 5089}
!65 = !{i64 5325}
!66 = !{i64 5337}
!67 = !{i64 5304}
!68 = !{i64 5134}
!69 = !{i64 5149}
!70 = !{i64 5157}
!71 = !{i64 5172}
!72 = !{i64 5175}
!73 = !{i64 5181}
!74 = !{i64 5212}
!75 = !{i64 5216}
!76 = !{i64 5220}
!77 = !{i64 5223}
!78 = !{i64 5226}
!79 = !{i64 5247}
!80 = !{i64 5256}
!81 = !{i64 5265}
!82 = !{i64 5269}
!83 = !{i64 5271}
!84 = !{i64 5278}
!85 = !{i64 5290}
!86 = !{i64 5312}
!87 = !{i64 5315}
!88 = !{i64 5318}
!89 = !{i64 5302}
!90 = !{i64 5343}
!91 = !{i64 5353}
!92 = !{i64 5366}
!93 = !{i64 5375}
!94 = !{i64 5377}
!95 = !{i64 5383}
!96 = !{i64 5406}
!97 = !{i64 5422}
!98 = !{i64 5433}
!99 = !{i64 5448}
