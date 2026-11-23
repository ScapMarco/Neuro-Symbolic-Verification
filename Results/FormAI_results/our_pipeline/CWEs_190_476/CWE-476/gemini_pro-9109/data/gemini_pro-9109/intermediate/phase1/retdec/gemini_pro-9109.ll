source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_450 = local_unnamed_addr global i64 77309411416
@global_var_2008 = constant [26 x i8] c"Usage: %s <circuit file>\0A\00"
@global_var_2028 = constant [31 x i8] c"Error opening circuit file %s\0A\00"
@global_var_2047 = constant [13 x i8] c"%c %lf %d %d\00"
@global_var_2058 = constant [36 x i8] c"Error parsing circuit file line %s\0A\00"
@global_var_2080 = constant [36 x i8] c"Error allocating memory for circuit\00"
@global_var_20a8 = constant [45 x i8] c"Error allocating memory for circuit elements\00"
@global_var_20d8 = constant [44 x i8] c"Error allocating memory for circuit element\00"
@global_var_2104 = constant [9 x i8] c"Circuit:\00"
@global_var_210d = constant [14 x i8] c"%c %lf %d %d\0A\00"
@global_var_211b = constant [12 x i8] c"DC analysis\00"
@global_var_2127 = constant [12 x i8] c"AC analysis\00"
@global_var_2133 = constant [19 x i8] c"Transient analysis\00"
@global_var_2146 = constant [22 x i8] c"Invalid analysis type\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_400 = global i32 0
@global_var_2022 = constant [2 x i8] c"r\00"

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

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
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

define i64* @function_1160(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define %_IO_FILE* @function_1170(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 4713, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1269:
  %rax.1.reg2mem = alloca i64, !insn.addr !32
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1081 = alloca i8, align 1
  %stack_var_-1072 = alloca i64, align 8
  %stack_var_-1080 = alloca i64, align 8
  %stack_var_-1076 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !33
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %2 = icmp sgt i32 %0, 1, !insn.addr !35
  br i1 %2, label %dec_label_pc_12c8, label %dec_label_pc_129d, !insn.addr !35

dec_label_pc_129d:                                ; preds = %dec_label_pc_1269
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2008, i64 0, i64 0), i8** %argv), !insn.addr !36
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_143d, !insn.addr !37

dec_label_pc_12c8:                                ; preds = %dec_label_pc_1269
  %4 = call i64 @create_circuit(i64 10), !insn.addr !38
  %5 = ptrtoint i8** %argv to i64, !insn.addr !39
  %6 = add i64 %5, 8, !insn.addr !40
  %7 = inttoptr i64 %6 to i64*, !insn.addr !41
  %8 = load i64, i64* %7, align 8, !insn.addr !41
  %9 = inttoptr i64 %8 to i8*, !insn.addr !42
  %10 = call %_IO_FILE* @fopen(i8* %9, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2022, i64 0, i64 0)), !insn.addr !42
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !43
  %12 = icmp eq i1 %11, false, !insn.addr !44
  br i1 %12, label %dec_label_pc_13d8.preheader, label %dec_label_pc_130e, !insn.addr !44

dec_label_pc_13d8.preheader:                      ; preds = %dec_label_pc_12c8
  %13 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !45
  %14 = call i8* @fgets(i8* nonnull %13, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %10), !insn.addr !45
  %15 = icmp eq i8* %14, null, !insn.addr !46
  %16 = icmp eq i1 %15, false, !insn.addr !47
  br i1 %16, label %dec_label_pc_133d, label %dec_label_pc_13fc, !insn.addr !47

dec_label_pc_130e:                                ; preds = %dec_label_pc_12c8
  %17 = load i64, i64* %7, align 8, !insn.addr !48
  %18 = inttoptr i64 %17 to i8*, !insn.addr !49
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0), i8* %18), !insn.addr !49
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_143d, !insn.addr !50

dec_label_pc_133d:                                ; preds = %dec_label_pc_13d8.preheader, %dec_label_pc_13a7
  %20 = call i32 (i8*, i8*, ...) @sscanf(i8* nonnull %13, i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2047, i64 0, i64 0), i8* nonnull %stack_var_-1081, i64* nonnull %stack_var_-1072, i64* nonnull %stack_var_-1080, i64* nonnull %stack_var_-1076), !insn.addr !51
  %21 = icmp eq i32 %20, 4, !insn.addr !52
  br i1 %21, label %dec_label_pc_13a7, label %dec_label_pc_137f, !insn.addr !53

