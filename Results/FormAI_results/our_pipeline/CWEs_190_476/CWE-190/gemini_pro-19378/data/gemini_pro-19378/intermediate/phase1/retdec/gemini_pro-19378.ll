source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_200a = constant [6 x i8] c"fopen\00"
@global_var_2010 = constant [36 x i8] c"Too many lines in boot config file\0A\00"
@global_var_2036 = constant [18 x i8] c"/tmp/boot.cmdline\00"
@global_var_2048 = constant [4 x i8] c"%s\0A\00"
@global_var_204c = constant [14 x i8] c"/proc/cmdline\00"
@global_var_205a = constant [9 x i8] c"readlink\00"
@global_var_2063 = constant [7 x i8] c"malloc\00"
@global_var_206a = constant [28 x i8] c"Boot command line too long\0A\00"
@global_var_2086 = constant [30 x i8] c"Usage: %s <boot config file>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_3ff = global i1 false
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@3 = internal constant [2 x i8] c"w\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c"r\00"
@global_var_2034 = constant [2 x i8] c"w\00"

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

define i32 @function_1100(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !6
  ret i32 %0, !insn.addr !6
}

define void @function_1110(i64* %d) local_unnamed_addr {
dec_label_pc_1110:
  call void @__cxa_finalize(i64* %d), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_1120(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define void @function_1130(i64* %base, i32 %nmemb, i32 %size, i32 (i64*, i64*)* %compar) local_unnamed_addr {
dec_label_pc_1130:
  call void @qsort(i64* %base, i32 %nmemb, i32 %size, i32 (i64*, i64*)* %compar), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1140(i8* %path, i8* %buf, i32 %len) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @readlink(i8* %path, i8* %buf, i32 %len), !insn.addr !10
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

define i32 @function_1170(i8* %s, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fputs(i8* %s, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1180(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1190(i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i64* @function_11a0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @memmove(i64* %dest, i64* %src, i32 %n), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define %_IO_FILE* @function_11b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define void @function_11c0(i8* %s) local_unnamed_addr {
dec_label_pc_11c0:
  call void @perror(i8* %s), !insn.addr !18
  ret void, !insn.addr !18
}

define i32 @function_11d0(i8** %lineptr, i32* %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @getline(i8** %lineptr, i32* %n, %_IO_FILE* %stream), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i32 @function_11e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11f0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !21
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !21
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !21
  %3 = call i32 @__libc_start_main(i64 6237, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
  %4 = call i64 @__asm_hlt(), !insn.addr !22
  unreachable, !insn.addr !22
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 16400, !insn.addr !23
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1250:
  ret i64 0, !insn.addr !24
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1290:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !25
  %3 = icmp eq i8 %2, 0, !insn.addr !25
  %4 = icmp eq i1 %3, false, !insn.addr !26
  br i1 %4, label %dec_label_pc_12c8, label %dec_label_pc_129d, !insn.addr !26

dec_label_pc_129d:                                ; preds = %dec_label_pc_1290
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !27
  %6 = icmp eq i64 %5, 0, !insn.addr !27
  br i1 %6, label %dec_label_pc_12b7, label %dec_label_pc_12ab, !insn.addr !28

dec_label_pc_12ab:                                ; preds = %dec_label_pc_129d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !29
  %8 = inttoptr i64 %7 to i64*, !insn.addr !30
  call void @__cxa_finalize(i64* %8), !insn.addr !30
  br label %dec_label_pc_12b7, !insn.addr !30

dec_label_pc_12b7:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_129d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !31
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12c8:                                ; preds = %dec_label_pc_1290
  ret i64 %1, !insn.addr !34

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12d0:
  %0 = call i64 @register_tm_clones(), !insn.addr !35
  ret i64 %0, !insn.addr !35
}

define i64 @readline(i64 %arg1) local_unnamed_addr {
dec_label_pc_12d9:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %storemerge.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-32 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  store i64 0, i64* %stack_var_-40, align 8, !insn.addr !38
  store i64 0, i64* %stack_var_-32, align 8, !insn.addr !39
  %1 = bitcast i64* %stack_var_-40 to i8**, !insn.addr !40
  %2 = bitcast i64* %stack_var_-32 to i32*, !insn.addr !40
  %3 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !40
  %4 = call i32 @getline(i8** nonnull %1, i32* nonnull %2, %_IO_FILE* %3), !insn.addr !40
  %5 = icmp eq i32 %4, -1, !insn.addr !41
  %6 = icmp eq i1 %5, false, !insn.addr !42
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !42
  br i1 %6, label %dec_label_pc_1331, label %dec_label_pc_135d, !insn.addr !42

dec_label_pc_1331:                                ; preds = %dec_label_pc_12d9
  %7 = sext i32 %4 to i64, !insn.addr !40
  %8 = load i64, i64* %stack_var_-40, align 8, !insn.addr !43
  %9 = add nsw i64 %7, -1, !insn.addr !44
  %10 = add i64 %9, %8, !insn.addr !45
  %11 = inttoptr i64 %10 to i8*, !insn.addr !46
  %12 = load i8, i8* %11, align 1, !insn.addr !46
  %13 = icmp eq i8 %12, 10, !insn.addr !47
  %14 = icmp eq i1 %13, false, !insn.addr !48
  store i64 %8, i64* %storemerge.reg2mem, !insn.addr !48
  br i1 %14, label %dec_label_pc_135d, label %dec_label_pc_1347, !insn.addr !48

dec_label_pc_1347:                                ; preds = %dec_label_pc_1331
  store i8 0, i8* %11, align 1, !insn.addr !49
  %.pre = load i64, i64* %stack_var_-40, align 8
  store i64 %.pre, i64* %storemerge.reg2mem, !insn.addr !49
  br label %dec_label_pc_135d, !insn.addr !49

dec_label_pc_135d:                                ; preds = %dec_label_pc_1331, %dec_label_pc_1347, %dec_label_pc_12d9
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %16 = icmp eq i64 %0, %15, !insn.addr !50
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %16, label %dec_label_pc_1371, label %dec_label_pc_136c, !insn.addr !51

dec_label_pc_136c:                                ; preds = %dec_label_pc_135d
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1371, !insn.addr !52

dec_label_pc_1371:                                ; preds = %dec_label_pc_136c, %dec_label_pc_135d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i32 %4, { 1, 0 }
  uselistorder i64* %stack_var_-40, { 0, 2, 1, 3 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_135d, { 1, 0, 2 }
}

define i64 @parse_boot_config(i64 %arg1) local_unnamed_addr {
dec_label_pc_1373:
  %rax.1.reg2mem = alloca i64, !insn.addr !54
  %rax.0.reg2mem = alloca i64, !insn.addr !54
  %indvars.iv.reg2mem = alloca i64, !insn.addr !54
  %stack_var_-8240.0.ph.lcssa.reg2mem = alloca i32, !insn.addr !54
  %stack_var_-8240.0.ph7.reg2mem = alloca i32, !insn.addr !54
  %.reg2mem22 = alloca i64, !insn.addr !54
  %.reg2mem = alloca i64, !insn.addr !54
  %stack_var_-8216 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !56
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !56
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !57
  %4 = icmp eq i1 %3, false, !insn.addr !58
  br i1 %4, label %dec_label_pc_1474.preheader, label %dec_label_pc_13e5, !insn.addr !58

dec_label_pc_1474.preheader:                      ; preds = %dec_label_pc_1373
  %5 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !59
  %6 = ptrtoint %_IO_FILE* %2 to i64, !insn.addr !60
  %7 = call i64 @readline(i64 %6), !insn.addr !61
  %8 = icmp eq i64 %7, 0, !insn.addr !62
  %9 = icmp eq i1 %8, false, !insn.addr !63
  store i32 0, i32* %stack_var_-8240.0.ph.lcssa.reg2mem, !insn.addr !63
  br i1 %9, label %dec_label_pc_13fe.lr.ph.lr.ph, label %dec_label_pc_1498, !insn.addr !63

dec_label_pc_13fe.lr.ph.lr.ph:                    ; preds = %dec_label_pc_1474.preheader
  %10 = add i64 %5, -8208
  store i64 %7, i64* %.reg2mem22
  store i32 0, i32* %stack_var_-8240.0.ph7.reg2mem
  br label %dec_label_pc_13fe.lr.ph

dec_label_pc_13e5:                                ; preds = %dec_label_pc_1373
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !64
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_1571, !insn.addr !65

dec_label_pc_13fe:                                ; preds = %dec_label_pc_13fe.lr.ph, %dec_label_pc_1473
  %.reload = load i64, i64* %.reg2mem
  %11 = inttoptr i64 %.reload to i8*, !insn.addr !66
  %12 = load i8, i8* %11, align 1, !insn.addr !67
  switch i8 %12, label %dec_label_pc_141a [
    i8 35, label %dec_label_pc_1473
    i8 0, label %dec_label_pc_1473
  ]

dec_label_pc_141a:                                ; preds = %dec_label_pc_13fe
  %13 = icmp sgt i32 %stack_var_-8240.0.ph7.reload, ptrtoint (i1* @global_var_3ff to i32), !insn.addr !68
  br i1 %13, label %dec_label_pc_1426, label %dec_label_pc_1453, !insn.addr !68

dec_label_pc_1426:                                ; preds = %dec_label_pc_141a
  %14 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !69
  %15 = call i32 @fwrite(i64* bitcast ([36 x i8]* @global_var_2010 to i64*), i32 1, i32 35, %_IO_FILE* %14), !insn.addr !70
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !71
  br label %dec_label_pc_1571, !insn.addr !71

dec_label_pc_1453:                                ; preds = %dec_label_pc_141a
  %16 = sext i32 %stack_var_-8240.0.ph7.reload to i64, !insn.addr !72
  %17 = mul i64 %16, 8, !insn.addr !73
  %18 = add i64 %10, %17, !insn.addr !73
  %19 = inttoptr i64 %18 to i64*, !insn.addr !73
  store i64 %.reload, i64* %19, align 8, !insn.addr !73
  %20 = add i32 %stack_var_-8240.0.ph7.reload, 1, !insn.addr !74
  %21 = call i64 @readline(i64 %6), !insn.addr !61
  %22 = icmp eq i64 %21, 0, !insn.addr !62
  %23 = icmp eq i1 %22, false, !insn.addr !63
  store i64 %21, i64* %.reg2mem22, !insn.addr !63
  store i32 %20, i32* %stack_var_-8240.0.ph7.reg2mem, !insn.addr !63
  store i32 %20, i32* %stack_var_-8240.0.ph.lcssa.reg2mem, !insn.addr !63
  br i1 %23, label %dec_label_pc_13fe.lr.ph, label %dec_label_pc_1498, !insn.addr !63

dec_label_pc_13fe.lr.ph:                          ; preds = %dec_label_pc_13fe.lr.ph.lr.ph, %dec_label_pc_1453
  %stack_var_-8240.0.ph7.reload = load i32, i32* %stack_var_-8240.0.ph7.reg2mem
  %.reload23 = load i64, i64* %.reg2mem22
  store i64 %.reload23, i64* %.reg2mem
  br label %dec_label_pc_13fe

dec_label_pc_1473:                                ; preds = %dec_label_pc_13fe, %dec_label_pc_13fe
  %24 = call i64 @readline(i64 %6), !insn.addr !61
  %25 = icmp eq i64 %24, 0, !insn.addr !62
  %26 = icmp eq i1 %25, false, !insn.addr !63
  store i64 %24, i64* %.reg2mem, !insn.addr !63
  store i32 %stack_var_-8240.0.ph7.reload, i32* %stack_var_-8240.0.ph.lcssa.reg2mem, !insn.addr !63
  br i1 %26, label %dec_label_pc_13fe, label %dec_label_pc_1498, !insn.addr !63

dec_label_pc_1498:                                ; preds = %dec_label_pc_1453, %dec_label_pc_1473, %dec_label_pc_1474.preheader
  %stack_var_-8240.0.ph.lcssa.reload = load i32, i32* %stack_var_-8240.0.ph.lcssa.reg2mem
  %27 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !75
  %28 = load i64, i64* inttoptr (i64 16352 to i64*), align 32, !insn.addr !76
  %29 = inttoptr i64 %28 to i32 (i64*, i64*)*, !insn.addr !77
  call void @qsort(i64* nonnull %stack_var_-8216, i32 %stack_var_-8240.0.ph.lcssa.reload, i32 8, i32 (i64*, i64*)* %29), !insn.addr !77
  %30 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2036, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2034, i64 0, i64 0)), !insn.addr !78
  %31 = icmp eq %_IO_FILE* %30, null, !insn.addr !79
  %32 = icmp eq i1 %31, false, !insn.addr !80
  br i1 %32, label %dec_label_pc_154f.preheader, label %dec_label_pc_14f8, !insn.addr !80

dec_label_pc_154f.preheader:                      ; preds = %dec_label_pc_1498
  %33 = icmp sgt i32 %stack_var_-8240.0.ph.lcssa.reload, 0, !insn.addr !81
  br i1 %33, label %dec_label_pc_151a.lr.ph, label %dec_label_pc_155d, !insn.addr !81

dec_label_pc_151a.lr.ph:                          ; preds = %dec_label_pc_154f.preheader
  %34 = add i64 %5, -8208, !insn.addr !82
  %wide.trip.count = zext i32 %stack_var_-8240.0.ph.lcssa.reload to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_151a

dec_label_pc_14f8:                                ; preds = %dec_label_pc_1498
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !83
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_1571, !insn.addr !84

dec_label_pc_151a:                                ; preds = %dec_label_pc_151a, %dec_label_pc_151a.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %35 = mul i64 %indvars.iv.reload, 8, !insn.addr !82
  %36 = add i64 %34, %35, !insn.addr !82
  %37 = inttoptr i64 %36 to i64*, !insn.addr !82
  %38 = load i64, i64* %37, align 8, !insn.addr !82
  %39 = inttoptr i64 %38 to i8*, !insn.addr !85
  %40 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %30, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2048, i64 0, i64 0), i8* %39), !insn.addr !85
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !81
  br i1 %exitcond, label %dec_label_pc_155d, label %dec_label_pc_151a, !insn.addr !81

dec_label_pc_155d:                                ; preds = %dec_label_pc_151a, %dec_label_pc_154f.preheader
  %41 = call i32 @fclose(%_IO_FILE* %30), !insn.addr !86
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !87
  br label %dec_label_pc_1571, !insn.addr !87

dec_label_pc_1571:                                ; preds = %dec_label_pc_155d, %dec_label_pc_1426, %dec_label_pc_14f8, %dec_label_pc_13e5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %42 = call i64 @__readfsqword(i64 40), !insn.addr !88
  %43 = icmp eq i64 %0, %42, !insn.addr !88
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !89
  br i1 %43, label %dec_label_pc_1585, label %dec_label_pc_1580, !insn.addr !89

dec_label_pc_1580:                                ; preds = %dec_label_pc_1571
  call void @__stack_chk_fail(), !insn.addr !90
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !90
  br label %dec_label_pc_1585, !insn.addr !90

dec_label_pc_1585:                                ; preds = %dec_label_pc_1580, %dec_label_pc_1571
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !91

; uselistorder directives
  uselistorder i32 %stack_var_-8240.0.ph.lcssa.reload, { 2, 1, 0 }
  uselistorder i32 %stack_var_-8240.0.ph7.reload, { 0, 2, 1, 3 }
  uselistorder i64 %.reload, { 1, 0 }
  uselistorder i64 %6, { 2, 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 2, 0 }
  uselistorder i32* %stack_var_-8240.0.ph.lcssa.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 4, 1 }
  uselistorder i8 0, { 0, 2, 3, 1 }
  uselistorder i64 (i64)* @readline, { 2, 1, 0 }
  uselistorder label %dec_label_pc_1571, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1498, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13fe.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_13fe, { 1, 0 }
}

define i64 @optimize_boot_cmdline() local_unnamed_addr {
dec_label_pc_1587:
  %rax.1.reg2mem = alloca i64, !insn.addr !92
  %rax.0.reg2mem = alloca i64, !insn.addr !92
  %.lcssa.reg2mem = alloca i32, !insn.addr !92
  %storemerge9.reg2mem = alloca i32, !insn.addr !92
  %.reg2mem25 = alloca i64, !insn.addr !92
  %.reg2mem23 = alloca i32, !insn.addr !92
  %.reg2mem21 = alloca i32, !insn.addr !92
  %.pre-phi.reg2mem = alloca i64, !insn.addr !92
  %stack_var_-44.0.reg2mem = alloca i32, !insn.addr !92
  %.reg2mem19 = alloca i32, !insn.addr !92
  %storemerge5.in7.reg2mem = alloca i32, !insn.addr !92
  %storemerge58.reg2mem = alloca i32, !insn.addr !92
  %.reg2mem = alloca i64, !insn.addr !92
  %stack_var_-52 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !93
  %1 = ptrtoint i32* %stack_var_-52 to i64, !insn.addr !94
  %2 = trunc i64 %1 to i32, !insn.addr !95
  %3 = call i32 @readlink(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_204c, i64 0, i64 0), i8* null, i32 %2), !insn.addr !95
  %4 = icmp eq i32 %3, 0, !insn.addr !96
  %5 = icmp eq i1 %4, false, !insn.addr !97
  br i1 %5, label %dec_label_pc_15e1, label %dec_label_pc_15c8, !insn.addr !97

dec_label_pc_15c8:                                ; preds = %dec_label_pc_1587
  call void @perror(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_205a, i64 0, i64 0)), !insn.addr !98
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1745, !insn.addr !99

dec_label_pc_15e1:                                ; preds = %dec_label_pc_1587
  %6 = load i32, i32* %stack_var_-52, align 4, !insn.addr !100
  %7 = add i32 %6, 1, !insn.addr !101
  %8 = call i64* @malloc(i32 %7), !insn.addr !102
  %9 = icmp eq i64* %8, null, !insn.addr !103
  %10 = icmp eq i1 %9, false, !insn.addr !104
  br i1 %10, label %dec_label_pc_1615, label %dec_label_pc_15fc, !insn.addr !104

dec_label_pc_15fc:                                ; preds = %dec_label_pc_15e1
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2063, i64 0, i64 0)), !insn.addr !105
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !106
  br label %dec_label_pc_1745, !insn.addr !106

dec_label_pc_1615:                                ; preds = %dec_label_pc_15e1
  %11 = sext i32 %3 to i64, !insn.addr !95
  %12 = inttoptr i64 %11 to i8*, !insn.addr !107
  %13 = bitcast i64* %8 to i8*
  %14 = call i8* @strcpy(i8* %13, i8* %12), !insn.addr !108
  %15 = load i32, i32* %stack_var_-52, align 4, !insn.addr !109
  %16 = icmp eq i32 %15, 0, !insn.addr !110
  store i32 %15, i32* %.reg2mem23, !insn.addr !110
  store i64 0, i64* %.reg2mem25, !insn.addr !110
  store i32 0, i32* %storemerge9.reg2mem, !insn.addr !110
  store i32 0, i32* %.lcssa.reg2mem, !insn.addr !110
  br i1 %16, label %dec_label_pc_16c6, label %dec_label_pc_16ae.preheader, !insn.addr !110

dec_label_pc_163f:                                ; preds = %dec_label_pc_163f.lr.ph, %dec_label_pc_16aa
  %storemerge58.reload = load i32, i32* %storemerge58.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %17 = add nsw i64 %.reload, %11
  %18 = inttoptr i64 %17 to i8*, !insn.addr !111
  %19 = call i32 @strcmp(i8* %37, i8* %18), !insn.addr !111
  %20 = icmp eq i32 %19, 0, !insn.addr !112
  %21 = icmp eq i1 %20, false, !insn.addr !113
  %.pre = load i32, i32* %stack_var_-52, align 4
  store i32 %.pre, i32* %.reg2mem19, !insn.addr !113
  store i32 %storemerge58.reload, i32* %stack_var_-44.0.reg2mem, !insn.addr !113
  br i1 %21, label %dec_label_pc_16aa, label %dec_label_pc_1668, !insn.addr !113

dec_label_pc_1668:                                ; preds = %dec_label_pc_163f
  %storemerge5.in7.reload = load i32, i32* %storemerge5.in7.reg2mem
  %22 = sub i32 -2, %storemerge5.in7.reload
  %23 = add i32 %22, %.pre, !insn.addr !114
  %24 = add nsw i64 %17, 1, !insn.addr !115
  %25 = inttoptr i64 %24 to i64*, !insn.addr !116
  %26 = call i64* @memmove(i64* %38, i64* %25, i32 %23), !insn.addr !116
  %27 = load i32, i32* %stack_var_-52, align 4, !insn.addr !117
  %28 = add i32 %27, -1, !insn.addr !118
  store i32 %28, i32* %stack_var_-52, align 4, !insn.addr !119
  store i32 %28, i32* %.reg2mem19, !insn.addr !120
  store i32 %storemerge5.in7.reload, i32* %stack_var_-44.0.reg2mem, !insn.addr !120
  br label %dec_label_pc_16aa, !insn.addr !120

dec_label_pc_16aa:                                ; preds = %dec_label_pc_163f, %dec_label_pc_1668
  %stack_var_-44.0.reload = load i32, i32* %stack_var_-44.0.reg2mem
  %.reload20 = load i32, i32* %.reg2mem19, !insn.addr !121
  %storemerge5 = add i32 %stack_var_-44.0.reload, 1
  %29 = zext i32 %.reload20 to i64
  %30 = sext i32 %storemerge5 to i64, !insn.addr !122
  %31 = icmp slt i64 %30, %29, !insn.addr !122
  store i64 %30, i64* %.reg2mem, !insn.addr !122
  store i32 %storemerge5, i32* %storemerge58.reg2mem, !insn.addr !122
  store i32 %stack_var_-44.0.reload, i32* %storemerge5.in7.reg2mem, !insn.addr !122
  store i64 %29, i64* %.pre-phi.reg2mem, !insn.addr !122
  store i32 %.reload20, i32* %.reg2mem21, !insn.addr !122
  br i1 %31, label %dec_label_pc_163f, label %dec_label_pc_16b6, !insn.addr !122

dec_label_pc_16b6:                                ; preds = %dec_label_pc_16aa, %dec_label_pc_16ae.preheader
  %.reload22 = load i32, i32* %.reg2mem21, !insn.addr !109
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %32 = icmp sgt i64 %.pre-phi.reload, %34, !insn.addr !110
  store i32 %.reload22, i32* %.reg2mem23, !insn.addr !110
  store i64 %34, i64* %.reg2mem25, !insn.addr !110
  store i32 %storemerge56, i32* %storemerge9.reg2mem, !insn.addr !110
  store i32 %.reload22, i32* %.lcssa.reg2mem, !insn.addr !110
  br i1 %32, label %dec_label_pc_16ae.preheader, label %dec_label_pc_16c6, !insn.addr !110

dec_label_pc_16ae.preheader:                      ; preds = %dec_label_pc_1615, %dec_label_pc_16b6
  %storemerge9.reload = load i32, i32* %storemerge9.reg2mem
  %.reload24 = load i32, i32* %.reg2mem23
  %storemerge56 = add i32 %storemerge9.reload, 1
  %33 = zext i32 %.reload24 to i64, !insn.addr !121
  %34 = sext i32 %storemerge56 to i64
  %35 = icmp slt i64 %34, %33, !insn.addr !122
  store i64 %33, i64* %.pre-phi.reg2mem, !insn.addr !122
  store i32 %.reload24, i32* %.reg2mem21, !insn.addr !122
  br i1 %35, label %dec_label_pc_163f.lr.ph, label %dec_label_pc_16b6, !insn.addr !122

dec_label_pc_163f.lr.ph:                          ; preds = %dec_label_pc_16ae.preheader
  %.reload26 = load i64, i64* %.reg2mem25
  %36 = add nsw i64 %.reload26, %11, !insn.addr !123
  %37 = inttoptr i64 %36 to i8*, !insn.addr !111
  %38 = inttoptr i64 %36 to i64*
  store i64 %34, i64* %.reg2mem
  store i32 %storemerge56, i32* %storemerge58.reg2mem
  store i32 %storemerge9.reload, i32* %storemerge5.in7.reg2mem
  br label %dec_label_pc_163f

dec_label_pc_16c6:                                ; preds = %dec_label_pc_16b6, %dec_label_pc_1615
  %.lcssa.reload = load i32, i32* %.lcssa.reg2mem
  %39 = load i64, i64* inttoptr (i64 16352 to i64*), align 32, !insn.addr !124
  %40 = inttoptr i64 %11 to i64*
  %41 = inttoptr i64 %39 to i32 (i64*, i64*)*, !insn.addr !125
  call void @qsort(i64* %40, i32 %.lcssa.reload, i32 1, i32 (i64*, i64*)* %41), !insn.addr !125
  %42 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2036, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2034, i64 0, i64 0)), !insn.addr !126
  %43 = icmp eq %_IO_FILE* %42, null, !insn.addr !127
  %44 = icmp eq i1 %43, false, !insn.addr !128
  br i1 %44, label %dec_label_pc_1721, label %dec_label_pc_170b, !insn.addr !128

