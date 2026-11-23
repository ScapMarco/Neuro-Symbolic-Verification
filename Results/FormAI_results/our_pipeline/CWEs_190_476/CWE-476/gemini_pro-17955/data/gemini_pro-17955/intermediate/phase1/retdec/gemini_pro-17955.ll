source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_20f8 = constant [10 x i8] c"ebook_new\00"
@global_var_2010 = constant [73 x i8] c"/home/marcos/Projects/Results/raw_data_FormAI/sources/gemini_pro-17955.c\00"
@global_var_2059 = constant [14 x i8] c"ebook != NULL\00"
@global_var_2067 = constant [21 x i8] c"ebook->lines != NULL\00"
@global_var_2108 = constant [11 x i8] c"ebook_free\00"
@global_var_418 = local_unnamed_addr global i64 0
@global_var_2120 = constant [21 x i8] c"ebook_load_from_file\00"
@global_var_207c = constant [17 x i8] c"filename != NULL\00"
@global_var_2090 = constant [39 x i8] c"ebook->lines[ebook->num_lines] != NULL\00"
@global_var_2138 = constant [12 x i8] c"ebook_print\00"
@global_var_20b7 = constant [3 x i8] c"%s\00"
@global_var_20ba = constant [22 x i8] c"Usage: %s <filename>\0A\00"
@global_var_20d0 = constant [34 x i8] c"Error loading ebook from file %s\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_3e8 = global i32 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_208d = constant [2 x i8] c"r\00"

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

