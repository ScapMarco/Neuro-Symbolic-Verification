source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_200a = constant [25 x i8] c"Error opening file '%s'\0A\00"
@global_var_4040 = global i64 0
@global_var_2028 = constant [31 x i8] c"Words not found in dictionary:\00"
@global_var_2047 = constant [30 x i8] c"-----------------------------\00"
@global_var_2068 = constant [33 x i8] c"All words are correctly spelled.\00"
@global_var_2090 = constant [41 x i8] c"Usage: %s <dictionary file> <text file>\0A\00"
@0 = external global i32
@global_var_4020 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2000 = constant i32 131073
@global_var_400 = global i32 0
@global_var_3e7 = global i1 false
@global_var_2008 = constant [2 x i8] c"r\00"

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

define void @function_1140(i64* %d) local_unnamed_addr {
dec_label_pc_1140:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1150(i64* %ptr) local_unnamed_addr {
dec_label_pc_1150:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_1160(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1180(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1190(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_11a0(i8* %s) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_11b0() local_unnamed_addr {
dec_label_pc_11b0:
  call void @__stack_chk_fail(), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_11c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define void @function_11d0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11d0:
  call void @rewind(%_IO_FILE* %stream), !insn.addr !15
  ret void, !insn.addr !15
}

define i32 @function_11e0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1200(i32 %c) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i32 @tolower(i32 %c), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64* @function_1210(i32 %size) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i64* @malloc(i32 %size), !insn.addr !19
  ret i64* %0, !insn.addr !19
}

define i32 @function_1220(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define %_IO_FILE* @function_1230(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !21
  ret %_IO_FILE* %0, !insn.addr !21
}

define void @function_1240(i32 %status) local_unnamed_addr {
dec_label_pc_1240:
  call void @exit(i32 %status), !insn.addr !22
  ret void, !insn.addr !22
}

define i16** @function_1250() local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !23
  ret i16** %0, !insn.addr !23
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1260:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !24
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !24
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !24
  %3 = call i32 @__libc_start_main(i64 6282, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !24
  %4 = call i64 @__asm_hlt(), !insn.addr !25
  unreachable, !insn.addr !25
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1290:
  ret i64 16400, !insn.addr !26
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_12c0:
  ret i64 0, !insn.addr !27
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1300:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4020, align 1, !insn.addr !28
  %3 = icmp eq i8 %2, 0, !insn.addr !28
  %4 = icmp eq i1 %3, false, !insn.addr !29
  br i1 %4, label %dec_label_pc_1338, label %dec_label_pc_130d, !insn.addr !29

dec_label_pc_130d:                                ; preds = %dec_label_pc_1300
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !30
  %6 = icmp eq i64 %5, 0, !insn.addr !30
  br i1 %6, label %dec_label_pc_1327, label %dec_label_pc_131b, !insn.addr !31

dec_label_pc_131b:                                ; preds = %dec_label_pc_130d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !32
  %8 = inttoptr i64 %7 to i64*, !insn.addr !33
  call void @__cxa_finalize(i64* %8), !insn.addr !33
  br label %dec_label_pc_1327, !insn.addr !33

dec_label_pc_1327:                                ; preds = %dec_label_pc_131b, %dec_label_pc_130d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !34
  store i8 1, i8* @global_var_4020, align 1, !insn.addr !35
  ret i64 %9, !insn.addr !36

dec_label_pc_1338:                                ; preds = %dec_label_pc_1300
  ret i64 %1, !insn.addr !37

; uselistorder directives
  uselistorder i8* @global_var_4020, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1340:
  %0 = call i64 @register_tm_clones(), !insn.addr !38
  ret i64 %0, !insn.addr !38
}

define i64 @read_file(i64 %arg1) local_unnamed_addr {
dec_label_pc_1349:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !39
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !40
  %3 = icmp eq i1 %2, false, !insn.addr !41
  br i1 %3, label %dec_label_pc_139f, label %dec_label_pc_137a, !insn.addr !41

dec_label_pc_137a:                                ; preds = %dec_label_pc_1349
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_200a, i64 0, i64 0), i8* %0), !insn.addr !42
  call void @exit(i32 1), !insn.addr !43
  unreachable, !insn.addr !43

dec_label_pc_139f:                                ; preds = %dec_label_pc_1349
  %5 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !44
  %6 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !45
  call void @rewind(%_IO_FILE* %1), !insn.addr !46
  %7 = add i32 %6, 1, !insn.addr !47
  %8 = call i64* @malloc(i32 %7), !insn.addr !48
  %9 = ptrtoint i64* %8 to i64, !insn.addr !48
  %10 = call i32 @fread(i64* %8, i32 1, i32 %6, %_IO_FILE* %1), !insn.addr !49
  %11 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !50
  %12 = sext i32 %6 to i64, !insn.addr !51
  %13 = add i64 %9, %12, !insn.addr !52
  %14 = inttoptr i64 %13 to i8*, !insn.addr !53
  store i8 0, i8* %14, align 1, !insn.addr !53
  ret i64 %9, !insn.addr !54

; uselistorder directives
  uselistorder i64 %9, { 1, 0 }
  uselistorder %_IO_FILE* %1, { 1, 0, 4, 3, 2, 5 }
}

define i64 @tokenize(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1421:
  %stack_var_-40.2.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-44.0.ph.reg2mem = alloca i32, !insn.addr !55
  %stack_var_-40.2.ph.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-40.1.lcssa.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-40.12.reg2mem = alloca i64, !insn.addr !55
  %.reg2mem = alloca i8*, !insn.addr !55
  %stack_var_-40.0.reg2mem = alloca i64, !insn.addr !55
  %0 = call i64* @malloc(i32 8000), !insn.addr !56
  %1 = ptrtoint i64* %0 to i64, !insn.addr !56
  store i64 %arg1, i64* %stack_var_-40.2.ph.reg2mem, !insn.addr !57
  store i32 0, i32* %stack_var_-44.0.ph.reg2mem, !insn.addr !57
  br label %dec_label_pc_153f.outer, !insn.addr !57

dec_label_pc_145c:                                ; preds = %dec_label_pc_153f, %dec_label_pc_145c
  %stack_var_-40.0.reload = load i64, i64* %stack_var_-40.0.reg2mem
  %2 = call i16** @__ctype_b_loc(), !insn.addr !58
  %3 = load i16*, i16** %2, align 8, !insn.addr !59
  %4 = ptrtoint i16* %3 to i64, !insn.addr !59
  %5 = inttoptr i64 %stack_var_-40.0.reload to i8*
  %6 = load i8, i8* %5, align 1, !insn.addr !60
  %7 = sext i8 %6 to i64, !insn.addr !61
  %8 = mul i64 %7, 2, !insn.addr !62
  %9 = add i64 %8, %4, !insn.addr !63
  %10 = inttoptr i64 %9 to i16*, !insn.addr !64
  %11 = load i16, i16* %10, align 2, !insn.addr !64
  %12 = zext i16 %11 to i32, !insn.addr !65
  %13 = and i32 %12, ptrtoint (i32* @global_var_2000 to i32), !insn.addr !65
  %14 = icmp eq i32 %13, 0, !insn.addr !66
  %15 = icmp eq i1 %14, false, !insn.addr !67
  %16 = add i64 %stack_var_-40.0.reload, 1, !insn.addr !68
  store i64 %16, i64* %stack_var_-40.0.reg2mem, !insn.addr !67
  br i1 %15, label %dec_label_pc_145c, label %dec_label_pc_1493.preheader, !insn.addr !67

dec_label_pc_1493.preheader:                      ; preds = %dec_label_pc_145c
  %17 = icmp eq i8 %6, 0, !insn.addr !69
  store i8* %5, i8** %.reg2mem, !insn.addr !70
  store i64 %stack_var_-40.0.reload, i64* %stack_var_-40.12.reg2mem, !insn.addr !70
  store i64 %stack_var_-40.0.reload, i64* %stack_var_-40.1.lcssa.reg2mem, !insn.addr !70
  br i1 %17, label %dec_label_pc_14c6, label %dec_label_pc_149e, !insn.addr !70

dec_label_pc_148e:                                ; preds = %dec_label_pc_149e
  %18 = add i64 %stack_var_-40.12.reload, 1, !insn.addr !71
  %19 = inttoptr i64 %18 to i8*, !insn.addr !72
  %20 = load i8, i8* %19, align 1, !insn.addr !72
  %21 = icmp eq i8 %20, 0, !insn.addr !69
  store i8* %19, i8** %.reg2mem, !insn.addr !70
  store i64 %18, i64* %stack_var_-40.12.reg2mem, !insn.addr !70
  store i64 %18, i64* %stack_var_-40.1.lcssa.reg2mem, !insn.addr !70
  br i1 %21, label %dec_label_pc_14c6, label %dec_label_pc_149e, !insn.addr !70

dec_label_pc_149e:                                ; preds = %dec_label_pc_1493.preheader, %dec_label_pc_148e
  %stack_var_-40.12.reload = load i64, i64* %stack_var_-40.12.reg2mem
  %.reload = load i8*, i8** %.reg2mem
  %22 = call i16** @__ctype_b_loc(), !insn.addr !73
  %23 = load i16*, i16** %22, align 8, !insn.addr !74
  %24 = ptrtoint i16* %23 to i64, !insn.addr !74
  %25 = load i8, i8* %.reload, align 1, !insn.addr !75
  %26 = sext i8 %25 to i64, !insn.addr !76
  %27 = mul i64 %26, 2, !insn.addr !77
  %28 = add i64 %27, %24, !insn.addr !78
  %29 = inttoptr i64 %28 to i16*, !insn.addr !79
  %30 = load i16, i16* %29, align 2, !insn.addr !79
  %31 = zext i16 %30 to i32, !insn.addr !80
  %32 = and i32 %31, ptrtoint (i32* @global_var_2000 to i32), !insn.addr !80
  %33 = icmp eq i32 %32, 0, !insn.addr !81
  store i64 %stack_var_-40.12.reload, i64* %stack_var_-40.1.lcssa.reg2mem, !insn.addr !82
  br i1 %33, label %dec_label_pc_148e, label %dec_label_pc_14c6, !insn.addr !82

dec_label_pc_14c6:                                ; preds = %dec_label_pc_148e, %dec_label_pc_149e, %dec_label_pc_1493.preheader
  %stack_var_-40.1.lcssa.reload = load i64, i64* %stack_var_-40.1.lcssa.reg2mem
  %34 = sub i64 %stack_var_-40.1.lcssa.reload, %stack_var_-40.0.reload, !insn.addr !83
  %35 = icmp slt i64 %34, 1
  store i64 %stack_var_-40.1.lcssa.reload, i64* %stack_var_-40.2.reg2mem, !insn.addr !84
  br i1 %35, label %dec_label_pc_153f, label %dec_label_pc_14d3, !insn.addr !84

dec_label_pc_14d3:                                ; preds = %dec_label_pc_14c6
  %36 = trunc i64 %34 to i32
  %37 = add i32 %36, 1, !insn.addr !85
  %38 = call i64* @malloc(i32 %37), !insn.addr !85
  %39 = ptrtoint i64* %38 to i64, !insn.addr !85
  %40 = bitcast i64* %38 to i8*, !insn.addr !86
  %41 = call i8* @strncpy(i8* %40, i8* %5, i32 %36), !insn.addr !86
  %42 = add i64 %34, %39, !insn.addr !87
  %43 = inttoptr i64 %42 to i8*, !insn.addr !88
  store i8 0, i8* %43, align 1, !insn.addr !88
  %44 = add i32 %stack_var_-44.0.ph.reload, 1, !insn.addr !89
  %45 = sext i32 %stack_var_-44.0.ph.reload to i64, !insn.addr !90
  %46 = mul i64 %45, 8, !insn.addr !91
  %47 = add i64 %46, %1, !insn.addr !92
  %48 = inttoptr i64 %47 to i64*, !insn.addr !93
  store i64 %39, i64* %48, align 8, !insn.addr !93
  store i64 %stack_var_-40.1.lcssa.reload, i64* %stack_var_-40.2.ph.reg2mem, !insn.addr !93
  store i32 %44, i32* %stack_var_-44.0.ph.reg2mem, !insn.addr !93
  br label %dec_label_pc_153f.outer, !insn.addr !93

dec_label_pc_153f.outer:                          ; preds = %dec_label_pc_14d3, %dec_label_pc_1421
  %stack_var_-44.0.ph.reload = load i32, i32* %stack_var_-44.0.ph.reg2mem
  %stack_var_-40.2.ph.reload = load i64, i64* %stack_var_-40.2.ph.reg2mem
  store i64 %stack_var_-40.2.ph.reload, i64* %stack_var_-40.2.reg2mem
  br label %dec_label_pc_153f

dec_label_pc_153f:                                ; preds = %dec_label_pc_153f.outer, %dec_label_pc_14c6
  %stack_var_-40.2.reload = load i64, i64* %stack_var_-40.2.reg2mem
  %49 = inttoptr i64 %stack_var_-40.2.reload to i8*, !insn.addr !94
  %50 = load i8, i8* %49, align 1, !insn.addr !94
  %51 = icmp eq i8 %50, 0, !insn.addr !95
  %52 = icmp eq i1 %51, false, !insn.addr !96
  store i64 %stack_var_-40.2.reload, i64* %stack_var_-40.0.reg2mem, !insn.addr !96
  br i1 %52, label %dec_label_pc_145c, label %dec_label_pc_154e, !insn.addr !96

dec_label_pc_154e:                                ; preds = %dec_label_pc_153f
  %53 = bitcast i64* %arg2 to i32*, !insn.addr !97
  store i32 %stack_var_-44.0.ph.reload, i32* %53, align 4, !insn.addr !97
  ret i64 %1, !insn.addr !98

; uselistorder directives
  uselistorder i64 %stack_var_-40.2.reload, { 1, 0 }
  uselistorder i32 %stack_var_-44.0.ph.reload, { 2, 0, 1 }
  uselistorder i64 %39, { 1, 0 }
  uselistorder i64 %stack_var_-40.1.lcssa.reload, { 1, 0, 2 }
  uselistorder i8* %5, { 1, 0, 2 }
  uselistorder i64 %stack_var_-40.0.reload, { 4, 0, 1, 2, 3 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %stack_var_-40.0.reg2mem, { 1, 2, 0 }
  uselistorder i8** %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-40.12.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-40.2.ph.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-44.0.ph.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_14c6, { 1, 0, 2 }
  uselistorder label %dec_label_pc_149e, { 1, 0 }
}

define i64 @strip_punc(i64 %arg1) local_unnamed_addr {
dec_label_pc_155d:
  %stack_var_-28.1.lcssa.reg2mem = alloca i32, !insn.addr !99
  %stack_var_-28.0.reg2mem = alloca i32, !insn.addr !99
  %stack_var_-28.11.reg2mem = alloca i32, !insn.addr !99
  %indvars.iv.reg2mem = alloca i64, !insn.addr !99
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !100
  %1 = call i32 @strlen(i8* %0), !insn.addr !100
  %2 = add i32 %1, 1, !insn.addr !101
  %3 = call i64* @malloc(i32 %2), !insn.addr !102
  %4 = ptrtoint i64* %3 to i64, !insn.addr !102
  %5 = icmp sgt i32 %1, 0, !insn.addr !103
  store i32 0, i32* %stack_var_-28.1.lcssa.reg2mem, !insn.addr !103
  br i1 %5, label %dec_label_pc_15a0.preheader, label %dec_label_pc_1610, !insn.addr !103

dec_label_pc_15a0.preheader:                      ; preds = %dec_label_pc_155d
  %wide.trip.count = zext i32 %1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %stack_var_-28.11.reg2mem
  br label %dec_label_pc_15a0

dec_label_pc_15a0:                                ; preds = %dec_label_pc_15a0.preheader, %dec_label_pc_1604
  %stack_var_-28.11.reload = load i32, i32* %stack_var_-28.11.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = call i16** @__ctype_b_loc(), !insn.addr !104
  %7 = load i16*, i16** %6, align 8, !insn.addr !105
  %8 = ptrtoint i16* %7 to i64, !insn.addr !105
  %9 = add i64 %indvars.iv.reload, %arg1, !insn.addr !106
  %10 = inttoptr i64 %9 to i8*, !insn.addr !107
  %11 = load i8, i8* %10, align 1, !insn.addr !107
  %12 = sext i8 %11 to i64, !insn.addr !108
  %13 = mul i64 %12, 2, !insn.addr !109
  %14 = add i64 %13, %8, !insn.addr !110
  %15 = inttoptr i64 %14 to i16*, !insn.addr !111
  %16 = load i16, i16* %15, align 2, !insn.addr !111
  %17 = zext i16 %16 to i32, !insn.addr !112
  %18 = and i32 %17, ptrtoint (i32* @global_var_400 to i32), !insn.addr !112
  %19 = icmp eq i32 %18, 0, !insn.addr !113
  store i32 %stack_var_-28.11.reload, i32* %stack_var_-28.0.reg2mem, !insn.addr !114
  br i1 %19, label %dec_label_pc_1604, label %dec_label_pc_15d1, !insn.addr !114

dec_label_pc_15d1:                                ; preds = %dec_label_pc_15a0
  %20 = sext i8 %11 to i32, !insn.addr !115
  %21 = call i32 @tolower(i32 %20), !insn.addr !116
  %22 = add i32 %stack_var_-28.11.reload, 1, !insn.addr !117
  %23 = sext i32 %stack_var_-28.11.reload to i64, !insn.addr !118
  %24 = add i64 %23, %4, !insn.addr !119
  %25 = trunc i32 %21 to i8, !insn.addr !120
  %26 = inttoptr i64 %24 to i8*, !insn.addr !120
  store i8 %25, i8* %26, align 1, !insn.addr !120
  store i32 %22, i32* %stack_var_-28.0.reg2mem, !insn.addr !120
  br label %dec_label_pc_1604, !insn.addr !120

dec_label_pc_1604:                                ; preds = %dec_label_pc_15d1, %dec_label_pc_15a0
  %stack_var_-28.0.reload = load i32, i32* %stack_var_-28.0.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !103
  store i32 %stack_var_-28.0.reload, i32* %stack_var_-28.11.reg2mem, !insn.addr !103
  store i32 %stack_var_-28.0.reload, i32* %stack_var_-28.1.lcssa.reg2mem, !insn.addr !103
  br i1 %exitcond, label %dec_label_pc_1610, label %dec_label_pc_15a0, !insn.addr !103

dec_label_pc_1610:                                ; preds = %dec_label_pc_1604, %dec_label_pc_155d
  %stack_var_-28.1.lcssa.reload = load i32, i32* %stack_var_-28.1.lcssa.reg2mem
  %27 = sext i32 %stack_var_-28.1.lcssa.reload to i64, !insn.addr !121
  %28 = add i64 %27, %4, !insn.addr !122
  %29 = inttoptr i64 %28 to i8*, !insn.addr !123
  store i8 0, i8* %29, align 1, !insn.addr !123
  ret i64 %4, !insn.addr !124

; uselistorder directives
  uselistorder i32 %stack_var_-28.11.reload, { 2, 1, 0 }
  uselistorder i64 %4, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-28.11.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_15a0, { 1, 0 }
}

define i64 @add_word(i64 %arg1) local_unnamed_addr {
dec_label_pc_1626:
  %rax.0.reg2mem = alloca i64, !insn.addr !125
  %storemerge6.reg2mem = alloca i32, !insn.addr !125
  %storemerge27.reg2mem = alloca i32, !insn.addr !125
  %0 = call i64 @strip_punc(i64 %arg1), !insn.addr !126
  %1 = inttoptr i64 %0 to i8*, !insn.addr !127
  %2 = call i32 @strlen(i8* %1), !insn.addr !128
  %3 = sext i32 %2 to i64, !insn.addr !128
  %4 = icmp eq i32 %2, 0, !insn.addr !129
  %5 = icmp sgt i32 %2, 50, !insn.addr !130
  %or.cond = or i1 %4, %5
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !131
  br i1 %or.cond, label %dec_label_pc_1744, label %dec_label_pc_16ab.preheader, !insn.addr !131

dec_label_pc_16ab.preheader:                      ; preds = %dec_label_pc_1626
  %6 = icmp sgt i32 %2, 0, !insn.addr !132
  store i32 0, i32* %storemerge27.reg2mem, !insn.addr !132
  br i1 %6, label %dec_label_pc_1672, label %dec_label_pc_1726.preheader, !insn.addr !132

dec_label_pc_1672:                                ; preds = %dec_label_pc_16ab.preheader, %dec_label_pc_16ab
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %7 = call i16** @__ctype_b_loc(), !insn.addr !133
  %8 = load i16*, i16** %7, align 8, !insn.addr !134
  %9 = ptrtoint i16* %8 to i64, !insn.addr !134
  %10 = sext i32 %storemerge27.reload to i64, !insn.addr !135
  %11 = add i64 %0, %10, !insn.addr !136
  %12 = inttoptr i64 %11 to i8*, !insn.addr !137
  %13 = load i8, i8* %12, align 1, !insn.addr !137
  %14 = sext i8 %13 to i64, !insn.addr !138
  %15 = mul i64 %14, 2, !insn.addr !139
  %16 = add i64 %15, %9, !insn.addr !140
  %17 = inttoptr i64 %16 to i16*, !insn.addr !141
  %18 = load i16, i16* %17, align 2, !insn.addr !141
  %19 = zext i16 %18 to i64, !insn.addr !142
  %20 = and i64 %19, zext (i32 ptrtoint (i32* @global_var_400 to i32) to i64), !insn.addr !142
  %21 = icmp eq i64 %20, 0, !insn.addr !143
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !144
  br i1 %21, label %dec_label_pc_1744, label %dec_label_pc_16ab, !insn.addr !144

dec_label_pc_16ab:                                ; preds = %dec_label_pc_1672
  %22 = add nuw i32 %storemerge27.reload, 1, !insn.addr !145
  %23 = icmp slt i32 %22, %2, !insn.addr !132
  store i32 %22, i32* %storemerge27.reg2mem, !insn.addr !132
  br i1 %23, label %dec_label_pc_1672, label %dec_label_pc_1726.preheader, !insn.addr !132

dec_label_pc_1726.preheader:                      ; preds = %dec_label_pc_16ab, %dec_label_pc_16ab.preheader
  store i32 0, i32* %storemerge6.reg2mem, !insn.addr !146
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3e7 to i32), i32 0), label %dec_label_pc_172f, label %dec_label_pc_16bc, !insn.addr !146

dec_label_pc_16bc:                                ; preds = %dec_label_pc_1726.preheader, %dec_label_pc_1726
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %24 = sext i32 %storemerge6.reload to i64, !insn.addr !147
  %25 = mul i64 %24, 8, !insn.addr !148
  %26 = add i64 %25, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !149
  %27 = inttoptr i64 %26 to i64*
  %28 = load i64, i64* %27, align 8, !insn.addr !149
  %29 = icmp eq i64 %28, 0, !insn.addr !150
  %30 = icmp eq i1 %29, false, !insn.addr !151
  br i1 %30, label %dec_label_pc_16f7, label %dec_label_pc_16d9, !insn.addr !151

dec_label_pc_16d9:                                ; preds = %dec_label_pc_16bc
  store i64 %0, i64* %27, align 8, !insn.addr !152
  store i64 %0, i64* %rax.0.reg2mem, !insn.addr !153
  br label %dec_label_pc_1744, !insn.addr !153

dec_label_pc_16f7:                                ; preds = %dec_label_pc_16bc
  %31 = inttoptr i64 %28 to i8*, !insn.addr !154
  %32 = call i32 @strcmp(i8* %31, i8* %1), !insn.addr !154
  %33 = icmp eq i32 %32, 0, !insn.addr !155
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !156
  br i1 %33, label %dec_label_pc_1744, label %dec_label_pc_1726, !insn.addr !156

dec_label_pc_1726:                                ; preds = %dec_label_pc_16f7
  %34 = add i32 %storemerge6.reload, 1, !insn.addr !157
  %35 = icmp sgt i32 %34, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !146
  store i32 %34, i32* %storemerge6.reg2mem, !insn.addr !146
  br i1 %35, label %dec_label_pc_172f, label %dec_label_pc_16bc, !insn.addr !146

dec_label_pc_172f:                                ; preds = %dec_label_pc_1726, %dec_label_pc_1726.preheader
  %36 = inttoptr i64 %0 to i64*
  call void @free(i64* %36), !insn.addr !158
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !159
  br label %dec_label_pc_1744, !insn.addr !159

dec_label_pc_1744:                                ; preds = %dec_label_pc_1672, %dec_label_pc_16f7, %dec_label_pc_1626, %dec_label_pc_16d9, %dec_label_pc_172f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !160

; uselistorder directives
  uselistorder i32 %2, { 1, 0, 2, 3, 4 }
  uselistorder i64 %0, { 2, 0, 3, 1, 4 }
  uselistorder i32* %storemerge27.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge6.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 2, 3, 1, 5 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 1, 0 }
  uselistorder i16** ()* @__ctype_b_loc, { 1, 2, 0, 3, 4 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1744, { 4, 1, 3, 0, 2 }
  uselistorder label %dec_label_pc_16bc, { 1, 0 }
  uselistorder label %dec_label_pc_1672, { 1, 0 }
}

define i64 @check_spelling(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1746:
  %rax.0.reg2mem = alloca i64, !insn.addr !161
  %stack_var_-32.1.reg2mem = alloca i32, !insn.addr !161
  %stack_var_-32.0.reg2mem = alloca i32, !insn.addr !161
  %storemerge34.reg2mem = alloca i32, !insn.addr !161
  %stack_var_-32.25.reg2mem = alloca i32, !insn.addr !161
  %indvars.iv.reg2mem = alloca i64, !insn.addr !161
  %0 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !162
  %1 = call i32 @puts(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2047, i64 0, i64 0)), !insn.addr !163
  %2 = trunc i64 %arg2 to i32, !insn.addr !164
  %3 = icmp sgt i32 %2, 0, !insn.addr !165
  br i1 %3, label %dec_label_pc_178a.preheader, label %dec_label_pc_1878, !insn.addr !165

dec_label_pc_178a.preheader:                      ; preds = %dec_label_pc_1746
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %stack_var_-32.25.reg2mem
  br label %dec_label_pc_178a

dec_label_pc_178a:                                ; preds = %dec_label_pc_178a.preheader, %dec_label_pc_1862
  %stack_var_-32.25.reload = load i32, i32* %stack_var_-32.25.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = mul i64 %indvars.iv.reload, 8, !insn.addr !166
  %5 = add i64 %4, %arg1, !insn.addr !167
  %6 = inttoptr i64 %5 to i64*, !insn.addr !168
  %7 = load i64, i64* %6, align 8, !insn.addr !168
  %8 = call i64 @strip_punc(i64 %7), !insn.addr !169
  %9 = inttoptr i64 %8 to i8*, !insn.addr !170
  %10 = load i8, i8* %9, align 1, !insn.addr !171
  %11 = icmp eq i8 %10, 0, !insn.addr !172
  store i32 %stack_var_-32.25.reload, i32* %stack_var_-32.1.reg2mem, !insn.addr !173
  br i1 %11, label %dec_label_pc_1862, label %dec_label_pc_1821.preheader, !insn.addr !173

dec_label_pc_1821.preheader:                      ; preds = %dec_label_pc_178a
  store i32 0, i32* %storemerge34.reg2mem, !insn.addr !174
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3e7 to i32), i32 0), label %dec_label_pc_1830.critedge, label %dec_label_pc_17cc, !insn.addr !174

