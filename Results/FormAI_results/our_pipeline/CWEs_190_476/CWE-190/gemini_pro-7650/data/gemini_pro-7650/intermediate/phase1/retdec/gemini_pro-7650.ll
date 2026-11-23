source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [10 x i8] c"image.bmp\00"
@global_var_2011 = constant [19 x i8] c"Error opening file\00"
@global_var_2024 = constant [24 x i8] c"Error allocating memory\00"
@global_var_203c = constant [3 x i8] c"wb\00"
@global_var_203f = constant [11 x i8] c"output.bmp\00"
@0 = external global i32
@global_var_204c = local_unnamed_addr constant i32 1056964608
@global_var_2050 = local_unnamed_addr constant i32 1069547520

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

define i32 @function_10d0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define void @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  call void @perror(i8* %s), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4649, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1229:
  %rax.1.reg2mem = alloca i64, !insn.addr !30
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %xmm0.222.reg2mem = alloca i128, !insn.addr !30
  %storemerge23.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem59 = alloca i64, !insn.addr !30
  %.reg2mem57 = alloca i64, !insn.addr !30
  %xmm0.1.lcssa.reg2mem = alloca i128, !insn.addr !30
  %.reg2mem55 = alloca i64, !insn.addr !30
  %.reg2mem53 = alloca i64, !insn.addr !30
  %xmm0.120.reg2mem = alloca i128, !insn.addr !30
  %storemerge721.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem51 = alloca i64, !insn.addr !30
  %xmm0.018.reg2mem = alloca i128, !insn.addr !30
  %storemerge1019.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem49 = alloca i64, !insn.addr !30
  %storemerge1127.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem47 = alloca i64, !insn.addr !30
  %.reg2mem45 = alloca i64, !insn.addr !30
  %.reg2mem43 = alloca i64, !insn.addr !30
  %.reg2mem41 = alloca i64, !insn.addr !30
  %storemerge1226.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem39 = alloca i64, !insn.addr !30
  %storemerge1725.reg2mem = alloca i32, !insn.addr !30
  %.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-76 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2007, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !33
  %3 = icmp eq i1 %2, false, !insn.addr !34
  br i1 %3, label %dec_label_pc_1281, label %dec_label_pc_1268, !insn.addr !34

dec_label_pc_1268:                                ; preds = %dec_label_pc_1229
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !35
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_161d, !insn.addr !36