dec_label_pc_137f:                                ; preds = %dec_label_pc_133d
  %22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2058, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !54
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_143d, !insn.addr !55

dec_label_pc_13a7:                                ; preds = %dec_label_pc_133d
  %23 = load i64, i64* %stack_var_-1076, align 8, !insn.addr !56
  %24 = and i64 %23, 4294967295, !insn.addr !56
  %25 = load i64, i64* %stack_var_-1080, align 8, !insn.addr !57
  %26 = and i64 %25, 4294967295, !insn.addr !57
  %27 = load i64, i64* %stack_var_-1072, align 8, !insn.addr !58
  %28 = load i8, i8* %stack_var_-1081, align 1, !insn.addr !59
  %29 = sext i8 %28 to i64, !insn.addr !60
  %30 = call i128 @__asm_movq(i64 %27), !insn.addr !61
  %31 = call i64 @add_element(i64 %4, i64 %29, i64 %26, i64 %24), !insn.addr !62
  %32 = call i8* @fgets(i8* nonnull %13, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %10), !insn.addr !45
  %33 = icmp eq i8* %32, null, !insn.addr !46
  %34 = icmp eq i1 %33, false, !insn.addr !47
  br i1 %34, label %dec_label_pc_133d, label %dec_label_pc_13fc, !insn.addr !47

dec_label_pc_13fc:                                ; preds = %dec_label_pc_13a7, %dec_label_pc_13d8.preheader
  %35 = call i32 @fclose(%_IO_FILE* %10), !insn.addr !63
  %36 = call i64 @print_circuit(i64 %4), !insn.addr !64
  %37 = call i64 @analyze_circuit(i64 %4), !insn.addr !65
  %38 = call i64 @destroy_circuit(i64 %4), !insn.addr !66
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !67
  br label %dec_label_pc_143d, !insn.addr !67

dec_label_pc_143d:                                ; preds = %dec_label_pc_137f, %dec_label_pc_13fc, %dec_label_pc_130e, %dec_label_pc_129d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %39 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %40 = icmp eq i64 %1, %39, !insn.addr !68
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !69
  br i1 %40, label %dec_label_pc_1451, label %dec_label_pc_144c, !insn.addr !69

dec_label_pc_144c:                                ; preds = %dec_label_pc_143d
  call void @__stack_chk_fail(), !insn.addr !70
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !70
  br label %dec_label_pc_1451, !insn.addr !70

dec_label_pc_1451:                                ; preds = %dec_label_pc_144c, %dec_label_pc_143d
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !71

; uselistorder directives
  uselistorder i8* %13, { 2, 1, 0 }
  uselistorder %_IO_FILE* %10, { 1, 2, 0, 3 }
  uselistorder i64 %4, { 2, 1, 0, 3 }
  uselistorder i64* %stack_var_-1076, { 1, 0 }
  uselistorder i64* %stack_var_-1080, { 1, 0 }
  uselistorder i64* %stack_var_-1072, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 4, 2, 1 }
  uselistorder i8* null, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 1, 0 }
  uselistorder i64 1, { 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_143d, { 1, 0, 2, 3 }
  uselistorder label %dec_label_pc_133d, { 1, 0 }
}

define i64 @create_circuit(i64 %arg1) local_unnamed_addr {
dec_label_pc_1453:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !72
  %1 = load i128, i128* %0
  %2 = call i64* @malloc(i32 48), !insn.addr !73
  %3 = icmp eq i64* %2, null, !insn.addr !74
  %4 = icmp eq i1 %3, false, !insn.addr !75
  br i1 %4, label %dec_label_pc_1490, label %dec_label_pc_1477, !insn.addr !75

dec_label_pc_1477:                                ; preds = %dec_label_pc_1453
  %5 = call i32 @puts(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2080, i64 0, i64 0)), !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_1521, !insn.addr !77

