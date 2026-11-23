source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [60 x i8] c"Enter the filename of the image you would like to process: \00"
@global_var_2044 = constant [3 x i8] c"%s\00"
@global_var_2047 = constant [20 x i8] c"horizontal_flip.pgm\00"
@global_var_205b = constant [18 x i8] c"vertical_flip.pgm\00"
@global_var_2070 = constant [56 x i8] c"Enter the desired brightness adjustment as an integer: \00"
@global_var_20a8 = constant [3 x i8] c"%d\00"
@global_var_20ab = constant [24 x i8] c"brightness_adjusted.pgm\00"
@global_var_20c8 = constant [59 x i8] c"Enter the desired contrast adjustment as a decimal value: \00"
@global_var_2103 = constant [3 x i8] c"%f\00"
@global_var_2106 = constant [22 x i8] c"contrast_adjusted.pgm\00"
@global_var_211e = constant [22 x i8] c"Error opening file %s\00"
@global_var_2138 = constant [40 x i8] c"Error: Invalid file format. Expected P2\00"
@global_var_2160 = constant [6 x i8] c"%d %d\00"
@global_var_2168 = constant [23 x i8] c"Error creating file %s\00"
@global_var_217f = constant [14 x i8] c"P2\0A%d %d\0A255\0A\00"
@global_var_218d = constant [4 x i8] c"%d \00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@3 = internal constant [2 x i8] c"w\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2194 = local_unnamed_addr constant i32 1132396544
@global_var_2198 = local_unnamed_addr constant i32 1132560384
@global_var_211c = constant [2 x i8] c"r\00"
@global_var_2166 = constant [2 x i8] c"w\00"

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

define i32 @function_1110(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1150(i32 %c, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fputc(i32 %c, %_IO_FILE* %stream), !insn.addr !12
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

define i32 @function_1190(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_11a0(i32 %status) local_unnamed_addr {
dec_label_pc_11a0:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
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
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-132 = alloca i32, align 4
  %stack_var_-136 = alloca i64, align 8
  %stack_var_-128 = alloca i64, align 8
  %stack_var_-144 = alloca i32, align 4
  %stack_var_-140 = alloca i32, align 4
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([60 x i8], [60 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2044, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !37
  %3 = bitcast i32* %stack_var_-144 to i64*, !insn.addr !38
  %4 = bitcast i32* %stack_var_-140 to i64*, !insn.addr !38
  %5 = call i64 @readImage(i64* nonnull %stack_var_-120, i64* nonnull %stack_var_-128, i64* nonnull %3, i64* nonnull %4), !insn.addr !38
  %6 = load i32, i32* %stack_var_-140, align 4, !insn.addr !39
  %7 = zext i32 %6 to i64, !insn.addr !39
  %8 = load i32, i32* %stack_var_-144, align 4, !insn.addr !40
  %9 = load i64, i64* %stack_var_-128, align 8, !insn.addr !41
  %10 = zext i32 %8 to i64, !insn.addr !42
  %11 = call i64 @flipHorizontal(i64 %9, i64 %10, i64 %7), !insn.addr !43
  %12 = load i32, i32* %stack_var_-140, align 4, !insn.addr !44
  %13 = zext i32 %12 to i64, !insn.addr !44
  %14 = load i32, i32* %stack_var_-144, align 4, !insn.addr !45
  %15 = zext i32 %14 to i64, !insn.addr !45
  %16 = load i64, i64* %stack_var_-128, align 8, !insn.addr !46
  %17 = call i64 @writeImage(i64 ptrtoint ([20 x i8]* @global_var_2047 to i64), i64 %16, i64 %15, i64 %13), !insn.addr !47
  %18 = load i32, i32* %stack_var_-140, align 4, !insn.addr !48
  %19 = zext i32 %18 to i64, !insn.addr !48
  %20 = load i32, i32* %stack_var_-144, align 4, !insn.addr !49
  %21 = load i64, i64* %stack_var_-128, align 8, !insn.addr !50
  %22 = zext i32 %20 to i64, !insn.addr !51
  %23 = call i64 @flipVertical(i64 %21, i64 %22, i64 %19), !insn.addr !52
  %24 = load i32, i32* %stack_var_-140, align 4, !insn.addr !53
  %25 = zext i32 %24 to i64, !insn.addr !53
  %26 = load i32, i32* %stack_var_-144, align 4, !insn.addr !54
  %27 = zext i32 %26 to i64, !insn.addr !54
  %28 = load i64, i64* %stack_var_-128, align 8, !insn.addr !55
  %29 = call i64 @writeImage(i64 ptrtoint ([18 x i8]* @global_var_205b to i64), i64 %28, i64 %27, i64 %25), !insn.addr !56
  %30 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([56 x i8], [56 x i8]* @global_var_2070, i64 0, i64 0)), !insn.addr !57
  %31 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a8, i64 0, i64 0), i64* nonnull %stack_var_-136), !insn.addr !58
  %32 = load i64, i64* %stack_var_-136, align 8, !insn.addr !59
  %33 = and i64 %32, 4294967295, !insn.addr !59
  %34 = load i32, i32* %stack_var_-140, align 4, !insn.addr !60
  %35 = zext i32 %34 to i64, !insn.addr !60
  %36 = load i32, i32* %stack_var_-144, align 4, !insn.addr !61
  %37 = zext i32 %36 to i64, !insn.addr !61
  %38 = load i64, i64* %stack_var_-128, align 8, !insn.addr !62
  %39 = call i64 @adjustBrightness(i64 %38, i64 %37, i64 %35, i64 %33), !insn.addr !63
  %40 = load i32, i32* %stack_var_-140, align 4, !insn.addr !64
  %41 = zext i32 %40 to i64, !insn.addr !64
  %42 = load i32, i32* %stack_var_-144, align 4, !insn.addr !65
  %43 = zext i32 %42 to i64, !insn.addr !65
  %44 = load i64, i64* %stack_var_-128, align 8, !insn.addr !66
  %45 = call i64 @writeImage(i64 ptrtoint ([24 x i8]* @global_var_20ab to i64), i64 %44, i64 %43, i64 %41), !insn.addr !67
  %46 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([59 x i8], [59 x i8]* @global_var_20c8, i64 0, i64 0)), !insn.addr !68
  %47 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2103, i64 0, i64 0), i32* nonnull %stack_var_-132), !insn.addr !69
  %48 = load i32, i32* %stack_var_-132, align 4, !insn.addr !70
  %49 = load i32, i32* %stack_var_-140, align 4, !insn.addr !71
  %50 = zext i32 %49 to i64, !insn.addr !71
  %51 = load i32, i32* %stack_var_-144, align 4, !insn.addr !72
  %52 = load i64, i64* %stack_var_-128, align 8, !insn.addr !73
  %53 = call i128 @__asm_movd(i32 %48), !insn.addr !74
  %54 = zext i32 %51 to i64, !insn.addr !75
  %55 = call i64 @adjustContrast(i64 %52, i64 %54, i64 %50), !insn.addr !76
  %56 = load i32, i32* %stack_var_-140, align 4, !insn.addr !77
  %57 = zext i32 %56 to i64, !insn.addr !77
  %58 = load i32, i32* %stack_var_-144, align 4, !insn.addr !78
  %59 = zext i32 %58 to i64, !insn.addr !78
  %60 = load i64, i64* %stack_var_-128, align 8, !insn.addr !79
  %61 = call i64 @writeImage(i64 ptrtoint ([22 x i8]* @global_var_2106 to i64), i64 %60, i64 %59, i64 %57), !insn.addr !80
  %62 = load i64, i64* %stack_var_-128, align 8, !insn.addr !81
  %63 = inttoptr i64 %62 to i64*, !insn.addr !82
  %64 = load i64, i64* %63, align 8, !insn.addr !82
  %65 = inttoptr i64 %64 to i64*, !insn.addr !83
  call void @free(i64* %65), !insn.addr !83
  %66 = load i64, i64* %stack_var_-128, align 8, !insn.addr !84
  %67 = inttoptr i64 %66 to i64*, !insn.addr !85
  call void @free(i64* %67), !insn.addr !85
  %68 = call i64 @__readfsqword(i64 40), !insn.addr !86
  %69 = icmp eq i64 %0, %68, !insn.addr !86
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !87
  br i1 %69, label %dec_label_pc_149e, label %dec_label_pc_1499, !insn.addr !87

