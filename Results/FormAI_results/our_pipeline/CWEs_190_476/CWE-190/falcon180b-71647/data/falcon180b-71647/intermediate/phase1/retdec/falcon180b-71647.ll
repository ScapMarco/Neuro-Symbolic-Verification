source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_2010 = constant [31 x i8] c"Error: Could not open file %s\0A\00"
@global_var_2030 = constant [44 x i8] c"Usage: %s <input_image> <output_ascii_art>\0A\00"
@global_var_205c = constant [3 x i8] c"wb\00"
@global_var_2060 = constant [43 x i8] c"Error: Could not open file %s for writing\0A\00"
@global_var_208b = constant [26 x i8] c"ASCII art representation:\00"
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

define void @function_1100(i64* %d) local_unnamed_addr {
dec_label_pc_1100:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1110(i64* %ptr) local_unnamed_addr {
dec_label_pc_1110:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1120(i32 %c) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1140(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1150(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1160() local_unnamed_addr {
dec_label_pc_1160:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1170(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1180(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1190(i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_11a0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define %_IO_FILE* @function_11b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define void @function_11c0(i32 %status) local_unnamed_addr {
dec_label_pc_11c0:
  call void @exit(i32 %status), !insn.addr !18
  ret void, !insn.addr !18
}

define i32 @function_11d0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 5194, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  %3 = icmp eq i8 %2, 0, !insn.addr !24
  %4 = icmp eq i1 %3, false, !insn.addr !25
  br i1 %4, label %dec_label_pc_12b8, label %dec_label_pc_128d, !insn.addr !25

dec_label_pc_128d:                                ; preds = %dec_label_pc_1280
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !26
  br i1 %6, label %dec_label_pc_12a7, label %dec_label_pc_129b, !insn.addr !27

dec_label_pc_129b:                                ; preds = %dec_label_pc_128d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !28
  %8 = inttoptr i64 %7 to i64*, !insn.addr !29
  call void @__cxa_finalize(i64* %8), !insn.addr !29
  br label %dec_label_pc_12a7, !insn.addr !29

dec_label_pc_12a7:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !30
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @print_ascii_art(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12c9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !35
  %storemerge6.reg2mem = alloca i32, !insn.addr !35
  %indvars.iv.reg2mem = alloca i64, !insn.addr !35
  %0 = trunc i64 %arg3 to i32, !insn.addr !36
  %1 = icmp sgt i32 %0, 0, !insn.addr !37
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !37
  br i1 %1, label %dec_label_pc_131a.preheader.lr.ph, label %dec_label_pc_1338, !insn.addr !37

dec_label_pc_131a.preheader.lr.ph:                ; preds = %dec_label_pc_12c9
  %2 = trunc i64 %arg2 to i32, !insn.addr !38
  %3 = icmp sgt i32 %2, 0, !insn.addr !39
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge6.reg2mem
  br label %dec_label_pc_131a.preheader

dec_label_pc_12f1:                                ; preds = %dec_label_pc_12f1, %dec_label_pc_12f1.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = trunc i64 %indvars.iv.reload to i32
  %5 = add i32 %14, %4, !insn.addr !40
  %6 = sext i32 %5 to i64, !insn.addr !41
  %7 = add i64 %6, %arg1, !insn.addr !42
  %8 = inttoptr i64 %7 to i8*, !insn.addr !43
  %9 = load i8, i8* %8, align 1, !insn.addr !43
  %10 = sext i8 %9 to i32, !insn.addr !44
  %11 = call i32 @putchar(i32 %10), !insn.addr !45
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !39
  br i1 %exitcond, label %dec_label_pc_1322, label %dec_label_pc_12f1, !insn.addr !39

dec_label_pc_1322:                                ; preds = %dec_label_pc_12f1, %dec_label_pc_131a.preheader
  %12 = call i32 @putchar(i32 10), !insn.addr !46
  %13 = add nuw nsw i32 %storemerge6.reload, 1, !insn.addr !47
  %exitcond8 = icmp eq i32 %13, %0
  store i32 %13, i32* %storemerge6.reg2mem, !insn.addr !37
  br i1 %exitcond8, label %dec_label_pc_1330.dec_label_pc_1338_crit_edge, label %dec_label_pc_131a.preheader, !insn.addr !37

dec_label_pc_131a.preheader:                      ; preds = %dec_label_pc_1322, %dec_label_pc_131a.preheader.lr.ph
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  br i1 %3, label %dec_label_pc_12f1.lr.ph, label %dec_label_pc_1322, !insn.addr !39

dec_label_pc_12f1.lr.ph:                          ; preds = %dec_label_pc_131a.preheader
  %14 = mul i32 %storemerge6.reload, %2, !insn.addr !48
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12f1

dec_label_pc_1330.dec_label_pc_1338_crit_edge:    ; preds = %dec_label_pc_1322
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1338

dec_label_pc_1338:                                ; preds = %dec_label_pc_1330.dec_label_pc_1338_crit_edge, %dec_label_pc_12c9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !49

; uselistorder directives
  uselistorder i32 %storemerge6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder label %dec_label_pc_1322, { 1, 0 }
  uselistorder label %dec_label_pc_12f1, { 1, 0 }
}

define i64 @read_image_data(i64 %arg1, i64* %arg2, i64* %arg3, i64* %arg4) local_unnamed_addr {
dec_label_pc_133c:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !50
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !50
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !51
  %3 = icmp eq i1 %2, false, !insn.addr !52
  br i1 %3, label %dec_label_pc_139e, label %dec_label_pc_1379, !insn.addr !52

dec_label_pc_1379:                                ; preds = %dec_label_pc_133c
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2010, i64 0, i64 0), i8* %0), !insn.addr !53
  call void @exit(i32 1), !insn.addr !54
  unreachable, !insn.addr !54

dec_label_pc_139e:                                ; preds = %dec_label_pc_133c
  %5 = ptrtoint i64* %arg4 to i64
  %6 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !55
  %7 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !56
  %8 = sext i32 %7 to i64, !insn.addr !56
  %9 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 0), !insn.addr !57
  %10 = call i64* @malloc(i32 %7), !insn.addr !58
  %11 = ptrtoint i64* %10 to i64, !insn.addr !58
  store i64 %11, i64* %arg2, align 8, !insn.addr !59
  %12 = inttoptr i64 %8 to i64*, !insn.addr !60
  %13 = call i32 @fread(i64* %12, i32 %7, i32 1, %_IO_FILE* %1), !insn.addr !60
  %14 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !61
  %15 = add nsw i64 %8, 18, !insn.addr !62
  %16 = inttoptr i64 %15 to i32*, !insn.addr !62
  %17 = load i32, i32* %16, align 4, !insn.addr !62
  %18 = bitcast i64* %arg3 to i32*, !insn.addr !63
  store i32 %17, i32* %18, align 4, !insn.addr !63
  %19 = add nsw i64 %8, 22, !insn.addr !64
  %20 = inttoptr i64 %19 to i32*, !insn.addr !64
  %21 = load i32, i32* %20, align 4, !insn.addr !64
  %22 = bitcast i64* %arg4 to i32*, !insn.addr !65
  store i32 %21, i32* %22, align 4, !insn.addr !65
  ret i64 %5, !insn.addr !66

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 4, 3, 2, 5 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_144a:
  %rax.0.reg2mem = alloca i64, !insn.addr !67
  %stack_var_-76.1.lcssa.reg2mem = alloca i32, !insn.addr !67
  %stack_var_-76.111.reg2mem = alloca i32, !insn.addr !67
  %storemerge13.reg2mem = alloca i32, !insn.addr !67
  %.reg2mem25 = alloca i32, !insn.addr !67
  %.reg2mem23 = alloca i32, !insn.addr !67
  %stack_var_-76.0.lcssa.reg2mem = alloca i32, !insn.addr !67
  %.reg2mem21 = alloca i32, !insn.addr !67
  %.reg2mem19 = alloca i32, !insn.addr !67
  %stack_var_-76.07.reg2mem = alloca i32, !insn.addr !67
  %storemerge69.reg2mem = alloca i32, !insn.addr !67
  %.reg2mem = alloca i32, !insn.addr !67
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-84 = alloca i32, align 4
  %stack_var_-80 = alloca i32, align 4
  %0 = trunc i64 %argc to i32, !insn.addr !68
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !69
  %2 = icmp eq i32 %0, 3, !insn.addr !70
  br i1 %2, label %dec_label_pc_149a, label %dec_label_pc_1472, !insn.addr !71

dec_label_pc_1472:                                ; preds = %dec_label_pc_144a
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_2030, i64 0, i64 0), i8** %argv), !insn.addr !72
  call void @exit(i32 1), !insn.addr !73
  unreachable, !insn.addr !73

dec_label_pc_149a:                                ; preds = %dec_label_pc_144a
  %4 = ptrtoint i8** %argv to i64, !insn.addr !74
  %5 = add i64 %4, 8, !insn.addr !75
  %6 = inttoptr i64 %5 to i64*, !insn.addr !75
  %7 = load i64, i64* %6, align 8, !insn.addr !75
  %8 = add i64 %4, 16, !insn.addr !76
  %9 = inttoptr i64 %8 to i64*, !insn.addr !76
  %10 = load i64, i64* %9, align 8, !insn.addr !76
  %11 = bitcast i32* %stack_var_-84 to i64*, !insn.addr !77
  %12 = bitcast i32* %stack_var_-80 to i64*, !insn.addr !77
  %13 = call i64 @read_image_data(i64 %7, i64* nonnull %stack_var_-56, i64* nonnull %11, i64* nonnull %12), !insn.addr !77
  %14 = load i32, i32* %stack_var_-84, align 4, !insn.addr !78
  %15 = load i32, i32* %stack_var_-80, align 4, !insn.addr !79
  %16 = mul i32 %15, %14, !insn.addr !80
  %17 = call i64* @malloc(i32 %16), !insn.addr !81
  %18 = ptrtoint i64* %17 to i64, !insn.addr !81
  %19 = load i32, i32* %stack_var_-80, align 4, !insn.addr !82
  %20 = icmp eq i32 %19, 0, !insn.addr !83
  store i32 0, i32* %stack_var_-76.1.lcssa.reg2mem, !insn.addr !83
  br i1 %20, label %dec_label_pc_155b, label %dec_label_pc_1547.preheader.lr.ph, !insn.addr !83

dec_label_pc_1547.preheader.lr.ph:                ; preds = %dec_label_pc_149a
  %.pre = load i32, i32* %stack_var_-84, align 4
  store i32 %19, i32* %.reg2mem23
  store i32 %.pre, i32* %.reg2mem25
  store i32 0, i32* %storemerge13.reg2mem
  store i32 0, i32* %stack_var_-76.111.reg2mem
  br label %dec_label_pc_1547.preheader

dec_label_pc_1501:                                ; preds = %dec_label_pc_1547.preheader, %dec_label_pc_1501
  %stack_var_-76.07.reload = load i32, i32* %stack_var_-76.07.reg2mem
  %storemerge69.reload = load i32, i32* %storemerge69.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %21 = load i64, i64* %stack_var_-56, align 8, !insn.addr !84
  %22 = mul i32 %.reload, %storemerge13.reload, !insn.addr !85
  %23 = add i32 %22, %storemerge69.reload, !insn.addr !86
  %24 = sext i32 %23 to i64, !insn.addr !87
  %25 = add i64 %21, %24, !insn.addr !88
  %26 = inttoptr i64 %25 to i32*, !insn.addr !89
  %27 = load i32, i32* %26, align 4, !insn.addr !89
  %28 = add i32 %stack_var_-76.07.reload, 1, !insn.addr !90
  %29 = sext i32 %stack_var_-76.07.reload to i64, !insn.addr !91
  %30 = add i64 %29, %18, !insn.addr !92
  %31 = trunc i32 %27 to i8, !insn.addr !93
  %32 = inttoptr i64 %30 to i8*, !insn.addr !93
  store i8 %31, i8* %32, align 1, !insn.addr !93
  %33 = add i32 %storemerge69.reload, 1, !insn.addr !94
  %34 = load i32, i32* %stack_var_-84, align 4, !insn.addr !95
  %35 = zext i32 %34 to i64, !insn.addr !95
  %36 = sext i32 %33 to i64, !insn.addr !96
  %37 = icmp slt i64 %36, %35, !insn.addr !96
  store i32 %34, i32* %.reg2mem, !insn.addr !96
  store i32 %33, i32* %storemerge69.reg2mem, !insn.addr !96
  store i32 %28, i32* %stack_var_-76.07.reg2mem, !insn.addr !96
  br i1 %37, label %dec_label_pc_1501, label %dec_label_pc_1547.dec_label_pc_154f_crit_edge, !insn.addr !96

dec_label_pc_1547.dec_label_pc_154f_crit_edge:    ; preds = %dec_label_pc_1501
  %.pre16 = load i32, i32* %stack_var_-80, align 4
  store i32 %.pre16, i32* %.reg2mem19
  store i32 %34, i32* %.reg2mem21
  store i32 %28, i32* %stack_var_-76.0.lcssa.reg2mem
  br label %dec_label_pc_154f

dec_label_pc_154f:                                ; preds = %dec_label_pc_1547.preheader, %dec_label_pc_1547.dec_label_pc_154f_crit_edge
  %stack_var_-76.0.lcssa.reload = load i32, i32* %stack_var_-76.0.lcssa.reg2mem
  %.reload22 = load i32, i32* %.reg2mem21
  %.reload20 = load i32, i32* %.reg2mem19, !insn.addr !82
  %38 = add i32 %storemerge13.reload, 1, !insn.addr !97
  %39 = zext i32 %.reload20 to i64, !insn.addr !82
  %40 = sext i32 %38 to i64, !insn.addr !83
  %41 = icmp slt i64 %40, %39, !insn.addr !83
  store i32 %.reload20, i32* %.reg2mem23, !insn.addr !83
  store i32 %.reload22, i32* %.reg2mem25, !insn.addr !83
  store i32 %38, i32* %storemerge13.reg2mem, !insn.addr !83
  store i32 %stack_var_-76.0.lcssa.reload, i32* %stack_var_-76.111.reg2mem, !insn.addr !83
  store i32 %stack_var_-76.0.lcssa.reload, i32* %stack_var_-76.1.lcssa.reg2mem, !insn.addr !83
  br i1 %41, label %dec_label_pc_1547.preheader, label %dec_label_pc_155b, !insn.addr !83

dec_label_pc_1547.preheader:                      ; preds = %dec_label_pc_1547.preheader.lr.ph, %dec_label_pc_154f
  %stack_var_-76.111.reload = load i32, i32* %stack_var_-76.111.reg2mem
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload26 = load i32, i32* %.reg2mem25, !insn.addr !95
  %.reload24 = load i32, i32* %.reg2mem23
  %42 = icmp eq i32 %.reload26, 0, !insn.addr !96
  store i32 %.reload26, i32* %.reg2mem, !insn.addr !96
  store i32 0, i32* %storemerge69.reg2mem, !insn.addr !96
  store i32 %stack_var_-76.111.reload, i32* %stack_var_-76.07.reg2mem, !insn.addr !96
  store i32 %.reload24, i32* %.reg2mem19, !insn.addr !96
  store i32 0, i32* %.reg2mem21, !insn.addr !96
  store i32 %stack_var_-76.111.reload, i32* %stack_var_-76.0.lcssa.reg2mem, !insn.addr !96
  br i1 %42, label %dec_label_pc_154f, label %dec_label_pc_1501, !insn.addr !96

dec_label_pc_155b:                                ; preds = %dec_label_pc_154f, %dec_label_pc_149a
  %43 = inttoptr i64 %10 to i8*, !insn.addr !98
  %44 = call %_IO_FILE* @fopen(i8* %43, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_205c, i64 0, i64 0)), !insn.addr !99
  %45 = icmp eq %_IO_FILE* %44, null, !insn.addr !100
  %46 = icmp eq i1 %45, false, !insn.addr !101
  br i1 %46, label %dec_label_pc_15a1, label %dec_label_pc_157c, !insn.addr !101

dec_label_pc_157c:                                ; preds = %dec_label_pc_155b
  %47 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2060, i64 0, i64 0), i8* %43), !insn.addr !102
  call void @exit(i32 1), !insn.addr !103
  unreachable, !insn.addr !103

dec_label_pc_15a1:                                ; preds = %dec_label_pc_155b
  %stack_var_-76.1.lcssa.reload = load i32, i32* %stack_var_-76.1.lcssa.reg2mem
  %48 = call i32 @fwrite(i64* %17, i32 %stack_var_-76.1.lcssa.reload, i32 1, %_IO_FILE* %44), !insn.addr !104
  %49 = call i32 @fclose(%_IO_FILE* %44), !insn.addr !105
  %50 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_208b, i64 0, i64 0)), !insn.addr !106
  %51 = load i32, i32* %stack_var_-80, align 4, !insn.addr !107
  %52 = zext i32 %51 to i64, !insn.addr !107
  %53 = load i32, i32* %stack_var_-84, align 4, !insn.addr !108
  %54 = zext i32 %53 to i64, !insn.addr !109
  %55 = call i64 @print_ascii_art(i64 %18, i64 %54, i64 %52), !insn.addr !110
  %56 = load i64, i64* %stack_var_-56, align 8, !insn.addr !111
  %57 = inttoptr i64 %56 to i64*, !insn.addr !112
  call void @free(i64* %57), !insn.addr !112
  call void @free(i64* %17), !insn.addr !113
  %58 = call i64 @__readfsqword(i64 40), !insn.addr !114
  %59 = icmp eq i64 %1, %58, !insn.addr !114
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !115
  br i1 %59, label %dec_label_pc_161f, label %dec_label_pc_161a, !insn.addr !115