dec_label_pc_1490:                                ; preds = %dec_label_pc_1453
  %6 = ptrtoint i64* %2 to i64, !insn.addr !73
  %7 = trunc i64 %arg1 to i32, !insn.addr !78
  %8 = bitcast i64* %2 to i32*, !insn.addr !79
  store i32 %7, i32* %8, align 4, !insn.addr !79
  %9 = mul i32 %7, 24, !insn.addr !80
  %10 = call i64* @malloc(i32 %9), !insn.addr !80
  %11 = ptrtoint i64* %10 to i64, !insn.addr !80
  %12 = add i64 %6, 8, !insn.addr !81
  %13 = inttoptr i64 %12 to i64*, !insn.addr !81
  store i64 %11, i64* %13, align 8, !insn.addr !81
  %14 = icmp eq i64* %10, null, !insn.addr !82
  %15 = icmp eq i1 %14, false, !insn.addr !83
  br i1 %15, label %dec_label_pc_14ee, label %dec_label_pc_14cc, !insn.addr !83

dec_label_pc_14cc:                                ; preds = %dec_label_pc_1490
  %16 = call i32 @puts(i8* getelementptr inbounds ([45 x i8], [45 x i8]* @global_var_20a8, i64 0, i64 0)), !insn.addr !84
  call void @free(i64* nonnull %2), !insn.addr !85
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !86
  br label %dec_label_pc_1521, !insn.addr !86

dec_label_pc_14ee:                                ; preds = %dec_label_pc_1490
  %17 = add i64 %6, 16, !insn.addr !87
  %18 = inttoptr i64 %17 to i8*, !insn.addr !87
  store i8 68, i8* %18, align 1, !insn.addr !87
  %19 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !88
  %20 = call i64 @__asm_movsd(i128 %19), !insn.addr !89
  %21 = add i64 %6, 24, !insn.addr !89
  %22 = inttoptr i64 %21 to i64*, !insn.addr !89
  store i64 %20, i64* %22, align 8, !insn.addr !89
  %23 = call i128 @__asm_pxor(i128 %19, i128 %19), !insn.addr !90
  %24 = call i64 @__asm_movsd(i128 %23), !insn.addr !91
  %25 = add i64 %6, 32, !insn.addr !91
  %26 = inttoptr i64 %25 to i64*, !insn.addr !91
  store i64 %24, i64* %26, align 8, !insn.addr !91
  %27 = call i128 @__asm_pxor(i128 %23, i128 %23), !insn.addr !92
  %28 = call i64 @__asm_movsd(i128 %27), !insn.addr !93
  %29 = add i64 %6, 40, !insn.addr !93
  %30 = inttoptr i64 %29 to i64*, !insn.addr !93
  store i64 %28, i64* %30, align 8, !insn.addr !93
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !94
  br label %dec_label_pc_1521, !insn.addr !94

dec_label_pc_1521:                                ; preds = %dec_label_pc_14ee, %dec_label_pc_14cc, %dec_label_pc_1477
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !95

; uselistorder directives
  uselistorder i128 %23, { 2, 1, 0 }
  uselistorder i128 %19, { 2, 1, 0 }
  uselistorder i64* %2, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64 40, { 2, 0, 1 }
}

define i64 @add_element(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1523:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !96
  %.pre-phi6.reg2mem = alloca i64*, !insn.addr !96
  %.reg2mem = alloca i64, !insn.addr !96
  %rdi = alloca i64, align 8
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = call i64 @__asm_movsd(i128 %3), !insn.addr !97
  %5 = trunc i64 %2 to i32
  %6 = icmp eq i32 %5, 0, !insn.addr !98
  %7 = icmp eq i1 %6, false, !insn.addr !99
  br i1 %7, label %dec_label_pc_1564, label %dec_label_pc_154d, !insn.addr !99

dec_label_pc_154d:                                ; preds = %dec_label_pc_1523
  %8 = call i64* @malloc(i32 24), !insn.addr !100
  %9 = ptrtoint i64* %8 to i64, !insn.addr !100
  %10 = add i64 %arg1, 8
  %11 = inttoptr i64 %10 to i64*
  store i64 %9, i64* %11, align 8, !insn.addr !101
  store i64 %9, i64* %.reg2mem, !insn.addr !102
  store i64* %11, i64** %.pre-phi6.reg2mem, !insn.addr !102
  br label %dec_label_pc_159b, !insn.addr !102

dec_label_pc_1564:                                ; preds = %dec_label_pc_1523
  %12 = mul i32 %5, 24
  %13 = add i32 %12, 24, !insn.addr !103
  %14 = add i64 %arg1, 8
  %15 = inttoptr i64 %14 to i64*
  %16 = load i64, i64* %15, align 8, !insn.addr !104
  %17 = inttoptr i64 %16 to i64*, !insn.addr !105
  %18 = call i64* @realloc(i64* %17, i32 %13), !insn.addr !105
  %19 = ptrtoint i64* %18 to i64, !insn.addr !105
  store i64 %19, i64* %15, align 8, !insn.addr !106
  store i64 %19, i64* %.reg2mem, !insn.addr !106
  store i64* %15, i64** %.pre-phi6.reg2mem, !insn.addr !106
  br label %dec_label_pc_159b, !insn.addr !106

dec_label_pc_159b:                                ; preds = %dec_label_pc_1564, %dec_label_pc_154d
  %.reload = load i64, i64* %.reg2mem, !insn.addr !107
  %20 = icmp eq i64 %.reload, 0, !insn.addr !108
  %21 = icmp eq i1 %20, false, !insn.addr !109
  br i1 %21, label %dec_label_pc_15bc, label %dec_label_pc_15a8, !insn.addr !109

dec_label_pc_15a8:                                ; preds = %dec_label_pc_159b
  %22 = call i32 @puts(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_20d8, i64 0, i64 0)), !insn.addr !110
  %23 = sext i32 %22 to i64, !insn.addr !110
  store i64 %23, i64* %rax.0.reg2mem, !insn.addr !111
  br label %dec_label_pc_166e, !insn.addr !111

