source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_870 = local_unnamed_addr global i64 60129542151
@global_var_200a = constant [19 x i8] c"virus_database.txt\00"
@global_var_2020 = constant [40 x i8] c"Error: Cannot open virus database file.\00"
@global_var_2048 = constant [33 x i8] c"Warning: Virus database is full.\00"
@global_var_206b = constant [3 x i8] c"rb\00"
@global_var_206e = constant [29 x i8] c"Error: Cannot open file %s.\0A\00"
@global_var_208b = constant [17 x i8] c"Virus found: %s\0A\00"
@global_var_209c = constant [12 x i8] c"example.exe\00"
@global_var_20a8 = constant [15 x i8] c"File is clean.\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c",\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_440 = global i32 0
@global_var_400 = global i32 0
@global_var_2008 = constant [2 x i8] c"r\00"
@global_var_2069 = constant [2 x i8] c",\00"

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

define i8* @function_10f0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i8* @function_1150(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i32 @function_1160(i32 %c) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @tolower(i32 %c), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %_IO_FILE* @function_1170(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i8* @function_1180(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !16
  ret i8* %0, !insn.addr !16
}

define void @function_1190(i32 %status) local_unnamed_addr {
dec_label_pc_1190:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5738, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @load_virus_database(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %indvars.iv.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-2072 = alloca i64, align 8
  %stack_var_-2136 = alloca i64, align 8
  %stack_var_-1048 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_200a, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !35
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !36
  %3 = icmp eq i1 %2, false, !insn.addr !37
  br i1 %3, label %dec_label_pc_1401.preheader, label %dec_label_pc_12ec, !insn.addr !37

dec_label_pc_1401.preheader:                      ; preds = %dec_label_pc_1289
  %4 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !38
  %5 = call i8* @fgets(i8* nonnull %4, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %1), !insn.addr !38
  %6 = icmp eq i8* %5, null, !insn.addr !39
  %7 = icmp eq i1 %6, false, !insn.addr !40
  br i1 %7, label %dec_label_pc_1305.lr.ph, label %dec_label_pc_1425, !insn.addr !40

dec_label_pc_1305.lr.ph:                          ; preds = %dec_label_pc_1401.preheader
  %8 = ptrtoint i64* %arg1 to i64
  %9 = bitcast i64* %stack_var_-2136 to i8*
  %10 = bitcast i64* %stack_var_-2072 to i8*
  %11 = ptrtoint i64* %stack_var_-2136 to i64
  %sext = mul i64 %arg2, 4294967296
  %12 = ashr exact i64 %sext, 32
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1305

dec_label_pc_12ec:                                ; preds = %dec_label_pc_1289
  %13 = call i32 @puts(i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !41
  call void @exit(i32 1), !insn.addr !42
  unreachable, !insn.addr !42

dec_label_pc_1305:                                ; preds = %dec_label_pc_1305.lr.ph, %dec_label_pc_1327
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %14 = icmp slt i64 %indvars.iv.reload, %12, !insn.addr !43
  br i1 %14, label %dec_label_pc_1327, label %dec_label_pc_1313, !insn.addr !43

dec_label_pc_1313:                                ; preds = %dec_label_pc_1305
  %15 = call i32 @puts(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !44
  br label %dec_label_pc_1425, !insn.addr !45

dec_label_pc_1327:                                ; preds = %dec_label_pc_1305
  %16 = call i8* @strtok(i8* nonnull %4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2069, i64 0, i64 0)), !insn.addr !46
  %17 = call i8* @strcpy(i8* nonnull %9, i8* %16), !insn.addr !47
  %18 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2069, i64 0, i64 0)), !insn.addr !48
  %19 = call i8* @strcpy(i8* nonnull %10, i8* %18), !insn.addr !49
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %20 = mul nuw nsw i64 %indvars.iv.reload, 1088, !insn.addr !50
  %21 = add i64 %20, %8, !insn.addr !51
  %22 = load i64, i64* %stack_var_-2136, align 8, !insn.addr !52
  %23 = inttoptr i64 %21 to i64*, !insn.addr !53
  store i64 %22, i64* %23, align 8, !insn.addr !53
  %24 = add i64 %21, add (i64 zext (i32 ptrtoint (i32* @global_var_440 to i32) to i64), i64 -8), !insn.addr !54
  %25 = inttoptr i64 %24 to i64*, !insn.addr !54
  %26 = add i64 %21, 8, !insn.addr !55
  %27 = and i64 %26, -8, !insn.addr !56
  %28 = sub i64 %21, %27, !insn.addr !57
  %29 = sub i64 %11, %28, !insn.addr !58
  %30 = add i64 %28, zext (i32 ptrtoint (i32* @global_var_440 to i32) to i64), !insn.addr !59
  %31 = udiv i64 %30, 8, !insn.addr !60
  %32 = urem i64 %31, 536870912, !insn.addr !61
  %33 = inttoptr i64 %29 to i8*, !insn.addr !62
  %34 = inttoptr i64 %27 to i8*, !insn.addr !62
  call void @__asm_rep_movsq_memcpy(i8* %34, i8* %33, i64 %32), !insn.addr !62
  %35 = call i8* @fgets(i8* nonnull %4, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %1), !insn.addr !38
  %36 = icmp eq i8* %35, null, !insn.addr !39
  %37 = icmp eq i1 %36, false, !insn.addr !40
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !40
  br i1 %37, label %dec_label_pc_1305, label %dec_label_pc_1425, !insn.addr !40

dec_label_pc_1425:                                ; preds = %dec_label_pc_1327, %dec_label_pc_1401.preheader, %dec_label_pc_1313
  %38 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !63
  %39 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %40 = icmp eq i64 %0, %39, !insn.addr !64
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !65
  br i1 %40, label %dec_label_pc_1449, label %dec_label_pc_1444, !insn.addr !65

dec_label_pc_1444:                                ; preds = %dec_label_pc_1425
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_1449, !insn.addr !66

dec_label_pc_1449:                                ; preds = %dec_label_pc_1444, %dec_label_pc_1425
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64 %27, { 1, 0 }
  uselistorder i64 %21, { 2, 3, 0, 1 }
  uselistorder i64 %indvars.iv.reload, { 1, 0, 2 }
  uselistorder i8* %4, { 2, 1, 0 }
  uselistorder %_IO_FILE* %1, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-2136, { 1, 2, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 -8, { 1, 0 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @strtok, { 1, 0, 2 }
  uselistorder i8* null, { 1, 2, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 1, 0 }
  uselistorder label %dec_label_pc_1425, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1305, { 1, 0 }
}

define i64 @scan_file(i64 %arg1, i64* %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_144b:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !68
  %rax.0.reg2mem = alloca i64, !insn.addr !68
  %.in.reg2mem = alloca i32, !insn.addr !68
  %storemerge3.lcssa.reg2mem = alloca i32, !insn.addr !68
  %storemerge34.reg2mem = alloca i32, !insn.addr !68
  %.reg2mem8 = alloca i64, !insn.addr !68
  %.reg2mem = alloca i8*, !insn.addr !68
  %indvars.iv.reg2mem = alloca i64, !insn.addr !68
  %rsp.0.reg2mem = alloca i64, !insn.addr !68
  %stack_var_-1048616 = alloca i64, align 8
  %1 = load i32, i32* %0
  %stack_var_-1049704 = alloca i64, align 8
  %stack_var_-1048592 = alloca i64, align 8
  %stack_var_-16 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %2 = ptrtoint i64* %stack_var_-16 to i64, !insn.addr !69
  %3 = ptrtoint i64* %stack_var_-1048592 to i64, !insn.addr !70
  store i64 %2, i64* %rsp.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_145c, !insn.addr !70

dec_label_pc_145c:                                ; preds = %dec_label_pc_145c, %dec_label_pc_144b
  %rsp.0.reload = load i64, i64* %rsp.0.reg2mem
  %4 = add i64 %rsp.0.reload, -4096, !insn.addr !71
  %5 = icmp eq i64 %4, %3, !insn.addr !72
  %6 = icmp eq i1 %5, false, !insn.addr !73
  store i64 %4, i64* %rsp.0.reg2mem, !insn.addr !73
  br i1 %6, label %dec_label_pc_145c, label %dec_label_pc_146d, !insn.addr !73

dec_label_pc_146d:                                ; preds = %dec_label_pc_145c
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !74
  %8 = inttoptr i64 %arg1 to i8*, !insn.addr !75
  %9 = call %_IO_FILE* @fopen(i8* %8, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_206b, i64 0, i64 0)), !insn.addr !75
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !76
  %11 = icmp eq i1 %10, false, !insn.addr !77
  br i1 %11, label %dec_label_pc_1604.preheader, label %dec_label_pc_14c5, !insn.addr !77

dec_label_pc_1604.preheader:                      ; preds = %dec_label_pc_146d
  %12 = call i32 @fread(i64* nonnull %stack_var_-1048616, i32 1, i32 1048576, %_IO_FILE* %9), !insn.addr !78
  %13 = icmp eq i32 %12, 0, !insn.addr !79
  %14 = icmp eq i1 %13, false, !insn.addr !80
  br i1 %14, label %dec_label_pc_15f2.preheader.lr.ph, label %dec_label_pc_163c, !insn.addr !80

dec_label_pc_15f2.preheader.lr.ph:                ; preds = %dec_label_pc_1604.preheader
  %15 = ptrtoint i64* %arg2 to i64
  %16 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !81
  %17 = icmp sgt i32 %arg3, 0, !insn.addr !82
  %18 = bitcast i64* %stack_var_-1049704 to i8*
  %19 = add i64 %16, -1049632
  %20 = inttoptr i64 %19 to i8*
  %sext = mul i32 %1, 16777216
  %21 = ashr exact i32 %sext, 24
  %22 = sext i32 %arg3 to i64
  %23 = add i64 %16, -1048608
  store i32 %12, i32* %.in.reg2mem
  br label %dec_label_pc_15f2.preheader

dec_label_pc_14c5:                                ; preds = %dec_label_pc_146d
  %24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_206e, i64 0, i64 0), i8* %8), !insn.addr !83
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_1650, !insn.addr !84

dec_label_pc_14fc:                                ; preds = %dec_label_pc_15f2.preheader, %dec_label_pc_15f2
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %25 = mul nuw nsw i64 %indvars.iv.reload, 1088, !insn.addr !85
  %26 = add i64 %25, %15, !insn.addr !86
  %27 = inttoptr i64 %26 to i8*, !insn.addr !87
  call void @__asm_rep_movsq_memcpy(i8* nonnull %18, i8* %27, i64 136), !insn.addr !87
  %28 = load i8, i8* %20, align 8, !insn.addr !88
  %29 = sext i8 %28 to i64, !insn.addr !89
  %30 = icmp eq i64 %56, %29, !insn.addr !90
  store i8* %20, i8** %.reg2mem, !insn.addr !91
  store i64 0, i64* %.reg2mem8, !insn.addr !91
  store i32 0, i32* %storemerge34.reg2mem, !insn.addr !91
  store i32 0, i32* %storemerge3.lcssa.reg2mem, !insn.addr !91
  br i1 %30, label %dec_label_pc_15b4, label %dec_label_pc_1544, !insn.addr !91

dec_label_pc_1544:                                ; preds = %dec_label_pc_14fc, %dec_label_pc_157e
  %storemerge34.reload = load i32, i32* %storemerge34.reg2mem
  %.reload9 = load i64, i64* %.reg2mem8
  %.reload = load i8*, i8** %.reg2mem
  %31 = add i64 %23, %.reload9, !insn.addr !92
  %32 = inttoptr i64 %31 to i8*, !insn.addr !92
  %33 = load i8, i8* %32, align 1, !insn.addr !92
  %34 = sext i8 %33 to i32, !insn.addr !93
  %35 = call i32 @tolower(i32 %34), !insn.addr !94
  %36 = load i8, i8* %.reload, align 1, !insn.addr !95
  %37 = sext i8 %36 to i32, !insn.addr !96
  %38 = call i32 @tolower(i32 %37), !insn.addr !97
  %39 = icmp eq i32 %35, %38, !insn.addr !98
  %40 = icmp eq i1 %39, false, !insn.addr !99
  store i32 %storemerge34.reload, i32* %storemerge3.lcssa.reg2mem, !insn.addr !99
  br i1 %40, label %dec_label_pc_15b4, label %dec_label_pc_157e, !insn.addr !99

dec_label_pc_157e:                                ; preds = %dec_label_pc_1544
  %41 = add i32 %storemerge34.reload, 1, !insn.addr !100
  %42 = sext i32 %41 to i64, !insn.addr !101
  %43 = add i64 %19, %42, !insn.addr !88
  %44 = inttoptr i64 %43 to i8*, !insn.addr !88
  %45 = load i8, i8* %44, align 1, !insn.addr !88
  %46 = sext i8 %45 to i64, !insn.addr !89
  %47 = sub nsw i64 %56, %46, !insn.addr !102
  %48 = icmp ugt i64 %47, %42, !insn.addr !90
  store i8* %44, i8** %.reg2mem, !insn.addr !91
  store i64 %42, i64* %.reg2mem8, !insn.addr !91
  store i32 %41, i32* %storemerge34.reg2mem, !insn.addr !91
  store i32 %41, i32* %storemerge3.lcssa.reg2mem, !insn.addr !91
  br i1 %48, label %dec_label_pc_1544, label %dec_label_pc_15b4, !insn.addr !91

dec_label_pc_15b4:                                ; preds = %dec_label_pc_157e, %dec_label_pc_1544, %dec_label_pc_14fc
  %storemerge3.lcssa.reload = load i32, i32* %storemerge3.lcssa.reg2mem
  %49 = icmp eq i32 %storemerge3.lcssa.reload, %21, !insn.addr !103
  %50 = icmp eq i1 %49, false, !insn.addr !104
  br i1 %50, label %dec_label_pc_15f2, label %dec_label_pc_15c6, !insn.addr !104

dec_label_pc_15c6:                                ; preds = %dec_label_pc_15b4
  %51 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_208b, i64 0, i64 0), i64* nonnull %stack_var_-1049704), !insn.addr !105
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !106
  br label %dec_label_pc_1650, !insn.addr !106