dec_label_pc_1281:                                ; preds = %dec_label_pc_1229
  %4 = call i32 @fread(i64* nonnull %stack_var_-76, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !37
  %5 = call i32 @fread(i64* nonnull %stack_var_-72, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !38
  %6 = load i64, i64* %stack_var_-76, align 8, !insn.addr !39
  %7 = load i64, i64* %stack_var_-72, align 8, !insn.addr !40
  %sext = mul i64 %6, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !41
  %sext2 = mul i64 %7, 4294967296
  %9 = ashr exact i64 %sext2, 32, !insn.addr !41
  %10 = mul nsw i64 %9, %8, !insn.addr !41
  %11 = trunc i64 %10 to i32, !insn.addr !42
  %12 = mul i32 %11, 3, !insn.addr !43
  %13 = call i64* @malloc(i32 %12), !insn.addr !44
  %14 = icmp eq i64* %13, null, !insn.addr !45
  %15 = icmp eq i1 %14, false, !insn.addr !46
  br i1 %15, label %dec_label_pc_1304, label %dec_label_pc_12df, !insn.addr !46

dec_label_pc_12df:                                ; preds = %dec_label_pc_1281
  call void @perror(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2024, i64 0, i64 0)), !insn.addr !47
  %16 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !48
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_161d, !insn.addr !49

dec_label_pc_1304:                                ; preds = %dec_label_pc_1281
  %17 = ptrtoint i64* %13 to i64, !insn.addr !44
  %18 = load i64, i64* %stack_var_-76, align 8, !insn.addr !50
  %19 = load i64, i64* %stack_var_-72, align 8, !insn.addr !51
  %sext3 = mul i64 %18, 4294967296
  %20 = ashr exact i64 %sext3, 32, !insn.addr !52
  %sext4 = mul i64 %19, 4294967296
  %21 = ashr exact i64 %sext4, 32, !insn.addr !52
  %22 = mul nsw i64 %21, %20, !insn.addr !52
  %23 = trunc i64 %22 to i32, !insn.addr !53
  %24 = mul i32 %23, 3, !insn.addr !54
  %25 = call i32 @fread(i64* %13, i32 1, i32 %24, %_IO_FILE* %1), !insn.addr !55
  %26 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !56
  %27 = load i64, i64* %stack_var_-72, align 8, !insn.addr !57
  %28 = trunc i64 %27 to i32, !insn.addr !58
  %29 = icmp slt i32 %28, 0
  %30 = zext i1 %29 to i32, !insn.addr !59
  %31 = add i32 %30, %28, !insn.addr !60
  %32 = icmp ugt i32 %31, 1, !insn.addr !61
  br i1 %32, label %dec_label_pc_1417.preheader.lr.ph, label %dec_label_pc_143c, !insn.addr !61

dec_label_pc_1417.preheader.lr.ph:                ; preds = %dec_label_pc_1304
  %.pre = load i64, i64* %stack_var_-76, align 8
  store i64 %27, i64* %.reg2mem45
  store i64 %.pre, i64* %.reg2mem47
  store i32 0, i32* %storemerge1127.reg2mem
  br label %dec_label_pc_1417.preheader

dec_label_pc_135b:                                ; preds = %dec_label_pc_135b.dec_label_pc_135b_crit_edge, %dec_label_pc_1409.preheader
  %storemerge1725.reload = load i32, i32* %storemerge1725.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !62
  %33 = trunc i64 %.reload to i32
  %34 = mul i32 %storemerge1127.reload, %33, !insn.addr !63
  %35 = add i32 %34, %storemerge1226.reload, !insn.addr !64
  %36 = mul i32 %35, 3, !insn.addr !65
  %37 = add i32 %36, %storemerge1725.reload, !insn.addr !66
  %38 = sext i32 %37 to i64, !insn.addr !67
  %39 = add i64 %38, %17, !insn.addr !68
  %40 = inttoptr i64 %39 to i8*, !insn.addr !69
  %41 = load i8, i8* %40, align 1, !insn.addr !69
  %42 = load i64, i64* %stack_var_-72, align 8, !insn.addr !70
  %43 = trunc i64 %42 to i32, !insn.addr !70
  %44 = add i32 %43, %83, !insn.addr !71
  %45 = mul i32 %44, %33, !insn.addr !72
  %46 = add i32 %45, %storemerge1226.reload, !insn.addr !73
  %47 = mul i32 %46, 3, !insn.addr !74
  %48 = add i32 %47, %storemerge1725.reload, !insn.addr !75
  %49 = sext i32 %48 to i64, !insn.addr !76
  %50 = add i64 %49, %17, !insn.addr !77
  %51 = inttoptr i64 %50 to i8*, !insn.addr !78
  %52 = load i8, i8* %51, align 1, !insn.addr !78
  store i8 %52, i8* %40, align 1, !insn.addr !79
  %53 = load i64, i64* %stack_var_-72, align 8, !insn.addr !80
  %54 = trunc i64 %53 to i32, !insn.addr !80
  %55 = add i32 %54, %83, !insn.addr !81
  %56 = load i64, i64* %stack_var_-76, align 8, !insn.addr !82
  %57 = trunc i64 %56 to i32
  %58 = mul i32 %55, %57, !insn.addr !83
  %59 = add i32 %58, %storemerge1226.reload, !insn.addr !84
  %60 = mul i32 %59, 3, !insn.addr !85
  %61 = add i32 %60, %storemerge1725.reload, !insn.addr !86
  %62 = sext i32 %61 to i64, !insn.addr !87
  %63 = add i64 %62, %17, !insn.addr !88
  %64 = inttoptr i64 %63 to i8*, !insn.addr !89
  store i8 %41, i8* %64, align 1, !insn.addr !89
  %65 = add nuw nsw i32 %storemerge1725.reload, 1, !insn.addr !90
  %exitcond29 = icmp eq i32 %65, 3
  br i1 %exitcond29, label %dec_label_pc_1413, label %dec_label_pc_135b.dec_label_pc_135b_crit_edge, !insn.addr !91

dec_label_pc_135b.dec_label_pc_135b_crit_edge:    ; preds = %dec_label_pc_135b
  %.pre30 = load i64, i64* %stack_var_-76, align 8
  store i64 %.pre30, i64* %.reg2mem
  store i32 %65, i32* %storemerge1725.reg2mem
  br label %dec_label_pc_135b

dec_label_pc_1413:                                ; preds = %dec_label_pc_135b
  %66 = add i32 %storemerge1226.reload, 1, !insn.addr !92
  %67 = load i64, i64* %stack_var_-76, align 8, !insn.addr !93
  %68 = and i64 %67, 4294967295, !insn.addr !93
  %69 = sext i32 %66 to i64, !insn.addr !94
  %70 = icmp sgt i64 %68, %69, !insn.addr !94
  store i64 %67, i64* %.reg2mem39, !insn.addr !94
  store i32 %66, i32* %storemerge1226.reg2mem, !insn.addr !94
  br i1 %70, label %dec_label_pc_1409.preheader, label %dec_label_pc_1417.dec_label_pc_1423_crit_edge, !insn.addr !94

dec_label_pc_1409.preheader:                      ; preds = %dec_label_pc_1409.preheader.lr.ph, %dec_label_pc_1413
  %storemerge1226.reload = load i32, i32* %storemerge1226.reg2mem
  %.reload40 = load i64, i64* %.reg2mem39
  store i64 %.reload40, i64* %.reg2mem
  store i32 0, i32* %storemerge1725.reg2mem
  br label %dec_label_pc_135b

dec_label_pc_1417.dec_label_pc_1423_crit_edge:    ; preds = %dec_label_pc_1413
  %.pre31 = load i64, i64* %stack_var_-72, align 8
  store i64 %.pre31, i64* %.reg2mem41
  store i64 %67, i64* %.reg2mem43
  br label %dec_label_pc_1423

dec_label_pc_1423:                                ; preds = %dec_label_pc_1417.preheader, %dec_label_pc_1417.dec_label_pc_1423_crit_edge
  %.reload44 = load i64, i64* %.reg2mem43
  %.reload42 = load i64, i64* %.reg2mem41, !insn.addr !57
  %71 = add i32 %storemerge1127.reload, 1, !insn.addr !95
  %72 = trunc i64 %.reload42 to i32, !insn.addr !58
  %73 = icmp slt i32 %72, 0
  %74 = zext i1 %73 to i32, !insn.addr !59
  %75 = add i32 %74, %72, !insn.addr !60
  %76 = ashr i32 %75, 1, !insn.addr !96
  %77 = zext i32 %76 to i64, !insn.addr !96
  %78 = sext i32 %71 to i64, !insn.addr !61
  %79 = icmp slt i64 %78, %77, !insn.addr !61
  store i64 %.reload42, i64* %.reg2mem45, !insn.addr !61
  store i64 %.reload44, i64* %.reg2mem47, !insn.addr !61
  store i32 %71, i32* %storemerge1127.reg2mem, !insn.addr !61
  br i1 %79, label %dec_label_pc_1417.preheader, label %dec_label_pc_143c, !insn.addr !61

dec_label_pc_1417.preheader:                      ; preds = %dec_label_pc_1417.preheader.lr.ph, %dec_label_pc_1423
  %storemerge1127.reload = load i32, i32* %storemerge1127.reg2mem
  %.reload48 = load i64, i64* %.reg2mem47, !insn.addr !93
  %.reload46 = load i64, i64* %.reg2mem45
  %80 = and i64 %.reload48, 4294967295, !insn.addr !93
  %81 = icmp eq i64 %80, 0, !insn.addr !94
  store i64 %.reload46, i64* %.reg2mem41, !insn.addr !94
  store i64 %.reload48, i64* %.reg2mem43, !insn.addr !94
  br i1 %81, label %dec_label_pc_1423, label %dec_label_pc_1409.preheader.lr.ph, !insn.addr !94

dec_label_pc_1409.preheader.lr.ph:                ; preds = %dec_label_pc_1417.preheader
  %82 = sub i32 0, %storemerge1127.reload
  %83 = sub i32 %82, 1
  store i64 %.reload48, i64* %.reg2mem39
  store i32 0, i32* %storemerge1226.reg2mem
  br label %dec_label_pc_1409.preheader

dec_label_pc_143c:                                ; preds = %dec_label_pc_1423, %dec_label_pc_1304
  %84 = call i128 @__asm_movss(i32 1056964608), !insn.addr !97
  %85 = call i64 @__asm_movss.1(i128 %84), !insn.addr !98
  %86 = call i128 @__asm_movss(i32 1069547520), !insn.addr !99
  %87 = call i64 @__asm_movss.1(i128 %86), !insn.addr !100
  %88 = load i64, i64* %stack_var_-72, align 8, !insn.addr !101
  %89 = and i64 %88, 4294967295, !insn.addr !101
  %90 = icmp eq i64 %89, 0, !insn.addr !102
  br i1 %90, label %dec_label_pc_1559, label %dec_label_pc_153d.preheader.lr.ph, !insn.addr !102

dec_label_pc_153d.preheader.lr.ph:                ; preds = %dec_label_pc_143c
  %91 = trunc i64 %85 to i32, !insn.addr !98
  %92 = trunc i64 %87 to i32, !insn.addr !100
  %.pre32 = load i64, i64* %stack_var_-76, align 8
  store i64 %88, i64* %.reg2mem57
  store i64 %.pre32, i64* %.reg2mem59
  store i32 0, i32* %storemerge23.reg2mem
  store i128 %86, i128* %xmm0.222.reg2mem
  br label %dec_label_pc_153d.preheader

dec_label_pc_147a:                                ; preds = %dec_label_pc_147a.dec_label_pc_147a_crit_edge, %dec_label_pc_152f.preheader
  %xmm0.018.reload = load i128, i128* %xmm0.018.reg2mem
  %storemerge1019.reload = load i32, i32* %storemerge1019.reg2mem
  %.reload50 = load i64, i64* %.reg2mem49, !insn.addr !103
  %93 = trunc i64 %.reload50 to i32
  %94 = mul i32 %storemerge23.reload, %93, !insn.addr !104
  %95 = add i32 %94, %storemerge721.reload, !insn.addr !105
  %96 = mul i32 %95, 3, !insn.addr !106
  %97 = add i32 %96, %storemerge1019.reload, !insn.addr !107
  %98 = sext i32 %97 to i64, !insn.addr !108
  %99 = add i64 %98, %17, !insn.addr !109
  %100 = inttoptr i64 %99 to i8*, !insn.addr !110
  %101 = load i8, i8* %100, align 1, !insn.addr !110
  %102 = zext i8 %101 to i32, !insn.addr !111
  %103 = add nsw i32 %102, -128, !insn.addr !112
  %104 = call i128 @__asm_pxor(i128 %xmm0.018.reload, i128 %xmm0.018.reload), !insn.addr !113
  %105 = call i128 @__asm_cvtsi2ss(i32 %103), !insn.addr !114
  %106 = call i128 @__asm_movaps(i128 %105), !insn.addr !115
  %107 = call i128 @__asm_mulss(i128 %106, i32 %92), !insn.addr !116
  %108 = load i32, i32* inttoptr (i64 8276 to i32*), align 4, !insn.addr !117
  %109 = call i128 @__asm_movss(i32 %108), !insn.addr !117
  %110 = call i128 @__asm_addss(i128 %109, i128 %107), !insn.addr !118
  %111 = call i32 @__asm_cvttss2si(i128 %110), !insn.addr !119
  %112 = call i128 @__asm_pxor(i128 %110, i128 %110), !insn.addr !120
  %113 = call i128 @__asm_cvtsi2ss(i32 %111), !insn.addr !121
  %114 = call i128 @__asm_addss.2(i128 %113, i32 %91), !insn.addr !122
  %115 = call i32 @__asm_cvttss2si(i128 %114), !insn.addr !123
  %116 = icmp slt i32 %115, 0, !insn.addr !124
  %117 = icmp eq i1 %116, false, !insn.addr !125
  %118 = icmp slt i32 %115, 255
  %spec.select = select i1 %118, i32 %115, i32 255
  %119 = load i64, i64* %stack_var_-76, align 8, !insn.addr !126
  %120 = trunc i64 %119 to i32
  %121 = mul i32 %storemerge23.reload, %120, !insn.addr !127
  %122 = add i32 %121, %storemerge721.reload, !insn.addr !128
  %123 = mul i32 %122, 3, !insn.addr !129
  %124 = add i32 %123, %storemerge1019.reload, !insn.addr !130
  %125 = sext i32 %124 to i64, !insn.addr !131
  %126 = add i64 %125, %17, !insn.addr !132
  %127 = trunc i32 %spec.select to i8
  %128 = select i1 %117, i8 %127, i8 0, !insn.addr !133
  %129 = inttoptr i64 %126 to i8*, !insn.addr !133
  store i8 %128, i8* %129, align 1, !insn.addr !133
  %130 = add nuw nsw i32 %storemerge1019.reload, 1, !insn.addr !134
  %exitcond = icmp eq i32 %130, 3
  br i1 %exitcond, label %dec_label_pc_1539, label %dec_label_pc_147a.dec_label_pc_147a_crit_edge, !insn.addr !135

dec_label_pc_147a.dec_label_pc_147a_crit_edge:    ; preds = %dec_label_pc_147a
  %.pre33 = load i64, i64* %stack_var_-76, align 8
  store i64 %.pre33, i64* %.reg2mem49
  store i32 %130, i32* %storemerge1019.reg2mem
  store i128 %114, i128* %xmm0.018.reg2mem
  br label %dec_label_pc_147a

dec_label_pc_1539:                                ; preds = %dec_label_pc_147a
  %131 = add i32 %storemerge721.reload, 1, !insn.addr !136
  %132 = load i64, i64* %stack_var_-76, align 8, !insn.addr !137
  %133 = and i64 %132, 4294967295, !insn.addr !137
  %134 = sext i32 %131 to i64, !insn.addr !138
  %135 = icmp sgt i64 %133, %134, !insn.addr !138
  store i64 %132, i64* %.reg2mem51, !insn.addr !138
  store i32 %131, i32* %storemerge721.reg2mem, !insn.addr !138
  store i128 %114, i128* %xmm0.120.reg2mem, !insn.addr !138
  br i1 %135, label %dec_label_pc_152f.preheader, label %dec_label_pc_153d.dec_label_pc_1549_crit_edge, !insn.addr !138

dec_label_pc_152f.preheader:                      ; preds = %dec_label_pc_153d.preheader, %dec_label_pc_1539
  %xmm0.120.reload = load i128, i128* %xmm0.120.reg2mem
  %storemerge721.reload = load i32, i32* %storemerge721.reg2mem
  %.reload52 = load i64, i64* %.reg2mem51
  store i64 %.reload52, i64* %.reg2mem49
  store i32 0, i32* %storemerge1019.reg2mem
  store i128 %xmm0.120.reload, i128* %xmm0.018.reg2mem
  br label %dec_label_pc_147a

dec_label_pc_153d.dec_label_pc_1549_crit_edge:    ; preds = %dec_label_pc_1539
  %.pre34 = load i64, i64* %stack_var_-72, align 8
  store i64 %.pre34, i64* %.reg2mem53
  store i64 %132, i64* %.reg2mem55
  store i128 %114, i128* %xmm0.1.lcssa.reg2mem
  br label %dec_label_pc_1549

dec_label_pc_1549:                                ; preds = %dec_label_pc_153d.preheader, %dec_label_pc_153d.dec_label_pc_1549_crit_edge
  %xmm0.1.lcssa.reload = load i128, i128* %xmm0.1.lcssa.reg2mem
  %.reload56 = load i64, i64* %.reg2mem55
  %.reload54 = load i64, i64* %.reg2mem53, !insn.addr !101
  %136 = add i32 %storemerge23.reload, 1, !insn.addr !139
  %137 = and i64 %.reload54, 4294967295, !insn.addr !101
  %138 = sext i32 %136 to i64, !insn.addr !102
  %139 = icmp sgt i64 %137, %138, !insn.addr !102
  store i64 %.reload54, i64* %.reg2mem57, !insn.addr !102
  store i64 %.reload56, i64* %.reg2mem59, !insn.addr !102
  store i32 %136, i32* %storemerge23.reg2mem, !insn.addr !102
  store i128 %xmm0.1.lcssa.reload, i128* %xmm0.222.reg2mem, !insn.addr !102
  br i1 %139, label %dec_label_pc_153d.preheader, label %dec_label_pc_1559, !insn.addr !102

dec_label_pc_153d.preheader:                      ; preds = %dec_label_pc_153d.preheader.lr.ph, %dec_label_pc_1549
  %xmm0.222.reload = load i128, i128* %xmm0.222.reg2mem
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload60 = load i64, i64* %.reg2mem59, !insn.addr !137
  %.reload58 = load i64, i64* %.reg2mem57
  %140 = and i64 %.reload60, 4294967295, !insn.addr !137
  %141 = icmp eq i64 %140, 0, !insn.addr !138
  store i64 %.reload60, i64* %.reg2mem51, !insn.addr !138
  store i32 0, i32* %storemerge721.reg2mem, !insn.addr !138
  store i128 %xmm0.222.reload, i128* %xmm0.120.reg2mem, !insn.addr !138
  store i64 %.reload58, i64* %.reg2mem53, !insn.addr !138
  store i64 %.reload60, i64* %.reg2mem55, !insn.addr !138
  store i128 %xmm0.222.reload, i128* %xmm0.1.lcssa.reg2mem, !insn.addr !138
  br i1 %141, label %dec_label_pc_1549, label %dec_label_pc_152f.preheader, !insn.addr !138

dec_label_pc_1559:                                ; preds = %dec_label_pc_1549, %dec_label_pc_143c
  %142 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_203f, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_203c, i64 0, i64 0)), !insn.addr !140
  %143 = icmp eq %_IO_FILE* %142, null, !insn.addr !141
  %144 = icmp eq i1 %143, false, !insn.addr !142
  br i1 %144, label %dec_label_pc_159f, label %dec_label_pc_157d, !insn.addr !142