dec_label_pc_15bc:                                ; preds = %dec_label_pc_159b
  %24 = bitcast i64* %rdi to i32*
  %.pre-phi6.reload = load i64*, i64** %.pre-phi6.reg2mem
  %25 = load i32, i32* %24, align 8, !insn.addr !112
  %26 = sext i32 %25 to i64, !insn.addr !113
  %27 = mul nsw i64 %26, 24, !insn.addr !114
  %28 = add i64 %27, %.reload, !insn.addr !115
  %29 = trunc i64 %arg2 to i8, !insn.addr !116
  %30 = inttoptr i64 %28 to i8*, !insn.addr !117
  store i8 %29, i8* %30, align 1, !insn.addr !117
  %31 = load i64, i64* %.pre-phi6.reload, align 8, !insn.addr !118
  %32 = load i32, i32* %24, align 8, !insn.addr !119
  %33 = sext i32 %32 to i64, !insn.addr !120
  %34 = mul nsw i64 %33, 24, !insn.addr !121
  %35 = call i128 @__asm_movsd.1(i64 %4), !insn.addr !122
  %36 = call i64 @__asm_movsd(i128 %35), !insn.addr !123
  %37 = add i64 %31, 8, !insn.addr !124
  %38 = add i64 %37, %34, !insn.addr !123
  %39 = inttoptr i64 %38 to i64*, !insn.addr !123
  store i64 %36, i64* %39, align 8, !insn.addr !123
  %40 = load i64, i64* %.pre-phi6.reload, align 8, !insn.addr !125
  %41 = load i32, i32* %24, align 8, !insn.addr !126
  %42 = sext i32 %41 to i64, !insn.addr !127
  %43 = mul nsw i64 %42, 24, !insn.addr !128
  %44 = trunc i64 %arg3 to i32, !insn.addr !129
  %45 = add i64 %40, 16, !insn.addr !130
  %46 = add i64 %45, %43, !insn.addr !131
  %47 = inttoptr i64 %46 to i32*, !insn.addr !131
  store i32 %44, i32* %47, align 4, !insn.addr !131
  %48 = load i64, i64* %.pre-phi6.reload, align 8, !insn.addr !132
  %49 = load i32, i32* %24, align 8, !insn.addr !133
  %50 = sext i32 %49 to i64, !insn.addr !134
  %51 = mul nsw i64 %50, 24, !insn.addr !135
  %52 = trunc i64 %arg4 to i32, !insn.addr !136
  %53 = add i64 %48, 20, !insn.addr !137
  %54 = add i64 %53, %51, !insn.addr !138
  %55 = inttoptr i64 %54 to i32*, !insn.addr !138
  store i32 %52, i32* %55, align 4, !insn.addr !138
  %56 = load i32, i32* %24, align 8, !insn.addr !139
  %57 = add i32 %56, 1, !insn.addr !140
  %58 = inttoptr i64 %arg1 to i32*, !insn.addr !141
  store i32 %57, i32* %58, align 4, !insn.addr !141
  store i64 %arg1, i64* %rax.0.reg2mem, !insn.addr !141
  br label %dec_label_pc_166e, !insn.addr !141

