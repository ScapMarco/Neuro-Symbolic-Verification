source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [23 x i8] c"Error opening file %s\0A\00"
@global_var_2028 = constant [40 x i8] c"Error: file %s is not a valid BMP file\0A\00"
@global_var_2050 = constant [3 x i8] c"wb\00"
@global_var_2068 = local_unnamed_addr constant i64 4638707616191610880
@global_var_2070 = local_unnamed_addr constant i64 4643263992377114624
@global_var_2078 = local_unnamed_addr constant i64 4643176031446892544
@global_var_2053 = constant [10 x i8] c"input.bmp\00"
@global_var_2080 = local_unnamed_addr constant i64 4609434218613702656
@global_var_205d = constant [11 x i8] c"output.bmp\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define i32 @function_1100(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define %_IO_FILE* @function_1120(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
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
  %3 = call i32 @__libc_start_main(i64 6839, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16400, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !19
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @load_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %0 = alloca i32
  %1 = alloca i8
  %rax.1.reg2mem = alloca i64, !insn.addr !30
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %4 = load i8, i8* %1
  %stack_var_-72 = alloca i64, align 8
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %6 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %7 = call %_IO_FILE* @fopen(i8* %6, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !33
  %9 = icmp eq i1 %8, false, !insn.addr !34
  br i1 %9, label %dec_label_pc_1295, label %dec_label_pc_1269, !insn.addr !34

dec_label_pc_1269:                                ; preds = %dec_label_pc_1229
  %10 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !35
  %11 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %10, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_200b, i64 0, i64 0), i8* %6), !insn.addr !36
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_1393, !insn.addr !37

dec_label_pc_1295:                                ; preds = %dec_label_pc_1229
  %12 = call i32 @fread(i64* nonnull %stack_var_-72, i32 1, i32 54, %_IO_FILE* %7), !insn.addr !38
  %13 = load i64, i64* %stack_var_-72, align 8, !insn.addr !39
  %14 = trunc i64 %13 to i8, !insn.addr !39
  %15 = icmp eq i8 %14, 66, !insn.addr !40
  %16 = icmp eq i8 %4, 77, !insn.addr !41
  %or.cond = icmp eq i1 %16, %15
  br i1 %or.cond, label %dec_label_pc_12fa, label %dec_label_pc_12c2, !insn.addr !42

dec_label_pc_12c2:                                ; preds = %dec_label_pc_1295
  %17 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !43
  %18 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %17, i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_2028, i64 0, i64 0), i8* %6), !insn.addr !44
  %19 = call i32 @fclose(%_IO_FILE* %7), !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1393, !insn.addr !46

dec_label_pc_12fa:                                ; preds = %dec_label_pc_1295
  %20 = call i64* @malloc(i32 16), !insn.addr !47
  %21 = ptrtoint i64* %20 to i64, !insn.addr !47
  %22 = mul i32 %2, 3, !insn.addr !48
  %23 = mul i32 %22, %3, !insn.addr !49
  %24 = call i64* @malloc(i32 %23), !insn.addr !50
  %25 = ptrtoint i64* %24 to i64, !insn.addr !50
  store i64 %25, i64* %20, align 8, !insn.addr !51
  %26 = add i64 %21, 8, !insn.addr !52
  %27 = inttoptr i64 %26 to i32*, !insn.addr !52
  %28 = add i64 %21, 12, !insn.addr !53
  %29 = inttoptr i64 %28 to i32*, !insn.addr !53
  %30 = load i64, i64* %20, align 8, !insn.addr !54
  %31 = inttoptr i64 %30 to i64*, !insn.addr !55
  %32 = call i32 @fread(i64* %31, i32 1, i32 %23, %_IO_FILE* %7), !insn.addr !55
  %33 = call i32 @fclose(%_IO_FILE* %7), !insn.addr !56
  store i64 %21, i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1393, !insn.addr !57

dec_label_pc_1393:                                ; preds = %dec_label_pc_12fa, %dec_label_pc_12c2, %dec_label_pc_1269
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %34 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %35 = icmp eq i64 %5, %34, !insn.addr !58
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !59
  br i1 %35, label %dec_label_pc_13a7, label %dec_label_pc_13a2, !insn.addr !59

dec_label_pc_13a2:                                ; preds = %dec_label_pc_1393
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !60
  br label %dec_label_pc_13a7, !insn.addr !60

dec_label_pc_13a7:                                ; preds = %dec_label_pc_13a2, %dec_label_pc_1393
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !61

; uselistorder directives
  uselistorder %_IO_FILE* %7, { 2, 1, 0, 3, 4 }
  uselistorder i8* %6, { 1, 0, 2 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* %0, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
}

define i64 @save_image(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %stack_var_-72 = alloca i8, align 1
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %1 = inttoptr i64 %arg2 to i8*, !insn.addr !64
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !64
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !65
  %4 = icmp eq i1 %3, false, !insn.addr !66
  br i1 %4, label %dec_label_pc_1414, label %dec_label_pc_13ed, !insn.addr !66

dec_label_pc_13ed:                                ; preds = %dec_label_pc_13a9
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !67
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_200b, i64 0, i64 0), i8* %1), !insn.addr !68
  br label %dec_label_pc_155a, !insn.addr !69

dec_label_pc_1414:                                ; preds = %dec_label_pc_13a9
  store i8 66, i8* %stack_var_-72, align 1, !insn.addr !70
  %7 = bitcast i8* %stack_var_-72 to i64*, !insn.addr !71
  %8 = call i32 @fwrite(i64* nonnull %7, i32 1, i32 54, %_IO_FILE* %2), !insn.addr !71
  %9 = add i64 %arg1, 8, !insn.addr !72
  %10 = inttoptr i64 %9 to i32*, !insn.addr !72
  %11 = load i32, i32* %10, align 4, !insn.addr !72
  %12 = add i64 %arg1, 12, !insn.addr !73
  %13 = inttoptr i64 %12 to i32*, !insn.addr !73
  %14 = load i32, i32* %13, align 4, !insn.addr !73
  %15 = mul i32 %11, 3, !insn.addr !74
  %16 = mul i32 %15, %14, !insn.addr !75
  %17 = call i32 @fwrite(i64* nonnull %7, i32 1, i32 %16, %_IO_FILE* %2), !insn.addr !76
  %18 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !77
  br label %dec_label_pc_155a, !insn.addr !77

dec_label_pc_155a:                                ; preds = %dec_label_pc_1414, %dec_label_pc_13ed
  %19 = call i64 @__readfsqword(i64 40), !insn.addr !78
  %20 = icmp eq i64 %0, %19, !insn.addr !78
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !79
  br i1 %20, label %dec_label_pc_156e, label %dec_label_pc_1569, !insn.addr !79