dec_label_pc_170b:                                ; preds = %dec_label_pc_16c6
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !129
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !130
  br label %dec_label_pc_1745, !insn.addr !130

dec_label_pc_1721:                                ; preds = %dec_label_pc_16c6
  %45 = call i32 @fputs(i8* %12, %_IO_FILE* %42), !insn.addr !131
  %46 = call i32 @fclose(%_IO_FILE* %42), !insn.addr !132
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !133
  br label %dec_label_pc_1745, !insn.addr !133

dec_label_pc_1745:                                ; preds = %dec_label_pc_1721, %dec_label_pc_170b, %dec_label_pc_15fc, %dec_label_pc_15c8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %47 = call i64 @__readfsqword(i64 40), !insn.addr !134
  %48 = icmp eq i64 %0, %47, !insn.addr !134
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !135
  br i1 %48, label %dec_label_pc_1759, label %dec_label_pc_1754, !insn.addr !135

dec_label_pc_1754:                                ; preds = %dec_label_pc_1745
  call void @__stack_chk_fail(), !insn.addr !136
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !136
  br label %dec_label_pc_1759, !insn.addr !136

dec_label_pc_1759:                                ; preds = %dec_label_pc_1754, %dec_label_pc_1745
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !137

; uselistorder directives
  uselistorder %_IO_FILE* %42, { 1, 0, 2 }
  uselistorder i64 %34, { 1, 3, 2, 0 }
  uselistorder i32 %storemerge56, { 1, 2, 0 }
  uselistorder i32 %.reload24, { 1, 0 }
  uselistorder i32 %storemerge9.reload, { 1, 0 }
  uselistorder i32 %stack_var_-44.0.reload, { 1, 0 }
  uselistorder i32 %.pre, { 1, 0 }
  uselistorder i64 %11, { 2, 1, 0, 3 }
  uselistorder i64* %8, { 1, 0 }
  uselistorder i32 %3, { 1, 0 }
  uselistorder i32* %stack_var_-52, { 5, 4, 0, 1, 3, 2 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge58.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge5.in7.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem19, { 0, 2, 1 }
  uselistorder i32* %stack_var_-44.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.pre-phi.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem21, { 2, 0, 1 }
  uselistorder i32* %.reg2mem23, { 0, 2, 1 }
  uselistorder i64* %.reg2mem25, { 0, 2, 1 }
  uselistorder i32* %storemerge9.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64 1, { 1, 0 }
  uselistorder label %dec_label_pc_16ae.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_16b6, { 1, 0 }
  uselistorder label %dec_label_pc_16aa, { 1, 0 }
}