define i8* @function_1110(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1160(i8* %assertion, i8* %file, i32 %line, i8* %function) local_unnamed_addr {
dec_label_pc_1160:
  call void @__assert_fail(i8* %assertion, i8* %file, i32 %line, i8* %function), !insn.addr !13
  ret void, !insn.addr !13
}

define i8* @function_1170(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i32 @function_1180(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_1190(i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i64* @function_11a0(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define %_IO_FILE* @function_11b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5887, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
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

define i64 @ebook_new() local_unnamed_addr {
dec_label_pc_12a9:
  %0 = call i64* @malloc(i32 16), !insn.addr !34
  %1 = icmp eq i64* %0, null, !insn.addr !35
  %2 = icmp eq i1 %1, false, !insn.addr !36
  br i1 %2, label %dec_label_pc_12f2, label %dec_label_pc_12ca, !insn.addr !36

dec_label_pc_12ca:                                ; preds = %dec_label_pc_12a9
  call void @__assert_fail(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2059, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 19, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_20f8, i64 0, i64 0)), !insn.addr !37
  br label %dec_label_pc_12f2, !insn.addr !37

dec_label_pc_12f2:                                ; preds = %dec_label_pc_12ca, %dec_label_pc_12a9
  %3 = call i64* @malloc(i32 8000), !insn.addr !38
  %4 = ptrtoint i64* %3 to i64, !insn.addr !38
  store i64 %4, i64* %0, align 8, !insn.addr !39
  %5 = icmp eq i64* %3, null, !insn.addr !40
  %6 = icmp eq i1 %5, false, !insn.addr !41
  br i1 %6, label %dec_label_pc_133a, label %dec_label_pc_1312, !insn.addr !41

dec_label_pc_1312:                                ; preds = %dec_label_pc_12f2
  call void @__assert_fail(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2067, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 21, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_20f8, i64 0, i64 0)), !insn.addr !42
  br label %dec_label_pc_133a, !insn.addr !42

dec_label_pc_133a:                                ; preds = %dec_label_pc_1312, %dec_label_pc_12f2
  %7 = ptrtoint i64* %0 to i64, !insn.addr !34
  %8 = add i64 %7, 8, !insn.addr !43
  %9 = inttoptr i64 %8 to i32*, !insn.addr !43
  store i32 0, i32* %9, align 4, !insn.addr !43
  %10 = add i64 %7, 12, !insn.addr !44
  %11 = inttoptr i64 %10 to i32*, !insn.addr !44
  store i32 ptrtoint (i32* @global_var_3e8 to i32), i32* %11, align 4, !insn.addr !44
  ret i64 %7, !insn.addr !45

; uselistorder directives
  uselistorder i64* %0, { 2, 0, 1 }
}

define i64 @ebook_free(i64 %arg1) local_unnamed_addr {
dec_label_pc_1356:
  %.pre-phi.pre-phi.reg2mem = alloca i64*, !insn.addr !46
  %rdi.11.reg2mem = alloca i64, !insn.addr !46
  %storemerge2.reg2mem = alloca i32, !insn.addr !46
  %.reg2mem = alloca i64, !insn.addr !46
  %rdi.0.reg2mem = alloca i64, !insn.addr !46
  %0 = icmp eq i64 %arg1, 0, !insn.addr !47
  %1 = icmp eq i1 %0, false, !insn.addr !48
  store i64 %arg1, i64* %rdi.0.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_1395, label %dec_label_pc_136d, !insn.addr !48

dec_label_pc_136d:                                ; preds = %dec_label_pc_1356
  call void @__assert_fail(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2059, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 28, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2108, i64 0, i64 0)), !insn.addr !49
  store i64 ptrtoint ([14 x i8]* @global_var_2059 to i64), i64* %rdi.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1395, !insn.addr !49

dec_label_pc_1395:                                ; preds = %dec_label_pc_136d, %dec_label_pc_1356
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %2 = add i64 %arg1, 8, !insn.addr !50
  %3 = inttoptr i64 %2 to i32*, !insn.addr !50
  %4 = load i32, i32* %3, align 4, !insn.addr !50
  %5 = icmp eq i32 %4, 0, !insn.addr !51
  store i64 0, i64* %.reg2mem, !insn.addr !51
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !51
  store i64 %rdi.0.reload, i64* %rdi.11.reg2mem, !insn.addr !51
  br i1 %5, label %dec_label_pc_1395.dec_label_pc_13cd_crit_edge, label %dec_label_pc_139e, !insn.addr !51

dec_label_pc_1395.dec_label_pc_13cd_crit_edge:    ; preds = %dec_label_pc_1395
  %.pre = inttoptr i64 %rdi.0.reload to i64*
  store i64* %.pre, i64** %.pre-phi.pre-phi.reg2mem
  br label %dec_label_pc_13cd

dec_label_pc_139e:                                ; preds = %dec_label_pc_1395, %dec_label_pc_139e
  %rdi.11.reload = load i64, i64* %rdi.11.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %6 = mul i64 %.reload, 8, !insn.addr !52
  %7 = add i64 %rdi.11.reload, %6, !insn.addr !53
  %8 = inttoptr i64 %7 to i64*, !insn.addr !54
  %9 = load i64, i64* %8, align 8, !insn.addr !54
  %10 = inttoptr i64 %9 to i64*
  call void @free(i64* %10), !insn.addr !55
  %11 = add i32 %storemerge2.reload, 1, !insn.addr !56
  %12 = load i32, i32* %3, align 4, !insn.addr !50
  %13 = zext i32 %12 to i64, !insn.addr !50
  %14 = sext i32 %11 to i64, !insn.addr !51
  %15 = icmp slt i64 %14, %13, !insn.addr !51
  store i64 %14, i64* %.reg2mem, !insn.addr !51
  store i32 %11, i32* %storemerge2.reg2mem, !insn.addr !51
  store i64 %9, i64* %rdi.11.reg2mem, !insn.addr !51
  store i64* %10, i64** %.pre-phi.pre-phi.reg2mem, !insn.addr !51
  br i1 %15, label %dec_label_pc_139e, label %dec_label_pc_13cd, !insn.addr !51

dec_label_pc_13cd:                                ; preds = %dec_label_pc_139e, %dec_label_pc_1395.dec_label_pc_13cd_crit_edge
  %.pre-phi.pre-phi.reload = load i64*, i64** %.pre-phi.pre-phi.reg2mem
  call void @free(i64* %.pre-phi.pre-phi.reload), !insn.addr !57
  %16 = inttoptr i64 %arg1 to i64*, !insn.addr !58
  call void @free(i64* %16), !insn.addr !58
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !59

; uselistorder directives
  uselistorder i32* %3, { 1, 0 }
  uselistorder i64 %rdi.0.reload, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.11.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2, 3 }
  uselistorder i64 %arg1, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_139e, { 1, 0 }
}

define i64 @ebook_load_from_file(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13eb:
  %rax.0.reg2mem = alloca i64, !insn.addr !60
  %storemerge.reg2mem = alloca i64, !insn.addr !60
  %rdi.0.reg2mem = alloca i64, !insn.addr !60
  %.pre-phi4.reg2mem = alloca i64, !insn.addr !60
  %stack_var_-1032 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !61
  %1 = icmp eq i64 %arg1, 0, !insn.addr !62
  %2 = icmp eq i1 %1, false, !insn.addr !63
  br i1 %2, label %dec_label_pc_144a, label %dec_label_pc_1422, !insn.addr !63

dec_label_pc_1422:                                ; preds = %dec_label_pc_13eb
  call void @__assert_fail(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2059, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 37, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2120, i64 0, i64 0)), !insn.addr !64
  br label %dec_label_pc_144a, !insn.addr !64

dec_label_pc_144a:                                ; preds = %dec_label_pc_1422, %dec_label_pc_13eb
  %3 = icmp eq i64 %arg2, 0, !insn.addr !65
  %4 = icmp eq i1 %3, false, !insn.addr !66
  br i1 %4, label %dec_label_pc_147c, label %dec_label_pc_1454, !insn.addr !66

dec_label_pc_1454:                                ; preds = %dec_label_pc_144a
  call void @__assert_fail(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_207c, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 38, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2120, i64 0, i64 0)), !insn.addr !67
  br label %dec_label_pc_147c, !insn.addr !67

