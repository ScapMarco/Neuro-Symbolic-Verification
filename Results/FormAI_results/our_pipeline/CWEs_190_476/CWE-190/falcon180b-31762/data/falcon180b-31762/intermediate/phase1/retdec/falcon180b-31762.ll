source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [43 x i8] c"Error: Maximum number of keywords reached.\00"
@global_var_4040 = global i64 0
@global_var_4048 = global i64 0
@global_var_2038 = constant [46 x i8] c"Error: Maximum number of log entries reached.\00"
@global_var_4380 = global i64 0
@global_var_4388 = global i64 0
@global_var_2068 = constant [16 x i8] c"Keyword Counts:\00"
@global_var_2078 = constant [8 x i8] c"%s: %d\0A\00"
@global_var_2082 = constant [12 x i8] c"example.log\00"
@global_var_2090 = constant [32 x i8] c"Error: Could not open log file.\00"
@global_var_20b0 = constant [47 x i8] c"Error: Could not allocate memory for log data.\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@global_var_4360 = local_unnamed_addr global i32 0
@global_var_4361 = global i32 0
@global_var_8200 = local_unnamed_addr global i32 0
@global_var_3e7 = global i32 0
@global_var_8201 = global i32 0
@1 = internal constant [2 x i8] c" \00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"r\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2066 = constant [2 x i8] c" \00"
@global_var_2080 = constant [2 x i8] c"r\00"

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

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1140(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1150(i8* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1170(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !13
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

define i8* @function_11c0(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !18
  ret i8* %0, !insn.addr !18
}

define i8* @function_11d0(i8* %s) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i8* @strdup(i8* %s), !insn.addr !19
  ret i8* %0, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 5542, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 16400, !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4020, align 1, !insn.addr !24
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
  store i8 1, i8* @global_var_4020, align 1, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33

; uselistorder directives
  uselistorder i8* @global_var_4020, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @addKeyword(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %0 = load i32, i32* @global_var_4360, align 4, !insn.addr !36
  %1 = icmp slt i32 %0, 50, !insn.addr !37
  br i1 %1, label %dec_label_pc_12f6, label %dec_label_pc_12e5, !insn.addr !37

dec_label_pc_12e5:                                ; preds = %dec_label_pc_12c9
  %2 = call i32 @puts(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !38
  %3 = sext i32 %2 to i64, !insn.addr !38
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_134c, !insn.addr !39

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12c9
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !40
  %5 = call i8* @strdup(i8* %4), !insn.addr !40
  %6 = ptrtoint i8* %5 to i64, !insn.addr !40
  %7 = sext i32 %0 to i64, !insn.addr !41
  %8 = mul i64 %7, 16, !insn.addr !42
  %9 = add i64 %8, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !43
  %10 = inttoptr i64 %9 to i64*, !insn.addr !43
  store i64 %6, i64* %10, align 8, !insn.addr !43
  %11 = load i32, i32* @global_var_4360, align 4, !insn.addr !44
  %12 = sext i32 %11 to i64, !insn.addr !45
  %13 = mul i64 %12, 16, !insn.addr !46
  %14 = add i64 %13, ptrtoint (i64* @global_var_4048 to i64), !insn.addr !47
  %15 = inttoptr i64 %14 to i32*, !insn.addr !47
  store i32 0, i32* %15, align 8, !insn.addr !47
  store i32 ptrtoint (i32* @global_var_4361 to i32), i32* @global_var_4360, align 4, !insn.addr !48
  store i64 ptrtoint (i32* @global_var_4361 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_134c, !insn.addr !48

dec_label_pc_134c:                                ; preds = %dec_label_pc_12f6, %dec_label_pc_12e5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
  uselistorder i32* @global_var_4361, { 1, 0 }
}

define i64 @getKeywordIndex(i64 %arg1) local_unnamed_addr {
dec_label_pc_1352:
  %storemerge.reg2mem = alloca i64, !insn.addr !50
  %storemerge13.reg2mem = alloca i32, !insn.addr !50
  %.reg2mem = alloca i64, !insn.addr !50
  %0 = load i32, i32* @global_var_4360, align 4, !insn.addr !51
  %1 = icmp eq i32 %0, 0, !insn.addr !52
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !52
  br i1 %1, label %dec_label_pc_13ae, label %dec_label_pc_136b.lr.ph, !insn.addr !52

dec_label_pc_136b.lr.ph:                          ; preds = %dec_label_pc_1352
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !53
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge13.reg2mem
  br label %dec_label_pc_136b

dec_label_pc_136b:                                ; preds = %dec_label_pc_136b.lr.ph, %dec_label_pc_139a
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %3 = mul i64 %.reload, 16, !insn.addr !54
  %4 = add i64 %3, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !55
  %5 = inttoptr i64 %4 to i64*, !insn.addr !55
  %6 = load i64, i64* %5, align 8, !insn.addr !55
  %7 = inttoptr i64 %6 to i8*, !insn.addr !53
  %8 = call i32 @strcmp(i8* %2, i8* %7), !insn.addr !53
  %9 = icmp eq i32 %8, 0, !insn.addr !56
  %10 = icmp eq i1 %9, false, !insn.addr !57
  br i1 %10, label %dec_label_pc_139a, label %dec_label_pc_1395, !insn.addr !57

dec_label_pc_1395:                                ; preds = %dec_label_pc_136b
  %11 = zext i32 %storemerge13.reload to i64, !insn.addr !58
  store i64 %11, i64* %storemerge.reg2mem, !insn.addr !59
  br label %dec_label_pc_13ae, !insn.addr !59

dec_label_pc_139a:                                ; preds = %dec_label_pc_136b
  %12 = add i32 %storemerge13.reload, 1, !insn.addr !60
  %13 = load i32, i32* @global_var_4360, align 4, !insn.addr !51
  %14 = zext i32 %13 to i64, !insn.addr !51
  %15 = sext i32 %12 to i64, !insn.addr !52
  %16 = icmp slt i64 %15, %14, !insn.addr !52
  store i64 %15, i64* %.reg2mem, !insn.addr !52
  store i32 %12, i32* %storemerge13.reg2mem, !insn.addr !52
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !52
  br i1 %16, label %dec_label_pc_136b, label %dec_label_pc_13ae, !insn.addr !52

dec_label_pc_13ae:                                ; preds = %dec_label_pc_139a, %dec_label_pc_1352, %dec_label_pc_1395
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !61

; uselistorder directives
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge13.reg2mem, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 1, 3, 2 }
  uselistorder label %dec_label_pc_13ae, { 0, 2, 1 }
  uselistorder label %dec_label_pc_136b, { 1, 0 }
}

define i64 @addLogEntry(i64 %arg1) local_unnamed_addr {
dec_label_pc_13b0:
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %0 = load i32, i32* @global_var_8200, align 4, !insn.addr !63
  %1 = icmp sgt i32 %0, ptrtoint (i32* @global_var_3e7 to i32), !insn.addr !64
  br i1 %1, label %dec_label_pc_13ce, label %dec_label_pc_13df, !insn.addr !64

dec_label_pc_13ce:                                ; preds = %dec_label_pc_13b0
  %2 = call i32 @puts(i8* getelementptr inbounds ([46 x i8], [46 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !65
  %3 = sext i32 %2 to i64, !insn.addr !65
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_1442, !insn.addr !66

dec_label_pc_13df:                                ; preds = %dec_label_pc_13b0
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !67
  %5 = call i8* @strdup(i8* %4), !insn.addr !67
  %6 = ptrtoint i8* %5 to i64, !insn.addr !67
  %7 = sext i32 %0 to i64, !insn.addr !68
  %8 = mul i64 %7, 16, !insn.addr !69
  %9 = add i64 %8, ptrtoint (i64* @global_var_4380 to i64), !insn.addr !70
  %10 = inttoptr i64 %9 to i64*, !insn.addr !70
  store i64 %6, i64* %10, align 8, !insn.addr !70
  %11 = call i32 @strlen(i8* %4), !insn.addr !71
  %12 = load i32, i32* @global_var_8200, align 4, !insn.addr !72
  %13 = sext i32 %12 to i64, !insn.addr !73
  %14 = mul i64 %13, 16, !insn.addr !74
  %15 = add i64 %14, ptrtoint (i64* @global_var_4388 to i64), !insn.addr !75
  %16 = inttoptr i64 %15 to i32*, !insn.addr !75
  store i32 %11, i32* %16, align 8, !insn.addr !75
  store i32 ptrtoint (i32* @global_var_8201 to i32), i32* @global_var_8200, align 4, !insn.addr !76
  store i64 ptrtoint (i32* @global_var_8201 to i64), i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_1442, !insn.addr !76

dec_label_pc_1442:                                ; preds = %dec_label_pc_13df, %dec_label_pc_13ce
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !77

; uselistorder directives
  uselistorder i32* @global_var_8201, { 1, 0 }
  uselistorder i8* (i8*)* @strdup, { 1, 0, 2 }
}

define i64 @analyzeLog() local_unnamed_addr {
dec_label_pc_1448:
  %.lcssa.reg2mem = alloca i64, !insn.addr !78
  %storemerge5.reg2mem = alloca i32, !insn.addr !78
  %.reg2mem14 = alloca i64, !insn.addr !78
  %storemerge3.in6.reg2mem = alloca i8*, !insn.addr !78
  %storemerge27.reg2mem = alloca i32, !insn.addr !78
  %.reg2mem12 = alloca i64, !insn.addr !78
  %storemerge48.reg2mem = alloca i32, !insn.addr !78
  %.reg2mem = alloca i64, !insn.addr !78
  %0 = load i32, i32* @global_var_4360, align 4, !insn.addr !79
  %1 = icmp eq i32 %0, 0, !insn.addr !80
  store i64 0, i64* %.reg2mem, !insn.addr !80
  store i32 0, i32* %storemerge48.reg2mem, !insn.addr !80
  br i1 %1, label %dec_label_pc_1528.preheader, label %dec_label_pc_145d, !insn.addr !80

dec_label_pc_145d:                                ; preds = %dec_label_pc_1448, %dec_label_pc_145d
  %storemerge48.reload = load i32, i32* %storemerge48.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %2 = mul i64 %.reload, 16, !insn.addr !81
  %3 = add i64 %2, ptrtoint (i64* @global_var_4048 to i64), !insn.addr !82
  %4 = inttoptr i64 %3 to i32*, !insn.addr !82
  store i32 0, i32* %4, align 8, !insn.addr !82
  %5 = add i32 %storemerge48.reload, 1, !insn.addr !83
  %6 = load i32, i32* @global_var_4360, align 4, !insn.addr !79
  %7 = zext i32 %6 to i64, !insn.addr !79
  %8 = sext i32 %5 to i64, !insn.addr !80
  %9 = icmp slt i64 %8, %7, !insn.addr !80
  store i64 %8, i64* %.reg2mem, !insn.addr !80
  store i32 %5, i32* %storemerge48.reg2mem, !insn.addr !80
  br i1 %9, label %dec_label_pc_145d, label %dec_label_pc_1528.preheader, !insn.addr !80

dec_label_pc_1528.preheader:                      ; preds = %dec_label_pc_145d, %dec_label_pc_1448
  %10 = load i32, i32* @global_var_8200, align 4, !insn.addr !84
  %11 = icmp eq i32 %10, 0, !insn.addr !85
  store i64 0, i64* %.reg2mem12, !insn.addr !85
  store i32 0, i32* %storemerge27.reg2mem, !insn.addr !85
  br i1 %11, label %dec_label_pc_1537, label %dec_label_pc_1492, !insn.addr !85

dec_label_pc_1492:                                ; preds = %dec_label_pc_1528.preheader, %dec_label_pc_1524
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %.reload13 = load i64, i64* %.reg2mem12
  %12 = mul i64 %.reload13, 16, !insn.addr !86
  %13 = add i64 %12, ptrtoint (i64* @global_var_4380 to i64), !insn.addr !87
  %14 = inttoptr i64 %13 to i64*, !insn.addr !87
  %15 = load i64, i64* %14, align 8, !insn.addr !87
  %16 = inttoptr i64 %15 to i8*, !insn.addr !88
  %17 = call i8* @strtok(i8* %16, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2066, i64 0, i64 0)), !insn.addr !88
  %18 = icmp eq i8* %17, null, !insn.addr !89
  %19 = icmp eq i1 %18, false, !insn.addr !90
  store i8* %17, i8** %storemerge3.in6.reg2mem, !insn.addr !90
  br i1 %19, label %dec_label_pc_14c1, label %dec_label_pc_1524, !insn.addr !90

dec_label_pc_14c1:                                ; preds = %dec_label_pc_1492, %dec_label_pc_1505
  %storemerge3.in6.reload = load i8*, i8** %storemerge3.in6.reg2mem
  %storemerge3 = ptrtoint i8* %storemerge3.in6.reload to i64
  %20 = call i64 @getKeywordIndex(i64 %storemerge3), !insn.addr !91
  %21 = trunc i64 %20 to i32, !insn.addr !92
  %22 = icmp eq i32 %21, -1, !insn.addr !93
  br i1 %22, label %dec_label_pc_1505, label %dec_label_pc_14d6, !insn.addr !94

dec_label_pc_14d6:                                ; preds = %dec_label_pc_14c1
  %sext = mul i64 %20, 4294967296
  %23 = ashr exact i64 %sext, 28, !insn.addr !95
  %24 = add i64 %23, ptrtoint (i64* @global_var_4048 to i64), !insn.addr !96
  %25 = inttoptr i64 %24 to i32*, !insn.addr !96
  %26 = load i32, i32* %25, align 8, !insn.addr !96
  %27 = add i32 %26, 1, !insn.addr !97
  store i32 %27, i32* %25, align 8, !insn.addr !98
  br label %dec_label_pc_1505, !insn.addr !98

dec_label_pc_1505:                                ; preds = %dec_label_pc_14d6, %dec_label_pc_14c1
  %28 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2066, i64 0, i64 0)), !insn.addr !99
  %29 = icmp eq i8* %28, null, !insn.addr !89
  %30 = icmp eq i1 %29, false, !insn.addr !90
  store i8* %28, i8** %storemerge3.in6.reg2mem, !insn.addr !90
  br i1 %30, label %dec_label_pc_14c1, label %dec_label_pc_1524, !insn.addr !90

dec_label_pc_1524:                                ; preds = %dec_label_pc_1505, %dec_label_pc_1492
  %31 = add i32 %storemerge27.reload, 1, !insn.addr !100
  %32 = load i32, i32* @global_var_8200, align 4, !insn.addr !84
  %33 = zext i32 %32 to i64, !insn.addr !84
  %34 = sext i32 %31 to i64, !insn.addr !85
  %35 = icmp slt i64 %34, %33, !insn.addr !85
  store i64 %34, i64* %.reg2mem12, !insn.addr !85
  store i32 %31, i32* %storemerge27.reg2mem, !insn.addr !85
  br i1 %35, label %dec_label_pc_1492, label %dec_label_pc_1537, !insn.addr !85

dec_label_pc_1537:                                ; preds = %dec_label_pc_1524, %dec_label_pc_1528.preheader
  %36 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !101
  %37 = load i32, i32* @global_var_4360, align 4, !insn.addr !102
  %38 = icmp eq i32 %37, 0, !insn.addr !103
  store i64 0, i64* %.reg2mem14, !insn.addr !103
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !103
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !103
  br i1 %38, label %dec_label_pc_15a2, label %dec_label_pc_154f, !insn.addr !103

dec_label_pc_154f:                                ; preds = %dec_label_pc_1537, %dec_label_pc_154f
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload15 = load i64, i64* %.reg2mem14
  %39 = mul i64 %.reload15, 16, !insn.addr !104
  %40 = add i64 %39, ptrtoint (i64* @global_var_4048 to i64), !insn.addr !105
  %41 = inttoptr i64 %40 to i32*, !insn.addr !105
  %42 = load i32, i32* %41, align 8, !insn.addr !105
  %43 = zext i32 %42 to i64, !insn.addr !105
  %44 = add i64 %39, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !106
  %45 = inttoptr i64 %44 to i64*, !insn.addr !106
  %46 = load i64, i64* %45, align 8, !insn.addr !106
  %47 = inttoptr i64 %46 to i8*, !insn.addr !107
  %48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([8 x i8], [8 x i8]* @global_var_2078, i64 0, i64 0), i8* %47, i64 %43), !insn.addr !107
  %49 = add i32 %storemerge5.reload, 1, !insn.addr !108
  %50 = load i32, i32* @global_var_4360, align 4, !insn.addr !102
  %51 = zext i32 %50 to i64, !insn.addr !102
  %52 = sext i32 %49 to i64, !insn.addr !103
  %53 = icmp slt i64 %52, %51, !insn.addr !103
  store i64 %52, i64* %.reg2mem14, !insn.addr !103
  store i32 %49, i32* %storemerge5.reg2mem, !insn.addr !103
  store i64 %51, i64* %.lcssa.reg2mem, !insn.addr !103
  br i1 %53, label %dec_label_pc_154f, label %dec_label_pc_15a2, !insn.addr !103

dec_label_pc_15a2:                                ; preds = %dec_label_pc_154f, %dec_label_pc_1537
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !109

; uselistorder directives
  uselistorder i64 %39, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge48.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem12, { 2, 0, 1 }
  uselistorder i32* %storemerge27.reg2mem, { 2, 0, 1 }
  uselistorder i8** %storemerge3.in6.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem14, { 2, 0, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 2, 0, 1 }
  uselistorder i8* null, { 1, 2, 0 }
  uselistorder i8* (i8*, i8*)* @strtok, { 1, 0, 2 }
  uselistorder i64 ptrtoint (i64* @global_var_4048 to i64), { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_154f, { 1, 0 }
  uselistorder label %dec_label_pc_14c1, { 1, 0 }
  uselistorder label %dec_label_pc_1492, { 1, 0 }
  uselistorder label %dec_label_pc_145d, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15a6:
  %rax.0.reg2mem = alloca i64, !insn.addr !110
  %storemerge3.reg2mem = alloca i32, !insn.addr !110
  %.reg2mem5 = alloca i64, !insn.addr !110
  %storemerge24.reg2mem = alloca i32, !insn.addr !110
  %.reg2mem = alloca i64, !insn.addr !110
  %0 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2082, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2080, i64 0, i64 0)), !insn.addr !111
  %1 = icmp eq %_IO_FILE* %0, null, !insn.addr !112
  %2 = icmp eq i1 %1, false, !insn.addr !113
  br i1 %2, label %dec_label_pc_15ef, label %dec_label_pc_15d6, !insn.addr !113

dec_label_pc_15d6:                                ; preds = %dec_label_pc_15a6
  %3 = call i32 @puts(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !114
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !115
  br label %dec_label_pc_1739, !insn.addr !115

dec_label_pc_15ef:                                ; preds = %dec_label_pc_15a6
  %4 = call i32 @fseek(%_IO_FILE* %0, i32 0, i32 2), !insn.addr !116
  %5 = call i32 @ftell(%_IO_FILE* %0), !insn.addr !117
  %6 = call i32 @fseek(%_IO_FILE* %0, i32 0, i32 0), !insn.addr !118
  %7 = add i32 %5, 1, !insn.addr !119
  %8 = call i64* @malloc(i32 %7), !insn.addr !120
  %9 = icmp eq i64* %8, null, !insn.addr !121
  %10 = icmp eq i1 %9, false, !insn.addr !122
  br i1 %10, label %dec_label_pc_166a, label %dec_label_pc_1645, !insn.addr !122

dec_label_pc_1645:                                ; preds = %dec_label_pc_15ef
  %11 = call i32 @puts(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_20b0, i64 0, i64 0)), !insn.addr !123
  %12 = call i32 @fclose(%_IO_FILE* %0), !insn.addr !124
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !125
  br label %dec_label_pc_1739, !insn.addr !125

dec_label_pc_166a:                                ; preds = %dec_label_pc_15ef
  %13 = ptrtoint i64* %8 to i64, !insn.addr !120
  %14 = call i32 @fread(i64* %8, i32 %5, i32 1, %_IO_FILE* %0), !insn.addr !126
  %15 = sext i32 %5 to i64, !insn.addr !127
  %16 = add i64 %13, %15, !insn.addr !128
  %17 = inttoptr i64 %16 to i8*, !insn.addr !129
  store i8 0, i8* %17, align 1, !insn.addr !129
  %18 = call i32 @fclose(%_IO_FILE* %0), !insn.addr !130
  %19 = call i64 @addLogEntry(i64 %13), !insn.addr !131
  %20 = call i64 @analyzeLog(), !insn.addr !132
  %21 = load i32, i32* @global_var_4360, align 4, !insn.addr !133
  %22 = icmp eq i32 %21, 0, !insn.addr !134
  store i64 0, i64* %.reg2mem, !insn.addr !134
  store i32 0, i32* %storemerge24.reg2mem, !insn.addr !134
  br i1 %22, label %dec_label_pc_171d.preheader, label %dec_label_pc_16c3, !insn.addr !134

dec_label_pc_16c3:                                ; preds = %dec_label_pc_166a, %dec_label_pc_16c3
  %storemerge24.reload = load i32, i32* %storemerge24.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %23 = mul i64 %.reload, 16, !insn.addr !135
  %24 = add i64 %23, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !136
  %25 = inttoptr i64 %24 to i64*, !insn.addr !136
  %26 = load i64, i64* %25, align 8, !insn.addr !136
  %27 = inttoptr i64 %26 to i64*, !insn.addr !137
  call void @free(i64* %27), !insn.addr !137
  %28 = add i32 %storemerge24.reload, 1, !insn.addr !138
  %29 = load i32, i32* @global_var_4360, align 4, !insn.addr !133
  %30 = zext i32 %29 to i64, !insn.addr !133
  %31 = sext i32 %28 to i64, !insn.addr !134
  %32 = icmp slt i64 %31, %30, !insn.addr !134
  store i64 %31, i64* %.reg2mem, !insn.addr !134
  store i32 %28, i32* %storemerge24.reg2mem, !insn.addr !134
  br i1 %32, label %dec_label_pc_16c3, label %dec_label_pc_171d.preheader, !insn.addr !134

dec_label_pc_171d.preheader:                      ; preds = %dec_label_pc_16c3, %dec_label_pc_166a
  %33 = load i32, i32* @global_var_8200, align 4, !insn.addr !139
  %34 = icmp eq i32 %33, 0, !insn.addr !140
  store i64 0, i64* %.reg2mem5, !insn.addr !140
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !140
  br i1 %34, label %dec_label_pc_1728, label %dec_label_pc_16fa, !insn.addr !140

dec_label_pc_16fa:                                ; preds = %dec_label_pc_171d.preheader, %dec_label_pc_16fa
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload6 = load i64, i64* %.reg2mem5
  %35 = mul i64 %.reload6, 16, !insn.addr !141
  %36 = add i64 %35, ptrtoint (i64* @global_var_4380 to i64), !insn.addr !142
  %37 = inttoptr i64 %36 to i64*, !insn.addr !142
  %38 = load i64, i64* %37, align 8, !insn.addr !142
  %39 = inttoptr i64 %38 to i64*, !insn.addr !143
  call void @free(i64* %39), !insn.addr !143
  %40 = add i32 %storemerge3.reload, 1, !insn.addr !144
  %41 = load i32, i32* @global_var_8200, align 4, !insn.addr !139
  %42 = zext i32 %41 to i64, !insn.addr !139
  %43 = sext i32 %40 to i64, !insn.addr !140
  %44 = icmp slt i64 %43, %42, !insn.addr !140
  store i64 %43, i64* %.reg2mem5, !insn.addr !140
  store i32 %40, i32* %storemerge3.reg2mem, !insn.addr !140
  br i1 %44, label %dec_label_pc_16fa, label %dec_label_pc_1728, !insn.addr !140

dec_label_pc_1728:                                ; preds = %dec_label_pc_16fa, %dec_label_pc_171d.preheader
  call void @free(i64* %8), !insn.addr !145
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !146
  br label %dec_label_pc_1739, !insn.addr !146

dec_label_pc_1739:                                ; preds = %dec_label_pc_1728, %dec_label_pc_1645, %dec_label_pc_15d6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !147

; uselistorder directives
  uselistorder i64 %13, { 1, 0 }
  uselistorder i64* %8, { 0, 1, 3, 2 }
  uselistorder i32 %5, { 1, 0, 2 }
  uselistorder %_IO_FILE* %0, { 1, 2, 0, 5, 4, 3, 6 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge24.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem5, { 2, 0, 1 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32* @global_var_8200, { 6, 0, 5, 1, 4, 3, 2 }
  uselistorder void (i64*)* @free, { 1, 2, 0, 3 }
  uselistorder i32* @global_var_4360, { 10, 0, 9, 2, 8, 1, 7, 3, 6, 5, 4 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 0, { 0, 6, 1, 7, 12, 13, 14, 2, 8, 3, 9, 20, 4, 10, 21, 5, 11, 22, 15, 16, 17, 18, 19 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 4, 3, 2, 1, 0, 5 }
  uselistorder i1 false, { 1, 2, 3, 0, 4, 5 }
  uselistorder i64 0, { 0, 1, 2, 18, 19, 20, 21, 9, 10, 22, 23, 24, 25, 3, 4, 26, 27, 11, 12, 5, 6, 28, 29, 7, 30, 31, 36, 13, 8, 37, 14, 15, 16, 17, 32, 33, 34, 35 }
  uselistorder label %dec_label_pc_16fa, { 1, 0 }
  uselistorder label %dec_label_pc_16c3, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_173c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !148

; uselistorder directives
  uselistorder i32 1, { 1, 24, 25, 21, 26, 6, 5, 4, 3, 2, 27, 28, 22, 29, 14, 13, 12, 11, 10, 9, 8, 7, 15, 30, 18, 17, 16, 19, 0, 23, 20 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i8* @strdup(i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!36 = !{i64 4826}
!37 = !{i64 4835}
!38 = !{i64 4847}
!39 = !{i64 4852}
!40 = !{i64 4867}
!41 = !{i64 4875}
!42 = !{i64 4878}
!43 = !{i64 4892}
!44 = !{i64 4896}
!45 = !{i64 4902}
!46 = !{i64 4904}
!47 = !{i64 4918}
!48 = !{i64 4934}
!49 = !{i64 4945}
!50 = !{i64 4946}
!51 = !{i64 5022}
!52 = !{i64 5031}
!53 = !{i64 5004}
!54 = !{i64 4976}
!55 = !{i64 4990}
!56 = !{i64 5009}
!57 = !{i64 5011}
!58 = !{i64 5013}
!59 = !{i64 5016}
!60 = !{i64 5018}
!61 = !{i64 5039}
!62 = !{i64 5040}
!63 = !{i64 5057}
!64 = !{i64 5068}
!65 = !{i64 5080}
!66 = !{i64 5085}
!67 = !{i64 5100}
!68 = !{i64 5108}
!69 = !{i64 5111}
!70 = !{i64 5125}
!71 = !{i64 5136}
!72 = !{i64 5144}
!73 = !{i64 5152}
!74 = !{i64 5154}
!75 = !{i64 5168}
!76 = !{i64 5180}
!77 = !{i64 5191}
!78 = !{i64 5192}
!79 = !{i64 5243}
!80 = !{i64 5252}
!81 = !{i64 5218}
!82 = !{i64 5232}
!83 = !{i64 5239}
!84 = !{i64 5416}
!85 = !{i64 5425}
!86 = !{i64 5271}
!87 = !{i64 5285}
!88 = !{i64 5302}
!89 = !{i64 5405}
!90 = !{i64 5410}
!91 = !{i64 5320}
!92 = !{i64 5325}
!93 = !{i64 5328}
!94 = !{i64 5332}
!95 = !{i64 5339}
!96 = !{i64 5353}
!97 = !{i64 5356}
!98 = !{i64 5378}
!99 = !{i64 5396}
!100 = !{i64 5412}
!101 = !{i64 5441}
!102 = !{i64 5527}
!103 = !{i64 5536}
!104 = !{i64 5460}
!105 = !{i64 5474}
!106 = !{i64 5496}
!107 = !{i64 5518}
!108 = !{i64 5523}
!109 = !{i64 5541}
!110 = !{i64 5542}
!111 = !{i64 5574}
!112 = !{i64 5583}
!113 = !{i64 5588}
!114 = !{i64 5600}
!115 = !{i64 5610}
!116 = !{i64 5632}
!117 = !{i64 5644}
!118 = !{i64 5669}
!119 = !{i64 5677}
!120 = !{i64 5685}
!121 = !{i64 5694}
!122 = !{i64 5699}
!123 = !{i64 5711}
!124 = !{i64 5723}
!125 = !{i64 5733}
!126 = !{i64 5763}
!127 = !{i64 5771}
!128 = !{i64 5778}
!129 = !{i64 5781}
!130 = !{i64 5791}
!131 = !{i64 5803}
!132 = !{i64 5813}
!133 = !{i64 5862}
!134 = !{i64 5871}
!135 = !{i64 5832}
!136 = !{i64 5846}
!137 = !{i64 5853}
!138 = !{i64 5858}
!139 = !{i64 5917}
!140 = !{i64 5926}
!141 = !{i64 5887}
!142 = !{i64 5901}
!143 = !{i64 5908}
!144 = !{i64 5913}
!145 = !{i64 5935}
!146 = !{i64 5940}
!147 = !{i64 5946}
!148 = !{i64 5960}