dec_label_pc_166e:                                ; preds = %dec_label_pc_15bc, %dec_label_pc_15a8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !142

; uselistorder directives
  uselistorder i32 %5, { 1, 0 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i64** %.pre-phi6.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i64 %arg1, { 0, 2, 3, 1 }
}

define i64 @destroy_circuit(i64 %arg1) local_unnamed_addr {
dec_label_pc_1670:
  %0 = add i64 %arg1, 8, !insn.addr !143
  %1 = inttoptr i64 %0 to i64*, !insn.addr !143
  %2 = load i64, i64* %1, align 8, !insn.addr !143
  %3 = inttoptr i64 %2 to i64*, !insn.addr !144
  call void @free(i64* %3), !insn.addr !144
  %4 = inttoptr i64 %arg1 to i64*, !insn.addr !145
  call void @free(i64* %4), !insn.addr !145
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !146

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 0, 2, 1, 3 }
}

define i64 @print_circuit(i64 %arg1) local_unnamed_addr {
dec_label_pc_169f:
  %0 = alloca i64
  %storemerge1.reg2mem = alloca i32, !insn.addr !147
  %.reg2mem = alloca i64, !insn.addr !147
  %1 = load i64, i64* %0
  %2 = call i32 @puts(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2104, i64 0, i64 0)), !insn.addr !148
  %3 = trunc i64 %1 to i32
  %4 = and i64 %1, 4294967295
  %5 = icmp eq i32 %3, 0, !insn.addr !149
  br i1 %5, label %dec_label_pc_1782, label %dec_label_pc_16ca.lr.ph, !insn.addr !149

dec_label_pc_16ca.lr.ph:                          ; preds = %dec_label_pc_169f
  %6 = add i64 %arg1, 8, !insn.addr !150
  %7 = inttoptr i64 %6 to i64*, !insn.addr !150
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_16ca

dec_label_pc_16ca:                                ; preds = %dec_label_pc_16ca.lr.ph, %dec_label_pc_16ca
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %8 = load i64, i64* %7, align 8, !insn.addr !150
  %9 = mul nsw i64 %.reload, 24, !insn.addr !151
  %10 = add i64 %8, %9, !insn.addr !152
  %11 = add i64 %10, 20, !insn.addr !153
  %12 = inttoptr i64 %11 to i32*, !insn.addr !153
  %13 = load i32, i32* %12, align 4, !insn.addr !153
  %14 = zext i32 %13 to i64, !insn.addr !153
  %15 = add i64 %10, 16, !insn.addr !154
  %16 = inttoptr i64 %15 to i32*, !insn.addr !154
  %17 = load i32, i32* %16, align 4, !insn.addr !154
  %18 = add i64 %10, 8, !insn.addr !155
  %19 = inttoptr i64 %18 to i64*, !insn.addr !155
  %20 = load i64, i64* %19, align 8, !insn.addr !155
  %21 = inttoptr i64 %10 to i8*, !insn.addr !156
  %22 = load i8, i8* %21, align 1, !insn.addr !156
  %23 = zext i32 %17 to i64, !insn.addr !157
  %24 = call i128 @__asm_movq(i64 %20), !insn.addr !158
  %25 = trunc i128 %24 to i64, !insn.addr !159
  %26 = bitcast i64 %25 to double, !insn.addr !159
  %27 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_210d, i64 0, i64 0), i8 %22, double %26, i64 %23, i64 %14), !insn.addr !159
  %28 = add i32 %storemerge1.reload, 1, !insn.addr !160
  %29 = sext i32 %28 to i64, !insn.addr !149
  %30 = icmp sgt i64 %4, %29, !insn.addr !149
  store i64 %29, i64* %.reg2mem, !insn.addr !149
  store i32 %28, i32* %storemerge1.reg2mem, !insn.addr !149
  br i1 %30, label %dec_label_pc_16ca, label %dec_label_pc_1782, !insn.addr !149

dec_label_pc_1782:                                ; preds = %dec_label_pc_16ca, %dec_label_pc_169f
  ret i64 %4, !insn.addr !161

; uselistorder directives
  uselistorder i64 %4, { 1, 0 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 3, 2, 0, 4 }
  uselistorder i64 20, { 1, 0 }
  uselistorder i64 8, { 1, 2, 3, 0, 4, 5, 6, 7 }
  uselistorder i32 0, { 0, 1, 3, 2 }
  uselistorder label %dec_label_pc_16ca, { 1, 0 }
}