dec_label_pc_147c:                                ; preds = %dec_label_pc_1454, %dec_label_pc_144a
  %5 = inttoptr i64 %arg2 to i8*, !insn.addr !68
  %6 = call %_IO_FILE* @fopen(i8* %5, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_208d, i64 0, i64 0)), !insn.addr !68
  %7 = icmp eq %_IO_FILE* %6, null, !insn.addr !69
  %8 = icmp eq i1 %7, false, !insn.addr !70
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !70
  br i1 %8, label %dec_label_pc_1623.preheader, label %dec_label_pc_165b, !insn.addr !70

dec_label_pc_1623.preheader:                      ; preds = %dec_label_pc_147c
  %9 = bitcast i64* %stack_var_-1032 to i8*, !insn.addr !71
  %10 = call i8* @fgets(i8* nonnull %9, i32 ptrtoint (i32* @global_var_3e8 to i32), %_IO_FILE* %6), !insn.addr !71
  %11 = icmp eq i8* %10, null, !insn.addr !72
  %12 = icmp eq i1 %11, false, !insn.addr !73
  br i1 %12, label %dec_label_pc_14b4.lr.ph, label %dec_label_pc_1647, !insn.addr !73

dec_label_pc_14b4.lr.ph:                          ; preds = %dec_label_pc_1623.preheader
  %13 = ptrtoint i64* %stack_var_-1032 to i64, !insn.addr !74
  %14 = add i64 %arg1, 8, !insn.addr !75
  %15 = inttoptr i64 %14 to i32*, !insn.addr !75
  %16 = add i64 %arg1, 12, !insn.addr !76
  %17 = inttoptr i64 %16 to i32*, !insn.addr !76
  %18 = inttoptr i64 %arg1 to i64*
  br label %dec_label_pc_14b4

dec_label_pc_14b4:                                ; preds = %dec_label_pc_14b4.lr.ph, %dec_label_pc_15da
  %19 = load i32, i32* %15, align 4, !insn.addr !75
  %20 = load i32, i32* %17, align 4, !insn.addr !76
  %21 = icmp ult i32 %19, %20, !insn.addr !77
  br i1 %21, label %dec_label_pc_1550, label %dec_label_pc_14d0, !insn.addr !77

dec_label_pc_14d0:                                ; preds = %dec_label_pc_14b4
  %22 = mul i32 %20, 16, !insn.addr !78
  %23 = call i64* @realloc(i64* nonnull %stack_var_-1032, i32 %22), !insn.addr !79
  %24 = ptrtoint i64* %23 to i64, !insn.addr !79
  store i64 %24, i64* %18, align 8, !insn.addr !80
  %25 = load i32, i32* %17, align 4, !insn.addr !81
  %26 = mul i32 %25, 2, !insn.addr !82
  store i32 %26, i32* %17, align 4, !insn.addr !83
  br label %dec_label_pc_1550, !insn.addr !83

