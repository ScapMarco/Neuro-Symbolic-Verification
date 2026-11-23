source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_200a = constant [16 x i8] c"%s,%s,%s,%s,%d\0A\00"
@global_var_580 = local_unnamed_addr global i64 0
@global_var_2020 = constant [36 x i8] c"Usage: %s <log_file> <output_file>\0A\00"
@global_var_2046 = constant [24 x i8] c"Error opening log file.\00"
@global_var_2060 = constant [27 x i8] c"Error opening output file.\00"
@global_var_2080 = constant [40 x i8] c"IP Address,Date,Method,URL,Status Code\0A\00"
@global_var_20a8 = constant [12 x i8] c"192.168.1.1\00"
@0 = external global i32
@1 = internal constant [2 x i8] c" \00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"r\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@5 = internal constant [2 x i8] c"w\00"
@6 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @5, i64 0, i64 0)
@global_var_400 = global i32 0
@global_var_2008 = constant [2 x i8] c" \00"
@global_var_2044 = constant [2 x i8] c"r\00"
@global_var_205e = constant [2 x i8] c"w\00"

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

define i8* @function_1100(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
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

define i8* @function_1150(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i32 @function_1160(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1170(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i8* @function_1190(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !16
  ret i8* %0, !insn.addr !16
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
  %3 = call i32 @__libc_start_main(i64 5209, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @parse_log_line(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = ptrtoint i64* %arg2 to i64
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !34
  %2 = call i8* @strtok(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !34
  %3 = bitcast i64* %arg2 to i8*, !insn.addr !35
  %4 = call i8* @strcpy(i8* %3, i8* %2), !insn.addr !35
  %5 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  %6 = add i64 %0, 16, !insn.addr !37
  %7 = inttoptr i64 %6 to i8*, !insn.addr !38
  %8 = call i8* @strcpy(i8* %7, i8* %5), !insn.addr !38
  %9 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !39
  %10 = add i64 %0, 48, !insn.addr !40
  %11 = inttoptr i64 %10 to i8*, !insn.addr !41
  %12 = call i8* @strcpy(i8* %11, i8* %9), !insn.addr !41
  %13 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !42
  %14 = add i64 %0, 64, !insn.addr !43
  %15 = inttoptr i64 %14 to i8*, !insn.addr !44
  %16 = call i8* @strcpy(i8* %15, i8* %13), !insn.addr !44
  %17 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !45
  %18 = call i32 @atoi(i8* %17), !insn.addr !46
  %19 = sext i32 %18 to i64, !insn.addr !46
  %20 = add i64 %0, 320, !insn.addr !47
  %21 = inttoptr i64 %20 to i32*, !insn.addr !47
  store i32 %18, i32* %21, align 4, !insn.addr !47
  ret i64 %19, !insn.addr !48

; uselistorder directives
  uselistorder i64 %0, { 2, 1, 0, 3 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 3, 2, 1, 0, 4 }
  uselistorder i8* (i8*, i8*)* @strtok, { 4, 3, 2, 1, 0, 5 }
}

define i64 @write_csv_entry(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_13a0:
  %0 = ptrtoint i64* %arg2 to i64
  %1 = add i64 %0, 320, !insn.addr !49
  %2 = inttoptr i64 %1 to i32*, !insn.addr !49
  %3 = load i32, i32* %2, align 4, !insn.addr !49
  %4 = zext i32 %3 to i64, !insn.addr !49
  %5 = add i64 %0, 64, !insn.addr !50
  %6 = add i64 %0, 48, !insn.addr !51
  %7 = add i64 %0, 16, !insn.addr !52
  %8 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !53
  %9 = inttoptr i64 %7 to i8*, !insn.addr !53
  %10 = inttoptr i64 %6 to i8*, !insn.addr !53
  %11 = inttoptr i64 %5 to i8*, !insn.addr !53
  %12 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %8, i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_200a, i64 0, i64 0), i64* %arg2, i8* %9, i8* %10, i8* %11, i64 %4), !insn.addr !53
  %13 = sext i32 %12 to i64, !insn.addr !53
  ret i64 %13, !insn.addr !54
}

define i64 @filter_by_ip(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1404:
  %0 = bitcast i64* %arg1 to i8*, !insn.addr !55
  %1 = inttoptr i64 %arg2 to i8*, !insn.addr !55
  %2 = call i32 @strcmp(i8* %0, i8* %1), !insn.addr !55
  %3 = icmp eq i32 %2, 0, !insn.addr !56
  %4 = zext i1 %3 to i64, !insn.addr !57
  ret i64 %4, !insn.addr !58
}

define i64 @filter_by_status_code(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1435:
  %0 = trunc i64 %arg2 to i32, !insn.addr !59
  %1 = add i64 %arg1, 320, !insn.addr !60
  %2 = inttoptr i64 %1 to i32*, !insn.addr !60
  %3 = load i32, i32* %2, align 4, !insn.addr !60
  %4 = icmp eq i32 %3, %0, !insn.addr !61
  %5 = zext i1 %4 to i64, !insn.addr !62
  ret i64 %5, !insn.addr !63
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1459:
  %rax.1.reg2mem = alloca i64, !insn.addr !64
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %stack_var_-1384 = alloca i64, align 8
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !65
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !66
  %2 = icmp sgt i32 %0, 2, !insn.addr !67
  br i1 %2, label %dec_label_pc_14b8, label %dec_label_pc_148d, !insn.addr !67

dec_label_pc_148d:                                ; preds = %dec_label_pc_1459
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2020, i64 0, i64 0), i8** %argv), !insn.addr !68
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_1646, !insn.addr !69

dec_label_pc_14b8:                                ; preds = %dec_label_pc_1459
  %4 = ptrtoint i8** %argv to i64, !insn.addr !70
  %5 = add i64 %4, 8, !insn.addr !71
  %6 = inttoptr i64 %5 to i64*, !insn.addr !72
  %7 = load i64, i64* %6, align 8, !insn.addr !72
  %8 = inttoptr i64 %7 to i8*, !insn.addr !73
  %9 = call %_IO_FILE* @fopen(i8* %8, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2044, i64 0, i64 0)), !insn.addr !73
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !74
  %11 = icmp eq i1 %10, false, !insn.addr !75
  br i1 %11, label %dec_label_pc_1502, label %dec_label_pc_14e9, !insn.addr !75

dec_label_pc_14e9:                                ; preds = %dec_label_pc_14b8
  %12 = call i32 @puts(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2046, i64 0, i64 0)), !insn.addr !76
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_1646, !insn.addr !77

dec_label_pc_1502:                                ; preds = %dec_label_pc_14b8
  %13 = add i64 %4, 16, !insn.addr !78
  %14 = inttoptr i64 %13 to i64*, !insn.addr !79
  %15 = load i64, i64* %14, align 8, !insn.addr !79
  %16 = inttoptr i64 %15 to i8*, !insn.addr !80
  %17 = call %_IO_FILE* @fopen(i8* %16, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_205e, i64 0, i64 0)), !insn.addr !80
  %18 = icmp eq %_IO_FILE* %17, null, !insn.addr !81
  %19 = icmp eq i1 %18, false, !insn.addr !82
  br i1 %19, label %dec_label_pc_155b, label %dec_label_pc_1533, !insn.addr !82

dec_label_pc_1533:                                ; preds = %dec_label_pc_1502
  %20 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !83
  %21 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !84
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !85
  br label %dec_label_pc_1646, !insn.addr !85

dec_label_pc_155b:                                ; preds = %dec_label_pc_1502
  %22 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !86
  %23 = call i8* @fgets(i8* nonnull %22, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %9), !insn.addr !86
  %24 = call i64 @parse_log_line(i64* nonnull %stack_var_-1048, i64* nonnull %stack_var_-1384), !insn.addr !87
  %25 = call i32 @fwrite(i64* bitcast ([40 x i8]* @global_var_2080 to i64*), i32 1, i32 39, %_IO_FILE* %17), !insn.addr !88
  %26 = call i8* @fgets(i8* nonnull %22, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %9), !insn.addr !89
  %27 = icmp eq i8* %26, null, !insn.addr !90
  %28 = icmp eq i1 %27, false, !insn.addr !91
  br i1 %28, label %dec_label_pc_15b4.lr.ph, label %dec_label_pc_1623, !insn.addr !91

dec_label_pc_15b4.lr.ph:                          ; preds = %dec_label_pc_155b
  %29 = ptrtoint %_IO_FILE* %17 to i64
  br label %dec_label_pc_15b4

dec_label_pc_15b4:                                ; preds = %dec_label_pc_15b4.lr.ph, %dec_label_pc_1603.backedge
  %30 = call i64 @parse_log_line(i64* nonnull %stack_var_-1048, i64* nonnull %stack_var_-1384), !insn.addr !92
  %31 = call i64 @filter_by_ip(i64* nonnull %stack_var_-1384, i64 ptrtoint ([12 x i8]* @global_var_20a8 to i64)), !insn.addr !93
  %32 = trunc i64 %31 to i32, !insn.addr !94
  %33 = icmp eq i32 %32, 0, !insn.addr !94
  br i1 %33, label %dec_label_pc_1603.backedge, label %dec_label_pc_15ea, !insn.addr !95

dec_label_pc_1603.backedge:                       ; preds = %dec_label_pc_15b4, %dec_label_pc_15ea
  %34 = call i8* @fgets(i8* nonnull %22, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %9), !insn.addr !89
  %35 = icmp eq i8* %34, null, !insn.addr !90
  %36 = icmp eq i1 %35, false, !insn.addr !91
  br i1 %36, label %dec_label_pc_15b4, label %dec_label_pc_1623, !insn.addr !91

dec_label_pc_15ea:                                ; preds = %dec_label_pc_15b4
  %37 = call i64 @write_csv_entry(i64 %29, i64* nonnull %stack_var_-1384), !insn.addr !96
  br label %dec_label_pc_1603.backedge, !insn.addr !96

dec_label_pc_1623:                                ; preds = %dec_label_pc_1603.backedge, %dec_label_pc_155b
  %38 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !97
  %39 = call i32 @fclose(%_IO_FILE* %17), !insn.addr !98
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1646, !insn.addr !99

dec_label_pc_1646:                                ; preds = %dec_label_pc_1623, %dec_label_pc_1533, %dec_label_pc_14e9, %dec_label_pc_148d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %40 = call i64 @__readfsqword(i64 40), !insn.addr !100
  %41 = icmp eq i64 %1, %40, !insn.addr !100
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !101
  br i1 %41, label %dec_label_pc_165a, label %dec_label_pc_1655, !insn.addr !101

dec_label_pc_1655:                                ; preds = %dec_label_pc_1646
  call void @__stack_chk_fail(), !insn.addr !102
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !102
  br label %dec_label_pc_165a, !insn.addr !102

dec_label_pc_165a:                                ; preds = %dec_label_pc_1655, %dec_label_pc_1646
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !103

; uselistorder directives
  uselistorder i8* %22, { 1, 0, 2 }
  uselistorder %_IO_FILE* %9, { 2, 3, 0, 4, 1, 5 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i8* null, { 1, 0, 2, 3, 4, 5 }
  uselistorder i64 (i64*, i64*)* @parse_log_line, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 2, 0, 1, 3 }
  uselistorder i32 0, { 1, 2, 0 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i1 false, { 1, 0, 2, 3, 4 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 1, { 2, 1, 0 }
  uselistorder i64 0, { 0, 15, 16, 2, 3, 17, 18, 4, 5, 19, 20, 21, 22, 6, 7, 25, 8, 1, 26, 9, 10, 11, 12, 13, 14, 23, 24 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1603.backedge, { 1, 0 }
  uselistorder label %dec_label_pc_15b4, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_165c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !104

; uselistorder directives
  uselistorder i32 1, { 1, 5, 7, 6, 3, 2, 0, 8, 4 }
}

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!34 = !{i64 4814}
!35 = !{i64 4837}
!36 = !{i64 4857}
!37 = !{i64 4870}
!38 = !{i64 4884}
!39 = !{i64 4904}
!40 = !{i64 4917}
!41 = !{i64 4931}
!42 = !{i64 4951}
!43 = !{i64 4964}
!44 = !{i64 4978}
!45 = !{i64 4998}
!46 = !{i64 5006}
!47 = !{i64 5015}
!48 = !{i64 5023}
!49 = !{i64 5048}
!50 = !{i64 5058}
!51 = !{i64 5066}
!52 = !{i64 5074}
!53 = !{i64 5112}
!54 = !{i64 5123}
!55 = !{i64 5158}
!56 = !{i64 5163}
!57 = !{i64 5168}
!58 = !{i64 5172}
!59 = !{i64 5185}
!60 = !{i64 5192}
!61 = !{i64 5198}
!62 = !{i64 5204}
!63 = !{i64 5208}
!64 = !{i64 5209}
!65 = !{i64 5224}
!66 = !{i64 5237}
!67 = !{i64 5259}
!68 = !{i64 5289}
!69 = !{i64 5299}
!70 = !{i64 5304}
!71 = !{i64 5311}
!72 = !{i64 5315}
!73 = !{i64 5331}
!74 = !{i64 5343}
!75 = !{i64 5351}
!76 = !{i64 5363}
!77 = !{i64 5373}
!78 = !{i64 5385}
!79 = !{i64 5389}
!80 = !{i64 5405}
!81 = !{i64 5417}
!82 = !{i64 5425}
!83 = !{i64 5437}
!84 = !{i64 5452}
!85 = !{i64 5462}
!86 = !{i64 5489}
!87 = !{i64 5514}
!88 = !{i64 5549}
!89 = !{i64 5657}
!90 = !{i64 5662}
!91 = !{i64 5665}
!92 = !{i64 5576}
!93 = !{i64 5601}
!94 = !{i64 5606}
!95 = !{i64 5608}
!96 = !{i64 5630}
!97 = !{i64 5677}
!98 = !{i64 5692}
!99 = !{i64 5697}
!100 = !{i64 5706}
!101 = !{i64 5715}
!102 = !{i64 5717}
!103 = !{i64 5723}
!104 = !{i64 5736}