dec_label_pc_17cc:                                ; preds = %dec_label_pc_1821.preheader, %dec_label_pc_181d
  %storemerge34.reload = load i32, i32* %storemerge34.reg2mem
  %12 = sext i32 %storemerge34.reload to i64, !insn.addr !175
  %13 = mul i64 %12, 8, !insn.addr !176
  %14 = add i64 %13, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !177
  %15 = inttoptr i64 %14 to i64*, !insn.addr !177
  %16 = load i64, i64* %15, align 8, !insn.addr !177
  %17 = icmp eq i64 %16, 0, !insn.addr !178
  br i1 %17, label %dec_label_pc_181d, label %dec_label_pc_17e9, !insn.addr !179

dec_label_pc_17e9:                                ; preds = %dec_label_pc_17cc
  %18 = inttoptr i64 %16 to i8*, !insn.addr !180
  %19 = call i32 @strcmp(i8* %18, i8* %9), !insn.addr !180
  %20 = icmp eq i32 %19, 0, !insn.addr !181
  %21 = icmp eq i1 %20, false, !insn.addr !182
  store i32 %stack_var_-32.25.reload, i32* %stack_var_-32.0.reg2mem, !insn.addr !182
  br i1 %21, label %dec_label_pc_181d, label %dec_label_pc_1853, !insn.addr !182