dec_label_pc_1550:                                ; preds = %dec_label_pc_14d0, %dec_label_pc_14b4
  %27 = call i32 @strlen(i8* nonnull %9), !insn.addr !84
  %28 = sext i32 %27 to i64, !insn.addr !84
  %29 = add nsw i64 %28, 1, !insn.addr !85
  %30 = load i32, i32* %15, align 4, !insn.addr !86
  %31 = sext i32 %30 to i64, !insn.addr !87
  %32 = mul i64 %31, 8, !insn.addr !88
  %33 = add i64 %32, %13, !insn.addr !89
  %34 = trunc i64 %29 to i32, !insn.addr !90
  %35 = call i64* @malloc(i32 %34), !insn.addr !90
  %36 = ptrtoint i64* %35 to i64, !insn.addr !90
  %37 = inttoptr i64 %33 to i64*, !insn.addr !91
  store i64 %36, i64* %37, align 8, !insn.addr !91
  %38 = load i32, i32* %15, align 4, !insn.addr !92
  %39 = sext i32 %38 to i64
  %40 = mul i64 %39, 8
  %41 = add nsw i64 %40, %29, !insn.addr !93
  %42 = inttoptr i64 %41 to i64*, !insn.addr !94
  %43 = load i64, i64* %42, align 8, !insn.addr !94
  %44 = icmp eq i64 %43, 0, !insn.addr !95
  %45 = icmp eq i1 %44, false, !insn.addr !96
  store i64 %40, i64* %.pre-phi4.reg2mem, !insn.addr !96
  store i64 %29, i64* %rdi.0.reg2mem, !insn.addr !96
  br i1 %45, label %dec_label_pc_15da, label %dec_label_pc_15b2, !insn.addr !96

dec_label_pc_15b2:                                ; preds = %dec_label_pc_1550
  call void @__assert_fail(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2090, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 51, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2120, i64 0, i64 0)), !insn.addr !97
  %.pre = load i32, i32* %15, align 4
  %.pre2 = sext i32 %.pre to i64, !insn.addr !98
  %.pre3 = mul i64 %.pre2, 8, !insn.addr !99
  store i64 %.pre3, i64* %.pre-phi4.reg2mem, !insn.addr !97
  store i64 ptrtoint ([39 x i8]* @global_var_2090 to i64), i64* %rdi.0.reg2mem, !insn.addr !97
  br label %dec_label_pc_15da, !insn.addr !97

dec_label_pc_15da:                                ; preds = %dec_label_pc_15b2, %dec_label_pc_1550
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %.pre-phi4.reload = load i64, i64* %.pre-phi4.reg2mem
  %46 = add i64 %rdi.0.reload, %.pre-phi4.reload, !insn.addr !100
  %47 = inttoptr i64 %46 to i64*, !insn.addr !101
  %48 = load i64, i64* %47, align 8, !insn.addr !101
  %49 = inttoptr i64 %48 to i8*, !insn.addr !102
  %50 = call i8* @strcpy(i8* %49, i8* nonnull %9), !insn.addr !102
  %51 = load i32, i32* %15, align 4, !insn.addr !103
  %52 = add i32 %51, 1, !insn.addr !104
  store i32 %52, i32* %15, align 4, !insn.addr !105
  %53 = call i8* @fgets(i8* nonnull %9, i32 ptrtoint (i32* @global_var_3e8 to i32), %_IO_FILE* %6), !insn.addr !71
  %54 = icmp eq i8* %53, null, !insn.addr !72
  %55 = icmp eq i1 %54, false, !insn.addr !73
  br i1 %55, label %dec_label_pc_14b4, label %dec_label_pc_1647, !insn.addr !73

dec_label_pc_1647:                                ; preds = %dec_label_pc_15da, %dec_label_pc_1623.preheader
  %56 = call i32 @fclose(%_IO_FILE* %6), !insn.addr !106
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !107
  br label %dec_label_pc_165b, !insn.addr !107