define i64 @update_boot_cmdline() local_unnamed_addr {
dec_label_pc_175b:
  %rax.1.reg2mem = alloca i64, !insn.addr !138
  %rax.0.reg2mem = alloca i64, !insn.addr !138
  %stack_var_-36 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !139
  %1 = ptrtoint i32* %stack_var_-36 to i64, !insn.addr !140
  %2 = trunc i64 %1 to i32, !insn.addr !141
  %3 = call i32 @readlink(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2036, i64 0, i64 0), i8* null, i32 %2), !insn.addr !141
  %4 = icmp eq i32 %3, 0, !insn.addr !142
  %5 = icmp eq i1 %4, false, !insn.addr !143
  br i1 %5, label %dec_label_pc_17b5, label %dec_label_pc_179c, !insn.addr !143

dec_label_pc_179c:                                ; preds = %dec_label_pc_175b
  call void @perror(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_205a, i64 0, i64 0)), !insn.addr !144
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !145
  br label %dec_label_pc_1847, !insn.addr !145

dec_label_pc_17b5:                                ; preds = %dec_label_pc_175b
  %6 = load i32, i32* %stack_var_-36, align 4, !insn.addr !146
  %7 = icmp slt i32 %6, 4097, !insn.addr !147
  br i1 %7, label %dec_label_pc_17e9, label %dec_label_pc_17bf, !insn.addr !147