dec_label_pc_181d:                                ; preds = %dec_label_pc_17e9, %dec_label_pc_17cc
  %22 = add i32 %storemerge34.reload, 1, !insn.addr !183
  %23 = icmp sgt i32 %22, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !174
  store i32 %22, i32* %storemerge34.reg2mem, !insn.addr !174
  br i1 %23, label %dec_label_pc_1830.critedge, label %dec_label_pc_17cc, !insn.addr !174

dec_label_pc_1830.critedge:                       ; preds = %dec_label_pc_181d, %dec_label_pc_1821.preheader
  %24 = load i64, i64* %6, align 8, !insn.addr !184
  %25 = inttoptr i64 %24 to i8*, !insn.addr !185
  %26 = call i32 @puts(i8* %25), !insn.addr !185
  %27 = add i32 %stack_var_-32.25.reload, 1, !insn.addr !186
  store i32 %27, i32* %stack_var_-32.0.reg2mem, !insn.addr !186
  br label %dec_label_pc_1853, !insn.addr !186

dec_label_pc_1853:                                ; preds = %dec_label_pc_17e9, %dec_label_pc_1830.critedge
  %stack_var_-32.0.reload = load i32, i32* %stack_var_-32.0.reg2mem
  %28 = inttoptr i64 %8 to i64*
  call void @free(i64* %28), !insn.addr !187
  store i32 %stack_var_-32.0.reload, i32* %stack_var_-32.1.reg2mem, !insn.addr !188
  br label %dec_label_pc_1862, !insn.addr !188