dec_label_pc_165b:                                ; preds = %dec_label_pc_147c, %dec_label_pc_1647
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %57 = call i64 @__readfsqword(i64 40), !insn.addr !108
  %58 = icmp eq i64 %0, %57, !insn.addr !108
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !109
  br i1 %58, label %dec_label_pc_166f, label %dec_label_pc_166a, !insn.addr !109

dec_label_pc_166a:                                ; preds = %dec_label_pc_165b
  call void @__stack_chk_fail(), !insn.addr !110
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !110
  br label %dec_label_pc_166f, !insn.addr !110

dec_label_pc_166f:                                ; preds = %dec_label_pc_166a, %dec_label_pc_165b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !111

; uselistorder directives
  uselistorder i32* %17, { 1, 0, 2 }
  uselistorder i32* %15, { 2, 1, 0, 3, 4, 5 }
  uselistorder i8* %9, { 3, 1, 2, 0 }
  uselistorder %_IO_FILE* %6, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-1032, { 0, 2, 1 }
  uselistorder i64* %.pre-phi4.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rdi.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 1 }
  uselistorder [39 x i8]* @global_var_2090, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i8* null, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder i32 ptrtoint (i32* @global_var_3e8 to i32), { 1, 0, 2 }
  uselistorder i64 %arg1, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_165b, { 1, 0 }
  uselistorder label %dec_label_pc_14b4, { 1, 0 }
}

define i64 @ebook_print(i64 %arg1) local_unnamed_addr {
dec_label_pc_1675:
  %.lcssa.reg2mem = alloca i64, !insn.addr !112
  %rdi.11.reg2mem = alloca i64, !insn.addr !112
  %storemerge2.reg2mem = alloca i32, !insn.addr !112
  %.reg2mem = alloca i64, !insn.addr !112
  %rdi.0.reg2mem = alloca i64, !insn.addr !112
  %0 = icmp eq i64 %arg1, 0, !insn.addr !113
  %1 = icmp eq i1 %0, false, !insn.addr !114
  store i64 %arg1, i64* %rdi.0.reg2mem, !insn.addr !114
  br i1 %1, label %dec_label_pc_16b4, label %dec_label_pc_168c, !insn.addr !114

dec_label_pc_168c:                                ; preds = %dec_label_pc_1675
  call void @__assert_fail(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2059, i64 0, i64 0), i8* getelementptr inbounds ([73 x i8], [73 x i8]* @global_var_2010, i64 0, i64 0), i32 60, i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2138, i64 0, i64 0)), !insn.addr !115
  store i64 ptrtoint ([14 x i8]* @global_var_2059 to i64), i64* %rdi.0.reg2mem, !insn.addr !115
  br label %dec_label_pc_16b4, !insn.addr !115

dec_label_pc_16b4:                                ; preds = %dec_label_pc_168c, %dec_label_pc_1675
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %2 = add i64 %arg1, 8, !insn.addr !116
  %3 = inttoptr i64 %2 to i32*, !insn.addr !116
  %4 = load i32, i32* %3, align 4, !insn.addr !116
  %5 = icmp eq i32 %4, 0, !insn.addr !117
  store i64 0, i64* %.reg2mem, !insn.addr !117
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !117
  store i64 %rdi.0.reload, i64* %rdi.11.reg2mem, !insn.addr !117
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !117
  br i1 %5, label %dec_label_pc_16fb, label %dec_label_pc_16bd, !insn.addr !117