dec_label_pc_17bf:                                ; preds = %dec_label_pc_17b5
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !148
  %9 = call i32 @fwrite(i64* bitcast ([28 x i8]* @global_var_206a to i64*), i32 1, i32 27, %_IO_FILE* %8), !insn.addr !149
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !150
  br label %dec_label_pc_1847, !insn.addr !150

dec_label_pc_17e9:                                ; preds = %dec_label_pc_17b5
  %10 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_204c, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2034, i64 0, i64 0)), !insn.addr !151
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !152
  %12 = icmp eq i1 %11, false, !insn.addr !153
  br i1 %12, label %dec_label_pc_1823, label %dec_label_pc_180d, !insn.addr !153

dec_label_pc_180d:                                ; preds = %dec_label_pc_17e9
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !154
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !155
  br label %dec_label_pc_1847, !insn.addr !155

dec_label_pc_1823:                                ; preds = %dec_label_pc_17e9
  %13 = sext i32 %3 to i64, !insn.addr !141
  %14 = inttoptr i64 %13 to i8*, !insn.addr !156
  %15 = call i32 @fputs(i8* %14, %_IO_FILE* %10), !insn.addr !157
  %16 = call i32 @fclose(%_IO_FILE* %10), !insn.addr !158
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !159
  br label %dec_label_pc_1847, !insn.addr !159