dec_label_pc_1499:                                ; preds = %dec_label_pc_12a9
  call void @__stack_chk_fail(), !insn.addr !88
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !88
  br label %dec_label_pc_149e, !insn.addr !88

dec_label_pc_149e:                                ; preds = %dec_label_pc_1499, %dec_label_pc_12a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !89

; uselistorder directives
  uselistorder i64* %stack_var_-120, { 1, 0 }
  uselistorder i32* %stack_var_-140, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
  uselistorder i32* %stack_var_-144, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
  uselistorder i64* %stack_var_-128, { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0 }
  uselistorder i64* %stack_var_-136, { 1, 0 }
  uselistorder i32* %stack_var_-132, { 1, 0 }
  uselistorder i64 (i64, i64, i64, i64)* @writeImage, { 3, 2, 1, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
}

define i64 @readImage(i64* %arg1, i64* %arg2, i64* %arg3, i64* %arg4) local_unnamed_addr {
dec_label_pc_14a0:
  %0 = alloca i64
  %1 = alloca i8
  %rax.0.reg2mem = alloca i64, !insn.addr !90
  %storemerge4.reg2mem = alloca i32, !insn.addr !90
  %.reg2mem = alloca i64, !insn.addr !90
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-40 = alloca i64, align 8
  %4 = load i8, i8* %1
  %stack_var_-19 = alloca i8, align 1
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !91
  %6 = bitcast i64* %arg1 to i8*, !insn.addr !92
  %7 = call %_IO_FILE* @fopen(i8* %6, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_211c, i64 0, i64 0)), !insn.addr !92
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !93
  %9 = icmp eq i1 %8, false, !insn.addr !94
  br i1 %9, label %dec_label_pc_1518, label %dec_label_pc_14ec, !insn.addr !94

dec_label_pc_14ec:                                ; preds = %dec_label_pc_14a0
  %10 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !95
  %11 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %10, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_211e, i64 0, i64 0), i64* %arg1), !insn.addr !96
  call void @exit(i32 1), !insn.addr !97
  unreachable, !insn.addr !97

dec_label_pc_1518:                                ; preds = %dec_label_pc_14a0
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %7, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2044, i64 0, i64 0), i8* nonnull %stack_var_-19), !insn.addr !98
  %13 = load i8, i8* %stack_var_-19, align 1, !insn.addr !99
  %14 = icmp eq i8 %13, 80, !insn.addr !100
  %15 = icmp eq i8 %4, 50, !insn.addr !101
  %or.cond = icmp eq i1 %15, %14
  br i1 %or.cond, label %dec_label_pc_1574, label %dec_label_pc_1547, !insn.addr !102

dec_label_pc_1547:                                ; preds = %dec_label_pc_1518
  %16 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !103
  %17 = call i32 @fwrite(i64* bitcast ([40 x i8]* @global_var_2138 to i64*), i32 1, i32 39, %_IO_FILE* %16), !insn.addr !104
  call void @exit(i32 1), !insn.addr !105
  unreachable, !insn.addr !105