dec_label_pc_16bd:                                ; preds = %dec_label_pc_16b4, %dec_label_pc_16bd
  %rdi.11.reload = load i64, i64* %rdi.11.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %6 = mul i64 %.reload, 8, !insn.addr !118
  %7 = add i64 %rdi.11.reload, %6, !insn.addr !119
  %8 = inttoptr i64 %7 to i64*, !insn.addr !120
  %9 = load i64, i64* %8, align 8, !insn.addr !120
  %10 = inttoptr i64 %9 to i8*, !insn.addr !121
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_20b7, i64 0, i64 0), i8* %10), !insn.addr !121
  %12 = add i32 %storemerge2.reload, 1, !insn.addr !122
  %13 = load i32, i32* %3, align 4, !insn.addr !116
  %14 = zext i32 %13 to i64, !insn.addr !116
  %15 = sext i32 %12 to i64, !insn.addr !117
  %16 = icmp slt i64 %15, %14, !insn.addr !117
  store i64 %15, i64* %.reg2mem, !insn.addr !117
  store i32 %12, i32* %storemerge2.reg2mem, !insn.addr !117
  store i64 ptrtoint ([3 x i8]* @global_var_20b7 to i64), i64* %rdi.11.reg2mem, !insn.addr !117
  store i64 %14, i64* %.lcssa.reg2mem, !insn.addr !117
  br i1 %16, label %dec_label_pc_16bd, label %dec_label_pc_16fb, !insn.addr !117

dec_label_pc_16fb:                                ; preds = %dec_label_pc_16bd, %dec_label_pc_16b4
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !123

; uselistorder directives
  uselistorder i32* %3, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.11.reg2mem, { 2, 0, 1 }
  uselistorder [3 x i8]* @global_var_20b7, { 1, 0 }
  uselistorder i32 0, { 0, 2, 1, 3, 5, 4 }
  uselistorder void (i8*, i8*, i32, i8*)* @__assert_fail, { 6, 5, 4, 3, 2, 1, 0, 7 }
  uselistorder [14 x i8]* @global_var_2059, { 1, 0 }
  uselistorder i1 false, { 1, 3, 2, 0, 4, 5, 6, 7, 8, 9, 10 }
  uselistorder i64 %arg1, { 1, 0, 2 }
  uselistorder label %dec_label_pc_16bd, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_16ff:
  %rax.0.reg2mem = alloca i64, !insn.addr !124
  %0 = trunc i64 %argc to i32, !insn.addr !125
  %1 = icmp eq i32 %0, 2, !insn.addr !126
  br i1 %1, label %dec_label_pc_1744, label %dec_label_pc_1718, !insn.addr !127

dec_label_pc_1718:                                ; preds = %dec_label_pc_16ff
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !128
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_20ba, i64 0, i64 0), i8** %argv), !insn.addr !129
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !130
  br label %dec_label_pc_17c0, !insn.addr !130

dec_label_pc_1744:                                ; preds = %dec_label_pc_16ff
  %4 = call i64 @ebook_new(), !insn.addr !131
  %5 = ptrtoint i8** %argv to i64, !insn.addr !132
  %6 = add i64 %5, 8, !insn.addr !133
  %7 = inttoptr i64 %6 to i64*, !insn.addr !134
  %8 = load i64, i64* %7, align 8, !insn.addr !134
  %9 = call i64 @ebook_load_from_file(i64 %4, i64 %8), !insn.addr !135
  %10 = trunc i64 %9 to i8
  %11 = icmp eq i8 %10, 1, !insn.addr !136
  br i1 %11, label %dec_label_pc_17a3, label %dec_label_pc_1773, !insn.addr !137

dec_label_pc_1773:                                ; preds = %dec_label_pc_1744
  %12 = load i64, i64* %7, align 8, !insn.addr !138
  %13 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !139
  %14 = inttoptr i64 %12 to i8*, !insn.addr !140
  %15 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %13, i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_20d0, i64 0, i64 0), i8* %14), !insn.addr !140
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !141
  br label %dec_label_pc_17c0, !insn.addr !141

dec_label_pc_17a3:                                ; preds = %dec_label_pc_1744
  %16 = call i64 @ebook_print(i64 %4), !insn.addr !142
  %17 = call i64 @ebook_free(i64 %4), !insn.addr !143
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !144
  br label %dec_label_pc_17c0, !insn.addr !144

dec_label_pc_17c0:                                ; preds = %dec_label_pc_17a3, %dec_label_pc_1773, %dec_label_pc_1718
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !145

