source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [7 x i8] c"invert\00"
@global_var_200e = constant [10 x i8] c"grayscale\00"
@global_var_2018 = constant [3 x i8] c"wb\00"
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

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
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

define i32 @function_1140(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1150(i64* %retval) local_unnamed_addr {
dec_label_pc_1150:
  call void @pthread_exit(i64* %retval), !insn.addr !12
  ret void, !insn.addr !12
}

define i64* @function_1160(i32 %size) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1170(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1180(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @pthread_create(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define %_IO_FILE* @function_1190(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i32 @function_11a0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_11b0(i32 %th, i64** %thread_return) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @pthread_join(i32 %th, i64** %thread_return), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5127, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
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

define i64 @invert(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = alloca i64
  %storemerge3.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem12 = alloca i64, !insn.addr !34
  %.reg2mem10 = alloca i32, !insn.addr !34
  %.reg2mem8 = alloca i32, !insn.addr !34
  %.reg2mem6 = alloca i32, !insn.addr !34
  %.reg2mem4 = alloca i32, !insn.addr !34
  %storemerge12.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem = alloca i64, !insn.addr !34
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !35
  %3 = inttoptr i64 %2 to i32*, !insn.addr !35
  %4 = load i32, i32* %3, align 4, !insn.addr !35
  %5 = icmp eq i32 %4, 0, !insn.addr !36
  br i1 %5, label %dec_label_pc_1339, label %dec_label_pc_131e.preheader.lr.ph, !insn.addr !36

dec_label_pc_131e.preheader.lr.ph:                ; preds = %dec_label_pc_12a9
  %6 = trunc i64 %1 to i32
  %7 = bitcast i64* %rdi to i32*
  %8 = add i64 %arg1, 8
  %9 = inttoptr i64 %8 to i64*
  store i32 %4, i32* %.reg2mem8
  store i32 %6, i32* %.reg2mem10
  store i64 0, i64* %.reg2mem12
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_131e.preheader

dec_label_pc_12d3:                                ; preds = %dec_label_pc_12d3.lr.ph, %dec_label_pc_12d3
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = load i64, i64* %9, align 8, !insn.addr !37
  %11 = add i64 %10, %29, !insn.addr !38
  %12 = inttoptr i64 %11 to i64*, !insn.addr !39
  %13 = load i64, i64* %12, align 8, !insn.addr !39
  %14 = add i64 %13, %.reload, !insn.addr !40
  %15 = inttoptr i64 %14 to i8*, !insn.addr !41
  %16 = load i8, i8* %15, align 1, !insn.addr !41
  %17 = sub i8 0, %16
  %18 = sub i8 %17, 1
  store i8 %18, i8* %15, align 1, !insn.addr !42
  %19 = add i32 %storemerge12.reload, 1, !insn.addr !43
  %20 = load i32, i32* %7, align 8, !insn.addr !44
  %21 = zext i32 %20 to i64, !insn.addr !44
  %22 = sext i32 %19 to i64, !insn.addr !45
  %23 = icmp slt i64 %22, %21, !insn.addr !45
  store i64 %22, i64* %.reg2mem, !insn.addr !45
  store i32 %19, i32* %storemerge12.reg2mem, !insn.addr !45
  br i1 %23, label %dec_label_pc_12d3, label %dec_label_pc_131e.dec_label_pc_1329_crit_edge, !insn.addr !45

dec_label_pc_131e.dec_label_pc_1329_crit_edge:    ; preds = %dec_label_pc_12d3
  %.pre = load i32, i32* %3, align 4
  store i32 %.pre, i32* %.reg2mem4
  store i32 %20, i32* %.reg2mem6
  br label %dec_label_pc_1329

dec_label_pc_1329:                                ; preds = %dec_label_pc_131e.preheader, %dec_label_pc_131e.dec_label_pc_1329_crit_edge
  %.reload7 = load i32, i32* %.reg2mem6
  %.reload5 = load i32, i32* %.reg2mem4, !insn.addr !35
  %24 = add i32 %storemerge3.reload, 1, !insn.addr !46
  %25 = zext i32 %.reload5 to i64, !insn.addr !35
  %26 = sext i32 %24 to i64, !insn.addr !36
  %27 = icmp slt i64 %26, %25, !insn.addr !36
  store i32 %.reload5, i32* %.reg2mem8, !insn.addr !36
  store i32 %.reload7, i32* %.reg2mem10, !insn.addr !36
  store i64 %26, i64* %.reg2mem12, !insn.addr !36
  store i32 %24, i32* %storemerge3.reg2mem, !insn.addr !36
  br i1 %27, label %dec_label_pc_131e.preheader, label %dec_label_pc_1339, !insn.addr !36

dec_label_pc_131e.preheader:                      ; preds = %dec_label_pc_131e.preheader.lr.ph, %dec_label_pc_1329
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload11 = load i32, i32* %.reg2mem10, !insn.addr !44
  %.reload9 = load i32, i32* %.reg2mem8
  %28 = icmp eq i32 %.reload11, 0, !insn.addr !45
  store i32 %.reload9, i32* %.reg2mem4, !insn.addr !45
  store i32 0, i32* %.reg2mem6, !insn.addr !45
  br i1 %28, label %dec_label_pc_1329, label %dec_label_pc_12d3.lr.ph, !insn.addr !45

dec_label_pc_12d3.lr.ph:                          ; preds = %dec_label_pc_131e.preheader
  %.reload13 = load i64, i64* %.reg2mem12
  %29 = mul i64 %.reload13, 8, !insn.addr !47
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_12d3

dec_label_pc_1339:                                ; preds = %dec_label_pc_1329, %dec_label_pc_12a9
  call void @pthread_exit(i64* null), !insn.addr !48
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !48

; uselistorder directives
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem4, { 2, 0, 1 }
  uselistorder i32* %.reg2mem6, { 2, 0, 1 }
  uselistorder label %dec_label_pc_131e.preheader, { 1, 0 }
}

define i64 @grayscale(i64 %arg1) local_unnamed_addr {
dec_label_pc_1343:
  %0 = alloca i64
  %storemerge3.reg2mem = alloca i32, !insn.addr !49
  %.reg2mem12 = alloca i64, !insn.addr !49
  %.reg2mem10 = alloca i32, !insn.addr !49
  %.reg2mem8 = alloca i32, !insn.addr !49
  %.reg2mem6 = alloca i32, !insn.addr !49
  %.reg2mem4 = alloca i32, !insn.addr !49
  %storemerge12.reg2mem = alloca i32, !insn.addr !49
  %.reg2mem = alloca i64, !insn.addr !49
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 4, !insn.addr !50
  %3 = inttoptr i64 %2 to i32*, !insn.addr !50
  %4 = load i32, i32* %3, align 4, !insn.addr !50
  %5 = icmp eq i32 %4, 0, !insn.addr !51
  br i1 %5, label %dec_label_pc_13fd, label %dec_label_pc_13de.preheader.lr.ph, !insn.addr !51

dec_label_pc_13de.preheader.lr.ph:                ; preds = %dec_label_pc_1343
  %6 = trunc i64 %1 to i32
  %7 = bitcast i64* %rdi to i32*
  %8 = add i64 %arg1, 8
  %9 = inttoptr i64 %8 to i64*
  store i32 %4, i32* %.reg2mem8
  store i32 %6, i32* %.reg2mem10
  store i64 0, i64* %.reg2mem12
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_13de.preheader

dec_label_pc_1370:                                ; preds = %dec_label_pc_1370.lr.ph, %dec_label_pc_1370
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = load i64, i64* %9, align 8, !insn.addr !52
  %11 = add i64 %10, %28, !insn.addr !53
  %12 = inttoptr i64 %11 to i64*, !insn.addr !54
  %13 = load i64, i64* %12, align 8, !insn.addr !54
  %14 = add i64 %13, %.reload, !insn.addr !55
  %15 = inttoptr i64 %14 to i8*, !insn.addr !56
  %16 = load i8, i8* %15, align 1, !insn.addr !56
  %17 = udiv i8 %16, 3, !insn.addr !57
  store i8 %17, i8* %15, align 1, !insn.addr !57
  %18 = add i32 %storemerge12.reload, 1, !insn.addr !58
  %19 = load i32, i32* %7, align 8, !insn.addr !59
  %20 = zext i32 %19 to i64, !insn.addr !59
  %21 = sext i32 %18 to i64, !insn.addr !60
  %22 = icmp slt i64 %21, %20, !insn.addr !60
  store i64 %21, i64* %.reg2mem, !insn.addr !60
  store i32 %18, i32* %storemerge12.reg2mem, !insn.addr !60
  br i1 %22, label %dec_label_pc_1370, label %dec_label_pc_13de.dec_label_pc_13e9_crit_edge, !insn.addr !60

dec_label_pc_13de.dec_label_pc_13e9_crit_edge:    ; preds = %dec_label_pc_1370
  %.pre = load i32, i32* %3, align 4
  store i32 %.pre, i32* %.reg2mem4
  store i32 %19, i32* %.reg2mem6
  br label %dec_label_pc_13e9

dec_label_pc_13e9:                                ; preds = %dec_label_pc_13de.preheader, %dec_label_pc_13de.dec_label_pc_13e9_crit_edge
  %.reload7 = load i32, i32* %.reg2mem6
  %.reload5 = load i32, i32* %.reg2mem4, !insn.addr !50
  %23 = add i32 %storemerge3.reload, 1, !insn.addr !61
  %24 = zext i32 %.reload5 to i64, !insn.addr !50
  %25 = sext i32 %23 to i64, !insn.addr !51
  %26 = icmp slt i64 %25, %24, !insn.addr !51
  store i32 %.reload5, i32* %.reg2mem8, !insn.addr !51
  store i32 %.reload7, i32* %.reg2mem10, !insn.addr !51
  store i64 %25, i64* %.reg2mem12, !insn.addr !51
  store i32 %23, i32* %storemerge3.reg2mem, !insn.addr !51
  br i1 %26, label %dec_label_pc_13de.preheader, label %dec_label_pc_13fd, !insn.addr !51

dec_label_pc_13de.preheader:                      ; preds = %dec_label_pc_13de.preheader.lr.ph, %dec_label_pc_13e9
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload11 = load i32, i32* %.reg2mem10, !insn.addr !59
  %.reload9 = load i32, i32* %.reg2mem8
  %27 = icmp eq i32 %.reload11, 0, !insn.addr !60
  store i32 %.reload9, i32* %.reg2mem4, !insn.addr !60
  store i32 0, i32* %.reg2mem6, !insn.addr !60
  br i1 %27, label %dec_label_pc_13e9, label %dec_label_pc_1370.lr.ph, !insn.addr !60

dec_label_pc_1370.lr.ph:                          ; preds = %dec_label_pc_13de.preheader
  %.reload13 = load i64, i64* %.reg2mem12
  %28 = mul i64 %.reload13, 8, !insn.addr !62
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_1370

dec_label_pc_13fd:                                ; preds = %dec_label_pc_13e9, %dec_label_pc_1343
  call void @pthread_exit(i64* null), !insn.addr !63
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !63

; uselistorder directives
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem4, { 2, 0, 1 }
  uselistorder i32* %.reg2mem6, { 2, 0, 1 }
  uselistorder void (i64*)* @pthread_exit, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13de.preheader, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1407:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %storemerge11.reg2mem = alloca i32, !insn.addr !64
  %.reg2mem22 = alloca i64, !insn.addr !64
  %indvars.iv.reg2mem = alloca i64, !insn.addr !64
  %stack_var_-128.0.reg2mem = alloca i32, !insn.addr !64
  %stack_var_-128.113.reg2mem = alloca i32, !insn.addr !64
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !64
  %storemerge915.reg2mem = alloca i32, !insn.addr !64
  %.reg2mem20 = alloca i64, !insn.addr !64
  %.reg2mem = alloca i32, !insn.addr !64
  %stack_var_-120 = alloca i64, align 8
  %1 = load i32, i32* %0
  %stack_var_-88 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !65
  %3 = call i64* @malloc(i32 16), !insn.addr !66
  %4 = ptrtoint i64* %3 to i64, !insn.addr !66
  %5 = ptrtoint i8** %argv to i64, !insn.addr !67
  %6 = add i64 %5, 8, !insn.addr !68
  %7 = inttoptr i64 %6 to i64*, !insn.addr !69
  %8 = load i64, i64* %7, align 8, !insn.addr !69
  %9 = inttoptr i64 %8 to i8*, !insn.addr !70
  %10 = call %_IO_FILE* @fopen(i8* %9, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !70
  %11 = call i32 @fread(i64* nonnull %stack_var_-88, i32 1, i32 54, %_IO_FILE* %10), !insn.addr !71
  %12 = bitcast i64* %3 to i32*, !insn.addr !72
  %13 = add i64 %4, 4, !insn.addr !73
  %14 = inttoptr i64 %13 to i32*, !insn.addr !73
  %15 = load i32, i32* %12, align 4, !insn.addr !74
  %16 = mul i32 %15, 3, !insn.addr !75
  %17 = ashr i32 %16, 31, !insn.addr !76
  %18 = udiv i32 %17, 1073741824, !insn.addr !77
  %19 = add i32 %18, %16, !insn.addr !78
  %20 = urem i32 %19, 4, !insn.addr !79
  %21 = sub nsw i32 %18, %20
  %22 = add nsw i32 %21, 4, !insn.addr !80
  %23 = srem i32 %22, 4, !insn.addr !81
  %24 = icmp eq i32 %1, 0, !insn.addr !82
  br i1 %24, label %dec_label_pc_1581, label %dec_label_pc_14ec.lr.ph, !insn.addr !82

dec_label_pc_14ec.lr.ph:                          ; preds = %dec_label_pc_1407
  %25 = add i64 %4, 8, !insn.addr !83
  %26 = inttoptr i64 %25 to i64*, !insn.addr !83
  store i32 %15, i32* %.reg2mem
  store i64 0, i64* %.reg2mem20
  store i32 0, i32* %storemerge915.reg2mem
  br label %dec_label_pc_14ec

dec_label_pc_14ec:                                ; preds = %dec_label_pc_14ec.dec_label_pc_14ec_crit_edge, %dec_label_pc_14ec.lr.ph
  %storemerge915.reload = load i32, i32* %storemerge915.reg2mem
  %.reload21 = load i64, i64* %.reg2mem20
  %.reload = load i32, i32* %.reg2mem, !insn.addr !84
  %27 = mul i32 %.reload, 3, !insn.addr !85
  %28 = load i64, i64* %26, align 8, !insn.addr !83
  %29 = mul i64 %.reload21, 8, !insn.addr !86
  %30 = add i64 %28, %29, !insn.addr !87
  %31 = call i64* @malloc(i32 %27), !insn.addr !88
  %32 = ptrtoint i64* %31 to i64, !insn.addr !88
  %33 = inttoptr i64 %30 to i64*, !insn.addr !89
  store i64 %32, i64* %33, align 8, !insn.addr !89
  %34 = load i32, i32* %12, align 4, !insn.addr !90
  %35 = mul i32 %34, 3, !insn.addr !91
  %36 = load i64, i64* %26, align 8, !insn.addr !92
  %37 = add i64 %36, %29, !insn.addr !93
  %38 = inttoptr i64 %37 to i64*, !insn.addr !94
  %39 = load i64, i64* %38, align 8, !insn.addr !94
  %40 = inttoptr i64 %39 to i64*, !insn.addr !95
  %41 = call i32 @fread(i64* %40, i32 1, i32 %35, %_IO_FILE* %10), !insn.addr !95
  %42 = call i32 @fseek(%_IO_FILE* %10, i32 %23, i32 1), !insn.addr !96
  %43 = add i32 %storemerge915.reload, 1, !insn.addr !97
  %44 = load i32, i32* %14, align 4, !insn.addr !98
  %45 = zext i32 %44 to i64, !insn.addr !98
  %46 = sext i32 %43 to i64, !insn.addr !82
  %47 = icmp slt i64 %46, %45, !insn.addr !82
  br i1 %47, label %dec_label_pc_14ec.dec_label_pc_14ec_crit_edge, label %dec_label_pc_1581, !insn.addr !82

dec_label_pc_14ec.dec_label_pc_14ec_crit_edge:    ; preds = %dec_label_pc_14ec
  %.pre = load i32, i32* %12, align 4
  store i32 %.pre, i32* %.reg2mem
  store i64 %46, i64* %.reg2mem20
  store i32 %43, i32* %storemerge915.reg2mem
  br label %dec_label_pc_14ec

dec_label_pc_1581:                                ; preds = %dec_label_pc_14ec, %dec_label_pc_1407
  %48 = call i32 @fclose(%_IO_FILE* %10), !insn.addr !99
  %argc.tr = trunc i64 %argc to i32
  %49 = mul i32 %argc.tr, 8, !insn.addr !100
  %50 = call i64* @malloc(i32 %49), !insn.addr !100
  %51 = icmp sgt i32 %argc.tr, 2, !insn.addr !101
  br i1 %51, label %dec_label_pc_15b1.preheader, label %dec_label_pc_16c9, !insn.addr !101

dec_label_pc_15b1.preheader:                      ; preds = %dec_label_pc_1581
  %52 = ptrtoint i64* %50 to i64, !insn.addr !100
  %wide.trip.count18 = and i64 %argc, 4294967295
  store i64 2, i64* %indvars.iv16.reg2mem
  store i32 0, i32* %stack_var_-128.113.reg2mem
  br label %dec_label_pc_15b1

dec_label_pc_15b1:                                ; preds = %dec_label_pc_15b1.preheader, %dec_label_pc_167b
  %stack_var_-128.113.reload = load i32, i32* %stack_var_-128.113.reg2mem
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  %53 = mul i64 %indvars.iv16.reload, 8, !insn.addr !102
  %54 = add i64 %53, %5, !insn.addr !103
  %55 = inttoptr i64 %54 to i64*, !insn.addr !104
  %56 = load i64, i64* %55, align 8, !insn.addr !104
  %57 = inttoptr i64 %56 to i8*, !insn.addr !105
  %58 = call i32 @strcmp(i8* %57, i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !105
  %59 = icmp eq i32 %58, 0, !insn.addr !106
  %60 = icmp eq i1 %59, false, !insn.addr !107
  br i1 %60, label %dec_label_pc_1617, label %dec_label_pc_15e1, !insn.addr !107

dec_label_pc_15e1:                                ; preds = %dec_label_pc_15b1
  %61 = sext i32 %stack_var_-128.113.reload to i64, !insn.addr !108
  %62 = mul i64 %61, 8, !insn.addr !109
  %63 = add i64 %62, %52, !insn.addr !110
  %64 = inttoptr i64 %63 to i32*, !insn.addr !111
  %65 = call i32 @pthread_create(i32* %64, i64* null, i64* (i64*)* inttoptr (i64 4777 to i64* (i64*)*), i64* %3), !insn.addr !111
  %66 = add i32 %stack_var_-128.113.reload, 1, !insn.addr !112
  store i32 %66, i32* %stack_var_-128.0.reg2mem, !insn.addr !113
  br label %dec_label_pc_167b, !insn.addr !113

dec_label_pc_1617:                                ; preds = %dec_label_pc_15b1
  %67 = load i64, i64* %55, align 8, !insn.addr !114
  %68 = inttoptr i64 %67 to i8*, !insn.addr !115
  %69 = call i32 @strcmp(i8* %68, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !115
  %70 = icmp eq i32 %69, 0, !insn.addr !116
  %71 = icmp eq i1 %70, false, !insn.addr !117
  store i32 %stack_var_-128.113.reload, i32* %stack_var_-128.0.reg2mem, !insn.addr !117
  br i1 %71, label %dec_label_pc_167b, label %dec_label_pc_1647, !insn.addr !117

dec_label_pc_1647:                                ; preds = %dec_label_pc_1617
  %72 = sext i32 %stack_var_-128.113.reload to i64, !insn.addr !118
  %73 = mul i64 %72, 8, !insn.addr !119
  %74 = add i64 %73, %52, !insn.addr !120
  %75 = inttoptr i64 %74 to i32*, !insn.addr !121
  %76 = call i32 @pthread_create(i32* %75, i64* null, i64* (i64*)* inttoptr (i64 4931 to i64* (i64*)*), i64* %3), !insn.addr !121
  %77 = add i32 %stack_var_-128.113.reload, 1, !insn.addr !122
  store i32 %77, i32* %stack_var_-128.0.reg2mem, !insn.addr !122
  br label %dec_label_pc_167b, !insn.addr !122

dec_label_pc_167b:                                ; preds = %dec_label_pc_1647, %dec_label_pc_1617, %dec_label_pc_15e1
  %stack_var_-128.0.reload = load i32, i32* %stack_var_-128.0.reg2mem
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %exitcond19 = icmp eq i64 %indvars.iv.next17, %wide.trip.count18
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !101
  store i32 %stack_var_-128.0.reload, i32* %stack_var_-128.113.reg2mem, !insn.addr !101
  br i1 %exitcond19, label %dec_label_pc_16c1.preheader, label %dec_label_pc_15b1, !insn.addr !101

dec_label_pc_16c1.preheader:                      ; preds = %dec_label_pc_167b
  %78 = icmp sgt i32 %stack_var_-128.0.reload, 0, !insn.addr !123
  br i1 %78, label %dec_label_pc_1697.lr.ph, label %dec_label_pc_16c9, !insn.addr !123

dec_label_pc_1697.lr.ph:                          ; preds = %dec_label_pc_16c1.preheader
  %79 = bitcast i64* %stack_var_-120 to i64**, !insn.addr !124
  %wide.trip.count = zext i32 %stack_var_-128.0.reload to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1697

dec_label_pc_1697:                                ; preds = %dec_label_pc_1697, %dec_label_pc_1697.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %80 = mul i64 %indvars.iv.reload, 8, !insn.addr !125
  %81 = add i64 %80, %52, !insn.addr !126
  %82 = inttoptr i64 %81 to i64*, !insn.addr !127
  %83 = load i64, i64* %82, align 8, !insn.addr !127
  %84 = trunc i64 %83 to i32, !insn.addr !124
  %85 = call i32 @pthread_join(i32 %84, i64** nonnull %79), !insn.addr !124
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !123
  br i1 %exitcond, label %dec_label_pc_16c9, label %dec_label_pc_1697, !insn.addr !123

dec_label_pc_16c9:                                ; preds = %dec_label_pc_1697, %dec_label_pc_1581, %dec_label_pc_16c1.preheader
  %86 = add i64 %5, 16, !insn.addr !128
  %87 = inttoptr i64 %86 to i64*, !insn.addr !129
  %88 = load i64, i64* %87, align 8, !insn.addr !129
  %89 = inttoptr i64 %88 to i8*, !insn.addr !130
  %90 = call %_IO_FILE* @fopen(i8* %89, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !130
  %91 = call i32 @fwrite(i64* nonnull %stack_var_-88, i32 1, i32 54, %_IO_FILE* %90), !insn.addr !131
  %92 = load i32, i32* %14, align 4, !insn.addr !132
  %93 = icmp eq i32 %92, 0, !insn.addr !133
  br i1 %93, label %dec_label_pc_179d, label %dec_label_pc_1713.lr.ph, !insn.addr !133

dec_label_pc_1713.lr.ph:                          ; preds = %dec_label_pc_16c9
  %94 = add i64 %4, 8, !insn.addr !134
  %95 = inttoptr i64 %94 to i64*, !insn.addr !134
  store i64 0, i64* %.reg2mem22
  store i32 0, i32* %storemerge11.reg2mem
  br label %dec_label_pc_1713

dec_label_pc_1713:                                ; preds = %dec_label_pc_1713.lr.ph, %dec_label_pc_1713
  %storemerge11.reload = load i32, i32* %storemerge11.reg2mem
  %.reload23 = load i64, i64* %.reg2mem22
  %96 = load i32, i32* %12, align 4, !insn.addr !135
  %97 = mul i32 %96, 3, !insn.addr !136
  %98 = load i64, i64* %95, align 8, !insn.addr !134
  %99 = mul i64 %.reload23, 8, !insn.addr !137
  %100 = add i64 %98, %99, !insn.addr !138
  %101 = inttoptr i64 %100 to i64*, !insn.addr !139
  %102 = load i64, i64* %101, align 8, !insn.addr !139
  %103 = inttoptr i64 %102 to i64*, !insn.addr !140
  %104 = call i32 @fwrite(i64* %103, i32 1, i32 %97, %_IO_FILE* %90), !insn.addr !140
  %105 = call i32 @fwrite(i64* null, i32 1, i32 %23, %_IO_FILE* %90), !insn.addr !141
  %106 = load i64, i64* %95, align 8, !insn.addr !142
  %107 = add i64 %106, %99, !insn.addr !143
  %108 = inttoptr i64 %107 to i64*, !insn.addr !144
  %109 = load i64, i64* %108, align 8, !insn.addr !144
  %110 = inttoptr i64 %109 to i64*, !insn.addr !145
  call void @free(i64* %110), !insn.addr !145
  %111 = add i32 %storemerge11.reload, 1, !insn.addr !146
  %112 = load i32, i32* %14, align 4, !insn.addr !132
  %113 = zext i32 %112 to i64, !insn.addr !132
  %114 = sext i32 %111 to i64, !insn.addr !133
  %115 = icmp slt i64 %114, %113, !insn.addr !133
  store i64 %114, i64* %.reg2mem22, !insn.addr !133
  store i32 %111, i32* %storemerge11.reg2mem, !insn.addr !133
  br i1 %115, label %dec_label_pc_1713, label %dec_label_pc_179d, !insn.addr !133

dec_label_pc_179d:                                ; preds = %dec_label_pc_1713, %dec_label_pc_16c9
  %116 = call i32 @fclose(%_IO_FILE* %90), !insn.addr !147
  call void @free(i64* %3), !insn.addr !148
  call void @free(i64* %50), !insn.addr !149
  %117 = call i64 @__readfsqword(i64 40), !insn.addr !150
  %118 = icmp eq i64 %2, %117, !insn.addr !150
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !151
  br i1 %118, label %dec_label_pc_17da, label %dec_label_pc_17d5, !insn.addr !151

dec_label_pc_17d5:                                ; preds = %dec_label_pc_179d
  call void @__stack_chk_fail(), !insn.addr !152
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !152
  br label %dec_label_pc_17da, !insn.addr !152

dec_label_pc_17da:                                ; preds = %dec_label_pc_17d5, %dec_label_pc_179d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !153

; uselistorder directives
  uselistorder i64 %99, { 1, 0 }
  uselistorder %_IO_FILE* %90, { 0, 2, 1, 3 }
  uselistorder i32 %stack_var_-128.113.reload, { 3, 4, 0, 1, 2 }
  uselistorder i32 %argc.tr, { 1, 0 }
  uselistorder i64 %29, { 1, 0 }
  uselistorder i32 %23, { 1, 0 }
  uselistorder i32* %14, { 1, 0, 2 }
  uselistorder i32* %12, { 1, 0, 2, 3 }
  uselistorder %_IO_FILE* %10, { 0, 2, 1, 3 }
  uselistorder i64 %5, { 1, 0, 2 }
  uselistorder i64* %3, { 2, 0, 1, 3, 4 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem20, { 1, 0, 2 }
  uselistorder i32* %storemerge915.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv16.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-128.113.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-128.0.reg2mem, { 0, 2, 3, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem22, { 1, 0, 2 }
  uselistorder i32* %storemerge11.reg2mem, { 1, 0, 2 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 3, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 2, 1, 0, 3 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i32 (i32*, i64*, i64* (i64*)*, i64*)* @pthread_create, { 1, 0, 2 }
  uselistorder i64* null, { 2, 0, 1, 3, 4 }
  uselistorder i32 0, { 0, 9, 10, 16, 17, 1, 2, 11, 5, 4, 12, 3, 13, 8, 7, 14, 6, 15 }
  uselistorder i32 4, { 1, 2, 0 }
  uselistorder i32 3, { 2, 0, 1, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 0, { 0, 1, 14, 15, 2, 10, 11, 12, 13, 3, 16, 17, 5, 4, 7, 6, 19, 9, 8, 20, 18 }
  uselistorder i64 8, { 0, 8, 1, 2, 3, 4, 5, 9, 10, 6, 11, 7, 12 }
  uselistorder i64* (i32)* @malloc, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_1713, { 1, 0 }
  uselistorder label %dec_label_pc_16c9, { 0, 2, 1 }
  uselistorder label %dec_label_pc_15b1, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_17e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !154

; uselistorder directives
  uselistorder i32 1, { 3, 43, 34, 35, 36, 44, 45, 46, 32, 33, 37, 41, 40, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 48, 47, 39, 22, 21, 20, 19, 18, 17, 16, 15, 2, 50, 49, 38, 30, 29, 28, 27, 26, 25, 24, 23, 1, 0, 42, 31 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare void @pthread_exit(i64*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare i32 @pthread_create(i32*, i64*, i64* (i64*)*, i64*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @pthread_join(i32, i64**) local_unnamed_addr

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
!34 = !{i64 4777}
!35 = !{i64 4913}
!36 = !{i64 4919}
!37 = !{i64 4823}
!38 = !{i64 4837}
!39 = !{i64 4840}
!40 = !{i64 4848}
!41 = !{i64 4851}
!42 = !{i64 4888}
!43 = !{i64 4890}
!44 = !{i64 4898}
!45 = !{i64 4903}
!46 = !{i64 4905}
!47 = !{i64 4833}
!48 = !{i64 4926}
!49 = !{i64 4931}
!50 = !{i64 5105}
!51 = !{i64 5111}
!52 = !{i64 4980}
!53 = !{i64 4994}
!54 = !{i64 4997}
!55 = !{i64 5005}
!56 = !{i64 5008}
!57 = !{i64 5080}
!58 = !{i64 5082}
!59 = !{i64 5090}
!60 = !{i64 5095}
!61 = !{i64 5097}
!62 = !{i64 4990}
!63 = !{i64 5122}
!64 = !{i64 5127}
!65 = !{i64 5156}
!66 = !{i64 5183}
!67 = !{i64 5192}
!68 = !{i64 5199}
!69 = !{i64 5203}
!70 = !{i64 5219}
!71 = !{i64 5252}
!72 = !{i64 5271}
!73 = !{i64 5287}
!74 = !{i64 5294}
!75 = !{i64 5300}
!76 = !{i64 5304}
!77 = !{i64 5307}
!78 = !{i64 5310}
!79 = !{i64 5312}
!80 = !{i64 5324}
!81 = !{i64 5339}
!82 = !{i64 5499}
!83 = !{i64 5374}
!84 = !{i64 5360}
!85 = !{i64 5366}
!86 = !{i64 5384}
!87 = !{i64 5388}
!88 = !{i64 5395}
!89 = !{i64 5400}
!90 = !{i64 5407}
!91 = !{i64 5413}
!92 = !{i64 5422}
!93 = !{i64 5436}
!94 = !{i64 5439}
!95 = !{i64 5454}
!96 = !{i64 5480}
!97 = !{i64 5485}
!98 = !{i64 5493}
!99 = !{i64 5512}
!100 = !{i64 5532}
!101 = !{i64 5768}
!102 = !{i64 5558}
!103 = !{i64 5573}
!104 = !{i64 5576}
!105 = !{i64 5592}
!106 = !{i64 5597}
!107 = !{i64 5599}
!108 = !{i64 5604}
!109 = !{i64 5606}
!110 = !{i64 5618}
!111 = !{i64 5644}
!112 = !{i64 5649}
!113 = !{i64 5653}
!114 = !{i64 5678}
!115 = !{i64 5694}
!116 = !{i64 5699}
!117 = !{i64 5701}
!118 = !{i64 5706}
!119 = !{i64 5708}
!120 = !{i64 5720}
!121 = !{i64 5746}
!122 = !{i64 5751}
!123 = !{i64 5831}
!124 = !{i64 5816}
!125 = !{i64 5788}
!126 = !{i64 5800}
!127 = !{i64 5803}
!128 = !{i64 5840}
!129 = !{i64 5844}
!130 = !{i64 5860}
!131 = !{i64 5893}
!132 = !{i64 6033}
!133 = !{i64 6039}
!134 = !{i64 5926}
!135 = !{i64 5911}
!136 = !{i64 5917}
!137 = !{i64 5936}
!138 = !{i64 5940}
!139 = !{i64 5943}
!140 = !{i64 5958}
!141 = !{i64 5988}
!142 = !{i64 5997}
!143 = !{i64 6011}
!144 = !{i64 6014}
!145 = !{i64 6020}
!146 = !{i64 6025}
!147 = !{i64 6052}
!148 = !{i64 6064}
!149 = !{i64 6076}
!150 = !{i64 6090}
!151 = !{i64 6099}
!152 = !{i64 6101}
!153 = !{i64 6111}
!154 = !{i64 6124}