dec_label_pc_1574:                                ; preds = %dec_label_pc_1518
  %18 = trunc i64 %2 to i32
  %19 = trunc i64 %3 to i32
  %20 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %7, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2160, i64 0, i64 0), i64* %arg4, i64* %arg3), !insn.addr !106
  %21 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %7, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a8, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !107
  %22 = mul i32 %18, 4, !insn.addr !108
  %23 = mul i32 %22, %19, !insn.addr !109
  %24 = call i64* @malloc(i32 %23), !insn.addr !110
  %25 = ptrtoint i64* %24 to i64, !insn.addr !110
  store i64 %25, i64* %arg2, align 8, !insn.addr !111
  %26 = mul i32 %19, %18
  %27 = icmp eq i32 %26, 0, !insn.addr !112
  br i1 %27, label %dec_label_pc_162a, label %dec_label_pc_15e3.lr.ph, !insn.addr !112

dec_label_pc_15e3.lr.ph:                          ; preds = %dec_label_pc_1574
  %28 = zext i32 %26 to i64
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_15e3

dec_label_pc_15e3:                                ; preds = %dec_label_pc_15e3.lr.ph, %dec_label_pc_15e3
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %29 = mul i64 %.reload, 4, !insn.addr !113
  %30 = add i64 %29, ptrtoint ([3 x i8]* @global_var_20a8 to i64), !insn.addr !114
  %31 = inttoptr i64 %30 to i64*, !insn.addr !115
  %32 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %7, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20a8, i64 0, i64 0), i64* %31), !insn.addr !115
  %33 = add i32 %storemerge4.reload, 1, !insn.addr !116
  %34 = sext i32 %33 to i64, !insn.addr !112
  %35 = icmp slt i64 %34, %28, !insn.addr !112
  store i64 %34, i64* %.reg2mem, !insn.addr !112
  store i32 %33, i32* %storemerge4.reg2mem, !insn.addr !112
  br i1 %35, label %dec_label_pc_15e3, label %dec_label_pc_162a, !insn.addr !112

dec_label_pc_162a:                                ; preds = %dec_label_pc_15e3, %dec_label_pc_1574
  %36 = call i32 @fclose(%_IO_FILE* %7), !insn.addr !117
  %37 = call i64 @__readfsqword(i64 40), !insn.addr !118
  %38 = icmp eq i64 %5, %37, !insn.addr !118
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !119
  br i1 %38, label %dec_label_pc_164b, label %dec_label_pc_1646, !insn.addr !119

dec_label_pc_1646:                                ; preds = %dec_label_pc_162a
  call void @__stack_chk_fail(), !insn.addr !120
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !120
  br label %dec_label_pc_164b, !insn.addr !120

dec_label_pc_164b:                                ; preds = %dec_label_pc_1646, %dec_label_pc_162a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !121

; uselistorder directives
  uselistorder i32 %18, { 1, 0 }
  uselistorder %_IO_FILE* %7, { 0, 1, 3, 2, 4, 5 }
  uselistorder i8* %stack_var_-19, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge4.reg2mem, { 1, 0, 2 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder [3 x i8]* @global_var_20a8, { 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 2, 1, 3, 0, 4 }
  uselistorder label %dec_label_pc_15e3, { 1, 0 }
}

define i64 @writeImage(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_164d:
  %rsi.0.reg2mem = alloca i64, !insn.addr !122
  %rsi.17.reg2mem = alloca i64, !insn.addr !122
  %storemerge8.reg2mem = alloca i32, !insn.addr !122
  %.reg2mem = alloca i64, !insn.addr !122
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !123
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2166, i64 0, i64 0)), !insn.addr !123
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !124
  %3 = icmp eq i1 %2, false, !insn.addr !125
  br i1 %3, label %dec_label_pc_16b4, label %dec_label_pc_1688, !insn.addr !125

dec_label_pc_1688:                                ; preds = %dec_label_pc_164d
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !126
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %4, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2168, i64 0, i64 0), i8* %0), !insn.addr !127
  call void @exit(i32 1), !insn.addr !128
  unreachable, !insn.addr !128

dec_label_pc_16b4:                                ; preds = %dec_label_pc_164d
  %sext4 = mul i64 %arg4, 4294967296
  %6 = ashr exact i64 %sext4, 32, !insn.addr !129
  %sext = mul i64 %arg3, 4294967296
  %7 = and i64 %arg3, 4294967295
  %8 = and i64 %6, 4294967295, !insn.addr !130
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %1, i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_217f, i64 0, i64 0), i64 %8, i64 %7), !insn.addr !131
  %10 = ashr exact i64 %sext, 32, !insn.addr !132
  %11 = mul nsw i64 %6, %10, !insn.addr !132
  %12 = and i64 %11, 4294967295, !insn.addr !132
  %13 = icmp eq i64 %12, 0, !insn.addr !133
  br i1 %13, label %dec_label_pc_173d, label %dec_label_pc_16db.lr.ph, !insn.addr !133

dec_label_pc_16db.lr.ph:                          ; preds = %dec_label_pc_16b4
  %14 = ptrtoint %_IO_FILE* %1 to i64
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge8.reg2mem
  store i64 ptrtoint ([14 x i8]* @global_var_217f to i64), i64* %rsi.17.reg2mem
  br label %dec_label_pc_16db

