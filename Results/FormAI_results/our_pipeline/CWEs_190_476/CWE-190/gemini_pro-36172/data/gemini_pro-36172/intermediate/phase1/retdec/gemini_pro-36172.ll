source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [40 x i8] c"Usage: %s <input> <output> <operation>\0A\00"
@global_var_2030 = constant [53 x i8] c"Operation can be one of: flip, brightness, contrast\0A\00"
@global_var_2065 = constant [3 x i8] c"rb\00"
@global_var_2068 = constant [26 x i8] c"Could not open input file\00"
@global_var_2082 = constant [3 x i8] c"wb\00"
@global_var_2085 = constant [27 x i8] c"Could not open output file\00"
@global_var_20a0 = constant [36 x i8] c"Could not allocate memory for image\00"
@global_var_20c4 = constant [5 x i8] c"flip\00"
@global_var_20c9 = constant [11 x i8] c"brightness\00"
@global_var_20d4 = constant [9 x i8] c"contrast\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_20e0 = local_unnamed_addr constant i32 1124073472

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

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define double @function_1120(i8* %nptr) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call double @atof(i8* %nptr), !insn.addr !9
  ret double %0, !insn.addr !9
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1160(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define void @function_1190(i8* %s) local_unnamed_addr {
dec_label_pc_1190:
  call void @perror(i8* %s), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_11a0(i8* %nptr) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !17
  ret i32 %0, !insn.addr !17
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
  ret i64 16400, !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !23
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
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
  %xmm0.113.reg2mem = alloca i128, !insn.addr !34
  %storemerge714.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem64 = alloca i64, !insn.addr !34
  %.reg2mem62 = alloca i64, !insn.addr !34
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !34
  %.reg2mem60 = alloca i64, !insn.addr !34
  %.reg2mem58 = alloca i64, !insn.addr !34
  %xmm0.011.reg2mem = alloca i128, !insn.addr !34
  %storemerge812.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem56 = alloca i64, !insn.addr !34
  %storemerge517.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem54 = alloca i64, !insn.addr !34
  %.reg2mem52 = alloca i64, !insn.addr !34
  %.reg2mem50 = alloca i64, !insn.addr !34
  %.reg2mem48 = alloca i64, !insn.addr !34
  %storemerge616.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem46 = alloca i64, !insn.addr !34
  %storemerge20.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem44 = alloca i64, !insn.addr !34
  %.reg2mem42 = alloca i64, !insn.addr !34
  %.reg2mem40 = alloca i64, !insn.addr !34
  %.reg2mem38 = alloca i64, !insn.addr !34
  %storemerge419.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem36 = alloca i64, !insn.addr !34
  %.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-78 = alloca i64, align 8
  %stack_var_-80 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !35
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %2 = icmp eq i32 %0, 4, !insn.addr !37
  br i1 %2, label %dec_label_pc_1323, label %dec_label_pc_12d1, !insn.addr !38

dec_label_pc_12d1:                                ; preds = %dec_label_pc_12a9
  %3 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !39
  %4 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_2008, i64 0, i64 0), i8** %argv), !insn.addr !40
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !41
  %6 = call i32 @fwrite(i64* bitcast ([53 x i8]* @global_var_2030 to i64*), i32 1, i32 52, %_IO_FILE* %5), !insn.addr !42
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_1988, !insn.addr !43

dec_label_pc_1323:                                ; preds = %dec_label_pc_12a9
  %7 = ptrtoint i8** %argv to i64, !insn.addr !44
  %8 = add i64 %7, 8, !insn.addr !45
  %9 = inttoptr i64 %8 to i64*, !insn.addr !46
  %10 = load i64, i64* %9, align 8, !insn.addr !46
  %11 = inttoptr i64 %10 to i8*, !insn.addr !47
  %12 = call %_IO_FILE* @fopen(i8* %11, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2065, i64 0, i64 0)), !insn.addr !47
  %13 = icmp eq %_IO_FILE* %12, null, !insn.addr !48
  %14 = icmp eq i1 %13, false, !insn.addr !49
  br i1 %14, label %dec_label_pc_1364, label %dec_label_pc_134b, !insn.addr !49

dec_label_pc_134b:                                ; preds = %dec_label_pc_1323
  call void @perror(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !50
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1988, !insn.addr !51

dec_label_pc_1364:                                ; preds = %dec_label_pc_1323
  %15 = add i64 %7, 16, !insn.addr !52
  %16 = inttoptr i64 %15 to i64*, !insn.addr !53
  %17 = load i64, i64* %16, align 8, !insn.addr !53
  %18 = inttoptr i64 %17 to i8*, !insn.addr !54
  %19 = call %_IO_FILE* @fopen(i8* %18, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2082, i64 0, i64 0)), !insn.addr !54
  %20 = icmp eq %_IO_FILE* %19, null, !insn.addr !55
  %21 = icmp eq i1 %20, false, !insn.addr !56
  br i1 %21, label %dec_label_pc_13a5, label %dec_label_pc_138c, !insn.addr !56

dec_label_pc_138c:                                ; preds = %dec_label_pc_1364
  call void @perror(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2085, i64 0, i64 0)), !insn.addr !57
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_1988, !insn.addr !58

dec_label_pc_13a5:                                ; preds = %dec_label_pc_1364
  %22 = call i32 @fread(i64* nonnull %stack_var_-80, i32 2, i32 1, %_IO_FILE* %12), !insn.addr !59
  %23 = call i32 @fread(i64* nonnull %stack_var_-78, i32 2, i32 1, %_IO_FILE* %12), !insn.addr !60
  %24 = load i64, i64* %stack_var_-80, align 8, !insn.addr !61
  %25 = load i64, i64* %stack_var_-78, align 8, !insn.addr !62
  %26 = urem i64 %25, 65536, !insn.addr !63
  %27 = urem i64 %24, 65536, !insn.addr !63
  %28 = mul nuw nsw i64 %26, %27, !insn.addr !63
  %29 = trunc i64 %28 to i32
  %30 = mul i32 %29, 3, !insn.addr !64
  %31 = call i64* @malloc(i32 %30), !insn.addr !64
  %32 = icmp eq i64* %31, null, !insn.addr !65
  %33 = icmp eq i1 %32, false, !insn.addr !66
  br i1 %33, label %dec_label_pc_1428, label %dec_label_pc_140f, !insn.addr !66