define i64 @analyze_circuit(i64 %arg1) local_unnamed_addr {
dec_label_pc_1786:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !162
  %0 = add i64 %arg1, 16, !insn.addr !163
  %1 = inttoptr i64 %0 to i8*, !insn.addr !163
  %2 = load i8, i8* %1, align 1, !insn.addr !163
  %3 = icmp eq i8 %2, 84, !insn.addr !164
  br i1 %3, label %dec_label_pc_17d7, label %dec_label_pc_17a6, !insn.addr !165

dec_label_pc_17a6:                                ; preds = %dec_label_pc_1786
  %4 = icmp sgt i8 %2, 84, !insn.addr !166
  br i1 %4, label %dec_label_pc_17e8, label %dec_label_pc_17ab, !insn.addr !166

dec_label_pc_17ab:                                ; preds = %dec_label_pc_17a6
  %5 = icmp eq i8 %2, 65, !insn.addr !167
  br i1 %5, label %dec_label_pc_17c6, label %dec_label_pc_17b0, !insn.addr !168

dec_label_pc_17b0:                                ; preds = %dec_label_pc_17ab
  %6 = icmp eq i8 %2, 68, !insn.addr !169
  %7 = icmp eq i1 %6, false, !insn.addr !170
  br i1 %7, label %dec_label_pc_17e8, label %dec_label_pc_17b5, !insn.addr !170

dec_label_pc_17b5:                                ; preds = %dec_label_pc_17b0
  %8 = call i32 @puts(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_211b, i64 0, i64 0)), !insn.addr !171
  store i32 %8, i32* %rax.0.in.reg2mem, !insn.addr !172
  br label %dec_label_pc_17f8, !insn.addr !172

dec_label_pc_17c6:                                ; preds = %dec_label_pc_17ab
  %9 = call i32 @puts(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2127, i64 0, i64 0)), !insn.addr !173
  store i32 %9, i32* %rax.0.in.reg2mem, !insn.addr !174
  br label %dec_label_pc_17f8, !insn.addr !174

dec_label_pc_17d7:                                ; preds = %dec_label_pc_1786
  %10 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2133, i64 0, i64 0)), !insn.addr !175
  store i32 %10, i32* %rax.0.in.reg2mem, !insn.addr !176
  br label %dec_label_pc_17f8, !insn.addr !176

dec_label_pc_17e8:                                ; preds = %dec_label_pc_17b0, %dec_label_pc_17a6
  %11 = call i32 @puts(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2146, i64 0, i64 0)), !insn.addr !177
  store i32 %11, i32* %rax.0.in.reg2mem, !insn.addr !178
  br label %dec_label_pc_17f8, !insn.addr !178

dec_label_pc_17f8:                                ; preds = %dec_label_pc_17e8, %dec_label_pc_17d7, %dec_label_pc_17c6, %dec_label_pc_17b5
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !179

