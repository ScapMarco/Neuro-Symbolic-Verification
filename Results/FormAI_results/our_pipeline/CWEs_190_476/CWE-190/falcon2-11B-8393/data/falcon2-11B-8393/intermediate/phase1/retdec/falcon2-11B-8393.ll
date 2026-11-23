source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [31 x i8] c"Enter the number of vertices: \00"
@global_var_2027 = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [57 x i8] c"Enter the edges between vertices (separated by spaces): \00"
@global_var_206b = constant [6 x i8] c"%d %d\00"
@global_var_2071 = constant [18 x i8] c"Adjacency Matrix:\00"
@global_var_2083 = constant [3 x i8] c"1 \00"
@global_var_2086 = constant [3 x i8] c"0 \00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c" \00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2069 = constant [2 x i8] c" \00"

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

define void @function_10e0(i64* %d) local_unnamed_addr {
dec_label_pc_10e0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10f0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10f0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1100(i32 %c) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i8* @function_1140(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i64* @function_1150(i32 %nmemb, i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @calloc(i32 %nmemb, i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i64* @function_1160(i32 %size) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1170(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i8* @function_1180(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !16
  ret i8* %0, !insn.addr !16
}

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 4745, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 ptrtoint (%_IO_FILE** @global_var_4010 to i64), !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4018, align 1, !insn.addr !22
  %3 = icmp eq i8 %2, 0, !insn.addr !22
  %4 = icmp eq i1 %3, false, !insn.addr !23
  br i1 %4, label %dec_label_pc_1278, label %dec_label_pc_124d, !insn.addr !23

dec_label_pc_124d:                                ; preds = %dec_label_pc_1240
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !24
  %6 = icmp eq i64 %5, 0, !insn.addr !24
  br i1 %6, label %dec_label_pc_1267, label %dec_label_pc_125b, !insn.addr !25

dec_label_pc_125b:                                ; preds = %dec_label_pc_124d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !26
  %8 = inttoptr i64 %7 to i64*, !insn.addr !27
  call void @__cxa_finalize(i64* %8), !insn.addr !27
  br label %dec_label_pc_1267, !insn.addr !27

dec_label_pc_1267:                                ; preds = %dec_label_pc_125b, %dec_label_pc_124d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !28
  store i8 1, i8* @global_var_4018, align 1, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %storemerge6.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem21 = alloca i32, !insn.addr !33
  %storemerge25.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem19 = alloca i32, !insn.addr !33
  %stack_var_-48.08.reg2mem = alloca i8*, !insn.addr !33
  %storemerge311.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem17 = alloca i32, !insn.addr !33
  %.reg2mem15 = alloca i32, !insn.addr !33
  %.pre-phi.reg2mem = alloca i64, !insn.addr !33
  %storemerge49.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem = alloca i32, !insn.addr !33
  %stack_var_-68 = alloca i32, align 4
  %stack_var_-72 = alloca i32, align 4
  %stack_var_-76 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  store i32 0, i32* %stack_var_-76, align 4, !insn.addr !35
  %1 = call i64* @malloc(i32 0), !insn.addr !36
  %2 = ptrtoint i64* %1 to i64, !insn.addr !36
  %3 = call i64* @calloc(i32 0, i32 4), !insn.addr !37
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !38
  %5 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i32* nonnull %stack_var_-76), !insn.addr !39
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([57 x i8], [57 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !40
  %7 = load i32, i32* %stack_var_-76, align 4
  %8 = mul i32 %7, 2, !insn.addr !41
  %9 = mul i32 %8, %7, !insn.addr !42
  %10 = or i32 %9, 1, !insn.addr !43
  %11 = call i64* @malloc(i32 %10), !insn.addr !44
  %12 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !45
  %13 = load i32, i32* %stack_var_-76, align 4
  %14 = mul i32 %13, 2, !insn.addr !46
  %15 = mul i32 %14, %13, !insn.addr !47
  %16 = or i32 %15, 1
  %17 = bitcast i64* %11 to i8*, !insn.addr !48
  %18 = call i8* @fgets(i8* %17, i32 %16, %_IO_FILE* %12), !insn.addr !48
  %19 = call i8* @strtok(i8* %17, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2069, i64 0, i64 0)), !insn.addr !49
  %20 = load i32, i32* %stack_var_-76, align 4, !insn.addr !50
  %21 = icmp eq i32 %20, 0, !insn.addr !51
  store i32 %20, i32* %.reg2mem17, !insn.addr !51
  store i32 0, i32* %storemerge311.reg2mem, !insn.addr !51
  br i1 %21, label %dec_label_pc_14cd.preheader, label %dec_label_pc_1415.preheader, !insn.addr !51

dec_label_pc_1398:                                ; preds = %dec_label_pc_1415.preheader, %dec_label_pc_1411
  %storemerge49.reload = load i32, i32* %storemerge49.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %22 = icmp eq i32 %storemerge311.reload, %storemerge49.reload, !insn.addr !52
  %23 = icmp eq i1 %22, false, !insn.addr !53
  %24 = mul i32 %.reload, %storemerge311.reload
  %25 = add i32 %24, %storemerge49.reload
  %26 = sext i32 %25 to i64
  %27 = mul i64 %26, 4
  %28 = add i64 %27, %2
  %29 = inttoptr i64 %28 to i32*
  store i32 0, i32* %29, align 4
  br i1 %23, label %dec_label_pc_13c7, label %dec_label_pc_1411, !insn.addr !53

dec_label_pc_13c7:                                ; preds = %dec_label_pc_1398
  %30 = load i32, i32* %stack_var_-76, align 4, !insn.addr !54
  %31 = mul i32 %30, %storemerge49.reload, !insn.addr !55
  %32 = add i32 %31, %storemerge311.reload, !insn.addr !56
  %33 = sext i32 %32 to i64, !insn.addr !57
  %34 = mul i64 %33, 4, !insn.addr !58
  %35 = add i64 %34, %2, !insn.addr !59
  %36 = inttoptr i64 %35 to i32*, !insn.addr !60
  store i32 0, i32* %36, align 4, !insn.addr !60
  br label %dec_label_pc_1411, !insn.addr !60

dec_label_pc_1411:                                ; preds = %dec_label_pc_1398, %dec_label_pc_13c7
  %37 = add i32 %storemerge49.reload, 1, !insn.addr !61
  %38 = load i32, i32* %stack_var_-76, align 4, !insn.addr !62
  %39 = zext i32 %38 to i64
  %40 = sext i32 %37 to i64, !insn.addr !63
  %41 = icmp slt i64 %40, %39, !insn.addr !63
  store i32 %38, i32* %.reg2mem, !insn.addr !63
  store i32 %37, i32* %storemerge49.reg2mem, !insn.addr !63
  store i64 %39, i64* %.pre-phi.reg2mem, !insn.addr !63
  store i32 %38, i32* %.reg2mem15, !insn.addr !63
  br i1 %41, label %dec_label_pc_1398, label %dec_label_pc_1421, !insn.addr !63

dec_label_pc_1421:                                ; preds = %dec_label_pc_1411, %dec_label_pc_1415.preheader
  %.reload16 = load i32, i32* %.reg2mem15, !insn.addr !50
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %42 = add i32 %storemerge311.reload, 1, !insn.addr !64
  %43 = sext i32 %42 to i64, !insn.addr !51
  %44 = icmp sgt i64 %.pre-phi.reload, %43, !insn.addr !51
  store i32 %.reload16, i32* %.reg2mem17, !insn.addr !51
  store i32 %42, i32* %storemerge311.reg2mem, !insn.addr !51
  br i1 %44, label %dec_label_pc_1415.preheader, label %dec_label_pc_14cd.preheader, !insn.addr !51

dec_label_pc_1415.preheader:                      ; preds = %dec_label_pc_1289, %dec_label_pc_1421
  %storemerge311.reload = load i32, i32* %storemerge311.reg2mem
  %.reload18 = load i32, i32* %.reg2mem17
  %45 = icmp eq i32 %.reload18, 0, !insn.addr !63
  store i32 %.reload18, i32* %.reg2mem, !insn.addr !63
  store i32 0, i32* %storemerge49.reg2mem, !insn.addr !63
  store i64 0, i64* %.pre-phi.reg2mem, !insn.addr !63
  store i32 0, i32* %.reg2mem15, !insn.addr !63
  br i1 %45, label %dec_label_pc_1421, label %dec_label_pc_1398, !insn.addr !63

dec_label_pc_14cd.preheader:                      ; preds = %dec_label_pc_1421, %dec_label_pc_1289
  %46 = icmp eq i8* %19, null, !insn.addr !65
  %47 = icmp eq i1 %46, false, !insn.addr !66
  store i8* %19, i8** %stack_var_-48.08.reg2mem, !insn.addr !66
  br i1 %47, label %dec_label_pc_1436, label %dec_label_pc_14d8, !insn.addr !66

dec_label_pc_1436:                                ; preds = %dec_label_pc_14cd.preheader, %dec_label_pc_1436
  %stack_var_-48.08.reload = load i8*, i8** %stack_var_-48.08.reg2mem
  store i32 0, i32* %stack_var_-72, align 4, !insn.addr !67
  store i32 0, i32* %stack_var_-68, align 4, !insn.addr !68
  %48 = call i32 (i8*, i8*, ...) @sscanf(i8* %stack_var_-48.08.reload, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_206b, i64 0, i64 0), i32* nonnull %stack_var_-72, i32* nonnull %stack_var_-68), !insn.addr !69
  %49 = load i32, i32* %stack_var_-72, align 4, !insn.addr !70
  %50 = load i32, i32* %stack_var_-76, align 4, !insn.addr !71
  %51 = mul i32 %50, %49, !insn.addr !72
  %52 = load i32, i32* %stack_var_-68, align 4, !insn.addr !73
  %53 = add i32 %52, %51, !insn.addr !74
  %54 = sext i32 %53 to i64, !insn.addr !75
  %55 = mul i64 %54, 4, !insn.addr !76
  %56 = add i64 %55, %2, !insn.addr !77
  %57 = inttoptr i64 %56 to i32*, !insn.addr !78
  store i32 1, i32* %57, align 4, !insn.addr !78
  %58 = load i32, i32* %stack_var_-68, align 4, !insn.addr !79
  %59 = load i32, i32* %stack_var_-76, align 4, !insn.addr !80
  %60 = mul i32 %59, %58, !insn.addr !81
  %61 = load i32, i32* %stack_var_-72, align 4, !insn.addr !82
  %62 = add i32 %61, %60, !insn.addr !83
  %63 = sext i32 %62 to i64, !insn.addr !84
  %64 = mul i64 %63, 4, !insn.addr !85
  %65 = add i64 %64, %2, !insn.addr !86
  %66 = inttoptr i64 %65 to i32*, !insn.addr !87
  store i32 1, i32* %66, align 4, !insn.addr !87
  %67 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2069, i64 0, i64 0)), !insn.addr !88
  %68 = icmp eq i8* %67, null, !insn.addr !65
  %69 = icmp eq i1 %68, false, !insn.addr !66
  store i8* %67, i8** %stack_var_-48.08.reg2mem, !insn.addr !66
  br i1 %69, label %dec_label_pc_1436, label %dec_label_pc_14d8, !insn.addr !66

dec_label_pc_14d8:                                ; preds = %dec_label_pc_1436, %dec_label_pc_14cd.preheader
  %70 = call i32 @puts(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2071, i64 0, i64 0)), !insn.addr !89
  %71 = load i32, i32* %stack_var_-76, align 4, !insn.addr !90
  %72 = icmp eq i32 %71, 0, !insn.addr !91
  store i32 %71, i32* %.reg2mem21, !insn.addr !91
  store i32 0, i32* %storemerge6.reg2mem, !insn.addr !91
  br i1 %72, label %dec_label_pc_156b, label %dec_label_pc_154d.preheader, !insn.addr !91

dec_label_pc_14f9:                                ; preds = %dec_label_pc_154d.preheader, %dec_label_pc_1549
  %storemerge25.reload = load i32, i32* %storemerge25.reg2mem
  %.reload20 = load i32, i32* %.reg2mem19
  %73 = mul i32 %.reload20, %storemerge6.reload, !insn.addr !92
  %74 = add i32 %73, %storemerge25.reload, !insn.addr !93
  %75 = sext i32 %74 to i64, !insn.addr !94
  %76 = mul i64 %75, 4, !insn.addr !95
  %77 = add i64 %76, %2, !insn.addr !96
  %78 = inttoptr i64 %77 to i32*, !insn.addr !97
  %79 = load i32, i32* %78, align 4, !insn.addr !97
  %80 = icmp eq i32 %79, 1, !insn.addr !98
  %81 = icmp eq i1 %80, false, !insn.addr !99
  br i1 %81, label %dec_label_pc_1535, label %dec_label_pc_151f, !insn.addr !99

dec_label_pc_151f:                                ; preds = %dec_label_pc_14f9
  %82 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2083, i64 0, i64 0)), !insn.addr !100
  br label %dec_label_pc_1549, !insn.addr !101