dec_label_pc_140f:                                ; preds = %dec_label_pc_13a5
  call void @perror(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_20a0, i64 0, i64 0)), !insn.addr !67
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_1988, !insn.addr !68

dec_label_pc_1428:                                ; preds = %dec_label_pc_13a5
  %34 = ptrtoint i64* %31 to i64, !insn.addr !64
  %35 = load i64, i64* %stack_var_-80, align 8, !insn.addr !69
  %36 = load i64, i64* %stack_var_-78, align 8, !insn.addr !70
  %37 = urem i64 %36, 65536, !insn.addr !71
  %38 = urem i64 %35, 65536, !insn.addr !71
  %39 = mul nuw nsw i64 %37, %38, !insn.addr !71
  %40 = trunc i64 %39 to i32, !insn.addr !71
  %41 = call i32 @fread(i64* %31, i32 3, i32 %40, %_IO_FILE* %12), !insn.addr !72
  %42 = add i64 %7, 24, !insn.addr !73
  %43 = inttoptr i64 %42 to i64*, !insn.addr !74
  %44 = load i64, i64* %43, align 8, !insn.addr !74
  %45 = inttoptr i64 %44 to i8*, !insn.addr !75
  %46 = call i32 @strcmp(i8* %45, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_20c4, i64 0, i64 0)), !insn.addr !75
  %47 = icmp eq i32 %46, 0, !insn.addr !76
  %48 = icmp eq i1 %47, false, !insn.addr !77
  br i1 %48, label %dec_label_pc_158f, label %dec_label_pc_1577.preheader, !insn.addr !77

dec_label_pc_1577.preheader:                      ; preds = %dec_label_pc_1428
  %49 = load i64, i64* %stack_var_-78, align 8, !insn.addr !78
  %50 = and i64 %49, 65534, !insn.addr !79
  %51 = icmp eq i64 %50, 0, !insn.addr !80
  br i1 %51, label %dec_label_pc_18fc, label %dec_label_pc_1563.preheader.lr.ph, !insn.addr !80

dec_label_pc_1563.preheader.lr.ph:                ; preds = %dec_label_pc_1577.preheader
  %.pre = load i64, i64* %stack_var_-80, align 8
  store i64 %49, i64* %.reg2mem42
  store i64 %.pre, i64* %.reg2mem44
  store i32 0, i32* %storemerge20.reg2mem
  br label %dec_label_pc_1563.preheader

dec_label_pc_148e:                                ; preds = %dec_label_pc_148e, %dec_label_pc_148e.lr.ph
  %storemerge419.reload = load i32, i32* %storemerge419.reg2mem
  %.reload37 = load i64, i64* %.reg2mem36
  %.reload = load i64, i64* %.reg2mem, !insn.addr !81
  %52 = trunc i64 %.reload37 to i32
  %53 = urem i32 %52, 65536
  %54 = mul i32 %53, %storemerge20.reload, !insn.addr !82
  %55 = add i32 %54, %storemerge419.reload, !insn.addr !83
  %56 = sext i32 %55 to i64, !insn.addr !84
  %57 = mul nsw i64 %56, 3, !insn.addr !85
  %58 = add i64 %57, %34, !insn.addr !86
  %59 = inttoptr i64 %58 to i16*, !insn.addr !87
  %60 = load i16, i16* %59, align 2, !insn.addr !87
  %61 = add i64 %58, 2, !insn.addr !88
  %62 = inttoptr i64 %61 to i8*, !insn.addr !88
  %63 = load i8, i8* %62, align 1, !insn.addr !88
  %64 = trunc i64 %.reload to i32, !insn.addr !81
  %65 = urem i32 %64, 65536, !insn.addr !89
  %66 = add i32 %65, %105, !insn.addr !90
  %67 = mul i32 %66, %53, !insn.addr !91
  %68 = add i32 %67, %storemerge419.reload, !insn.addr !92
  %69 = sext i32 %68 to i64, !insn.addr !93
  %70 = mul nsw i64 %69, 3, !insn.addr !94
  %71 = add i64 %70, %34, !insn.addr !95
  %72 = inttoptr i64 %71 to i16*, !insn.addr !96
  %73 = load i16, i16* %72, align 2, !insn.addr !96
  store i16 %73, i16* %59, align 2, !insn.addr !97
  %74 = add i64 %71, 2, !insn.addr !98
  %75 = inttoptr i64 %74 to i8*, !insn.addr !98
  %76 = load i8, i8* %75, align 1, !insn.addr !98
  store i8 %76, i8* %62, align 1, !insn.addr !99
  %77 = load i64, i64* %stack_var_-78, align 8, !insn.addr !100
  %78 = trunc i64 %77 to i32, !insn.addr !100
  %79 = urem i32 %78, 65536, !insn.addr !101
  %80 = add i32 %79, %105, !insn.addr !102
  %81 = load i64, i64* %stack_var_-80, align 8, !insn.addr !103
  %82 = trunc i64 %81 to i32
  %83 = urem i32 %82, 65536
  %84 = mul i32 %80, %83, !insn.addr !104
  %85 = add i32 %84, %storemerge419.reload, !insn.addr !105
  %86 = sext i32 %85 to i64, !insn.addr !106
  %87 = mul nsw i64 %86, 3, !insn.addr !107
  %88 = add i64 %87, %34, !insn.addr !108
  %89 = inttoptr i64 %88 to i16*, !insn.addr !109
  store i16 %60, i16* %89, align 2, !insn.addr !109
  %90 = add i64 %88, 2, !insn.addr !110
  %91 = inttoptr i64 %90 to i8*, !insn.addr !110
  store i8 %63, i8* %91, align 1, !insn.addr !110
  %92 = add i32 %storemerge419.reload, 1, !insn.addr !111
  %93 = load i64, i64* %stack_var_-80, align 8, !insn.addr !112
  %94 = urem i64 %93, 65536, !insn.addr !113
  %95 = sext i32 %92 to i64, !insn.addr !114
  %96 = icmp sgt i64 %94, %95, !insn.addr !114
  %.pre22 = load i64, i64* %stack_var_-78, align 8
  store i64 %.pre22, i64* %.reg2mem, !insn.addr !114
  store i64 %93, i64* %.reg2mem36, !insn.addr !114
  store i32 %92, i32* %storemerge419.reg2mem, !insn.addr !114
  store i64 %.pre22, i64* %.reg2mem38, !insn.addr !114
  store i64 %93, i64* %.reg2mem40, !insn.addr !114
  br i1 %96, label %dec_label_pc_148e, label %dec_label_pc_1573, !insn.addr !114