dec_label_pc_161a:                                ; preds = %dec_label_pc_15a1
  call void @__stack_chk_fail(), !insn.addr !116
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !116
  br label %dec_label_pc_161f, !insn.addr !116

dec_label_pc_161f:                                ; preds = %dec_label_pc_161a, %dec_label_pc_15a1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !117

; uselistorder directives
  uselistorder %_IO_FILE* %44, { 1, 0, 2 }
  uselistorder i32 %.reload26, { 1, 0 }
  uselistorder i32 %storemerge13.reload, { 1, 0 }
  uselistorder i32 %stack_var_-76.111.reload, { 1, 0 }
  uselistorder i32 %storemerge69.reload, { 1, 0 }
  uselistorder i32 %stack_var_-76.07.reload, { 1, 0 }
  uselistorder i64 %18, { 1, 0 }
  uselistorder i32* %stack_var_-80, { 3, 0, 1, 2, 4 }
  uselistorder i32* %stack_var_-84, { 3, 2, 0, 1, 4 }
  uselistorder i64* %stack_var_-56, { 1, 2, 0 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge69.reg2mem, { 1, 2, 0 }
  uselistorder i32* %stack_var_-76.07.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem19, { 1, 0, 2 }
  uselistorder i32* %.reg2mem21, { 1, 0, 2 }
  uselistorder i32* %stack_var_-76.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 0, { 3, 4, 6, 1, 2, 0, 7, 10, 11, 12, 5, 8, 9 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder void (i32)* @exit, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 2, 0, 3 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 2, 1, 18, 4, 3, 19, 17 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1547.preheader, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1624:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !118

; uselistorder directives
  uselistorder i32 1, { 1, 19, 20, 29, 28, 18, 21, 24, 25, 26, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 22, 23, 30, 16, 15, 14, 0, 27, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!6 = !{i64 4356}
!7 = !{i64 4372}
!8 = !{i64 4388}
!9 = !{i64 4404}
!10 = !{i64 4420}
!11 = !{i64 4436}
!12 = !{i64 4452}
!13 = !{i64 4468}
!14 = !{i64 4484}
!15 = !{i64 4500}
!16 = !{i64 4516}
!17 = !{i64 4532}
!18 = !{i64 4548}
!19 = !{i64 4564}
!20 = !{i64 4607}
!21 = !{i64 4613}
!22 = !{i64 4664}
!23 = !{i64 4728}
!24 = !{i64 4740}
!25 = !{i64 4747}
!26 = !{i64 4750}
!27 = !{i64 4761}
!28 = !{i64 4763}
!29 = !{i64 4770}
!30 = !{i64 4775}
!31 = !{i64 4780}
!32 = !{i64 4788}
!33 = !{i64 4792}
!34 = !{i64 4804}
!35 = !{i64 4809}
!36 = !{i64 4915}
!37 = !{i64 4918}
!38 = !{i64 4893}
!39 = !{i64 4896}
!40 = !{i64 4861}
!41 = !{i64 4863}
!42 = !{i64 4870}
!43 = !{i64 4873}
!44 = !{i64 4879}
!45 = !{i64 4881}
!46 = !{i64 4903}
!47 = !{i64 4908}
!48 = !{i64 4852}
!49 = !{i64 4923}
!50 = !{i64 4969}
!51 = !{i64 4978}
!52 = !{i64 4983}
!53 = !{i64 5007}
!54 = !{i64 5017}
!55 = !{i64 5039}
!56 = !{i64 5051}
!57 = !{i64 5077}
!58 = !{i64 5089}
!59 = !{i64 5101}
!60 = !{i64 5130}
!61 = !{i64 5142}
!62 = !{i64 5169}
!63 = !{i64 5176}
!64 = !{i64 5182}
!65 = !{i64 5189}
!66 = !{i64 5193}
!67 = !{i64 5194}
!68 = !{i64 5206}
!69 = !{i64 5213}
!70 = !{i64 5228}
!71 = !{i64 5232}
!72 = !{i64 5259}
!73 = !{i64 5269}
!74 = !{i64 5274}
!75 = !{i64 5278}
!76 = !{i64 5290}
!77 = !{i64 5317}
!78 = !{i64 5322}
!79 = !{i64 5325}
!80 = !{i64 5328}
!81 = !{i64 5336}
!82 = !{i64 5459}
!83 = !{i64 5465}
!84 = !{i64 5377}
!85 = !{i64 5384}
!86 = !{i64 5393}
!87 = !{i64 5395}
!88 = !{i64 5397}
!89 = !{i64 5400}
!90 = !{i64 5422}
!91 = !{i64 5428}
!92 = !{i64 5435}
!93 = !{i64 5441}
!94 = !{i64 5443}
!95 = !{i64 5447}
!96 = !{i64 5453}
!97 = !{i64 5455}
!98 = !{i64 5294}
!99 = !{i64 5484}
!100 = !{i64 5493}
!101 = !{i64 5498}
!102 = !{i64 5522}
!103 = !{i64 5532}
!104 = !{i64 5562}
!105 = !{i64 5574}
!106 = !{i64 5589}
!107 = !{i64 5594}
!108 = !{i64 5597}
!109 = !{i64 5604}
!110 = !{i64 5609}
!111 = !{i64 5614}
!112 = !{i64 5621}
!113 = !{i64 5633}
!114 = !{i64 5647}
!115 = !{i64 5656}
!116 = !{i64 5658}
!117 = !{i64 5664}
!118 = !{i64 5680}