dec_label_pc_157d:                                ; preds = %dec_label_pc_1559
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !143
  call void @free(i64* %13), !insn.addr !144
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !145
  br label %dec_label_pc_161d, !insn.addr !145

dec_label_pc_159f:                                ; preds = %dec_label_pc_1559
  %145 = call i32 @fwrite(i64* nonnull %stack_var_-76, i32 4, i32 1, %_IO_FILE* %142), !insn.addr !146
  %146 = call i32 @fwrite(i64* nonnull %stack_var_-72, i32 4, i32 1, %_IO_FILE* %142), !insn.addr !147
  %147 = load i64, i64* %stack_var_-76, align 8, !insn.addr !148
  %148 = load i64, i64* %stack_var_-72, align 8, !insn.addr !149
  %sext5 = mul i64 %147, 4294967296
  %149 = ashr exact i64 %sext5, 32, !insn.addr !150
  %sext6 = mul i64 %148, 4294967296
  %150 = ashr exact i64 %sext6, 32, !insn.addr !150
  %151 = mul nsw i64 %150, %149, !insn.addr !150
  %152 = trunc i64 %151 to i32, !insn.addr !151
  %153 = mul i32 %152, 3, !insn.addr !152
  %154 = call i32 @fwrite(i64* %13, i32 1, i32 %153, %_IO_FILE* %142), !insn.addr !153
  %155 = call i32 @fclose(%_IO_FILE* %142), !insn.addr !154
  call void @free(i64* %13), !insn.addr !155
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !156
  br label %dec_label_pc_161d, !insn.addr !156