dec_label_pc_1573:                                ; preds = %dec_label_pc_148e, %dec_label_pc_1563.preheader
  %.reload41 = load i64, i64* %.reg2mem40
  %.reload39 = load i64, i64* %.reg2mem38, !insn.addr !78
  %97 = add i32 %storemerge20.reload, 1, !insn.addr !115
  %98 = udiv i64 %.reload39, 2, !insn.addr !116
  %99 = urem i64 %98, 32768, !insn.addr !79
  %100 = sext i32 %97 to i64, !insn.addr !80
  %101 = icmp sgt i64 %99, %100, !insn.addr !80
  store i64 %.reload39, i64* %.reg2mem42, !insn.addr !80
  store i64 %.reload41, i64* %.reg2mem44, !insn.addr !80
  store i32 %97, i32* %storemerge20.reg2mem, !insn.addr !80
  br i1 %101, label %dec_label_pc_1563.preheader, label %dec_label_pc_18fc, !insn.addr !80

dec_label_pc_1563.preheader:                      ; preds = %dec_label_pc_1563.preheader.lr.ph, %dec_label_pc_1573
  %storemerge20.reload = load i32, i32* %storemerge20.reg2mem
  %.reload45 = load i64, i64* %.reg2mem44, !insn.addr !112
  %.reload43 = load i64, i64* %.reg2mem42
  %102 = urem i64 %.reload45, 65536, !insn.addr !113
  %103 = icmp eq i64 %102, 0, !insn.addr !114
  store i64 %.reload43, i64* %.reg2mem38, !insn.addr !114
  store i64 %.reload45, i64* %.reg2mem40, !insn.addr !114
  br i1 %103, label %dec_label_pc_1573, label %dec_label_pc_148e.lr.ph, !insn.addr !114

dec_label_pc_148e.lr.ph:                          ; preds = %dec_label_pc_1563.preheader
  %104 = sub i32 0, %storemerge20.reload
  %105 = sub i32 %104, 1
  store i64 %.reload43, i64* %.reg2mem
  store i64 %.reload45, i64* %.reg2mem36
  store i32 0, i32* %storemerge419.reg2mem
  br label %dec_label_pc_148e

dec_label_pc_158f:                                ; preds = %dec_label_pc_1428
  %106 = load i64, i64* %43, align 8, !insn.addr !117
  %107 = inttoptr i64 %106 to i8*, !insn.addr !118
  %108 = call i32 @strcmp(i8* %107, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_20c9, i64 0, i64 0)), !insn.addr !118
  %109 = icmp eq i32 %108, 0, !insn.addr !119
  %110 = icmp eq i1 %109, false, !insn.addr !120
  br i1 %110, label %dec_label_pc_1718, label %dec_label_pc_15b4, !insn.addr !120

dec_label_pc_15b4:                                ; preds = %dec_label_pc_158f
  %111 = add i64 %7, 32, !insn.addr !121
  %112 = inttoptr i64 %111 to i64*, !insn.addr !122
  %113 = load i64, i64* %112, align 8, !insn.addr !122
  %114 = inttoptr i64 %113 to i8*, !insn.addr !123
  %115 = call i32 @atoi(i8* %114), !insn.addr !123
  %116 = load i64, i64* %stack_var_-78, align 8, !insn.addr !124
  %117 = urem i64 %116, 65536, !insn.addr !125
  %118 = icmp eq i64 %117, 0, !insn.addr !126
  br i1 %118, label %dec_label_pc_18fc, label %dec_label_pc_16ef.preheader.lr.ph, !insn.addr !126

dec_label_pc_16ef.preheader.lr.ph:                ; preds = %dec_label_pc_15b4
  %119 = trunc i32 %115 to i8
  %120 = add i64 %34, 1
  %121 = add i64 %34, 2
  %.pre24 = load i64, i64* %stack_var_-80, align 8
  store i64 %116, i64* %.reg2mem52
  store i64 %.pre24, i64* %.reg2mem54
  store i32 0, i32* %storemerge517.reg2mem
  br label %dec_label_pc_16ef.preheader