; uselistorder directives
  uselistorder i32* %rax.0.in.reg2mem, { 0, 3, 4, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
  uselistorder i64 0, { 14, 15, 10, 11, 12, 13, 16, 17, 18, 19, 0, 20, 21, 22, 23, 37, 2, 24, 25, 1, 26, 27, 3, 28, 29, 30, 31, 32, 33, 5, 6, 34, 35, 38, 7, 4, 39, 8, 9, 36 }
  uselistorder i1 false, { 1, 2, 3, 4, 5, 6, 0, 7, 8 }
  uselistorder i64 16, { 1, 2, 0, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_17fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !180

; uselistorder directives
  uselistorder i32 1, { 5, 6, 25, 8, 7, 4, 16, 17, 11, 10, 9, 3, 1, 12, 0, 19, 23, 22, 21, 18, 20, 14, 13, 2, 24, 15 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movq(i64) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i128 @__asm_movsd.1(i64) local_unnamed_addr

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
!33 = !{i64 4728}
!34 = !{i64 4741}
!35 = !{i64 4763}
!36 = !{i64 4793}
!37 = !{i64 4803}
!38 = !{i64 4813}
!39 = !{i64 4825}
!40 = !{i64 4832}
!41 = !{i64 4836}
!42 = !{i64 4852}
!43 = !{i64 4864}
!44 = !{i64 4872}
!45 = !{i64 5102}
!46 = !{i64 5107}
!47 = !{i64 5110}
!48 = !{i64 4889}
!49 = !{i64 4910}
!50 = !{i64 4920}
!51 = !{i64 4981}
!52 = !{i64 4986}
!53 = !{i64 4989}
!54 = !{i64 5016}
!55 = !{i64 5026}
!56 = !{i64 5031}
!57 = !{i64 5037}
!58 = !{i64 5043}
!59 = !{i64 5050}
!60 = !{i64 5057}
!61 = !{i64 5067}
!62 = !{i64 5075}
!63 = !{i64 5126}
!64 = !{i64 5141}
!65 = !{i64 5156}
!66 = !{i64 5171}
!67 = !{i64 5176}
!68 = !{i64 5185}
!69 = !{i64 5194}
!70 = !{i64 5196}
!71 = !{i64 5202}
!72 = !{i64 5203}
!73 = !{i64 5223}
!74 = !{i64 5232}
!75 = !{i64 5237}
!76 = !{i64 5249}
!77 = !{i64 5259}
!78 = !{i64 5268}
!79 = !{i64 5271}
!80 = !{i64 5295}
!81 = !{i64 5307}
!82 = !{i64 5319}
!83 = !{i64 5322}
!84 = !{i64 5334}
!85 = !{i64 5346}
!86 = !{i64 5356}
!87 = !{i64 5362}
!88 = !{i64 5370}
!89 = !{i64 5374}
!90 = !{i64 5383}
!91 = !{i64 5387}
!92 = !{i64 5396}
!93 = !{i64 5400}
!94 = !{i64 5405}
!95 = !{i64 5410}
!96 = !{i64 5411}
!97 = !{i64 5429}
!98 = !{i64 5449}
!99 = !{i64 5451}
!100 = !{i64 5458}
!101 = !{i64 5470}
!102 = !{i64 5474}
!103 = !{i64 5497}
!104 = !{i64 5508}
!105 = !{i64 5518}
!106 = !{i64 5527}
!107 = !{i64 5535}
!108 = !{i64 5539}
!109 = !{i64 5542}
!110 = !{i64 5554}
!111 = !{i64 5559}
!112 = !{i64 5576}
!113 = !{i64 5578}
!114 = !{i64 5590}
!115 = !{i64 5594}
!116 = !{i64 5598}
!117 = !{i64 5602}
!118 = !{i64 5608}
!119 = !{i64 5616}
!120 = !{i64 5618}
!121 = !{i64 5630}
!122 = !{i64 5637}
!123 = !{i64 5642}
!124 = !{i64 5634}
!125 = !{i64 5651}
!126 = !{i64 5659}
!127 = !{i64 5661}
!128 = !{i64 5673}
!129 = !{i64 5681}
!130 = !{i64 5677}
!131 = !{i64 5684}
!132 = !{i64 5691}
!133 = !{i64 5699}
!134 = !{i64 5701}
!135 = !{i64 5713}
!136 = !{i64 5721}
!137 = !{i64 5717}
!138 = !{i64 5724}
!139 = !{i64 5731}
!140 = !{i64 5733}
!141 = !{i64 5740}
!142 = !{i64 5743}
!143 = !{i64 5764}
!144 = !{i64 5771}
!145 = !{i64 5783}
!146 = !{i64 5790}
!147 = !{i64 5791}
!148 = !{i64 5817}
!149 = !{i64 6012}
!150 = !{i64 5838}
!151 = !{i64 5857}
!152 = !{i64 5861}
!153 = !{i64 5864}
!154 = !{i64 5897}
!155 = !{i64 5930}
!156 = !{i64 5964}
!157 = !{i64 5970}
!158 = !{i64 5972}
!159 = !{i64 5994}
!160 = !{i64 5999}
!161 = !{i64 6021}
!162 = !{i64 6022}
!163 = !{i64 6042}
!164 = !{i64 6049}
!165 = !{i64 6052}
!166 = !{i64 6057}
!167 = !{i64 6059}
!168 = !{i64 6062}
!169 = !{i64 6064}
!170 = !{i64 6067}
!171 = !{i64 6079}
!172 = !{i64 6084}
!173 = !{i64 6096}
!174 = !{i64 6101}
!175 = !{i64 6113}
!176 = !{i64 6118}
!177 = !{i64 6130}
!178 = !{i64 6135}
!179 = !{i64 6137}
!180 = !{i64 6152}