dec_label_pc_1862:                                ; preds = %dec_label_pc_178a, %dec_label_pc_1853
  %stack_var_-32.1.reload = load i32, i32* %stack_var_-32.1.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !165
  store i32 %stack_var_-32.1.reload, i32* %stack_var_-32.25.reg2mem, !insn.addr !165
  br i1 %exitcond, label %dec_label_pc_1872, label %dec_label_pc_178a, !insn.addr !165

dec_label_pc_1872:                                ; preds = %dec_label_pc_1862
  %29 = icmp eq i32 %stack_var_-32.1.reload, 0, !insn.addr !189
  %30 = icmp eq i1 %29, false, !insn.addr !190
  store i64 %wide.trip.count, i64* %rax.0.reg2mem, !insn.addr !190
  br i1 %30, label %dec_label_pc_1887, label %dec_label_pc_1878, !insn.addr !190

dec_label_pc_1878:                                ; preds = %dec_label_pc_1746, %dec_label_pc_1872
  %31 = call i32 @puts(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !191
  %32 = sext i32 %31 to i64, !insn.addr !191
  store i64 %32, i64* %rax.0.reg2mem, !insn.addr !191
  br label %dec_label_pc_1887, !insn.addr !191

dec_label_pc_1887:                                ; preds = %dec_label_pc_1878, %dec_label_pc_1872
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !192

; uselistorder directives
  uselistorder i32 %stack_var_-32.25.reload, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-32.25.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge34.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-32.0.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*, i8*)* @strcmp, { 1, 0, 2 }
  uselistorder i8 0, { 2, 3, 6, 4, 5, 0, 7, 8, 1 }
  uselistorder i64 (i64)* @strip_punc, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 2, 3, 1, 0, 4 }
  uselistorder label %dec_label_pc_1878, { 1, 0 }
  uselistorder label %dec_label_pc_1862, { 1, 0 }
  uselistorder label %dec_label_pc_1853, { 1, 0 }
  uselistorder label %dec_label_pc_17cc, { 1, 0 }
  uselistorder label %dec_label_pc_178a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_188a:
  %rax.0.reg2mem = alloca i64, !insn.addr !193
  %storemerge.reg2mem = alloca i64, !insn.addr !193
  %storemerge48.reg2mem = alloca i32, !insn.addr !193
  %storemerge59.reg2mem = alloca i32, !insn.addr !193
  %.reg2mem14 = alloca i64, !insn.addr !193
  %storemerge610.reg2mem = alloca i32, !insn.addr !193
  %.reg2mem12 = alloca i64, !insn.addr !193
  %storemerge711.reg2mem = alloca i32, !insn.addr !193
  %.reg2mem = alloca i64, !insn.addr !193
  %stack_var_-68 = alloca i32, align 4
  %stack_var_-72 = alloca i32, align 4
  %0 = trunc i64 %argc to i32, !insn.addr !194
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !195
  %2 = icmp sgt i32 %0, 2, !insn.addr !196
  br i1 %2, label %dec_label_pc_18da, label %dec_label_pc_18b2, !insn.addr !196