dec_label_pc_16db:                                ; preds = %dec_label_pc_16db.lr.ph, %dec_label_pc_172d
  %rsi.17.reload = load i64, i64* %rsi.17.reg2mem
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %15 = mul i64 %.reload, 4, !insn.addr !134
  %16 = add i64 %rsi.17.reload, %15, !insn.addr !135
  %17 = inttoptr i64 %16 to i32*, !insn.addr !136
  %18 = load i32, i32* %17, align 4, !insn.addr !136
  %19 = zext i32 %18 to i64, !insn.addr !136
  %20 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %1, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_218d, i64 0, i64 0), i64 %19), !insn.addr !137
  %21 = add i32 %storemerge8.reload, 1, !insn.addr !138
  %22 = ashr i32 %21, 31, !insn.addr !139
  %23 = zext i32 %21 to i64, !insn.addr !140
  %24 = zext i32 %22 to i64, !insn.addr !140
  %25 = mul i64 %24, 4294967296, !insn.addr !140
  %26 = or i64 %25, %23, !insn.addr !140
  %27 = srem i64 %26, %8, !insn.addr !140
  %28 = trunc i64 %27 to i32, !insn.addr !141
  %29 = icmp eq i32 %28, 0, !insn.addr !141
  %30 = icmp eq i1 %29, false, !insn.addr !142
  store i64 ptrtoint ([4 x i8]* @global_var_218d to i64), i64* %rsi.0.reg2mem, !insn.addr !142
  br i1 %30, label %dec_label_pc_172d, label %dec_label_pc_171c, !insn.addr !142

dec_label_pc_171c:                                ; preds = %dec_label_pc_16db
  %31 = call i32 @fputc(i32 10, %_IO_FILE* %1), !insn.addr !143
  store i64 %14, i64* %rsi.0.reg2mem, !insn.addr !143
  br label %dec_label_pc_172d, !insn.addr !143

dec_label_pc_172d:                                ; preds = %dec_label_pc_171c, %dec_label_pc_16db
  %rsi.0.reload = load i64, i64* %rsi.0.reg2mem
  %32 = sext i32 %21 to i64, !insn.addr !133
  %33 = icmp sgt i64 %12, %32, !insn.addr !133
  store i64 %32, i64* %.reg2mem, !insn.addr !133
  store i32 %21, i32* %storemerge8.reg2mem, !insn.addr !133
  store i64 %rsi.0.reload, i64* %rsi.17.reg2mem, !insn.addr !133
  br i1 %33, label %dec_label_pc_16db, label %dec_label_pc_173d, !insn.addr !133