dec_label_pc_15f2:                                ; preds = %dec_label_pc_15b4
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %52 = icmp slt i64 %indvars.iv.next, %22, !insn.addr !82
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !82
  br i1 %52, label %dec_label_pc_14fc, label %dec_label_pc_1604.loopexit, !insn.addr !82

dec_label_pc_1604.loopexit:                       ; preds = %dec_label_pc_15f2, %dec_label_pc_15f2.preheader
  %53 = call i32 @fread(i64* nonnull %stack_var_-1048616, i32 1, i32 1048576, %_IO_FILE* %9), !insn.addr !78
  %54 = icmp eq i32 %53, 0, !insn.addr !79
  %55 = icmp eq i1 %54, false, !insn.addr !80
  store i32 %53, i32* %.in.reg2mem, !insn.addr !80
  br i1 %55, label %dec_label_pc_15f2.preheader, label %dec_label_pc_163c, !insn.addr !80

dec_label_pc_15f2.preheader:                      ; preds = %dec_label_pc_15f2.preheader.lr.ph, %dec_label_pc_1604.loopexit
  %.in.reload = load i32, i32* %.in.reg2mem
  %56 = sext i32 %.in.reload to i64
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !82
  br i1 %17, label %dec_label_pc_14fc, label %dec_label_pc_1604.loopexit, !insn.addr !82