dec_label_pc_18b2:                                ; preds = %dec_label_pc_188a
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([41 x i8], [41 x i8]* @global_var_2090, i64 0, i64 0), i8** %argv), !insn.addr !197
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !198
  br label %dec_label_pc_1a6b, !insn.addr !198

dec_label_pc_18da:                                ; preds = %dec_label_pc_188a
  %4 = ptrtoint i8** %argv to i64, !insn.addr !199
  %5 = add i64 %4, 8, !insn.addr !200
  %6 = inttoptr i64 %5 to i64*, !insn.addr !201
  %7 = load i64, i64* %6, align 8, !insn.addr !201
  %8 = call i64 @read_file(i64 %7), !insn.addr !202
  %9 = bitcast i32* %stack_var_-72 to i64*, !insn.addr !203
  %10 = call i64 @tokenize(i64 %8, i64* nonnull %9), !insn.addr !203
  %11 = add i64 %4, 16, !insn.addr !204
  %12 = inttoptr i64 %11 to i64*, !insn.addr !205
  %13 = load i64, i64* %12, align 8, !insn.addr !205
  %14 = call i64 @read_file(i64 %13), !insn.addr !206
  %15 = bitcast i32* %stack_var_-68 to i64*, !insn.addr !207
  %16 = call i64 @tokenize(i64 %14, i64* nonnull %15), !insn.addr !207
  %17 = load i32, i32* %stack_var_-72, align 4, !insn.addr !208
  %18 = icmp eq i32 %17, 0, !insn.addr !209
  store i64 0, i64* %.reg2mem, !insn.addr !209
  store i32 0, i32* %storemerge711.reg2mem, !insn.addr !209
  br i1 %18, label %dec_label_pc_196a, label %dec_label_pc_193f, !insn.addr !209