dec_label_pc_1847:                                ; preds = %dec_label_pc_1823, %dec_label_pc_180d, %dec_label_pc_17bf, %dec_label_pc_179c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %17 = call i64 @__readfsqword(i64 40), !insn.addr !160
  %18 = icmp eq i64 %0, %17, !insn.addr !160
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !161
  br i1 %18, label %dec_label_pc_185b, label %dec_label_pc_1856, !insn.addr !161

dec_label_pc_1856:                                ; preds = %dec_label_pc_1847
  call void @__stack_chk_fail(), !insn.addr !162
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !162
  br label %dec_label_pc_185b, !insn.addr !162

dec_label_pc_185b:                                ; preds = %dec_label_pc_1856, %dec_label_pc_1847
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !163

; uselistorder directives
  uselistorder %_IO_FILE* %10, { 1, 0, 2 }
  uselistorder i32 %3, { 1, 0 }
  uselistorder i32* %stack_var_-36, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 2, 3, 0, 4 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 3, 2, 0, 1, 4 }
  uselistorder i32 (i8*, %_IO_FILE*)* @fputs, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 2, 0, 1, 3, 4 }
  uselistorder void (i8*)* @perror, { 6, 5, 4, 3, 2, 1, 0, 7 }
  uselistorder i1 false, { 3, 4, 6, 5, 7, 8, 9, 10, 1, 0, 11, 12, 13, 14, 2 }
  uselistorder i32 (i8*, i8*, i32)* @readlink, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_185d:
  %rax.0.reg2mem = alloca i64, !insn.addr !164
  %0 = trunc i64 %argc to i32, !insn.addr !165
  %1 = icmp eq i32 %0, 2, !insn.addr !166
  br i1 %1, label %dec_label_pc_18a2, label %dec_label_pc_1876, !insn.addr !167