; uselistorder directives
  uselistorder i64 %4, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64 8, { 5, 0, 6, 1, 2, 3, 7, 4, 8, 9 }
  uselistorder i64 1, { 1, 0, 2, 3 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 11, 12, 13, 14, 15, 16, 1, 2, 17, 18, 36, 19, 20, 37, 3, 6, 7, 21, 22, 38, 23, 24, 39, 4, 25, 26, 40, 27, 28, 29, 30, 31, 32, 33, 34, 41, 8, 5, 42, 9, 10, 35 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_17c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !146

; uselistorder directives
  uselistorder i32 1, { 1, 2, 21, 7, 6, 5, 4, 3, 18, 19, 11, 10, 9, 8, 22, 16, 15, 14, 13, 12, 0, 20, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @__assert_fail(i8*, i8*, i32, i8*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!34 = !{i64 4794}
!35 = !{i64 4803}
!36 = !{i64 4808}
!37 = !{i64 4845}
!38 = !{i64 4855}
!39 = !{i64 4867}
!40 = !{i64 4877}
!41 = !{i64 4880}
!42 = !{i64 4917}
!43 = !{i64 4926}
!44 = !{i64 4937}
!45 = !{i64 4949}
!46 = !{i64 4950}
!47 = !{i64 4966}
!48 = !{i64 4971}
!49 = !{i64 5008}
!50 = !{i64 5061}
!51 = !{i64 5067}
!52 = !{i64 5035}
!53 = !{i64 5039}
!54 = !{i64 5042}
!55 = !{i64 5048}
!56 = !{i64 5053}
!57 = !{i64 5079}
!58 = !{i64 5091}
!59 = !{i64 5098}
!60 = !{i64 5099}
!61 = !{i64 5129}
!62 = !{i64 5144}
!63 = !{i64 5152}
!64 = !{i64 5189}
!65 = !{i64 5194}
!66 = !{i64 5202}
!67 = !{i64 5239}
!68 = !{i64 5264}
!69 = !{i64 5276}
!70 = !{i64 5284}
!71 = !{i64 5689}
!72 = !{i64 5694}
!73 = !{i64 5697}
!74 = !{i64 5686}
!75 = !{i64 5307}
!76 = !{i64 5317}
!77 = !{i64 5322}
!78 = !{i64 5340}
!79 = !{i64 5363}
!80 = !{i64 5375}
!81 = !{i64 5440}
!82 = !{i64 5443}
!83 = !{i64 5453}
!84 = !{i64 5466}
!85 = !{i64 5471}
!86 = !{i64 5492}
!87 = !{i64 5495}
!88 = !{i64 5498}
!89 = !{i64 5502}
!90 = !{i64 5509}
!91 = !{i64 5514}
!92 = !{i64 5534}
!93 = !{i64 5543}
!94 = !{i64 5546}
!95 = !{i64 5549}
!96 = !{i64 5552}
!97 = !{i64 5589}
!98 = !{i64 5614}
!99 = !{i64 5616}
!100 = !{i64 5620}
!101 = !{i64 5623}
!102 = !{i64 5639}
!103 = !{i64 5651}
!104 = !{i64 5654}
!105 = !{i64 5664}
!106 = !{i64 5713}
!107 = !{i64 5718}
!108 = !{i64 5727}
!109 = !{i64 5736}
!110 = !{i64 5738}
!111 = !{i64 5748}
!112 = !{i64 5749}
!113 = !{i64 5765}
!114 = !{i64 5770}
!115 = !{i64 5807}
!116 = !{i64 5875}
!117 = !{i64 5881}
!118 = !{i64 5834}
!119 = !{i64 5838}
!120 = !{i64 5841}
!121 = !{i64 5862}
!122 = !{i64 5867}
!123 = !{i64 5886}
!124 = !{i64 5887}
!125 = !{i64 5899}
!126 = !{i64 5906}
!127 = !{i64 5910}
!128 = !{i64 5919}
!129 = !{i64 5944}
!130 = !{i64 5954}
!131 = !{i64 5961}
!132 = !{i64 5970}
!133 = !{i64 5974}
!134 = !{i64 5978}
!135 = !{i64 5991}
!136 = !{i64 5999}
!137 = !{i64 6001}
!138 = !{i64 6011}
!139 = !{i64 6014}
!140 = !{i64 6039}
!141 = !{i64 6049}
!142 = !{i64 6058}
!143 = !{i64 6070}
!144 = !{i64 6075}
!145 = !{i64 6081}
!146 = !{i64 6096}