dec_label_pc_193f:                                ; preds = %dec_label_pc_18da, %dec_label_pc_193f
  %storemerge711.reload = load i32, i32* %storemerge711.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %19 = mul i64 %.reload, 8, !insn.addr !210
  %20 = add i64 %19, %10, !insn.addr !211
  %21 = inttoptr i64 %20 to i64*, !insn.addr !212
  %22 = load i64, i64* %21, align 8, !insn.addr !212
  %23 = call i64 @add_word(i64 %22), !insn.addr !213
  %24 = add i32 %storemerge711.reload, 1, !insn.addr !214
  %25 = load i32, i32* %stack_var_-72, align 4, !insn.addr !208
  %26 = zext i32 %25 to i64, !insn.addr !208
  %27 = sext i32 %24 to i64, !insn.addr !209
  %28 = icmp slt i64 %27, %26, !insn.addr !209
  store i64 %27, i64* %.reg2mem, !insn.addr !209
  store i32 %24, i32* %storemerge711.reg2mem, !insn.addr !209
  br i1 %28, label %dec_label_pc_193f, label %dec_label_pc_196a, !insn.addr !209

dec_label_pc_196a:                                ; preds = %dec_label_pc_193f, %dec_label_pc_18da
  %29 = load i32, i32* %stack_var_-68, align 4, !insn.addr !215
  %30 = zext i32 %29 to i64, !insn.addr !216
  %31 = call i64 @check_spelling(i64 %16, i64 %30), !insn.addr !217
  %32 = load i32, i32* %stack_var_-72, align 4, !insn.addr !218
  %33 = icmp eq i32 %32, 0, !insn.addr !219
  store i64 0, i64* %.reg2mem12, !insn.addr !219
  store i32 0, i32* %storemerge610.reg2mem, !insn.addr !219
  br i1 %33, label %dec_label_pc_19af, label %dec_label_pc_1984, !insn.addr !219

dec_label_pc_1984:                                ; preds = %dec_label_pc_196a, %dec_label_pc_1984
  %storemerge610.reload = load i32, i32* %storemerge610.reg2mem
  %.reload13 = load i64, i64* %.reg2mem12
  %34 = mul i64 %.reload13, 8, !insn.addr !220
  %35 = add i64 %34, %10, !insn.addr !221
  %36 = inttoptr i64 %35 to i64*, !insn.addr !222
  %37 = load i64, i64* %36, align 8, !insn.addr !222
  %38 = inttoptr i64 %37 to i64*, !insn.addr !223
  call void @free(i64* %38), !insn.addr !223
  %39 = add i32 %storemerge610.reload, 1, !insn.addr !224
  %40 = load i32, i32* %stack_var_-72, align 4, !insn.addr !218
  %41 = zext i32 %40 to i64, !insn.addr !218
  %42 = sext i32 %39 to i64, !insn.addr !219
  %43 = icmp slt i64 %42, %41, !insn.addr !219
  store i64 %42, i64* %.reg2mem12, !insn.addr !219
  store i32 %39, i32* %storemerge610.reg2mem, !insn.addr !219
  br i1 %43, label %dec_label_pc_1984, label %dec_label_pc_19af, !insn.addr !219

dec_label_pc_19af:                                ; preds = %dec_label_pc_1984, %dec_label_pc_196a
  %44 = inttoptr i64 %8 to i64*, !insn.addr !225
  call void @free(i64* %44), !insn.addr !225
  %45 = inttoptr i64 %10 to i64*, !insn.addr !226
  call void @free(i64* %45), !insn.addr !226
  %46 = load i32, i32* %stack_var_-68, align 4, !insn.addr !227
  %47 = icmp eq i32 %46, 0, !insn.addr !228
  store i64 0, i64* %.reg2mem14, !insn.addr !228
  store i32 0, i32* %storemerge59.reg2mem, !insn.addr !228
  br i1 %47, label %dec_label_pc_19fb, label %dec_label_pc_19d0, !insn.addr !228

dec_label_pc_19d0:                                ; preds = %dec_label_pc_19af, %dec_label_pc_19d0
  %storemerge59.reload = load i32, i32* %storemerge59.reg2mem
  %.reload15 = load i64, i64* %.reg2mem14
  %48 = mul i64 %.reload15, 8, !insn.addr !229
  %49 = add i64 %48, %16, !insn.addr !230
  %50 = inttoptr i64 %49 to i64*, !insn.addr !231
  %51 = load i64, i64* %50, align 8, !insn.addr !231
  %52 = inttoptr i64 %51 to i64*, !insn.addr !232
  call void @free(i64* %52), !insn.addr !232
  %53 = add i32 %storemerge59.reload, 1, !insn.addr !233
  %54 = load i32, i32* %stack_var_-68, align 4, !insn.addr !227
  %55 = zext i32 %54 to i64, !insn.addr !227
  %56 = sext i32 %53 to i64, !insn.addr !228
  %57 = icmp slt i64 %56, %55, !insn.addr !228
  store i64 %56, i64* %.reg2mem14, !insn.addr !228
  store i32 %53, i32* %storemerge59.reg2mem, !insn.addr !228
  br i1 %57, label %dec_label_pc_19d0, label %dec_label_pc_19fb, !insn.addr !228