dec_label_pc_163c:                                ; preds = %dec_label_pc_1604.loopexit, %dec_label_pc_1604.preheader
  %57 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !107
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !108
  br label %dec_label_pc_1650, !insn.addr !108

dec_label_pc_1650:                                ; preds = %dec_label_pc_15c6, %dec_label_pc_163c, %dec_label_pc_14c5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %58 = call i64 @__readfsqword(i64 40), !insn.addr !109
  %59 = icmp eq i64 %7, %58, !insn.addr !109
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !110
  br i1 %59, label %dec_label_pc_1664, label %dec_label_pc_165f, !insn.addr !110

dec_label_pc_165f:                                ; preds = %dec_label_pc_1650
  call void @__stack_chk_fail(), !insn.addr !111
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !111
  br label %dec_label_pc_1664, !insn.addr !111

dec_label_pc_1664:                                ; preds = %dec_label_pc_165f, %dec_label_pc_1650
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !112

; uselistorder directives
  uselistorder i64 %42, { 0, 2, 1 }
  uselistorder i32 %storemerge34.reload, { 1, 0 }
  uselistorder %_IO_FILE* %9, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-1048616, { 1, 0 }
  uselistorder i64* %rsp.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 2, 0 }
  uselistorder i8** %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem8, { 2, 0, 1 }
  uselistorder i32* %storemerge34.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge3.lcssa.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 3, 1 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i64 1, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder i32 1048576, { 1, 0 }
  uselistorder label %dec_label_pc_1650, { 1, 0, 2 }
  uselistorder label %dec_label_pc_15f2.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1604.loopexit, { 1, 0 }
  uselistorder label %dec_label_pc_1544, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_166a:
  %rax.0.reg2mem = alloca i64, !insn.addr !113
  %rsp.0.reg2mem = alloca i64, !insn.addr !113
  %stack_var_-108824 = alloca i64, align 8
  %stack_var_-106504 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !114
  %1 = ptrtoint i64* %stack_var_-106504 to i64, !insn.addr !115
  store i64 %0, i64* %rsp.0.reg2mem, !insn.addr !115
  br label %dec_label_pc_167a, !insn.addr !115