dec_label_pc_161d:                                ; preds = %dec_label_pc_159f, %dec_label_pc_157d, %dec_label_pc_12df, %dec_label_pc_1268
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %156 = call i64 @__readfsqword(i64 40), !insn.addr !157
  %157 = icmp eq i64 %0, %156, !insn.addr !157
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !158
  br i1 %157, label %dec_label_pc_1631, label %dec_label_pc_162c, !insn.addr !158

dec_label_pc_162c:                                ; preds = %dec_label_pc_161d
  call void @__stack_chk_fail(), !insn.addr !159
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !159
  br label %dec_label_pc_1631, !insn.addr !159

dec_label_pc_1631:                                ; preds = %dec_label_pc_162c, %dec_label_pc_161d
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !160

; uselistorder directives
  uselistorder %_IO_FILE* %142, { 1, 0, 3, 2, 4 }
  uselistorder i64 %.reload60, { 2, 1, 0 }
  uselistorder i32 %storemerge23.reload, { 1, 2, 0 }
  uselistorder i128 %xmm0.222.reload, { 1, 0 }
  uselistorder i32 %storemerge721.reload, { 1, 2, 0 }
  uselistorder i128 %110, { 2, 1, 0 }
  uselistorder i32 %storemerge1019.reload, { 0, 2, 1 }
  uselistorder i128 %xmm0.018.reload, { 1, 0 }
  uselistorder i64 %.reload48, { 1, 2, 0 }
  uselistorder i32 %storemerge1127.reload, { 2, 1, 0 }
  uselistorder i32 %72, { 1, 0 }
  uselistorder i32 %storemerge1226.reload, { 1, 2, 3, 0 }
  uselistorder i32 %33, { 1, 0 }
  uselistorder i32 %storemerge1725.reload, { 0, 3, 2, 1 }
  uselistorder i32 %28, { 1, 0 }
  uselistorder i64* %13, { 0, 1, 2, 3, 5, 4 }
  uselistorder %_IO_FILE* %1, { 2, 1, 0, 4, 3, 5 }
  uselistorder i64* %stack_var_-76, { 6, 4, 7, 0, 8, 1, 9, 2, 10, 3, 11, 12, 5 }
  uselistorder i64* %stack_var_-72, { 6, 4, 0, 3, 1, 7, 8, 2, 9, 10, 5 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge1725.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem39, { 2, 0, 1 }
  uselistorder i32* %storemerge1226.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem41, { 2, 0, 1 }
  uselistorder i64* %.reg2mem43, { 2, 0, 1 }
  uselistorder i64* %.reg2mem49, { 2, 1, 0 }
  uselistorder i32* %storemerge1019.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.018.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem51, { 1, 0, 2 }
  uselistorder i32* %storemerge721.reg2mem, { 1, 0, 2 }
  uselistorder i128* %xmm0.120.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem53, { 1, 0, 2 }
  uselistorder i64* %.reg2mem55, { 1, 0, 2 }
  uselistorder i128* %xmm0.1.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 0, 2, 1, 3 }
  uselistorder i64 4294967295, { 2, 5, 4, 1, 0, 3 }
  uselistorder i32 0, { 1, 2, 9, 0, 4, 6, 7, 5, 3, 8 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i32 3, { 2, 1, 8, 9, 0, 5, 6, 7, 3, 4 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder i64 1, { 2, 1, 0 }
  uselistorder void (i8*)* @perror, { 2, 1, 0, 3 }
  uselistorder i1 false, { 1, 0, 2, 3, 4 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 0, { 0, 6, 7, 8, 9, 4, 5, 3, 10, 11, 12, 13, 14, 15, 16, 17, 19, 2, 1, 20, 18 }
  uselistorder label %dec_label_pc_153d.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_147a, { 1, 0 }
  uselistorder label %dec_label_pc_1417.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_135b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1634:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !161

; uselistorder directives
  uselistorder i32 1, { 1, 29, 30, 31, 40, 39, 38, 27, 44, 43, 42, 41, 28, 32, 33, 34, 36, 35, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 37, 26 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movss(i32) local_unnamed_addr

declare i64 @__asm_movss.1(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movaps(i128) local_unnamed_addr

declare i128 @__asm_mulss(i128, i32) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

declare i128 @__asm_addss.2(i128, i32) local_unnamed_addr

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
!31 = !{i64 4661}
!32 = !{i64 4696}
!33 = !{i64 4705}
!34 = !{i64 4710}
!35 = !{i64 4722}
!36 = !{i64 4732}
!37 = !{i64 4761}
!38 = !{i64 4790}
!39 = !{i64 4795}
!40 = !{i64 4798}
!41 = !{i64 4801}
!42 = !{i64 4806}
!43 = !{i64 4808}
!44 = !{i64 4815}
!45 = !{i64 4824}
!46 = !{i64 4829}
!47 = !{i64 4841}
!48 = !{i64 4853}
!49 = !{i64 4863}
!50 = !{i64 4868}
!51 = !{i64 4871}
!52 = !{i64 4874}
!53 = !{i64 4879}
!54 = !{i64 4881}
!55 = !{i64 4902}
!56 = !{i64 4914}
!57 = !{i64 5159}
!58 = !{i64 5162}
!59 = !{i64 5164}
!60 = !{i64 5167}
!61 = !{i64 5174}
!62 = !{i64 4955}
!63 = !{i64 4958}
!64 = !{i64 4967}
!65 = !{i64 4973}
!66 = !{i64 4978}
!67 = !{i64 4980}
!68 = !{i64 4987}
!69 = !{i64 4990}
!70 = !{i64 4996}
!71 = !{i64 5002}
!72 = !{i64 5008}
!73 = !{i64 5014}
!74 = !{i64 5020}
!75 = !{i64 5025}
!76 = !{i64 5027}
!77 = !{i64 5034}
!78 = !{i64 5073}
!79 = !{i64 5076}
!80 = !{i64 5078}
!81 = !{i64 5084}
!82 = !{i64 5087}
!83 = !{i64 5090}
!84 = !{i64 5096}
!85 = !{i64 5102}
!86 = !{i64 5107}
!87 = !{i64 5109}
!88 = !{i64 5116}
!89 = !{i64 5123}
!90 = !{i64 5125}
!91 = !{i64 5133}
!92 = !{i64 5139}
!93 = !{i64 5143}
!94 = !{i64 5149}
!95 = !{i64 5155}
!96 = !{i64 5169}
!97 = !{i64 5180}
!98 = !{i64 5188}
!99 = !{i64 5193}
!100 = !{i64 5201}
!101 = !{i64 5453}
!102 = !{i64 5459}
!103 = !{i64 5242}
!104 = !{i64 5245}
!105 = !{i64 5254}
!106 = !{i64 5260}
!107 = !{i64 5265}
!108 = !{i64 5267}
!109 = !{i64 5274}
!110 = !{i64 5277}
!111 = !{i64 5283}
!112 = !{i64 5289}
!113 = !{i64 5292}
!114 = !{i64 5296}
!115 = !{i64 5300}
!116 = !{i64 5303}
!117 = !{i64 5308}
!118 = !{i64 5316}
!119 = !{i64 5320}
!120 = !{i64 5327}
!121 = !{i64 5331}
!122 = !{i64 5336}
!123 = !{i64 5341}
!124 = !{i64 5348}
!125 = !{i64 5352}
!126 = !{i64 5379}
!127 = !{i64 5382}
!128 = !{i64 5391}
!129 = !{i64 5397}
!130 = !{i64 5402}
!131 = !{i64 5404}
!132 = !{i64 5411}
!133 = !{i64 5417}
!134 = !{i64 5419}
!135 = !{i64 5427}
!136 = !{i64 5433}
!137 = !{i64 5437}
!138 = !{i64 5443}
!139 = !{i64 5449}
!140 = !{i64 5485}
!141 = !{i64 5494}
!142 = !{i64 5499}
!143 = !{i64 5511}
!144 = !{i64 5523}
!145 = !{i64 5533}
!146 = !{i64 5559}
!147 = !{i64 5588}
!148 = !{i64 5593}
!149 = !{i64 5596}
!150 = !{i64 5599}
!151 = !{i64 5604}
!152 = !{i64 5606}
!153 = !{i64 5627}
!154 = !{i64 5639}
!155 = !{i64 5651}
!156 = !{i64 5656}
!157 = !{i64 5665}
!158 = !{i64 5674}
!159 = !{i64 5676}
!160 = !{i64 5682}
!161 = !{i64 5696}