dec_label_pc_19fb:                                ; preds = %dec_label_pc_19d0, %dec_label_pc_19af
  %58 = inttoptr i64 %14 to i64*, !insn.addr !234
  call void @free(i64* %58), !insn.addr !234
  %59 = inttoptr i64 %16 to i64*, !insn.addr !235
  call void @free(i64* %59), !insn.addr !235
  store i32 0, i32* %storemerge48.reg2mem, !insn.addr !236
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !236
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3e7 to i32), i32 0), label %dec_label_pc_1a6b, label %dec_label_pc_1a1c, !insn.addr !236

dec_label_pc_1a1c:                                ; preds = %dec_label_pc_19fb, %dec_label_pc_1a59
  %storemerge48.reload = load i32, i32* %storemerge48.reg2mem
  %60 = sext i32 %storemerge48.reload to i64, !insn.addr !237
  %61 = mul i64 %60, 8, !insn.addr !238
  %62 = add i64 %61, ptrtoint (i64* @global_var_4040 to i64), !insn.addr !239
  %63 = inttoptr i64 %62 to i64*, !insn.addr !239
  %64 = load i64, i64* %63, align 8, !insn.addr !239
  %65 = icmp eq i64 %64, 0, !insn.addr !240
  br i1 %65, label %dec_label_pc_1a59, label %dec_label_pc_1a39, !insn.addr !241

dec_label_pc_1a39:                                ; preds = %dec_label_pc_1a1c
  %66 = inttoptr i64 %64 to i64*, !insn.addr !242
  call void @free(i64* %66), !insn.addr !242
  br label %dec_label_pc_1a59, !insn.addr !242

dec_label_pc_1a59:                                ; preds = %dec_label_pc_1a39, %dec_label_pc_1a1c
  %67 = add i32 %storemerge48.reload, 1, !insn.addr !243
  %68 = icmp sgt i32 %67, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !236
  store i32 %67, i32* %storemerge48.reg2mem, !insn.addr !236
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !236
  br i1 %68, label %dec_label_pc_1a6b, label %dec_label_pc_1a1c, !insn.addr !236

dec_label_pc_1a6b:                                ; preds = %dec_label_pc_1a59, %dec_label_pc_19fb, %dec_label_pc_18b2
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %69 = call i64 @__readfsqword(i64 40), !insn.addr !244
  %70 = icmp eq i64 %1, %69, !insn.addr !244
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !245
  br i1 %70, label %dec_label_pc_1a7f, label %dec_label_pc_1a7a, !insn.addr !245

dec_label_pc_1a7a:                                ; preds = %dec_label_pc_1a6b
  call void @__stack_chk_fail(), !insn.addr !246
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !246
  br label %dec_label_pc_1a7f, !insn.addr !246

dec_label_pc_1a7f:                                ; preds = %dec_label_pc_1a7a, %dec_label_pc_1a6b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !247