dec_label_pc_167a:                                ; preds = %dec_label_pc_167a, %dec_label_pc_166a
  %rsp.0.reload = load i64, i64* %rsp.0.reg2mem
  %2 = add i64 %rsp.0.reload, -4096, !insn.addr !116
  %3 = icmp eq i64 %2, %1, !insn.addr !117
  %4 = icmp eq i1 %3, false, !insn.addr !118
  store i64 %2, i64* %rsp.0.reg2mem, !insn.addr !118
  br i1 %4, label %dec_label_pc_167a, label %dec_label_pc_168b, !insn.addr !118

dec_label_pc_168b:                                ; preds = %dec_label_pc_167a
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !119
  %6 = call i64 @load_virus_database(i64* nonnull %stack_var_-108824, i64 100), !insn.addr !120
  %7 = call i64 @scan_file(i64 ptrtoint ([12 x i8]* @global_var_209c to i64), i64* nonnull %stack_var_-108824, i32 0), !insn.addr !121
  %8 = trunc i64 %7 to i32, !insn.addr !122
  %9 = icmp eq i32 %8, 0, !insn.addr !123
  %10 = icmp eq i1 %9, false, !insn.addr !124
  br i1 %10, label %dec_label_pc_1709, label %dec_label_pc_16fa, !insn.addr !124