dec_label_pc_1569:                                ; preds = %dec_label_pc_155a
  call void @__stack_chk_fail(), !insn.addr !80
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !80
  br label %dec_label_pc_156e, !insn.addr !80

dec_label_pc_156e:                                ; preds = %dec_label_pc_1569, %dec_label_pc_155a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !81

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 1, 0, 2, 3 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i8 66, { 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 2, 1, 0, 3 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @flip_image_horizontal(i64 %arg1) local_unnamed_addr {
dec_label_pc_1570:
  %.lcssa.reg2mem = alloca i64, !insn.addr !82
  %storemerge4.reg2mem = alloca i32, !insn.addr !82
  %.reg2mem18 = alloca i32, !insn.addr !82
  %.reg2mem16 = alloca i32, !insn.addr !82
  %.reg2mem14 = alloca i32, !insn.addr !82
  %.reg2mem12 = alloca i32, !insn.addr !82
  %storemerge12.reg2mem = alloca i32, !insn.addr !82
  %storemerge1.neg3.reg2mem = alloca i32, !insn.addr !82
  %.reg2mem = alloca i32, !insn.addr !82
  %0 = add i64 %arg1, 12, !insn.addr !83
  %1 = inttoptr i64 %0 to i32*, !insn.addr !83
  %2 = load i32, i32* %1, align 4, !insn.addr !83
  %3 = icmp eq i32 %2, 0, !insn.addr !84
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !84
  br i1 %3, label %dec_label_pc_1665, label %dec_label_pc_1638.preheader.lr.ph, !insn.addr !84

dec_label_pc_1638.preheader.lr.ph:                ; preds = %dec_label_pc_1570
  %4 = add i64 %arg1, 8, !insn.addr !85
  %5 = inttoptr i64 %4 to i32*, !insn.addr !85
  %6 = add i64 %arg1, -1
  %.pre = load i32, i32* %5, align 4
  store i32 %2, i32* %.reg2mem16
  store i32 %.pre, i32* %.reg2mem18
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_1638.preheader

dec_label_pc_1594:                                ; preds = %dec_label_pc_1638.preheader, %dec_label_pc_1594
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %storemerge1.neg3.reload = load i32, i32* %storemerge1.neg3.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %7 = mul i32 %.reload, %storemerge4.reload, !insn.addr !86
  %8 = add i32 %storemerge12.reload, %7, !insn.addr !87
  %9 = sext i32 %8 to i64, !insn.addr !88
  %10 = add i64 %9, %arg1, !insn.addr !89
  %11 = inttoptr i64 %10 to i8*, !insn.addr !90
  %12 = load i8, i8* %11, align 1, !insn.addr !90
  %13 = add i32 %storemerge1.neg3.reload, %.reload, !insn.addr !91
  %14 = add i32 %13, %7, !insn.addr !92
  %15 = sext i32 %14 to i64, !insn.addr !93
  %16 = add i64 %6, %15, !insn.addr !94
  %17 = inttoptr i64 %16 to i8*, !insn.addr !95
  %18 = load i8, i8* %17, align 1, !insn.addr !95
  store i8 %18, i8* %11, align 1, !insn.addr !96
  %19 = load i32, i32* %5, align 4, !insn.addr !97
  %20 = mul i32 %19, %storemerge4.reload, !insn.addr !98
  %21 = add i32 %19, %storemerge1.neg3.reload, !insn.addr !99
  %22 = add i32 %21, %20, !insn.addr !100
  %23 = sext i32 %22 to i64, !insn.addr !101
  %24 = add i64 %6, %23, !insn.addr !102
  %25 = inttoptr i64 %24 to i8*, !insn.addr !103
  store i8 %12, i8* %25, align 1, !insn.addr !103
  %26 = add i32 %storemerge12.reload, 1, !insn.addr !104
  %27 = sub i32 0, %storemerge12.reload
  %28 = sub i32 %27, 1
  %29 = load i32, i32* %5, align 4, !insn.addr !85
  %30 = icmp slt i32 %29, 0
  %31 = zext i1 %30 to i32, !insn.addr !105
  %32 = add i32 %29, %31, !insn.addr !106
  %33 = ashr i32 %32, 1, !insn.addr !107
  %34 = zext i32 %33 to i64, !insn.addr !107
  %35 = sext i32 %26 to i64, !insn.addr !108
  %36 = icmp slt i64 %35, %34, !insn.addr !108
  store i32 %29, i32* %.reg2mem, !insn.addr !108
  store i32 %28, i32* %storemerge1.neg3.reg2mem, !insn.addr !108
  store i32 %26, i32* %storemerge12.reg2mem, !insn.addr !108
  br i1 %36, label %dec_label_pc_1594, label %dec_label_pc_1638.dec_label_pc_1651_crit_edge, !insn.addr !108

dec_label_pc_1638.dec_label_pc_1651_crit_edge:    ; preds = %dec_label_pc_1594
  %.pre7 = load i32, i32* %1, align 4
  store i32 %.pre7, i32* %.reg2mem12
  store i32 %29, i32* %.reg2mem14
  br label %dec_label_pc_1651

dec_label_pc_1651:                                ; preds = %dec_label_pc_1638.dec_label_pc_1651_crit_edge, %dec_label_pc_1638.preheader
  %.reload15 = load i32, i32* %.reg2mem14
  %.reload13 = load i32, i32* %.reg2mem12, !insn.addr !83
  %37 = add i32 %storemerge4.reload, 1, !insn.addr !109
  %38 = zext i32 %.reload13 to i64, !insn.addr !83
  %39 = sext i32 %37 to i64, !insn.addr !84
  %40 = icmp slt i64 %39, %38, !insn.addr !84
  store i32 %.reload13, i32* %.reg2mem16, !insn.addr !84
  store i32 %.reload15, i32* %.reg2mem18, !insn.addr !84
  store i32 %37, i32* %storemerge4.reg2mem, !insn.addr !84
  store i64 %38, i64* %.lcssa.reg2mem, !insn.addr !84
  br i1 %40, label %dec_label_pc_1638.preheader, label %dec_label_pc_1665, !insn.addr !84

dec_label_pc_1638.preheader:                      ; preds = %dec_label_pc_1638.preheader.lr.ph, %dec_label_pc_1651
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload19 = load i32, i32* %.reg2mem18, !insn.addr !85
  %.reload17 = load i32, i32* %.reg2mem16
  %41 = icmp slt i32 %.reload19, 0
  %42 = zext i1 %41 to i32, !insn.addr !105
  %43 = add i32 %.reload19, %42, !insn.addr !106
  %44 = icmp ugt i32 %43, 1, !insn.addr !108
  store i32 %.reload19, i32* %.reg2mem, !insn.addr !108
  store i32 0, i32* %storemerge1.neg3.reg2mem, !insn.addr !108
  store i32 0, i32* %storemerge12.reg2mem, !insn.addr !108
  store i32 %.reload17, i32* %.reg2mem12, !insn.addr !108
  store i32 %.reload19, i32* %.reg2mem14, !insn.addr !108
  br i1 %44, label %dec_label_pc_1594, label %dec_label_pc_1651, !insn.addr !108

dec_label_pc_1665:                                ; preds = %dec_label_pc_1651, %dec_label_pc_1570
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !110

; uselistorder directives
  uselistorder i32 %.reload19, { 3, 2, 1, 0 }
  uselistorder i32 %storemerge4.reload, { 1, 2, 0 }
  uselistorder i32 %.reload, { 1, 0 }
  uselistorder i32 %storemerge1.neg3.reload, { 1, 0 }
  uselistorder i32 %storemerge12.reload, { 2, 0, 1 }
  uselistorder i32* %5, { 2, 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge1.neg3.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem12, { 1, 0, 2 }
  uselistorder i32* %.reg2mem14, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1638.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1651, { 1, 0 }
}

define i64 @flip_image_vertical(i64 %arg1) local_unnamed_addr {
dec_label_pc_1669:
  %.lcssa.reg2mem = alloca i64, !insn.addr !111
  %storemerge3.reg2mem = alloca i32, !insn.addr !111
  %.reg2mem20 = alloca i32, !insn.addr !111
  %.reg2mem18 = alloca i32, !insn.addr !111
  %.reg2mem16 = alloca i32, !insn.addr !111
  %.reg2mem14 = alloca i32, !insn.addr !111
  %storemerge12.reg2mem = alloca i32, !insn.addr !111
  %.reg2mem12 = alloca i32, !insn.addr !111
  %.reg2mem = alloca i32, !insn.addr !111
  %0 = add i64 %arg1, 12, !insn.addr !112
  %1 = inttoptr i64 %0 to i32*, !insn.addr !112
  %2 = load i32, i32* %1, align 4, !insn.addr !112
  %3 = icmp slt i32 %2, 0
  %4 = zext i1 %3 to i32, !insn.addr !113
  %5 = add i32 %2, %4, !insn.addr !114
  %6 = icmp ult i32 %5, 2, !insn.addr !115
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !115
  br i1 %6, label %dec_label_pc_175c, label %dec_label_pc_172f.preheader.lr.ph, !insn.addr !115

dec_label_pc_172f.preheader.lr.ph:                ; preds = %dec_label_pc_1669
  %7 = add i64 %arg1, 8, !insn.addr !116
  %8 = inttoptr i64 %7 to i32*, !insn.addr !116
  %.pre = load i32, i32* %8, align 4
  store i32 %2, i32* %.reg2mem18
  store i32 %.pre, i32* %.reg2mem20
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_172f.preheader

dec_label_pc_168d:                                ; preds = %dec_label_pc_168d, %dec_label_pc_168d.lr.ph
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload13 = load i32, i32* %.reg2mem12
  %.reload = load i32, i32* %.reg2mem, !insn.addr !117
  %9 = mul i32 %.reload13, %storemerge3.reload, !insn.addr !118
  %10 = add i32 %9, %storemerge12.reload, !insn.addr !119
  %11 = sext i32 %10 to i64, !insn.addr !120
  %12 = add i64 %11, %arg1, !insn.addr !121
  %13 = inttoptr i64 %12 to i8*, !insn.addr !122
  %14 = load i8, i8* %13, align 1, !insn.addr !122
  %15 = add i32 %.reload, %45, !insn.addr !123
  %16 = mul i32 %15, %.reload13, !insn.addr !124
  %17 = add i32 %16, %storemerge12.reload, !insn.addr !125
  %18 = sext i32 %17 to i64, !insn.addr !126
  %19 = add i64 %18, %arg1, !insn.addr !127
  %20 = inttoptr i64 %19 to i8*, !insn.addr !128
  %21 = load i8, i8* %20, align 1, !insn.addr !128
  store i8 %21, i8* %13, align 1, !insn.addr !129
  %22 = load i32, i32* %1, align 4, !insn.addr !130
  %23 = add i32 %22, %45, !insn.addr !131
  %24 = load i32, i32* %8, align 4, !insn.addr !132
  %25 = mul i32 %23, %24, !insn.addr !133
  %26 = add i32 %25, %storemerge12.reload, !insn.addr !134
  %27 = sext i32 %26 to i64, !insn.addr !135
  %28 = add i64 %27, %arg1, !insn.addr !136
  %29 = inttoptr i64 %28 to i8*, !insn.addr !137
  store i8 %14, i8* %29, align 1, !insn.addr !137
  %30 = add i32 %storemerge12.reload, 1, !insn.addr !138
  %31 = load i32, i32* %8, align 4, !insn.addr !116
  %32 = zext i32 %31 to i64, !insn.addr !116
  %33 = sext i32 %30 to i64, !insn.addr !139
  %34 = icmp slt i64 %33, %32, !insn.addr !139
  %.pre6 = load i32, i32* %1, align 4
  store i32 %.pre6, i32* %.reg2mem, !insn.addr !139
  store i32 %31, i32* %.reg2mem12, !insn.addr !139
  store i32 %30, i32* %storemerge12.reg2mem, !insn.addr !139
  store i32 %.pre6, i32* %.reg2mem14, !insn.addr !139
  store i32 %31, i32* %.reg2mem16, !insn.addr !139
  br i1 %34, label %dec_label_pc_168d, label %dec_label_pc_173f, !insn.addr !139

dec_label_pc_173f:                                ; preds = %dec_label_pc_168d, %dec_label_pc_172f.preheader
  %.reload17 = load i32, i32* %.reg2mem16
  %.reload15 = load i32, i32* %.reg2mem14, !insn.addr !112
  %35 = add i32 %storemerge3.reload, 1, !insn.addr !140
  %36 = icmp slt i32 %.reload15, 0
  %37 = zext i1 %36 to i32, !insn.addr !113
  %38 = add i32 %.reload15, %37, !insn.addr !114
  %39 = ashr i32 %38, 1, !insn.addr !141
  %40 = zext i32 %39 to i64, !insn.addr !141
  %41 = sext i32 %35 to i64, !insn.addr !115
  %42 = icmp slt i64 %41, %40, !insn.addr !115
  store i32 %.reload15, i32* %.reg2mem18, !insn.addr !115
  store i32 %.reload17, i32* %.reg2mem20, !insn.addr !115
  store i32 %35, i32* %storemerge3.reg2mem, !insn.addr !115
  store i64 %40, i64* %.lcssa.reg2mem, !insn.addr !115
  br i1 %42, label %dec_label_pc_172f.preheader, label %dec_label_pc_175c, !insn.addr !115

dec_label_pc_172f.preheader:                      ; preds = %dec_label_pc_172f.preheader.lr.ph, %dec_label_pc_173f
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload21 = load i32, i32* %.reg2mem20, !insn.addr !116
  %.reload19 = load i32, i32* %.reg2mem18
  %43 = icmp eq i32 %.reload21, 0, !insn.addr !139
  store i32 %.reload19, i32* %.reg2mem14, !insn.addr !139
  store i32 0, i32* %.reg2mem16, !insn.addr !139
  br i1 %43, label %dec_label_pc_173f, label %dec_label_pc_168d.lr.ph, !insn.addr !139

dec_label_pc_168d.lr.ph:                          ; preds = %dec_label_pc_172f.preheader
  %44 = sub i32 0, %storemerge3.reload
  %45 = sub i32 %44, 1
  store i32 %.reload19, i32* %.reg2mem
  store i32 %.reload21, i32* %.reg2mem12
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_168d

dec_label_pc_175c:                                ; preds = %dec_label_pc_173f, %dec_label_pc_1669
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !142

; uselistorder directives
  uselistorder i32 %.reload21, { 1, 0 }
  uselistorder i32 %storemerge3.reload, { 2, 1, 0 }
  uselistorder i32 %.reload15, { 0, 2, 1 }
  uselistorder i32 %storemerge12.reload, { 2, 3, 0, 1 }
  uselistorder i32* %8, { 2, 1, 0 }
  uselistorder i32* %1, { 0, 2, 1 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem12, { 2, 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem14, { 2, 0, 1 }
  uselistorder i32* %.reg2mem16, { 2, 0, 1 }
  uselistorder label %dec_label_pc_172f.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_173f, { 1, 0 }
  uselistorder label %dec_label_pc_168d, { 1, 0 }
}

define i64 @change_brightness(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1760:
  %.lcssa.reg2mem = alloca i64, !insn.addr !143
  %rdi.15.reg2mem = alloca i64, !insn.addr !143
  %storemerge6.reg2mem = alloca i32, !insn.addr !143
  %.reg2mem24 = alloca i32, !insn.addr !143
  %.reg2mem22 = alloca i32, !insn.addr !143
  %rdi.0.lcssa.reg2mem = alloca i64, !insn.addr !143
  %.reg2mem20 = alloca i32, !insn.addr !143
  %.reg2mem18 = alloca i32, !insn.addr !143
  %rdi.03.reg2mem = alloca i64, !insn.addr !143
  %storemerge24.reg2mem = alloca i32, !insn.addr !143
  %.reg2mem = alloca i32, !insn.addr !143
  %0 = add i64 %arg1, 12, !insn.addr !144
  %1 = inttoptr i64 %0 to i32*, !insn.addr !144
  %2 = load i32, i32* %1, align 4, !insn.addr !144
  %3 = icmp eq i32 %2, 0, !insn.addr !145
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !145
  br i1 %3, label %dec_label_pc_18c4, label %dec_label_pc_18a0.preheader.lr.ph, !insn.addr !145

dec_label_pc_18a0.preheader.lr.ph:                ; preds = %dec_label_pc_1760
  %4 = add i64 %arg1, 8, !insn.addr !146
  %5 = inttoptr i64 %4 to i32*, !insn.addr !146
  %6 = trunc i64 %arg2 to i8
  %.pre = load i32, i32* %5, align 4
  store i32 %2, i32* %.reg2mem22
  store i32 %.pre, i32* %.reg2mem24
  store i32 0, i32* %storemerge6.reg2mem
  store i64 %arg1, i64* %rdi.15.reg2mem
  br label %dec_label_pc_18a0.preheader

dec_label_pc_1787:                                ; preds = %dec_label_pc_18a0.preheader, %dec_label_pc_1787
  %rdi.03.reload = load i64, i64* %rdi.03.reg2mem
  %storemerge24.reload = load i32, i32* %storemerge24.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %7 = mul i32 %.reload, %storemerge6.reload, !insn.addr !147
  %8 = mul i32 %storemerge24.reload, 3, !insn.addr !148
  %9 = add i32 %8, %7, !insn.addr !149
  %10 = sext i32 %9 to i64, !insn.addr !150
  %11 = add i64 %rdi.03.reload, %10, !insn.addr !151
  %12 = inttoptr i64 %11 to i8*, !insn.addr !152
  %13 = load i8, i8* %12, align 1, !insn.addr !152
  %14 = zext i8 %13 to i64, !insn.addr !152
  %15 = add nsw i64 %14, %10, !insn.addr !153
  %16 = add i8 %13, %6, !insn.addr !154
  %17 = inttoptr i64 %15 to i8*, !insn.addr !154
  store i8 %16, i8* %17, align 1, !insn.addr !154
  %18 = load i32, i32* %5, align 4, !insn.addr !155
  %19 = mul i32 %18, %storemerge6.reload, !insn.addr !156
  %20 = add i32 %19, %8, !insn.addr !157
  %21 = sext i32 %20 to i64, !insn.addr !158
  %22 = add nsw i64 %21, 1, !insn.addr !159
  %23 = add nsw i64 %22, %14, !insn.addr !160
  %24 = inttoptr i64 %23 to i8*, !insn.addr !161
  %25 = load i8, i8* %24, align 1, !insn.addr !161
  %26 = zext i8 %25 to i64, !insn.addr !161
  %27 = add nsw i64 %22, %26, !insn.addr !162
  %28 = add i8 %25, %6, !insn.addr !163
  %29 = inttoptr i64 %27 to i8*, !insn.addr !163
  store i8 %28, i8* %29, align 1, !insn.addr !163
  %30 = load i32, i32* %5, align 4, !insn.addr !164
  %31 = mul i32 %30, %storemerge6.reload, !insn.addr !165
  %32 = add i32 %31, %8, !insn.addr !166
  %33 = sext i32 %32 to i64, !insn.addr !167
  %34 = add nsw i64 %33, 2, !insn.addr !168
  %35 = add nsw i64 %34, %26, !insn.addr !169
  %36 = inttoptr i64 %35 to i8*, !insn.addr !170
  %37 = load i8, i8* %36, align 1, !insn.addr !170
  %38 = zext i8 %37 to i64, !insn.addr !170
  %39 = add nsw i64 %34, %38, !insn.addr !171
  %40 = add i8 %37, %6, !insn.addr !172
  %41 = inttoptr i64 %39 to i8*, !insn.addr !172
  store i8 %40, i8* %41, align 1, !insn.addr !172
  %42 = add i32 %storemerge24.reload, 1, !insn.addr !173
  %43 = load i32, i32* %5, align 4, !insn.addr !146
  %44 = zext i32 %43 to i64, !insn.addr !146
  %45 = sext i32 %42 to i64, !insn.addr !174
  %46 = icmp slt i64 %45, %44, !insn.addr !174
  store i32 %43, i32* %.reg2mem, !insn.addr !174
  store i32 %42, i32* %storemerge24.reg2mem, !insn.addr !174
  store i64 %38, i64* %rdi.03.reg2mem, !insn.addr !174
  br i1 %46, label %dec_label_pc_1787, label %dec_label_pc_18a0.dec_label_pc_18b0_crit_edge, !insn.addr !174

dec_label_pc_18a0.dec_label_pc_18b0_crit_edge:    ; preds = %dec_label_pc_1787
  %.pre11 = load i32, i32* %1, align 4
  store i32 %.pre11, i32* %.reg2mem18
  store i32 %43, i32* %.reg2mem20
  store i64 %38, i64* %rdi.0.lcssa.reg2mem
  br label %dec_label_pc_18b0

dec_label_pc_18b0:                                ; preds = %dec_label_pc_18a0.preheader, %dec_label_pc_18a0.dec_label_pc_18b0_crit_edge
  %rdi.0.lcssa.reload = load i64, i64* %rdi.0.lcssa.reg2mem
  %.reload21 = load i32, i32* %.reg2mem20
  %.reload19 = load i32, i32* %.reg2mem18, !insn.addr !144
  %47 = add i32 %storemerge6.reload, 1, !insn.addr !175
  %48 = zext i32 %.reload19 to i64, !insn.addr !144
  %49 = sext i32 %47 to i64, !insn.addr !145
  %50 = icmp slt i64 %49, %48, !insn.addr !145
  store i32 %.reload19, i32* %.reg2mem22, !insn.addr !145
  store i32 %.reload21, i32* %.reg2mem24, !insn.addr !145
  store i32 %47, i32* %storemerge6.reg2mem, !insn.addr !145
  store i64 %rdi.0.lcssa.reload, i64* %rdi.15.reg2mem, !insn.addr !145
  store i64 %48, i64* %.lcssa.reg2mem, !insn.addr !145
  br i1 %50, label %dec_label_pc_18a0.preheader, label %dec_label_pc_18c4, !insn.addr !145

dec_label_pc_18a0.preheader:                      ; preds = %dec_label_pc_18a0.preheader.lr.ph, %dec_label_pc_18b0
  %rdi.15.reload = load i64, i64* %rdi.15.reg2mem
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload25 = load i32, i32* %.reg2mem24, !insn.addr !146
  %.reload23 = load i32, i32* %.reg2mem22
  %51 = icmp eq i32 %.reload25, 0, !insn.addr !174
  store i32 %.reload25, i32* %.reg2mem, !insn.addr !174
  store i32 0, i32* %storemerge24.reg2mem, !insn.addr !174
  store i64 %rdi.15.reload, i64* %rdi.03.reg2mem, !insn.addr !174
  store i32 %.reload23, i32* %.reg2mem18, !insn.addr !174
  store i32 0, i32* %.reg2mem20, !insn.addr !174
  store i64 %rdi.15.reload, i64* %rdi.0.lcssa.reg2mem, !insn.addr !174
  br i1 %51, label %dec_label_pc_18b0, label %dec_label_pc_1787, !insn.addr !174

dec_label_pc_18c4:                                ; preds = %dec_label_pc_18b0, %dec_label_pc_1760
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !176

; uselistorder directives
  uselistorder i32 %.reload25, { 1, 0 }
  uselistorder i32 %storemerge6.reload, { 1, 2, 3, 0 }
  uselistorder i64 %rdi.15.reload, { 1, 0 }
  uselistorder i64 %10, { 1, 0 }
  uselistorder i32* %5, { 3, 1, 2, 0 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge24.reg2mem, { 1, 2, 0 }
  uselistorder i64* %rdi.03.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem18, { 1, 0, 2 }
  uselistorder i32* %.reg2mem20, { 1, 0, 2 }
  uselistorder i64* %rdi.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_18a0.preheader, { 1, 0 }
}

define i64 @change_contrast(i64 %arg1) local_unnamed_addr {
dec_label_pc_18c8:
  %0 = alloca i128
  %.lcssa.reg2mem = alloca i64, !insn.addr !177
  %xmm0.14.reg2mem = alloca i128, !insn.addr !177
  %storemerge5.reg2mem = alloca i32, !insn.addr !177
  %.reg2mem23 = alloca i32, !insn.addr !177
  %.reg2mem21 = alloca i32, !insn.addr !177
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !177
  %.reg2mem19 = alloca i32, !insn.addr !177
  %.reg2mem17 = alloca i32, !insn.addr !177
  %xmm0.02.reg2mem = alloca i128, !insn.addr !177
  %storemerge13.reg2mem = alloca i32, !insn.addr !177
  %.reg2mem = alloca i32, !insn.addr !177
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !178
  %3 = call i128 @__asm_movsd.1(i64 %2), !insn.addr !179
  %4 = call i128 @__asm_movsd.1(i64 4638707616191610880), !insn.addr !180
  %5 = call i128 @__asm_addsd(i128 %3, i128 %4), !insn.addr !181
  %6 = call i128 @__asm_movsd.1(i64 4643263992377114624), !insn.addr !182
  %7 = call i128 @__asm_mulsd(i128 %6, i128 %5), !insn.addr !183
  %8 = call i128 @__asm_movsd.1(i64 4643176031446892544), !insn.addr !184
  %9 = call i128 @__asm_divsd(i128 %7, i128 %8), !insn.addr !185
  %10 = call i64 @__asm_movsd(i128 %9), !insn.addr !186
  %11 = add i64 %arg1, 12, !insn.addr !187
  %12 = inttoptr i64 %11 to i32*, !insn.addr !187
  %13 = load i32, i32* %12, align 4, !insn.addr !187
  %14 = icmp eq i32 %13, 0, !insn.addr !188
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !188
  br i1 %14, label %dec_label_pc_1ab3, label %dec_label_pc_1a8f.preheader.lr.ph, !insn.addr !188

dec_label_pc_1a8f.preheader.lr.ph:                ; preds = %dec_label_pc_18c8
  %15 = add i64 %arg1, 8, !insn.addr !189
  %16 = inttoptr i64 %15 to i32*, !insn.addr !189
  %17 = add i64 %arg1, 1
  %18 = add i64 %arg1, 2
  %.pre = load i32, i32* %16, align 4
  store i32 %13, i32* %.reg2mem21
  store i32 %.pre, i32* %.reg2mem23
  store i32 0, i32* %storemerge5.reg2mem
  store i128 %9, i128* %xmm0.14.reg2mem
  br label %dec_label_pc_1a8f.preheader

dec_label_pc_191f:                                ; preds = %dec_label_pc_1a8f.preheader, %dec_label_pc_191f
  %xmm0.02.reload = load i128, i128* %xmm0.02.reg2mem
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %19 = mul i32 %.reload, %storemerge5.reload, !insn.addr !190
  %20 = mul i32 %storemerge13.reload, 3, !insn.addr !191
  %21 = add i32 %20, %19, !insn.addr !192
  %22 = sext i32 %21 to i64, !insn.addr !193
  %23 = add i64 %22, %arg1, !insn.addr !194
  %24 = inttoptr i64 %23 to i8*, !insn.addr !195
  %25 = load i8, i8* %24, align 1, !insn.addr !195
  %26 = zext i8 %25 to i32, !insn.addr !196
  %27 = add nsw i32 %26, -128, !insn.addr !196
  %28 = call i128 @__asm_pxor(i128 %xmm0.02.reload, i128 %xmm0.02.reload), !insn.addr !197
  %29 = call i128 @__asm_cvtsi2sd(i32 %27), !insn.addr !198
  %30 = call i128 @__asm_movapd(i128 %29), !insn.addr !199
  %31 = call i128 @__asm_mulsd.2(i128 %30, i64 %10), !insn.addr !200
  %32 = call i128 @__asm_movsd.1(i64 4638707616191610880), !insn.addr !201
  %33 = call i128 @__asm_addsd(i128 %32, i128 %31), !insn.addr !202
  %34 = load i32, i32* %16, align 4, !insn.addr !203
  %35 = mul i32 %34, %storemerge5.reload, !insn.addr !204
  %36 = add i32 %35, %20, !insn.addr !205
  %37 = sext i32 %36 to i64, !insn.addr !206
  %38 = add i64 %37, %arg1, !insn.addr !207
  %39 = call i32 @__asm_cvttsd2si(i128 %33), !insn.addr !208
  %40 = trunc i32 %39 to i8, !insn.addr !209
  %41 = inttoptr i64 %38 to i8*, !insn.addr !209
  store i8 %40, i8* %41, align 1, !insn.addr !209
  %42 = load i32, i32* %16, align 4, !insn.addr !210
  %43 = mul i32 %42, %storemerge5.reload, !insn.addr !211
  %44 = add i32 %43, %20, !insn.addr !212
  %45 = sext i32 %44 to i64, !insn.addr !213
  %46 = add i64 %17, %45, !insn.addr !214
  %47 = inttoptr i64 %46 to i8*, !insn.addr !215
  %48 = load i8, i8* %47, align 1, !insn.addr !215
  %49 = zext i8 %48 to i32, !insn.addr !216
  %50 = add nsw i32 %49, -128, !insn.addr !216
  %51 = call i128 @__asm_pxor(i128 %33, i128 %33), !insn.addr !217
  %52 = call i128 @__asm_cvtsi2sd(i32 %50), !insn.addr !218
  %53 = call i128 @__asm_movapd(i128 %52), !insn.addr !219
  %54 = call i128 @__asm_mulsd.2(i128 %53, i64 %10), !insn.addr !220
  %55 = call i128 @__asm_movsd.1(i64 4638707616191610880), !insn.addr !221
  %56 = call i128 @__asm_addsd(i128 %55, i128 %54), !insn.addr !222
  %57 = load i32, i32* %16, align 4, !insn.addr !223
  %58 = mul i32 %57, %storemerge5.reload, !insn.addr !224
  %59 = add i32 %58, %20, !insn.addr !225
  %60 = sext i32 %59 to i64, !insn.addr !226
  %61 = add i64 %17, %60, !insn.addr !227
  %62 = call i32 @__asm_cvttsd2si(i128 %56), !insn.addr !228
  %63 = trunc i32 %62 to i8, !insn.addr !229
  %64 = inttoptr i64 %61 to i8*, !insn.addr !229
  store i8 %63, i8* %64, align 1, !insn.addr !229
  %65 = load i32, i32* %16, align 4, !insn.addr !230
  %66 = mul i32 %65, %storemerge5.reload, !insn.addr !231
  %67 = add i32 %66, %20, !insn.addr !232
  %68 = sext i32 %67 to i64, !insn.addr !233
  %69 = add i64 %18, %68, !insn.addr !234
  %70 = inttoptr i64 %69 to i8*, !insn.addr !235
  %71 = load i8, i8* %70, align 1, !insn.addr !235
  %72 = zext i8 %71 to i32, !insn.addr !236
  %73 = add nsw i32 %72, -128, !insn.addr !236
  %74 = call i128 @__asm_pxor(i128 %56, i128 %56), !insn.addr !237
  %75 = call i128 @__asm_cvtsi2sd(i32 %73), !insn.addr !238
  %76 = call i128 @__asm_movapd(i128 %75), !insn.addr !239
  %77 = call i128 @__asm_mulsd.2(i128 %76, i64 %10), !insn.addr !240
  %78 = call i128 @__asm_movsd.1(i64 4638707616191610880), !insn.addr !241
  %79 = call i128 @__asm_addsd(i128 %78, i128 %77), !insn.addr !242
  %80 = load i32, i32* %16, align 4, !insn.addr !243
  %81 = mul i32 %80, %storemerge5.reload, !insn.addr !244
  %82 = add i32 %81, %20, !insn.addr !245
  %83 = sext i32 %82 to i64, !insn.addr !246
  %84 = add i64 %18, %83, !insn.addr !247
  %85 = call i32 @__asm_cvttsd2si(i128 %79), !insn.addr !248
  %86 = trunc i32 %85 to i8, !insn.addr !249
  %87 = inttoptr i64 %84 to i8*, !insn.addr !249
  store i8 %86, i8* %87, align 1, !insn.addr !249
  %88 = add i32 %storemerge13.reload, 1, !insn.addr !250
  %89 = load i32, i32* %16, align 4, !insn.addr !189
  %90 = zext i32 %89 to i64, !insn.addr !189
  %91 = sext i32 %88 to i64, !insn.addr !251
  %92 = icmp slt i64 %91, %90, !insn.addr !251
  store i32 %89, i32* %.reg2mem, !insn.addr !251
  store i32 %88, i32* %storemerge13.reg2mem, !insn.addr !251
  store i128 %79, i128* %xmm0.02.reg2mem, !insn.addr !251
  br i1 %92, label %dec_label_pc_191f, label %dec_label_pc_1a8f.dec_label_pc_1a9f_crit_edge, !insn.addr !251

dec_label_pc_1a8f.dec_label_pc_1a9f_crit_edge:    ; preds = %dec_label_pc_191f
  %.pre10 = load i32, i32* %12, align 4
  store i32 %.pre10, i32* %.reg2mem17
  store i32 %89, i32* %.reg2mem19
  store i128 %79, i128* %xmm0.0.lcssa.reg2mem
  br label %dec_label_pc_1a9f

dec_label_pc_1a9f:                                ; preds = %dec_label_pc_1a8f.preheader, %dec_label_pc_1a8f.dec_label_pc_1a9f_crit_edge
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %.reload20 = load i32, i32* %.reg2mem19
  %.reload18 = load i32, i32* %.reg2mem17, !insn.addr !187
  %93 = add i32 %storemerge5.reload, 1, !insn.addr !252
  %94 = zext i32 %.reload18 to i64, !insn.addr !187
  %95 = sext i32 %93 to i64, !insn.addr !188
  %96 = icmp slt i64 %95, %94, !insn.addr !188
  store i32 %.reload18, i32* %.reg2mem21, !insn.addr !188
  store i32 %.reload20, i32* %.reg2mem23, !insn.addr !188
  store i32 %93, i32* %storemerge5.reg2mem, !insn.addr !188
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.14.reg2mem, !insn.addr !188
  store i64 %94, i64* %.lcssa.reg2mem, !insn.addr !188
  br i1 %96, label %dec_label_pc_1a8f.preheader, label %dec_label_pc_1ab3, !insn.addr !188

dec_label_pc_1a8f.preheader:                      ; preds = %dec_label_pc_1a8f.preheader.lr.ph, %dec_label_pc_1a9f
  %xmm0.14.reload = load i128, i128* %xmm0.14.reg2mem
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload24 = load i32, i32* %.reg2mem23, !insn.addr !189
  %.reload22 = load i32, i32* %.reg2mem21
  %97 = icmp eq i32 %.reload24, 0, !insn.addr !251
  store i32 %.reload24, i32* %.reg2mem, !insn.addr !251
  store i32 0, i32* %storemerge13.reg2mem, !insn.addr !251
  store i128 %xmm0.14.reload, i128* %xmm0.02.reg2mem, !insn.addr !251
  store i32 %.reload22, i32* %.reg2mem17, !insn.addr !251
  store i32 0, i32* %.reg2mem19, !insn.addr !251
  store i128 %xmm0.14.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !251
  br i1 %97, label %dec_label_pc_1a9f, label %dec_label_pc_191f, !insn.addr !251

dec_label_pc_1ab3:                                ; preds = %dec_label_pc_1a9f, %dec_label_pc_18c8
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !253

; uselistorder directives
  uselistorder i32 %.reload24, { 1, 0 }
  uselistorder i32 %storemerge5.reload, { 1, 2, 3, 4, 5, 6, 0 }
  uselistorder i128 %xmm0.14.reload, { 1, 0 }
  uselistorder i128 %56, { 1, 2, 0 }
  uselistorder i128 %33, { 1, 2, 0 }
  uselistorder i128 %xmm0.02.reload, { 1, 0 }
  uselistorder i32* %16, { 6, 1, 2, 3, 4, 5, 0 }
  uselistorder i32* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge13.reg2mem, { 1, 2, 0 }
  uselistorder i128* %xmm0.02.reg2mem, { 1, 2, 0 }
  uselistorder i32* %.reg2mem17, { 1, 0, 2 }
  uselistorder i32* %.reg2mem19, { 1, 0, 2 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i32 3, { 2, 3, 0, 1 }
  uselistorder i32 0, { 1, 2, 18, 0, 19, 4, 5, 20, 3, 21, 8, 12, 7, 22, 14, 6, 15, 10, 11, 16, 17, 13, 9, 23 }
  uselistorder label %dec_label_pc_1a8f.preheader, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1ab7:
  %storemerge.reg2mem = alloca i64, !insn.addr !254
  %0 = call i64 @load_image(i64 ptrtoint ([10 x i8]* @global_var_2053 to i64)), !insn.addr !255
  %1 = icmp eq i64 %0, 0, !insn.addr !256
  %2 = icmp eq i1 %1, false, !insn.addr !257
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !257
  br i1 %2, label %dec_label_pc_1ae4, label %dec_label_pc_1b4f, !insn.addr !257

dec_label_pc_1ae4:                                ; preds = %dec_label_pc_1ab7
  %3 = call i64 @flip_image_horizontal(i64 %0), !insn.addr !258
  %4 = call i64 @change_brightness(i64 %0, i64 50), !insn.addr !259
  %5 = call i128 @__asm_movq(i64 4609434218613702656), !insn.addr !260
  %6 = call i64 @change_contrast(i64 %0), !insn.addr !261
  %7 = call i64 @save_image(i64 %0, i64 ptrtoint ([11 x i8]* @global_var_205d to i64)), !insn.addr !262
  %8 = inttoptr i64 %0 to i64*, !insn.addr !263
  %9 = load i64, i64* %8, align 8, !insn.addr !263
  %10 = inttoptr i64 %9 to i64*, !insn.addr !264
  call void @free(i64* %10), !insn.addr !264
  call void @free(i64* %8), !insn.addr !265
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !266
  br label %dec_label_pc_1b4f, !insn.addr !266

dec_label_pc_1b4f:                                ; preds = %dec_label_pc_1ab7, %dec_label_pc_1ae4
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !267

; uselistorder directives
  uselistorder i64 %0, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 0, { 0, 18, 1, 2, 3, 4, 5, 10, 11, 7, 12, 13, 6, 14, 15, 16, 17, 19, 9, 8, 20 }
  uselistorder label %dec_label_pc_1b4f, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1b54:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !268

; uselistorder directives
  uselistorder i32 1, { 2, 5, 61, 60, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 0, 63, 62, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 50, 66, 65, 64, 36, 35, 34, 33, 32, 31, 30, 29, 28, 52, 68, 69, 51, 67, 45, 44, 43, 42, 41, 40, 39, 38, 37, 53, 54, 57, 46, 55, 56, 58, 48, 47, 4, 3, 1, 59, 49 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i128 @__asm_movsd.1(i64) local_unnamed_addr

declare i128 @__asm_addsd(i128, i128) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movapd(i128) local_unnamed_addr

declare i128 @__asm_mulsd.2(i128, i64) local_unnamed_addr

declare i32 @__asm_cvttsd2si(i128) local_unnamed_addr

declare i128 @__asm_movq(i64) local_unnamed_addr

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
!31 = !{i64 4665}
!32 = !{i64 4697}
!33 = !{i64 4706}
!34 = !{i64 4711}
!35 = !{i64 4713}
!36 = !{i64 4742}
!37 = !{i64 4752}
!38 = !{i64 4781}
!39 = !{i64 4786}
!40 = !{i64 4790}
!41 = !{i64 4798}
!42 = !{i64 4792}
!43 = !{i64 4802}
!44 = !{i64 4831}
!45 = !{i64 4843}
!46 = !{i64 4853}
!47 = !{i64 4889}
!48 = !{i64 4901}
!49 = !{i64 4911}
!50 = !{i64 4918}
!51 = !{i64 4930}
!52 = !{i64 4940}
!53 = !{i64 4950}
!54 = !{i64 4975}
!55 = !{i64 4990}
!56 = !{i64 5002}
!57 = !{i64 5007}
!58 = !{i64 5015}
!59 = !{i64 5024}
!60 = !{i64 5026}
!61 = !{i64 5032}
!62 = !{i64 5033}
!63 = !{i64 5053}
!64 = !{i64 5085}
!65 = !{i64 5094}
!66 = !{i64 5099}
!67 = !{i64 5101}
!68 = !{i64 5130}
!69 = !{i64 5135}
!70 = !{i64 5140}
!71 = !{i64 5399}
!72 = !{i64 5408}
!73 = !{i64 5415}
!74 = !{i64 5418}
!75 = !{i64 5425}
!76 = !{i64 5449}
!77 = !{i64 5461}
!78 = !{i64 5470}
!79 = !{i64 5479}
!80 = !{i64 5481}
!81 = !{i64 5487}
!82 = !{i64 5488}
!83 = !{i64 5721}
!84 = !{i64 5727}
!85 = !{i64 5692}
!86 = !{i64 5538}
!87 = !{i64 5547}
!88 = !{i64 5549}
!89 = !{i64 5551}
!90 = !{i64 5554}
!91 = !{i64 5587}
!92 = !{i64 5589}
!93 = !{i64 5592}
!94 = !{i64 5598}
!95 = !{i64 5632}
!96 = !{i64 5635}
!97 = !{i64 5648}
!98 = !{i64 5651}
!99 = !{i64 5664}
!100 = !{i64 5666}
!101 = !{i64 5669}
!102 = !{i64 5675}
!103 = !{i64 5682}
!104 = !{i64 5684}
!105 = !{i64 5697}
!106 = !{i64 5700}
!107 = !{i64 5702}
!108 = !{i64 5707}
!109 = !{i64 5713}
!110 = !{i64 5736}
!111 = !{i64 5737}
!112 = !{i64 5959}
!113 = !{i64 5964}
!114 = !{i64 5967}
!115 = !{i64 5974}
!116 = !{i64 5939}
!117 = !{i64 5820}
!118 = !{i64 5787}
!119 = !{i64 5796}
!120 = !{i64 5798}
!121 = !{i64 5800}
!122 = !{i64 5803}
!123 = !{i64 5826}
!124 = !{i64 5836}
!125 = !{i64 5842}
!126 = !{i64 5844}
!127 = !{i64 5846}
!128 = !{i64 5880}
!129 = !{i64 5883}
!130 = !{i64 5896}
!131 = !{i64 5902}
!132 = !{i64 5909}
!133 = !{i64 5912}
!134 = !{i64 5918}
!135 = !{i64 5920}
!136 = !{i64 5922}
!137 = !{i64 5929}
!138 = !{i64 5931}
!139 = !{i64 5945}
!140 = !{i64 5951}
!141 = !{i64 5969}
!142 = !{i64 5983}
!143 = !{i64 5984}
!144 = !{i64 6328}
!145 = !{i64 6334}
!146 = !{i64 6308}
!147 = !{i64 6037}
!148 = !{i64 6050}
!149 = !{i64 6052}
!150 = !{i64 6054}
!151 = !{i64 6056}
!152 = !{i64 6059}
!153 = !{i64 6101}
!154 = !{i64 6108}
!155 = !{i64 6121}
!156 = !{i64 6124}
!157 = !{i64 6139}
!158 = !{i64 6141}
!159 = !{i64 6143}
!160 = !{i64 6147}
!161 = !{i64 6150}
!162 = !{i64 6196}
!163 = !{i64 6203}
!164 = !{i64 6216}
!165 = !{i64 6219}
!166 = !{i64 6234}
!167 = !{i64 6236}
!168 = !{i64 6238}
!169 = !{i64 6242}
!170 = !{i64 6245}
!171 = !{i64 6291}
!172 = !{i64 6298}
!173 = !{i64 6300}
!174 = !{i64 6314}
!175 = !{i64 6320}
!176 = !{i64 6343}
!177 = !{i64 6344}
!178 = !{i64 6356}
!179 = !{i64 6361}
!180 = !{i64 6366}
!181 = !{i64 6374}
!182 = !{i64 6378}
!183 = !{i64 6386}
!184 = !{i64 6390}
!185 = !{i64 6398}
!186 = !{i64 6402}
!187 = !{i64 6823}
!188 = !{i64 6829}
!189 = !{i64 6803}
!190 = !{i64 6445}
!191 = !{i64 6458}
!192 = !{i64 6460}
!193 = !{i64 6462}
!194 = !{i64 6464}
!195 = !{i64 6467}
!196 = !{i64 6473}
!197 = !{i64 6476}
!198 = !{i64 6480}
!199 = !{i64 6484}
!200 = !{i64 6488}
!201 = !{i64 6493}
!202 = !{i64 6501}
!203 = !{i64 6516}
!204 = !{i64 6519}
!205 = !{i64 6534}
!206 = !{i64 6536}
!207 = !{i64 6538}
!208 = !{i64 6541}
!209 = !{i64 6545}
!210 = !{i64 6558}
!211 = !{i64 6561}
!212 = !{i64 6576}
!213 = !{i64 6578}
!214 = !{i64 6584}
!215 = !{i64 6587}
!216 = !{i64 6593}
!217 = !{i64 6596}
!218 = !{i64 6600}
!219 = !{i64 6604}
!220 = !{i64 6608}
!221 = !{i64 6613}
!222 = !{i64 6621}
!223 = !{i64 6636}
!224 = !{i64 6639}
!225 = !{i64 6654}
!226 = !{i64 6656}
!227 = !{i64 6662}
!228 = !{i64 6665}
!229 = !{i64 6669}
!230 = !{i64 6682}
!231 = !{i64 6685}
!232 = !{i64 6700}
!233 = !{i64 6702}
!234 = !{i64 6708}
!235 = !{i64 6711}
!236 = !{i64 6717}
!237 = !{i64 6720}
!238 = !{i64 6724}
!239 = !{i64 6728}
!240 = !{i64 6732}
!241 = !{i64 6737}
!242 = !{i64 6745}
!243 = !{i64 6760}
!244 = !{i64 6763}
!245 = !{i64 6778}
!246 = !{i64 6780}
!247 = !{i64 6786}
!248 = !{i64 6789}
!249 = !{i64 6793}
!250 = !{i64 6795}
!251 = !{i64 6809}
!252 = !{i64 6815}
!253 = !{i64 6838}
!254 = !{i64 6839}
!255 = !{i64 6861}
!256 = !{i64 6870}
!257 = !{i64 6875}
!258 = !{i64 6891}
!259 = !{i64 6908}
!260 = !{i64 6924}
!261 = !{i64 6932}
!262 = !{i64 6954}
!263 = !{i64 6963}
!264 = !{i64 6969}
!265 = !{i64 6981}
!266 = !{i64 6986}
!267 = !{i64 6992}
!268 = !{i64 7008}