dec_label_pc_1535:                                ; preds = %dec_label_pc_14f9
  %83 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2086, i64 0, i64 0)), !insn.addr !102
  br label %dec_label_pc_1549, !insn.addr !102

dec_label_pc_1549:                                ; preds = %dec_label_pc_1535, %dec_label_pc_151f
  %84 = add i32 %storemerge25.reload, 1, !insn.addr !103
  %85 = load i32, i32* %stack_var_-76, align 4, !insn.addr !104
  %86 = zext i32 %85 to i64, !insn.addr !104
  %87 = sext i32 %84 to i64, !insn.addr !105
  %88 = icmp slt i64 %87, %86, !insn.addr !105
  store i32 %85, i32* %.reg2mem19, !insn.addr !105
  store i32 %84, i32* %storemerge25.reg2mem, !insn.addr !105
  br i1 %88, label %dec_label_pc_14f9, label %dec_label_pc_1555, !insn.addr !105

dec_label_pc_1555:                                ; preds = %dec_label_pc_1549, %dec_label_pc_154d.preheader
  %89 = call i32 @putchar(i32 10), !insn.addr !106
  %90 = add i32 %storemerge6.reload, 1, !insn.addr !107
  %91 = load i32, i32* %stack_var_-76, align 4, !insn.addr !90
  %92 = zext i32 %91 to i64, !insn.addr !90
  %93 = sext i32 %90 to i64, !insn.addr !91
  %94 = icmp slt i64 %93, %92, !insn.addr !91
  store i32 %91, i32* %.reg2mem21, !insn.addr !91
  store i32 %90, i32* %storemerge6.reg2mem, !insn.addr !91
  br i1 %94, label %dec_label_pc_154d.preheader, label %dec_label_pc_156b, !insn.addr !91

