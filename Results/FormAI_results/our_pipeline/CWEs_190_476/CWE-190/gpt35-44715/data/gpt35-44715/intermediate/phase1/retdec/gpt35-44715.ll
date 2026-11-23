source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [3 x i8] c"  \00"
@global_var_200b = constant [3 x i8] c"%s\00"
@global_var_200e = constant [5 x i8] c"<br>\00"
@global_var_2013 = constant [5 x i8] c"<hr>\00"
@global_var_2018 = constant [6 x i8] c"</br>\00"
@global_var_201e = constant [6 x i8] c"</hr>\00"
@global_var_2024 = constant [3 x i8] c"<>\00"
@global_var_2030 = constant [31 x i8] c"Error: mismatched tag - %s %s\0A\00"
@global_var_204f = constant [20 x i8] c"Usage: %s FILENAME\0A\00"
@global_var_2065 = constant [23 x i8] c"Error opening file %s\0A\00"
@global_var_207c = constant [25 x i8] c"Error allocating memory\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"/\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@3 = internal constant [2 x i8] c"r\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2027 = constant [2 x i8] c"/\00"
@global_var_2063 = constant [2 x i8] c"r\00"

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

define void @function_1120(i64* %d) local_unnamed_addr {
dec_label_pc_1120:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1130(i64* %ptr) local_unnamed_addr {
dec_label_pc_1130:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1140(i32 %c) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1150(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1170(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1180(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  call void @rewind(%_IO_FILE* %stream), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1190(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_11a0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11b0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11c0(i32 %size) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_11d0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define %_IO_FILE* @function_11e0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define i8* @function_11f0(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !19
  ret i8* %0, !insn.addr !19
}

define void @function_1200(i32 %status) local_unnamed_addr {
dec_label_pc_1200:
  call void @exit(i32 %status), !insn.addr !20
  ret void, !insn.addr !20
}

define i32 @function_1210(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1220:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !22
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !22
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !22
  %3 = call i32 @__libc_start_main(i64 5481, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !22
  %4 = call i64 @__asm_hlt(), !insn.addr !23
  unreachable, !insn.addr !23
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 16400, !insn.addr !24
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1280:
  ret i64 0, !insn.addr !25
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !26
  %3 = icmp eq i8 %2, 0, !insn.addr !26
  %4 = icmp eq i1 %3, false, !insn.addr !27
  br i1 %4, label %dec_label_pc_12f8, label %dec_label_pc_12cd, !insn.addr !27

dec_label_pc_12cd:                                ; preds = %dec_label_pc_12c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !28
  %6 = icmp eq i64 %5, 0, !insn.addr !28
  br i1 %6, label %dec_label_pc_12e7, label %dec_label_pc_12db, !insn.addr !29

dec_label_pc_12db:                                ; preds = %dec_label_pc_12cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !30
  %8 = inttoptr i64 %7 to i64*, !insn.addr !31
  call void @__cxa_finalize(i64* %8), !insn.addr !31
  br label %dec_label_pc_12e7, !insn.addr !31

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !32
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !33
  ret i64 %9, !insn.addr !34

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12c0
  ret i64 %1, !insn.addr !35

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64 @register_tm_clones(), !insn.addr !36
  ret i64 %0, !insn.addr !36
}

define i64 @print_indentation(i64 %arg1) local_unnamed_addr {
dec_label_pc_1309:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !37
  %storemerge2.reg2mem = alloca i32, !insn.addr !37
  %0 = trunc i64 %arg1 to i32, !insn.addr !38
  %1 = icmp sgt i32 %0, 0, !insn.addr !39
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !39
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !39
  br i1 %1, label %dec_label_pc_1321, label %dec_label_pc_1341, !insn.addr !39

dec_label_pc_1321:                                ; preds = %dec_label_pc_1309, %dec_label_pc_1321
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !40
  %3 = add nuw nsw i32 %storemerge2.reload, 1, !insn.addr !41
  %exitcond = icmp eq i32 %3, %0
  store i32 %3, i32* %storemerge2.reg2mem, !insn.addr !39
  br i1 %exitcond, label %dec_label_pc_1339.dec_label_pc_1341_crit_edge, label %dec_label_pc_1321, !insn.addr !39

dec_label_pc_1339.dec_label_pc_1341_crit_edge:    ; preds = %dec_label_pc_1321
  %phitmp = and i64 %arg1, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1341

dec_label_pc_1341:                                ; preds = %dec_label_pc_1339.dec_label_pc_1341_crit_edge, %dec_label_pc_1309
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !42

; uselistorder directives
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1321, { 1, 0 }
}

define i64 @print_element(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1345:
  %rax.0.in.reg2mem = alloca i64, !insn.addr !43
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200b, i64 0, i64 0), i8* %0), !insn.addr !44
  %2 = call i32 @strcmp(i8* %0, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !45
  %3 = icmp eq i32 %2, 0, !insn.addr !46
  br i1 %3, label %dec_label_pc_13b2, label %dec_label_pc_138e, !insn.addr !47

dec_label_pc_138e:                                ; preds = %dec_label_pc_1345
  %4 = call i32 @strcmp(i8* %0, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !48
  %5 = icmp eq i32 %4, 0, !insn.addr !49
  br i1 %5, label %dec_label_pc_13b2, label %dec_label_pc_13a8, !insn.addr !50

dec_label_pc_13a8:                                ; preds = %dec_label_pc_138e
  %6 = call i32 @putchar(i32 10), !insn.addr !51
  br label %dec_label_pc_13b2, !insn.addr !51

dec_label_pc_13b2:                                ; preds = %dec_label_pc_13a8, %dec_label_pc_138e, %dec_label_pc_1345
  %7 = inttoptr i64 %arg2 to i8*, !insn.addr !52
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200b, i64 0, i64 0), i8* %7), !insn.addr !52
  %9 = call i32 @strcmp(i8* %7, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !53
  %10 = icmp eq i32 %9, 0, !insn.addr !54
  store i64 0, i64* %rax.0.in.reg2mem, !insn.addr !55
  br i1 %10, label %dec_label_pc_140b, label %dec_label_pc_13e7, !insn.addr !55

dec_label_pc_13e7:                                ; preds = %dec_label_pc_13b2
  %11 = call i32 @strcmp(i8* %7, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !56
  %12 = icmp eq i32 %11, 0, !insn.addr !57
  store i64 0, i64* %rax.0.in.reg2mem, !insn.addr !58
  br i1 %12, label %dec_label_pc_140b, label %dec_label_pc_1401, !insn.addr !58

dec_label_pc_1401:                                ; preds = %dec_label_pc_13e7
  %13 = call i32 @putchar(i32 10), !insn.addr !59
  %phitmp = sext i32 %13 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !59
  br label %dec_label_pc_140b, !insn.addr !59

dec_label_pc_140b:                                ; preds = %dec_label_pc_1401, %dec_label_pc_13e7, %dec_label_pc_13b2
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !60

; uselistorder directives
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
}

define i64 @beautify_html(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_140e:
  %rax.0.reg2mem = alloca i64, !insn.addr !61
  %storemerge4.in7.reg2mem = alloca i8*, !insn.addr !61
  %storemerge48.reg2mem = alloca i64, !insn.addr !61
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !62
  %1 = call i8* @strtok(i8* %0, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0)), !insn.addr !62
  %storemerge46 = ptrtoint i8* %1 to i64
  %2 = icmp eq i8* %1, null, !insn.addr !63
  %3 = icmp eq i1 %2, false, !insn.addr !64
  store i64 %storemerge46, i64* %rax.0.reg2mem, !insn.addr !64
  br i1 %3, label %dec_label_pc_1440.lr.ph, label %dec_label_pc_1567, !insn.addr !64

dec_label_pc_1440.lr.ph:                          ; preds = %dec_label_pc_140e
  %sext = mul i64 %arg2, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !65
  %5 = and i64 %4, 4294967295
  %6 = add nsw i64 %4, 1
  %7 = and i64 %6, 4294967295
  store i64 %storemerge46, i64* %storemerge48.reg2mem
  store i8* %1, i8** %storemerge4.in7.reg2mem
  br label %dec_label_pc_1440

dec_label_pc_1440:                                ; preds = %dec_label_pc_1440.lr.ph, %dec_label_pc_153e
  %8 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0)), !insn.addr !66
  %9 = icmp eq i8* %8, null, !insn.addr !67
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %9, label %dec_label_pc_1567, label %dec_label_pc_1463, !insn.addr !68

dec_label_pc_1463:                                ; preds = %dec_label_pc_1440
  %storemerge4.in7.reload = load i8*, i8** %storemerge4.in7.reg2mem
  %10 = ptrtoint i8* %8 to i64
  %11 = call i32 @strcmp(i8* nonnull %8, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2027, i64 0, i64 0)), !insn.addr !69
  %12 = icmp eq i32 %11, 0, !insn.addr !70
  br i1 %12, label %dec_label_pc_14f2, label %dec_label_pc_147d, !insn.addr !71

dec_label_pc_147d:                                ; preds = %dec_label_pc_1463
  %storemerge48.reload = load i64, i64* %storemerge48.reg2mem
  %13 = call i64 @print_indentation(i64 %5), !insn.addr !72
  %14 = call i64 @print_element(i64 %storemerge48.reload, i64 %10), !insn.addr !73
  %15 = call i32 @strcmp(i8* %storemerge4.in7.reload, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !74
  %16 = icmp eq i32 %15, 0, !insn.addr !75
  br i1 %16, label %dec_label_pc_153e, label %dec_label_pc_14b8, !insn.addr !76

dec_label_pc_14b8:                                ; preds = %dec_label_pc_147d
  %17 = call i32 @strcmp(i8* %storemerge4.in7.reload, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !77
  %18 = icmp eq i32 %17, 0, !insn.addr !78
  br i1 %18, label %dec_label_pc_153e, label %dec_label_pc_14d2, !insn.addr !79

dec_label_pc_14d2:                                ; preds = %dec_label_pc_14b8
  %19 = call i64 @beautify_html(i64 %10, i64 %7), !insn.addr !80
  %20 = call i64 @print_indentation(i64 %5), !insn.addr !81
  br label %dec_label_pc_153e, !insn.addr !82

dec_label_pc_14f2:                                ; preds = %dec_label_pc_1463
  %21 = add i64 %10, 1, !insn.addr !83
  %22 = inttoptr i64 %21 to i8*, !insn.addr !84
  %23 = call i32 @strcmp(i8* %storemerge4.in7.reload, i8* %22), !insn.addr !84
  %24 = icmp eq i32 %23, 0, !insn.addr !85
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !86
  br i1 %24, label %dec_label_pc_1567, label %dec_label_pc_150d, !insn.addr !86

dec_label_pc_150d:                                ; preds = %dec_label_pc_14f2
  %25 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !87
  %26 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %25, i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2030, i64 0, i64 0), i8* %storemerge4.in7.reload, i8* %22), !insn.addr !88
  call void @exit(i32 1), !insn.addr !89
  unreachable, !insn.addr !89

dec_label_pc_153e:                                ; preds = %dec_label_pc_14d2, %dec_label_pc_14b8, %dec_label_pc_147d
  %27 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0)), !insn.addr !90
  %storemerge4 = ptrtoint i8* %27 to i64
  %28 = icmp eq i8* %27, null, !insn.addr !63
  %29 = icmp eq i1 %28, false, !insn.addr !64
  store i64 %storemerge4, i64* %storemerge48.reg2mem, !insn.addr !64
  store i8* %27, i8** %storemerge4.in7.reg2mem, !insn.addr !64
  store i64 %storemerge4, i64* %rax.0.reg2mem, !insn.addr !64
  br i1 %29, label %dec_label_pc_1440, label %dec_label_pc_1567, !insn.addr !64

dec_label_pc_1567:                                ; preds = %dec_label_pc_1440, %dec_label_pc_153e, %dec_label_pc_140e, %dec_label_pc_14f2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !91

; uselistorder directives
  uselistorder i8* %27, { 0, 2, 1 }
  uselistorder i8* %storemerge4.in7.reload, { 3, 2, 0, 1 }
  uselistorder i8* %8, { 0, 2, 1 }
  uselistorder i64 %storemerge46, { 1, 0 }
  uselistorder i64* %storemerge48.reg2mem, { 1, 0, 2 }
  uselistorder i8** %storemerge4.in7.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 4, 2, 3 }
  uselistorder i64 (i64)* @print_indentation, { 1, 0 }
  uselistorder i32 (i8*, i8*)* @strcmp, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i64 4294967295, { 1, 2, 0 }
  uselistorder i8* null, { 2, 3, 1, 4, 0 }
  uselistorder i8* (i8*, i8*)* @strtok, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1567, { 1, 3, 0, 2 }
  uselistorder label %dec_label_pc_1440, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1569:
  %0 = trunc i64 %argc to i32, !insn.addr !92
  %1 = icmp eq i32 %0, 2, !insn.addr !93
  br i1 %1, label %dec_label_pc_15b1, label %dec_label_pc_1582, !insn.addr !94

dec_label_pc_1582:                                ; preds = %dec_label_pc_1569
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !95
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_204f, i64 0, i64 0), i8** %argv), !insn.addr !96
  call void @exit(i32 1), !insn.addr !97
  unreachable, !insn.addr !97