dec_label_pc_16fa:                                ; preds = %dec_label_pc_168b
  %11 = call i32 @puts(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_20a8, i64 0, i64 0)), !insn.addr !125
  br label %dec_label_pc_1709, !insn.addr !125

dec_label_pc_1709:                                ; preds = %dec_label_pc_16fa, %dec_label_pc_168b
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !126
  %13 = icmp eq i64 %5, %12, !insn.addr !126
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !127
  br i1 %13, label %dec_label_pc_1722, label %dec_label_pc_171d, !insn.addr !127

dec_label_pc_171d:                                ; preds = %dec_label_pc_1709
  call void @__stack_chk_fail(), !insn.addr !128
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !128
  br label %dec_label_pc_1722, !insn.addr !128

dec_label_pc_1722:                                ; preds = %dec_label_pc_171d, %dec_label_pc_1709
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !129

; uselistorder directives
  uselistorder i64* %rsp.0.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 17, 18, 2, 4, 19, 20, 3, 1, 21, 22, 23, 24, 5, 8, 9, 25, 26, 27, 28, 6, 10, 11, 29, 30, 32, 12, 7, 33, 13, 14, 15, 16, 31 }
  uselistorder i32 0, { 8, 4, 5, 0, 1, 2, 3, 6, 7 }
  uselistorder i1 false, { 2, 3, 6, 4, 5, 0, 7, 8, 9, 1, 10, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1724:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !130

; uselistorder directives
  uselistorder i32 1, { 1, 22, 21, 20, 4, 3, 18, 32, 17, 27, 26, 25, 24, 23, 13, 12, 11, 10, 9, 8, 7, 6, 5, 2, 19, 30, 29, 28, 15, 14, 0, 31, 16 }
}

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @tolower(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare void @__asm_rep_movsq_memcpy(i8*, i8*, i64) local_unnamed_addr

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
!34 = !{i64 4773}
!35 = !{i64 4818}
!36 = !{i64 4830}
!37 = !{i64 4838}
!38 = !{i64 5143}
!39 = !{i64 5148}
!40 = !{i64 5151}
!41 = !{i64 4854}
!42 = !{i64 4864}
!43 = !{i64 4881}
!44 = !{i64 4893}
!45 = !{i64 4898}
!46 = !{i64 4923}
!47 = !{i64 4944}
!48 = !{i64 4964}
!49 = !{i64 4989}
!50 = !{i64 5022}
!51 = !{i64 5036}
!52 = !{i64 5054}
!53 = !{i64 5057}
!54 = !{i64 5082}
!55 = !{i64 5086}
!56 = !{i64 5090}
!57 = !{i64 5094}
!58 = !{i64 5097}
!59 = !{i64 5100}
!60 = !{i64 5105}
!61 = !{i64 5110}
!62 = !{i64 5118}
!63 = !{i64 5167}
!64 = !{i64 5177}
!65 = !{i64 5186}
!66 = !{i64 5188}
!67 = !{i64 5194}
!68 = !{i64 5195}
!69 = !{i64 5203}
!70 = !{i64 5204}
!71 = !{i64 5212}
!72 = !{i64 5224}
!73 = !{i64 5227}
!74 = !{i64 5256}
!75 = !{i64 5291}
!76 = !{i64 5303}
!77 = !{i64 5311}
!78 = !{i64 5666}
!79 = !{i64 5678}
!80 = !{i64 5686}
!81 = !{i64 5200}
!82 = !{i64 5630}
!83 = !{i64 5342}
!84 = !{i64 5352}
!85 = !{i64 5391}
!86 = !{i64 5405}
!87 = !{i64 5429}
!88 = !{i64 5526}
!89 = !{i64 5534}
!90 = !{i64 5548}
!91 = !{i64 5551}
!92 = !{i64 5452}
!93 = !{i64 5463}
!94 = !{i64 5465}
!95 = !{i64 5480}
!96 = !{i64 5491}
!97 = !{i64 5493}
!98 = !{i64 5498}
!99 = !{i64 5500}
!100 = !{i64 5502}
!101 = !{i64 5515}
!102 = !{i64 5545}
!103 = !{i64 5566}
!104 = !{i64 5572}
!105 = !{i64 5599}
!106 = !{i64 5609}
!107 = !{i64 5702}
!108 = !{i64 5707}
!109 = !{i64 5716}
!110 = !{i64 5725}
!111 = !{i64 5727}
!112 = !{i64 5737}
!113 = !{i64 5738}
!114 = !{i64 5742}
!115 = !{i64 5746}
!116 = !{i64 5754}
!117 = !{i64 5766}
!118 = !{i64 5769}
!119 = !{i64 5791}
!120 = !{i64 5831}
!121 = !{i64 5862}
!122 = !{i64 5867}
!123 = !{i64 5873}
!124 = !{i64 5880}
!125 = !{i64 5892}
!126 = !{i64 5906}
!127 = !{i64 5915}
!128 = !{i64 5917}
!129 = !{i64 5923}
!130 = !{i64 5936}