dec_label_pc_173d:                                ; preds = %dec_label_pc_172d, %dec_label_pc_16b4
  %34 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !144
  %35 = sext i32 %34 to i64, !insn.addr !144
  ret i64 %35, !insn.addr !145

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder %_IO_FILE* %1, { 0, 2, 3, 1, 4, 5 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge8.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rsi.17.reg2mem, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder [4 x i8]* @global_var_218d, { 1, 0 }
  uselistorder [14 x i8]* @global_var_217f, { 1, 0 }
  uselistorder void (i32)* @exit, { 1, 0, 2, 3 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 2, 3, 0, 1, 4 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 %arg3, { 1, 0 }
  uselistorder label %dec_label_pc_16db, { 1, 0 }
}

define i64 @flipHorizontal(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_174c:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !146
  %indvars.iv.reg2mem = alloca i64, !insn.addr !146
  %storemerge1011.reg2mem = alloca i32, !insn.addr !146
  %.reg2mem = alloca i64, !insn.addr !146
  %0 = trunc i64 %arg2 to i32, !insn.addr !147
  %1 = icmp sgt i32 %0, 0, !insn.addr !148
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !148
  br i1 %1, label %dec_label_pc_1829.preheader.lr.ph, label %dec_label_pc_184e, !insn.addr !148

dec_label_pc_1829.preheader.lr.ph:                ; preds = %dec_label_pc_174c
  %sext3 = mul i64 %arg3, 4294967296
  %2 = ashr exact i64 %sext3, 32, !insn.addr !149
  %3 = trunc i64 %2 to i32, !insn.addr !150
  %4 = icmp slt i64 %sext3, 0
  %5 = zext i1 %4 to i32
  %6 = add i32 %5, %3, !insn.addr !151
  %7 = ashr i32 %6, 1, !insn.addr !152
  %8 = zext i32 %7 to i64, !insn.addr !152
  %9 = icmp eq i32 %7, 0, !insn.addr !153
  %10 = add i64 %arg1, -4
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1829.preheader

dec_label_pc_1776:                                ; preds = %dec_label_pc_1776.lr.ph, %dec_label_pc_1776
  %storemerge1011.reload = load i32, i32* %storemerge1011.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %11 = add nsw i64 %.reload, %24, !insn.addr !154
  %12 = mul i64 %11, 4, !insn.addr !155
  %13 = add i64 %12, %arg1, !insn.addr !156
  %14 = inttoptr i64 %13 to i32*, !insn.addr !157
  %15 = load i32, i32* %14, align 4, !insn.addr !157
  %16 = sub nsw i64 %25, %.reload, !insn.addr !158
  %17 = mul i64 %16, 4, !insn.addr !159
  %18 = add i64 %10, %17, !insn.addr !160
  %19 = inttoptr i64 %18 to i32*, !insn.addr !161
  %20 = load i32, i32* %19, align 4, !insn.addr !161
  store i32 %20, i32* %14, align 4, !insn.addr !162
  store i32 %15, i32* %19, align 4, !insn.addr !163
  %21 = add i32 %storemerge1011.reload, 1, !insn.addr !164
  %22 = sext i32 %21 to i64, !insn.addr !153
  %23 = icmp slt i64 %22, %8, !insn.addr !153
  store i64 %22, i64* %.reg2mem, !insn.addr !153
  store i32 %21, i32* %storemerge1011.reg2mem, !insn.addr !153
  br i1 %23, label %dec_label_pc_1776, label %dec_label_pc_183e, !insn.addr !153

dec_label_pc_183e:                                ; preds = %dec_label_pc_1776, %dec_label_pc_1829.preheader
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !148
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !148
  br i1 %exitcond, label %dec_label_pc_184e, label %dec_label_pc_1829.preheader, !insn.addr !148

dec_label_pc_1829.preheader:                      ; preds = %dec_label_pc_183e, %dec_label_pc_1829.preheader.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  br i1 %9, label %dec_label_pc_183e, label %dec_label_pc_1776.lr.ph, !insn.addr !153

dec_label_pc_1776.lr.ph:                          ; preds = %dec_label_pc_1829.preheader
  %sext = mul i64 %sext3, %indvars.iv.reload
  %24 = ashr exact i64 %sext, 32, !insn.addr !165
  %25 = add nsw i64 %24, %2, !insn.addr !166
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1011.reg2mem
  br label %dec_label_pc_1776

dec_label_pc_184e:                                ; preds = %dec_label_pc_183e, %dec_label_pc_174c
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !167

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 1, 0 }
  uselistorder i64 %.reload, { 1, 0 }
  uselistorder i64 %sext3, { 1, 2, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge1011.reg2mem, { 2, 1, 0 }
  uselistorder label %dec_label_pc_183e, { 1, 0 }
}

define i64 @flipVertical(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1852:
  %storemerge10.reg2mem = alloca i32, !insn.addr !168
  %indvars.iv.reg2mem = alloca i64, !insn.addr !168
  %0 = trunc i64 %arg2 to i32, !insn.addr !169
  %1 = trunc i64 %arg2 to i32
  %2 = icmp slt i32 %1, 0
  %3 = zext i1 %2 to i32
  %4 = add i32 %3, %0, !insn.addr !170
  %5 = ashr i32 %4, 1, !insn.addr !171
  %6 = zext i32 %5 to i64, !insn.addr !171
  %7 = icmp eq i32 %5, 0, !insn.addr !172
  br i1 %7, label %dec_label_pc_1940, label %dec_label_pc_191b.preheader.lr.ph, !insn.addr !172

dec_label_pc_191b.preheader.lr.ph:                ; preds = %dec_label_pc_1852
  %8 = trunc i64 %arg3 to i32, !insn.addr !173
  %9 = icmp sgt i32 %8, 0, !insn.addr !174
  %wide.trip.count = and i64 %arg3, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_191b.preheader

dec_label_pc_187c:                                ; preds = %dec_label_pc_187c, %dec_label_pc_187c.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %10 = add nsw i64 %indvars.iv.reload, %24, !insn.addr !175
  %11 = mul i64 %10, 4, !insn.addr !176
  %12 = add i64 %11, %arg1, !insn.addr !177
  %13 = inttoptr i64 %12 to i32*, !insn.addr !178
  %14 = load i32, i32* %13, align 4, !insn.addr !178
  %15 = add nsw i64 %indvars.iv.reload, %29, !insn.addr !179
  %16 = mul i64 %15, 4, !insn.addr !180
  %17 = add i64 %16, %arg1, !insn.addr !181
  %18 = inttoptr i64 %17 to i32*, !insn.addr !182
  %19 = load i32, i32* %18, align 4, !insn.addr !182
  store i32 %19, i32* %13, align 4, !insn.addr !183
  store i32 %14, i32* %18, align 4, !insn.addr !184
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !174
  br i1 %exitcond, label %dec_label_pc_1927, label %dec_label_pc_187c, !insn.addr !174

dec_label_pc_1927:                                ; preds = %dec_label_pc_187c, %dec_label_pc_191b.preheader
  %20 = add i32 %storemerge10.reload, 1, !insn.addr !185
  %21 = sext i32 %20 to i64, !insn.addr !172
  %22 = icmp slt i64 %21, %6, !insn.addr !172
  store i32 %20, i32* %storemerge10.reg2mem, !insn.addr !172
  br i1 %22, label %dec_label_pc_191b.preheader, label %dec_label_pc_1940, !insn.addr !172

dec_label_pc_191b.preheader:                      ; preds = %dec_label_pc_191b.preheader.lr.ph, %dec_label_pc_1927
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %9, label %dec_label_pc_187c.lr.ph, label %dec_label_pc_1927, !insn.addr !174

dec_label_pc_187c.lr.ph:                          ; preds = %dec_label_pc_191b.preheader
  %23 = mul i32 %storemerge10.reload, %8, !insn.addr !186
  %24 = sext i32 %23 to i64, !insn.addr !187
  %25 = sub i32 0, %storemerge10.reload
  %26 = sub i32 %25, 1
  %27 = add i32 %26, %0, !insn.addr !188
  %28 = mul i32 %27, %8, !insn.addr !189
  %29 = sext i32 %28 to i64, !insn.addr !190
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_187c

dec_label_pc_1940:                                ; preds = %dec_label_pc_1927, %dec_label_pc_1852
  ret i64 %6, !insn.addr !191

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 2, 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder label %dec_label_pc_191b.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1927, { 1, 0 }
  uselistorder label %dec_label_pc_187c, { 1, 0 }
}

define i64 @adjustBrightness(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1944:
  %storemerge8.reg2mem = alloca i32, !insn.addr !192
  %.reg2mem = alloca i64, !insn.addr !192
  %sext = mul i64 %arg2, 4294967296
  %sext4 = mul i64 %arg3, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !193
  %1 = ashr exact i64 %sext4, 32, !insn.addr !193
  %2 = mul nsw i64 %1, %0, !insn.addr !193
  %3 = and i64 %2, 4294967295, !insn.addr !193
  %4 = icmp eq i64 %3, 0, !insn.addr !194
  br i1 %4, label %dec_label_pc_1a17, label %dec_label_pc_1965.lr.ph, !insn.addr !194

dec_label_pc_1965.lr.ph:                          ; preds = %dec_label_pc_1944
  %5 = trunc i64 %arg4 to i32, !insn.addr !195
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge8.reg2mem
  br label %dec_label_pc_1965

dec_label_pc_1965:                                ; preds = %dec_label_pc_1965.lr.ph, %dec_label_pc_1a03
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %6 = mul i64 %.reload, 4, !insn.addr !196
  %7 = add i64 %6, %arg1, !insn.addr !197
  %8 = inttoptr i64 %7 to i32*, !insn.addr !198
  %9 = load i32, i32* %8, align 4, !insn.addr !198
  %10 = add i32 %9, %5, !insn.addr !199
  store i32 %10, i32* %8, align 4, !insn.addr !200
  %11 = icmp slt i32 %10, 256, !insn.addr !201
  br i1 %11, label %dec_label_pc_19cf, label %dec_label_pc_19b3, !insn.addr !201

dec_label_pc_19b3:                                ; preds = %dec_label_pc_1965
  store i32 255, i32* %8, align 4, !insn.addr !202
  br label %dec_label_pc_1a03, !insn.addr !203

dec_label_pc_19cf:                                ; preds = %dec_label_pc_1965
  %12 = icmp slt i32 %10, 0, !insn.addr !204
  %13 = icmp eq i1 %12, false, !insn.addr !205
  br i1 %13, label %dec_label_pc_1a03, label %dec_label_pc_19e9, !insn.addr !205

dec_label_pc_19e9:                                ; preds = %dec_label_pc_19cf
  store i32 0, i32* %8, align 4, !insn.addr !206
  br label %dec_label_pc_1a03, !insn.addr !206

dec_label_pc_1a03:                                ; preds = %dec_label_pc_19e9, %dec_label_pc_19cf, %dec_label_pc_19b3
  %14 = add i32 %storemerge8.reload, 1, !insn.addr !207
  %15 = sext i32 %14 to i64, !insn.addr !194
  %16 = icmp sgt i64 %3, %15, !insn.addr !194
  store i64 %15, i64* %.reg2mem, !insn.addr !194
  store i32 %14, i32* %storemerge8.reg2mem, !insn.addr !194
  br i1 %16, label %dec_label_pc_1965, label %dec_label_pc_1a17, !insn.addr !194

dec_label_pc_1a17:                                ; preds = %dec_label_pc_1a03, %dec_label_pc_1944
  ret i64 %3, !insn.addr !208

; uselistorder directives
  uselistorder i32 %10, { 1, 0, 2 }
  uselistorder i32* %8, { 1, 0, 2, 3 }
  uselistorder i64 %3, { 0, 2, 1 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge8.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1965, { 1, 0 }
}

define i64 @adjustContrast(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1a1b:
  %0 = alloca i128
  %xmm0.06.reg2mem = alloca i128, !insn.addr !209
  %storemerge7.reg2mem = alloca i32, !insn.addr !209
  %.reg2mem = alloca i64, !insn.addr !209
  %1 = load i128, i128* %0
  %sext = mul i64 %arg2, 4294967296
  %sext3 = mul i64 %arg3, 4294967296
  %2 = call i64 @__asm_movss(i128 %1), !insn.addr !210
  %3 = trunc i64 %2 to i32, !insn.addr !210
  %4 = call i128 @__asm_movss.1(i32 %3), !insn.addr !211
  %5 = call i128 @__asm_movss.1(i32 1132396544), !insn.addr !212
  %6 = call i128 @__asm_addss(i128 %4, i128 %5), !insn.addr !213
  %7 = call i128 @__asm_movss.1(i32 1132560384), !insn.addr !214
  %8 = call i128 @__asm_mulss(i128 %7, i128 %6), !insn.addr !215
  %9 = call i128 @__asm_movss.1(i32 1132560384), !insn.addr !216
  %10 = call i128 @__asm_movaps(i128 %9), !insn.addr !217
  %11 = call i128 @__asm_subss(i128 %10, i32 %3), !insn.addr !218
  %12 = call i128 @__asm_movss.1(i32 1132396544), !insn.addr !219
  %13 = call i128 @__asm_mulss(i128 %12, i128 %11), !insn.addr !220
  %14 = call i128 @__asm_divss(i128 %8, i128 %13), !insn.addr !221
  %15 = call i64 @__asm_movss(i128 %14), !insn.addr !222
  %16 = trunc i64 %15 to i32, !insn.addr !222
  %17 = ashr exact i64 %sext, 32, !insn.addr !223
  %18 = ashr exact i64 %sext3, 32, !insn.addr !223
  %19 = mul nsw i64 %18, %17, !insn.addr !223
  %20 = and i64 %19, 4294967295, !insn.addr !223
  %21 = icmp eq i64 %20, 0, !insn.addr !224
  store i64 0, i64* %.reg2mem, !insn.addr !224
  store i32 0, i32* %storemerge7.reg2mem, !insn.addr !224
  store i128 %14, i128* %xmm0.06.reg2mem, !insn.addr !224
  br i1 %21, label %dec_label_pc_1b50, label %dec_label_pc_1a80, !insn.addr !224

dec_label_pc_1a80:                                ; preds = %dec_label_pc_1a1b, %dec_label_pc_1b3c
  %xmm0.06.reload = load i128, i128* %xmm0.06.reg2mem
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %22 = mul i64 %.reload, 4, !insn.addr !225
  %23 = add i64 %22, %arg1, !insn.addr !226
  %24 = inttoptr i64 %23 to i32*, !insn.addr !227
  %25 = load i32, i32* %24, align 4, !insn.addr !227
  %26 = add i32 %25, -128, !insn.addr !228
  %27 = call i128 @__asm_pxor(i128 %xmm0.06.reload, i128 %xmm0.06.reload), !insn.addr !229
  %28 = call i128 @__asm_cvtsi2ss(i32 %26), !insn.addr !230
  %29 = call i128 @__asm_movaps(i128 %28), !insn.addr !231
  %30 = call i128 @__asm_mulss.2(i128 %29, i32 %16), !insn.addr !232
  %31 = load i32, i32* inttoptr (i64 8604 to i32*), align 4, !insn.addr !233
  %32 = call i128 @__asm_movss.1(i32 %31), !insn.addr !233
  %33 = call i128 @__asm_addss(i128 %32, i128 %30), !insn.addr !234
  %34 = call i32 @__asm_cvttss2si(i128 %33), !insn.addr !235
  store i32 %34, i32* %24, align 4, !insn.addr !236
  %35 = icmp slt i32 %34, 256, !insn.addr !237
  br i1 %35, label %dec_label_pc_1b08, label %dec_label_pc_1aec, !insn.addr !237

dec_label_pc_1aec:                                ; preds = %dec_label_pc_1a80
  store i32 255, i32* %24, align 4, !insn.addr !238
  br label %dec_label_pc_1b3c, !insn.addr !239

dec_label_pc_1b08:                                ; preds = %dec_label_pc_1a80
  %36 = icmp slt i32 %34, 0, !insn.addr !240
  %37 = icmp eq i1 %36, false, !insn.addr !241
  br i1 %37, label %dec_label_pc_1b3c, label %dec_label_pc_1b22, !insn.addr !241

dec_label_pc_1b22:                                ; preds = %dec_label_pc_1b08
  store i32 0, i32* %24, align 4, !insn.addr !242
  br label %dec_label_pc_1b3c, !insn.addr !242

dec_label_pc_1b3c:                                ; preds = %dec_label_pc_1b22, %dec_label_pc_1b08, %dec_label_pc_1aec
  %38 = add i32 %storemerge7.reload, 1, !insn.addr !243
  %39 = sext i32 %38 to i64, !insn.addr !224
  %40 = icmp sgt i64 %20, %39, !insn.addr !224
  store i64 %39, i64* %.reg2mem, !insn.addr !224
  store i32 %38, i32* %storemerge7.reg2mem, !insn.addr !224
  store i128 %33, i128* %xmm0.06.reg2mem, !insn.addr !224
  br i1 %40, label %dec_label_pc_1a80, label %dec_label_pc_1b50, !insn.addr !224

dec_label_pc_1b50:                                ; preds = %dec_label_pc_1b3c, %dec_label_pc_1a1b
  ret i64 %20, !insn.addr !244

; uselistorder directives
  uselistorder i32 %34, { 1, 0, 2 }
  uselistorder i32* %24, { 1, 0, 2, 3 }
  uselistorder i128 %xmm0.06.reload, { 1, 0 }
  uselistorder i64 %20, { 0, 2, 1 }
  uselistorder i32 %3, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge7.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm0.06.reg2mem, { 2, 0, 1 }
  uselistorder i32 0, { 13, 14, 0, 15, 16, 1, 6, 2, 8, 9, 7, 3, 10, 11, 17, 4, 5, 12 }
  uselistorder i64 0, { 0, 17, 1, 18, 2, 5, 4, 11, 3, 24, 25, 6, 19, 26, 27, 28, 29, 12, 13, 7, 8, 30, 31, 32, 33, 14, 15, 9, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 16, 10, 47, 20, 21, 22, 23 }
  uselistorder i64 4294967295, { 3, 4, 0, 1, 5, 6, 2, 7 }
  uselistorder i64 32, { 1, 2, 3, 4, 0, 5, 6, 7 }
  uselistorder label %dec_label_pc_1a80, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1b54:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !245

; uselistorder directives
  uselistorder i32 1, { 3, 39, 7, 6, 5, 0, 40, 9, 8, 25, 41, 42, 11, 10, 43, 44, 15, 14, 13, 12, 45, 26, 19, 18, 17, 16, 46, 27, 28, 29, 30, 34, 22, 21, 20, 4, 2, 37, 31, 32, 36, 35, 33, 23, 1, 38, 24 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fputc(i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movd(i32) local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_movss.1(i32) local_unnamed_addr

declare i128 @__asm_addss(i128, i128) local_unnamed_addr

declare i128 @__asm_mulss(i128, i128) local_unnamed_addr

declare i128 @__asm_movaps(i128) local_unnamed_addr

declare i128 @__asm_subss(i128, i32) local_unnamed_addr

declare i128 @__asm_divss(i128, i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_mulss.2(i128, i32) local_unnamed_addr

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
!35 = !{i64 4792}
!36 = !{i64 4822}
!37 = !{i64 4849}
!38 = !{i64 4879}
!39 = !{i64 4884}
!40 = !{i64 4890}
!41 = !{i64 4896}
!42 = !{i64 4900}
!43 = !{i64 4905}
!44 = !{i64 4910}
!45 = !{i64 4916}
!46 = !{i64 4922}
!47 = !{i64 4939}
!48 = !{i64 4944}
!49 = !{i64 4950}
!50 = !{i64 4956}
!51 = !{i64 4960}
!52 = !{i64 4965}
!53 = !{i64 4970}
!54 = !{i64 4976}
!55 = !{i64 4982}
!56 = !{i64 4999}
!57 = !{i64 5019}
!58 = !{i64 5046}
!59 = !{i64 5051}
!60 = !{i64 5054}
!61 = !{i64 5060}
!62 = !{i64 5066}
!63 = !{i64 5073}
!64 = !{i64 5078}
!65 = !{i64 5084}
!66 = !{i64 5090}
!67 = !{i64 5107}
!68 = !{i64 5127}
!69 = !{i64 5154}
!70 = !{i64 5159}
!71 = !{i64 5162}
!72 = !{i64 5168}
!73 = !{i64 5174}
!74 = !{i64 5178}
!75 = !{i64 5182}
!76 = !{i64 5187}
!77 = !{i64 5192}
!78 = !{i64 5198}
!79 = !{i64 5204}
!80 = !{i64 5221}
!81 = !{i64 5226}
!82 = !{i64 5230}
!83 = !{i64 5236}
!84 = !{i64 5241}
!85 = !{i64 5248}
!86 = !{i64 5262}
!87 = !{i64 5271}
!88 = !{i64 5273}
!89 = !{i64 5279}
!90 = !{i64 5280}
!91 = !{i64 5308}
!92 = !{i64 5340}
!93 = !{i64 5349}
!94 = !{i64 5354}
!95 = !{i64 5356}
!96 = !{i64 5385}
!97 = !{i64 5395}
!98 = !{i64 5426}
!99 = !{i64 5431}
!100 = !{i64 5435}
!101 = !{i64 5443}
!102 = !{i64 5437}
!103 = !{i64 5447}
!104 = !{i64 5477}
!105 = !{i64 5487}
!106 = !{i64 5519}
!107 = !{i64 5550}
!108 = !{i64 5567}
!109 = !{i64 5572}
!110 = !{i64 5579}
!111 = !{i64 5591}
!112 = !{i64 5672}
!113 = !{i64 5616}
!114 = !{i64 5620}
!115 = !{i64 5645}
!116 = !{i64 5650}
!117 = !{i64 5681}
!118 = !{i64 5691}
!119 = !{i64 5700}
!120 = !{i64 5702}
!121 = !{i64 5708}
!122 = !{i64 5709}
!123 = !{i64 5752}
!124 = !{i64 5761}
!125 = !{i64 5766}
!126 = !{i64 5768}
!127 = !{i64 5797}
!128 = !{i64 5807}
!129 = !{i64 5732}
!130 = !{i64 5815}
!131 = !{i64 5837}
!132 = !{i64 5940}
!133 = !{i64 5947}
!134 = !{i64 5864}
!135 = !{i64 5868}
!136 = !{i64 5871}
!137 = !{i64 5895}
!138 = !{i64 5903}
!139 = !{i64 5906}
!140 = !{i64 5907}
!141 = !{i64 5912}
!142 = !{i64 5914}
!143 = !{i64 5928}
!144 = !{i64 5956}
!145 = !{i64 5963}
!146 = !{i64 5964}
!147 = !{i64 6213}
!148 = !{i64 6216}
!149 = !{i64 5979}
!150 = !{i64 6188}
!151 = !{i64 6193}
!152 = !{i64 6195}
!153 = !{i64 6200}
!154 = !{i64 6028}
!155 = !{i64 6031}
!156 = !{i64 6035}
!157 = !{i64 6038}
!158 = !{i64 6073}
!159 = !{i64 6076}
!160 = !{i64 6088}
!161 = !{i64 6124}
!162 = !{i64 6126}
!163 = !{i64 6179}
!164 = !{i64 6181}
!165 = !{i64 6020}
!166 = !{i64 6065}
!167 = !{i64 6225}
!168 = !{i64 6226}
!169 = !{i64 6446}
!170 = !{i64 6451}
!171 = !{i64 6453}
!172 = !{i64 6458}
!173 = !{i64 6430}
!174 = !{i64 6433}
!175 = !{i64 6290}
!176 = !{i64 6293}
!177 = !{i64 6297}
!178 = !{i64 6300}
!179 = !{i64 6333}
!180 = !{i64 6336}
!181 = !{i64 6340}
!182 = !{i64 6376}
!183 = !{i64 6378}
!184 = !{i64 6421}
!185 = !{i64 6439}
!186 = !{i64 6278}
!187 = !{i64 6282}
!188 = !{i64 6318}
!189 = !{i64 6321}
!190 = !{i64 6325}
!191 = !{i64 6467}
!192 = !{i64 6468}
!193 = !{i64 6666}
!194 = !{i64 6673}
!195 = !{i64 6543}
!196 = !{i64 6514}
!197 = !{i64 6518}
!198 = !{i64 6521}
!199 = !{i64 6546}
!200 = !{i64 6548}
!201 = !{i64 6577}
!202 = !{i64 6599}
!203 = !{i64 6605}
!204 = !{i64 6629}
!205 = !{i64 6631}
!206 = !{i64 6653}
!207 = !{i64 6659}
!208 = !{i64 6682}
!209 = !{i64 6683}
!210 = !{i64 6701}
!211 = !{i64 6706}
!212 = !{i64 6711}
!213 = !{i64 6719}
!214 = !{i64 6723}
!215 = !{i64 6731}
!216 = !{i64 6735}
!217 = !{i64 6743}
!218 = !{i64 6746}
!219 = !{i64 6751}
!220 = !{i64 6759}
!221 = !{i64 6763}
!222 = !{i64 6767}
!223 = !{i64 6979}
!224 = !{i64 6986}
!225 = !{i64 6797}
!226 = !{i64 6801}
!227 = !{i64 6804}
!228 = !{i64 6806}
!229 = !{i64 6809}
!230 = !{i64 6813}
!231 = !{i64 6817}
!232 = !{i64 6820}
!233 = !{i64 6825}
!234 = !{i64 6833}
!235 = !{i64 6857}
!236 = !{i64 6861}
!237 = !{i64 6890}
!238 = !{i64 6912}
!239 = !{i64 6918}
!240 = !{i64 6942}
!241 = !{i64 6944}
!242 = !{i64 6966}
!243 = !{i64 6972}
!244 = !{i64 6995}
!245 = !{i64 7008}