dec_label_pc_15b1:                                ; preds = %dec_label_pc_1569
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !98
  %6 = inttoptr i64 %5 to i64*, !insn.addr !99
  %7 = load i64, i64* %6, align 8, !insn.addr !99
  %8 = inttoptr i64 %7 to i8*, !insn.addr !100
  %9 = call %_IO_FILE* @fopen(i8* %8, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2063, i64 0, i64 0)), !insn.addr !100
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !101
  %11 = icmp eq i1 %10, false, !insn.addr !102
  br i1 %11, label %dec_label_pc_160c, label %dec_label_pc_15d9, !insn.addr !102

dec_label_pc_15d9:                                ; preds = %dec_label_pc_15b1
  %12 = load i64, i64* %6, align 8, !insn.addr !103
  %13 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !104
  %14 = inttoptr i64 %12 to i8*, !insn.addr !105
  %15 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %13, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2065, i64 0, i64 0), i8* %14), !insn.addr !105
  call void @exit(i32 1), !insn.addr !106
  unreachable, !insn.addr !106

dec_label_pc_160c:                                ; preds = %dec_label_pc_15b1
  %16 = call i32 @fseek(%_IO_FILE* %9, i32 0, i32 2), !insn.addr !107
  %17 = call i32 @ftell(%_IO_FILE* %9), !insn.addr !108
  call void @rewind(%_IO_FILE* %9), !insn.addr !109
  %18 = add i32 %17, 1, !insn.addr !110
  %19 = call i64* @malloc(i32 %18), !insn.addr !111
  %20 = icmp eq i64* %19, null, !insn.addr !112
  %21 = icmp eq i1 %20, false, !insn.addr !113
  br i1 %21, label %dec_label_pc_1685, label %dec_label_pc_1658, !insn.addr !113