dec_label_pc_154d.preheader:                      ; preds = %dec_label_pc_14d8, %dec_label_pc_1555
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload22 = load i32, i32* %.reg2mem21, !insn.addr !104
  %95 = icmp eq i32 %.reload22, 0, !insn.addr !105
  store i32 %.reload22, i32* %.reg2mem19, !insn.addr !105
  store i32 0, i32* %storemerge25.reg2mem, !insn.addr !105
  br i1 %95, label %dec_label_pc_1555, label %dec_label_pc_14f9, !insn.addr !105

dec_label_pc_156b:                                ; preds = %dec_label_pc_1555, %dec_label_pc_14d8
  call void @free(i64* %1), !insn.addr !108
  call void @free(i64* %3), !insn.addr !109
  call void @free(i64* %11), !insn.addr !110
  %96 = call i64 @__readfsqword(i64 40), !insn.addr !111
  %97 = icmp eq i64 %0, %96, !insn.addr !111
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !112
  br i1 %97, label %dec_label_pc_15a8, label %dec_label_pc_15a3, !insn.addr !112

dec_label_pc_15a3:                                ; preds = %dec_label_pc_156b
  call void @__stack_chk_fail(), !insn.addr !113
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !113
  br label %dec_label_pc_15a8, !insn.addr !113