dec_label_pc_15e2:                                ; preds = %dec_label_pc_16ef.preheader, %dec_label_pc_15e2
  %storemerge616.reload = load i32, i32* %storemerge616.reg2mem
  %.reload47 = load i64, i64* %.reg2mem46
  %122 = trunc i64 %.reload47 to i32
  %123 = urem i32 %122, 65536
  %124 = mul i32 %123, %storemerge517.reload, !insn.addr !127
  %125 = add i32 %124, %storemerge616.reload, !insn.addr !128
  %126 = sext i32 %125 to i64, !insn.addr !129
  %127 = mul nsw i64 %126, 3, !insn.addr !130
  %128 = add i64 %127, %34, !insn.addr !131
  %129 = inttoptr i64 %128 to i8*, !insn.addr !132
  %130 = load i8, i8* %129, align 1, !insn.addr !132
  %131 = add i8 %130, %119, !insn.addr !133
  store i8 %131, i8* %129, align 1, !insn.addr !133
  %132 = load i64, i64* %stack_var_-80, align 8, !insn.addr !134
  %133 = trunc i64 %132 to i32
  %134 = urem i32 %133, 65536
  %135 = mul i32 %134, %storemerge517.reload, !insn.addr !135
  %136 = add i32 %135, %storemerge616.reload, !insn.addr !136
  %137 = sext i32 %136 to i64, !insn.addr !137
  %138 = mul nsw i64 %137, 3, !insn.addr !138
  %139 = add i64 %120, %138, !insn.addr !139
  %140 = inttoptr i64 %139 to i8*, !insn.addr !139
  %141 = load i8, i8* %140, align 1, !insn.addr !139
  %142 = add i8 %141, %119, !insn.addr !140
  store i8 %142, i8* %140, align 1, !insn.addr !140
  %143 = load i64, i64* %stack_var_-80, align 8, !insn.addr !141
  %144 = trunc i64 %143 to i32
  %145 = urem i32 %144, 65536
  %146 = mul i32 %145, %storemerge517.reload, !insn.addr !142
  %147 = add i32 %146, %storemerge616.reload, !insn.addr !143
  %148 = sext i32 %147 to i64, !insn.addr !144
  %149 = mul nsw i64 %148, 3, !insn.addr !145
  %150 = add i64 %121, %149, !insn.addr !146
  %151 = inttoptr i64 %150 to i8*, !insn.addr !146
  %152 = load i8, i8* %151, align 1, !insn.addr !146
  %153 = add i8 %152, %119, !insn.addr !147
  store i8 %153, i8* %151, align 1, !insn.addr !147
  %154 = add i32 %storemerge616.reload, 1, !insn.addr !148
  %155 = load i64, i64* %stack_var_-80, align 8, !insn.addr !149
  %156 = urem i64 %155, 65536, !insn.addr !150
  %157 = sext i32 %154 to i64, !insn.addr !151
  %158 = icmp sgt i64 %156, %157, !insn.addr !151
  store i64 %155, i64* %.reg2mem46, !insn.addr !151
  store i32 %154, i32* %storemerge616.reg2mem, !insn.addr !151
  br i1 %158, label %dec_label_pc_15e2, label %dec_label_pc_16ef.dec_label_pc_16ff_crit_edge, !insn.addr !151

dec_label_pc_16ef.dec_label_pc_16ff_crit_edge:    ; preds = %dec_label_pc_15e2
  %.pre25 = load i64, i64* %stack_var_-78, align 8
  store i64 %.pre25, i64* %.reg2mem48
  store i64 %155, i64* %.reg2mem50
  br label %dec_label_pc_16ff

dec_label_pc_16ff:                                ; preds = %dec_label_pc_16ef.preheader, %dec_label_pc_16ef.dec_label_pc_16ff_crit_edge
  %.reload51 = load i64, i64* %.reg2mem50
  %.reload49 = load i64, i64* %.reg2mem48, !insn.addr !124
  %159 = add i32 %storemerge517.reload, 1, !insn.addr !152
  %160 = urem i64 %.reload49, 65536, !insn.addr !125
  %161 = sext i32 %159 to i64, !insn.addr !126
  %162 = icmp sgt i64 %160, %161, !insn.addr !126
  store i64 %.reload49, i64* %.reg2mem52, !insn.addr !126
  store i64 %.reload51, i64* %.reg2mem54, !insn.addr !126
  store i32 %159, i32* %storemerge517.reg2mem, !insn.addr !126
  br i1 %162, label %dec_label_pc_16ef.preheader, label %dec_label_pc_18fc, !insn.addr !126

dec_label_pc_16ef.preheader:                      ; preds = %dec_label_pc_16ef.preheader.lr.ph, %dec_label_pc_16ff
  %storemerge517.reload = load i32, i32* %storemerge517.reg2mem
  %.reload55 = load i64, i64* %.reg2mem54, !insn.addr !149
  %.reload53 = load i64, i64* %.reg2mem52
  %163 = urem i64 %.reload55, 65536, !insn.addr !150
  %164 = icmp eq i64 %163, 0, !insn.addr !151
  store i64 %.reload55, i64* %.reg2mem46, !insn.addr !151
  store i32 0, i32* %storemerge616.reg2mem, !insn.addr !151
  store i64 %.reload53, i64* %.reg2mem48, !insn.addr !151
  store i64 %.reload55, i64* %.reg2mem50, !insn.addr !151
  br i1 %164, label %dec_label_pc_16ff, label %dec_label_pc_15e2, !insn.addr !151

dec_label_pc_1718:                                ; preds = %dec_label_pc_158f
  %165 = load i64, i64* %43, align 8, !insn.addr !153
  %166 = inttoptr i64 %165 to i8*, !insn.addr !154
  %167 = call i32 @strcmp(i8* %166, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_20d4, i64 0, i64 0)), !insn.addr !154
  %168 = icmp eq i32 %167, 0, !insn.addr !155
  %169 = icmp eq i1 %168, false, !insn.addr !156
  br i1 %169, label %dec_label_pc_18fc, label %dec_label_pc_173d, !insn.addr !156

dec_label_pc_173d:                                ; preds = %dec_label_pc_1718
  %170 = add i64 %7, 32, !insn.addr !157
  %171 = inttoptr i64 %170 to i64*, !insn.addr !158
  %172 = load i64, i64* %171, align 8, !insn.addr !158
  %173 = inttoptr i64 %172 to i8*, !insn.addr !159
  %174 = call double @atof(i8* %173), !insn.addr !159
  %175 = fptrunc double %174 to float, !insn.addr !159
  %176 = bitcast float %175 to i32, !insn.addr !159
  %177 = sext i32 %176 to i128, !insn.addr !159
  %178 = call i128 @__asm_cvtsd2ss(i128 %177), !insn.addr !160
  %179 = call i64 @__asm_movss(i128 %178), !insn.addr !161
  %180 = load i64, i64* %stack_var_-78, align 8, !insn.addr !162
  %181 = urem i64 %180, 65536, !insn.addr !163
  %182 = icmp eq i64 %181, 0, !insn.addr !164
  br i1 %182, label %dec_label_pc_18fc, label %dec_label_pc_18d8.preheader.lr.ph, !insn.addr !164