dec_label_pc_1658:                                ; preds = %dec_label_pc_160c
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !114
  %23 = call i32 @fwrite(i64* bitcast ([25 x i8]* @global_var_207c to i64*), i32 1, i32 24, %_IO_FILE* %22), !insn.addr !115
  call void @exit(i32 1), !insn.addr !116
  unreachable, !insn.addr !116

dec_label_pc_1685:                                ; preds = %dec_label_pc_160c
  %24 = ptrtoint i64* %19 to i64, !insn.addr !111
  %25 = call i32 @fread(i64* %19, i32 1, i32 %17, %_IO_FILE* %9), !insn.addr !117
  %26 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !118
  %27 = sext i32 %17 to i64, !insn.addr !119
  %28 = add i64 %24, %27, !insn.addr !120
  %29 = inttoptr i64 %28 to i8*, !insn.addr !121
  store i8 0, i8* %29, align 1, !insn.addr !121
  %30 = call i64 @beautify_html(i64 %24, i64 0), !insn.addr !122
  call void @free(i64* %19), !insn.addr !123
  ret i64 0, !insn.addr !124

; uselistorder directives
  uselistorder i64 %24, { 1, 0 }
  uselistorder i64* %19, { 0, 1, 3, 2 }
  uselistorder i32 %17, { 1, 0, 2 }
  uselistorder %_IO_FILE* %9, { 1, 0, 4, 3, 2, 5 }
  uselistorder i64 (i64, i64)* @beautify_html, { 1, 0 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i32 0, { 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 1 }
  uselistorder i1 false, { 1, 2, 3, 0, 4 }
  uselistorder void (i32)* @exit, { 3, 2, 1, 0, 4 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2, 3 }
  uselistorder i64 0, { 6, 36, 16, 17, 7, 8, 18, 19, 20, 21, 1, 9, 10, 0, 22, 23, 2, 24, 25, 3, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 4, 37, 11, 5, 38, 12, 13, 14, 15 }
  uselistorder %_IO_FILE** @global_var_4020, { 3, 2, 1, 0 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !125

; uselistorder directives
  uselistorder i32 1, { 1, 9, 10, 11, 16, 12, 13, 14, 4, 3, 2, 5, 17, 7, 6, 0, 15, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @rewind(%_IO_FILE*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4388}
!7 = !{i64 4404}
!8 = !{i64 4420}
!9 = !{i64 4436}
!10 = !{i64 4452}
!11 = !{i64 4468}
!12 = !{i64 4484}
!13 = !{i64 4500}
!14 = !{i64 4516}
!15 = !{i64 4532}
!16 = !{i64 4548}
!17 = !{i64 4564}
!18 = !{i64 4580}
!19 = !{i64 4596}
!20 = !{i64 4612}
!21 = !{i64 4628}
!22 = !{i64 4671}
!23 = !{i64 4677}
!24 = !{i64 4728}
!25 = !{i64 4792}
!26 = !{i64 4804}
!27 = !{i64 4811}
!28 = !{i64 4814}
!29 = !{i64 4825}
!30 = !{i64 4827}
!31 = !{i64 4834}
!32 = !{i64 4839}
!33 = !{i64 4844}
!34 = !{i64 4852}
!35 = !{i64 4856}
!36 = !{i64 4868}
!37 = !{i64 4873}
!38 = !{i64 4924}
!39 = !{i64 4927}
!40 = !{i64 4912}
!41 = !{i64 4917}
!42 = !{i64 4932}
!43 = !{i64 4933}
!44 = !{i64 4975}
!45 = !{i64 4997}
!46 = !{i64 5002}
!47 = !{i64 5004}
!48 = !{i64 5023}
!49 = !{i64 5028}
!50 = !{i64 5030}
!51 = !{i64 5037}
!52 = !{i64 5064}
!53 = !{i64 5086}
!54 = !{i64 5091}
!55 = !{i64 5093}
!56 = !{i64 5112}
!57 = !{i64 5117}
!58 = !{i64 5119}
!59 = !{i64 5126}
!60 = !{i64 5133}
!61 = !{i64 5134}
!62 = !{i64 5170}
!63 = !{i64 5462}
!64 = !{i64 5467}
!65 = !{i64 5150}
!66 = !{i64 5199}
!67 = !{i64 5208}
!68 = !{i64 5213}
!69 = !{i64 5236}
!70 = !{i64 5241}
!71 = !{i64 5243}
!72 = !{i64 5250}
!73 = !{i64 5269}
!74 = !{i64 5291}
!75 = !{i64 5296}
!76 = !{i64 5298}
!77 = !{i64 5321}
!78 = !{i64 5326}
!79 = !{i64 5328}
!80 = !{i64 5345}
!81 = !{i64 5355}
!82 = !{i64 5360}
!83 = !{i64 5366}
!84 = !{i64 5380}
!85 = !{i64 5385}
!86 = !{i64 5387}
!87 = !{i64 5397}
!88 = !{i64 5423}
!89 = !{i64 5433}
!90 = !{i64 5453}
!91 = !{i64 5480}
!92 = !{i64 5493}
!93 = !{i64 5500}
!94 = !{i64 5504}
!95 = !{i64 5513}
!96 = !{i64 5538}
!97 = !{i64 5548}
!98 = !{i64 5557}
!99 = !{i64 5561}
!100 = !{i64 5577}
!101 = !{i64 5586}
!102 = !{i64 5591}
!103 = !{i64 5601}
!104 = !{i64 5604}
!105 = !{i64 5629}
!106 = !{i64 5639}
!107 = !{i64 5661}
!108 = !{i64 5673}
!109 = !{i64 5688}
!110 = !{i64 5696}
!111 = !{i64 5704}
!112 = !{i64 5713}
!113 = !{i64 5718}
!114 = !{i64 5720}
!115 = !{i64 5750}
!116 = !{i64 5760}
!117 = !{i64 5787}
!118 = !{i64 5799}
!119 = !{i64 5807}
!120 = !{i64 5814}
!121 = !{i64 5817}
!122 = !{i64 5832}
!123 = !{i64 5844}
!124 = !{i64 5855}
!125 = !{i64 5868}