dec_label_pc_15a8:                                ; preds = %dec_label_pc_15a3, %dec_label_pc_156b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !114

; uselistorder directives
  uselistorder i32 %.reload22, { 1, 0 }
  uselistorder i32 %storemerge6.reload, { 1, 0 }
  uselistorder i32 %storemerge25.reload, { 1, 0 }
  uselistorder i32 %.reload18, { 1, 0 }
  uselistorder i32 %storemerge311.reload, { 0, 2, 3, 1 }
  uselistorder i32 %storemerge49.reload, { 2, 3, 0, 1 }
  uselistorder i32 %13, { 1, 0 }
  uselistorder i32 %7, { 1, 0 }
  uselistorder i32* %stack_var_-76, { 3, 4, 1, 5, 6, 7, 8, 0, 9, 10, 2, 11 }
  uselistorder i32* %stack_var_-72, { 1, 2, 0, 3 }
  uselistorder i32* %stack_var_-68, { 1, 2, 0, 3 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge49.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.pre-phi.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem15, { 2, 0, 1 }
  uselistorder i32* %.reg2mem17, { 0, 2, 1 }
  uselistorder i32* %storemerge311.reg2mem, { 0, 2, 1 }
  uselistorder i8** %stack_var_-48.08.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem19, { 1, 2, 0 }
  uselistorder i32* %storemerge25.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem21, { 0, 2, 1 }
  uselistorder i32* %storemerge6.reg2mem, { 0, 2, 1 }
  uselistorder i8* null, { 1, 2, 0 }
  uselistorder i1 false, { 1, 2, 0, 3, 4 }
  uselistorder i8* (i8*, i8*)* @strtok, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4010, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 10, 11, 12, 13, 14, 15, 8, 9, 1, 3, 4, 16, 17, 18, 19, 20, 21, 22, 5, 2, 23, 6, 7 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 0, { 1, 7, 0, 8, 11, 12, 3, 4, 6, 14, 15, 2, 9, 5, 10, 13 }
  uselistorder label %dec_label_pc_154d.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1555, { 1, 0 }
  uselistorder label %dec_label_pc_1436, { 1, 0 }
  uselistorder label %dec_label_pc_1415.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1421, { 1, 0 }
  uselistorder label %dec_label_pc_1411, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !115

; uselistorder directives
  uselistorder i32 1, { 1, 23, 22, 15, 24, 25, 27, 26, 16, 17, 20, 19, 18, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 21, 14 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @calloc(i32, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4324}
!7 = !{i64 4340}
!8 = !{i64 4356}
!9 = !{i64 4372}
!10 = !{i64 4388}
!11 = !{i64 4404}
!12 = !{i64 4420}
!13 = !{i64 4436}
!14 = !{i64 4452}
!15 = !{i64 4468}
!16 = !{i64 4484}
!17 = !{i64 4500}
!18 = !{i64 4543}
!19 = !{i64 4549}
!20 = !{i64 4600}
!21 = !{i64 4664}
!22 = !{i64 4676}
!23 = !{i64 4683}
!24 = !{i64 4686}
!25 = !{i64 4697}
!26 = !{i64 4699}
!27 = !{i64 4706}
!28 = !{i64 4711}
!29 = !{i64 4716}
!30 = !{i64 4724}
!31 = !{i64 4728}
!32 = !{i64 4740}
!33 = !{i64 4745}
!34 = !{i64 4757}
!35 = !{i64 4772}
!36 = !{i64 4801}
!37 = !{i64 4823}
!38 = !{i64 4847}
!39 = !{i64 4874}
!40 = !{i64 4894}
!41 = !{i64 4905}
!42 = !{i64 4908}
!43 = !{i64 4910}
!44 = !{i64 4918}
!45 = !{i64 4927}
!46 = !{i64 4940}
!47 = !{i64 4943}
!48 = !{i64 4957}
!49 = !{i64 4984}
!50 = !{i64 5157}
!51 = !{i64 5163}
!52 = !{i64 5019}
!53 = !{i64 5022}
!54 = !{i64 5100}
!55 = !{i64 5103}
!56 = !{i64 5112}
!57 = !{i64 5114}
!58 = !{i64 5116}
!59 = !{i64 5128}
!60 = !{i64 5131}
!61 = !{i64 5137}
!62 = !{i64 5141}
!63 = !{i64 5147}
!64 = !{i64 5153}
!65 = !{i64 5325}
!66 = !{i64 5330}
!67 = !{i64 5174}
!68 = !{i64 5181}
!69 = !{i64 5215}
!70 = !{i64 5220}
!71 = !{i64 5223}
!72 = !{i64 5226}
!73 = !{i64 5229}
!74 = !{i64 5232}
!75 = !{i64 5234}
!76 = !{i64 5236}
!77 = !{i64 5248}
!78 = !{i64 5251}
!79 = !{i64 5257}
!80 = !{i64 5260}
!81 = !{i64 5263}
!82 = !{i64 5266}
!83 = !{i64 5269}
!84 = !{i64 5271}
!85 = !{i64 5273}
!86 = !{i64 5285}
!87 = !{i64 5288}
!88 = !{i64 5314}
!89 = !{i64 5346}
!90 = !{i64 5475}
!91 = !{i64 5481}
!92 = !{i64 5372}
!93 = !{i64 5381}
!94 = !{i64 5383}
!95 = !{i64 5385}
!96 = !{i64 5397}
!97 = !{i64 5400}
!98 = !{i64 5402}
!99 = !{i64 5405}
!100 = !{i64 5422}
!101 = !{i64 5427}
!102 = !{i64 5444}
!103 = !{i64 5449}
!104 = !{i64 5453}
!105 = !{i64 5459}
!106 = !{i64 5466}
!107 = !{i64 5471}
!108 = !{i64 5490}
!109 = !{i64 5502}
!110 = !{i64 5514}
!111 = !{i64 5528}
!112 = !{i64 5537}
!113 = !{i64 5539}
!114 = !{i64 5545}
!115 = !{i64 5560}