; uselistorder directives
  uselistorder i64 %16, { 1, 0, 2 }
  uselistorder i64 %10, { 2, 0, 1 }
  uselistorder i32* %stack_var_-72, { 3, 1, 2, 0, 4 }
  uselistorder i32* %stack_var_-68, { 2, 0, 1, 3 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge711.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem12, { 2, 0, 1 }
  uselistorder i32* %storemerge610.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem14, { 2, 0, 1 }
  uselistorder i32* %storemerge59.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge48.reg2mem, { 2, 0, 1 }
  uselistorder i1 false, { 2, 1, 3, 5, 4, 6, 7, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e7 to i32), { 3, 2, 1, 0 }
  uselistorder void (i64*)* @free, { 2, 1, 5, 3, 0, 7, 8, 4, 6, 9 }
  uselistorder i32 0, { 0, 1, 11, 2, 12, 3, 13, 21, 20, 4, 5, 14, 22, 17, 6, 7, 15, 23, 24, 9, 8, 16, 25, 26, 10, 18, 19 }
  uselistorder i64 (i64, i64*)* @tokenize, { 1, 0 }
  uselistorder i64 (i64)* @read_file, { 1, 0 }
  uselistorder i64 8, { 0, 1, 2, 3, 8, 4, 5, 6, 7 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 27, 1, 2, 3, 4, 15, 16, 17, 18, 28, 5, 19, 20, 21, 22, 7, 29, 6, 23, 8, 24, 25, 10, 11, 30, 12, 9, 31, 13, 14, 26 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1a1c, { 1, 0 }
  uselistorder label %dec_label_pc_19d0, { 1, 0 }
  uselistorder label %dec_label_pc_1984, { 1, 0 }
  uselistorder label %dec_label_pc_193f, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1a84:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !248

; uselistorder directives
  uselistorder i32 1, { 1, 40, 41, 42, 43, 37, 38, 10, 9, 8, 7, 6, 5, 4, 3, 2, 45, 44, 16, 15, 14, 13, 12, 11, 46, 47, 19, 18, 17, 32, 48, 23, 22, 21, 20, 33, 34, 30, 29, 28, 27, 26, 25, 24, 35, 49, 36, 0, 39, 31 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @rewind(%_IO_FILE*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i32 @tolower(i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i16** @__ctype_b_loc() local_unnamed_addr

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
!6 = !{i64 4420}
!7 = !{i64 4436}
!8 = !{i64 4452}
!9 = !{i64 4468}
!10 = !{i64 4484}
!11 = !{i64 4500}
!12 = !{i64 4516}
!13 = !{i64 4532}
!14 = !{i64 4548}
!15 = !{i64 4564}
!16 = !{i64 4580}
!17 = !{i64 4596}
!18 = !{i64 4612}
!19 = !{i64 4628}
!20 = !{i64 4644}
!21 = !{i64 4660}
!22 = !{i64 4676}
!23 = !{i64 4692}
!24 = !{i64 4735}
!25 = !{i64 4741}
!26 = !{i64 4792}
!27 = !{i64 4856}
!28 = !{i64 4868}
!29 = !{i64 4875}
!30 = !{i64 4878}
!31 = !{i64 4889}
!32 = !{i64 4891}
!33 = !{i64 4898}
!34 = !{i64 4903}
!35 = !{i64 4908}
!36 = !{i64 4916}
!37 = !{i64 4920}
!38 = !{i64 4932}
!39 = !{i64 4970}
!40 = !{i64 4979}
!41 = !{i64 4984}
!42 = !{i64 5008}
!43 = !{i64 5018}
!44 = !{i64 5040}
!45 = !{i64 5052}
!46 = !{i64 5067}
!47 = !{i64 5075}
!48 = !{i64 5083}
!49 = !{i64 5114}
!50 = !{i64 5126}
!51 = !{i64 5134}
!52 = !{i64 5141}
!53 = !{i64 5144}
!54 = !{i64 5152}
!55 = !{i64 5153}
!56 = !{i64 5178}
!57 = !{i64 5202}
!58 = !{i64 5212}
!59 = !{i64 5217}
!60 = !{i64 5224}
!61 = !{i64 5227}
!62 = !{i64 5231}
!63 = !{i64 5234}
!64 = !{i64 5237}
!65 = !{i64 5243}
!66 = !{i64 5248}
!67 = !{i64 5250}
!68 = !{i64 5207}
!69 = !{i64 5274}
!70 = !{i64 5276}
!71 = !{i64 5262}
!72 = !{i64 5271}
!73 = !{i64 5278}
!74 = !{i64 5283}
!75 = !{i64 5290}
!76 = !{i64 5293}
!77 = !{i64 5297}
!78 = !{i64 5300}
!79 = !{i64 5303}
!80 = !{i64 5309}
!81 = !{i64 5314}
!82 = !{i64 5316}
!83 = !{i64 5322}
!84 = !{i64 5329}
!85 = !{i64 5346}
!86 = !{i64 5380}
!87 = !{i64 5400}
!88 = !{i64 5403}
!89 = !{i64 5409}
!90 = !{i64 5415}
!91 = !{i64 5417}
!92 = !{i64 5429}
!93 = !{i64 5436}
!94 = !{i64 5443}
!95 = !{i64 5446}
!96 = !{i64 5448}
!97 = !{i64 5461}
!98 = !{i64 5468}
!99 = !{i64 5469}
!100 = !{i64 5492}
!101 = !{i64 5503}
!102 = !{i64 5511}
!103 = !{i64 5646}
!104 = !{i64 5536}
!105 = !{i64 5541}
!106 = !{i64 5554}
!107 = !{i64 5557}
!108 = !{i64 5560}
!109 = !{i64 5564}
!110 = !{i64 5567}
!111 = !{i64 5570}
!112 = !{i64 5576}
!113 = !{i64 5581}
!114 = !{i64 5583}
!115 = !{i64 5604}
!116 = !{i64 5606}
!117 = !{i64 5616}
!118 = !{i64 5622}
!119 = !{i64 5629}
!120 = !{i64 5634}
!121 = !{i64 5651}
!122 = !{i64 5658}
!123 = !{i64 5661}
!124 = !{i64 5669}
!125 = !{i64 5670}
!126 = !{i64 5693}
!127 = !{i64 5698}
!128 = !{i64 5709}
!129 = !{i64 5717}
!130 = !{i64 5731}
!131 = !{i64 5721}
!132 = !{i64 5809}
!133 = !{i64 5746}
!134 = !{i64 5751}
!135 = !{i64 5757}
!136 = !{i64 5764}
!137 = !{i64 5767}
!138 = !{i64 5770}
!139 = !{i64 5774}
!140 = !{i64 5777}
!141 = !{i64 5780}
!142 = !{i64 5786}
!143 = !{i64 5791}
!144 = !{i64 5793}
!145 = !{i64 5799}
!146 = !{i64 5933}
!147 = !{i64 5823}
!148 = !{i64 5825}
!149 = !{i64 5840}
!150 = !{i64 5844}
!151 = !{i64 5847}
!152 = !{i64 5873}
!153 = !{i64 5877}
!154 = !{i64 5913}
!155 = !{i64 5918}
!156 = !{i64 5920}
!157 = !{i64 5922}
!158 = !{i64 5942}
!159 = !{i64 5947}
!160 = !{i64 5957}
!161 = !{i64 5958}
!162 = !{i64 5987}
!163 = !{i64 6002}
!164 = !{i64 6249}
!165 = !{i64 6252}
!166 = !{i64 6031}
!167 = !{i64 6043}
!168 = !{i64 6046}
!169 = !{i64 6052}
!170 = !{i64 6057}
!171 = !{i64 6072}
!172 = !{i64 6075}
!173 = !{i64 6077}
!174 = !{i64 6184}
!175 = !{i64 6095}
!176 = !{i64 6097}
!177 = !{i64 6112}
!178 = !{i64 6116}
!179 = !{i64 6119}
!180 = !{i64 6155}
!181 = !{i64 6160}
!182 = !{i64 6162}
!183 = !{i64 6173}
!184 = !{i64 6212}
!185 = !{i64 6218}
!186 = !{i64 6223}
!187 = !{i64 6234}
!188 = !{i64 6239}
!189 = !{i64 6258}
!190 = !{i64 6262}
!191 = !{i64 6274}
!192 = !{i64 6281}
!193 = !{i64 6282}
!194 = !{i64 6294}
!195 = !{i64 6301}
!196 = !{i64 6320}
!197 = !{i64 6347}
!198 = !{i64 6357}
!199 = !{i64 6362}
!200 = !{i64 6366}
!201 = !{i64 6370}
!202 = !{i64 6376}
!203 = !{i64 6399}
!204 = !{i64 6412}
!205 = !{i64 6416}
!206 = !{i64 6422}
!207 = !{i64 6445}
!208 = !{i64 6498}
!209 = !{i64 6504}
!210 = !{i64 6468}
!211 = !{i64 6480}
!212 = !{i64 6483}
!213 = !{i64 6489}
!214 = !{i64 6494}
!215 = !{i64 6506}
!216 = !{i64 6513}
!217 = !{i64 6518}
!218 = !{i64 6567}
!219 = !{i64 6573}
!220 = !{i64 6537}
!221 = !{i64 6549}
!222 = !{i64 6552}
!223 = !{i64 6558}
!224 = !{i64 6563}
!225 = !{i64 6582}
!226 = !{i64 6594}
!227 = !{i64 6643}
!228 = !{i64 6649}
!229 = !{i64 6613}
!230 = !{i64 6625}
!231 = !{i64 6628}
!232 = !{i64 6634}
!233 = !{i64 6639}
!234 = !{i64 6658}
!235 = !{i64 6670}
!236 = !{i64 6756}
!237 = !{i64 6687}
!238 = !{i64 6689}
!239 = !{i64 6704}
!240 = !{i64 6708}
!241 = !{i64 6711}
!242 = !{i64 6740}
!243 = !{i64 6745}
!244 = !{i64 6767}
!245 = !{i64 6776}
!246 = !{i64 6778}
!247 = !{i64 6784}
!248 = !{i64 6800}