dec_label_pc_18d8.preheader.lr.ph:                ; preds = %dec_label_pc_173d
  %183 = trunc i64 %179 to i32, !insn.addr !161
  %184 = add i64 %34, 1
  %185 = add i64 %34, 2
  %.pre26 = load i64, i64* %stack_var_-80, align 8
  store i64 %180, i64* %.reg2mem62
  store i64 %.pre26, i64* %.reg2mem64
  store i32 0, i32* %storemerge714.reg2mem
  store i128 %178, i128* %xmm0.113.reg2mem
  br label %dec_label_pc_18d8.preheader

dec_label_pc_1771:                                ; preds = %dec_label_pc_18d8.preheader, %dec_label_pc_1771
  %xmm0.011.reload = load i128, i128* %xmm0.011.reg2mem
  %storemerge812.reload = load i32, i32* %storemerge812.reg2mem
  %.reload57 = load i64, i64* %.reg2mem56
  %186 = trunc i64 %.reload57 to i32
  %187 = urem i32 %186, 65536
  %188 = mul i32 %187, %storemerge714.reload, !insn.addr !165
  %189 = add i32 %188, %storemerge812.reload, !insn.addr !166
  %190 = sext i32 %189 to i64, !insn.addr !167
  %191 = mul nsw i64 %190, 3, !insn.addr !168
  %192 = add i64 %191, %34, !insn.addr !169
  %193 = inttoptr i64 %192 to i8*, !insn.addr !170
  %194 = load i8, i8* %193, align 1, !insn.addr !170
  %195 = zext i8 %194 to i32, !insn.addr !171
  %196 = add nsw i32 %195, -128, !insn.addr !171
  %197 = call i128 @__asm_pxor(i128 %xmm0.011.reload, i128 %xmm0.011.reload), !insn.addr !172
  %198 = call i128 @__asm_cvtsi2ss(i32 %196), !insn.addr !173
  %199 = call i128 @__asm_movaps(i128 %198), !insn.addr !174
  %200 = call i128 @__asm_mulss(i128 %199, i32 %183), !insn.addr !175
  %201 = load i32, i32* inttoptr (i64 8416 to i32*), align 32, !insn.addr !176
  %202 = call i128 @__asm_movss.1(i32 %201), !insn.addr !176
  %203 = call i128 @__asm_addss(i128 %202, i128 %200), !insn.addr !177
  %204 = load i64, i64* %stack_var_-80, align 8, !insn.addr !178
  %205 = trunc i64 %204 to i32
  %206 = urem i32 %205, 65536
  %207 = mul i32 %206, %storemerge714.reload, !insn.addr !179
  %208 = add i32 %207, %storemerge812.reload, !insn.addr !180
  %209 = sext i32 %208 to i64, !insn.addr !181
  %210 = mul nsw i64 %209, 3, !insn.addr !182
  %211 = add i64 %210, %34, !insn.addr !183
  %212 = call i32 @__asm_cvttss2si(i128 %203), !insn.addr !184
  %213 = trunc i32 %212 to i8, !insn.addr !185
  %214 = inttoptr i64 %211 to i8*, !insn.addr !185
  store i8 %213, i8* %214, align 1, !insn.addr !185
  %215 = load i64, i64* %stack_var_-80, align 8, !insn.addr !186
  %216 = trunc i64 %215 to i32
  %217 = urem i32 %216, 65536
  %218 = mul i32 %217, %storemerge714.reload, !insn.addr !187
  %219 = add i32 %218, %storemerge812.reload, !insn.addr !188
  %220 = sext i32 %219 to i64, !insn.addr !189
  %221 = mul nsw i64 %220, 3, !insn.addr !190
  %222 = add i64 %221, %184, !insn.addr !191
  %223 = inttoptr i64 %222 to i8*, !insn.addr !191
  %224 = load i8, i8* %223, align 1, !insn.addr !191
  %225 = zext i8 %224 to i32, !insn.addr !192
  %226 = add nsw i32 %225, -128, !insn.addr !192
  %227 = call i128 @__asm_pxor(i128 %203, i128 %203), !insn.addr !193
  %228 = call i128 @__asm_cvtsi2ss(i32 %226), !insn.addr !194
  %229 = call i128 @__asm_movaps(i128 %228), !insn.addr !195
  %230 = call i128 @__asm_mulss(i128 %229, i32 %183), !insn.addr !196
  %231 = call i128 @__asm_movss.1(i32 1124073472), !insn.addr !197
  %232 = call i128 @__asm_addss(i128 %231, i128 %230), !insn.addr !198
  %233 = load i64, i64* %stack_var_-80, align 8, !insn.addr !199
  %234 = trunc i64 %233 to i32
  %235 = urem i32 %234, 65536
  %236 = mul i32 %235, %storemerge714.reload, !insn.addr !200
  %237 = add i32 %236, %storemerge812.reload, !insn.addr !201
  %238 = sext i32 %237 to i64, !insn.addr !202
  %239 = mul nsw i64 %238, 3, !insn.addr !203
  %240 = call i32 @__asm_cvttss2si(i128 %232), !insn.addr !204
  %241 = trunc i32 %240 to i8, !insn.addr !205
  %242 = add i64 %239, %184, !insn.addr !205
  %243 = inttoptr i64 %242 to i8*, !insn.addr !205
  store i8 %241, i8* %243, align 1, !insn.addr !205
  %244 = load i64, i64* %stack_var_-80, align 8, !insn.addr !206
  %245 = trunc i64 %244 to i32
  %246 = urem i32 %245, 65536
  %247 = mul i32 %246, %storemerge714.reload, !insn.addr !207
  %248 = add i32 %247, %storemerge812.reload, !insn.addr !208
  %249 = sext i32 %248 to i64, !insn.addr !209
  %250 = mul nsw i64 %249, 3, !insn.addr !210
  %251 = add i64 %250, %185, !insn.addr !211
  %252 = inttoptr i64 %251 to i8*, !insn.addr !211
  %253 = load i8, i8* %252, align 1, !insn.addr !211
  %254 = zext i8 %253 to i32, !insn.addr !212
  %255 = add nsw i32 %254, -128, !insn.addr !212
  %256 = call i128 @__asm_pxor(i128 %232, i128 %232), !insn.addr !213
  %257 = call i128 @__asm_cvtsi2ss(i32 %255), !insn.addr !214
  %258 = call i128 @__asm_movaps(i128 %257), !insn.addr !215
  %259 = call i128 @__asm_mulss(i128 %258, i32 %183), !insn.addr !216
  %260 = call i128 @__asm_movss.1(i32 1124073472), !insn.addr !217
  %261 = call i128 @__asm_addss(i128 %260, i128 %259), !insn.addr !218
  %262 = load i64, i64* %stack_var_-80, align 8, !insn.addr !219
  %263 = trunc i64 %262 to i32
  %264 = urem i32 %263, 65536
  %265 = mul i32 %264, %storemerge714.reload, !insn.addr !220
  %266 = add i32 %265, %storemerge812.reload, !insn.addr !221
  %267 = sext i32 %266 to i64, !insn.addr !222
  %268 = mul nsw i64 %267, 3, !insn.addr !223
  %269 = call i32 @__asm_cvttss2si(i128 %261), !insn.addr !224
  %270 = trunc i32 %269 to i8, !insn.addr !225
  %271 = add i64 %268, %185, !insn.addr !225
  %272 = inttoptr i64 %271 to i8*, !insn.addr !225
  store i8 %270, i8* %272, align 1, !insn.addr !225
  %273 = add i32 %storemerge812.reload, 1, !insn.addr !226
  %274 = load i64, i64* %stack_var_-80, align 8, !insn.addr !227
  %275 = urem i64 %274, 65536, !insn.addr !228
  %276 = sext i32 %273 to i64, !insn.addr !229
  %277 = icmp sgt i64 %275, %276, !insn.addr !229
  store i64 %274, i64* %.reg2mem56, !insn.addr !229
  store i32 %273, i32* %storemerge812.reg2mem, !insn.addr !229
  store i128 %261, i128* %xmm0.011.reg2mem, !insn.addr !229
  br i1 %277, label %dec_label_pc_1771, label %dec_label_pc_18d8.dec_label_pc_18e8_crit_edge, !insn.addr !229