dec_label_pc_1876:                                ; preds = %dec_label_pc_185d
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !168
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2086, i64 0, i64 0), i8** %argv), !insn.addr !169
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !170
  br label %dec_label_pc_18e5, !insn.addr !170

dec_label_pc_18a2:                                ; preds = %dec_label_pc_185d
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !171
  %6 = inttoptr i64 %5 to i64*, !insn.addr !172
  %7 = load i64, i64* %6, align 8, !insn.addr !172
  %8 = call i64 @parse_boot_config(i64 %7), !insn.addr !173
  %9 = trunc i64 %8 to i32, !insn.addr !174
  %10 = icmp eq i32 %9, 0, !insn.addr !174
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !175
  br i1 %10, label %dec_label_pc_18c0, label %dec_label_pc_18e5, !insn.addr !175

dec_label_pc_18c0:                                ; preds = %dec_label_pc_18a2
  %11 = call i64 @optimize_boot_cmdline(), !insn.addr !176
  %12 = trunc i64 %11 to i32, !insn.addr !177
  %13 = icmp eq i32 %12, 0, !insn.addr !177
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !178
  br i1 %13, label %dec_label_pc_18d0, label %dec_label_pc_18e5, !insn.addr !178

dec_label_pc_18d0:                                ; preds = %dec_label_pc_18c0
  %14 = call i64 @update_boot_cmdline(), !insn.addr !179
  %15 = trunc i64 %14 to i32, !insn.addr !180
  %16 = icmp eq i32 %15, 0, !insn.addr !180
  %. = select i1 %16, i64 0, i64 4294967295
  store i64 %., i64* %rax.0.reg2mem, !insn.addr !181
  br label %dec_label_pc_18e5, !insn.addr !181