dec_label_pc_18d8.dec_label_pc_18e8_crit_edge:    ; preds = %dec_label_pc_1771
  %.pre27 = load i64, i64* %stack_var_-78, align 8
  store i64 %.pre27, i64* %.reg2mem58
  store i64 %274, i64* %.reg2mem60
  store i128 %261, i128* %xmm0.0.lcssa.reg2mem
  br label %dec_label_pc_18e8

dec_label_pc_18e8:                                ; preds = %dec_label_pc_18d8.preheader, %dec_label_pc_18d8.dec_label_pc_18e8_crit_edge
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %.reload61 = load i64, i64* %.reg2mem60
  %.reload59 = load i64, i64* %.reg2mem58, !insn.addr !162
  %278 = add i32 %storemerge714.reload, 1, !insn.addr !230
  %279 = urem i64 %.reload59, 65536, !insn.addr !163
  %280 = sext i32 %278 to i64, !insn.addr !164
  %281 = icmp sgt i64 %279, %280, !insn.addr !164
  store i64 %.reload59, i64* %.reg2mem62, !insn.addr !164
  store i64 %.reload61, i64* %.reg2mem64, !insn.addr !164
  store i32 %278, i32* %storemerge714.reg2mem, !insn.addr !164
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.113.reg2mem, !insn.addr !164
  br i1 %281, label %dec_label_pc_18d8.preheader, label %dec_label_pc_18fc, !insn.addr !164

dec_label_pc_18d8.preheader:                      ; preds = %dec_label_pc_18d8.preheader.lr.ph, %dec_label_pc_18e8
  %xmm0.113.reload = load i128, i128* %xmm0.113.reg2mem
  %storemerge714.reload = load i32, i32* %storemerge714.reg2mem
  %.reload65 = load i64, i64* %.reg2mem64, !insn.addr !227
  %.reload63 = load i64, i64* %.reg2mem62
  %282 = urem i64 %.reload65, 65536, !insn.addr !228
  %283 = icmp eq i64 %282, 0, !insn.addr !229
  store i64 %.reload65, i64* %.reg2mem56, !insn.addr !229
  store i32 0, i32* %storemerge812.reg2mem, !insn.addr !229
  store i128 %xmm0.113.reload, i128* %xmm0.011.reg2mem, !insn.addr !229
  store i64 %.reload63, i64* %.reg2mem58, !insn.addr !229
  store i64 %.reload65, i64* %.reg2mem60, !insn.addr !229
  store i128 %xmm0.113.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !229
  br i1 %283, label %dec_label_pc_18e8, label %dec_label_pc_1771, !insn.addr !229

dec_label_pc_18fc:                                ; preds = %dec_label_pc_1573, %dec_label_pc_16ff, %dec_label_pc_18e8, %dec_label_pc_1577.preheader, %dec_label_pc_15b4, %dec_label_pc_173d, %dec_label_pc_1718
  %284 = call i32 @fwrite(i64* nonnull %stack_var_-80, i32 2, i32 1, %_IO_FILE* %19), !insn.addr !231
  %285 = call i32 @fwrite(i64* nonnull %stack_var_-78, i32 2, i32 1, %_IO_FILE* %19), !insn.addr !232
  %286 = load i64, i64* %stack_var_-80, align 8, !insn.addr !233
  %287 = load i64, i64* %stack_var_-78, align 8, !insn.addr !234
  %288 = urem i64 %287, 65536, !insn.addr !235
  %289 = urem i64 %286, 65536, !insn.addr !235
  %290 = mul nuw nsw i64 %288, %289, !insn.addr !235
  %291 = trunc i64 %290 to i32, !insn.addr !235
  %292 = call i32 @fwrite(i64* %31, i32 3, i32 %291, %_IO_FILE* %19), !insn.addr !236
  call void @free(i64* %31), !insn.addr !237
  %293 = call i32 @fclose(%_IO_FILE* %12), !insn.addr !238
  %294 = call i32 @fclose(%_IO_FILE* %19), !insn.addr !239
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !240
  br label %dec_label_pc_1988, !insn.addr !240

dec_label_pc_1988:                                ; preds = %dec_label_pc_18fc, %dec_label_pc_140f, %dec_label_pc_138c, %dec_label_pc_134b, %dec_label_pc_12d1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %295 = call i64 @__readfsqword(i64 40), !insn.addr !241
  %296 = icmp eq i64 %1, %295, !insn.addr !241
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !242
  br i1 %296, label %dec_label_pc_199c, label %dec_label_pc_1997, !insn.addr !242

dec_label_pc_1997:                                ; preds = %dec_label_pc_1988
  call void @__stack_chk_fail(), !insn.addr !243
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !243
  br label %dec_label_pc_199c, !insn.addr !243

dec_label_pc_199c:                                ; preds = %dec_label_pc_1997, %dec_label_pc_1988
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !244

; uselistorder directives
  uselistorder i64 %.reload65, { 2, 1, 0 }
  uselistorder i32 %storemerge714.reload, { 1, 2, 3, 4, 5, 6, 0 }
  uselistorder i128 %xmm0.113.reload, { 1, 0 }
  uselistorder i128 %232, { 2, 1, 0 }
  uselistorder i128 %203, { 2, 1, 0 }
  uselistorder i32 %storemerge812.reload, { 0, 6, 5, 4, 3, 2, 1 }
  uselistorder i128 %xmm0.011.reload, { 1, 0 }
  uselistorder i64 %.reload55, { 2, 1, 0 }
  uselistorder i32 %storemerge517.reload, { 1, 2, 3, 0 }
  uselistorder i32 %storemerge616.reload, { 0, 3, 2, 1 }
  uselistorder i64 %.reload45, { 1, 2, 0 }
  uselistorder i32 %storemerge20.reload, { 2, 1, 0 }
  uselistorder i64 %88, { 1, 0 }
  uselistorder i64 %71, { 1, 0 }
  uselistorder i64 %58, { 1, 0 }
  uselistorder i32 %storemerge419.reload, { 0, 3, 2, 1 }
  uselistorder i64 %34, { 0, 1, 6, 7, 2, 8, 9, 3, 4, 5 }
  uselistorder i64* %31, { 0, 1, 2, 4, 3 }
  uselistorder %_IO_FILE* %19, { 0, 1, 3, 2, 4 }
  uselistorder %_IO_FILE* %12, { 0, 1, 3, 2, 4 }
  uselistorder i64* %stack_var_-80, { 5, 3, 6, 7, 8, 9, 10, 11, 0, 12, 13, 14, 1, 15, 16, 2, 17, 18, 4 }
  uselistorder i64* %stack_var_-78, { 8, 6, 0, 5, 1, 4, 2, 9, 3, 10, 11, 7 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem36, { 2, 1, 0 }
  uselistorder i32* %storemerge419.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem38, { 2, 0, 1 }
  uselistorder i64* %.reg2mem40, { 2, 0, 1 }
  uselistorder i64* %.reg2mem46, { 1, 2, 0 }
  uselistorder i32* %storemerge616.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem48, { 2, 0, 1 }
  uselistorder i64* %.reg2mem50, { 2, 0, 1 }
  uselistorder i64* %.reg2mem56, { 1, 2, 0 }
  uselistorder i32* %storemerge812.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm0.011.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem58, { 1, 0, 2 }
  uselistorder i64* %.reg2mem60, { 1, 0, 2 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 5, 4, 3, 2, 1 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i64 2, { 1, 2, 0, 3, 4, 5 }
  uselistorder i32 0, { 1, 0, 7, 3, 2, 8, 5, 6, 4, 9 }
  uselistorder i32 (i8*, i8*)* @strcmp, { 2, 1, 0, 3 }
  uselistorder i32 3, { 1, 2, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder void (i8*)* @perror, { 2, 1, 0, 3 }
  uselistorder i64 1, { 4, 5, 3, 2, 1, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 3, 4, 9, 10, 5, 6, 11, 12, 7, 8, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 2, 1, 28 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_18fc, { 2, 5, 6, 1, 4, 0, 3 }
  uselistorder label %dec_label_pc_18d8.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_16ef.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1563.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1573, { 1, 0 }
  uselistorder label %dec_label_pc_148e, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_19a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !245

; uselistorder directives
  uselistorder i32 1, { 1, 31, 32, 40, 39, 42, 41, 30, 44, 43, 33, 34, 35, 37, 36, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 38, 29 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare double @atof(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_cvtsd2ss(i128) local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movaps(i128) local_unnamed_addr

declare i128 @__asm_mulss(i128, i32) local_unnamed_addr

declare i128 @__asm_movss.1(i32) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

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
!35 = !{i64 4789}
!36 = !{i64 4796}
!37 = !{i64 4811}
!38 = !{i64 4815}
!39 = !{i64 4824}
!40 = !{i64 4849}
!41 = !{i64 4854}
!42 = !{i64 4884}
!43 = !{i64 4894}
!44 = !{i64 4899}
!45 = !{i64 4903}
!46 = !{i64 4907}
!47 = !{i64 4923}
!48 = !{i64 4932}
!49 = !{i64 4937}
!50 = !{i64 4949}
!51 = !{i64 4959}
!52 = !{i64 4968}
!53 = !{i64 4972}
!54 = !{i64 4988}
!55 = !{i64 4997}
!56 = !{i64 5002}
!57 = !{i64 5014}
!58 = !{i64 5024}
!59 = !{i64 5053}
!60 = !{i64 5082}
!61 = !{i64 5087}
!62 = !{i64 5094}
!63 = !{i64 5101}
!64 = !{i64 5119}
!65 = !{i64 5128}
!66 = !{i64 5133}
!67 = !{i64 5145}
!68 = !{i64 5155}
!69 = !{i64 5160}
!70 = !{i64 5167}
!71 = !{i64 5174}
!72 = !{i64 5196}
!73 = !{i64 5205}
!74 = !{i64 5209}
!75 = !{i64 5225}
!76 = !{i64 5230}
!77 = !{i64 5232}
!78 = !{i64 5495}
!79 = !{i64 5502}
!80 = !{i64 5508}
!81 = !{i64 5313}
!82 = !{i64 5269}
!83 = !{i64 5278}
!84 = !{i64 5280}
!85 = !{i64 5289}
!86 = !{i64 5296}
!87 = !{i64 5299}
!88 = !{i64 5306}
!89 = !{i64 5320}
!90 = !{i64 5323}
!91 = !{i64 5333}
!92 = !{i64 5339}
!93 = !{i64 5341}
!94 = !{i64 5350}
!95 = !{i64 5357}
!96 = !{i64 5397}
!97 = !{i64 5400}
!98 = !{i64 5403}
!99 = !{i64 5407}
!100 = !{i64 5410}
!101 = !{i64 5417}
!102 = !{i64 5420}
!103 = !{i64 5423}
!104 = !{i64 5430}
!105 = !{i64 5436}
!106 = !{i64 5438}
!107 = !{i64 5447}
!108 = !{i64 5454}
!109 = !{i64 5461}
!110 = !{i64 5468}
!111 = !{i64 5471}
!112 = !{i64 5475}
!113 = !{i64 5479}
!114 = !{i64 5485}
!115 = !{i64 5491}
!116 = !{i64 5499}
!117 = !{i64 5527}
!118 = !{i64 5543}
!119 = !{i64 5548}
!120 = !{i64 5550}
!121 = !{i64 5560}
!122 = !{i64 5564}
!123 = !{i64 5570}
!124 = !{i64 5891}
!125 = !{i64 5895}
!126 = !{i64 5901}
!127 = !{i64 5609}
!128 = !{i64 5618}
!129 = !{i64 5620}
!130 = !{i64 5629}
!131 = !{i64 5636}
!132 = !{i64 5639}
!133 = !{i64 5687}
!134 = !{i64 5689}
!135 = !{i64 5696}
!136 = !{i64 5705}
!137 = !{i64 5707}
!138 = !{i64 5716}
!139 = !{i64 5726}
!140 = !{i64 5775}
!141 = !{i64 5778}
!142 = !{i64 5785}
!143 = !{i64 5794}
!144 = !{i64 5796}
!145 = !{i64 5805}
!146 = !{i64 5815}
!147 = !{i64 5864}
!148 = !{i64 5867}
!149 = !{i64 5871}
!150 = !{i64 5875}
!151 = !{i64 5881}
!152 = !{i64 5887}
!153 = !{i64 5920}
!154 = !{i64 5936}
!155 = !{i64 5941}
!156 = !{i64 5943}
!157 = !{i64 5953}
!158 = !{i64 5957}
!159 = !{i64 5963}
!160 = !{i64 5968}
!161 = !{i64 5972}
!162 = !{i64 6380}
!163 = !{i64 6384}
!164 = !{i64 6390}
!165 = !{i64 6008}
!166 = !{i64 6017}
!167 = !{i64 6019}
!168 = !{i64 6028}
!169 = !{i64 6035}
!170 = !{i64 6038}
!171 = !{i64 6044}
!172 = !{i64 6047}
!173 = !{i64 6051}
!174 = !{i64 6055}
!175 = !{i64 6058}
!176 = !{i64 6063}
!177 = !{i64 6071}
!178 = !{i64 6075}
!179 = !{i64 6082}
!180 = !{i64 6091}
!181 = !{i64 6093}
!182 = !{i64 6102}
!183 = !{i64 6109}
!184 = !{i64 6112}
!185 = !{i64 6116}
!186 = !{i64 6118}
!187 = !{i64 6125}
!188 = !{i64 6134}
!189 = !{i64 6136}
!190 = !{i64 6145}
!191 = !{i64 6155}
!192 = !{i64 6162}
!193 = !{i64 6165}
!194 = !{i64 6169}
!195 = !{i64 6173}
!196 = !{i64 6176}
!197 = !{i64 6181}
!198 = !{i64 6189}
!199 = !{i64 6193}
!200 = !{i64 6200}
!201 = !{i64 6209}
!202 = !{i64 6211}
!203 = !{i64 6220}
!204 = !{i64 6230}
!205 = !{i64 6234}
!206 = !{i64 6237}
!207 = !{i64 6244}
!208 = !{i64 6253}
!209 = !{i64 6255}
!210 = !{i64 6264}
!211 = !{i64 6274}
!212 = !{i64 6281}
!213 = !{i64 6284}
!214 = !{i64 6288}
!215 = !{i64 6292}
!216 = !{i64 6295}
!217 = !{i64 6300}
!218 = !{i64 6308}
!219 = !{i64 6312}
!220 = !{i64 6319}
!221 = !{i64 6328}
!222 = !{i64 6330}
!223 = !{i64 6339}
!224 = !{i64 6349}
!225 = !{i64 6353}
!226 = !{i64 6356}
!227 = !{i64 6360}
!228 = !{i64 6364}
!229 = !{i64 6370}
!230 = !{i64 6376}
!231 = !{i64 6420}
!232 = !{i64 6449}
!233 = !{i64 6454}
!234 = !{i64 6461}
!235 = !{i64 6468}
!236 = !{i64 6490}
!237 = !{i64 6502}
!238 = !{i64 6514}
!239 = !{i64 6526}
!240 = !{i64 6531}
!241 = !{i64 6540}
!242 = !{i64 6549}
!243 = !{i64 6551}
!244 = !{i64 6557}
!245 = !{i64 6572}