dec_label_pc_18e5:                                ; preds = %dec_label_pc_18d0, %dec_label_pc_18c0, %dec_label_pc_18a2, %dec_label_pc_1876
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !182

; uselistorder directives
  uselistorder i32 0, { 8, 9, 10, 6, 11, 0, 1, 4, 7, 5, 3, 2 }
  uselistorder i64 8, { 2, 0, 1 }
  uselistorder i64 4294967295, { 12, 0, 1, 2, 5, 4, 3, 8, 7, 6, 10, 11, 9 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2 }
  uselistorder i64 0, { 14, 19, 20, 0, 1, 2, 21, 22, 23, 24, 25, 26, 3, 27, 28, 4, 7, 8, 29, 30, 35, 13, 31, 32, 12, 9, 10, 5, 33, 34, 36, 11, 6, 37, 15, 16, 17, 18 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_18e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !183

; uselistorder directives
  uselistorder i32 1, { 1, 2, 29, 33, 4, 3, 31, 28, 30, 40, 34, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 41, 32, 36, 35, 24, 23, 22, 21, 20, 19, 18, 38, 37, 26, 25, 0, 39, 27 }
}

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare void @qsort(i64*, i32, i32, i32 (i64*, i64*)*) local_unnamed_addr

declare i32 @readlink(i8*, i8*, i32) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @fputs(i8*, %_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @memmove(i64*, i64*, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @getline(i8**, i32*, %_IO_FILE*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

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
!20 = !{i64 4580}
!21 = !{i64 4623}
!22 = !{i64 4629}
!23 = !{i64 4680}
!24 = !{i64 4744}
!25 = !{i64 4756}
!26 = !{i64 4763}
!27 = !{i64 4766}
!28 = !{i64 4777}
!29 = !{i64 4779}
!30 = !{i64 4786}
!31 = !{i64 4791}
!32 = !{i64 4796}
!33 = !{i64 4804}
!34 = !{i64 4808}
!35 = !{i64 4820}
!36 = !{i64 4825}
!37 = !{i64 4841}
!38 = !{i64 4856}
!39 = !{i64 4864}
!40 = !{i64 4890}
!41 = !{i64 4899}
!42 = !{i64 4904}
!43 = !{i64 4913}
!44 = !{i64 4921}
!45 = !{i64 4925}
!46 = !{i64 4928}
!47 = !{i64 4931}
!48 = !{i64 4933}
!49 = !{i64 4950}
!50 = !{i64 4961}
!51 = !{i64 4970}
!52 = !{i64 4972}
!53 = !{i64 4978}
!54 = !{i64 4979}
!55 = !{i64 5022}
!56 = !{i64 5067}
!57 = !{i64 5079}
!58 = !{i64 5087}
!59 = !{i64 4984}
!60 = !{i64 5236}
!61 = !{i64 5246}
!62 = !{i64 5258}
!63 = !{i64 5266}
!64 = !{i64 5103}
!65 = !{i64 5113}
!66 = !{i64 5251}
!67 = !{i64 5125}
!68 = !{i64 5156}
!69 = !{i64 5158}
!70 = !{i64 5188}
!71 = !{i64 5198}
!72 = !{i64 5209}
!73 = !{i64 5218}
!74 = !{i64 5226}
!75 = !{i64 5282}
!76 = !{i64 5303}
!77 = !{i64 5321}
!78 = !{i64 5346}
!79 = !{i64 5358}
!80 = !{i64 5366}
!81 = !{i64 5467}
!82 = !{i64 5410}
!83 = !{i64 5378}
!84 = !{i64 5388}
!85 = !{i64 5443}
!86 = !{i64 5479}
!87 = !{i64 5484}
!88 = !{i64 5493}
!89 = !{i64 5502}
!90 = !{i64 5504}
!91 = !{i64 5510}
!92 = !{i64 5511}
!93 = !{i64 5523}
!94 = !{i64 5542}
!95 = !{i64 5560}
!96 = !{i64 5569}
!97 = !{i64 5574}
!98 = !{i64 5586}
!99 = !{i64 5596}
!100 = !{i64 5601}
!101 = !{i64 5604}
!102 = !{i64 5612}
!103 = !{i64 5621}
!104 = !{i64 5626}
!105 = !{i64 5638}
!106 = !{i64 5648}
!107 = !{i64 5565}
!108 = !{i64 5667}
!109 = !{i64 5818}
!110 = !{i64 5824}
!111 = !{i64 5727}
!112 = !{i64 5732}
!113 = !{i64 5734}
!114 = !{i64 5742}
!115 = !{i64 5761}
!116 = !{i64 5784}
!117 = !{i64 5789}
!118 = !{i64 5792}
!119 = !{i64 5795}
!120 = !{i64 5798}
!121 = !{i64 5806}
!122 = !{i64 5812}
!123 = !{i64 5718}
!124 = !{i64 5840}
!125 = !{i64 5858}
!126 = !{i64 5883}
!127 = !{i64 5892}
!128 = !{i64 5897}
!129 = !{i64 5909}
!130 = !{i64 5919}
!131 = !{i64 5935}
!132 = !{i64 5947}
!133 = !{i64 5952}
!134 = !{i64 5961}
!135 = !{i64 5970}
!136 = !{i64 5972}
!137 = !{i64 5978}
!138 = !{i64 5979}
!139 = !{i64 5991}
!140 = !{i64 6010}
!141 = !{i64 6028}
!142 = !{i64 6037}
!143 = !{i64 6042}
!144 = !{i64 6054}
!145 = !{i64 6064}
!146 = !{i64 6069}
!147 = !{i64 6077}
!148 = !{i64 6079}
!149 = !{i64 6109}
!150 = !{i64 6119}
!151 = !{i64 6141}
!152 = !{i64 6150}
!153 = !{i64 6155}
!154 = !{i64 6167}
!155 = !{i64 6177}
!156 = !{i64 6033}
!157 = !{i64 6193}
!158 = !{i64 6205}
!159 = !{i64 6210}
!160 = !{i64 6219}
!161 = !{i64 6228}
!162 = !{i64 6230}
!163 = !{i64 6236}
!164 = !{i64 6237}
!165 = !{i64 6249}
!166 = !{i64 6256}
!167 = !{i64 6260}
!168 = !{i64 6269}
!169 = !{i64 6294}
!170 = !{i64 6304}
!171 = !{i64 6310}
!172 = !{i64 6314}
!173 = !{i64 6320}
!174 = !{i64 6325}
!175 = !{i64 6327}
!176 = !{i64 6336}
!177 = !{i64 6341}
!178 = !{i64 6343}
!179 = !{i64 6352}
!180 = !{i64 6357}
!181 = !{i64 6368}
!182 = !{i64 6374}
!183 = !{i64 6388}
