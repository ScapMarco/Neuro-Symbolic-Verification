source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%_TYPEDEF_glob_t = type { i64, i8**, i64, i32, void (i64*)*, %dirent* (i64*)*, i64* (i8*)*, i32 (i8*, %stat*)*, i32 (i8*, %stat*)* }
%dirent = type { i32, i32, i16, i8, [256 x i8] }
%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_6ff8 = local_unnamed_addr global i64 0
@global_var_458 = local_unnamed_addr global i64 0
@global_var_5000 = constant [4 x i8] c"bsp\00"
@global_var_5008 = constant i64 5777555695181245952
@global_var_7020 = global i64* @global_var_5008
@global_var_7028 = global i64 32768
@global_var_3fe = global i64 0
@global_var_448 = local_unnamed_addr global i64 0
@global_var_5040 = constant [14 x i8] c"out of memory\00"
@global_var_504e = constant [3 x i8] c"rb\00"
@global_var_5051 = constant [23 x i8] c"can't open pak file %s\00"
@global_var_5068 = constant [20 x i8] c"invalid pak file %s\00"
@global_var_5080 = constant [50 x i8] c"can't read the Quake pak file dir entries from %s\00"
@global_var_50b8 = constant [48 x i8] c"can't read the Sin pak file dir entries from %s\00"
@global_var_50e8 = constant [5 x i8] c".pk3\00"
@global_var_50ed = constant [5 x i8] c".pak\00"
@global_var_4f0 = local_unnamed_addr global i64 0
@global_var_50f8 = constant [11 x i8] c"ERROR: %s\0A\00"
@global_var_5103 = constant [13 x i8] c"WARNING: %s\0A\00"
@global_var_400 = global i64 0
@global_var_5210 = constant [3 x i8] c"rb\00"
@global_var_7e0 = constant [13 x i8] c"TMCloneTable\00"
@global_var_5485 = constant [21 x i8] c"no log file to close\00"
@global_var_549a = constant [25 x i8] c"can't close log file %s\0A\00"
@global_var_54b3 = constant [15 x i8] c"Closed log %s\0A\00"
@global_var_8f0 = local_unnamed_addr global i64 5120
@0 = external global i32
@global_var_7100 = local_unnamed_addr global i8 0
@global_var_404 = global i32 0
@global_var_7520 = local_unnamed_addr global %_IO_FILE* null
@global_var_7120 = external global i8*

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 28648 to i64*), align 8, !insn.addr !1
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

define void @function_11c0(i64* %d) local_unnamed_addr {
dec_label_pc_11c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_11d0(%_TYPEDEF_glob_t* %pglob) local_unnamed_addr {
dec_label_pc_11d0:
  call void @globfree(%_TYPEDEF_glob_t* %pglob), !insn.addr !7
  ret void, !insn.addr !7
}

define void @function_11e0(i64* %ptr) local_unnamed_addr {
dec_label_pc_11e0:
  call void @free(i64* %ptr), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_11f0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @strcasecmp(i8* %s1, i8* %s2), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_1200(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i32 @function_1210(i32 %c) local_unnamed_addr {
dec_label_pc_1210:
  %0 = call i32 @toupper(i32 %c), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1220(i8* %s) local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i32 @puts(i8* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1230(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1230:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1240(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1250(i8* %s) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i32 @strlen(i8* %s), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define void @function_1260() local_unnamed_addr {
dec_label_pc_1260:
  call void @__stack_chk_fail(), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_1270(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1270:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i32 @function_1280(i8* %s, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i32 @fputs(i8* %s, %_IO_FILE* %stream), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64* @function_1290(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1290:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !19
  ret i64* %0, !insn.addr !19
}

define i32 @function_12a0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i32 @function_12b0(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_12b0:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !21
  ret i32 %0, !insn.addr !21
}

define i64* @function_12c0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !22
  ret i64* %0, !insn.addr !22
}

define i64* @function_12d0(i32 %size) local_unnamed_addr {
dec_label_pc_12d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !23
  ret i64* %0, !insn.addr !23
}

define i32 @function_12e0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i32 @fflush(%_IO_FILE* %stream), !insn.addr !24
  ret i32 %0, !insn.addr !24
}

define i32 @function_12f0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_12f0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !25
  ret i32 %0, !insn.addr !25
}

define i64* @function_1300(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1300:
  %0 = call i64* @memmove(i64* %dest, i64* %src, i32 %n), !insn.addr !26
  ret i64* %0, !insn.addr !26
}

define i32 @function_1310(i8* %s, i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_1310:
  %0 = call i32 @vsprintf(i8* %s, i8* %format, i64 %arg), !insn.addr !27
  ret i32 %0, !insn.addr !27
}

define %_IO_FILE* @function_1320(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1320:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !28
  ret %_IO_FILE* %0, !insn.addr !28
}

define i8* @function_1330(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1330:
  %0 = call i8* @strcat(i8* %dest, i8* %src), !insn.addr !29
  ret i8* %0, !insn.addr !29
}

define i32 @function_1340(i8* %pattern, i32 %flags, i32 (i8*, i32)* %errfunc, %_TYPEDEF_glob_t* %pglob) local_unnamed_addr {
dec_label_pc_1340:
  %0 = call i32 @glob(i8* %pattern, i32 %flags, i32 (i8*, i32)* %errfunc, %_TYPEDEF_glob_t* %pglob), !insn.addr !30
  ret i32 %0, !insn.addr !30
}

define void @function_1350(i32 %status) local_unnamed_addr {
dec_label_pc_1350:
  call void @exit(i32 %status), !insn.addr !31
  ret void, !insn.addr !31
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1360:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !32
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !32
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !32
  %3 = call i32 @__libc_start_main(i64 5752, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !32
  %4 = call i64 @__asm_hlt(), !insn.addr !33
  unreachable, !insn.addr !33
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1390:
  ret i64 28912, !insn.addr !34
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_13c0:
  ret i64 0, !insn.addr !35
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1400:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_7100, align 1, !insn.addr !36
  %3 = icmp eq i8 %2, 0, !insn.addr !36
  %4 = icmp eq i1 %3, false, !insn.addr !37
  br i1 %4, label %dec_label_pc_1438, label %dec_label_pc_140d, !insn.addr !37

dec_label_pc_140d:                                ; preds = %dec_label_pc_1400
  %5 = load i64, i64* @global_var_6ff8, align 8, !insn.addr !38
  %6 = icmp eq i64 %5, 0, !insn.addr !38
  br i1 %6, label %dec_label_pc_1427, label %dec_label_pc_141b, !insn.addr !39

dec_label_pc_141b:                                ; preds = %dec_label_pc_140d
  %7 = load i64, i64* inttoptr (i64 28672 to i64*), align 4096, !insn.addr !40
  %8 = inttoptr i64 %7 to i64*, !insn.addr !41
  call void @__cxa_finalize(i64* %8), !insn.addr !41
  br label %dec_label_pc_1427, !insn.addr !41

dec_label_pc_1427:                                ; preds = %dec_label_pc_141b, %dec_label_pc_140d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !42
  store i8 1, i8* @global_var_7100, align 1, !insn.addr !43
  ret i64 %9, !insn.addr !44

dec_label_pc_1438:                                ; preds = %dec_label_pc_1400
  ret i64 %1, !insn.addr !45

; uselistorder directives
  uselistorder i8* @global_var_7100, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1440:
  %0 = call i64 @register_tm_clones(), !insn.addr !46
  ret i64 %0, !insn.addr !46
}

define i64 @GetArgumentFiles(i64 %arg1, i64 %arg2, i32* %arg3, i8* %arg4) local_unnamed_addr {
dec_label_pc_1449:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-1088.2.lcssa.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-1088.26.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-1080.17.reg2mem = alloca i64, !insn.addr !47
  %.reg2mem = alloca i32, !insn.addr !47
  %stack_var_-1080.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-1088.1.reg2mem = alloca i64, !insn.addr !47
  %storemerge.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-1088.0.reg2mem = alloca i64, !insn.addr !47
  %storemerge5.in.reg2mem = alloca i32, !insn.addr !47
  %rdx = alloca i64, align 8
  %1 = load i64, i64* %0
  %stack_var_-1064 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %sext = mul i64 %arg1, 4294967296
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %3 = add i64 %1, 1, !insn.addr !49
  %4 = and i64 %3, 4294967295, !insn.addr !49
  %5 = ashr exact i64 %sext, 32, !insn.addr !50
  %6 = icmp sgt i64 %5, %4, !insn.addr !50
  store i64 0, i64* %stack_var_-1088.2.lcssa.reg2mem, !insn.addr !50
  br i1 %6, label %dec_label_pc_1628.lr.ph, label %dec_label_pc_1657, !insn.addr !50

dec_label_pc_1628.lr.ph:                          ; preds = %dec_label_pc_1449
  %7 = bitcast i64* %rdx to i32*
  %8 = trunc i64 %1 to i32
  %9 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !51
  %10 = add i64 %arg2, 8, !insn.addr !52
  %11 = bitcast i64* %stack_var_-1064 to i8*
  %12 = add i64 %9, -1056
  %13 = ptrtoint i64* %stack_var_-1064 to i64
  store i32 %8, i32* %.reg2mem
  store i64 0, i64* %stack_var_-1080.17.reg2mem
  store i64 0, i64* %stack_var_-1088.26.reg2mem
  br label %dec_label_pc_1628

dec_label_pc_149e:                                ; preds = %dec_label_pc_1628
  %stack_var_-1080.17.reload = load i64, i64* %stack_var_-1080.17.reg2mem
  %14 = call i8* @strcpy(i8* nonnull %11, i8* %53), !insn.addr !53
  %15 = call i32 @strlen(i8* nonnull %11), !insn.addr !54
  store i32 %15, i32* %storemerge5.in.reg2mem, !insn.addr !55
  br label %dec_label_pc_1509, !insn.addr !55

dec_label_pc_14ee:                                ; preds = %dec_label_pc_1509
  %16 = add i64 %12, %20, !insn.addr !56
  %17 = inttoptr i64 %16 to i8*, !insn.addr !56
  %18 = load i8, i8* %17, align 1, !insn.addr !56
  %19 = icmp eq i8 %18, 46, !insn.addr !57
  store i32 %storemerge5, i32* %storemerge5.in.reg2mem, !insn.addr !58
  br i1 %19, label %dec_label_pc_152d, label %dec_label_pc_1509, !insn.addr !58

dec_label_pc_1509:                                ; preds = %dec_label_pc_14ee, %dec_label_pc_149e
  %storemerge5.in.reload = load i32, i32* %storemerge5.in.reg2mem
  %storemerge5 = add i32 %storemerge5.in.reload, -1
  %20 = sext i32 %storemerge5 to i64, !insn.addr !59
  %21 = call i32 @strlen(i8* nonnull %11), !insn.addr !60
  %22 = sext i32 %21 to i64, !insn.addr !60
  %23 = add nsw i64 %22, -4, !insn.addr !61
  %24 = icmp ugt i64 %23, %20, !insn.addr !62
  %25 = icmp eq i1 %24, false, !insn.addr !63
  br i1 %25, label %dec_label_pc_14ee, label %dec_label_pc_152d, !insn.addr !63

dec_label_pc_152d:                                ; preds = %dec_label_pc_14ee, %dec_label_pc_1509
  %26 = call i32 @strlen(i8* nonnull %11), !insn.addr !64
  %27 = sext i32 %26 to i64, !insn.addr !64
  %28 = add nsw i64 %27, -4, !insn.addr !65
  %29 = icmp ugt i64 %28, %20, !insn.addr !66
  br i1 %29, label %dec_label_pc_1575, label %dec_label_pc_154e, !insn.addr !67

dec_label_pc_154e:                                ; preds = %dec_label_pc_152d
  %30 = sext i32 %storemerge5.in.reload to i64, !insn.addr !68
  %31 = add i64 %30, %13, !insn.addr !69
  %32 = inttoptr i64 %31 to i8*, !insn.addr !70
  %33 = call i8* @strcpy(i8* %32, i8* %arg4), !insn.addr !70
  br label %dec_label_pc_1575, !insn.addr !70

dec_label_pc_1575:                                ; preds = %dec_label_pc_154e, %dec_label_pc_152d
  %34 = call i64 @FindQuakeFiles(i64* nonnull %stack_var_-1064), !insn.addr !71
  %35 = icmp eq i64 %34, 0, !insn.addr !72
  store i64 %stack_var_-1088.26.reload, i64* %stack_var_-1088.1.reg2mem, !insn.addr !73
  store i64 %stack_var_-1080.17.reload, i64* %stack_var_-1080.0.reg2mem, !insn.addr !73
  br i1 %35, label %dec_label_pc_15ff, label %dec_label_pc_1595, !insn.addr !73

dec_label_pc_1595:                                ; preds = %dec_label_pc_1575
  %36 = icmp eq i64 %stack_var_-1080.17.reload, 0, !insn.addr !74
  store i64 %34, i64* %stack_var_-1088.0.reg2mem, !insn.addr !75
  br i1 %36, label %dec_label_pc_15c4, label %dec_label_pc_159f, !insn.addr !75

dec_label_pc_159f:                                ; preds = %dec_label_pc_1595
  %37 = add i64 %stack_var_-1080.17.reload, 24840, !insn.addr !76
  %38 = inttoptr i64 %37 to i64*, !insn.addr !76
  store i64 %34, i64* %38, align 8, !insn.addr !76
  store i64 %stack_var_-1088.26.reload, i64* %stack_var_-1088.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_15c4, !insn.addr !77

dec_label_pc_15c4:                                ; preds = %dec_label_pc_1595, %dec_label_pc_159f
  %stack_var_-1088.0.reload = load i64, i64* %stack_var_-1088.0.reg2mem
  store i64 %34, i64* %storemerge.reg2mem, !insn.addr !78
  br label %dec_label_pc_15e9, !insn.addr !78

dec_label_pc_15e9:                                ; preds = %dec_label_pc_15e9, %dec_label_pc_15c4
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %39 = add i64 %storemerge.reload, 24840, !insn.addr !79
  %40 = inttoptr i64 %39 to i64*, !insn.addr !79
  %41 = load i64, i64* %40, align 8, !insn.addr !79
  %42 = icmp eq i64 %41, 0, !insn.addr !80
  %43 = icmp eq i1 %42, false, !insn.addr !81
  store i64 %41, i64* %storemerge.reg2mem, !insn.addr !81
  store i64 %stack_var_-1088.0.reload, i64* %stack_var_-1088.1.reg2mem, !insn.addr !81
  store i64 %storemerge.reload, i64* %stack_var_-1080.0.reg2mem, !insn.addr !81
  br i1 %43, label %dec_label_pc_15e9, label %dec_label_pc_15ff, !insn.addr !81

dec_label_pc_15ff:                                ; preds = %dec_label_pc_15e9, %dec_label_pc_1575
  %stack_var_-1080.0.reload = load i64, i64* %stack_var_-1080.0.reg2mem
  %stack_var_-1088.1.reload = load i64, i64* %stack_var_-1088.1.reg2mem
  %44 = load i32, i32* %7, align 8
  %45 = add i32 %44, 1
  store i32 %45, i32* %arg3, align 4, !insn.addr !82
  %46 = zext i32 %45 to i64, !insn.addr !49
  %47 = icmp sgt i64 %5, %46, !insn.addr !50
  store i32 %44, i32* %.reg2mem, !insn.addr !50
  store i64 %stack_var_-1080.0.reload, i64* %stack_var_-1080.17.reg2mem, !insn.addr !50
  store i64 %stack_var_-1088.1.reload, i64* %stack_var_-1088.26.reg2mem, !insn.addr !50
  store i64 %stack_var_-1088.1.reload, i64* %stack_var_-1088.2.lcssa.reg2mem, !insn.addr !50
  br i1 %47, label %dec_label_pc_1628, label %dec_label_pc_1657, !insn.addr !50

dec_label_pc_1628:                                ; preds = %dec_label_pc_1628.lr.ph, %dec_label_pc_15ff
  %stack_var_-1088.26.reload = load i64, i64* %stack_var_-1088.26.reg2mem
  %.reload = load i32, i32* %.reg2mem
  %48 = sext i32 %.reload to i64, !insn.addr !83
  %49 = mul i64 %48, 8, !insn.addr !84
  %50 = add i64 %10, %49, !insn.addr !85
  %51 = inttoptr i64 %50 to i64*, !insn.addr !86
  %52 = load i64, i64* %51, align 8, !insn.addr !86
  %53 = inttoptr i64 %52 to i8*, !insn.addr !87
  %54 = load i8, i8* %53, align 1, !insn.addr !87
  %55 = icmp eq i8 %54, 45, !insn.addr !88
  %56 = icmp eq i1 %55, false, !insn.addr !89
  store i64 %stack_var_-1088.26.reload, i64* %stack_var_-1088.2.lcssa.reg2mem, !insn.addr !89
  br i1 %56, label %dec_label_pc_149e, label %dec_label_pc_1657, !insn.addr !89

dec_label_pc_1657:                                ; preds = %dec_label_pc_1628, %dec_label_pc_15ff, %dec_label_pc_1449
  %stack_var_-1088.2.lcssa.reload = load i64, i64* %stack_var_-1088.2.lcssa.reg2mem
  %57 = call i64 @__readfsqword(i64 40), !insn.addr !90
  %58 = icmp eq i64 %2, %57, !insn.addr !90
  store i64 %stack_var_-1088.2.lcssa.reload, i64* %rax.0.reg2mem, !insn.addr !91
  br i1 %58, label %dec_label_pc_1672, label %dec_label_pc_166d, !insn.addr !91

dec_label_pc_166d:                                ; preds = %dec_label_pc_1657
  call void @__stack_chk_fail(), !insn.addr !92
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !92
  br label %dec_label_pc_1672, !insn.addr !92

dec_label_pc_1672:                                ; preds = %dec_label_pc_166d, %dec_label_pc_1657
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !93

; uselistorder directives
  uselistorder i8* %53, { 1, 0 }
  uselistorder i64 %stack_var_-1088.26.reload, { 0, 2, 1 }
  uselistorder i64 %34, { 0, 2, 1, 3 }
  uselistorder i64 %20, { 0, 2, 1 }
  uselistorder i32 %storemerge5, { 1, 0 }
  uselistorder i32 %storemerge5.in.reload, { 1, 0 }
  uselistorder i64 %stack_var_-1080.17.reload, { 1, 0, 2 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i64* %stack_var_-1064, { 0, 2, 1 }
  uselistorder i64* %stack_var_-1088.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-1080.17.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-1088.2.lcssa.reg2mem, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1628, { 1, 0 }
  uselistorder label %dec_label_pc_15c4, { 1, 0 }
  uselistorder label %dec_label_pc_152d, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1678:
  %rax.0.reg2mem = alloca i64, !insn.addr !94
  %stack_var_-20 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !95
  store i32 0, i32* %stack_var_-20, align 4, !insn.addr !96
  %1 = ptrtoint i8** %argv to i64, !insn.addr !97
  %2 = and i64 %argc, 4294967295, !insn.addr !98
  %3 = call i64 @GetArgumentFiles(i64 %2, i64 %1, i32* nonnull %stack_var_-20, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_5000, i64 0, i64 0)), !insn.addr !99
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !100
  %5 = icmp eq i64 %0, %4, !insn.addr !100
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !101
  br i1 %5, label %dec_label_pc_16d3, label %dec_label_pc_16ce, !insn.addr !101

dec_label_pc_16ce:                                ; preds = %dec_label_pc_1678
  call void @__stack_chk_fail(), !insn.addr !102
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !102
  br label %dec_label_pc_16d3, !insn.addr !102

dec_label_pc_16d3:                                ; preds = %dec_label_pc_16ce, %dec_label_pc_1678
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !103
}

define i64 @QuakeFileExtensionType(i64* %arg1) local_unnamed_addr {
dec_label_pc_16d5:
  %storemerge.reg2mem = alloca i64, !insn.addr !104
  %.reg2mem = alloca i32, !insn.addr !104
  %.lcssa.reg2mem = alloca i64, !insn.addr !104
  %0 = load i64*, i64** @global_var_7020, align 8
  %1 = icmp eq i64* %0, null, !insn.addr !105
  %2 = icmp eq i1 %1, false, !insn.addr !106
  store i64 32768, i64* %storemerge.reg2mem, !insn.addr !106
  br i1 %2, label %dec_label_pc_16ee.lr.ph, label %dec_label_pc_1755, !insn.addr !106

dec_label_pc_16ee.lr.ph:                          ; preds = %dec_label_pc_16d5
  %3 = bitcast i64* %arg1 to i8*, !insn.addr !107
  %4 = bitcast i64* %0 to i8*
  %5 = call i32 @strcasecmp(i8* %3, i8* %4), !insn.addr !107
  %6 = icmp eq i32 %5, 0, !insn.addr !108
  %7 = icmp eq i1 %6, false, !insn.addr !109
  store i64 ptrtoint (i64* @global_var_7028 to i64), i64* %.lcssa.reg2mem, !insn.addr !109
  store i32 1, i32* %.reg2mem, !insn.addr !109
  br i1 %7, label %dec_label_pc_1734, label %dec_label_pc_1718, !insn.addr !109

dec_label_pc_16ee:                                ; preds = %dec_label_pc_1734
  %8 = inttoptr i64 %20 to i8*, !insn.addr !107
  %9 = call i32 @strcasecmp(i8* %3, i8* %8), !insn.addr !107
  %10 = icmp eq i32 %9, 0, !insn.addr !108
  %11 = icmp eq i1 %10, false, !insn.addr !109
  %12 = add i32 %.reload, 1, !insn.addr !110
  store i32 %12, i32* %.reg2mem, !insn.addr !109
  br i1 %11, label %dec_label_pc_1734, label %dec_label_pc_16ee.dec_label_pc_1718_crit_edge, !insn.addr !109

dec_label_pc_16ee.dec_label_pc_1718_crit_edge:    ; preds = %dec_label_pc_16ee
  %phitmp = add i64 %17, ptrtoint (i64* @global_var_7028 to i64)
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_1718

dec_label_pc_1718:                                ; preds = %dec_label_pc_16ee.dec_label_pc_1718_crit_edge, %dec_label_pc_16ee.lr.ph
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %13 = inttoptr i64 %.lcssa.reload to i32*, !insn.addr !111
  %14 = load i32, i32* %13, align 8, !insn.addr !111
  %15 = zext i32 %14 to i64, !insn.addr !111
  store i64 %15, i64* %storemerge.reg2mem, !insn.addr !112
  br label %dec_label_pc_1755, !insn.addr !112

dec_label_pc_1734:                                ; preds = %dec_label_pc_16ee.lr.ph, %dec_label_pc_16ee
  %.reload = load i32, i32* %.reg2mem
  %16 = sext i32 %.reload to i64, !insn.addr !113
  %17 = mul i64 %16, 16, !insn.addr !114
  %18 = add i64 %17, ptrtoint (i64** @global_var_7020 to i64), !insn.addr !115
  %19 = inttoptr i64 %18 to i64*, !insn.addr !115
  %20 = load i64, i64* %19, align 8, !insn.addr !115
  %21 = icmp eq i64 %20, 0, !insn.addr !105
  %22 = icmp eq i1 %21, false, !insn.addr !106
  store i64 32768, i64* %storemerge.reg2mem, !insn.addr !106
  br i1 %22, label %dec_label_pc_16ee, label %dec_label_pc_1755, !insn.addr !106

dec_label_pc_1755:                                ; preds = %dec_label_pc_1734, %dec_label_pc_16d5, %dec_label_pc_1718
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !116

; uselistorder directives
  uselistorder i64 %20, { 1, 0 }
  uselistorder i8* %3, { 1, 0 }
  uselistorder i64* %0, { 1, 0 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 1, 3, 2 }
  uselistorder i64 ptrtoint (i64* @global_var_7028 to i64), { 1, 0 }
  uselistorder i32 (i8*, i8*)* @strcasecmp, { 1, 0, 2 }
  uselistorder i64** @global_var_7020, { 1, 0 }
  uselistorder label %dec_label_pc_1755, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1734, { 1, 0 }
}

define i64 @QuakeFileType(i64* %arg1) local_unnamed_addr {
dec_label_pc_1757:
  %rax.0.reg2mem = alloca i64, !insn.addr !117
  %0 = ptrtoint i64* %arg1 to i64
  %stack_var_-8215 = alloca i64, align 8
  %stack_var_-8216 = alloca i64, align 8
  %stack_var_-8200 = alloca i64, align 8
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !118
  store i64 46, i64* %stack_var_-8216, align 8, !insn.addr !119
  %2 = bitcast i64* %stack_var_-8200 to i8*, !insn.addr !120
  call void @__asm_rep_stosq_memset(i8* nonnull %2, i64 0, i64 ptrtoint (i64* @global_var_3fe to i64)), !insn.addr !120
  %3 = call i64 @ExtractFileExtension(i64 %0, i64* nonnull %stack_var_-8215), !insn.addr !121
  %4 = call i64 @QuakeFileExtensionType(i64* nonnull %stack_var_-8216), !insn.addr !122
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !123
  %6 = icmp eq i64 %1, %5, !insn.addr !123
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !124
  br i1 %6, label %dec_label_pc_17fe, label %dec_label_pc_17f9, !insn.addr !124

dec_label_pc_17f9:                                ; preds = %dec_label_pc_1757
  call void @__stack_chk_fail(), !insn.addr !125
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !125
  br label %dec_label_pc_17fe, !insn.addr !125

dec_label_pc_17fe:                                ; preds = %dec_label_pc_17f9, %dec_label_pc_1757
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !126
}

define i64 @StringContains(i64 %arg1, i64* %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_1800:
  %storemerge.reg2mem = alloca i64, !insn.addr !127
  %stack_var_-48.05.reg2mem = alloca i64, !insn.addr !127
  %stack_var_-36.06.reg2mem = alloca i32, !insn.addr !127
  %.reg2mem21 = alloca i8, !insn.addr !127
  %storemerge12.reg2mem = alloca i32, !insn.addr !127
  %.reg2mem19 = alloca i64, !insn.addr !127
  %.reg2mem17 = alloca i8*, !insn.addr !127
  %.reg2mem = alloca i8, !insn.addr !127
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !128
  %1 = call i32 @strlen(i8* %0), !insn.addr !128
  %2 = bitcast i64* %arg2 to i8*
  %3 = call i32 @strlen(i8* %2), !insn.addr !129
  %4 = sub i32 %1, %3, !insn.addr !130
  %5 = icmp slt i32 %4, 0, !insn.addr !131
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !131
  br i1 %5, label %dec_label_pc_1905, label %dec_label_pc_18ba.preheader.lr.ph, !insn.addr !131

dec_label_pc_18ba.preheader.lr.ph:                ; preds = %dec_label_pc_1800
  %6 = ptrtoint i64* %arg2 to i64
  %7 = icmp eq i32 %arg3, 0
  store i32 0, i32* %stack_var_-36.06.reg2mem
  store i64 %arg1, i64* %stack_var_-48.05.reg2mem
  br label %dec_label_pc_18ba.preheader

dec_label_pc_1850:                                ; preds = %dec_label_pc_18ba.preheader, %dec_label_pc_18b6
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload20 = load i64, i64* %.reg2mem19
  %8 = add i64 %.reload20, %stack_var_-48.05.reload
  %9 = inttoptr i64 %8 to i8*
  %10 = load i8, i8* %9, align 1
  br i1 %7, label %dec_label_pc_187c, label %dec_label_pc_1856, !insn.addr !132

dec_label_pc_1856:                                ; preds = %dec_label_pc_1850
  %.reload = load i8, i8* %.reg2mem
  %11 = icmp eq i8 %10, %.reload, !insn.addr !133
  store i8 %.reload, i8* %.reg2mem21, !insn.addr !134
  br i1 %11, label %dec_label_pc_18b6, label %dec_label_pc_18d1, !insn.addr !134

dec_label_pc_187c:                                ; preds = %dec_label_pc_1850
  %.reload18 = load i8*, i8** %.reg2mem17
  %12 = sext i8 %10 to i32, !insn.addr !135
  %13 = call i32 @toupper(i32 %12), !insn.addr !136
  %14 = load i8, i8* %.reload18, align 1, !insn.addr !137
  %15 = sext i8 %14 to i32, !insn.addr !138
  %16 = call i32 @toupper(i32 %15), !insn.addr !139
  %17 = icmp eq i32 %13, %16, !insn.addr !140
  %18 = icmp eq i1 %17, false, !insn.addr !141
  br i1 %18, label %dec_label_pc_187c.dec_label_pc_18d1_crit_edge, label %dec_label_pc_18b6, !insn.addr !141

dec_label_pc_18b6:                                ; preds = %dec_label_pc_187c, %dec_label_pc_1856
  %19 = add i32 %storemerge12.reload, 1, !insn.addr !142
  %20 = sext i32 %19 to i64, !insn.addr !143
  %21 = add i64 %20, %6, !insn.addr !144
  %22 = inttoptr i64 %21 to i8*
  %23 = load i8, i8* %22, align 1, !insn.addr !145
  %24 = icmp eq i8 %23, 0, !insn.addr !146
  %25 = icmp eq i1 %24, false, !insn.addr !147
  store i8 %23, i8* %.reg2mem, !insn.addr !147
  store i8* %22, i8** %.reg2mem17, !insn.addr !147
  store i64 %20, i64* %.reg2mem19, !insn.addr !147
  store i32 %19, i32* %storemerge12.reg2mem, !insn.addr !147
  store i8 %23, i8* %.reg2mem21, !insn.addr !147
  br i1 %25, label %dec_label_pc_1850, label %dec_label_pc_18d1, !insn.addr !147

dec_label_pc_187c.dec_label_pc_18d1_crit_edge:    ; preds = %dec_label_pc_187c
  %.pre = load i8, i8* %.reload18, align 1
  store i8 %.pre, i8* %.reg2mem21
  br label %dec_label_pc_18d1

dec_label_pc_18d1:                                ; preds = %dec_label_pc_1856, %dec_label_pc_18b6, %dec_label_pc_187c.dec_label_pc_18d1_crit_edge, %dec_label_pc_18ba.preheader
  %.reload22 = load i8, i8* %.reg2mem21, !insn.addr !148
  %26 = icmp eq i8 %.reload22, 0, !insn.addr !149
  %27 = icmp eq i1 %26, false, !insn.addr !150
  store i64 %stack_var_-48.05.reload, i64* %storemerge.reg2mem, !insn.addr !150
  br i1 %27, label %dec_label_pc_18eb, label %dec_label_pc_1905, !insn.addr !150

dec_label_pc_18eb:                                ; preds = %dec_label_pc_18d1
  %28 = add i32 %stack_var_-36.06.reload, 1, !insn.addr !151
  %29 = add i64 %stack_var_-48.05.reload, 1, !insn.addr !152
  %30 = icmp sgt i32 %28, %4, !insn.addr !131
  store i32 %28, i32* %stack_var_-36.06.reg2mem, !insn.addr !131
  store i64 %29, i64* %stack_var_-48.05.reg2mem, !insn.addr !131
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !131
  br i1 %30, label %dec_label_pc_1905, label %dec_label_pc_18ba.preheader, !insn.addr !131

dec_label_pc_18ba.preheader:                      ; preds = %dec_label_pc_18ba.preheader.lr.ph, %dec_label_pc_18eb
  %stack_var_-48.05.reload = load i64, i64* %stack_var_-48.05.reg2mem
  %stack_var_-36.06.reload = load i32, i32* %stack_var_-36.06.reg2mem
  %31 = load i8, i8* %2, align 1, !insn.addr !145
  %32 = icmp eq i8 %31, 0, !insn.addr !146
  %33 = icmp eq i1 %32, false, !insn.addr !147
  store i8 %31, i8* %.reg2mem, !insn.addr !147
  store i8* %2, i8** %.reg2mem17, !insn.addr !147
  store i64 0, i64* %.reg2mem19, !insn.addr !147
  store i32 0, i32* %storemerge12.reg2mem, !insn.addr !147
  store i8 %31, i8* %.reg2mem21, !insn.addr !147
  br i1 %33, label %dec_label_pc_1850, label %dec_label_pc_18d1, !insn.addr !147

dec_label_pc_1905:                                ; preds = %dec_label_pc_18eb, %dec_label_pc_18d1, %dec_label_pc_1800
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !153

; uselistorder directives
  uselistorder i64 %stack_var_-48.05.reload, { 2, 0, 1 }
  uselistorder i8* %.reload18, { 1, 0 }
  uselistorder i8 %10, { 1, 0 }
  uselistorder i32 %4, { 1, 0 }
  uselistorder i8* %.reg2mem, { 1, 2, 0 }
  uselistorder i8** %.reg2mem17, { 1, 2, 0 }
  uselistorder i64* %.reg2mem19, { 1, 2, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 1, 2, 0 }
  uselistorder i8* %.reg2mem21, { 3, 0, 4, 1, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_18ba.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_18d1, { 3, 2, 1, 0 }
}

define i64 @FileFilter(i64 %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_190b:
  %rax.1.reg2mem = alloca i64, !insn.addr !154
  %rax.0.reg2mem = alloca i64, !insn.addr !154
  %stack_var_-1088.3.ph31.reg2mem = alloca i64, !insn.addr !154
  %stack_var_-1096.0.ph32.reg2mem = alloca i64, !insn.addr !154
  %.reg2mem97 = alloca i8*, !insn.addr !154
  %.reg2mem95 = alloca i8, !insn.addr !154
  %stack_var_-1096.0.ph.be.reg2mem = alloca i64, !insn.addr !154
  %stack_var_-1088.3.ph.be.reg2mem = alloca i64, !insn.addr !154
  %stack_var_-1088.2.lcssa.reg2mem = alloca i64, !insn.addr !154
  %stack_var_-1088.227.reg2mem = alloca i64, !insn.addr !154
  %.reg2mem93 = alloca i8, !insn.addr !154
  %stack_var_-1076.2.be.in.reg2mem = alloca i1, !insn.addr !154
  %stack_var_-1088.1.be.reg2mem = alloca i64, !insn.addr !154
  %.pre-phi.reg2mem = alloca i8*, !insn.addr !154
  %stack_var_-1076.0.shrunk.reg2mem = alloca i1, !insn.addr !154
  %stack_var_-1088.120.reg2mem = alloca i64, !insn.addr !154
  %.reg2mem91 = alloca i8*, !insn.addr !154
  %.reg2mem89 = alloca i8, !insn.addr !154
  %stack_var_-1088.3.be.reg2mem = alloca i64, !insn.addr !154
  %.reg2mem87 = alloca i8, !insn.addr !154
  %.pre-phi50.reg2mem = alloca i8*, !insn.addr !154
  %storemerge.reg2mem = alloca i32, !insn.addr !154
  %stack_var_-1088.0.in.reg2mem = alloca i64, !insn.addr !154
  %stack_var_-1088.318.reg2mem = alloca i64, !insn.addr !154
  %.reg2mem85 = alloca i8*, !insn.addr !154
  %.reg2mem = alloca i8, !insn.addr !154
  %stack_var_-1064 = alloca i8, align 1
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !155
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !156
  %2 = load i8, i8* %1, align 1, !insn.addr !156
  %3 = icmp eq i8 %2, 0, !insn.addr !157
  %4 = icmp eq i1 %3, false, !insn.addr !158
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !158
  br i1 %4, label %dec_label_pc_1943.lr.ph.lr.ph, label %dec_label_pc_1d5b, !insn.addr !158

dec_label_pc_1943.lr.ph.lr.ph:                    ; preds = %dec_label_pc_190b
  %5 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !159
  %6 = ptrtoint i64* %arg2 to i64
  %7 = add i64 %5, -1056
  %8 = trunc i64 %arg3 to i32
  %9 = bitcast i8* %stack_var_-1064 to i64*
  %10 = icmp eq i32 %8, 0
  store i8 %2, i8* %.reg2mem95
  store i8* %1, i8** %.reg2mem97
  store i64 %6, i64* %stack_var_-1096.0.ph32.reg2mem
  store i64 %arg1, i64* %stack_var_-1088.3.ph31.reg2mem
  br label %dec_label_pc_1943.lr.ph

dec_label_pc_1943:                                ; preds = %dec_label_pc_1943.lr.ph, %dec_label_pc_1d44.backedge
  %stack_var_-1088.318.reload = load i64, i64* %stack_var_-1088.318.reg2mem
  %.reload = load i8, i8* %.reg2mem
  %11 = icmp eq i8 %.reload, 42, !insn.addr !160
  %12 = icmp eq i1 %11, false, !insn.addr !161
  store i64 %stack_var_-1088.318.reload, i64* %stack_var_-1088.0.in.reg2mem, !insn.addr !161
  store i32 0, i32* %storemerge.reg2mem, !insn.addr !161
  br i1 %12, label %dec_label_pc_1a3c, label %dec_label_pc_19ad, !insn.addr !161

dec_label_pc_1985:                                ; preds = %dec_label_pc_19ad
  %13 = inttoptr i64 %18 to i8*
  store i8 %16, i8* %13, align 1, !insn.addr !162
  %14 = add i32 %storemerge.reload, 1, !insn.addr !163
  store i64 %stack_var_-1088.0, i64* %stack_var_-1088.0.in.reg2mem, !insn.addr !163
  store i32 %14, i32* %storemerge.reg2mem, !insn.addr !163
  br label %dec_label_pc_19ad, !insn.addr !163

dec_label_pc_19ad:                                ; preds = %dec_label_pc_1943, %dec_label_pc_1985
  %storemerge.reload = load i32, i32* %storemerge.reg2mem
  %stack_var_-1088.0.in.reload = load i64, i64* %stack_var_-1088.0.in.reg2mem
  %stack_var_-1088.0 = add i64 %stack_var_-1088.0.in.reload, 1
  %15 = inttoptr i64 %stack_var_-1088.0 to i8*
  %16 = load i8, i8* %15, align 1, !insn.addr !164
  %17 = sext i32 %storemerge.reload to i64
  %18 = add i64 %7, %17
  switch i8 %16, label %dec_label_pc_1985 [
    i8 63, label %dec_label_pc_19bb
    i8 42, label %dec_label_pc_19bb
    i8 0, label %dec_label_pc_19bb
  ]

dec_label_pc_19bb:                                ; preds = %dec_label_pc_19ad, %dec_label_pc_19ad, %dec_label_pc_19ad
  %19 = inttoptr i64 %18 to i8*
  store i8 0, i8* %19, align 1, !insn.addr !165
  %20 = load i8, i8* %stack_var_-1064, align 1, !insn.addr !166
  %21 = icmp eq i8 %20, 0, !insn.addr !167
  br i1 %21, label %dec_label_pc_19bb.dec_label_pc_1d44.backedge_crit_edge, label %dec_label_pc_19dd, !insn.addr !168

dec_label_pc_19bb.dec_label_pc_1d44.backedge_crit_edge: ; preds = %dec_label_pc_19bb
  %.pre = load i8, i8* %15, align 1
  store i8* %15, i8** %.pre-phi50.reg2mem
  store i8 %.pre, i8* %.reg2mem87
  store i64 %stack_var_-1088.0, i64* %stack_var_-1088.3.be.reg2mem
  br label %dec_label_pc_1d44.backedge

dec_label_pc_1d44.backedge:                       ; preds = %dec_label_pc_19bb.dec_label_pc_1d44.backedge_crit_edge, %dec_label_pc_1a6d
  %stack_var_-1088.3.be.reload = load i64, i64* %stack_var_-1088.3.be.reg2mem
  %.reload88 = load i8, i8* %.reg2mem87, !insn.addr !156
  %.pre-phi50.reload = load i8*, i8** %.pre-phi50.reg2mem
  %22 = icmp eq i8 %.reload88, 0, !insn.addr !157
  %23 = icmp eq i1 %22, false, !insn.addr !158
  store i8 %.reload88, i8* %.reg2mem, !insn.addr !158
  store i8* %.pre-phi50.reload, i8** %.reg2mem85, !insn.addr !158
  store i64 %stack_var_-1088.3.be.reload, i64* %stack_var_-1088.318.reg2mem, !insn.addr !158
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !158
  br i1 %23, label %dec_label_pc_1943, label %dec_label_pc_1d5b, !insn.addr !158

dec_label_pc_19dd:                                ; preds = %dec_label_pc_19bb
  %24 = call i64 @StringContains(i64 %stack_var_-1096.0.ph32.reload, i64* nonnull %9, i32 %8), !insn.addr !169
  %25 = icmp eq i64 %24, 0, !insn.addr !170
  %26 = icmp eq i1 %25, false, !insn.addr !171
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !171
  br i1 %26, label %dec_label_pc_1a17, label %dec_label_pc_1d5b, !insn.addr !171

dec_label_pc_1a17:                                ; preds = %dec_label_pc_19dd
  %27 = call i32 @strlen(i8* nonnull %stack_var_-1064), !insn.addr !172
  %28 = sext i32 %27 to i64, !insn.addr !172
  %29 = add i64 %24, %28, !insn.addr !173
  store i64 %stack_var_-1088.0, i64* %stack_var_-1088.3.ph.be.reg2mem, !insn.addr !174
  store i64 %29, i64* %stack_var_-1096.0.ph.be.reg2mem, !insn.addr !174
  br label %dec_label_pc_1d44.outer.backedge, !insn.addr !174

dec_label_pc_1a3c:                                ; preds = %dec_label_pc_1943
  %30 = icmp eq i8 %.reload, 63, !insn.addr !175
  %31 = icmp eq i1 %30, false, !insn.addr !176
  br i1 %31, label %dec_label_pc_1a5f, label %dec_label_pc_1a4a, !insn.addr !176

dec_label_pc_1a4a:                                ; preds = %dec_label_pc_1a3c
  %32 = add i64 %stack_var_-1088.318.reload, 1, !insn.addr !177
  %33 = add i64 %stack_var_-1096.0.ph32.reload, 1, !insn.addr !178
  store i64 %32, i64* %stack_var_-1088.3.ph.be.reg2mem, !insn.addr !179
  store i64 %33, i64* %stack_var_-1096.0.ph.be.reg2mem, !insn.addr !179
  br label %dec_label_pc_1d44.outer.backedge, !insn.addr !179

dec_label_pc_1a5f:                                ; preds = %dec_label_pc_1a3c
  %.reload86 = load i8*, i8** %.reg2mem85
  %34 = icmp eq i8 %.reload, 91, !insn.addr !180
  %35 = icmp eq i1 %34, false, !insn.addr !181
  br i1 %35, label %dec_label_pc_1a8c, label %dec_label_pc_1a6d, !insn.addr !181

dec_label_pc_1a6d:                                ; preds = %dec_label_pc_1a5f
  %36 = add i64 %stack_var_-1088.318.reload, 1, !insn.addr !182
  %37 = inttoptr i64 %36 to i8*
  %38 = load i8, i8* %37, align 1, !insn.addr !183
  %39 = icmp eq i8 %38, 91, !insn.addr !184
  %40 = icmp eq i1 %39, false, !insn.addr !185
  store i8* %37, i8** %.pre-phi50.reg2mem, !insn.addr !185
  store i8 %38, i8* %.reg2mem87, !insn.addr !185
  store i64 %36, i64* %stack_var_-1088.3.be.reg2mem, !insn.addr !185
  br i1 %40, label %dec_label_pc_1a8c, label %dec_label_pc_1d44.backedge, !insn.addr !185

dec_label_pc_1a8c:                                ; preds = %dec_label_pc_1a6d, %dec_label_pc_1a5f
  %41 = load i8, i8* %.reload86, align 1, !insn.addr !186
  %42 = icmp eq i8 %41, 91, !insn.addr !187
  %43 = icmp eq i1 %42, false, !insn.addr !188
  br i1 %43, label %dec_label_pc_1cd7, label %dec_label_pc_1a9e, !insn.addr !188

dec_label_pc_1a9e:                                ; preds = %dec_label_pc_1a8c
  %44 = add i64 %stack_var_-1088.318.reload, 1, !insn.addr !189
  %45 = inttoptr i64 %44 to i8*, !insn.addr !190
  %46 = load i8, i8* %45, align 1, !insn.addr !190
  %47 = icmp eq i8 %46, 0, !insn.addr !191
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !192
  br i1 %47, label %dec_label_pc_1d5b, label %dec_label_pc_1ab5.lr.ph, !insn.addr !192

dec_label_pc_1ab5.lr.ph:                          ; preds = %dec_label_pc_1a9e
  %48 = inttoptr i64 %stack_var_-1096.0.ph32.reload to i8*
  store i8 %46, i8* %.reg2mem89
  store i8* %45, i8** %.reg2mem91
  store i64 %44, i64* %stack_var_-1088.120.reg2mem
  br label %dec_label_pc_1ab5

dec_label_pc_1ab5:                                ; preds = %dec_label_pc_1ab5.lr.ph, %dec_label_pc_1c5b.backedge
  %stack_var_-1088.120.reload = load i64, i64* %stack_var_-1088.120.reg2mem
  %.reload90 = load i8, i8* %.reg2mem89, !insn.addr !193
  %49 = icmp eq i8 %.reload90, 93, !insn.addr !194
  %.pre55 = add i64 %stack_var_-1088.120.reload, 1
  %.pre57 = inttoptr i64 %.pre55 to i8*
  %.pre79 = load i8, i8* %.pre57, align 1
  %50 = icmp eq i8 %.pre79, 93, !insn.addr !195
  %51 = icmp eq i1 %50, false, !insn.addr !196
  %or.cond82 = icmp eq i1 %49, %51
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !197
  br i1 %or.cond82, label %dec_label_pc_1d5b, label %dec_label_pc_1ad9, !insn.addr !197

dec_label_pc_1ad9:                                ; preds = %dec_label_pc_1ab5
  %52 = icmp eq i8 %.pre79, 45, !insn.addr !198
  %53 = icmp eq i1 %52, false, !insn.addr !199
  br i1 %53, label %dec_label_pc_1bee, label %dec_label_pc_1aef, !insn.addr !199

dec_label_pc_1aef:                                ; preds = %dec_label_pc_1ad9
  %54 = add i64 %stack_var_-1088.120.reload, 2, !insn.addr !200
  %55 = inttoptr i64 %54 to i8*, !insn.addr !201
  %56 = load i8, i8* %55, align 1, !insn.addr !201
  %57 = icmp eq i8 %56, 0, !insn.addr !202
  br i1 %57, label %dec_label_pc_1bee, label %dec_label_pc_1b05, !insn.addr !203

dec_label_pc_1b05:                                ; preds = %dec_label_pc_1aef
  %.reload92 = load i8*, i8** %.reg2mem91
  %58 = icmp eq i8 %56, 93, !insn.addr !204
  %59 = icmp eq i1 %58, false, !insn.addr !205
  br i1 %59, label %dec_label_pc_1b2d, label %dec_label_pc_1b17, !insn.addr !205

dec_label_pc_1b17:                                ; preds = %dec_label_pc_1b05
  %60 = add i64 %stack_var_-1088.120.reload, 3, !insn.addr !206
  %61 = inttoptr i64 %60 to i8*, !insn.addr !207
  %62 = load i8, i8* %61, align 1, !insn.addr !207
  %63 = icmp eq i8 %62, 93, !insn.addr !208
  %64 = icmp eq i1 %63, false, !insn.addr !209
  br i1 %64, label %dec_label_pc_1bee, label %dec_label_pc_1b2d, !insn.addr !209

dec_label_pc_1b2d:                                ; preds = %dec_label_pc_1b17, %dec_label_pc_1b05
  %65 = load i8, i8* %48, align 1
  br i1 %10, label %dec_label_pc_1b7a, label %dec_label_pc_1b36, !insn.addr !210

dec_label_pc_1b36:                                ; preds = %dec_label_pc_1b2d
  %66 = icmp uge i8 %65, %.reload90, !insn.addr !211
  %67 = icmp ule i8 %65, %56
  %spec.select = icmp eq i1 %67, %66
  store i1 %spec.select, i1* %stack_var_-1076.0.shrunk.reg2mem
  br label %dec_label_pc_1be4

dec_label_pc_1b7a:                                ; preds = %dec_label_pc_1b2d
  %68 = sext i8 %65 to i32, !insn.addr !212
  %69 = call i32 @toupper(i32 %68), !insn.addr !213
  %70 = zext i32 %69 to i64, !insn.addr !214
  %71 = load i8, i8* %.reload92, align 1, !insn.addr !215
  %72 = sext i8 %71 to i32, !insn.addr !216
  %73 = call i32 @toupper(i32 %72), !insn.addr !217
  %74 = sext i32 %73 to i64, !insn.addr !217
  %75 = icmp slt i64 %70, %74, !insn.addr !218
  store i1 false, i1* %stack_var_-1076.0.shrunk.reg2mem, !insn.addr !218
  br i1 %75, label %dec_label_pc_1be4, label %dec_label_pc_1ba8, !insn.addr !218

dec_label_pc_1ba8:                                ; preds = %dec_label_pc_1b7a
  %76 = load i8, i8* %48, align 1, !insn.addr !219
  %77 = sext i8 %76 to i32, !insn.addr !220
  %78 = call i32 @toupper(i32 %77), !insn.addr !221
  %79 = zext i32 %78 to i64, !insn.addr !222
  %80 = load i8, i8* %55, align 1, !insn.addr !223
  %81 = sext i8 %80 to i32, !insn.addr !224
  %82 = call i32 @toupper(i32 %81), !insn.addr !225
  %83 = sext i32 %82 to i64, !insn.addr !225
  %84 = icmp sle i64 %79, %83, !insn.addr !226
  store i1 %84, i1* %stack_var_-1076.0.shrunk.reg2mem
  br label %dec_label_pc_1be4

dec_label_pc_1be4:                                ; preds = %dec_label_pc_1b36, %dec_label_pc_1ba8, %dec_label_pc_1b7a
  %stack_var_-1076.0.shrunk.reload = load i1, i1* %stack_var_-1076.0.shrunk.reg2mem
  %85 = add i64 %stack_var_-1088.120.reload, 3, !insn.addr !227
  %.pre49 = inttoptr i64 %85 to i8*, !insn.addr !190
  store i8* %.pre49, i8** %.pre-phi.reg2mem, !insn.addr !228
  store i64 %85, i64* %stack_var_-1088.1.be.reg2mem, !insn.addr !228
  store i1 %stack_var_-1076.0.shrunk.reload, i1* %stack_var_-1076.2.be.in.reg2mem, !insn.addr !228
  br label %dec_label_pc_1c5b.backedge, !insn.addr !228

dec_label_pc_1c5b.backedge:                       ; preds = %dec_label_pc_1bf7, %dec_label_pc_1c1b, %dec_label_pc_1be4
  %stack_var_-1076.2.be.in.reload = load i1, i1* %stack_var_-1076.2.be.in.reg2mem
  %stack_var_-1088.1.be.reload = load i64, i64* %stack_var_-1088.1.be.reg2mem
  %.pre-phi.reload = load i8*, i8** %.pre-phi.reg2mem
  %86 = load i8, i8* %.pre-phi.reload, align 1, !insn.addr !190
  %87 = icmp ne i8 %86, 0, !insn.addr !191
  %88 = icmp eq i1 %stack_var_-1076.2.be.in.reload, false, !insn.addr !229
  %or.cond = icmp eq i1 %88, %87
  store i8 %86, i8* %.reg2mem89, !insn.addr !192
  store i8* %.pre-phi.reload, i8** %.reg2mem91, !insn.addr !192
  store i64 %stack_var_-1088.1.be.reload, i64* %stack_var_-1088.120.reg2mem, !insn.addr !192
  br i1 %or.cond, label %dec_label_pc_1ab5, label %dec_label_pc_1c79, !insn.addr !192

dec_label_pc_1bee:                                ; preds = %dec_label_pc_1b17, %dec_label_pc_1aef, %dec_label_pc_1ad9
  br i1 %10, label %dec_label_pc_1c1b, label %dec_label_pc_1bf7, !insn.addr !230

dec_label_pc_1bf7:                                ; preds = %dec_label_pc_1bee
  %89 = load i8, i8* %48, align 1, !insn.addr !231
  %90 = icmp eq i8 %.reload90, %89, !insn.addr !232
  store i8* %.pre57, i8** %.pre-phi.reg2mem
  store i64 %.pre55, i64* %stack_var_-1088.1.be.reg2mem
  store i1 %90, i1* %stack_var_-1076.2.be.in.reg2mem
  br label %dec_label_pc_1c5b.backedge

dec_label_pc_1c1b:                                ; preds = %dec_label_pc_1bee
  %91 = sext i8 %.reload90 to i32, !insn.addr !233
  %92 = call i32 @toupper(i32 %91), !insn.addr !234
  %93 = load i8, i8* %48, align 1, !insn.addr !235
  %94 = sext i8 %93 to i32, !insn.addr !236
  %95 = call i32 @toupper(i32 %94), !insn.addr !237
  %96 = icmp eq i32 %92, %95, !insn.addr !238
  store i8* %.pre57, i8** %.pre-phi.reg2mem
  store i64 %.pre55, i64* %stack_var_-1088.1.be.reg2mem
  store i1 %96, i1* %stack_var_-1076.2.be.in.reg2mem
  br label %dec_label_pc_1c5b.backedge

dec_label_pc_1c79:                                ; preds = %dec_label_pc_1c5b.backedge
  %97 = icmp eq i1 %88, false, !insn.addr !239
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !239
  br i1 %97, label %dec_label_pc_1cb4.preheader, label %dec_label_pc_1d5b, !insn.addr !239

dec_label_pc_1cb4.preheader:                      ; preds = %dec_label_pc_1c79
  %98 = inttoptr i64 %stack_var_-1088.1.be.reload to i8*, !insn.addr !240
  %99 = load i8, i8* %98, align 1, !insn.addr !240
  %100 = icmp eq i8 %99, 0, !insn.addr !241
  %101 = icmp eq i1 %100, false, !insn.addr !242
  store i8 %99, i8* %.reg2mem93, !insn.addr !242
  store i64 %stack_var_-1088.1.be.reload, i64* %stack_var_-1088.227.reg2mem, !insn.addr !242
  store i64 %stack_var_-1088.1.be.reload, i64* %stack_var_-1088.2.lcssa.reg2mem, !insn.addr !242
  br i1 %101, label %dec_label_pc_1c8c, label %dec_label_pc_1cc5, !insn.addr !242

dec_label_pc_1c8c:                                ; preds = %dec_label_pc_1cb4.preheader, %dec_label_pc_1cac
  %stack_var_-1088.227.reload = load i64, i64* %stack_var_-1088.227.reg2mem
  %.reload94 = load i8, i8* %.reg2mem93
  %102 = icmp eq i8 %.reload94, 93, !insn.addr !243
  %.pre51 = add i64 %stack_var_-1088.227.reload, 1
  %.pre53 = inttoptr i64 %.pre51 to i8*
  %.pre80 = load i8, i8* %.pre53, align 1
  %103 = icmp eq i8 %.pre80, 93, !insn.addr !244
  %104 = icmp eq i1 %103, false, !insn.addr !245
  %or.cond84 = icmp eq i1 %102, %104
  store i64 %stack_var_-1088.227.reload, i64* %stack_var_-1088.2.lcssa.reg2mem, !insn.addr !246
  br i1 %or.cond84, label %dec_label_pc_1cc5, label %dec_label_pc_1cac, !insn.addr !246

dec_label_pc_1cac:                                ; preds = %dec_label_pc_1c8c
  %105 = icmp eq i8 %.pre80, 0, !insn.addr !241
  %106 = icmp eq i1 %105, false, !insn.addr !242
  store i8 %.pre80, i8* %.reg2mem93, !insn.addr !242
  store i64 %.pre51, i64* %stack_var_-1088.227.reg2mem, !insn.addr !242
  store i64 %.pre51, i64* %stack_var_-1088.2.lcssa.reg2mem, !insn.addr !242
  br i1 %106, label %dec_label_pc_1c8c, label %dec_label_pc_1cc5, !insn.addr !242

dec_label_pc_1cc5:                                ; preds = %dec_label_pc_1c8c, %dec_label_pc_1cac, %dec_label_pc_1cb4.preheader
  %stack_var_-1088.2.lcssa.reload = load i64, i64* %stack_var_-1088.2.lcssa.reg2mem
  %107 = add i64 %stack_var_-1088.2.lcssa.reload, 1, !insn.addr !247
  %108 = add i64 %stack_var_-1096.0.ph32.reload, 1, !insn.addr !248
  store i64 %107, i64* %stack_var_-1088.3.ph.be.reg2mem, !insn.addr !249
  store i64 %108, i64* %stack_var_-1096.0.ph.be.reg2mem, !insn.addr !249
  br label %dec_label_pc_1d44.outer.backedge, !insn.addr !249

dec_label_pc_1cd7:                                ; preds = %dec_label_pc_1a8c
  br i1 %10, label %dec_label_pc_1cff, label %dec_label_pc_1ce0, !insn.addr !250

dec_label_pc_1ce0:                                ; preds = %dec_label_pc_1cd7
  %109 = inttoptr i64 %stack_var_-1096.0.ph32.reload to i8*, !insn.addr !251
  %110 = load i8, i8* %109, align 1, !insn.addr !251
  %111 = icmp eq i8 %41, %110, !insn.addr !252
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !253
  br i1 %111, label %dec_label_pc_1d34, label %dec_label_pc_1d5b, !insn.addr !253

dec_label_pc_1cff:                                ; preds = %dec_label_pc_1cd7
  %112 = sext i8 %41 to i32, !insn.addr !254
  %113 = call i32 @toupper(i32 %112), !insn.addr !255
  %114 = inttoptr i64 %stack_var_-1096.0.ph32.reload to i8*, !insn.addr !256
  %115 = load i8, i8* %114, align 1, !insn.addr !256
  %116 = sext i8 %115 to i32, !insn.addr !257
  %117 = call i32 @toupper(i32 %116), !insn.addr !258
  %118 = icmp eq i32 %113, %117, !insn.addr !259
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !260
  br i1 %118, label %dec_label_pc_1d34, label %dec_label_pc_1d5b, !insn.addr !260

dec_label_pc_1d34:                                ; preds = %dec_label_pc_1cff, %dec_label_pc_1ce0
  %119 = add i64 %stack_var_-1088.318.reload, 1, !insn.addr !261
  %120 = add i64 %stack_var_-1096.0.ph32.reload, 1, !insn.addr !262
  store i64 %119, i64* %stack_var_-1088.3.ph.be.reg2mem, !insn.addr !262
  store i64 %120, i64* %stack_var_-1096.0.ph.be.reg2mem, !insn.addr !262
  br label %dec_label_pc_1d44.outer.backedge, !insn.addr !262

dec_label_pc_1d44.outer.backedge:                 ; preds = %dec_label_pc_1d34, %dec_label_pc_1cc5, %dec_label_pc_1a4a, %dec_label_pc_1a17
  %stack_var_-1096.0.ph.be.reload = load i64, i64* %stack_var_-1096.0.ph.be.reg2mem
  %stack_var_-1088.3.ph.be.reload = load i64, i64* %stack_var_-1088.3.ph.be.reg2mem
  %121 = inttoptr i64 %stack_var_-1088.3.ph.be.reload to i8*, !insn.addr !156
  %122 = load i8, i8* %121, align 1, !insn.addr !156
  %123 = icmp eq i8 %122, 0, !insn.addr !157
  %124 = icmp eq i1 %123, false, !insn.addr !158
  store i8 %122, i8* %.reg2mem95, !insn.addr !158
  store i8* %121, i8** %.reg2mem97, !insn.addr !158
  store i64 %stack_var_-1096.0.ph.be.reload, i64* %stack_var_-1096.0.ph32.reg2mem, !insn.addr !158
  store i64 %stack_var_-1088.3.ph.be.reload, i64* %stack_var_-1088.3.ph31.reg2mem, !insn.addr !158
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !158
  br i1 %124, label %dec_label_pc_1943.lr.ph, label %dec_label_pc_1d5b, !insn.addr !158

dec_label_pc_1943.lr.ph:                          ; preds = %dec_label_pc_1943.lr.ph.lr.ph, %dec_label_pc_1d44.outer.backedge
  %stack_var_-1088.3.ph31.reload = load i64, i64* %stack_var_-1088.3.ph31.reg2mem
  %stack_var_-1096.0.ph32.reload = load i64, i64* %stack_var_-1096.0.ph32.reg2mem
  %.reload98 = load i8*, i8** %.reg2mem97
  %.reload96 = load i8, i8* %.reg2mem95
  store i8 %.reload96, i8* %.reg2mem
  store i8* %.reload98, i8** %.reg2mem85
  store i64 %stack_var_-1088.3.ph31.reload, i64* %stack_var_-1088.318.reg2mem
  br label %dec_label_pc_1943

dec_label_pc_1d5b:                                ; preds = %dec_label_pc_1ab5, %dec_label_pc_1a9e, %dec_label_pc_1cff, %dec_label_pc_1ce0, %dec_label_pc_1c79, %dec_label_pc_19dd, %dec_label_pc_1d44.outer.backedge, %dec_label_pc_1d44.backedge, %dec_label_pc_190b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %125 = call i64 @__readfsqword(i64 40), !insn.addr !263
  %126 = icmp eq i64 %0, %125, !insn.addr !263
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !264
  br i1 %126, label %dec_label_pc_1d6f, label %dec_label_pc_1d6a, !insn.addr !264

dec_label_pc_1d6a:                                ; preds = %dec_label_pc_1d5b
  call void @__stack_chk_fail(), !insn.addr !265
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !265
  br label %dec_label_pc_1d6f, !insn.addr !265

dec_label_pc_1d6f:                                ; preds = %dec_label_pc_1d6a, %dec_label_pc_1d5b
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !266

; uselistorder directives
  uselistorder i64 %stack_var_-1096.0.ph32.reload, { 4, 3, 2, 5, 1, 0, 6 }
  uselistorder i1 %88, { 1, 0 }
  uselistorder i8* %.pre-phi.reload, { 1, 0 }
  uselistorder i8 %65, { 2, 0, 1 }
  uselistorder i8* %.pre57, { 1, 0, 2 }
  uselistorder i64 %.pre55, { 1, 0, 2 }
  uselistorder i8 %.reload90, { 3, 2, 1, 0 }
  uselistorder i64 %stack_var_-1088.120.reload, { 2, 0, 1, 3 }
  uselistorder i8 %.reload88, { 1, 0 }
  uselistorder i64 %stack_var_-1088.0, { 0, 1, 3, 2 }
  uselistorder i64 %stack_var_-1088.318.reload, { 4, 3, 1, 2, 0 }
  uselistorder i32 %8, { 1, 0 }
  uselistorder i8* %stack_var_-1064, { 2, 0, 1 }
  uselistorder i8* %.reg2mem, { 2, 1, 0 }
  uselistorder i8** %.reg2mem85, { 2, 0, 1 }
  uselistorder i64* %stack_var_-1088.318.reg2mem, { 2, 1, 0 }
  uselistorder i64* %stack_var_-1088.0.in.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i8** %.pre-phi50.reg2mem, { 1, 0, 2 }
  uselistorder i8* %.reg2mem87, { 1, 0, 2 }
  uselistorder i64* %stack_var_-1088.3.be.reg2mem, { 1, 0, 2 }
  uselistorder i8* %.reg2mem89, { 1, 0, 2 }
  uselistorder i8** %.reg2mem91, { 1, 0, 2 }
  uselistorder i64* %stack_var_-1088.120.reg2mem, { 1, 0, 2 }
  uselistorder i1* %stack_var_-1076.0.shrunk.reg2mem, { 0, 2, 3, 1 }
  uselistorder i8** %.pre-phi.reg2mem, { 2, 1, 0, 3 }
  uselistorder i64* %stack_var_-1088.1.be.reg2mem, { 2, 1, 0, 3 }
  uselistorder i1* %stack_var_-1076.2.be.in.reg2mem, { 2, 1, 0, 3 }
  uselistorder i8* %.reg2mem93, { 2, 0, 1 }
  uselistorder i64* %stack_var_-1088.227.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-1088.2.lcssa.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 6, 5, 4, 1, 7, 3, 8, 9 }
  uselistorder i32 (i32)* @toupper, { 9, 6, 5, 1, 0, 3, 2, 8, 7, 4, 10 }
  uselistorder i8 93, { 0, 5, 2, 3, 1, 4 }
  uselistorder i8 63, { 1, 0 }
  uselistorder label %dec_label_pc_1d5b, { 6, 2, 3, 4, 0, 1, 5, 7, 8 }
  uselistorder label %dec_label_pc_1943.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_1cc5, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1c8c, { 1, 0 }
  uselistorder label %dec_label_pc_1c5b.backedge, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1be4, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1ab5, { 1, 0 }
  uselistorder label %dec_label_pc_1d44.backedge, { 1, 0 }
  uselistorder label %dec_label_pc_19ad, { 1, 0 }
}

define i64 @FindQuakeFilesInZip(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1d75:
  %rax.0.reg2mem = alloca i64, !insn.addr !267
  %storemerge.reg2mem = alloca i64, !insn.addr !267
  %.reg2mem8 = alloca i64, !insn.addr !267
  %.reg2mem = alloca i64, !insn.addr !267
  %storemerge56.reg2mem = alloca i32, !insn.addr !267
  %0 = ptrtoint i64* %arg1 to i64
  %stack_var_-8384 = alloca i8*, align 8
  %stack_var_-8360 = alloca i64, align 8
  %stack_var_-8216 = alloca i64, align 8
  %stack_var_-8400 = alloca i8*, align 8
  %stack_var_-8408 = alloca i8*, align 8
  %stack_var_-8376 = alloca i64, align 8
  %stack_var_-8440 = alloca i64, align 8
  store i64 %arg2, i64* %stack_var_-8440, align 8, !insn.addr !268
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !269
  %2 = call i64 @unzOpen(i64 %0), !insn.addr !270
  %3 = call i64 @unzGetGlobalInfo(i64 %2, i64* nonnull %stack_var_-8376), !insn.addr !271
  %4 = trunc i64 %3 to i32, !insn.addr !272
  %5 = icmp eq i32 %4, 0, !insn.addr !273
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !274
  br i1 %5, label %dec_label_pc_1e01, label %dec_label_pc_2064, !insn.addr !274

dec_label_pc_1e01:                                ; preds = %dec_label_pc_1d75
  %6 = call i64 @unzGoToFirstFile(i64 %2), !insn.addr !275
  store i8* null, i8** %stack_var_-8408, align 8, !insn.addr !276
  store i8* null, i8** %stack_var_-8400, align 8, !insn.addr !277
  %7 = load i64, i64* %stack_var_-8376, align 8, !insn.addr !278
  %8 = icmp eq i64 %7, 0, !insn.addr !279
  store i64 0, i64* %.reg2mem8, !insn.addr !280
  br i1 %8, label %dec_label_pc_204e, label %dec_label_pc_1e35.lr.ph, !insn.addr !280

dec_label_pc_1e35.lr.ph:                          ; preds = %dec_label_pc_1e01
  %9 = ptrtoint i64* %stack_var_-8440 to i64, !insn.addr !281
  %10 = add i64 %9, -8, !insn.addr !282
  %11 = inttoptr i64 %10 to i64*, !insn.addr !282
  %12 = add i64 %9, -16, !insn.addr !283
  %13 = inttoptr i64 %12 to i64*, !insn.addr !283
  %14 = bitcast i64* %arg1 to i8*
  %15 = bitcast i64* %stack_var_-8216 to i8*
  %16 = inttoptr i64 %2 to i64*
  %17 = bitcast i8** %stack_var_-8408 to i64*
  %18 = bitcast i8** %stack_var_-8400 to i64*
  store i32 0, i32* %storemerge56.reg2mem
  br label %dec_label_pc_1e35

dec_label_pc_1e35:                                ; preds = %dec_label_pc_1e35.lr.ph, %dec_label_pc_201c
  %storemerge56.reload = load i32, i32* %storemerge56.reg2mem
  store i64 0, i64* %11, align 8, !insn.addr !282
  store i64 0, i64* %13, align 8, !insn.addr !283
  %19 = call i64 @unzGetCurrentFileInfo(i64 %2, i64* nonnull %stack_var_-8360, i64* nonnull %stack_var_-8216, i64 8192, i64 0, i64 0, i32 %storemerge56.reload, i64 ptrtoint (i32* @0 to i64)), !insn.addr !284
  %20 = trunc i64 %19 to i32, !insn.addr !285
  %21 = icmp eq i32 %20, 0, !insn.addr !286
  %22 = icmp eq i1 %21, false, !insn.addr !287
  br i1 %22, label %dec_label_pc_204e.loopexit, label %dec_label_pc_1e7e, !insn.addr !287

dec_label_pc_1e7e:                                ; preds = %dec_label_pc_1e35
  %23 = call i64 @ConvertPath(i64* nonnull %stack_var_-8216), !insn.addr !288
  %24 = load i64, i64* %stack_var_-8440, align 8, !insn.addr !289
  %25 = call i64 @FileFilter(i64 %24, i64* nonnull %stack_var_-8216, i64 0), !insn.addr !290
  %26 = trunc i64 %25 to i32, !insn.addr !291
  %27 = icmp eq i32 %26, 0, !insn.addr !291
  br i1 %27, label %dec_label_pc_201c, label %dec_label_pc_1eb3, !insn.addr !292

dec_label_pc_1eb3:                                ; preds = %dec_label_pc_1e7e
  %28 = call i64* @malloc(i32 24848), !insn.addr !293
  %29 = bitcast i64* %28 to i8*
  store i8* %29, i8** %stack_var_-8384, align 8, !insn.addr !294
  %30 = icmp eq i64* %28, null, !insn.addr !295
  %31 = icmp eq i1 %30, false, !insn.addr !296
  br i1 %31, label %dec_label_pc_1ee2, label %dec_label_pc_1ece, !insn.addr !296

dec_label_pc_1ece:                                ; preds = %dec_label_pc_1eb3
  %32 = ptrtoint i64* %stack_var_-8216 to i64, !insn.addr !297
  %33 = call i64 @Error(i64 ptrtoint ([14 x i8]* @global_var_5040 to i64), i64 %32, i64 0, i64 %32, i64 0, i64 0), !insn.addr !298
  unreachable, !insn.addr !298

dec_label_pc_1ee2:                                ; preds = %dec_label_pc_1eb3
  %34 = call i64* @memset(i64* %28, i32 0, i32 24848), !insn.addr !299
  %35 = call i8* @strcpy(i8* %29, i8* %14), !insn.addr !300
  %36 = ptrtoint i64* %28 to i64, !insn.addr !301
  %37 = add i64 %36, 8192, !insn.addr !302
  %38 = inttoptr i64 %37 to i8*, !insn.addr !303
  %39 = call i8* @strcpy(i8* %38, i8* %14), !insn.addr !303
  %40 = add i64 %36, 16384, !insn.addr !304
  %41 = inttoptr i64 %40 to i8*, !insn.addr !305
  %42 = call i8* @strcpy(i8* %41, i8* nonnull %15), !insn.addr !305
  %43 = add i64 %36, 24576, !insn.addr !306
  %44 = inttoptr i64 %43 to i32*, !insn.addr !306
  store i32 1, i32* %44, align 4, !insn.addr !306
  %45 = load i8*, i8** %stack_var_-8384, align 8
  %46 = ptrtoint i8* %45 to i64, !insn.addr !307
  %47 = add i64 %46, 24592, !insn.addr !308
  %48 = inttoptr i64 %47 to i64*, !insn.addr !309
  %49 = call i64* @memcpy(i64* %48, i64* %16, i32 248), !insn.addr !309
  %50 = add i64 %46, 24584, !insn.addr !310
  %51 = inttoptr i64 %50 to i32*, !insn.addr !310
  store i32 0, i32* %51, align 4, !insn.addr !310
  %52 = load i8*, i8** %stack_var_-8384, align 8, !insn.addr !311
  %53 = ptrtoint i8* %52 to i64, !insn.addr !311
  %54 = add i64 %53, 24588, !insn.addr !312
  %55 = inttoptr i64 %54 to i32*, !insn.addr !312
  %56 = call i64 @QuakeFileType(i64* nonnull %stack_var_-8216), !insn.addr !313
  %57 = load i8*, i8** %stack_var_-8384, align 8, !insn.addr !314
  %58 = ptrtoint i8* %57 to i64, !insn.addr !314
  %59 = trunc i64 %56 to i32, !insn.addr !315
  %60 = add i64 %58, 24580, !insn.addr !315
  %61 = inttoptr i64 %60 to i32*, !insn.addr !315
  store i32 %59, i32* %61, align 4, !insn.addr !315
  %62 = load i8*, i8** %stack_var_-8384, align 8, !insn.addr !316
  %63 = ptrtoint i8* %62 to i64, !insn.addr !316
  %64 = add i64 %63, 24840, !insn.addr !317
  %65 = inttoptr i64 %64 to i64*, !insn.addr !317
  store i64 0, i64* %65, align 8, !insn.addr !317
  %66 = load i8*, i8** %stack_var_-8400, align 8, !insn.addr !318
  %67 = icmp eq i8* %66, null, !insn.addr !318
  br i1 %67, label %dec_label_pc_2000, label %dec_label_pc_1fe9, !insn.addr !319

dec_label_pc_1fe9:                                ; preds = %dec_label_pc_1ee2
  %68 = ptrtoint i8* %66 to i64, !insn.addr !320
  %69 = load i8*, i8** %stack_var_-8384, align 8, !insn.addr !321
  %70 = ptrtoint i8* %69 to i64, !insn.addr !321
  %71 = add i64 %68, 24840, !insn.addr !322
  %72 = inttoptr i64 %71 to i64*, !insn.addr !322
  store i64 %70, i64* %72, align 8, !insn.addr !322
  %73 = load i8*, i8** %stack_var_-8384, align 8
  %74 = ptrtoint i8* %73 to i64
  store i64 %74, i64* %.reg2mem, !insn.addr !323
  br label %dec_label_pc_200e, !insn.addr !323

dec_label_pc_2000:                                ; preds = %dec_label_pc_1ee2
  %75 = load i8*, i8** %stack_var_-8384, align 8
  %76 = ptrtoint i8* %75 to i64
  store i64 %76, i64* %17, align 8
  store i64 %76, i64* %.reg2mem, !insn.addr !324
  br label %dec_label_pc_200e, !insn.addr !324

dec_label_pc_200e:                                ; preds = %dec_label_pc_2000, %dec_label_pc_1fe9
  %.reload = load i64, i64* %.reg2mem
  store i64 %.reload, i64* %18, align 8
  br label %dec_label_pc_201c, !insn.addr !325

dec_label_pc_201c:                                ; preds = %dec_label_pc_200e, %dec_label_pc_1e7e
  %77 = call i64 @unzGoToNextFile(i64 %2), !insn.addr !326
  %78 = add i32 %storemerge56.reload, 1, !insn.addr !327
  %79 = sext i32 %78 to i64, !insn.addr !328
  %80 = load i64, i64* %stack_var_-8376, align 8, !insn.addr !278
  %81 = icmp ugt i64 %80, %79, !insn.addr !279
  store i32 %78, i32* %storemerge56.reg2mem, !insn.addr !280
  br i1 %81, label %dec_label_pc_1e35, label %dec_label_pc_204e.loopexit, !insn.addr !280

dec_label_pc_204e.loopexit:                       ; preds = %dec_label_pc_1e35, %dec_label_pc_201c
  %.pre7 = load i8*, i8** %stack_var_-8408, align 8
  %phitmp = ptrtoint i8* %.pre7 to i64
  store i64 %phitmp, i64* %.reg2mem8
  br label %dec_label_pc_204e

dec_label_pc_204e:                                ; preds = %dec_label_pc_204e.loopexit, %dec_label_pc_1e01
  %.reload9 = load i64, i64* %.reg2mem8, !insn.addr !329
  %82 = call i64 @unzClose(i64 %2), !insn.addr !330
  store i64 %.reload9, i64* %storemerge.reg2mem, !insn.addr !329
  br label %dec_label_pc_2064, !insn.addr !329

dec_label_pc_2064:                                ; preds = %dec_label_pc_1d75, %dec_label_pc_204e
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %83 = call i64 @__readfsqword(i64 40), !insn.addr !331
  %84 = icmp eq i64 %1, %83, !insn.addr !331
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !332
  br i1 %84, label %dec_label_pc_2078, label %dec_label_pc_2073, !insn.addr !332

dec_label_pc_2073:                                ; preds = %dec_label_pc_2064
  call void @__stack_chk_fail(), !insn.addr !333
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !333
  br label %dec_label_pc_2078, !insn.addr !333

dec_label_pc_2078:                                ; preds = %dec_label_pc_2073, %dec_label_pc_2064
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !334

; uselistorder directives
  uselistorder i8* %14, { 1, 0 }
  uselistorder i64 %2, { 2, 1, 3, 0, 4, 5 }
  uselistorder i64* %stack_var_-8440, { 0, 2, 1 }
  uselistorder i64* %stack_var_-8376, { 2, 0, 1 }
  uselistorder i8** %stack_var_-8400, { 2, 0, 1 }
  uselistorder i64* %stack_var_-8216, { 1, 0, 3, 4, 5, 2 }
  uselistorder i8** %stack_var_-8384, { 0, 1, 7, 6, 5, 4, 3, 2 }
  uselistorder i32* %storemerge56.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem8, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_2064, { 1, 0 }
  uselistorder label %dec_label_pc_204e.loopexit, { 1, 0 }
  uselistorder label %dec_label_pc_1e35, { 1, 0 }
}

define i64 @FindQuakeFilesInPak(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_207a:
  %0 = alloca i64
  %1 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !335
  %rax.0.reg2mem = alloca i64, !insn.addr !335
  %stack_var_-96.022.reg2mem = alloca i64, !insn.addr !335
  %.reg2mem = alloca i64, !insn.addr !335
  %indvars.iv.reg2mem = alloca i64, !insn.addr !335
  %stack_var_-96.0.reg2mem = alloca i64, !insn.addr !335
  %stack_var_-104.0.reg2mem = alloca i32, !insn.addr !335
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !335
  %indvars.iv18.reg2mem = alloca i64, !insn.addr !335
  %rdx.0.reg2mem = alloca i64, !insn.addr !335
  %rcx.0.reg2mem = alloca i64, !insn.addr !335
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %4 = load i64, i64* %0
  %5 = ptrtoint i64* %arg1 to i64
  %stack_var_-56 = alloca i8*, align 8
  %6 = load i32, i32* %1
  %7 = load i32, i32* %1
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-80 = alloca i8*, align 8
  %stack_var_-88 = alloca i8*, align 8
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !336
  store i8* null, i8** %stack_var_-88, align 8, !insn.addr !337
  store i8* null, i8** %stack_var_-80, align 8, !insn.addr !338
  %9 = bitcast i64* %arg1 to i8*, !insn.addr !339
  %10 = call %_IO_FILE* @fopen(i8* %9, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_504e, i64 0, i64 0)), !insn.addr !339
  %11 = icmp eq %_IO_FILE* %10, null, !insn.addr !340
  %12 = icmp eq i1 %11, false, !insn.addr !341
  br i1 %12, label %dec_label_pc_20f4, label %dec_label_pc_20cf, !insn.addr !341

dec_label_pc_20cf:                                ; preds = %dec_label_pc_207a
  %13 = call i64 @Warning(i64 ptrtoint ([23 x i8]* @global_var_5051 to i64), i64 %5, i64 ptrtoint ([3 x i8]* @global_var_504e to i64), i64 %4, i64 %3, i64 %2), !insn.addr !342
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !343
  br label %dec_label_pc_262b, !insn.addr !343

dec_label_pc_20f4:                                ; preds = %dec_label_pc_207a
  %14 = ptrtoint %_IO_FILE* %10 to i64, !insn.addr !344
  %15 = call i32 @fread(i64* nonnull %stack_var_-44, i32 1, i32 12, %_IO_FILE* %10), !insn.addr !345
  %16 = icmp eq i32 %15, 12, !insn.addr !346
  %17 = icmp eq i1 %16, false, !insn.addr !347
  store i64 %14, i64* %rcx.0.reg2mem, !insn.addr !347
  store i64 12, i64* %rdx.0.reg2mem, !insn.addr !347
  br i1 %17, label %dec_label_pc_2150, label %dec_label_pc_2117, !insn.addr !347

dec_label_pc_2117:                                ; preds = %dec_label_pc_20f4
  %18 = load i64, i64* %stack_var_-44, align 8, !insn.addr !348
  %19 = trunc i64 %18 to i32, !insn.addr !348
  %20 = icmp ne i32 %19, 1262698832, !insn.addr !349
  %21 = icmp eq i32 %19, 1262571603, !insn.addr !350
  %22 = icmp eq i1 %21, false, !insn.addr !351
  %or.cond = icmp eq i1 %20, %22
  store i64 %14, i64* %rcx.0.reg2mem, !insn.addr !352
  store i64 12, i64* %rdx.0.reg2mem, !insn.addr !352
  br i1 %or.cond, label %dec_label_pc_2150, label %dec_label_pc_212b, !insn.addr !352

dec_label_pc_212b:                                ; preds = %dec_label_pc_2117
  %23 = zext i32 %7 to i64, !insn.addr !353
  %24 = call i64 @LittleLong(i64 %23), !insn.addr !354
  %sext = mul i64 %24, 4294967296
  %25 = ashr exact i64 %sext, 32, !insn.addr !355
  %26 = trunc i64 %25 to i32, !insn.addr !356
  %27 = call i32 @fseek(%_IO_FILE* %10, i32 %26, i32 0), !insn.addr !356
  %28 = icmp eq i32 %27, 0, !insn.addr !357
  store i64 %25, i64* %rcx.0.reg2mem, !insn.addr !358
  store i64 0, i64* %rdx.0.reg2mem, !insn.addr !358
  br i1 %28, label %dec_label_pc_2181, label %dec_label_pc_2150, !insn.addr !358

dec_label_pc_2150:                                ; preds = %dec_label_pc_2117, %dec_label_pc_212b, %dec_label_pc_20f4
  %rdx.0.reload = load i64, i64* %rdx.0.reg2mem
  %rcx.0.reload = load i64, i64* %rcx.0.reg2mem
  %29 = call i32 @fclose(%_IO_FILE* %10), !insn.addr !359
  %30 = call i64 @Warning(i64 ptrtoint ([20 x i8]* @global_var_5068 to i64), i64 %5, i64 %rdx.0.reload, i64 %rcx.0.reload, i64 %3, i64 %2), !insn.addr !360
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !361
  br label %dec_label_pc_262b, !insn.addr !361

dec_label_pc_2181:                                ; preds = %dec_label_pc_212b
  %31 = load i64, i64* %stack_var_-44, align 8, !insn.addr !362
  %32 = trunc i64 %31 to i32, !insn.addr !362
  %33 = icmp eq i32 %32, 1262698832, !insn.addr !363
  %34 = icmp eq i1 %33, false, !insn.addr !364
  %35 = zext i32 %6 to i64
  %36 = call i64 @LittleLong(i64 %35)
  %sext8 = mul i64 %36, 4294967296
  %37 = ashr exact i64 %sext8, 32
  br i1 %34, label %dec_label_pc_233e, label %dec_label_pc_218f, !insn.addr !364

dec_label_pc_218f:                                ; preds = %dec_label_pc_2181
  %38 = trunc i64 %37 to i32
  %39 = and i32 %38, -64, !insn.addr !365
  %40 = call i64* @malloc(i32 %39), !insn.addr !365
  %41 = icmp eq i64* %40, null, !insn.addr !366
  %42 = icmp eq i1 %41, false, !insn.addr !367
  br i1 %42, label %dec_label_pc_21d2, label %dec_label_pc_21be, !insn.addr !367

dec_label_pc_21be:                                ; preds = %dec_label_pc_218f
  %43 = call i64 @Error(i64 ptrtoint ([14 x i8]* @global_var_5040 to i64), i64 %25, i64 0, i64 %25, i64 %3, i64 %2), !insn.addr !368
  unreachable, !insn.addr !368

dec_label_pc_21d2:                                ; preds = %dec_label_pc_218f
  %44 = udiv i64 %37, 64, !insn.addr !369
  %45 = trunc i64 %44 to i32, !insn.addr !370
  %46 = call i32 @fread(i64* %40, i32 64, i32 %45, %_IO_FILE* %10), !insn.addr !371
  %47 = sext i32 %46 to i64, !insn.addr !371
  %48 = icmp eq i32 %46, %45, !insn.addr !372
  %49 = call i32 @fclose(%_IO_FILE* %10)
  br i1 %48, label %dec_label_pc_2237, label %dec_label_pc_21fa, !insn.addr !373

dec_label_pc_21fa:                                ; preds = %dec_label_pc_21d2
  call void @free(i64* %40), !insn.addr !374
  %50 = call i64 @Warning(i64 ptrtoint ([50 x i8]* @global_var_5080 to i64), i64 %5, i64 %47, i64 %14, i64 %3, i64 %2), !insn.addr !375
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !376
  br label %dec_label_pc_262b, !insn.addr !376

dec_label_pc_2237:                                ; preds = %dec_label_pc_21d2
  %.tr = trunc i64 %44 to i32
  %51 = mul i32 %.tr, 128, !insn.addr !377
  %52 = call i64* @malloc(i32 %51), !insn.addr !378
  %53 = icmp eq i64* %52, null, !insn.addr !379
  %54 = icmp eq i1 %53, false, !insn.addr !380
  br i1 %54, label %dec_label_pc_2321.preheader, label %dec_label_pc_225f, !insn.addr !380

dec_label_pc_2321.preheader:                      ; preds = %dec_label_pc_2237
  %55 = ptrtoint i64* %52 to i64, !insn.addr !378
  %56 = icmp sgt i32 %45, 0, !insn.addr !381
  br i1 %56, label %dec_label_pc_227f.preheader, label %dec_label_pc_232d, !insn.addr !381

dec_label_pc_227f.preheader:                      ; preds = %dec_label_pc_2321.preheader
  %57 = ptrtoint i64* %40 to i64, !insn.addr !365
  %wide.trip.count20 = and i64 %44, 4294967295
  store i64 0, i64* %indvars.iv18.reg2mem
  br label %dec_label_pc_227f

dec_label_pc_225f:                                ; preds = %dec_label_pc_2237
  %58 = call i64 @Error(i64 ptrtoint ([14 x i8]* @global_var_5040 to i64), i64 64, i64 %47, i64 %14, i64 %3, i64 %2), !insn.addr !382
  unreachable, !insn.addr !382

dec_label_pc_227f:                                ; preds = %dec_label_pc_227f.preheader, %dec_label_pc_227f
  %indvars.iv18.reload = load i64, i64* %indvars.iv18.reg2mem
  %59 = mul i64 %indvars.iv18.reload, 64, !insn.addr !383
  %60 = add i64 %59, %57, !insn.addr !384
  %61 = mul i64 %indvars.iv18.reload, 128, !insn.addr !385
  %62 = add i64 %61, %55, !insn.addr !386
  %63 = inttoptr i64 %62 to i8*, !insn.addr !387
  %64 = inttoptr i64 %60 to i8*, !insn.addr !387
  %65 = call i8* @strcpy(i8* %63, i8* %64), !insn.addr !387
  %66 = add i64 %60, 56, !insn.addr !388
  %67 = inttoptr i64 %66 to i32*, !insn.addr !388
  %68 = load i32, i32* %67, align 4, !insn.addr !388
  %69 = zext i32 %68 to i64, !insn.addr !389
  %70 = call i64 @LittleLong(i64 %69), !insn.addr !390
  %71 = trunc i64 %70 to i32, !insn.addr !391
  %72 = add i64 %62, 120, !insn.addr !391
  %73 = inttoptr i64 %72 to i32*, !insn.addr !391
  store i32 %71, i32* %73, align 4, !insn.addr !391
  %74 = add i64 %60, 60, !insn.addr !392
  %75 = inttoptr i64 %74 to i32*, !insn.addr !392
  %76 = load i32, i32* %75, align 4, !insn.addr !392
  %77 = zext i32 %76 to i64, !insn.addr !393
  %78 = call i64 @LittleLong(i64 %77), !insn.addr !394
  %79 = trunc i64 %78 to i32, !insn.addr !395
  %80 = add i64 %62, 124, !insn.addr !395
  %81 = inttoptr i64 %80 to i32*, !insn.addr !395
  store i32 %79, i32* %81, align 4, !insn.addr !395
  %indvars.iv.next19 = add nuw nsw i64 %indvars.iv18.reload, 1
  %exitcond21 = icmp eq i64 %indvars.iv.next19, %wide.trip.count20
  store i64 %indvars.iv.next19, i64* %indvars.iv18.reg2mem, !insn.addr !381
  br i1 %exitcond21, label %dec_label_pc_232d, label %dec_label_pc_227f, !insn.addr !381

dec_label_pc_232d:                                ; preds = %dec_label_pc_227f, %dec_label_pc_2321.preheader
  call void @free(i64* %40), !insn.addr !396
  store i32 %45, i32* %stack_var_-104.0.reg2mem, !insn.addr !397
  store i64 %55, i64* %stack_var_-96.0.reg2mem, !insn.addr !397
  br label %dec_label_pc_2471, !insn.addr !397

dec_label_pc_233e:                                ; preds = %dec_label_pc_2181
  %82 = trunc i64 %37 to i32
  %83 = and i32 %82, -128, !insn.addr !398
  %84 = call i64* @malloc(i32 %83), !insn.addr !398
  %85 = icmp eq i64* %84, null, !insn.addr !399
  %86 = icmp eq i1 %85, false, !insn.addr !400
  br i1 %86, label %dec_label_pc_2381, label %dec_label_pc_236d, !insn.addr !400

dec_label_pc_236d:                                ; preds = %dec_label_pc_233e
  %87 = call i64 @Error(i64 ptrtoint ([14 x i8]* @global_var_5040 to i64), i64 %25, i64 0, i64 %25, i64 %3, i64 %2), !insn.addr !401
  unreachable, !insn.addr !401

dec_label_pc_2381:                                ; preds = %dec_label_pc_233e
  %88 = udiv i64 %37, 128, !insn.addr !402
  %89 = trunc i64 %88 to i32, !insn.addr !403
  %90 = call i32 @fread(i64* %84, i32 128, i32 %89, %_IO_FILE* %10), !insn.addr !404
  %91 = icmp eq i32 %90, %89, !insn.addr !405
  %92 = call i32 @fclose(%_IO_FILE* %10)
  br i1 %91, label %dec_label_pc_2469.preheader, label %dec_label_pc_23a9, !insn.addr !406

dec_label_pc_2469.preheader:                      ; preds = %dec_label_pc_2381
  %93 = ptrtoint i64* %84 to i64, !insn.addr !398
  %94 = icmp sgt i32 %89, 0, !insn.addr !407
  store i64 %93, i64* %stack_var_-96.022.reg2mem, !insn.addr !407
  br i1 %94, label %dec_label_pc_23fb.preheader, label %dec_label_pc_261b, !insn.addr !407

dec_label_pc_23fb.preheader:                      ; preds = %dec_label_pc_2469.preheader
  %wide.trip.count = and i64 %88, 4294967295
  store i64 0, i64* %indvars.iv16.reg2mem
  br label %dec_label_pc_23fb

dec_label_pc_23a9:                                ; preds = %dec_label_pc_2381
  %95 = sext i32 %90 to i64, !insn.addr !404
  call void @free(i64* %84), !insn.addr !408
  %96 = call i64 @Warning(i64 ptrtoint ([48 x i8]* @global_var_50b8 to i64), i64 %5, i64 %95, i64 %14, i64 %3, i64 %2), !insn.addr !409
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !410
  br label %dec_label_pc_262b, !insn.addr !410

dec_label_pc_23fb:                                ; preds = %dec_label_pc_23fb.preheader, %dec_label_pc_23fb
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  %97 = mul i64 %indvars.iv16.reload, 128, !insn.addr !411
  %98 = add i64 %97, %93, !insn.addr !412
  %99 = add i64 %98, 120, !insn.addr !413
  %100 = inttoptr i64 %99 to i32*, !insn.addr !413
  %101 = load i32, i32* %100, align 4, !insn.addr !413
  %102 = zext i32 %101 to i64, !insn.addr !414
  %103 = call i64 @LittleLong(i64 %102), !insn.addr !415
  %104 = trunc i64 %103 to i32, !insn.addr !416
  store i32 %104, i32* %100, align 4, !insn.addr !416
  %105 = add i64 %98, 124, !insn.addr !417
  %106 = inttoptr i64 %105 to i32*, !insn.addr !417
  %107 = load i32, i32* %106, align 4, !insn.addr !417
  %108 = zext i32 %107 to i64, !insn.addr !418
  %109 = call i64 @LittleLong(i64 %108), !insn.addr !419
  %110 = trunc i64 %109 to i32, !insn.addr !420
  store i32 %110, i32* %106, align 4, !insn.addr !420
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next17, %wide.trip.count
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !407
  store i32 %89, i32* %stack_var_-104.0.reg2mem, !insn.addr !407
  store i64 %93, i64* %stack_var_-96.0.reg2mem, !insn.addr !407
  br i1 %exitcond, label %dec_label_pc_2471, label %dec_label_pc_23fb, !insn.addr !407

dec_label_pc_2471:                                ; preds = %dec_label_pc_23fb, %dec_label_pc_232d
  %stack_var_-96.0.reload = load i64, i64* %stack_var_-96.0.reg2mem
  %stack_var_-104.0.reload = load i32, i32* %stack_var_-104.0.reg2mem
  %111 = icmp sgt i32 %stack_var_-104.0.reload, 0, !insn.addr !421
  store i64 %stack_var_-96.0.reload, i64* %stack_var_-96.022.reg2mem, !insn.addr !421
  br i1 %111, label %dec_label_pc_247d.lr.ph, label %dec_label_pc_261b, !insn.addr !421

dec_label_pc_247d.lr.ph:                          ; preds = %dec_label_pc_2471
  %112 = bitcast i8** %stack_var_-88 to i64*
  %113 = bitcast i8** %stack_var_-80 to i64*
  %114 = sext i32 %stack_var_-104.0.reload to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_247d

dec_label_pc_247d:                                ; preds = %dec_label_pc_247d.lr.ph, %dec_label_pc_260b
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %115 = mul i64 %indvars.iv.reload, 128, !insn.addr !422
  %116 = add i64 %115, %stack_var_-96.0.reload, !insn.addr !423
  %117 = inttoptr i64 %116 to i64*, !insn.addr !424
  %118 = call i64 @ConvertPath(i64* %117), !insn.addr !424
  %119 = call i64 @FileFilter(i64 %arg2, i64* %117, i64 0), !insn.addr !425
  %120 = trunc i64 %119 to i32, !insn.addr !426
  %121 = icmp eq i32 %120, 0, !insn.addr !426
  br i1 %121, label %dec_label_pc_260b, label %dec_label_pc_24ca, !insn.addr !427

dec_label_pc_24ca:                                ; preds = %dec_label_pc_247d
  %122 = call i64* @malloc(i32 24848), !insn.addr !428
  %123 = bitcast i64* %122 to i8*
  store i8* %123, i8** %stack_var_-56, align 8, !insn.addr !429
  %124 = icmp eq i64* %122, null, !insn.addr !430
  %125 = icmp eq i1 %124, false, !insn.addr !431
  br i1 %125, label %dec_label_pc_24f3, label %dec_label_pc_24df, !insn.addr !431

dec_label_pc_24df:                                ; preds = %dec_label_pc_24ca
  %126 = call i64 @Error(i64 ptrtoint ([14 x i8]* @global_var_5040 to i64), i64 %116, i64 0, i64 %116, i64 %3, i64 %2), !insn.addr !432
  unreachable, !insn.addr !432

dec_label_pc_24f3:                                ; preds = %dec_label_pc_24ca
  %127 = call i64* @memset(i64* %122, i32 0, i32 24848), !insn.addr !433
  %128 = call i8* @strcpy(i8* %123, i8* %9), !insn.addr !434
  %129 = ptrtoint i64* %122 to i64, !insn.addr !435
  %130 = add i64 %129, 8192, !insn.addr !436
  %131 = inttoptr i64 %130 to i8*, !insn.addr !437
  %132 = call i8* @strcpy(i8* %131, i8* %9), !insn.addr !437
  %133 = add i64 %129, 16384, !insn.addr !438
  %134 = inttoptr i64 %133 to i8*, !insn.addr !439
  %135 = inttoptr i64 %116 to i8*, !insn.addr !439
  %136 = call i8* @strcpy(i8* %134, i8* %135), !insn.addr !439
  %137 = add i64 %129, 24576, !insn.addr !440
  %138 = inttoptr i64 %137 to i32*, !insn.addr !440
  store i32 0, i32* %138, align 4, !insn.addr !440
  %139 = add i64 %116, 120, !insn.addr !441
  %140 = inttoptr i64 %139 to i32*, !insn.addr !441
  %141 = load i32, i32* %140, align 4, !insn.addr !441
  %142 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !442
  %143 = ptrtoint i8* %142 to i64, !insn.addr !442
  %144 = add i64 %143, 24584, !insn.addr !443
  %145 = inttoptr i64 %144 to i32*, !insn.addr !443
  store i32 %141, i32* %145, align 4, !insn.addr !443
  %146 = add i64 %116, 124, !insn.addr !444
  %147 = inttoptr i64 %146 to i32*, !insn.addr !444
  %148 = load i32, i32* %147, align 4, !insn.addr !444
  %149 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !445
  %150 = ptrtoint i8* %149 to i64, !insn.addr !445
  %151 = add i64 %150, 24588, !insn.addr !446
  %152 = inttoptr i64 %151 to i32*, !insn.addr !446
  store i32 %148, i32* %152, align 4, !insn.addr !446
  %153 = call i64 @QuakeFileType(i64* %117), !insn.addr !447
  %154 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !448
  %155 = ptrtoint i8* %154 to i64, !insn.addr !448
  %156 = trunc i64 %153 to i32, !insn.addr !449
  %157 = add i64 %155, 24580, !insn.addr !449
  %158 = inttoptr i64 %157 to i32*, !insn.addr !449
  store i32 %156, i32* %158, align 4, !insn.addr !449
  %159 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !450
  %160 = ptrtoint i8* %159 to i64, !insn.addr !450
  %161 = add i64 %160, 24840, !insn.addr !451
  %162 = inttoptr i64 %161 to i64*, !insn.addr !451
  store i64 0, i64* %162, align 8, !insn.addr !451
  %163 = load i8*, i8** %stack_var_-80, align 8, !insn.addr !452
  %164 = icmp eq i8* %163, null, !insn.addr !452
  br i1 %164, label %dec_label_pc_25fb, label %dec_label_pc_25ea, !insn.addr !453

dec_label_pc_25ea:                                ; preds = %dec_label_pc_24f3
  %165 = ptrtoint i8* %163 to i64, !insn.addr !454
  %166 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !455
  %167 = ptrtoint i8* %166 to i64, !insn.addr !455
  %168 = add i64 %165, 24840, !insn.addr !456
  %169 = inttoptr i64 %168 to i64*, !insn.addr !456
  store i64 %167, i64* %169, align 8, !insn.addr !456
  %170 = load i8*, i8** %stack_var_-56, align 8
  %171 = ptrtoint i8* %170 to i64
  store i64 %171, i64* %.reg2mem, !insn.addr !457
  br label %dec_label_pc_2603, !insn.addr !457

dec_label_pc_25fb:                                ; preds = %dec_label_pc_24f3
  %172 = load i8*, i8** %stack_var_-56, align 8
  %173 = ptrtoint i8* %172 to i64
  store i64 %173, i64* %112, align 8
  store i64 %173, i64* %.reg2mem, !insn.addr !458
  br label %dec_label_pc_2603, !insn.addr !458

dec_label_pc_2603:                                ; preds = %dec_label_pc_25fb, %dec_label_pc_25ea
  %.reload = load i64, i64* %.reg2mem
  store i64 %.reload, i64* %113, align 8
  br label %dec_label_pc_260b, !insn.addr !459

dec_label_pc_260b:                                ; preds = %dec_label_pc_2603, %dec_label_pc_247d
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %174 = icmp slt i64 %indvars.iv.next, %114, !insn.addr !421
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !421
  store i64 %stack_var_-96.0.reload, i64* %stack_var_-96.022.reg2mem, !insn.addr !421
  br i1 %174, label %dec_label_pc_247d, label %dec_label_pc_261b, !insn.addr !421

dec_label_pc_261b:                                ; preds = %dec_label_pc_260b, %dec_label_pc_2469.preheader, %dec_label_pc_2471
  %stack_var_-96.022.reload = load i64, i64* %stack_var_-96.022.reg2mem
  %175 = inttoptr i64 %stack_var_-96.022.reload to i64*, !insn.addr !460
  call void @free(i64* %175), !insn.addr !460
  %176 = load i8*, i8** %stack_var_-88, align 8, !insn.addr !461
  %177 = ptrtoint i8* %176 to i64, !insn.addr !461
  store i64 %177, i64* %rax.0.reg2mem, !insn.addr !461
  br label %dec_label_pc_262b, !insn.addr !461

dec_label_pc_262b:                                ; preds = %dec_label_pc_261b, %dec_label_pc_23a9, %dec_label_pc_21fa, %dec_label_pc_2150, %dec_label_pc_20cf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %178 = call i64 @__readfsqword(i64 40), !insn.addr !462
  %179 = icmp eq i64 %8, %178, !insn.addr !462
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !463
  br i1 %179, label %dec_label_pc_263f, label %dec_label_pc_263a, !insn.addr !463

dec_label_pc_263a:                                ; preds = %dec_label_pc_262b
  call void @__stack_chk_fail(), !insn.addr !464
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !464
  br label %dec_label_pc_263f, !insn.addr !464

dec_label_pc_263f:                                ; preds = %dec_label_pc_263a, %dec_label_pc_262b
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !465

; uselistorder directives
  uselistorder i64 %116, { 2, 3, 4, 1, 0, 5 }
  uselistorder i32 %stack_var_-104.0.reload, { 1, 0 }
  uselistorder i64 %stack_var_-96.0.reload, { 0, 2, 1 }
  uselistorder i64 %93, { 1, 2, 0 }
  uselistorder i32 %90, { 1, 0 }
  uselistorder i64 %88, { 1, 0 }
  uselistorder i64* %84, { 0, 3, 1, 2 }
  uselistorder i64 %indvars.iv18.reload, { 0, 2, 1 }
  uselistorder i64* %52, { 1, 0 }
  uselistorder i64 %47, { 1, 0 }
  uselistorder i64 %44, { 2, 0, 1 }
  uselistorder i64* %40, { 0, 4, 1, 2, 3 }
  uselistorder i64 %37, { 0, 3, 1, 2 }
  uselistorder i64 %25, { 3, 4, 1, 2, 0, 5 }
  uselistorder i64 %14, { 4, 2, 3, 0, 1 }
  uselistorder %_IO_FILE* %10, { 2, 3, 0, 1, 5, 4, 7, 6, 8 }
  uselistorder i8** %stack_var_-88, { 2, 0, 1 }
  uselistorder i8** %stack_var_-80, { 2, 0, 1 }
  uselistorder i64* %stack_var_-44, { 1, 2, 0 }
  uselistorder i8** %stack_var_-56, { 0, 1, 7, 6, 5, 4, 3, 2 }
  uselistorder i64 %5, { 2, 1, 3, 0 }
  uselistorder i64 %3, { 3, 7, 2, 1, 6, 0, 5, 4 }
  uselistorder i64 %2, { 3, 7, 2, 1, 6, 0, 5, 4 }
  uselistorder i64* %rcx.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %rdx.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64* %indvars.iv18.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv16.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-96.022.reg2mem, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 5, 1 }
  uselistorder i32* %1, { 1, 0 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 (i64, i64*, i64)* @FileFilter, { 1, 0 }
  uselistorder i64 (i64)* @LittleLong, { 5, 4, 2, 1, 3, 0 }
  uselistorder i64 (i64, i64, i64, i64, i64, i64)* @Warning, { 3, 2, 1, 0 }
  uselistorder [3 x i8]* @global_var_504e, { 1, 0 }
  uselistorder label %dec_label_pc_261b, { 0, 2, 1 }
  uselistorder label %dec_label_pc_247d, { 1, 0 }
  uselistorder label %dec_label_pc_23fb, { 1, 0 }
  uselistorder label %dec_label_pc_227f, { 1, 0 }
  uselistorder label %dec_label_pc_2150, { 1, 0, 2 }
}

define i64 @FindQuakeFilesWithPakFilter(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_2645:
  %0 = alloca i64
  %1 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.6.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.5.lcssa.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.4.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16656.27.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.58.reg2mem = alloca i64, !insn.addr !466
  %storemerge49.reg2mem = alloca i32, !insn.addr !466
  %.reg2mem18 = alloca i64, !insn.addr !466
  %stack_var_-16664.3.lcssa.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.2.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16656.0.reg2mem = alloca i64, !insn.addr !466
  %storemerge2.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.1.reg2mem = alloca i64, !insn.addr !466
  %storemerge3.reg2mem = alloca i64, !insn.addr !466
  %storemerge1.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.0.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16656.110.reg2mem = alloca i64, !insn.addr !466
  %stack_var_-16664.311.reg2mem = alloca i64, !insn.addr !466
  %storemerge12.reg2mem = alloca i32, !insn.addr !466
  %.reg2mem = alloca i64, !insn.addr !466
  %rsp.0.reg2mem = alloca i64, !insn.addr !466
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %stack_var_-8216 = alloca i64, align 8
  %4 = load i32, i32* %1
  %stack_var_-16552 = alloca i64, align 8
  %stack_var_-16408 = alloca i64, align 8
  %5 = load i64, i64* %0
  %stack_var_-16632 = alloca i64, align 8
  %stack_var_-16392 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %6 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !467
  %7 = ptrtoint i64* %stack_var_-16392 to i64, !insn.addr !468
  store i64 %6, i64* %rsp.0.reg2mem, !insn.addr !468
  br label %dec_label_pc_2655, !insn.addr !468

dec_label_pc_2655:                                ; preds = %dec_label_pc_2655, %dec_label_pc_2645
  %rsp.0.reload = load i64, i64* %rsp.0.reg2mem
  %8 = add i64 %rsp.0.reload, -4096, !insn.addr !469
  %9 = icmp eq i64 %8, %7, !insn.addr !470
  %10 = icmp eq i1 %9, false, !insn.addr !471
  store i64 %8, i64* %rsp.0.reg2mem, !insn.addr !471
  br i1 %10, label %dec_label_pc_2655, label %dec_label_pc_2666, !insn.addr !471

dec_label_pc_2666:                                ; preds = %dec_label_pc_2655
  %11 = trunc i64 %arg1 to i8
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !472
  %13 = icmp eq i64 %arg1, 0, !insn.addr !473
  %14 = icmp eq i8 %11, 0, !insn.addr !474
  %or.cond = or i1 %13, %14
  br i1 %or.cond, label %dec_label_pc_2953, label %dec_label_pc_26c0, !insn.addr !475

dec_label_pc_26c0:                                ; preds = %dec_label_pc_2666
  %15 = inttoptr i64 %arg1 to i8*, !insn.addr !476
  %16 = bitcast i64* %stack_var_-16632 to %_TYPEDEF_glob_t*, !insn.addr !476
  %17 = call i32 @glob(i8* %15, i32 0, i32 (i8*, i32)* null, %_TYPEDEF_glob_t* nonnull %16), !insn.addr !476
  %18 = load i64, i64* %stack_var_-16632, align 8, !insn.addr !477
  %19 = icmp eq i64 %18, 0, !insn.addr !478
  store i64 0, i64* %stack_var_-16664.3.lcssa.reg2mem, !insn.addr !479
  br i1 %19, label %dec_label_pc_293f, label %dec_label_pc_26f2.lr.ph, !insn.addr !479

dec_label_pc_26f2.lr.ph:                          ; preds = %dec_label_pc_26c0
  %20 = ptrtoint i64* %arg2 to i64
  %21 = bitcast i64* %stack_var_-16408 to i8*, !insn.addr !480
  %22 = bitcast i64* %stack_var_-16552 to %stat*
  %23 = and i32 %4, 16384
  %24 = icmp eq i32 %23, 0
  %25 = bitcast i64* %stack_var_-8216 to i8*
  %26 = bitcast i64* %arg2 to i8*
  %27 = ptrtoint i64* %stack_var_-16408 to i64
  %28 = add i64 %27, -4
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge12.reg2mem
  store i64 0, i64* %stack_var_-16664.311.reg2mem
  store i64 0, i64* %stack_var_-16656.110.reg2mem
  br label %dec_label_pc_26f2

dec_label_pc_26f2:                                ; preds = %dec_label_pc_26f2.lr.ph, %dec_label_pc_291f
  %stack_var_-16656.110.reload = load i64, i64* %stack_var_-16656.110.reg2mem
  %stack_var_-16664.311.reload = load i64, i64* %stack_var_-16664.311.reg2mem
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %29 = mul i64 %.reload, 8, !insn.addr !481
  %30 = add i64 %29, %5, !insn.addr !482
  %31 = inttoptr i64 %30 to i64*, !insn.addr !483
  %32 = load i64, i64* %31, align 8, !insn.addr !483
  %33 = inttoptr i64 %32 to i8*, !insn.addr !480
  %34 = call i8* @strcpy(i8* nonnull %21, i8* %33), !insn.addr !480
  %35 = call i32 @stat(i8* nonnull %21, %stat* nonnull %22), !insn.addr !484
  br i1 %24, label %dec_label_pc_2817, label %dec_label_pc_274a, !insn.addr !485

dec_label_pc_274a:                                ; preds = %dec_label_pc_26f2
  %36 = call i8* @strcpy(i8* nonnull %25, i8* %15), !insn.addr !486
  %37 = call i64 @AppendPathSeperator(i64* nonnull %stack_var_-8216, i64 8192), !insn.addr !487
  %38 = call i8* @strcat(i8* nonnull %25, i8* %26), !insn.addr !488
  %39 = call i64 @FindQuakeFilesWithPakFilter(i64 0, i64* nonnull %stack_var_-8216), !insn.addr !489
  %40 = icmp eq i64 %stack_var_-16656.110.reload, 0, !insn.addr !490
  store i64 %39, i64* %stack_var_-16664.0.reg2mem, !insn.addr !491
  br i1 %40, label %dec_label_pc_27da, label %dec_label_pc_27b5, !insn.addr !491

dec_label_pc_27b5:                                ; preds = %dec_label_pc_274a
  %41 = add i64 %stack_var_-16656.110.reload, 24840, !insn.addr !492
  %42 = inttoptr i64 %41 to i64*, !insn.addr !492
  store i64 %39, i64* %42, align 8, !insn.addr !492
  store i64 %stack_var_-16664.311.reload, i64* %stack_var_-16664.0.reg2mem, !insn.addr !493
  br label %dec_label_pc_27da, !insn.addr !493

dec_label_pc_27da:                                ; preds = %dec_label_pc_274a, %dec_label_pc_27b5
  %stack_var_-16664.0.reload = load i64, i64* %stack_var_-16664.0.reg2mem
  store i64 %39, i64* %storemerge1.reg2mem, !insn.addr !494
  br label %dec_label_pc_27ff, !insn.addr !494

dec_label_pc_27ff:                                ; preds = %dec_label_pc_27ff, %dec_label_pc_27da
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %43 = add i64 %storemerge1.reload, 24840, !insn.addr !495
  %44 = inttoptr i64 %43 to i64*, !insn.addr !495
  %45 = load i64, i64* %44, align 8, !insn.addr !495
  %46 = icmp eq i64 %45, 0, !insn.addr !496
  %47 = icmp eq i1 %46, false, !insn.addr !497
  store i64 %45, i64* %storemerge1.reg2mem, !insn.addr !497
  store i64 %storemerge1.reload, i64* %stack_var_-16656.0.reg2mem, !insn.addr !497
  store i64 %stack_var_-16664.0.reload, i64* %stack_var_-16664.2.reg2mem, !insn.addr !497
  br i1 %47, label %dec_label_pc_27ff, label %dec_label_pc_291f, !insn.addr !497

dec_label_pc_2817:                                ; preds = %dec_label_pc_26f2
  %48 = call i64 @StringContains(i64 %27, i64* bitcast ([5 x i8]* @global_var_50e8 to i64*), i32 1), !insn.addr !498
  %49 = icmp eq i64 %48, 0, !insn.addr !499
  br i1 %49, label %dec_label_pc_288e, label %dec_label_pc_2846, !insn.addr !500

dec_label_pc_2846:                                ; preds = %dec_label_pc_2817
  %50 = call i32 @strlen(i8* nonnull %21), !insn.addr !501
  %51 = sext i32 %50 to i64, !insn.addr !501
  %52 = add i64 %28, %51, !insn.addr !502
  %53 = icmp eq i64 %48, %52, !insn.addr !503
  %54 = icmp eq i1 %53, false, !insn.addr !504
  br i1 %54, label %dec_label_pc_288e, label %dec_label_pc_286c, !insn.addr !504

dec_label_pc_286c:                                ; preds = %dec_label_pc_2846
  %55 = call i64 @FindQuakeFilesInZip(i64* nonnull %stack_var_-16408, i64 %20), !insn.addr !505
  store i64 %55, i64* %storemerge3.reg2mem, !insn.addr !506
  br label %dec_label_pc_28ae, !insn.addr !506

dec_label_pc_288e:                                ; preds = %dec_label_pc_2846, %dec_label_pc_2817
  %56 = call i64 @FindQuakeFilesInPak(i64* nonnull %stack_var_-16408, i64 %20), !insn.addr !507
  store i64 %56, i64* %storemerge3.reg2mem, !insn.addr !508
  br label %dec_label_pc_28ae, !insn.addr !508

dec_label_pc_28ae:                                ; preds = %dec_label_pc_288e, %dec_label_pc_286c
  %storemerge3.reload = load i64, i64* %storemerge3.reg2mem
  %57 = icmp eq i64 %storemerge3.reload, 0, !insn.addr !509
  store i64 %stack_var_-16656.110.reload, i64* %stack_var_-16656.0.reg2mem, !insn.addr !510
  store i64 %stack_var_-16664.311.reload, i64* %stack_var_-16664.2.reg2mem, !insn.addr !510
  br i1 %57, label %dec_label_pc_291f, label %dec_label_pc_28b8, !insn.addr !510

dec_label_pc_28b8:                                ; preds = %dec_label_pc_28ae
  %58 = icmp eq i64 %stack_var_-16656.110.reload, 0, !insn.addr !511
  store i64 %storemerge3.reload, i64* %stack_var_-16664.1.reg2mem, !insn.addr !512
  br i1 %58, label %dec_label_pc_28e7, label %dec_label_pc_28c2, !insn.addr !512

dec_label_pc_28c2:                                ; preds = %dec_label_pc_28b8
  %59 = add i64 %stack_var_-16656.110.reload, 24840, !insn.addr !513
  %60 = inttoptr i64 %59 to i64*, !insn.addr !513
  store i64 %storemerge3.reload, i64* %60, align 8, !insn.addr !513
  store i64 %stack_var_-16664.311.reload, i64* %stack_var_-16664.1.reg2mem, !insn.addr !514
  br label %dec_label_pc_28e7, !insn.addr !514

dec_label_pc_28e7:                                ; preds = %dec_label_pc_28b8, %dec_label_pc_28c2
  %stack_var_-16664.1.reload = load i64, i64* %stack_var_-16664.1.reg2mem
  store i64 %storemerge3.reload, i64* %storemerge2.reg2mem, !insn.addr !515
  br label %dec_label_pc_290c, !insn.addr !515

dec_label_pc_290c:                                ; preds = %dec_label_pc_290c, %dec_label_pc_28e7
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %61 = add i64 %storemerge2.reload, 24840, !insn.addr !516
  %62 = inttoptr i64 %61 to i64*, !insn.addr !516
  %63 = load i64, i64* %62, align 8, !insn.addr !516
  %64 = icmp eq i64 %63, 0, !insn.addr !517
  %65 = icmp eq i1 %64, false, !insn.addr !518
  store i64 %63, i64* %storemerge2.reg2mem, !insn.addr !518
  store i64 %storemerge2.reload, i64* %stack_var_-16656.0.reg2mem, !insn.addr !518
  store i64 %stack_var_-16664.1.reload, i64* %stack_var_-16664.2.reg2mem, !insn.addr !518
  br i1 %65, label %dec_label_pc_290c, label %dec_label_pc_291f, !insn.addr !518

dec_label_pc_291f:                                ; preds = %dec_label_pc_27ff, %dec_label_pc_290c, %dec_label_pc_28ae
  %stack_var_-16664.2.reload = load i64, i64* %stack_var_-16664.2.reg2mem
  %stack_var_-16656.0.reload = load i64, i64* %stack_var_-16656.0.reg2mem
  %66 = add i32 %storemerge12.reload, 1, !insn.addr !519
  %67 = sext i32 %66 to i64, !insn.addr !520
  %68 = load i64, i64* %stack_var_-16632, align 8, !insn.addr !477
  %69 = icmp ugt i64 %68, %67, !insn.addr !478
  store i64 %67, i64* %.reg2mem, !insn.addr !479
  store i32 %66, i32* %storemerge12.reg2mem, !insn.addr !479
  store i64 %stack_var_-16664.2.reload, i64* %stack_var_-16664.311.reg2mem, !insn.addr !479
  store i64 %stack_var_-16656.0.reload, i64* %stack_var_-16656.110.reg2mem, !insn.addr !479
  store i64 %stack_var_-16664.2.reload, i64* %stack_var_-16664.3.lcssa.reg2mem, !insn.addr !479
  br i1 %69, label %dec_label_pc_26f2, label %dec_label_pc_293f, !insn.addr !479

dec_label_pc_293f:                                ; preds = %dec_label_pc_291f, %dec_label_pc_26c0
  %stack_var_-16664.3.lcssa.reload = load i64, i64* %stack_var_-16664.3.lcssa.reg2mem
  call void @globfree(%_TYPEDEF_glob_t* nonnull %16), !insn.addr !521
  store i64 %stack_var_-16664.3.lcssa.reload, i64* %stack_var_-16664.6.reg2mem, !insn.addr !522
  br label %dec_label_pc_2aff, !insn.addr !522

dec_label_pc_2953:                                ; preds = %dec_label_pc_2666
  %70 = bitcast i64* %arg2 to i8*, !insn.addr !523
  %71 = bitcast i64* %stack_var_-16632 to %_TYPEDEF_glob_t*, !insn.addr !523
  %72 = call i32 @glob(i8* %70, i32 0, i32 (i8*, i32)* null, %_TYPEDEF_glob_t* nonnull %71), !insn.addr !523
  %73 = load i64, i64* %stack_var_-16632, align 8, !insn.addr !524
  %74 = icmp eq i64 %73, 0, !insn.addr !525
  store i64 0, i64* %stack_var_-16664.5.lcssa.reg2mem, !insn.addr !526
  br i1 %74, label %dec_label_pc_2af0, label %dec_label_pc_2985.lr.ph, !insn.addr !526

dec_label_pc_2985.lr.ph:                          ; preds = %dec_label_pc_2953
  %75 = ptrtoint i64* %stack_var_-16632 to i64, !insn.addr !527
  %76 = bitcast i64* %stack_var_-8216 to i8*, !insn.addr !528
  store i64 0, i64* %.reg2mem18
  store i32 0, i32* %storemerge49.reg2mem
  store i64 0, i64* %stack_var_-16664.58.reg2mem
  store i64 0, i64* %stack_var_-16656.27.reg2mem
  br label %dec_label_pc_2985

dec_label_pc_2985:                                ; preds = %dec_label_pc_2985.lr.ph, %dec_label_pc_2ac2
  %.reload19 = load i64, i64* %.reg2mem18
  %77 = mul i64 %.reload19, 8, !insn.addr !529
  %78 = add i64 %77, %5, !insn.addr !530
  %79 = inttoptr i64 %78 to i64*, !insn.addr !531
  %80 = load i64, i64* %79, align 8, !insn.addr !531
  %81 = inttoptr i64 %80 to i8*, !insn.addr !528
  %82 = call i8* @strcpy(i8* nonnull %76, i8* %81), !insn.addr !528
  %83 = call i64* @malloc(i32 24848), !insn.addr !532
  %84 = icmp eq i64* %83, null, !insn.addr !533
  %85 = icmp eq i1 %84, false, !insn.addr !534
  br i1 %85, label %dec_label_pc_29e0, label %dec_label_pc_29cc, !insn.addr !534

dec_label_pc_29cc:                                ; preds = %dec_label_pc_2985
  %86 = call i64 @Error(i64 ptrtoint ([14 x i8]* @global_var_5040 to i64), i64 %80, i64 %80, i64 %75, i64 %3, i64 %2), !insn.addr !535
  unreachable, !insn.addr !535

dec_label_pc_29e0:                                ; preds = %dec_label_pc_2985
  %stack_var_-16656.27.reload = load i64, i64* %stack_var_-16656.27.reg2mem
  %stack_var_-16664.58.reload = load i64, i64* %stack_var_-16664.58.reg2mem
  %storemerge49.reload = load i32, i32* %storemerge49.reg2mem
  %87 = ptrtoint i64* %83 to i64, !insn.addr !532
  %88 = call i64* @memset(i64* %83, i32 0, i32 24848), !insn.addr !536
  %89 = bitcast i64* %83 to i8*, !insn.addr !537
  store i8 0, i8* %89, align 1, !insn.addr !537
  %90 = add i64 %87, 8192, !insn.addr !538
  %91 = inttoptr i64 %90 to i8*, !insn.addr !539
  %92 = call i8* @strcpy(i8* %91, i8* nonnull %76), !insn.addr !539
  %93 = add i64 %87, 16384, !insn.addr !540
  %94 = inttoptr i64 %93 to i8*, !insn.addr !541
  %95 = call i8* @strcpy(i8* %94, i8* nonnull %76), !insn.addr !541
  %96 = add i64 %87, 24584, !insn.addr !542
  %97 = inttoptr i64 %96 to i32*, !insn.addr !542
  store i32 0, i32* %97, align 4, !insn.addr !542
  %98 = add i64 %87, 24588, !insn.addr !543
  %99 = inttoptr i64 %98 to i32*, !insn.addr !543
  store i32 0, i32* %99, align 4, !insn.addr !543
  %100 = call i64 @QuakeFileType(i64* nonnull %stack_var_-8216), !insn.addr !544
  %101 = trunc i64 %100 to i32, !insn.addr !545
  %102 = add i64 %87, 24580, !insn.addr !545
  %103 = inttoptr i64 %102 to i32*, !insn.addr !545
  store i32 %101, i32* %103, align 4, !insn.addr !545
  %104 = add i64 %87, 24840, !insn.addr !546
  %105 = inttoptr i64 %104 to i64*, !insn.addr !546
  store i64 0, i64* %105, align 8, !insn.addr !546
  %106 = icmp eq i64 %stack_var_-16656.27.reload, 0, !insn.addr !547
  store i64 %87, i64* %stack_var_-16664.4.reg2mem, !insn.addr !548
  br i1 %106, label %dec_label_pc_2ac2, label %dec_label_pc_2a9d, !insn.addr !548

dec_label_pc_2a9d:                                ; preds = %dec_label_pc_29e0
  %107 = add i64 %stack_var_-16656.27.reload, 24840, !insn.addr !549
  %108 = inttoptr i64 %107 to i64*, !insn.addr !549
  store i64 %87, i64* %108, align 8, !insn.addr !549
  store i64 %stack_var_-16664.58.reload, i64* %stack_var_-16664.4.reg2mem, !insn.addr !550
  br label %dec_label_pc_2ac2, !insn.addr !550

dec_label_pc_2ac2:                                ; preds = %dec_label_pc_29e0, %dec_label_pc_2a9d
  %stack_var_-16664.4.reload = load i64, i64* %stack_var_-16664.4.reg2mem
  %109 = add i32 %storemerge49.reload, 1, !insn.addr !551
  %110 = sext i32 %109 to i64, !insn.addr !552
  %111 = load i64, i64* %stack_var_-16632, align 8, !insn.addr !524
  %112 = icmp ugt i64 %111, %110, !insn.addr !525
  store i64 %110, i64* %.reg2mem18, !insn.addr !526
  store i32 %109, i32* %storemerge49.reg2mem, !insn.addr !526
  store i64 %stack_var_-16664.4.reload, i64* %stack_var_-16664.58.reg2mem, !insn.addr !526
  store i64 %87, i64* %stack_var_-16656.27.reg2mem, !insn.addr !526
  store i64 %stack_var_-16664.4.reload, i64* %stack_var_-16664.5.lcssa.reg2mem, !insn.addr !526
  br i1 %112, label %dec_label_pc_2985, label %dec_label_pc_2af0, !insn.addr !526

dec_label_pc_2af0:                                ; preds = %dec_label_pc_2ac2, %dec_label_pc_2953
  %stack_var_-16664.5.lcssa.reload = load i64, i64* %stack_var_-16664.5.lcssa.reg2mem
  call void @globfree(%_TYPEDEF_glob_t* nonnull %71), !insn.addr !553
  store i64 %stack_var_-16664.5.lcssa.reload, i64* %stack_var_-16664.6.reg2mem, !insn.addr !553
  br label %dec_label_pc_2aff, !insn.addr !553

dec_label_pc_2aff:                                ; preds = %dec_label_pc_2af0, %dec_label_pc_293f
  %stack_var_-16664.6.reload = load i64, i64* %stack_var_-16664.6.reg2mem
  %113 = call i64 @__readfsqword(i64 40), !insn.addr !554
  %114 = icmp eq i64 %12, %113, !insn.addr !554
  store i64 %stack_var_-16664.6.reload, i64* %rax.0.reg2mem, !insn.addr !555
  br i1 %114, label %dec_label_pc_2b1a, label %dec_label_pc_2b15, !insn.addr !555

dec_label_pc_2b15:                                ; preds = %dec_label_pc_2aff
  call void @__stack_chk_fail(), !insn.addr !556
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !556
  br label %dec_label_pc_2b1a, !insn.addr !556

dec_label_pc_2b1a:                                ; preds = %dec_label_pc_2b15, %dec_label_pc_2aff
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !557

; uselistorder directives
  uselistorder i64 %87, { 1, 2, 0, 3, 4, 5, 6, 7, 8 }
  uselistorder i64 %stack_var_-16656.27.reload, { 1, 0 }
  uselistorder i64* %83, { 0, 1, 3, 2 }
  uselistorder i64 %storemerge3.reload, { 0, 3, 1, 2 }
  uselistorder i64 %39, { 0, 2, 1 }
  uselistorder i64 %stack_var_-16664.311.reload, { 1, 0, 2 }
  uselistorder i64 %stack_var_-16656.110.reload, { 4, 3, 0, 2, 1 }
  uselistorder i64 %27, { 1, 0 }
  uselistorder i64 %20, { 1, 0 }
  uselistorder i64* %stack_var_-16632, { 4, 5, 1, 2, 6, 0, 3 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i64* %stack_var_-16408, { 0, 1, 3, 2 }
  uselistorder i64* %rsp.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge12.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16664.311.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16656.110.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16664.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i64* %storemerge3.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-16664.1.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16656.0.reg2mem, { 0, 2, 3, 1 }
  uselistorder i64* %stack_var_-16664.2.reg2mem, { 0, 2, 3, 1 }
  uselistorder i64* %.reg2mem18, { 1, 0, 2 }
  uselistorder i32* %storemerge49.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16664.58.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16656.27.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16664.4.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-16664.6.reg2mem, { 0, 2, 1 }
  uselistorder i64* %0, { 2, 1, 0 }
  uselistorder i64 24580, { 2, 0, 1 }
  uselistorder i64 (i64*)* @QuakeFileType, { 0, 2, 1 }
  uselistorder i64 24588, { 2, 0, 1 }
  uselistorder i64 24584, { 2, 0, 1 }
  uselistorder i64 16384, { 2, 0, 1 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 2, 1, 0, 3 }
  uselistorder i64 (i64, i64, i64, i64, i64, i64)* @Error, { 0, 5, 4, 3, 2, 1 }
  uselistorder void (%_TYPEDEF_glob_t*)* @globfree, { 1, 0, 2 }
  uselistorder i64 24840, { 4, 5, 6, 7, 8, 9, 0, 1, 2, 3, 10, 11 }
  uselistorder i64 8192, { 4, 0, 2, 3, 1 }
  uselistorder i64 -4, { 2, 0, 1 }
  uselistorder i32 (i8*, i32, i32 (i8*, i32)*, %_TYPEDEF_glob_t*)* @glob, { 1, 0, 2 }
  uselistorder i64 %arg1, { 2, 1, 0 }
  uselistorder label %dec_label_pc_2ac2, { 1, 0 }
  uselistorder label %dec_label_pc_2985, { 1, 0 }
  uselistorder label %dec_label_pc_291f, { 1, 2, 0 }
  uselistorder label %dec_label_pc_28e7, { 1, 0 }
  uselistorder label %dec_label_pc_27da, { 1, 0 }
  uselistorder label %dec_label_pc_26f2, { 1, 0 }
}

define i64 @FindQuakeFiles(i64* %arg1) local_unnamed_addr {
dec_label_pc_2b1c:
  %rax.0.reg2mem = alloca i64, !insn.addr !558
  %storemerge.reg2mem = alloca i64, !insn.addr !558
  %stack_var_-24608.1.in.reg2mem = alloca i64, !insn.addr !558
  %stack_var_-24608.0.in.reg2mem = alloca i64, !insn.addr !558
  %rsp.0.reg2mem = alloca i64, !insn.addr !558
  %stack_var_-8216 = alloca i64, align 8
  %stack_var_-16408 = alloca i64, align 8
  %stack_var_-24600 = alloca i64, align 8
  %stack_var_-24584 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !559
  %1 = ptrtoint i64* %stack_var_-24584 to i64, !insn.addr !560
  store i64 %0, i64* %rsp.0.reg2mem, !insn.addr !560
  br label %dec_label_pc_2b2c, !insn.addr !560

dec_label_pc_2b2c:                                ; preds = %dec_label_pc_2b2c, %dec_label_pc_2b1c
  %rsp.0.reload = load i64, i64* %rsp.0.reg2mem
  %2 = add i64 %rsp.0.reload, -4096, !insn.addr !561
  %3 = icmp eq i64 %2, %1, !insn.addr !562
  %4 = icmp eq i1 %3, false, !insn.addr !563
  store i64 %2, i64* %rsp.0.reg2mem, !insn.addr !563
  br i1 %4, label %dec_label_pc_2b2c, label %dec_label_pc_2b3d, !insn.addr !563

dec_label_pc_2b3d:                                ; preds = %dec_label_pc_2b2c
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !564
  %6 = bitcast i64* %stack_var_-24600 to i8*, !insn.addr !565
  %7 = bitcast i64* %arg1 to i8*, !insn.addr !565
  %8 = call i8* @strcpy(i8* nonnull %6, i8* %7), !insn.addr !565
  %9 = call i64 @ConvertPath(i64* nonnull %stack_var_-24600), !insn.addr !566
  %10 = bitcast i64* %stack_var_-16408 to i8*, !insn.addr !567
  %11 = call i8* @strcpy(i8* nonnull %10, i8* nonnull %6), !insn.addr !567
  %12 = ptrtoint i64* %stack_var_-16408 to i64, !insn.addr !568
  %13 = call i64 @StringContains(i64 %12, i64* bitcast ([5 x i8]* @global_var_50ed to i64*), i32 0), !insn.addr !569
  %14 = icmp eq i64 %13, 0, !insn.addr !570
  %15 = icmp eq i1 %14, false, !insn.addr !571
  store i64 %13, i64* %stack_var_-24608.0.in.reg2mem, !insn.addr !571
  br i1 %15, label %dec_label_pc_2bec, label %dec_label_pc_2bc7, !insn.addr !571

dec_label_pc_2bc7:                                ; preds = %dec_label_pc_2b3d
  %16 = call i64 @StringContains(i64 %12, i64* bitcast ([5 x i8]* @global_var_50e8 to i64*), i32 0), !insn.addr !572
  store i64 %16, i64* %stack_var_-24608.0.in.reg2mem, !insn.addr !573
  br label %dec_label_pc_2bec, !insn.addr !573

dec_label_pc_2bec:                                ; preds = %dec_label_pc_2bc7, %dec_label_pc_2b3d
  %stack_var_-24608.0.in.reload = load i64, i64* %stack_var_-24608.0.in.reg2mem
  %17 = icmp eq i64 %stack_var_-24608.0.in.reload, 0, !insn.addr !574
  br i1 %17, label %dec_label_pc_2c7f, label %dec_label_pc_2bfa, !insn.addr !575

dec_label_pc_2bfa:                                ; preds = %dec_label_pc_2bec
  %18 = add i64 %stack_var_-24608.0.in.reload, 4, !insn.addr !576
  %19 = inttoptr i64 %18 to i8*, !insn.addr !576
  %20 = load i8, i8* %19, align 1, !insn.addr !577
  %21 = icmp eq i8 %20, 0, !insn.addr !578
  br i1 %21, label %dec_label_pc_2c7f, label %dec_label_pc_2c10, !insn.addr !579

dec_label_pc_2c10:                                ; preds = %dec_label_pc_2bfa
  %22 = add i64 %stack_var_-24608.0.in.reload, 5, !insn.addr !580
  store i8 0, i8* %19, align 1, !insn.addr !581
  store i64 %22, i64* %stack_var_-24608.1.in.reg2mem, !insn.addr !582
  br label %dec_label_pc_2c2f, !insn.addr !582

dec_label_pc_2c27:                                ; preds = %dec_label_pc_2c2f, %dec_label_pc_2c2f
  %23 = add i64 %stack_var_-24608.1.in.reload, 1, !insn.addr !583
  store i64 %23, i64* %stack_var_-24608.1.in.reg2mem, !insn.addr !583
  br label %dec_label_pc_2c2f, !insn.addr !583

dec_label_pc_2c2f:                                ; preds = %dec_label_pc_2c27, %dec_label_pc_2c10
  %stack_var_-24608.1.in.reload = load i64, i64* %stack_var_-24608.1.in.reg2mem
  %stack_var_-24608.1 = inttoptr i64 %stack_var_-24608.1.in.reload to i8*
  %24 = load i8, i8* %stack_var_-24608.1, align 1, !insn.addr !584
  switch i8 %24, label %dec_label_pc_2c4b [
    i8 92, label %dec_label_pc_2c27
    i8 47, label %dec_label_pc_2c27
  ]

dec_label_pc_2c4b:                                ; preds = %dec_label_pc_2c2f
  %25 = bitcast i64* %stack_var_-8216 to i8*, !insn.addr !585
  %26 = call i8* @strcpy(i8* nonnull %25, i8* %stack_var_-24608.1), !insn.addr !585
  %27 = call i64 @FindQuakeFilesWithPakFilter(i64 %12, i64* nonnull %stack_var_-8216), !insn.addr !586
  store i64 %27, i64* %storemerge.reg2mem, !insn.addr !587
  br label %dec_label_pc_2c93, !insn.addr !587

dec_label_pc_2c7f:                                ; preds = %dec_label_pc_2bfa, %dec_label_pc_2bec
  %28 = call i64 @FindQuakeFilesWithPakFilter(i64 0, i64* nonnull %stack_var_-24600), !insn.addr !588
  store i64 %28, i64* %storemerge.reg2mem, !insn.addr !588
  br label %dec_label_pc_2c93, !insn.addr !588

dec_label_pc_2c93:                                ; preds = %dec_label_pc_2c7f, %dec_label_pc_2c4b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %29 = call i64 @__readfsqword(i64 40), !insn.addr !589
  %30 = icmp eq i64 %5, %29, !insn.addr !589
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !590
  br i1 %30, label %dec_label_pc_2ca7, label %dec_label_pc_2ca2, !insn.addr !590

dec_label_pc_2ca2:                                ; preds = %dec_label_pc_2c93
  call void @__stack_chk_fail(), !insn.addr !591
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !591
  br label %dec_label_pc_2ca7, !insn.addr !591

dec_label_pc_2ca7:                                ; preds = %dec_label_pc_2ca2, %dec_label_pc_2c93
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !592

; uselistorder directives
  uselistorder i64 %stack_var_-24608.0.in.reload, { 2, 1, 0 }
  uselistorder i64 %12, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16408, { 1, 0 }
  uselistorder i64* %rsp.0.reg2mem, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 (i64, i64*)* @FindQuakeFilesWithPakFilter, { 1, 0, 2 }
  uselistorder i64 (i64, i64*, i32)* @StringContains, { 1, 0, 2, 3 }
  uselistorder i64 (i64*)* @ConvertPath, { 0, 2, 1 }
}

define i64 @ConvertPath(i64* %arg1) local_unnamed_addr {
dec_label_pc_2ca9:
  %.lcssa.reg2mem = alloca i8, !insn.addr !593
  %storemerge2.reg2mem = alloca i64, !insn.addr !593
  %.reg2mem6 = alloca i8*, !insn.addr !593
  %.reg2mem = alloca i8, !insn.addr !593
  %0 = bitcast i64* %arg1 to i8*, !insn.addr !594
  %1 = load i8, i8* %0, align 1, !insn.addr !594
  %2 = icmp eq i8 %1, 0, !insn.addr !595
  %3 = icmp eq i1 %2, false, !insn.addr !596
  store i8 %1, i8* %.lcssa.reg2mem, !insn.addr !596
  br i1 %3, label %dec_label_pc_2cb7.lr.ph, label %dec_label_pc_2ce4, !insn.addr !596

dec_label_pc_2cb7.lr.ph:                          ; preds = %dec_label_pc_2ca9
  %4 = ptrtoint i64* %arg1 to i64
  store i8 %1, i8* %.reg2mem
  store i8* %0, i8** %.reg2mem6
  store i64 %4, i64* %storemerge2.reg2mem
  br label %dec_label_pc_2cb7

dec_label_pc_2cb7:                                ; preds = %dec_label_pc_2cb7.lr.ph, %dec_label_pc_2cd4
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %.reload = load i8, i8* %.reg2mem
  %5 = icmp ne i8 %.reload, 47, !insn.addr !597
  %6 = icmp eq i8 %.reload, 92, !insn.addr !598
  %7 = icmp eq i1 %6, false, !insn.addr !599
  %or.cond = icmp eq i1 %5, %7
  br i1 %or.cond, label %dec_label_pc_2cd4, label %dec_label_pc_2ccd, !insn.addr !600

dec_label_pc_2ccd:                                ; preds = %dec_label_pc_2cb7
  %.reload7 = load i8*, i8** %.reg2mem6
  store i8 47, i8* %.reload7, align 1, !insn.addr !601
  br label %dec_label_pc_2cd4, !insn.addr !601

dec_label_pc_2cd4:                                ; preds = %dec_label_pc_2cb7, %dec_label_pc_2ccd
  %8 = add i64 %storemerge2.reload, 1, !insn.addr !602
  %9 = inttoptr i64 %8 to i8*, !insn.addr !594
  %10 = load i8, i8* %9, align 1, !insn.addr !594
  %11 = icmp eq i8 %10, 0, !insn.addr !595
  %12 = icmp eq i1 %11, false, !insn.addr !596
  store i8 %10, i8* %.reg2mem, !insn.addr !596
  store i8* %9, i8** %.reg2mem6, !insn.addr !596
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !596
  store i8 %10, i8* %.lcssa.reg2mem, !insn.addr !596
  br i1 %12, label %dec_label_pc_2cb7, label %dec_label_pc_2ce4, !insn.addr !596

dec_label_pc_2ce4:                                ; preds = %dec_label_pc_2cd4, %dec_label_pc_2ca9
  %.lcssa.reload = load i8, i8* %.lcssa.reg2mem
  %13 = zext i8 %.lcssa.reload to i64, !insn.addr !594
  ret i64 %13, !insn.addr !603

; uselistorder directives
  uselistorder i8 %.reload, { 1, 0 }
  uselistorder i8 %1, { 1, 0, 2 }
  uselistorder i8* %.reg2mem, { 1, 0, 2 }
  uselistorder i8** %.reg2mem6, { 1, 0, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i64* %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_2cd4, { 1, 0 }
  uselistorder label %dec_label_pc_2cb7, { 1, 0 }
}

define i64 @AppendPathSeperator(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_2ce8:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !604
  %1 = load i64, i64* %0
  %2 = bitcast i64* %arg1 to i8*, !insn.addr !605
  %3 = call i32 @strlen(i8* %2), !insn.addr !605
  %4 = trunc i64 %1 to i8
  %5 = icmp eq i8 %4, 0, !insn.addr !606
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !607
  br i1 %5, label %dec_label_pc_2d71, label %dec_label_pc_2d15, !insn.addr !607

dec_label_pc_2d15:                                ; preds = %dec_label_pc_2ce8
  %6 = trunc i64 %arg2 to i32, !insn.addr !608
  %7 = sub i32 %6, %3, !insn.addr !609
  %8 = zext i32 %7 to i64, !insn.addr !609
  %9 = icmp slt i32 %7, 2, !insn.addr !610
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !610
  br i1 %9, label %dec_label_pc_2d71, label %dec_label_pc_2d20, !insn.addr !610

dec_label_pc_2d20:                                ; preds = %dec_label_pc_2d15
  %10 = ptrtoint i64* %arg1 to i64
  %11 = sext i32 %3 to i64, !insn.addr !611
  %12 = add i64 %11, %10
  %13 = add i64 %12, -1, !insn.addr !612
  %14 = inttoptr i64 %13 to i8*, !insn.addr !613
  %15 = load i8, i8* %14, align 1, !insn.addr !613
  store i64 47, i64* %rax.0.reg2mem
  switch i8 %15, label %dec_label_pc_2d4e [
    i8 47, label %dec_label_pc_2d71
    i8 92, label %dec_label_pc_2d71.fold.split
  ]

dec_label_pc_2d4e:                                ; preds = %dec_label_pc_2d20
  %16 = inttoptr i64 %12 to i8*, !insn.addr !614
  store i8 47, i8* %16, align 1, !insn.addr !614
  %17 = add i64 %12, 1, !insn.addr !615
  %18 = inttoptr i64 %17 to i8*, !insn.addr !616
  store i8 0, i8* %18, align 1, !insn.addr !616
  store i64 %17, i64* %rax.0.reg2mem, !insn.addr !616
  br label %dec_label_pc_2d71, !insn.addr !616

dec_label_pc_2d71.fold.split:                     ; preds = %dec_label_pc_2d20
  store i64 92, i64* %rax.0.reg2mem
  br label %dec_label_pc_2d71

dec_label_pc_2d71:                                ; preds = %dec_label_pc_2d20, %dec_label_pc_2d71.fold.split, %dec_label_pc_2d4e, %dec_label_pc_2d15, %dec_label_pc_2ce8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !617

; uselistorder directives
  uselistorder i8 47, { 3, 0, 4, 2, 1 }
  uselistorder i64* %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_2d71, { 1, 2, 0, 3, 4 }
}

define i64 @Error(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2d74:
  %0 = alloca i128
  %1 = alloca i64
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-1224 = alloca i64, align 8
  %stack_var_-1248 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !618
  %12 = icmp eq i8 %11, 0, !insn.addr !618
  br i1 %12, label %dec_label_pc_2dd1, label %dec_label_pc_2db1, !insn.addr !619

dec_label_pc_2db1:                                ; preds = %dec_label_pc_2d74
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !620
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !621
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !622
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !623
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !624
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !625
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !626
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !627
  br label %dec_label_pc_2dd1, !insn.addr !627

dec_label_pc_2dd1:                                ; preds = %dec_label_pc_2db1, %dec_label_pc_2d74
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !628
  store i32 8, i32* %stack_var_-1248, align 4, !insn.addr !629
  %22 = ptrtoint i32* %stack_var_-1248 to i64, !insn.addr !630
  %23 = bitcast i64* %stack_var_-1224 to i8*, !insn.addr !631
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !631
  %25 = call i32 @vsprintf(i8* nonnull %23, i8* %24, i64 %22), !insn.addr !631
  %26 = ptrtoint i64* %stack_var_-1224 to i64, !insn.addr !632
  %27 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_50f8, i64 0, i64 0), i64* nonnull %stack_var_-1224), !insn.addr !633
  %28 = call i64 @Log_Write(i64* nonnull %stack_var_-1224, i64 %26, i64 %22, i64 %arg1, i64 %arg5, i64 %arg6), !insn.addr !634
  %29 = call i64 @Log_Close(), !insn.addr !635
  call void @exit(i32 1), !insn.addr !636
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !636

; uselistorder directives
  uselistorder i64 %22, { 1, 0 }
  uselistorder i64* %stack_var_-1224, { 1, 0, 3, 2 }
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @Warning(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_2e71:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !637
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-1224 = alloca i64, align 8
  %stack_var_-1248 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !638
  %12 = icmp eq i8 %11, 0, !insn.addr !638
  br i1 %12, label %dec_label_pc_2ece, label %dec_label_pc_2eae, !insn.addr !639

dec_label_pc_2eae:                                ; preds = %dec_label_pc_2e71
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !640
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !641
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !642
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !643
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !644
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !645
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !646
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !647
  br label %dec_label_pc_2ece, !insn.addr !647

dec_label_pc_2ece:                                ; preds = %dec_label_pc_2eae, %dec_label_pc_2e71
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !648
  store i32 8, i32* %stack_var_-1248, align 4, !insn.addr !649
  %22 = ptrtoint i32* %stack_var_-1248 to i64, !insn.addr !650
  %23 = bitcast i64* %stack_var_-1224 to i8*, !insn.addr !651
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !651
  %25 = call i32 @vsprintf(i8* nonnull %23, i8* %24, i64 %22), !insn.addr !651
  %26 = ptrtoint i64* %stack_var_-1224 to i64, !insn.addr !652
  %27 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_5103, i64 0, i64 0), i64* nonnull %stack_var_-1224), !insn.addr !653
  %28 = call i64 @Log_Write(i64* nonnull %stack_var_-1224, i64 %26, i64 %22, i64 %arg1, i64 %arg5, i64 %arg6), !insn.addr !654
  %29 = call i64 @__readfsqword(i64 40), !insn.addr !655
  %30 = icmp eq i64 %21, %29, !insn.addr !655
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !656
  br i1 %30, label %dec_label_pc_2f77, label %dec_label_pc_2f72, !insn.addr !656

dec_label_pc_2f72:                                ; preds = %dec_label_pc_2ece
  call void @__stack_chk_fail(), !insn.addr !657
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !657
  br label %dec_label_pc_2f77, !insn.addr !657

dec_label_pc_2f77:                                ; preds = %dec_label_pc_2f72, %dec_label_pc_2ece
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !658

; uselistorder directives
  uselistorder i64 %22, { 1, 0 }
  uselistorder i64* %stack_var_-1224, { 1, 0, 3, 2 }
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i64 (i64*, i64, i64, i64, i64, i64)* @Log_Write, { 1, 0 }
}

define i64 @ExtractFileExtension(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_2f79:
  %rax.0.reg2mem = alloca i64, !insn.addr !659
  %storemerge.in.reg2mem = alloca i64, !insn.addr !659
  %0 = ptrtoint i64* %arg2 to i64
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !660
  %2 = call i32 @strlen(i8* %1), !insn.addr !660
  %3 = sext i32 %2 to i64, !insn.addr !660
  %4 = add i64 %arg1, -1, !insn.addr !661
  %5 = add i64 %4, %3, !insn.addr !662
  store i64 %5, i64* %storemerge.in.reg2mem, !insn.addr !663
  br label %dec_label_pc_2faf, !insn.addr !663

dec_label_pc_2faf:                                ; preds = %dec_label_pc_2fb9, %dec_label_pc_2f79
  %storemerge.in.reload = load i64, i64* %storemerge.in.reg2mem
  %6 = icmp eq i64 %storemerge.in.reload, %arg1, !insn.addr !664
  br i1 %6, label %dec_label_pc_2fd2, label %dec_label_pc_2fb9, !insn.addr !665

dec_label_pc_2fb9:                                ; preds = %dec_label_pc_2faf
  %7 = add i64 %storemerge.in.reload, -1, !insn.addr !666
  %8 = inttoptr i64 %7 to i8*, !insn.addr !667
  %9 = load i8, i8* %8, align 1, !insn.addr !667
  %10 = icmp eq i8 %9, 46, !insn.addr !668
  %11 = icmp eq i1 %10, false, !insn.addr !669
  store i64 %7, i64* %storemerge.in.reg2mem, !insn.addr !669
  br i1 %11, label %dec_label_pc_2faf, label %dec_label_pc_2fdb, !insn.addr !669

dec_label_pc_2fd2:                                ; preds = %dec_label_pc_2faf
  %12 = bitcast i64* %arg2 to i8*
  store i8 0, i8* %12, align 1, !insn.addr !670
  store i64 %0, i64* %rax.0.reg2mem, !insn.addr !671
  br label %dec_label_pc_2fee, !insn.addr !671

dec_label_pc_2fdb:                                ; preds = %dec_label_pc_2fb9
  %storemerge.le = inttoptr i64 %storemerge.in.reload to i8*
  %13 = bitcast i64* %arg2 to i8*
  %14 = call i8* @strcpy(i8* %13, i8* %storemerge.le), !insn.addr !672
  %15 = ptrtoint i8* %14 to i64, !insn.addr !672
  store i64 %15, i64* %rax.0.reg2mem, !insn.addr !672
  br label %dec_label_pc_2fee, !insn.addr !672

dec_label_pc_2fee:                                ; preds = %dec_label_pc_2fdb, %dec_label_pc_2fd2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !673

; uselistorder directives
  uselistorder i64 %storemerge.in.reload, { 2, 0, 1 }
  uselistorder i64* %storemerge.in.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 4, 16, 10, 9, 6, 15, 14, 13, 17, 3, 12, 11, 2, 1, 0, 7, 8, 5, 18 }
  uselistorder i64 %arg1, { 1, 0, 2 }
}

define i64 @LittleLong(i64 %arg1) local_unnamed_addr {
dec_label_pc_2ff0:
  %0 = and i64 %arg1, 4294967295, !insn.addr !674
  ret i64 %0, !insn.addr !675
}

define i64 @unzlocal_getShort(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_3000:
  %rax.0.reg2mem = alloca i64, !insn.addr !676
  %stack_var_-18 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !677
  %1 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !678
  %2 = call i32 @fread(i64* nonnull %stack_var_-18, i32 2, i32 1, %_IO_FILE* %1), !insn.addr !678
  %3 = load i64, i64* %stack_var_-18, align 8, !insn.addr !679
  %sext = mul i64 %3, 281474976710656
  %4 = ashr exact i64 %sext, 48, !insn.addr !680
  store i64 %4, i64* %arg2, align 8, !insn.addr !681
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !682
  %6 = icmp eq i64 %0, %5, !insn.addr !682
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !683
  br i1 %6, label %dec_label_pc_3068, label %dec_label_pc_3063, !insn.addr !683

dec_label_pc_3063:                                ; preds = %dec_label_pc_3000
  call void @__stack_chk_fail(), !insn.addr !684
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !684
  br label %dec_label_pc_3068, !insn.addr !684

dec_label_pc_3068:                                ; preds = %dec_label_pc_3063, %dec_label_pc_3000
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !685

; uselistorder directives
  uselistorder i64* %stack_var_-18, { 1, 0 }
}

define i64 @unzlocal_getLong(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_306a:
  %rax.0.reg2mem = alloca i64, !insn.addr !686
  %stack_var_-20 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !687
  %1 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !688
  %2 = call i32 @fread(i64* nonnull %stack_var_-20, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !688
  %3 = load i64, i64* %stack_var_-20, align 8, !insn.addr !689
  %sext = mul i64 %3, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !690
  store i64 %4, i64* %arg2, align 8, !insn.addr !691
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !692
  %6 = icmp eq i64 %0, %5, !insn.addr !692
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !693
  br i1 %6, label %dec_label_pc_30d0, label %dec_label_pc_30cb, !insn.addr !693

dec_label_pc_30cb:                                ; preds = %dec_label_pc_306a
  call void @__stack_chk_fail(), !insn.addr !694
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !694
  br label %dec_label_pc_30d0, !insn.addr !694

dec_label_pc_30d0:                                ; preds = %dec_label_pc_30cb, %dec_label_pc_306a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !695

; uselistorder directives
  uselistorder i64* %stack_var_-20, { 1, 0 }
}

define i64 @unzlocal_SearchCentralDir(i64 %arg1) local_unnamed_addr {
dec_label_pc_30d2:
  %rax.0.reg2mem = alloca i64, !insn.addr !696
  %stack_var_-48.2.reg2mem = alloca i64, !insn.addr !696
  %stack_var_-64.0.reg2mem = alloca i64, !insn.addr !696
  %stack_var_-48.1.reg2mem = alloca i64, !insn.addr !696
  %stack_var_-48.0.reg2mem = alloca i64, !insn.addr !696
  %.reg2mem = alloca i32, !insn.addr !696
  %0 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !697
  %1 = call i32 @fseek(%_IO_FILE* %0, i32 0, i32 2), !insn.addr !697
  %2 = icmp eq i32 %1, 0, !insn.addr !698
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !699
  br i1 %2, label %dec_label_pc_3116, label %dec_label_pc_32ac, !insn.addr !699

dec_label_pc_3116:                                ; preds = %dec_label_pc_30d2
  %3 = call i32 @ftell(%_IO_FILE* %0), !insn.addr !700
  %4 = sext i32 %3 to i64, !insn.addr !700
  %5 = icmp ult i32 %3, 65535, !insn.addr !701
  %6 = icmp eq i1 %5, false, !insn.addr !702
  %spec.select = select i1 %6, i64 65535, i64 %4
  %7 = call i64* @malloc(i32 ptrtoint (i32* @global_var_404 to i32)), !insn.addr !703
  %8 = ptrtoint i64* %7 to i64, !insn.addr !703
  %9 = icmp eq i64* %7, null, !insn.addr !704
  %10 = icmp eq i1 %9, false, !insn.addr !705
  store i64 0, i64* %stack_var_-48.1.reg2mem, !insn.addr !705
  store i64 4, i64* %stack_var_-64.0.reg2mem, !insn.addr !705
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !705
  br i1 %10, label %dec_label_pc_327e, label %dec_label_pc_32ac, !insn.addr !705

dec_label_pc_3164:                                ; preds = %dec_label_pc_327e
  %11 = add i64 %stack_var_-64.0.reload, 1024, !insn.addr !706
  %12 = icmp ult i64 %spec.select, %11, !insn.addr !707
  %13 = icmp eq i1 %12, false, !insn.addr !708
  %14 = add i64 %stack_var_-64.0.reload, ptrtoint (i64* @global_var_400 to i64)
  %storemerge = select i1 %13, i64 %14, i64 %spec.select
  %15 = sub i64 %4, %storemerge, !insn.addr !709
  %16 = trunc i64 %15 to i32, !insn.addr !710
  %17 = call i32 @fseek(%_IO_FILE* %0, i32 %16, i32 0), !insn.addr !710
  %18 = icmp eq i32 %17, 0, !insn.addr !711
  %19 = icmp eq i1 %18, false, !insn.addr !712
  store i64 %stack_var_-48.1.reload, i64* %stack_var_-48.2.reg2mem, !insn.addr !712
  br i1 %19, label %dec_label_pc_329c, label %dec_label_pc_31ca, !insn.addr !712

dec_label_pc_31ca:                                ; preds = %dec_label_pc_3164
  %20 = icmp ult i64 %storemerge, ptrtoint (i32* @global_var_404 to i64)
  %21 = select i1 %20, i64 %storemerge, i64 ptrtoint (i32* @global_var_404 to i64), !insn.addr !713
  %22 = trunc i64 %21 to i32, !insn.addr !714
  %23 = call i32 @fread(i64* %7, i32 %22, i32 1, %_IO_FILE* %0), !insn.addr !715
  %24 = icmp eq i32 %23, 1, !insn.addr !716
  %25 = icmp eq i1 %24, false, !insn.addr !717
  store i64 %stack_var_-48.1.reload, i64* %stack_var_-48.2.reg2mem, !insn.addr !717
  br i1 %25, label %dec_label_pc_329c, label %dec_label_pc_31f2, !insn.addr !717

dec_label_pc_31f2:                                ; preds = %dec_label_pc_31ca
  %26 = add i32 %22, -3, !insn.addr !718
  %27 = icmp eq i32 %26, 0, !insn.addr !719
  %28 = icmp slt i32 %26, 0, !insn.addr !719
  %29 = icmp eq i1 %28, false, !insn.addr !720
  %30 = icmp eq i1 %27, false, !insn.addr !720
  %31 = icmp eq i1 %29, %30, !insn.addr !720
  store i64 %stack_var_-48.1.reload, i64* %stack_var_-48.0.reg2mem, !insn.addr !720
  br i1 %31, label %dec_label_pc_31fe.lr.ph, label %dec_label_pc_3277, !insn.addr !720

dec_label_pc_31fe.lr.ph:                          ; preds = %dec_label_pc_31f2
  %32 = add i32 %22, -4, !insn.addr !721
  store i32 %32, i32* %.reg2mem
  br label %dec_label_pc_31fe

dec_label_pc_31fe:                                ; preds = %dec_label_pc_31fe.lr.ph, %dec_label_pc_326a.backedge
  %.reload = load i32, i32* %.reg2mem
  %33 = sext i32 %.reload to i64, !insn.addr !722
  %34 = add i64 %33, %8
  %35 = inttoptr i64 %34 to i8*, !insn.addr !723
  %36 = load i8, i8* %35, align 1, !insn.addr !723
  %37 = icmp eq i8 %36, 80, !insn.addr !724
  %38 = icmp eq i1 %37, false, !insn.addr !725
  br i1 %38, label %dec_label_pc_326a.backedge, label %dec_label_pc_3212, !insn.addr !725

dec_label_pc_326a.backedge:                       ; preds = %dec_label_pc_31fe, %dec_label_pc_3212, %dec_label_pc_3229, %dec_label_pc_3240
  %39 = add i32 %.reload, -1, !insn.addr !721
  %40 = icmp eq i32 %.reload, 0, !insn.addr !719
  %41 = icmp slt i32 %.reload, 0, !insn.addr !719
  %42 = icmp eq i1 %41, false, !insn.addr !720
  %43 = icmp eq i1 %40, false, !insn.addr !720
  %44 = icmp eq i1 %42, %43, !insn.addr !720
  store i32 %39, i32* %.reg2mem, !insn.addr !720
  store i64 %stack_var_-48.1.reload, i64* %stack_var_-48.0.reg2mem, !insn.addr !720
  br i1 %44, label %dec_label_pc_31fe, label %dec_label_pc_3277, !insn.addr !720

dec_label_pc_3212:                                ; preds = %dec_label_pc_31fe
  %45 = add i64 %34, 1, !insn.addr !726
  %46 = inttoptr i64 %45 to i8*, !insn.addr !727
  %47 = load i8, i8* %46, align 1, !insn.addr !727
  %48 = icmp eq i8 %47, 75, !insn.addr !728
  %49 = icmp eq i1 %48, false, !insn.addr !729
  br i1 %49, label %dec_label_pc_326a.backedge, label %dec_label_pc_3229, !insn.addr !729

dec_label_pc_3229:                                ; preds = %dec_label_pc_3212
  %50 = add i64 %34, 2, !insn.addr !730
  %51 = inttoptr i64 %50 to i8*, !insn.addr !731
  %52 = load i8, i8* %51, align 1, !insn.addr !731
  %53 = icmp eq i8 %52, 5, !insn.addr !732
  %54 = icmp eq i1 %53, false, !insn.addr !733
  br i1 %54, label %dec_label_pc_326a.backedge, label %dec_label_pc_3240, !insn.addr !733

dec_label_pc_3240:                                ; preds = %dec_label_pc_3229
  %55 = add i64 %34, 3, !insn.addr !734
  %56 = inttoptr i64 %55 to i8*, !insn.addr !735
  %57 = load i8, i8* %56, align 1, !insn.addr !735
  %58 = icmp eq i8 %57, 6, !insn.addr !736
  %59 = icmp eq i1 %58, false, !insn.addr !737
  br i1 %59, label %dec_label_pc_326a.backedge, label %dec_label_pc_3257, !insn.addr !737

dec_label_pc_3257:                                ; preds = %dec_label_pc_3240
  %60 = add i64 %15, %33, !insn.addr !738
  store i64 %60, i64* %stack_var_-48.0.reg2mem, !insn.addr !739
  br label %dec_label_pc_3277, !insn.addr !739

dec_label_pc_3277:                                ; preds = %dec_label_pc_326a.backedge, %dec_label_pc_31f2, %dec_label_pc_3257
  %stack_var_-48.0.reload = load i64, i64* %stack_var_-48.0.reg2mem
  %61 = icmp eq i64 %stack_var_-48.0.reload, 0, !insn.addr !740
  %62 = icmp eq i1 %61, false, !insn.addr !741
  store i64 %stack_var_-48.0.reload, i64* %stack_var_-48.1.reg2mem, !insn.addr !741
  store i64 %storemerge, i64* %stack_var_-64.0.reg2mem, !insn.addr !741
  store i64 %stack_var_-48.0.reload, i64* %stack_var_-48.2.reg2mem, !insn.addr !741
  br i1 %62, label %dec_label_pc_329c, label %dec_label_pc_327e, !insn.addr !741

dec_label_pc_327e:                                ; preds = %dec_label_pc_3116, %dec_label_pc_3277
  %stack_var_-64.0.reload = load i64, i64* %stack_var_-64.0.reg2mem
  %stack_var_-48.1.reload = load i64, i64* %stack_var_-48.1.reg2mem
  %63 = icmp ult i64 %stack_var_-64.0.reload, %spec.select, !insn.addr !742
  store i64 %stack_var_-48.1.reload, i64* %stack_var_-48.2.reg2mem, !insn.addr !743
  br i1 %63, label %dec_label_pc_3164, label %dec_label_pc_329c, !insn.addr !743

dec_label_pc_329c:                                ; preds = %dec_label_pc_327e, %dec_label_pc_3164, %dec_label_pc_31ca, %dec_label_pc_3277
  %stack_var_-48.2.reload = load i64, i64* %stack_var_-48.2.reg2mem
  call void @free(i64* nonnull %7), !insn.addr !744
  store i64 %stack_var_-48.2.reload, i64* %rax.0.reg2mem, !insn.addr !744
  br label %dec_label_pc_32ac, !insn.addr !744

dec_label_pc_32ac:                                ; preds = %dec_label_pc_329c, %dec_label_pc_3116, %dec_label_pc_30d2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !745

; uselistorder directives
  uselistorder i64 %stack_var_-48.1.reload, { 0, 2, 1, 3, 4 }
  uselistorder i64 %stack_var_-64.0.reload, { 2, 1, 0 }
  uselistorder i32 %.reload, { 2, 3, 1, 0 }
  uselistorder i64* %7, { 1, 0, 2, 3 }
  uselistorder i64 %spec.select, { 2, 0, 1 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-48.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64* %stack_var_-48.1.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-64.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* null, { 1, 2, 4, 3, 5, 6, 7, 0 }
  uselistorder i32* @global_var_404, { 1, 0 }
  uselistorder label %dec_label_pc_329c, { 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_327e, { 1, 0 }
  uselistorder label %dec_label_pc_3277, { 2, 0, 1 }
  uselistorder label %dec_label_pc_326a.backedge, { 3, 2, 1, 0 }
  uselistorder label %dec_label_pc_31fe, { 1, 0 }
}

define i64 @unzOpen(i64 %arg1) local_unnamed_addr {
dec_label_pc_32ae:
  %rax.1.reg2mem = alloca i64, !insn.addr !746
  %rax.0.reg2mem = alloca i64, !insn.addr !746
  %stack_var_-340.7.reg2mem = alloca i32, !insn.addr !746
  %stack_var_-264 = alloca i64, align 8
  %stack_var_-208 = alloca i64, align 8
  %stack_var_-216 = alloca i64, align 8
  %stack_var_-312 = alloca i64, align 8
  %stack_var_-272 = alloca i64, align 8
  %stack_var_-320 = alloca i64, align 8
  %stack_var_-328 = alloca i64, align 8
  %stack_var_-336 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !747
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !748
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_5210, i64 0, i64 0)), !insn.addr !748
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !749
  %4 = icmp eq i1 %3, false, !insn.addr !750
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !750
  br i1 %4, label %dec_label_pc_3312, label %dec_label_pc_36f3, !insn.addr !750

dec_label_pc_3312:                                ; preds = %dec_label_pc_32ae
  %5 = ptrtoint %_IO_FILE* %2 to i64, !insn.addr !751
  %6 = call i64 @unzlocal_SearchCentralDir(i64 %5), !insn.addr !752
  %7 = trunc i64 %6 to i32, !insn.addr !753
  %8 = call i32 @fseek(%_IO_FILE* %2, i32 %7, i32 0), !insn.addr !754
  %9 = call i64 @unzlocal_getLong(i64 %5, i64* nonnull %stack_var_-336), !insn.addr !755
  %10 = call i64 @unzlocal_getShort(i64 %5, i64* nonnull %stack_var_-328), !insn.addr !756
  %11 = call i64 @unzlocal_getShort(i64 %5, i64* nonnull %stack_var_-320), !insn.addr !757
  %12 = call i64 @unzlocal_getShort(i64 %5, i64* nonnull %stack_var_-272), !insn.addr !758
  %13 = call i64 @unzlocal_getShort(i64 %5, i64* nonnull %stack_var_-312), !insn.addr !759
  %14 = load i64, i64* %stack_var_-272, align 8, !insn.addr !760
  %15 = load i64, i64* %stack_var_-312, align 8, !insn.addr !761
  %16 = icmp eq i64 %14, %15, !insn.addr !762
  %17 = icmp eq i1 %16, false, !insn.addr !763
  br i1 %17, label %dec_label_pc_345a, label %dec_label_pc_3442, !insn.addr !763

dec_label_pc_3442:                                ; preds = %dec_label_pc_3312
  %18 = trunc i64 %13 to i32, !insn.addr !764
  %19 = trunc i64 %9 to i32, !insn.addr !765
  %20 = or i32 %8, %19
  %21 = trunc i64 %10 to i32, !insn.addr !766
  %22 = or i32 %20, %21
  %23 = trunc i64 %11 to i32, !insn.addr !767
  %24 = or i32 %22, %23
  %25 = trunc i64 %12 to i32, !insn.addr !768
  %26 = or i32 %24, %25
  %27 = icmp eq i64 %6, 0, !insn.addr !769
  %28 = or i32 %26, %18
  %29 = icmp ne i32 %28, 0
  %30 = or i1 %27, %29
  %spec.select7 = sext i1 %30 to i32
  %31 = load i64, i64* %stack_var_-320, align 8, !insn.addr !770
  %32 = load i64, i64* %stack_var_-328, align 8, !insn.addr !771
  %33 = or i64 %32, %31
  %34 = icmp eq i64 %33, 0
  store i32 %spec.select7, i32* %stack_var_-340.7.reg2mem, !insn.addr !772
  br i1 %34, label %dec_label_pc_3464, label %dec_label_pc_345a, !insn.addr !772

dec_label_pc_345a:                                ; preds = %dec_label_pc_3442, %dec_label_pc_3312
  store i32 -103, i32* %stack_var_-340.7.reg2mem, !insn.addr !773
  br label %dec_label_pc_3464, !insn.addr !773

dec_label_pc_3464:                                ; preds = %dec_label_pc_3442, %dec_label_pc_345a
  %stack_var_-340.7.reload = load i32, i32* %stack_var_-340.7.reg2mem
  %35 = call i64 @unzlocal_getLong(i64 %5, i64* nonnull %stack_var_-216), !insn.addr !774
  %36 = call i64 @unzlocal_getLong(i64 %5, i64* nonnull %stack_var_-208), !insn.addr !775
  %37 = or i64 %36, %35
  %38 = call i64 @unzlocal_getShort(i64 %5, i64* nonnull %stack_var_-264), !insn.addr !776
  %39 = or i64 %37, %38
  %40 = trunc i64 %39 to i32
  %41 = load i64, i64* %stack_var_-208, align 8, !insn.addr !777
  %42 = load i64, i64* %stack_var_-216, align 8, !insn.addr !778
  %43 = add i64 %42, %41, !insn.addr !779
  %sext = mul i64 %6, 4294967296
  %44 = ashr exact i64 %sext, 32, !insn.addr !780
  %45 = icmp uge i64 %44, %43, !insn.addr !780
  %46 = or i32 %stack_var_-340.7.reload, %40
  %47 = icmp eq i32 %46, 0
  %48 = icmp eq i1 %47, %45, !insn.addr !781
  br i1 %48, label %dec_label_pc_3534, label %dec_label_pc_351b, !insn.addr !782

dec_label_pc_351b:                                ; preds = %dec_label_pc_3464
  %49 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !783
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !784
  br label %dec_label_pc_36f3, !insn.addr !784

dec_label_pc_3534:                                ; preds = %dec_label_pc_3464
  %50 = sub i64 %44, %43, !insn.addr !785
  %51 = call i64* @malloc(i32 248), !insn.addr !786
  %52 = ptrtoint i64* %51 to i64, !insn.addr !786
  %53 = load i64, i64* %stack_var_-272, align 8, !insn.addr !787
  store i64 %5, i64* %51, align 8, !insn.addr !788
  %54 = add i64 %52, 8, !insn.addr !789
  %55 = inttoptr i64 %54 to i64*, !insn.addr !789
  store i64 %53, i64* %55, align 8, !insn.addr !789
  %56 = load i64, i64* %stack_var_-264, align 8, !insn.addr !790
  %57 = add i64 %52, 16, !insn.addr !791
  %58 = inttoptr i64 %57 to i64*, !insn.addr !791
  store i64 %56, i64* %58, align 8, !insn.addr !791
  %59 = add i64 %52, 24, !insn.addr !792
  %60 = inttoptr i64 %59 to i64*, !insn.addr !792
  store i64 %50, i64* %60, align 8, !insn.addr !792
  %61 = add i64 %52, 32, !insn.addr !793
  %62 = inttoptr i64 %61 to i64*, !insn.addr !793
  %63 = add i64 %52, 40, !insn.addr !794
  %64 = inttoptr i64 %63 to i64*, !insn.addr !794
  %65 = add i64 %52, 48, !insn.addr !795
  %66 = inttoptr i64 %65 to i64*, !insn.addr !795
  %67 = add i64 %52, 56, !insn.addr !796
  %68 = inttoptr i64 %67 to i64*, !insn.addr !796
  store i64 %44, i64* %68, align 8, !insn.addr !796
  %69 = load i64, i64* %stack_var_-216, align 8, !insn.addr !797
  %70 = load i64, i64* %stack_var_-208, align 8, !insn.addr !798
  %71 = add i64 %52, 64, !insn.addr !799
  %72 = inttoptr i64 %71 to i64*, !insn.addr !799
  store i64 %69, i64* %72, align 8, !insn.addr !799
  %73 = add i64 %52, 72, !insn.addr !800
  %74 = inttoptr i64 %73 to i64*, !insn.addr !800
  store i64 %70, i64* %74, align 8, !insn.addr !800
  %75 = add i64 %52, 80, !insn.addr !801
  %76 = inttoptr i64 %75 to i64*, !insn.addr !801
  %77 = add i64 %52, 88, !insn.addr !802
  %78 = inttoptr i64 %77 to i64*, !insn.addr !802
  %79 = add i64 %52, 96, !insn.addr !803
  %80 = inttoptr i64 %79 to i64*, !insn.addr !803
  %81 = add i64 %52, 104, !insn.addr !804
  %82 = inttoptr i64 %81 to i64*, !insn.addr !804
  %83 = add i64 %52, 112, !insn.addr !805
  %84 = inttoptr i64 %83 to i64*, !insn.addr !805
  %85 = add i64 %52, 120, !insn.addr !806
  %86 = inttoptr i64 %85 to i64*, !insn.addr !806
  %87 = add i64 %52, 128, !insn.addr !807
  %88 = inttoptr i64 %87 to i64*, !insn.addr !807
  %89 = add i64 %52, 136, !insn.addr !808
  %90 = inttoptr i64 %89 to i64*, !insn.addr !808
  %91 = add i64 %52, 144, !insn.addr !809
  %92 = inttoptr i64 %91 to i64*, !insn.addr !809
  %93 = add i64 %52, 152, !insn.addr !810
  %94 = inttoptr i64 %93 to i64*, !insn.addr !810
  %95 = add i64 %52, 160, !insn.addr !811
  %96 = inttoptr i64 %95 to i64*, !insn.addr !811
  %97 = add i64 %52, 168, !insn.addr !812
  %98 = inttoptr i64 %97 to i64*, !insn.addr !812
  %99 = add i64 %52, 176, !insn.addr !813
  %100 = inttoptr i64 %99 to i64*, !insn.addr !813
  %101 = add i64 %52, 184, !insn.addr !814
  %102 = inttoptr i64 %101 to i64*, !insn.addr !814
  %103 = add i64 %52, 192, !insn.addr !815
  %104 = inttoptr i64 %103 to i64*, !insn.addr !815
  %105 = add i64 %52, 200, !insn.addr !816
  %106 = inttoptr i64 %105 to i64*, !insn.addr !816
  %107 = add i64 %52, 208, !insn.addr !817
  %108 = inttoptr i64 %107 to i64*, !insn.addr !817
  %109 = add i64 %52, 216, !insn.addr !818
  %110 = inttoptr i64 %109 to i64*, !insn.addr !818
  %111 = add i64 %52, 224, !insn.addr !819
  %112 = inttoptr i64 %111 to i64*, !insn.addr !819
  store i64 0, i64* %112, align 8, !insn.addr !819
  %113 = add i64 %52, 232, !insn.addr !820
  %114 = inttoptr i64 %113 to i64*, !insn.addr !820
  %115 = add i64 %52, 240, !insn.addr !821
  %116 = inttoptr i64 %115 to i64*, !insn.addr !821
  store i64 %52, i64* %rax.0.reg2mem, !insn.addr !822
  br label %dec_label_pc_36f3, !insn.addr !822

dec_label_pc_36f3:                                ; preds = %dec_label_pc_32ae, %dec_label_pc_3534, %dec_label_pc_351b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %117 = call i64 @__readfsqword(i64 40), !insn.addr !823
  %118 = icmp eq i64 %0, %117, !insn.addr !823
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !824
  br i1 %118, label %dec_label_pc_3707, label %dec_label_pc_3702, !insn.addr !824

dec_label_pc_3702:                                ; preds = %dec_label_pc_36f3
  call void @__stack_chk_fail(), !insn.addr !825
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !825
  br label %dec_label_pc_3707, !insn.addr !825

dec_label_pc_3707:                                ; preds = %dec_label_pc_3702, %dec_label_pc_36f3
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !826

; uselistorder directives
  uselistorder i64 %52, { 0, 28, 30, 12, 1, 24, 2, 21, 3, 18, 4, 14, 5, 6, 7, 8, 9, 10, 11, 29, 17, 27, 13, 26, 25, 23, 22, 20, 19, 16, 15 }
  uselistorder i64 %44, { 1, 2, 0 }
  uselistorder i64 %43, { 1, 0 }
  uselistorder i64 %6, { 0, 2, 1 }
  uselistorder i64* %stack_var_-320, { 1, 0 }
  uselistorder i64* %stack_var_-272, { 1, 2, 0 }
  uselistorder i64* %stack_var_-312, { 1, 0 }
  uselistorder i64* %stack_var_-216, { 1, 2, 0 }
  uselistorder i64* %stack_var_-208, { 1, 2, 0 }
  uselistorder i64* %stack_var_-264, { 1, 0 }
  uselistorder i32* %stack_var_-340.7.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64* (i32)* @malloc, { 4, 5, 0, 7, 6, 3, 2, 1, 8 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_36f3, { 1, 2, 0 }
  uselistorder label %dec_label_pc_3464, { 1, 0 }
}

define i64 @unzClose(i64 %arg1) local_unnamed_addr {
dec_label_pc_370d:
  %storemerge.reg2mem = alloca i64, !insn.addr !827
  %0 = icmp eq i64 %arg1, 0, !insn.addr !828
  %1 = icmp eq i1 %0, false, !insn.addr !829
  store i64 4294967194, i64* %storemerge.reg2mem, !insn.addr !829
  br i1 %1, label %dec_label_pc_372b, label %dec_label_pc_3776, !insn.addr !829

dec_label_pc_372b:                                ; preds = %dec_label_pc_370d
  %2 = add i64 %arg1, 224, !insn.addr !830
  %3 = inttoptr i64 %2 to i64*, !insn.addr !830
  %4 = load i64, i64* %3, align 8, !insn.addr !830
  %5 = icmp eq i64 %4, 0, !insn.addr !831
  br i1 %5, label %dec_label_pc_3765, label %dec_label_pc_3743, !insn.addr !832

dec_label_pc_3743:                                ; preds = %dec_label_pc_372b
  %6 = call i64 @unzCloseCurrentFile(i64 %arg1), !insn.addr !833
  br label %dec_label_pc_3765, !insn.addr !833

dec_label_pc_3765:                                ; preds = %dec_label_pc_372b, %dec_label_pc_3743
  %7 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !834
  %8 = call i32 @fclose(%_IO_FILE* %7), !insn.addr !834
  %9 = inttoptr i64 %arg1 to i64*, !insn.addr !835
  call void @free(i64* %9), !insn.addr !835
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !835
  br label %dec_label_pc_3776, !insn.addr !835

dec_label_pc_3776:                                ; preds = %dec_label_pc_3765, %dec_label_pc_370d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !836

; uselistorder directives
  uselistorder i64 %arg1, { 2, 0, 1, 3, 4 }
  uselistorder label %dec_label_pc_3765, { 1, 0 }
}

define i64 @unzGetGlobalInfo(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_3778:
  %storemerge.reg2mem = alloca i64, !insn.addr !837
  %0 = icmp eq i64 %arg1, 0, !insn.addr !838
  %1 = icmp eq i1 %0, false, !insn.addr !839
  store i64 4294967194, i64* %storemerge.reg2mem, !insn.addr !839
  br i1 %1, label %dec_label_pc_3796, label %dec_label_pc_37ba, !insn.addr !839

dec_label_pc_3796:                                ; preds = %dec_label_pc_3778
  %2 = ptrtoint i64* %arg2 to i64
  %3 = add i64 %arg1, 16, !insn.addr !840
  %4 = inttoptr i64 %3 to i64*, !insn.addr !840
  %5 = load i64, i64* %4, align 8, !insn.addr !840
  %6 = add i64 %arg1, 8, !insn.addr !841
  %7 = inttoptr i64 %6 to i64*, !insn.addr !841
  %8 = load i64, i64* %7, align 8, !insn.addr !841
  store i64 %8, i64* %arg2, align 8, !insn.addr !842
  %9 = add i64 %2, 8, !insn.addr !843
  %10 = inttoptr i64 %9 to i64*, !insn.addr !843
  store i64 %5, i64* %10, align 8, !insn.addr !843
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !844
  br label %dec_label_pc_37ba, !insn.addr !844

dec_label_pc_37ba:                                ; preds = %dec_label_pc_3778, %dec_label_pc_3796
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !845

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_37ba, { 1, 0 }
}

define i64 @unzlocal_DosDateToTmuDate(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_37bc:
  %0 = ptrtoint i64* %arg2 to i64
  %1 = udiv i64 %arg1, 65536, !insn.addr !846
  %2 = trunc i64 %1 to i32, !insn.addr !847
  %3 = urem i32 %2, 32, !insn.addr !847
  %4 = add i64 %0, 12, !insn.addr !848
  %5 = inttoptr i64 %4 to i32*, !insn.addr !848
  store i32 %3, i32* %5, align 4, !insn.addr !848
  %6 = udiv i64 %arg1, 2097152, !insn.addr !849
  %7 = trunc i64 %6 to i32
  %8 = urem i32 %7, 16
  %9 = add nsw i32 %8, -1, !insn.addr !850
  %10 = add i64 %0, 16, !insn.addr !851
  %11 = inttoptr i64 %10 to i32*, !insn.addr !851
  store i32 %9, i32* %11, align 4, !insn.addr !851
  %12 = udiv i64 %arg1, 33554432, !insn.addr !852
  %13 = trunc i64 %12 to i32
  %14 = urem i32 %13, 128
  %15 = add nuw nsw i32 %14, 1980, !insn.addr !853
  %16 = add i64 %0, 20, !insn.addr !854
  %17 = inttoptr i64 %16 to i32*, !insn.addr !854
  store i32 %15, i32* %17, align 4, !insn.addr !854
  %18 = udiv i64 %arg1, 2048, !insn.addr !855
  %19 = trunc i64 %18 to i32
  %20 = urem i32 %19, 32, !insn.addr !856
  %21 = add i64 %0, 8, !insn.addr !857
  %22 = inttoptr i64 %21 to i32*, !insn.addr !857
  store i32 %20, i32* %22, align 4, !insn.addr !857
  %23 = and i64 %arg1, zext (i32 ptrtoint ([13 x i8]* @global_var_7e0 to i32) to i64), !insn.addr !858
  %24 = udiv i64 %23, 32, !insn.addr !859
  %25 = trunc i64 %24 to i32, !insn.addr !860
  %26 = add i64 %0, 4, !insn.addr !861
  %27 = inttoptr i64 %26 to i32*, !insn.addr !861
  store i32 %25, i32* %27, align 4, !insn.addr !861
  %arg1.tr = trunc i64 %arg1 to i32
  %28 = mul i32 %arg1.tr, 2
  %29 = and i32 %28, 62, !insn.addr !862
  %30 = bitcast i64* %arg2 to i32*, !insn.addr !863
  store i32 %29, i32* %30, align 4, !insn.addr !863
  ret i64 %0, !insn.addr !864

; uselistorder directives
  uselistorder i64 4, { 1, 0, 2 }
  uselistorder i32 128, { 1, 2, 0 }
  uselistorder i64 12, { 2, 0, 1 }
  uselistorder i64 %arg1, { 4, 5, 0, 1, 2, 3 }
}

define i64 @unzlocal_GetCurrentFileInfoInternal(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6, i64 %arg7, i64 %arg8, i64 %arg9) local_unnamed_addr {
dec_label_pc_3858:
  %rax.0.reg2mem = alloca i64, !insn.addr !865
  %storemerge.reg2mem = alloca i64, !insn.addr !865
  %stack_var_-228.23.reg2mem = alloca i32, !insn.addr !865
  %stack_var_-228.22.reg2mem = alloca i32, !insn.addr !865
  %.reg2mem43 = alloca i64, !insn.addr !865
  %storemerge3.reg2mem = alloca i64, !insn.addr !865
  %.reg2mem41 = alloca i64, !insn.addr !865
  %storemerge5.reg2mem = alloca i32, !insn.addr !865
  %rdi.3.reg2mem = alloca i64, !insn.addr !865
  %stack_var_-228.21.reg2mem = alloca i32, !insn.addr !865
  %rdi.2.reg2mem = alloca i64, !insn.addr !865
  %stack_var_-228.20.reg2mem = alloca i32, !insn.addr !865
  %.reg2mem39 = alloca i64, !insn.addr !865
  %stack_var_-208.1.reg2mem = alloca i32, !insn.addr !865
  %stack_var_-228.19.reg2mem = alloca i32, !insn.addr !865
  %.reg2mem37 = alloca i64, !insn.addr !865
  %rdi.1.reg2mem = alloca i64, !insn.addr !865
  %stack_var_-208.0.reg2mem = alloca i32, !insn.addr !865
  %stack_var_-228.18.reg2mem = alloca i32, !insn.addr !865
  %rdi.0.reg2mem = alloca i64, !insn.addr !865
  %stack_var_-228.17.reg2mem = alloca i32, !insn.addr !865
  %storemerge6.reg2mem = alloca i64, !insn.addr !865
  %.reg2mem = alloca i64, !insn.addr !865
  %stack_var_-228.1.reg2mem = alloca i32, !insn.addr !865
  %stack_var_-224 = alloca i64, align 8
  %stack_var_-64 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-80 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-96 = alloca i64, align 8
  %stack_var_-104 = alloca i64, align 8
  %stack_var_-112 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-128 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-136 = alloca %_IO_FILE*, align 8
  %stack_var_-144 = alloca i64, align 8
  %stack_var_-152 = alloca i64, align 8
  %stack_var_-160 = alloca i64, align 8
  %stack_var_-168 = alloca i64, align 8
  %stack_var_-216 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !866
  %1 = icmp eq i64 %arg1, 0, !insn.addr !867
  %2 = icmp eq i1 %1, false, !insn.addr !868
  store i64 4294967194, i64* %storemerge.reg2mem, !insn.addr !868
  br i1 %2, label %dec_label_pc_38d5, label %dec_label_pc_3ffd, !insn.addr !868

dec_label_pc_38d5:                                ; preds = %dec_label_pc_3858
  %3 = add i64 %arg1, 40, !insn.addr !869
  %4 = inttoptr i64 %3 to i64*, !insn.addr !869
  %5 = load i64, i64* %4, align 8, !insn.addr !869
  %6 = add i64 %arg1, 24, !insn.addr !870
  %7 = inttoptr i64 %6 to i64*, !insn.addr !870
  %8 = load i64, i64* %7, align 8, !insn.addr !870
  %9 = add i64 %8, %5, !insn.addr !871
  %10 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !872
  %11 = trunc i64 %9 to i32, !insn.addr !872
  %12 = call i32 @fseek(%_IO_FILE* %10, i32 %11, i32 0), !insn.addr !872
  %13 = icmp eq i32 %12, 0, !insn.addr !873
  %14 = icmp eq i1 %13, false, !insn.addr !874
  store i32 -1, i32* %stack_var_-228.1.reg2mem, !insn.addr !874
  br i1 %14, label %dec_label_pc_3975, label %dec_label_pc_3930, !insn.addr !874

dec_label_pc_3930:                                ; preds = %dec_label_pc_38d5
  %15 = call i64 @unzlocal_getLong(i64 %arg1, i64* nonnull %stack_var_-216), !insn.addr !875
  %16 = trunc i64 %15 to i32, !insn.addr !876
  %17 = icmp eq i32 %16, 0, !insn.addr !876
  store i32 -1, i32* %stack_var_-228.1.reg2mem, !insn.addr !877
  br i1 %17, label %dec_label_pc_395c, label %dec_label_pc_3975, !insn.addr !877

dec_label_pc_395c:                                ; preds = %dec_label_pc_3930
  %not. = icmp ne i1 %13, true
  %spec.select = sext i1 %not. to i32
  %18 = load i64, i64* %stack_var_-216, align 8, !insn.addr !878
  %19 = icmp eq i64 %18, 33639248, !insn.addr !879
  %spec.select22 = select i1 %19, i32 %spec.select, i32 -103
  store i32 %spec.select22, i32* %stack_var_-228.1.reg2mem
  br label %dec_label_pc_3975

dec_label_pc_3975:                                ; preds = %dec_label_pc_395c, %dec_label_pc_3930, %dec_label_pc_38d5
  %stack_var_-228.1.reload = load i32, i32* %stack_var_-228.1.reg2mem
  %20 = call i64 @unzlocal_getShort(i64 %arg1, i64* nonnull %stack_var_-168), !insn.addr !880
  %21 = call i64 @unzlocal_getShort(i64 %arg1, i64* nonnull %stack_var_-160), !insn.addr !881
  %22 = or i64 %21, %20
  %23 = call i64 @unzlocal_getShort(i64 %arg1, i64* nonnull %stack_var_-152), !insn.addr !882
  %24 = or i64 %22, %23
  %25 = call i64 @unzlocal_getShort(i64 %arg1, i64* nonnull %stack_var_-144), !insn.addr !883
  %26 = or i64 %24, %25
  %27 = bitcast %_IO_FILE** %stack_var_-136 to i64*, !insn.addr !884
  %28 = call i64 @unzlocal_getLong(i64 %arg1, i64* nonnull %27), !insn.addr !884
  %29 = or i64 %26, %28
  %30 = load %_IO_FILE*, %_IO_FILE** %stack_var_-136, align 8, !insn.addr !885
  %31 = ptrtoint %_IO_FILE* %30 to i64, !insn.addr !885
  %32 = call i64 @unzlocal_DosDateToTmuDate(i64 %31, i64* nonnull %stack_var_-56), !insn.addr !886
  %33 = call i64 @unzlocal_getLong(i64 %31, i64* nonnull %stack_var_-128), !insn.addr !887
  %34 = or i64 %29, %33
  %35 = call i64 @unzlocal_getLong(i64 %31, i64* nonnull %stack_var_-120), !insn.addr !888
  %36 = or i64 %34, %35
  %37 = call i64 @unzlocal_getLong(i64 %31, i64* nonnull %stack_var_-112), !insn.addr !889
  %38 = or i64 %36, %37
  %39 = call i64 @unzlocal_getShort(i64 %31, i64* nonnull %stack_var_-104), !insn.addr !890
  %40 = or i64 %38, %39
  %41 = call i64 @unzlocal_getShort(i64 %31, i64* nonnull %stack_var_-96), !insn.addr !891
  %42 = or i64 %40, %41
  %43 = call i64 @unzlocal_getShort(i64 %31, i64* nonnull %stack_var_-88), !insn.addr !892
  %44 = or i64 %42, %43
  %45 = call i64 @unzlocal_getShort(i64 %31, i64* nonnull %stack_var_-80), !insn.addr !893
  %46 = or i64 %44, %45
  %47 = call i64 @unzlocal_getShort(i64 %31, i64* nonnull %stack_var_-72), !insn.addr !894
  %48 = or i64 %46, %47
  %49 = call i64 @unzlocal_getLong(i64 %31, i64* nonnull %stack_var_-64), !insn.addr !895
  %50 = or i64 %48, %49
  %51 = call i64 @unzlocal_getLong(i64 %31, i64* nonnull %stack_var_-224), !insn.addr !896
  %52 = or i64 %50, %51
  %53 = trunc i64 %52 to i32
  %54 = icmp eq i32 %53, 0
  %spec.select30 = select i1 %54, i32 %stack_var_-228.1.reload, i32 -1
  %55 = load i64, i64* %stack_var_-104, align 8, !insn.addr !897
  %56 = trunc i64 %55 to i32
  %57 = icmp eq i32 %spec.select30, 0, !insn.addr !898
  %58 = icmp eq i1 %57, false, !insn.addr !899
  %59 = icmp eq i64 %arg4, 0, !insn.addr !900
  %or.cond = or i1 %59, %58
  store i32 %spec.select30, i32* %stack_var_-228.18.reg2mem, !insn.addr !899
  store i32 %56, i32* %stack_var_-208.0.reg2mem, !insn.addr !899
  store i64 %31, i64* %rdi.1.reg2mem, !insn.addr !899
  br i1 %or.cond, label %dec_label_pc_3d04, label %dec_label_pc_3c69, !insn.addr !899

dec_label_pc_3c69:                                ; preds = %dec_label_pc_3975
  %60 = icmp ult i64 %55, %arg5, !insn.addr !901
  %61 = icmp eq i1 %60, false, !insn.addr !902
  store i64 %55, i64* %.reg2mem, !insn.addr !902
  store i64 %arg5, i64* %storemerge6.reg2mem, !insn.addr !902
  br i1 %61, label %dec_label_pc_3ca2, label %dec_label_pc_3c76, !insn.addr !902

dec_label_pc_3c76:                                ; preds = %dec_label_pc_3c69
  %62 = add i64 %55, %arg4, !insn.addr !903
  %63 = inttoptr i64 %62 to i8*, !insn.addr !904
  store i8 0, i8* %63, align 1, !insn.addr !904
  %64 = load i64, i64* %stack_var_-104, align 8, !insn.addr !905
  store i64 %64, i64* %.reg2mem, !insn.addr !906
  store i64 %64, i64* %storemerge6.reg2mem, !insn.addr !906
  br label %dec_label_pc_3ca2, !insn.addr !906

dec_label_pc_3ca2:                                ; preds = %dec_label_pc_3c69, %dec_label_pc_3c76
  %storemerge6.reload = load i64, i64* %storemerge6.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !907
  %65 = icmp eq i64 %.reload, 0, !insn.addr !908
  %66 = icmp eq i64 %arg5, 0, !insn.addr !909
  %or.cond9 = or i1 %66, %65
  %.pre36 = trunc i64 %storemerge6.reload to i32
  store i32 %spec.select30, i32* %stack_var_-228.17.reg2mem, !insn.addr !910
  store i64 %31, i64* %rdi.0.reg2mem, !insn.addr !910
  br i1 %or.cond9, label %dec_label_pc_3cef, label %dec_label_pc_3cb5, !insn.addr !910

dec_label_pc_3cb5:                                ; preds = %dec_label_pc_3ca2
  %67 = inttoptr i64 %arg4 to i64*, !insn.addr !911
  %68 = call i32 @fread(i64* %67, i32 %.pre36, i32 1, %_IO_FILE* %30), !insn.addr !911
  %69 = icmp eq i32 %68, 1, !insn.addr !912
  %spec.select31 = select i1 %69, i32 %spec.select30, i32 -1
  store i32 %spec.select31, i32* %stack_var_-228.17.reg2mem
  store i64 %arg4, i64* %rdi.0.reg2mem
  br label %dec_label_pc_3cef

dec_label_pc_3cef:                                ; preds = %dec_label_pc_3ca2, %dec_label_pc_3cb5
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %stack_var_-228.17.reload = load i32, i32* %stack_var_-228.17.reg2mem
  %70 = sub i32 %56, %.pre36, !insn.addr !913
  store i32 %stack_var_-228.17.reload, i32* %stack_var_-228.18.reg2mem, !insn.addr !913
  store i32 %70, i32* %stack_var_-208.0.reg2mem, !insn.addr !913
  store i64 %rdi.0.reload, i64* %rdi.1.reg2mem, !insn.addr !913
  br label %dec_label_pc_3d04, !insn.addr !913

dec_label_pc_3d04:                                ; preds = %dec_label_pc_3cef, %dec_label_pc_3975
  %rdi.1.reload = load i64, i64* %rdi.1.reg2mem
  %stack_var_-208.0.reload = load i32, i32* %stack_var_-208.0.reg2mem
  %stack_var_-228.18.reload = load i32, i32* %stack_var_-228.18.reg2mem
  %71 = icmp eq i32 %stack_var_-228.18.reload, 0, !insn.addr !914
  %72 = icmp eq i1 %71, false, !insn.addr !915
  %73 = icmp eq i64 %arg6, 0, !insn.addr !916
  %or.cond11 = or i1 %73, %72
  %74 = load i64, i64* %stack_var_-96, align 8
  br i1 %or.cond11, label %dec_label_pc_3df2, label %dec_label_pc_3d1f, !insn.addr !915

dec_label_pc_3d1f:                                ; preds = %dec_label_pc_3d04
  %75 = icmp eq i32 %stack_var_-208.0.reload, 0, !insn.addr !917
  store i64 %74, i64* %.reg2mem37, !insn.addr !918
  store i32 %stack_var_-228.18.reload, i32* %stack_var_-228.19.reg2mem, !insn.addr !918
  store i32 0, i32* %stack_var_-208.1.reg2mem, !insn.addr !918
  br i1 %75, label %dec_label_pc_3d87, label %dec_label_pc_3d4b, !insn.addr !918

dec_label_pc_3d4b:                                ; preds = %dec_label_pc_3d1f
  %76 = inttoptr i64 %rdi.1.reload to %_IO_FILE*, !insn.addr !919
  %77 = call i32 @fseek(%_IO_FILE* %76, i32 %stack_var_-208.0.reload, i32 1), !insn.addr !919
  %78 = icmp eq i32 %77, 0, !insn.addr !920
  %79 = icmp eq i1 %78, false, !insn.addr !921
  %.stack_var_-228.18 = select i1 %79, i32 -1, i32 %stack_var_-228.18.reload
  %stack_var_-208.0. = select i1 %79, i32 %stack_var_-208.0.reload, i32 0
  %.pre = load i64, i64* %stack_var_-96, align 8
  store i64 %.pre, i64* %.reg2mem37, !insn.addr !922
  store i32 %.stack_var_-228.18, i32* %stack_var_-228.19.reg2mem, !insn.addr !922
  store i32 %stack_var_-208.0., i32* %stack_var_-208.1.reg2mem, !insn.addr !922
  br label %dec_label_pc_3d87, !insn.addr !922

dec_label_pc_3d87:                                ; preds = %dec_label_pc_3d4b, %dec_label_pc_3d1f
  %80 = icmp ult i64 %74, %arg7, !insn.addr !923
  %81 = icmp eq i1 %80, false, !insn.addr !924
  %storemerge4 = select i1 %81, i64 %arg7, i64 %74
  %stack_var_-208.1.reload = load i32, i32* %stack_var_-208.1.reg2mem
  %stack_var_-228.19.reload = load i32, i32* %stack_var_-228.19.reg2mem
  %.reload38 = load i64, i64* %.reg2mem37, !insn.addr !925
  %82 = icmp eq i64 %.reload38, 0, !insn.addr !926
  %83 = icmp eq i64 %arg7, 0, !insn.addr !927
  %or.cond13 = or i1 %83, %82
  store i64 %.reload38, i64* %.reg2mem39, !insn.addr !928
  store i32 %stack_var_-228.19.reload, i32* %stack_var_-228.20.reg2mem, !insn.addr !928
  store i64 %rdi.1.reload, i64* %rdi.2.reg2mem, !insn.addr !928
  br i1 %or.cond13, label %dec_label_pc_3dd1, label %dec_label_pc_3d97, !insn.addr !928

dec_label_pc_3d97:                                ; preds = %dec_label_pc_3d87
  %84 = trunc i64 %storemerge4 to i32, !insn.addr !929
  %85 = inttoptr i64 %arg6 to i64*, !insn.addr !930
  %86 = inttoptr i64 %rdi.1.reload to %_IO_FILE*, !insn.addr !930
  %87 = call i32 @fread(i64* %85, i32 %84, i32 1, %_IO_FILE* %86), !insn.addr !930
  %88 = icmp eq i32 %87, 1, !insn.addr !931
  %spec.select32 = select i1 %88, i32 %stack_var_-228.19.reload, i32 -1
  %.pre34 = load i64, i64* %stack_var_-96, align 8
  store i64 %.pre34, i64* %.reg2mem39
  store i32 %spec.select32, i32* %stack_var_-228.20.reg2mem
  store i64 %arg6, i64* %rdi.2.reg2mem
  br label %dec_label_pc_3dd1

dec_label_pc_3dd1:                                ; preds = %dec_label_pc_3d97, %dec_label_pc_3d87
  %rdi.2.reload = load i64, i64* %rdi.2.reg2mem
  %stack_var_-228.20.reload = load i32, i32* %stack_var_-228.20.reg2mem
  %.reload40 = load i64, i64* %.reg2mem39, !insn.addr !932
  %89 = sub i64 %.reload40, %storemerge4, !insn.addr !933
  %90 = trunc i64 %89 to i32
  %91 = add i32 %stack_var_-208.1.reload, %90, !insn.addr !934
  store i32 %stack_var_-228.20.reload, i32* %stack_var_-228.21.reg2mem, !insn.addr !935
  store i64 %rdi.2.reload, i64* %rdi.3.reg2mem, !insn.addr !935
  store i32 %91, i32* %storemerge5.reg2mem, !insn.addr !935
  br label %dec_label_pc_3e07, !insn.addr !935

dec_label_pc_3df2:                                ; preds = %dec_label_pc_3d04
  %92 = trunc i64 %74 to i32
  %93 = add i32 %stack_var_-208.0.reload, %92, !insn.addr !936
  store i32 %stack_var_-228.18.reload, i32* %stack_var_-228.21.reg2mem, !insn.addr !936
  store i64 %rdi.1.reload, i64* %rdi.3.reg2mem, !insn.addr !936
  store i32 %93, i32* %storemerge5.reg2mem, !insn.addr !936
  br label %dec_label_pc_3e07, !insn.addr !936

dec_label_pc_3e07:                                ; preds = %dec_label_pc_3df2, %dec_label_pc_3dd1
  %stack_var_-228.21.reload = load i32, i32* %stack_var_-228.21.reg2mem
  %94 = icmp eq i32 %stack_var_-228.21.reload, 0, !insn.addr !937
  %95 = icmp eq i1 %94, false, !insn.addr !938
  %96 = icmp eq i64 %arg8, 0, !insn.addr !939
  %or.cond15 = or i1 %96, %95
  store i32 %stack_var_-228.21.reload, i32* %stack_var_-228.23.reg2mem, !insn.addr !938
  br i1 %or.cond15, label %dec_label_pc_3f1b, label %dec_label_pc_3e22, !insn.addr !938

dec_label_pc_3e22:                                ; preds = %dec_label_pc_3e07
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %rdi.3.reload = load i64, i64* %rdi.3.reg2mem
  %97 = load i64, i64* %stack_var_-88, align 8, !insn.addr !940
  %98 = icmp ult i64 %97, %arg9, !insn.addr !941
  %99 = icmp eq i1 %98, false, !insn.addr !942
  store i64 %97, i64* %.reg2mem41, !insn.addr !942
  store i64 %arg9, i64* %storemerge3.reg2mem, !insn.addr !942
  br i1 %99, label %dec_label_pc_3e55, label %dec_label_pc_3e2c, !insn.addr !942

dec_label_pc_3e2c:                                ; preds = %dec_label_pc_3e22
  %100 = add i64 %97, %arg8, !insn.addr !943
  %101 = inttoptr i64 %100 to i8*, !insn.addr !944
  store i8 0, i8* %101, align 1, !insn.addr !944
  %102 = load i64, i64* %stack_var_-88, align 8, !insn.addr !945
  store i64 %102, i64* %.reg2mem41, !insn.addr !946
  store i64 %102, i64* %storemerge3.reg2mem, !insn.addr !946
  br label %dec_label_pc_3e55, !insn.addr !946

dec_label_pc_3e55:                                ; preds = %dec_label_pc_3e22, %dec_label_pc_3e2c
  %storemerge3.reload = load i64, i64* %storemerge3.reg2mem
  %.reload42 = load i64, i64* %.reg2mem41
  %103 = icmp eq i32 %storemerge5.reload, 0, !insn.addr !947
  store i64 %.reload42, i64* %.reg2mem43, !insn.addr !948
  store i32 %stack_var_-228.21.reload, i32* %stack_var_-228.22.reg2mem, !insn.addr !948
  br i1 %103, label %dec_label_pc_3e9b, label %dec_label_pc_3e5f, !insn.addr !948

dec_label_pc_3e5f:                                ; preds = %dec_label_pc_3e55
  %104 = inttoptr i64 %rdi.3.reload to %_IO_FILE*, !insn.addr !949
  %105 = call i32 @fseek(%_IO_FILE* %104, i32 %storemerge5.reload, i32 1), !insn.addr !949
  %106 = icmp eq i32 %105, 0, !insn.addr !950
  %107 = icmp eq i1 %106, false, !insn.addr !951
  %.stack_var_-228.21 = select i1 %107, i32 -1, i32 %stack_var_-228.21.reload
  %.pre35 = load i64, i64* %stack_var_-88, align 8
  store i64 %.pre35, i64* %.reg2mem43, !insn.addr !952
  store i32 %.stack_var_-228.21, i32* %stack_var_-228.22.reg2mem, !insn.addr !952
  br label %dec_label_pc_3e9b, !insn.addr !952

dec_label_pc_3e9b:                                ; preds = %dec_label_pc_3e5f, %dec_label_pc_3e55
  %stack_var_-228.22.reload = load i32, i32* %stack_var_-228.22.reg2mem
  %.reload44 = load i64, i64* %.reg2mem43, !insn.addr !953
  %108 = icmp eq i64 %.reload44, 0, !insn.addr !954
  %109 = icmp eq i64 %arg9, 0, !insn.addr !955
  %or.cond17 = or i1 %109, %108
  store i32 %stack_var_-228.22.reload, i32* %stack_var_-228.23.reg2mem, !insn.addr !956
  br i1 %or.cond17, label %dec_label_pc_3f1b, label %dec_label_pc_3eab, !insn.addr !956

dec_label_pc_3eab:                                ; preds = %dec_label_pc_3e9b
  %110 = trunc i64 %storemerge3.reload to i32, !insn.addr !957
  %111 = inttoptr i64 %arg8 to i64*, !insn.addr !958
  %112 = inttoptr i64 %rdi.3.reload to %_IO_FILE*, !insn.addr !958
  %113 = call i32 @fread(i64* %111, i32 %110, i32 1, %_IO_FILE* %112), !insn.addr !958
  %114 = icmp eq i32 %113, 1, !insn.addr !959
  %spec.select33 = select i1 %114, i32 %stack_var_-228.22.reload, i32 -1
  store i32 %spec.select33, i32* %stack_var_-228.23.reg2mem
  br label %dec_label_pc_3f1b

dec_label_pc_3f1b:                                ; preds = %dec_label_pc_3eab, %dec_label_pc_3e07, %dec_label_pc_3e9b
  %stack_var_-228.23.reload = load i32, i32* %stack_var_-228.23.reg2mem
  %115 = icmp eq i32 %stack_var_-228.23.reload, 0, !insn.addr !960
  %116 = icmp eq i1 %115, false, !insn.addr !961
  %117 = icmp eq i64 %arg2, 0, !insn.addr !962
  %or.cond19 = or i1 %117, %116
  br i1 %or.cond19, label %dec_label_pc_3fd3, label %dec_label_pc_3f36, !insn.addr !961

dec_label_pc_3f36:                                ; preds = %dec_label_pc_3f1b
  %118 = load i64, i64* %stack_var_-168, align 8, !insn.addr !963
  %119 = load i64, i64* %stack_var_-160, align 8, !insn.addr !964
  %120 = inttoptr i64 %arg2 to i64*, !insn.addr !965
  store i64 %118, i64* %120, align 8, !insn.addr !965
  %121 = add i64 %arg2, 8, !insn.addr !966
  %122 = inttoptr i64 %121 to i64*, !insn.addr !966
  store i64 %119, i64* %122, align 8, !insn.addr !966
  %123 = load i64, i64* %stack_var_-152, align 8, !insn.addr !967
  %124 = load i64, i64* %stack_var_-144, align 8, !insn.addr !968
  %125 = add i64 %arg2, 16, !insn.addr !969
  %126 = inttoptr i64 %125 to i64*, !insn.addr !969
  store i64 %123, i64* %126, align 8, !insn.addr !969
  %127 = add i64 %arg2, 24, !insn.addr !970
  %128 = inttoptr i64 %127 to i64*, !insn.addr !970
  store i64 %124, i64* %128, align 8, !insn.addr !970
  %129 = load %_IO_FILE*, %_IO_FILE** %stack_var_-136, align 8, !insn.addr !971
  %130 = ptrtoint %_IO_FILE* %129 to i64, !insn.addr !971
  %131 = load i64, i64* %stack_var_-128, align 8, !insn.addr !972
  %132 = add i64 %arg2, 32, !insn.addr !973
  %133 = inttoptr i64 %132 to i64*, !insn.addr !973
  store i64 %130, i64* %133, align 8, !insn.addr !973
  %134 = add i64 %arg2, 40, !insn.addr !974
  %135 = inttoptr i64 %134 to i64*, !insn.addr !974
  store i64 %131, i64* %135, align 8, !insn.addr !974
  %136 = load i64, i64* %stack_var_-120, align 8, !insn.addr !975
  %137 = load i64, i64* %stack_var_-112, align 8, !insn.addr !976
  %138 = add i64 %arg2, 48, !insn.addr !977
  %139 = inttoptr i64 %138 to i64*, !insn.addr !977
  store i64 %136, i64* %139, align 8, !insn.addr !977
  %140 = add i64 %arg2, 56, !insn.addr !978
  %141 = inttoptr i64 %140 to i64*, !insn.addr !978
  store i64 %137, i64* %141, align 8, !insn.addr !978
  %142 = load i64, i64* %stack_var_-104, align 8, !insn.addr !979
  %143 = load i64, i64* %stack_var_-96, align 8, !insn.addr !980
  %144 = add i64 %arg2, 64, !insn.addr !981
  %145 = inttoptr i64 %144 to i64*, !insn.addr !981
  store i64 %142, i64* %145, align 8, !insn.addr !981
  %146 = add i64 %arg2, 72, !insn.addr !982
  %147 = inttoptr i64 %146 to i64*, !insn.addr !982
  store i64 %143, i64* %147, align 8, !insn.addr !982
  %148 = load i64, i64* %stack_var_-88, align 8, !insn.addr !983
  %149 = load i64, i64* %stack_var_-80, align 8, !insn.addr !984
  %150 = add i64 %arg2, 80, !insn.addr !985
  %151 = inttoptr i64 %150 to i64*, !insn.addr !985
  store i64 %148, i64* %151, align 8, !insn.addr !985
  %152 = add i64 %arg2, 88, !insn.addr !986
  %153 = inttoptr i64 %152 to i64*, !insn.addr !986
  store i64 %149, i64* %153, align 8, !insn.addr !986
  %154 = load i64, i64* %stack_var_-72, align 8, !insn.addr !987
  %155 = load i64, i64* %stack_var_-64, align 8, !insn.addr !988
  %156 = add i64 %arg2, 96, !insn.addr !989
  %157 = inttoptr i64 %156 to i64*, !insn.addr !989
  store i64 %154, i64* %157, align 8, !insn.addr !989
  %158 = add i64 %arg2, 104, !insn.addr !990
  %159 = inttoptr i64 %158 to i64*, !insn.addr !990
  store i64 %155, i64* %159, align 8, !insn.addr !990
  %160 = load i64, i64* %stack_var_-56, align 8, !insn.addr !991
  %161 = add i64 %arg2, 112, !insn.addr !992
  %162 = inttoptr i64 %161 to i64*, !insn.addr !992
  store i64 %160, i64* %162, align 8, !insn.addr !992
  %163 = add i64 %arg2, 120, !insn.addr !993
  %164 = inttoptr i64 %163 to i64*, !insn.addr !993
  %165 = add i64 %arg2, 128, !insn.addr !994
  %166 = inttoptr i64 %165 to i64*, !insn.addr !994
  br label %dec_label_pc_3fd3, !insn.addr !994

dec_label_pc_3fd3:                                ; preds = %dec_label_pc_3f36, %dec_label_pc_3f1b
  %167 = icmp eq i64 %arg3, 0, !insn.addr !995
  %or.cond21 = or i1 %167, %116
  br i1 %or.cond21, label %dec_label_pc_3ff7, label %dec_label_pc_3fe6, !insn.addr !996

dec_label_pc_3fe6:                                ; preds = %dec_label_pc_3fd3
  %168 = load i64, i64* %stack_var_-224, align 8, !insn.addr !997
  %169 = inttoptr i64 %arg3 to i64*, !insn.addr !998
  store i64 %168, i64* %169, align 8, !insn.addr !998
  br label %dec_label_pc_3ff7, !insn.addr !998

dec_label_pc_3ff7:                                ; preds = %dec_label_pc_3fe6, %dec_label_pc_3fd3
  %170 = zext i32 %stack_var_-228.23.reload to i64, !insn.addr !999
  store i64 %170, i64* %storemerge.reg2mem, !insn.addr !999
  br label %dec_label_pc_3ffd, !insn.addr !999

dec_label_pc_3ffd:                                ; preds = %dec_label_pc_3858, %dec_label_pc_3ff7
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %171 = call i64 @__readfsqword(i64 40), !insn.addr !1000
  %172 = icmp eq i64 %0, %171, !insn.addr !1000
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !1001
  br i1 %172, label %dec_label_pc_4011, label %dec_label_pc_400c, !insn.addr !1001

dec_label_pc_400c:                                ; preds = %dec_label_pc_3ffd
  call void @__stack_chk_fail(), !insn.addr !1002
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !1002
  br label %dec_label_pc_4011, !insn.addr !1002

dec_label_pc_4011:                                ; preds = %dec_label_pc_400c, %dec_label_pc_3ffd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !1003

; uselistorder directives
  uselistorder i32 %stack_var_-228.23.reload, { 1, 0 }
  uselistorder i32 %stack_var_-228.22.reload, { 1, 0 }
  uselistorder i64 %97, { 1, 0, 2 }
  uselistorder i32 %stack_var_-228.21.reload, { 3, 1, 0, 2 }
  uselistorder i32 %stack_var_-228.19.reload, { 1, 0 }
  uselistorder i64 %storemerge4, { 1, 0 }
  uselistorder i64 %74, { 3, 1, 2, 0 }
  uselistorder i32 %stack_var_-228.18.reload, { 0, 3, 1, 2 }
  uselistorder i32 %stack_var_-208.0.reload, { 3, 2, 0, 1 }
  uselistorder i64 %rdi.1.reload, { 0, 2, 1, 3 }
  uselistorder i32 %56, { 1, 0 }
  uselistorder i64 %55, { 1, 0, 2, 3 }
  uselistorder i32 %spec.select30, { 2, 1, 0, 3 }
  uselistorder i64 %31, { 1, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 11 }
  uselistorder i64* %stack_var_-216, { 1, 0 }
  uselistorder i64* %stack_var_-168, { 1, 0 }
  uselistorder i64* %stack_var_-160, { 1, 0 }
  uselistorder i64* %stack_var_-152, { 1, 0 }
  uselistorder i64* %stack_var_-144, { 1, 0 }
  uselistorder %_IO_FILE** %stack_var_-136, { 1, 0, 2 }
  uselistorder i64* %stack_var_-56, { 1, 0 }
  uselistorder i64* %stack_var_-128, { 1, 0 }
  uselistorder i64* %stack_var_-120, { 1, 0 }
  uselistorder i64* %stack_var_-112, { 1, 0 }
  uselistorder i64* %stack_var_-104, { 1, 2, 3, 0 }
  uselistorder i64* %stack_var_-96, { 3, 0, 1, 4, 2 }
  uselistorder i64* %stack_var_-88, { 2, 0, 3, 4, 1 }
  uselistorder i64* %stack_var_-80, { 1, 0 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i64* %stack_var_-64, { 1, 0 }
  uselistorder i64* %stack_var_-224, { 1, 0 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge6.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-228.17.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rdi.0.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-228.21.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rdi.3.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem41, { 0, 2, 1 }
  uselistorder i64* %storemerge3.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 16, { 2, 1, 3, 4, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 8, 7, 6, 5, 4, 3, 2, 1, 0, 9 }
  uselistorder i64 (i64, i64*)* @unzlocal_getShort, { 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 -103, { 1, 0 }
  uselistorder i64 (i64, i64*)* @unzlocal_getLong, { 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 -1, { 2, 3, 4, 5, 6, 7, 0, 1, 8, 9, 10 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 1, 0, 5, 2, 4, 3, 6, 7 }
  uselistorder i64 %arg9, { 2, 0, 1 }
  uselistorder i64 %arg8, { 1, 0, 2 }
  uselistorder i64 %arg7, { 2, 1, 0 }
  uselistorder i64 %arg5, { 1, 0, 2 }
  uselistorder i64 %arg4, { 0, 2, 1, 3 }
  uselistorder i64 %arg3, { 1, 0 }
  uselistorder i64 %arg2, { 6, 17, 16, 15, 1, 10, 2, 13, 3, 4, 5, 7, 8, 9, 11, 12, 14, 0 }
  uselistorder i64 %arg1, { 1, 2, 3, 4, 5, 0, 6, 8, 7, 9 }
  uselistorder label %dec_label_pc_3ffd, { 1, 0 }
  uselistorder label %dec_label_pc_3f1b, { 0, 2, 1 }
  uselistorder label %dec_label_pc_3e55, { 1, 0 }
  uselistorder label %dec_label_pc_3cef, { 1, 0 }
  uselistorder label %dec_label_pc_3ca2, { 1, 0 }
}

define i64 @unzGetCurrentFileInfo(i64 %arg1, i64* %arg2, i64* %arg3, i64 %arg4, i64 %arg5, i64 %arg6, i32 %arg7, i64 %arg8) local_unnamed_addr {
dec_label_pc_4017:
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg2 to i64
  %2 = sext i32 %arg7 to i64, !insn.addr !1004
  %3 = call i64 @unzlocal_GetCurrentFileInfoInternal(i64 %arg1, i64 %1, i64 0, i64 %0, i64 %arg4, i64 %arg5, i64 %arg6, i64 %2, i64 %arg8), !insn.addr !1004
  ret i64 %3, !insn.addr !1005
}

define i64 @unzGoToFirstFile(i64 %arg1) local_unnamed_addr {
dec_label_pc_4078:
  %storemerge.reg2mem = alloca i64, !insn.addr !1006
  %0 = icmp eq i64 %arg1, 0, !insn.addr !1007
  %1 = icmp eq i1 %0, false, !insn.addr !1008
  store i64 4294967194, i64* %storemerge.reg2mem, !insn.addr !1008
  br i1 %1, label %dec_label_pc_409d, label %dec_label_pc_4117, !insn.addr !1008

dec_label_pc_409d:                                ; preds = %dec_label_pc_4078
  %2 = add i64 %arg1, 72, !insn.addr !1009
  %3 = inttoptr i64 %2 to i64*, !insn.addr !1009
  %4 = load i64, i64* %3, align 8, !insn.addr !1009
  %5 = add i64 %arg1, 40, !insn.addr !1010
  %6 = inttoptr i64 %5 to i64*, !insn.addr !1010
  store i64 %4, i64* %6, align 8, !insn.addr !1010
  %7 = add i64 %arg1, 32, !insn.addr !1011
  %8 = inttoptr i64 %7 to i64*, !insn.addr !1011
  store i64 0, i64* %8, align 8, !insn.addr !1011
  %9 = add i64 %arg1, 216, !insn.addr !1012
  %10 = add i64 %arg1, 80, !insn.addr !1013
  %11 = call i64 @unzlocal_GetCurrentFileInfoInternal(i64 %arg1, i64 %10, i64 %9, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0), !insn.addr !1014
  %12 = trunc i64 %11 to i32, !insn.addr !1015
  %13 = icmp eq i32 %12, 0, !insn.addr !1016
  %14 = zext i1 %13 to i64, !insn.addr !1017
  %15 = add i64 %arg1, 48, !insn.addr !1018
  %16 = inttoptr i64 %15 to i64*, !insn.addr !1018
  store i64 %14, i64* %16, align 8, !insn.addr !1018
  %17 = and i64 %11, 4294967295, !insn.addr !1019
  store i64 %17, i64* %storemerge.reg2mem, !insn.addr !1019
  br label %dec_label_pc_4117, !insn.addr !1019

dec_label_pc_4117:                                ; preds = %dec_label_pc_4078, %dec_label_pc_409d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !1020

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 %arg1, { 6, 0, 5, 4, 3, 2, 1, 7 }
  uselistorder label %dec_label_pc_4117, { 1, 0 }
}

define i64 @unzGoToNextFile(i64 %arg1) local_unnamed_addr {
dec_label_pc_4119:
  %rax.0.reg2mem = alloca i64, !insn.addr !1021
  %0 = icmp eq i64 %arg1, 0, !insn.addr !1022
  %1 = icmp eq i1 %0, false, !insn.addr !1023
  store i64 4294967194, i64* %rax.0.reg2mem, !insn.addr !1023
  br i1 %1, label %dec_label_pc_413a, label %dec_label_pc_4224, !insn.addr !1023

dec_label_pc_413a:                                ; preds = %dec_label_pc_4119
  %2 = add i64 %arg1, 48, !insn.addr !1024
  %3 = inttoptr i64 %2 to i64*, !insn.addr !1024
  %4 = load i64, i64* %3, align 8, !insn.addr !1024
  %5 = icmp eq i64 %4, 0, !insn.addr !1025
  %6 = icmp eq i1 %5, false, !insn.addr !1026
  store i64 4294967196, i64* %rax.0.reg2mem, !insn.addr !1026
  br i1 %6, label %dec_label_pc_4159, label %dec_label_pc_4224, !insn.addr !1026

dec_label_pc_4159:                                ; preds = %dec_label_pc_413a
  %7 = add i64 %arg1, 32, !insn.addr !1027
  %8 = inttoptr i64 %7 to i64*, !insn.addr !1027
  %9 = load i64, i64* %8, align 8, !insn.addr !1027
  %10 = add i64 %9, 1, !insn.addr !1028
  %11 = add i64 %arg1, 8, !insn.addr !1029
  %12 = inttoptr i64 %11 to i64*, !insn.addr !1029
  %13 = load i64, i64* %12, align 8, !insn.addr !1029
  %14 = icmp eq i64 %10, %13, !insn.addr !1030
  %15 = icmp eq i1 %14, false, !insn.addr !1031
  store i64 4294967196, i64* %rax.0.reg2mem, !insn.addr !1031
  br i1 %15, label %dec_label_pc_417c, label %dec_label_pc_4224, !insn.addr !1031

dec_label_pc_417c:                                ; preds = %dec_label_pc_4159
  %16 = add i64 %arg1, 40, !insn.addr !1032
  %17 = inttoptr i64 %16 to i64*, !insn.addr !1032
  %18 = load i64, i64* %17, align 8, !insn.addr !1032
  %19 = add i64 %arg1, 144, !insn.addr !1033
  %20 = inttoptr i64 %19 to i64*, !insn.addr !1033
  %21 = load i64, i64* %20, align 8, !insn.addr !1033
  %22 = add i64 %arg1, 152, !insn.addr !1034
  %23 = inttoptr i64 %22 to i64*, !insn.addr !1034
  %24 = load i64, i64* %23, align 8, !insn.addr !1034
  %25 = add i64 %arg1, 160, !insn.addr !1035
  %26 = inttoptr i64 %25 to i64*, !insn.addr !1035
  %27 = load i64, i64* %26, align 8, !insn.addr !1035
  %28 = add i64 %18, 46, !insn.addr !1036
  %29 = add i64 %28, %21, !insn.addr !1037
  %30 = add i64 %29, %24, !insn.addr !1038
  %31 = add i64 %30, %27, !insn.addr !1039
  store i64 %31, i64* %17, align 8, !insn.addr !1040
  %32 = load i64, i64* %8, align 8, !insn.addr !1041
  %33 = add i64 %32, 1, !insn.addr !1042
  store i64 %33, i64* %8, align 8, !insn.addr !1043
  %34 = add i64 %arg1, 216, !insn.addr !1044
  %35 = add i64 %arg1, 80, !insn.addr !1045
  %36 = call i64 @unzlocal_GetCurrentFileInfoInternal(i64 %arg1, i64 %35, i64 %34, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0), !insn.addr !1046
  %37 = trunc i64 %36 to i32, !insn.addr !1047
  %38 = icmp eq i32 %37, 0, !insn.addr !1048
  %39 = zext i1 %38 to i64, !insn.addr !1049
  store i64 %39, i64* %3, align 8, !insn.addr !1050
  %40 = and i64 %36, 4294967295, !insn.addr !1051
  store i64 %40, i64* %rax.0.reg2mem, !insn.addr !1051
  br label %dec_label_pc_4224, !insn.addr !1051

dec_label_pc_4224:                                ; preds = %dec_label_pc_4159, %dec_label_pc_413a, %dec_label_pc_4119, %dec_label_pc_417c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !1052

; uselistorder directives
  uselistorder i64* %8, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 1, 2, 3 }
  uselistorder i64 4294967295, { 3, 4, 5, 0, 1, 6, 2 }
  uselistorder i64 (i64, i64, i64, i64, i64, i64, i64, i64, i64)* @unzlocal_GetCurrentFileInfoInternal, { 2, 1, 0 }
  uselistorder i64 %arg1, { 0, 2, 1, 4, 3, 6, 5, 8, 7, 9, 10 }
  uselistorder label %dec_label_pc_4224, { 3, 0, 1, 2 }
}

define i64 @unzCloseCurrentFile(i64 %arg1) local_unnamed_addr {
dec_label_pc_4226:
  %rax.0.reg2mem = alloca i64, !insn.addr !1053
  %0 = icmp eq i64 %arg1, 0, !insn.addr !1054
  %1 = icmp eq i1 %0, false, !insn.addr !1055
  store i64 4294967194, i64* %rax.0.reg2mem, !insn.addr !1055
  br i1 %1, label %dec_label_pc_424e, label %dec_label_pc_42ed, !insn.addr !1055

dec_label_pc_424e:                                ; preds = %dec_label_pc_4226
  %2 = add i64 %arg1, 224, !insn.addr !1056
  %3 = inttoptr i64 %2 to i64*, !insn.addr !1056
  %4 = load i64, i64* %3, align 8, !insn.addr !1056
  %5 = icmp eq i64 %4, 0, !insn.addr !1057
  %6 = icmp eq i1 %5, false, !insn.addr !1058
  store i64 4294967194, i64* %rax.0.reg2mem, !insn.addr !1058
  br i1 %6, label %dec_label_pc_4273, label %dec_label_pc_42ed, !insn.addr !1058

dec_label_pc_4273:                                ; preds = %dec_label_pc_424e
  %7 = inttoptr i64 %4 to i64*, !insn.addr !1059
  %8 = load i64, i64* %7, align 8, !insn.addr !1059
  %9 = icmp eq i64 %8, 0, !insn.addr !1060
  br i1 %9, label %dec_label_pc_428e, label %dec_label_pc_427f, !insn.addr !1061

dec_label_pc_427f:                                ; preds = %dec_label_pc_4273
  %10 = inttoptr i64 %8 to i64*, !insn.addr !1062
  call void @free(i64* %10), !insn.addr !1062
  br label %dec_label_pc_428e, !insn.addr !1062

dec_label_pc_428e:                                ; preds = %dec_label_pc_427f, %dec_label_pc_4273
  store i64 0, i64* %7, align 8, !insn.addr !1063
  %11 = add i64 %4, 128, !insn.addr !1064
  %12 = inttoptr i64 %11 to i64*, !insn.addr !1064
  %13 = load i64, i64* %12, align 8, !insn.addr !1064
  %14 = icmp eq i64 %13, 0, !insn.addr !1065
  br i1 %14, label %dec_label_pc_42db, label %dec_label_pc_42a9, !insn.addr !1066

dec_label_pc_42a9:                                ; preds = %dec_label_pc_428e
  %15 = add i64 %4, 8, !insn.addr !1067
  %16 = call i64 @inflateEnd(i64 %15), !insn.addr !1068
  br label %dec_label_pc_42db, !insn.addr !1068

dec_label_pc_42db:                                ; preds = %dec_label_pc_42a9, %dec_label_pc_428e
  store i64 0, i64* %12, align 8, !insn.addr !1069
  call void @free(i64* nonnull %7), !insn.addr !1070
  store i64 0, i64* %3, align 8, !insn.addr !1071
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !1072
  br label %dec_label_pc_42ed, !insn.addr !1072

dec_label_pc_42ed:                                ; preds = %dec_label_pc_424e, %dec_label_pc_4226, %dec_label_pc_42db
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !1073

; uselistorder directives
  uselistorder i64 %4, { 1, 0, 2, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 128, { 4, 5, 6, 0, 1, 3, 2 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 7, 6, 5, 4, 3, 8 }
  uselistorder label %dec_label_pc_42ed, { 2, 0, 1 }
}

define i64 @inflate_blocks_reset(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_42ef:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !1074
  %.reg2mem = alloca i32, !insn.addr !1074
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = icmp eq i64 %arg3, 0, !insn.addr !1075
  br i1 %2, label %dec_label_pc_42ef.dec_label_pc_431d_crit_edge, label %dec_label_pc_430e, !insn.addr !1076

dec_label_pc_42ef.dec_label_pc_431d_crit_edge:    ; preds = %dec_label_pc_42ef
  %3 = trunc i64 %1 to i32
  store i32 %3, i32* %.reg2mem
  br label %dec_label_pc_431d

dec_label_pc_430e:                                ; preds = %dec_label_pc_42ef
  %4 = add i64 %arg1, 104, !insn.addr !1077
  %5 = inttoptr i64 %4 to i64*, !insn.addr !1077
  %6 = load i64, i64* %5, align 8, !insn.addr !1077
  %7 = inttoptr i64 %arg3 to i64*, !insn.addr !1078
  store i64 %6, i64* %7, align 8, !insn.addr !1078
  %.phi.trans.insert = bitcast i64* %rdi to i32*
  %.pre = load i32, i32* %.phi.trans.insert, align 8
  store i32 %.pre, i32* %.reg2mem, !insn.addr !1078
  br label %dec_label_pc_431d, !insn.addr !1078

dec_label_pc_431d:                                ; preds = %dec_label_pc_42ef.dec_label_pc_431d_crit_edge, %dec_label_pc_430e
  %.reload = load i32, i32* %.reg2mem, !insn.addr !1079
  %8 = icmp eq i32 %.reload, 6, !insn.addr !1080
  %9 = icmp eq i1 %8, false, !insn.addr !1081
  br i1 %9, label %dec_label_pc_4375, label %dec_label_pc_435e, !insn.addr !1081

dec_label_pc_435e:                                ; preds = %dec_label_pc_431d
  %10 = add i64 %arg1, 8, !insn.addr !1082
  %11 = inttoptr i64 %10 to i64*, !insn.addr !1082
  %12 = load i64, i64* %11, align 8, !insn.addr !1082
  %13 = call i64 @inflate_codes_free(i64 %12, i64 %arg2), !insn.addr !1083
  br label %dec_label_pc_4375, !insn.addr !1083

dec_label_pc_4375:                                ; preds = %dec_label_pc_435e, %dec_label_pc_431d
  %14 = inttoptr i64 %arg1 to i32*, !insn.addr !1084
  store i32 0, i32* %14, align 4, !insn.addr !1084
  %15 = add i64 %arg1, 44, !insn.addr !1085
  %16 = inttoptr i64 %15 to i32*, !insn.addr !1085
  store i32 0, i32* %16, align 4, !insn.addr !1085
  %17 = add i64 %arg1, 48, !insn.addr !1086
  %18 = inttoptr i64 %17 to i64*, !insn.addr !1086
  store i64 0, i64* %18, align 8, !insn.addr !1086
  %19 = add i64 %arg1, 64, !insn.addr !1087
  %20 = inttoptr i64 %19 to i64*, !insn.addr !1087
  %21 = load i64, i64* %20, align 8, !insn.addr !1087
  %22 = add i64 %arg1, 88, !insn.addr !1088
  %23 = inttoptr i64 %22 to i64*, !insn.addr !1088
  store i64 %21, i64* %23, align 8, !insn.addr !1088
  %24 = add i64 %arg1, 80, !insn.addr !1089
  %25 = inttoptr i64 %24 to i64*, !insn.addr !1089
  store i64 %21, i64* %25, align 8, !insn.addr !1089
  %26 = add i64 %arg1, 96, !insn.addr !1090
  %27 = inttoptr i64 %26 to i64*, !insn.addr !1090
  %28 = load i64, i64* %27, align 8, !insn.addr !1090
  %29 = icmp eq i64 %28, 0, !insn.addr !1091
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !1092
  br i1 %29, label %dec_label_pc_43f4, label %dec_label_pc_43c3, !insn.addr !1092

dec_label_pc_43c3:                                ; preds = %dec_label_pc_4375
  %30 = add i64 %arg1, 104, !insn.addr !1093
  %31 = inttoptr i64 %30 to i64*, !insn.addr !1093
  store i64 %28, i64* %31, align 8, !insn.addr !1093
  %32 = add i64 %arg2, 96, !insn.addr !1094
  %33 = inttoptr i64 %32 to i64*, !insn.addr !1094
  store i64 %28, i64* %33, align 8, !insn.addr !1094
  store i64 %arg2, i64* %rax.0.reg2mem, !insn.addr !1094
  br label %dec_label_pc_43f4, !insn.addr !1094

dec_label_pc_43f4:                                ; preds = %dec_label_pc_43c3, %dec_label_pc_4375
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !1095

; uselistorder directives
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i64 64, { 3, 4, 5, 0, 2, 1 }
  uselistorder i64 48, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64 8, { 4, 5, 6, 8, 7, 9, 10, 11, 0, 1, 2, 3 }
  uselistorder i64 %arg2, { 0, 2, 1 }
  uselistorder i64 %arg1, { 2, 3, 4, 6, 5, 7, 8, 9, 1, 0 }
  uselistorder label %dec_label_pc_431d, { 1, 0 }
}

define i64 @inflate_blocks_free(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_43f7:
  %0 = call i64 @inflate_blocks_reset(i64 %arg1, i64 %arg2, i64 0), !insn.addr !1096
  ret i64 0, !insn.addr !1097
}

define i64 @inflate_codes_free(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_4486:
  %0 = add i64 %arg2, 80, !insn.addr !1098
  %1 = inttoptr i64 %0 to i64*, !insn.addr !1098
  %2 = load i64, i64* %1, align 8, !insn.addr !1098
  ret i64 %2, !insn.addr !1099
}

define i64 @inflateEnd(i64 %arg1) local_unnamed_addr {
dec_label_pc_44b9:
  %storemerge.reg2mem = alloca i64, !insn.addr !1100
  %0 = icmp eq i64 %arg1, 0, !insn.addr !1101
  store i64 4294967294, i64* %storemerge.reg2mem, !insn.addr !1102
  br i1 %0, label %dec_label_pc_454e, label %dec_label_pc_44d0, !insn.addr !1102

dec_label_pc_44d0:                                ; preds = %dec_label_pc_44b9
  %1 = add i64 %arg1, 56, !insn.addr !1103
  %2 = inttoptr i64 %1 to i64*, !insn.addr !1103
  %3 = load i64, i64* %2, align 8, !insn.addr !1103
  %4 = icmp eq i64 %3, 0, !insn.addr !1104
  store i64 4294967294, i64* %storemerge.reg2mem, !insn.addr !1105
  br i1 %4, label %dec_label_pc_454e, label %dec_label_pc_44dd, !insn.addr !1105

dec_label_pc_44dd:                                ; preds = %dec_label_pc_44d0
  %5 = add i64 %arg1, 72, !insn.addr !1106
  %6 = inttoptr i64 %5 to i64*, !insn.addr !1106
  %7 = load i64, i64* %6, align 8, !insn.addr !1106
  %8 = icmp eq i64 %7, 0, !insn.addr !1107
  %9 = icmp eq i1 %8, false, !insn.addr !1108
  store i64 4294967294, i64* %storemerge.reg2mem, !insn.addr !1108
  br i1 %9, label %dec_label_pc_44f1, label %dec_label_pc_454e, !insn.addr !1108

dec_label_pc_44f1:                                ; preds = %dec_label_pc_44dd
  %10 = add i64 %3, 32, !insn.addr !1109
  %11 = inttoptr i64 %10 to i64*, !insn.addr !1109
  %12 = load i64, i64* %11, align 8, !insn.addr !1109
  %13 = icmp eq i64 %12, 0, !insn.addr !1110
  br i1 %13, label %dec_label_pc_451d, label %dec_label_pc_4502, !insn.addr !1111

dec_label_pc_4502:                                ; preds = %dec_label_pc_44f1
  %14 = call i64 @inflate_blocks_free(i64 %12, i64 %arg1), !insn.addr !1112
  br label %dec_label_pc_451d, !insn.addr !1112

dec_label_pc_451d:                                ; preds = %dec_label_pc_4502, %dec_label_pc_44f1
  store i64 0, i64* %2, align 8, !insn.addr !1113
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !1114
  br label %dec_label_pc_454e, !insn.addr !1114

dec_label_pc_454e:                                ; preds = %dec_label_pc_44b9, %dec_label_pc_44d0, %dec_label_pc_44dd, %dec_label_pc_451d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !1115

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i64 32, { 6, 7, 8, 9, 0, 10, 1, 2, 3, 4, 5 }
  uselistorder i64 4294967294, { 2, 1, 0 }
  uselistorder label %dec_label_pc_454e, { 3, 2, 1, 0 }
}

define i64 @Log_Close() local_unnamed_addr {
dec_label_pc_4550:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !1116
  %0 = load %_IO_FILE*, %_IO_FILE** @global_var_7520, align 8, !insn.addr !1117
  %1 = icmp eq %_IO_FILE* %0, null, !insn.addr !1118
  %2 = icmp eq i1 %1, false, !insn.addr !1119
  br i1 %2, label %dec_label_pc_4575, label %dec_label_pc_4564, !insn.addr !1119

dec_label_pc_4564:                                ; preds = %dec_label_pc_4550
  %3 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_5485, i64 0, i64 0)), !insn.addr !1120
  store i32 %3, i32* %rax.0.in.reg2mem, !insn.addr !1121
  br label %dec_label_pc_45d1, !insn.addr !1121

dec_label_pc_4575:                                ; preds = %dec_label_pc_4550
  %4 = call i32 @fclose(%_IO_FILE* %0), !insn.addr !1122
  %5 = icmp eq i32 %4, 0, !insn.addr !1123
  br i1 %5, label %dec_label_pc_45a8, label %dec_label_pc_4588, !insn.addr !1124

dec_label_pc_4588:                                ; preds = %dec_label_pc_4575
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_549a, i64 0, i64 0), i8* bitcast (i8** @global_var_7120 to i8*)), !insn.addr !1125
  store i32 %6, i32* %rax.0.in.reg2mem, !insn.addr !1126
  br label %dec_label_pc_45d1, !insn.addr !1126

dec_label_pc_45a8:                                ; preds = %dec_label_pc_4575
  store %_IO_FILE* null, %_IO_FILE** @global_var_7520, align 8, !insn.addr !1127
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_54b3, i64 0, i64 0), i8* bitcast (i8** @global_var_7120 to i8*)), !insn.addr !1128
  store i32 %7, i32* %rax.0.in.reg2mem, !insn.addr !1128
  br label %dec_label_pc_45d1, !insn.addr !1128

dec_label_pc_45d1:                                ; preds = %dec_label_pc_45a8, %dec_label_pc_4588, %dec_label_pc_4564
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !1129

; uselistorder directives
  uselistorder i32* %rax.0.in.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 5, 2, 1, 0, 3, 4, 6 }
}

define i64 @Log_UnifyEndOfLine(i64* %arg1) local_unnamed_addr {
dec_label_pc_45d3:
  %.lcssa.reg2mem = alloca i8, !insn.addr !1130
  %stack_var_-12.0.reg2mem = alloca i32, !insn.addr !1130
  %storemerge1.reg2mem = alloca i32, !insn.addr !1130
  %.reg2mem10 = alloca i64, !insn.addr !1130
  %.reg2mem8 = alloca i64, !insn.addr !1130
  %.reg2mem6 = alloca i8*, !insn.addr !1130
  %.reg2mem = alloca i8, !insn.addr !1130
  %0 = ptrtoint i64* %arg1 to i64
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !1131
  %2 = load i8, i8* %1, align 1, !insn.addr !1131
  %3 = icmp eq i8 %2, 0, !insn.addr !1132
  %4 = icmp eq i1 %3, false, !insn.addr !1133
  store i8 %2, i8* %.reg2mem, !insn.addr !1133
  store i8* %1, i8** %.reg2mem6, !insn.addr !1133
  store i64 %0, i64* %.reg2mem8, !insn.addr !1133
  store i64 0, i64* %.reg2mem10, !insn.addr !1133
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !1133
  store i8 %2, i8* %.lcssa.reg2mem, !insn.addr !1133
  br i1 %4, label %dec_label_pc_45ef, label %dec_label_pc_4691, !insn.addr !1133

dec_label_pc_45ef:                                ; preds = %dec_label_pc_45d3, %dec_label_pc_4675
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i8, i8* %.reg2mem
  %5 = icmp eq i8 %.reload, 10, !insn.addr !1134
  %6 = icmp eq i1 %5, false, !insn.addr !1135
  store i32 %storemerge1.reload, i32* %stack_var_-12.0.reg2mem, !insn.addr !1135
  br i1 %6, label %dec_label_pc_4675, label %dec_label_pc_4603, !insn.addr !1135

dec_label_pc_4603:                                ; preds = %dec_label_pc_45ef
  %.reload11 = load i64, i64* %.reg2mem10
  %.reload9 = load i64, i64* %.reg2mem8
  %.reload7 = load i8*, i8** %.reg2mem6
  %7 = icmp slt i32 %storemerge1.reload, 1, !insn.addr !1136
  %.pre = add i64 %.reload11, %0
  br i1 %7, label %dec_label_pc_4620, label %dec_label_pc_4609, !insn.addr !1136

dec_label_pc_4609:                                ; preds = %dec_label_pc_4603
  %8 = add i64 %.pre, -1, !insn.addr !1137
  %9 = inttoptr i64 %8 to i8*, !insn.addr !1138
  %10 = load i8, i8* %9, align 1, !insn.addr !1138
  %11 = icmp eq i8 %10, 13, !insn.addr !1139
  store i32 %storemerge1.reload, i32* %stack_var_-12.0.reg2mem, !insn.addr !1140
  br i1 %11, label %dec_label_pc_4675, label %dec_label_pc_4620, !insn.addr !1140

dec_label_pc_4620:                                ; preds = %dec_label_pc_4603, %dec_label_pc_4609
  %12 = call i32 @strlen(i8* %.reload7), !insn.addr !1141
  %13 = add i32 %12, 1, !insn.addr !1142
  %14 = add i64 %.pre, 1, !insn.addr !1143
  %15 = inttoptr i64 %14 to i64*, !insn.addr !1144
  %16 = inttoptr i64 %.reload9 to i64*, !insn.addr !1144
  %17 = call i64* @memmove(i64* %15, i64* %16, i32 %13), !insn.addr !1144
  store i8 13, i8* %.reload7, align 1, !insn.addr !1145
  %18 = add i32 %storemerge1.reload, 1, !insn.addr !1146
  store i32 %18, i32* %stack_var_-12.0.reg2mem, !insn.addr !1146
  br label %dec_label_pc_4675, !insn.addr !1146

dec_label_pc_4675:                                ; preds = %dec_label_pc_4620, %dec_label_pc_4609, %dec_label_pc_45ef
  %stack_var_-12.0.reload = load i32, i32* %stack_var_-12.0.reg2mem
  %19 = add i32 %stack_var_-12.0.reload, 1, !insn.addr !1147
  %20 = sext i32 %19 to i64, !insn.addr !1148
  %21 = add i64 %20, %0, !insn.addr !1149
  %22 = inttoptr i64 %21 to i8*, !insn.addr !1131
  %23 = load i8, i8* %22, align 1, !insn.addr !1131
  %24 = icmp eq i8 %23, 0, !insn.addr !1132
  %25 = icmp eq i1 %24, false, !insn.addr !1133
  store i8 %23, i8* %.reg2mem, !insn.addr !1133
  store i8* %22, i8** %.reg2mem6, !insn.addr !1133
  store i64 %21, i64* %.reg2mem8, !insn.addr !1133
  store i64 %20, i64* %.reg2mem10, !insn.addr !1133
  store i32 %19, i32* %storemerge1.reg2mem, !insn.addr !1133
  store i8 %23, i8* %.lcssa.reg2mem, !insn.addr !1133
  br i1 %25, label %dec_label_pc_45ef, label %dec_label_pc_4691, !insn.addr !1133

dec_label_pc_4691:                                ; preds = %dec_label_pc_4675, %dec_label_pc_45d3
  %.lcssa.reload = load i8, i8* %.lcssa.reg2mem
  %26 = zext i8 %.lcssa.reload to i64, !insn.addr !1131
  ret i64 %26, !insn.addr !1150

; uselistorder directives
  uselistorder i32 %storemerge1.reload, { 3, 0, 2, 1 }
  uselistorder i64 %0, { 1, 2, 0 }
  uselistorder i8* %.reg2mem, { 2, 0, 1 }
  uselistorder i8** %.reg2mem6, { 2, 0, 1 }
  uselistorder i64* %.reg2mem8, { 2, 0, 1 }
  uselistorder i64* %.reg2mem10, { 2, 0, 1 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-12.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i64 1, { 9, 13, 14, 10, 11, 15, 25, 8, 7, 6, 0, 16, 17, 18, 19, 5, 4, 20, 21, 22, 23, 1, 12, 2, 24, 3 }
  uselistorder i32 (i8*)* @strlen, { 4, 3, 2, 0, 1, 9, 8, 7, 6, 5, 10 }
  uselistorder i8 13, { 1, 0 }
  uselistorder i64 -1, { 0, 2, 3, 1 }
  uselistorder i32 0, { 0, 35, 36, 37, 38, 39, 40, 41, 19, 42, 18, 43, 1, 20, 44, 45, 16, 46, 47, 21, 9, 17, 22, 48, 49, 14, 15, 50, 23, 51, 24, 25, 26, 61, 62, 27, 2, 28, 3, 63, 29, 52, 30, 53, 11, 10, 12, 54, 31, 56, 32, 57, 58, 4, 59, 5, 55, 7, 6, 64, 13, 60, 8, 34, 33 }
  uselistorder i1 false, { 18, 17, 5, 19, 21, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 33, 32, 34, 35, 36, 37, 38, 39, 40, 52, 53, 45, 41, 42, 43, 46, 16, 44, 6, 7, 47, 48, 49, 50, 51, 54, 55, 14, 8, 87, 88, 79, 80, 81, 82, 83, 56, 57, 58, 59, 60, 15, 61, 62, 75, 76, 11, 63, 1, 10, 64, 4, 0, 65, 66, 67, 2, 68, 69, 70, 71, 72, 74, 73, 9, 12, 84, 86, 85, 78, 77, 3, 13, 91, 89, 90, 92 }
  uselistorder label %dec_label_pc_4620, { 1, 0 }
  uselistorder label %dec_label_pc_45ef, { 1, 0 }
}

define i64 @Log_Write(i64* %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_4695:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !1151
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-2248 = alloca i64, align 8
  %stack_var_-2272 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !1152
  %12 = icmp eq i8 %11, 0, !insn.addr !1152
  br i1 %12, label %dec_label_pc_46f2, label %dec_label_pc_46d2, !insn.addr !1153

dec_label_pc_46d2:                                ; preds = %dec_label_pc_4695
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !1154
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !1155
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !1156
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !1157
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !1158
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !1159
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !1160
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !1161
  br label %dec_label_pc_46f2, !insn.addr !1161

dec_label_pc_46f2:                                ; preds = %dec_label_pc_46d2, %dec_label_pc_4695
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !1162
  %22 = load %_IO_FILE*, %_IO_FILE** @global_var_7520, align 8, !insn.addr !1163
  %23 = icmp eq %_IO_FILE* %22, null, !insn.addr !1164
  br i1 %23, label %dec_label_pc_479b, label %dec_label_pc_4714, !insn.addr !1165

dec_label_pc_4714:                                ; preds = %dec_label_pc_46f2
  store i32 8, i32* %stack_var_-2272, align 4, !insn.addr !1166
  %24 = ptrtoint i32* %stack_var_-2272 to i64, !insn.addr !1167
  %25 = bitcast i64* %stack_var_-2248 to i8*, !insn.addr !1168
  %26 = bitcast i64* %arg1 to i8*, !insn.addr !1168
  %27 = call i32 @vsprintf(i8* nonnull %25, i8* %26, i64 %24), !insn.addr !1168
  %28 = call i64 @Log_UnifyEndOfLine(i64* nonnull %stack_var_-2248), !insn.addr !1169
  %29 = load %_IO_FILE*, %_IO_FILE** @global_var_7520, align 8, !insn.addr !1170
  %30 = call i32 @fputs(i8* nonnull %25, %_IO_FILE* %29), !insn.addr !1171
  %31 = load %_IO_FILE*, %_IO_FILE** @global_var_7520, align 8, !insn.addr !1172
  %32 = call i32 @fflush(%_IO_FILE* %31), !insn.addr !1173
  br label %dec_label_pc_479b, !insn.addr !1174

dec_label_pc_479b:                                ; preds = %dec_label_pc_46f2, %dec_label_pc_4714
  %33 = call i64 @__readfsqword(i64 40), !insn.addr !1175
  %34 = icmp eq i64 %21, %33, !insn.addr !1175
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !1176
  br i1 %34, label %dec_label_pc_47b2, label %dec_label_pc_47ad, !insn.addr !1176

dec_label_pc_47ad:                                ; preds = %dec_label_pc_479b
  call void @__stack_chk_fail(), !insn.addr !1177
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !1177
  br label %dec_label_pc_47b2, !insn.addr !1177

dec_label_pc_47b2:                                ; preds = %dec_label_pc_47ad, %dec_label_pc_479b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !1178

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 1, 2, 3, 4, 5, 15, 6, 7, 8, 9, 16, 10, 11, 12, 13, 14 }
  uselistorder void ()* @__stack_chk_fail, { 0, 1, 9, 2, 8, 10, 7, 6, 11, 4, 12, 5, 3, 13, 14 }
  uselistorder i64 0, { 0, 1, 69, 70, 71, 72, 73, 74, 2, 116, 117, 118, 119, 120, 48, 91, 3, 113, 114, 115, 4, 121, 122, 123, 124, 125, 126, 127, 75, 76, 77, 94, 93, 92, 128, 129, 78, 79, 80, 97, 96, 95, 130, 131, 98, 61, 62, 63, 132, 64, 65, 133, 66, 67, 134, 68, 135, 5, 136, 6, 137, 138, 99, 8, 53, 140, 7, 81, 82, 139, 9, 11, 10, 12, 13, 14, 83, 84, 85, 86, 15, 100, 54, 156, 147, 148, 17, 18, 19, 16, 50, 149, 150, 151, 152, 153, 154, 101, 21, 22, 23, 20, 51, 155, 141, 57, 102, 28, 26, 29, 56, 30, 25, 55, 27, 31, 24, 87, 88, 143, 58, 59, 60, 103, 105, 104, 144, 145, 33, 52, 32, 38, 37, 36, 34, 39, 35, 142, 42, 40, 41, 106, 146, 43, 89, 90, 157, 158, 159, 45, 46, 44, 160, 49, 47, 161, 107, 108, 109, 110, 111, 112 }
  uselistorder i32 (i8*, i8*, i64)* @vsprintf, { 0, 2, 1, 3 }
  uselistorder %_IO_FILE* null, { 0, 2, 1, 3, 4, 5 }
  uselistorder %_IO_FILE** @global_var_7520, { 4, 3, 2, 1, 0 }
  uselistorder i64 40, { 0, 1, 29, 30, 2, 31, 32, 3, 4, 33, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28 }
  uselistorder i8 0, { 11, 10, 1, 12, 13, 14, 15, 16, 17, 18, 19, 2, 29, 30, 26, 0, 6, 20, 4, 22, 21, 5, 25, 23, 24, 8, 3, 7, 27, 28, 31, 9 }
  uselistorder label %dec_label_pc_479b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_47b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !1179

; uselistorder directives
  uselistorder i32 1, { 12, 197, 196, 15, 11, 2, 252, 253, 168, 169, 22, 21, 20, 19, 18, 17, 16, 23, 24, 186, 26, 25, 10, 27, 28, 29, 170, 173, 174, 171, 175, 176, 172, 177, 213, 212, 211, 210, 209, 188, 208, 207, 206, 205, 204, 203, 202, 201, 200, 199, 198, 53, 52, 51, 50, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 54, 55, 221, 220, 219, 218, 217, 216, 215, 214, 58, 57, 56, 178, 179, 64, 63, 62, 61, 60, 59, 180, 222, 65, 181, 223, 66, 68, 67, 225, 224, 69, 9, 1, 182, 227, 226, 8, 0, 70, 7, 74, 73, 72, 71, 232, 231, 230, 229, 228, 79, 78, 77, 76, 75, 258, 259, 183, 238, 237, 236, 235, 234, 233, 100, 99, 98, 97, 96, 95, 94, 93, 92, 91, 90, 89, 88, 87, 86, 85, 84, 83, 82, 81, 80, 14, 6, 184, 191, 190, 239, 189, 111, 110, 109, 108, 107, 106, 105, 104, 103, 102, 101, 13, 5, 255, 256, 243, 242, 194, 193, 241, 240, 192, 116, 115, 114, 113, 112, 254, 244, 195, 142, 141, 140, 139, 138, 137, 136, 135, 134, 133, 132, 131, 130, 129, 128, 127, 126, 125, 124, 123, 122, 121, 120, 119, 118, 117, 260, 261, 150, 149, 148, 147, 146, 145, 144, 143, 247, 246, 245, 151, 257, 153, 155, 154, 152, 248, 156, 185, 250, 249, 187, 166, 165, 164, 163, 162, 161, 160, 159, 158, 157, 4, 3, 251, 167 }
}

declare void @globfree(%_TYPEDEF_glob_t*) local_unnamed_addr

declare void @free(i64*) local_unnamed_addr

declare i32 @strcasecmp(i8*, i8*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @toupper(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fputs(i8*, %_IO_FILE*) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fflush(%_IO_FILE*) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare i64* @memmove(i64*, i64*, i32) local_unnamed_addr

declare i32 @vsprintf(i8*, i8*, i64) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strcat(i8*, i8*) local_unnamed_addr

declare i32 @glob(i8*, i32, i32 (i8*, i32)*, %_TYPEDEF_glob_t*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare void @__asm_rep_stosq_memset(i8*, i64, i64) local_unnamed_addr

declare i64 @__asm_movaps(i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4548}
!7 = !{i64 4564}
!8 = !{i64 4580}
!9 = !{i64 4596}
!10 = !{i64 4612}
!11 = !{i64 4628}
!12 = !{i64 4644}
!13 = !{i64 4660}
!14 = !{i64 4676}
!15 = !{i64 4692}
!16 = !{i64 4708}
!17 = !{i64 4724}
!18 = !{i64 4740}
!19 = !{i64 4756}
!20 = !{i64 4772}
!21 = !{i64 4788}
!22 = !{i64 4804}
!23 = !{i64 4820}
!24 = !{i64 4836}
!25 = !{i64 4852}
!26 = !{i64 4868}
!27 = !{i64 4884}
!28 = !{i64 4900}
!29 = !{i64 4916}
!30 = !{i64 4932}
!31 = !{i64 4948}
!32 = !{i64 4991}
!33 = !{i64 4997}
!34 = !{i64 5048}
!35 = !{i64 5112}
!36 = !{i64 5124}
!37 = !{i64 5131}
!38 = !{i64 5134}
!39 = !{i64 5145}
!40 = !{i64 5147}
!41 = !{i64 5154}
!42 = !{i64 5159}
!43 = !{i64 5164}
!44 = !{i64 5172}
!45 = !{i64 5176}
!46 = !{i64 5188}
!47 = !{i64 5193}
!48 = !{i64 5236}
!49 = !{i64 5661}
!50 = !{i64 5670}
!51 = !{i64 5198}
!52 = !{i64 5687}
!53 = !{i64 5327}
!54 = !{i64 5342}
!55 = !{i64 5356}
!56 = !{i64 5366}
!57 = !{i64 5374}
!58 = !{i64 5376}
!59 = !{i64 5391}
!60 = !{i64 5404}
!61 = !{i64 5409}
!62 = !{i64 5413}
!63 = !{i64 5416}
!64 = !{i64 5440}
!65 = !{i64 5445}
!66 = !{i64 5449}
!67 = !{i64 5452}
!68 = !{i64 5470}
!69 = !{i64 5472}
!70 = !{i64 5488}
!71 = !{i64 5503}
!72 = !{i64 5515}
!73 = !{i64 5523}
!74 = !{i64 5525}
!75 = !{i64 5533}
!76 = !{i64 5549}
!77 = !{i64 5556}
!78 = !{i64 5586}
!79 = !{i64 5616}
!80 = !{i64 5623}
!81 = !{i64 5626}
!82 = !{i64 5650}
!83 = !{i64 5681}
!84 = !{i64 5683}
!85 = !{i64 5702}
!86 = !{i64 5705}
!87 = !{i64 5708}
!88 = !{i64 5711}
!89 = !{i64 5713}
!90 = !{i64 5730}
!91 = !{i64 5739}
!92 = !{i64 5741}
!93 = !{i64 5751}
!94 = !{i64 5752}
!95 = !{i64 5771}
!96 = !{i64 5786}
!97 = !{i64 5797}
!98 = !{i64 5811}
!99 = !{i64 5813}
!100 = !{i64 5827}
!101 = !{i64 5836}
!102 = !{i64 5838}
!103 = !{i64 5844}
!104 = !{i64 5845}
!105 = !{i64 5963}
!106 = !{i64 5966}
!107 = !{i64 5903}
!108 = !{i64 5908}
!109 = !{i64 5910}
!110 = !{i64 5936}
!111 = !{i64 5931}
!112 = !{i64 5934}
!113 = !{i64 5943}
!114 = !{i64 5945}
!115 = !{i64 5959}
!116 = !{i64 5974}
!117 = !{i64 5975}
!118 = !{i64 6018}
!119 = !{i64 6033}
!120 = !{i64 6075}
!121 = !{i64 6102}
!122 = !{i64 6117}
!123 = !{i64 6126}
!124 = !{i64 6135}
!125 = !{i64 6137}
!126 = !{i64 6143}
!127 = !{i64 6144}
!128 = !{i64 6175}
!129 = !{i64 6189}
!130 = !{i64 6198}
!131 = !{i64 6394}
!132 = !{i64 6228}
!133 = !{i64 6262}
!134 = !{i64 6264}
!135 = !{i64 6287}
!136 = !{i64 6289}
!137 = !{i64 6309}
!138 = !{i64 6315}
!139 = !{i64 6317}
!140 = !{i64 6322}
!141 = !{i64 6324}
!142 = !{i64 6326}
!143 = !{i64 6333}
!144 = !{i64 6340}
!145 = !{i64 6343}
!146 = !{i64 6346}
!147 = !{i64 6348}
!148 = !{i64 6366}
!149 = !{i64 6369}
!150 = !{i64 6371}
!151 = !{i64 6379}
!152 = !{i64 6383}
!153 = !{i64 6410}
!154 = !{i64 6411}
!155 = !{i64 6447}
!156 = !{i64 7499}
!157 = !{i64 7502}
!158 = !{i64 7504}
!159 = !{i64 6416}
!160 = !{i64 6477}
!161 = !{i64 6479}
!162 = !{i64 6551}
!163 = !{i64 6566}
!164 = !{i64 6580}
!165 = !{i64 6595}
!166 = !{i64 6610}
!167 = !{i64 6613}
!168 = !{i64 6615}
!169 = !{i64 6647}
!170 = !{i64 6659}
!171 = !{i64 6667}
!172 = !{i64 6689}
!173 = !{i64 6701}
!174 = !{i64 6711}
!175 = !{i64 6726}
!176 = !{i64 6728}
!177 = !{i64 6730}
!178 = !{i64 6738}
!179 = !{i64 6746}
!180 = !{i64 6761}
!181 = !{i64 6763}
!182 = !{i64 6772}
!183 = !{i64 6776}
!184 = !{i64 6779}
!185 = !{i64 6781}
!186 = !{i64 6803}
!187 = !{i64 6806}
!188 = !{i64 6808}
!189 = !{i64 6814}
!190 = !{i64 7266}
!191 = !{i64 7269}
!192 = !{i64 7271}
!193 = !{i64 6983}
!194 = !{i64 6847}
!195 = !{i64 6865}
!196 = !{i64 6867}
!197 = !{i64 6849}
!198 = !{i64 6887}
!199 = !{i64 6889}
!200 = !{i64 6902}
!201 = !{i64 6906}
!202 = !{i64 6909}
!203 = !{i64 6911}
!204 = !{i64 6931}
!205 = !{i64 6933}
!206 = !{i64 6942}
!207 = !{i64 6946}
!208 = !{i64 6949}
!209 = !{i64 6951}
!210 = !{i64 6964}
!211 = !{i64 6988}
!212 = !{i64 7047}
!213 = !{i64 7049}
!214 = !{i64 7054}
!215 = !{i64 7063}
!216 = !{i64 7069}
!217 = !{i64 7071}
!218 = !{i64 7078}
!219 = !{i64 7087}
!220 = !{i64 7093}
!221 = !{i64 7095}
!222 = !{i64 7100}
!223 = !{i64 7113}
!224 = !{i64 7119}
!225 = !{i64 7121}
!226 = !{i64 7128}
!227 = !{i64 7140}
!228 = !{i64 7148}
!229 = !{i64 7273}
!230 = !{i64 7157}
!231 = !{i64 7176}
!232 = !{i64 7179}
!233 = !{i64 7208}
!234 = !{i64 7210}
!235 = !{i64 7224}
!236 = !{i64 7230}
!237 = !{i64 7232}
!238 = !{i64 7237}
!239 = !{i64 7296}
!240 = !{i64 7355}
!241 = !{i64 7358}
!242 = !{i64 7360}
!243 = !{i64 7318}
!244 = !{i64 7336}
!245 = !{i64 7338}
!246 = !{i64 7320}
!247 = !{i64 7365}
!248 = !{i64 7373}
!249 = !{i64 7381}
!250 = !{i64 7390}
!251 = !{i64 7409}
!252 = !{i64 7412}
!253 = !{i64 7414}
!254 = !{i64 7436}
!255 = !{i64 7438}
!256 = !{i64 7452}
!257 = !{i64 7458}
!258 = !{i64 7460}
!259 = !{i64 7465}
!260 = !{i64 7467}
!261 = !{i64 7476}
!262 = !{i64 7484}
!263 = !{i64 7519}
!264 = !{i64 7528}
!265 = !{i64 7530}
!266 = !{i64 7540}
!267 = !{i64 7541}
!268 = !{i64 7587}
!269 = !{i64 7594}
!270 = !{i64 7619}
!271 = !{i64 7651}
!272 = !{i64 7656}
!273 = !{i64 7662}
!274 = !{i64 7669}
!275 = !{i64 7691}
!276 = !{i64 7696}
!277 = !{i64 7707}
!278 = !{i64 8251}
!279 = !{i64 8258}
!280 = !{i64 8261}
!281 = !{i64 7573}
!282 = !{i64 7754}
!283 = !{i64 7756}
!284 = !{i64 7778}
!285 = !{i64 7787}
!286 = !{i64 7793}
!287 = !{i64 7800}
!288 = !{i64 7816}
!289 = !{i64 7828}
!290 = !{i64 7846}
!291 = !{i64 7851}
!292 = !{i64 7853}
!293 = !{i64 7864}
!294 = !{i64 7869}
!295 = !{i64 7876}
!296 = !{i64 7884}
!297 = !{i64 7821}
!298 = !{i64 7901}
!299 = !{i64 7926}
!300 = !{i64 7951}
!301 = !{i64 7956}
!302 = !{i64 7963}
!303 = !{i64 7983}
!304 = !{i64 7995}
!305 = !{i64 8015}
!306 = !{i64 8027}
!307 = !{i64 8037}
!308 = !{i64 8044}
!309 = !{i64 8069}
!310 = !{i64 8081}
!311 = !{i64 8100}
!312 = !{i64 8107}
!313 = !{i64 8123}
!314 = !{i64 8128}
!315 = !{i64 8135}
!316 = !{i64 8141}
!317 = !{i64 8148}
!318 = !{i64 8159}
!319 = !{i64 8167}
!320 = !{i64 8169}
!321 = !{i64 8176}
!322 = !{i64 8183}
!323 = !{i64 8190}
!324 = !{i64 8199}
!325 = !{i64 8213}
!326 = !{i64 8230}
!327 = !{i64 8235}
!328 = !{i64 8248}
!329 = !{i64 8285}
!330 = !{i64 8280}
!331 = !{i64 8296}
!332 = !{i64 8305}
!333 = !{i64 8307}
!334 = !{i64 8313}
!335 = !{i64 8314}
!336 = !{i64 8335}
!337 = !{i64 8350}
!338 = !{i64 8358}
!339 = !{i64 8383}
!340 = !{i64 8392}
!341 = !{i64 8397}
!342 = !{i64 8421}
!343 = !{i64 8431}
!344 = !{i64 8436}
!345 = !{i64 8460}
!346 = !{i64 8465}
!347 = !{i64 8469}
!348 = !{i64 8471}
!349 = !{i64 8474}
!350 = !{i64 8484}
!351 = !{i64 8489}
!352 = !{i64 8479}
!353 = !{i64 8494}
!354 = !{i64 8496}
!355 = !{i64 8501}
!356 = !{i64 8519}
!357 = !{i64 8524}
!358 = !{i64 8526}
!359 = !{i64 8535}
!360 = !{i64 8562}
!361 = !{i64 8572}
!362 = !{i64 8577}
!363 = !{i64 8580}
!364 = !{i64 8585}
!365 = !{i64 8622}
!366 = !{i64 8631}
!367 = !{i64 8636}
!368 = !{i64 8653}
!369 = !{i64 8603}
!370 = !{i64 8607}
!371 = !{i64 8680}
!372 = !{i64 8693}
!373 = !{i64 8696}
!374 = !{i64 8717}
!375 = !{i64 8744}
!376 = !{i64 8754}
!377 = !{i64 8776}
!378 = !{i64 8783}
!379 = !{i64 8792}
!380 = !{i64 8797}
!381 = !{i64 8999}
!382 = !{i64 8814}
!383 = !{i64 8836}
!384 = !{i64 8847}
!385 = !{i64 8858}
!386 = !{i64 8869}
!387 = !{i64 8878}
!388 = !{i64 8902}
!389 = !{i64 8926}
!390 = !{i64 8928}
!391 = !{i64 8933}
!392 = !{i64 8955}
!393 = !{i64 8979}
!394 = !{i64 8981}
!395 = !{i64 8986}
!396 = !{i64 9012}
!397 = !{i64 9017}
!398 = !{i64 9053}
!399 = !{i64 9062}
!400 = !{i64 9067}
!401 = !{i64 9084}
!402 = !{i64 9034}
!403 = !{i64 9038}
!404 = !{i64 9111}
!405 = !{i64 9124}
!406 = !{i64 9127}
!407 = !{i64 9327}
!408 = !{i64 9148}
!409 = !{i64 9175}
!410 = !{i64 9185}
!411 = !{i64 9216}
!412 = !{i64 9227}
!413 = !{i64 9230}
!414 = !{i64 9254}
!415 = !{i64 9256}
!416 = !{i64 9261}
!417 = !{i64 9283}
!418 = !{i64 9307}
!419 = !{i64 9309}
!420 = !{i64 9314}
!421 = !{i64 9749}
!422 = !{i64 9346}
!423 = !{i64 9357}
!424 = !{i64 9363}
!425 = !{i64 9405}
!426 = !{i64 9410}
!427 = !{i64 9412}
!428 = !{i64 9423}
!429 = !{i64 9428}
!430 = !{i64 9432}
!431 = !{i64 9437}
!432 = !{i64 9454}
!433 = !{i64 9476}
!434 = !{i64 9495}
!435 = !{i64 9500}
!436 = !{i64 9504}
!437 = !{i64 9521}
!438 = !{i64 9552}
!439 = !{i64 9564}
!440 = !{i64 9573}
!441 = !{i64 9602}
!442 = !{i64 9605}
!443 = !{i64 9609}
!444 = !{i64 9634}
!445 = !{i64 9637}
!446 = !{i64 9641}
!447 = !{i64 9669}
!448 = !{i64 9674}
!449 = !{i64 9678}
!450 = !{i64 9684}
!451 = !{i64 9688}
!452 = !{i64 9699}
!453 = !{i64 9704}
!454 = !{i64 9706}
!455 = !{i64 9710}
!456 = !{i64 9714}
!457 = !{i64 9721}
!458 = !{i64 9727}
!459 = !{i64 9735}
!460 = !{i64 9762}
!461 = !{i64 9767}
!462 = !{i64 9775}
!463 = !{i64 9784}
!464 = !{i64 9786}
!465 = !{i64 9796}
!466 = !{i64 9797}
!467 = !{i64 9801}
!468 = !{i64 9805}
!469 = !{i64 9813}
!470 = !{i64 9825}
!471 = !{i64 9828}
!472 = !{i64 9851}
!473 = !{i64 9888}
!474 = !{i64 9912}
!475 = !{i64 9896}
!476 = !{i64 9950}
!477 = !{i64 10543}
!478 = !{i64 10550}
!479 = !{i64 10553}
!480 = !{i64 10009}
!481 = !{i64 9986}
!482 = !{i64 9990}
!483 = !{i64 9993}
!484 = !{i64 10034}
!485 = !{i64 10052}
!486 = !{i64 10078}
!487 = !{i64 10098}
!488 = !{i64 10123}
!489 = !{i64 10143}
!490 = !{i64 10155}
!491 = !{i64 10163}
!492 = !{i64 10179}
!493 = !{i64 10186}
!494 = !{i64 10216}
!495 = !{i64 10246}
!496 = !{i64 10253}
!497 = !{i64 10256}
!498 = !{i64 10288}
!499 = !{i64 10300}
!500 = !{i64 10308}
!501 = !{i64 10320}
!502 = !{i64 10336}
!503 = !{i64 10339}
!504 = !{i64 10346}
!505 = !{i64 10368}
!506 = !{i64 10380}
!507 = !{i64 10402}
!508 = !{i64 10407}
!509 = !{i64 10414}
!510 = !{i64 10422}
!511 = !{i64 10424}
!512 = !{i64 10432}
!513 = !{i64 10448}
!514 = !{i64 10455}
!515 = !{i64 10485}
!516 = !{i64 10515}
!517 = !{i64 10522}
!518 = !{i64 10525}
!519 = !{i64 10527}
!520 = !{i64 10540}
!521 = !{i64 10569}
!522 = !{i64 10574}
!523 = !{i64 10609}
!524 = !{i64 10976}
!525 = !{i64 10983}
!526 = !{i64 10986}
!527 = !{i64 10593}
!528 = !{i64 10668}
!529 = !{i64 10645}
!530 = !{i64 10649}
!531 = !{i64 10652}
!532 = !{i64 10678}
!533 = !{i64 10690}
!534 = !{i64 10698}
!535 = !{i64 10715}
!536 = !{i64 10740}
!537 = !{i64 10752}
!538 = !{i64 10762}
!539 = !{i64 10782}
!540 = !{i64 10794}
!541 = !{i64 10814}
!542 = !{i64 10826}
!543 = !{i64 10843}
!544 = !{i64 10863}
!545 = !{i64 10875}
!546 = !{i64 10888}
!547 = !{i64 10899}
!548 = !{i64 10907}
!549 = !{i64 10923}
!550 = !{i64 10930}
!551 = !{i64 10960}
!552 = !{i64 10973}
!553 = !{i64 11002}
!554 = !{i64 11018}
!555 = !{i64 11027}
!556 = !{i64 11029}
!557 = !{i64 11035}
!558 = !{i64 11036}
!559 = !{i64 11040}
!560 = !{i64 11044}
!561 = !{i64 11052}
!562 = !{i64 11064}
!563 = !{i64 11067}
!564 = !{i64 11080}
!565 = !{i64 11115}
!566 = !{i64 11130}
!567 = !{i64 11155}
!568 = !{i64 11182}
!569 = !{i64 11185}
!570 = !{i64 11197}
!571 = !{i64 11205}
!572 = !{i64 11232}
!573 = !{i64 11237}
!574 = !{i64 11244}
!575 = !{i64 11252}
!576 = !{i64 11258}
!577 = !{i64 11273}
!578 = !{i64 11276}
!579 = !{i64 11278}
!580 = !{i64 11287}
!581 = !{i64 11298}
!582 = !{i64 11301}
!583 = !{i64 11303}
!584 = !{i64 11318}
!585 = !{i64 11359}
!586 = !{i64 11384}
!587 = !{i64 11389}
!588 = !{i64 11406}
!589 = !{i64 11415}
!590 = !{i64 11424}
!591 = !{i64 11426}
!592 = !{i64 11432}
!593 = !{i64 11433}
!594 = !{i64 11485}
!595 = !{i64 11488}
!596 = !{i64 11490}
!597 = !{i64 11454}
!598 = !{i64 11465}
!599 = !{i64 11467}
!600 = !{i64 11456}
!601 = !{i64 11473}
!602 = !{i64 11476}
!603 = !{i64 11495}
!604 = !{i64 11496}
!605 = !{i64 11522}
!606 = !{i64 11537}
!607 = !{i64 11539}
!608 = !{i64 11541}
!609 = !{i64 11544}
!610 = !{i64 11550}
!611 = !{i64 11555}
!612 = !{i64 11565}
!613 = !{i64 11568}
!614 = !{i64 11611}
!615 = !{i64 11627}
!616 = !{i64 11630}
!617 = !{i64 11635}
!618 = !{i64 11693}
!619 = !{i64 11695}
!620 = !{i64 11697}
!621 = !{i64 11701}
!622 = !{i64 11705}
!623 = !{i64 11709}
!624 = !{i64 11713}
!625 = !{i64 11717}
!626 = !{i64 11721}
!627 = !{i64 11725}
!628 = !{i64 11729}
!629 = !{i64 11747}
!630 = !{i64 11792}
!631 = !{i64 11819}
!632 = !{i64 11831}
!633 = !{i64 11849}
!634 = !{i64 11869}
!635 = !{i64 11874}
!636 = !{i64 11884}
!637 = !{i64 11889}
!638 = !{i64 11946}
!639 = !{i64 11948}
!640 = !{i64 11950}
!641 = !{i64 11954}
!642 = !{i64 11958}
!643 = !{i64 11962}
!644 = !{i64 11966}
!645 = !{i64 11970}
!646 = !{i64 11974}
!647 = !{i64 11978}
!648 = !{i64 11982}
!649 = !{i64 12000}
!650 = !{i64 12045}
!651 = !{i64 12072}
!652 = !{i64 12084}
!653 = !{i64 12102}
!654 = !{i64 12122}
!655 = !{i64 12135}
!656 = !{i64 12144}
!657 = !{i64 12146}
!658 = !{i64 12152}
!659 = !{i64 12153}
!660 = !{i64 12180}
!661 = !{i64 12185}
!662 = !{i64 12193}
!663 = !{i64 12200}
!664 = !{i64 12211}
!665 = !{i64 12215}
!666 = !{i64 12221}
!667 = !{i64 12225}
!668 = !{i64 12228}
!669 = !{i64 12230}
!670 = !{i64 12246}
!671 = !{i64 12249}
!672 = !{i64 12265}
!673 = !{i64 12271}
!674 = !{i64 12283}
!675 = !{i64 12287}
!676 = !{i64 12288}
!677 = !{i64 12308}
!678 = !{i64 12347}
!679 = !{i64 12352}
!680 = !{i64 12356}
!681 = !{i64 12364}
!682 = !{i64 12376}
!683 = !{i64 12385}
!684 = !{i64 12387}
!685 = !{i64 12393}
!686 = !{i64 12394}
!687 = !{i64 12414}
!688 = !{i64 12453}
!689 = !{i64 12458}
!690 = !{i64 12461}
!691 = !{i64 12468}
!692 = !{i64 12480}
!693 = !{i64 12489}
!694 = !{i64 12491}
!695 = !{i64 12497}
!696 = !{i64 12498}
!697 = !{i64 12547}
!698 = !{i64 12552}
!699 = !{i64 12554}
!700 = !{i64 12573}
!701 = !{i64 12586}
!702 = !{i64 12590}
!703 = !{i64 12605}
!704 = !{i64 12614}
!705 = !{i64 12619}
!706 = !{i64 12648}
!707 = !{i64 12654}
!708 = !{i64 12658}
!709 = !{i64 12682}
!710 = !{i64 12733}
!711 = !{i64 12738}
!712 = !{i64 12740}
!713 = !{i64 12706}
!714 = !{i64 12710}
!715 = !{i64 12771}
!716 = !{i64 12776}
!717 = !{i64 12780}
!718 = !{i64 12790}
!719 = !{i64 12915}
!720 = !{i64 12917}
!721 = !{i64 12909}
!722 = !{i64 12801}
!723 = !{i64 12811}
!724 = !{i64 12814}
!725 = !{i64 12816}
!726 = !{i64 12831}
!727 = !{i64 12834}
!728 = !{i64 12837}
!729 = !{i64 12839}
!730 = !{i64 12854}
!731 = !{i64 12857}
!732 = !{i64 12860}
!733 = !{i64 12862}
!734 = !{i64 12877}
!735 = !{i64 12880}
!736 = !{i64 12883}
!737 = !{i64 12885}
!738 = !{i64 12897}
!739 = !{i64 12904}
!740 = !{i64 12919}
!741 = !{i64 12924}
!742 = !{i64 12930}
!743 = !{i64 12934}
!744 = !{i64 12963}
!745 = !{i64 12973}
!746 = !{i64 12974}
!747 = !{i64 12997}
!748 = !{i64 13042}
!749 = !{i64 13054}
!750 = !{i64 13062}
!751 = !{i64 13074}
!752 = !{i64 13084}
!753 = !{i64 13089}
!754 = !{i64 13141}
!755 = !{i64 13180}
!756 = !{i64 13219}
!757 = !{i64 13258}
!758 = !{i64 13301}
!759 = !{i64 13340}
!760 = !{i64 13359}
!761 = !{i64 13366}
!762 = !{i64 13373}
!763 = !{i64 13376}
!764 = !{i64 13345}
!765 = !{i64 13185}
!766 = !{i64 13224}
!767 = !{i64 13263}
!768 = !{i64 13306}
!769 = !{i64 13096}
!770 = !{i64 13378}
!771 = !{i64 13390}
!772 = !{i64 13388}
!773 = !{i64 13402}
!774 = !{i64 13436}
!775 = !{i64 13479}
!776 = !{i64 13522}
!777 = !{i64 13541}
!778 = !{i64 13548}
!779 = !{i64 13555}
!780 = !{i64 13558}
!781 = !{i64 13586}
!782 = !{i64 13593}
!783 = !{i64 13605}
!784 = !{i64 13615}
!785 = !{i64 13658}
!786 = !{i64 13695}
!787 = !{i64 13721}
!788 = !{i64 13728}
!789 = !{i64 13731}
!790 = !{i64 13735}
!791 = !{i64 13749}
!792 = !{i64 13753}
!793 = !{i64 13771}
!794 = !{i64 13775}
!795 = !{i64 13793}
!796 = !{i64 13797}
!797 = !{i64 13801}
!798 = !{i64 13808}
!799 = !{i64 13815}
!800 = !{i64 13819}
!801 = !{i64 13837}
!802 = !{i64 13841}
!803 = !{i64 13859}
!804 = !{i64 13863}
!805 = !{i64 13881}
!806 = !{i64 13885}
!807 = !{i64 13903}
!808 = !{i64 13910}
!809 = !{i64 13925}
!810 = !{i64 13932}
!811 = !{i64 13947}
!812 = !{i64 13954}
!813 = !{i64 13969}
!814 = !{i64 13976}
!815 = !{i64 13991}
!816 = !{i64 13998}
!817 = !{i64 14013}
!818 = !{i64 14020}
!819 = !{i64 14035}
!820 = !{i64 14042}
!821 = !{i64 14053}
!822 = !{i64 14060}
!823 = !{i64 14071}
!824 = !{i64 14080}
!825 = !{i64 14082}
!826 = !{i64 14092}
!827 = !{i64 14093}
!828 = !{i64 14109}
!829 = !{i64 14114}
!830 = !{i64 14135}
!831 = !{i64 14142}
!832 = !{i64 14145}
!833 = !{i64 14154}
!834 = !{i64 14169}
!835 = !{i64 14188}
!836 = !{i64 14199}
!837 = !{i64 14200}
!838 = !{i64 14216}
!839 = !{i64 14221}
!840 = !{i64 14246}
!841 = !{i64 14250}
!842 = !{i64 14254}
!843 = !{i64 14257}
!844 = !{i64 14261}
!845 = !{i64 14267}
!846 = !{i64 14288}
!847 = !{i64 14300}
!848 = !{i64 14309}
!849 = !{i64 14316}
!850 = !{i64 14325}
!851 = !{i64 14332}
!852 = !{i64 14339}
!853 = !{i64 14348}
!854 = !{i64 14358}
!855 = !{i64 14365}
!856 = !{i64 14374}
!857 = !{i64 14380}
!858 = !{i64 14387}
!859 = !{i64 14392}
!860 = !{i64 14396}
!861 = !{i64 14402}
!862 = !{i64 14412}
!863 = !{i64 14419}
!864 = !{i64 14423}
!865 = !{i64 14424}
!866 = !{i64 14493}
!867 = !{i64 14529}
!868 = !{i64 14537}
!869 = !{i64 14570}
!870 = !{i64 14581}
!871 = !{i64 14585}
!872 = !{i64 14612}
!873 = !{i64 14617}
!874 = !{i64 14638}
!875 = !{i64 14663}
!876 = !{i64 14668}
!877 = !{i64 14670}
!878 = !{i64 14684}
!879 = !{i64 14691}
!880 = !{i64 14732}
!881 = !{i64 14778}
!882 = !{i64 14824}
!883 = !{i64 14870}
!884 = !{i64 14916}
!885 = !{i64 14935}
!886 = !{i64 14956}
!887 = !{i64 14988}
!888 = !{i64 15034}
!889 = !{i64 15080}
!890 = !{i64 15126}
!891 = !{i64 15172}
!892 = !{i64 15218}
!893 = !{i64 15264}
!894 = !{i64 15310}
!895 = !{i64 15356}
!896 = !{i64 15398}
!897 = !{i64 15417}
!898 = !{i64 15438}
!899 = !{i64 15445}
!900 = !{i64 15451}
!901 = !{i64 15469}
!902 = !{i64 15476}
!903 = !{i64 15489}
!904 = !{i64 15492}
!905 = !{i64 15495}
!906 = !{i64 15506}
!907 = !{i64 15522}
!908 = !{i64 15526}
!909 = !{i64 15531}
!910 = !{i64 15529}
!911 = !{i64 15578}
!912 = !{i64 15583}
!913 = !{i64 15613}
!914 = !{i64 15620}
!915 = !{i64 15627}
!916 = !{i64 15633}
!917 = !{i64 15681}
!918 = !{i64 15689}
!919 = !{i64 15719}
!920 = !{i64 15724}
!921 = !{i64 15726}
!922 = !{i64 15741}
!923 = !{i64 15651}
!924 = !{i64 15655}
!925 = !{i64 15751}
!926 = !{i64 15755}
!927 = !{i64 15760}
!928 = !{i64 15758}
!929 = !{i64 15784}
!930 = !{i64 15804}
!931 = !{i64 15809}
!932 = !{i64 15825}
!933 = !{i64 15829}
!934 = !{i64 15849}
!935 = !{i64 15856}
!936 = !{i64 15872}
!937 = !{i64 15879}
!938 = !{i64 15886}
!939 = !{i64 15892}
!940 = !{i64 15906}
!941 = !{i64 15910}
!942 = !{i64 15914}
!943 = !{i64 15927}
!944 = !{i64 15930}
!945 = !{i64 15933}
!946 = !{i64 15944}
!947 = !{i64 15957}
!948 = !{i64 15965}
!949 = !{i64 15995}
!950 = !{i64 16000}
!951 = !{i64 16002}
!952 = !{i64 16017}
!953 = !{i64 16027}
!954 = !{i64 16031}
!955 = !{i64 16036}
!956 = !{i64 16034}
!957 = !{i64 16060}
!958 = !{i64 16080}
!959 = !{i64 16085}
!960 = !{i64 16155}
!961 = !{i64 16162}
!962 = !{i64 16168}
!963 = !{i64 16189}
!964 = !{i64 16196}
!965 = !{i64 16203}
!966 = !{i64 16206}
!967 = !{i64 16210}
!968 = !{i64 16217}
!969 = !{i64 16224}
!970 = !{i64 16228}
!971 = !{i64 16232}
!972 = !{i64 16236}
!973 = !{i64 16240}
!974 = !{i64 16244}
!975 = !{i64 16248}
!976 = !{i64 16252}
!977 = !{i64 16256}
!978 = !{i64 16260}
!979 = !{i64 16264}
!980 = !{i64 16268}
!981 = !{i64 16272}
!982 = !{i64 16276}
!983 = !{i64 16280}
!984 = !{i64 16284}
!985 = !{i64 16288}
!986 = !{i64 16292}
!987 = !{i64 16296}
!988 = !{i64 16300}
!989 = !{i64 16304}
!990 = !{i64 16308}
!991 = !{i64 16312}
!992 = !{i64 16320}
!993 = !{i64 16324}
!994 = !{i64 16332}
!995 = !{i64 16348}
!996 = !{i64 16346}
!997 = !{i64 16365}
!998 = !{i64 16372}
!999 = !{i64 16375}
!1000 = !{i64 16385}
!1001 = !{i64 16394}
!1002 = !{i64 16396}
!1003 = !{i64 16406}
!1004 = !{i64 16493}
!1005 = !{i64 16503}
!1006 = !{i64 16504}
!1007 = !{i64 16527}
!1008 = !{i64 16532}
!1009 = !{i64 16553}
!1010 = !{i64 16561}
!1011 = !{i64 16569}
!1012 = !{i64 16581}
!1013 = !{i64 16592}
!1014 = !{i64 16630}
!1015 = !{i64 16639}
!1016 = !{i64 16642}
!1017 = !{i64 16649}
!1018 = !{i64 16656}
!1019 = !{i64 16660}
!1020 = !{i64 16664}
!1021 = !{i64 16665}
!1022 = !{i64 16681}
!1023 = !{i64 16686}
!1024 = !{i64 16710}
!1025 = !{i64 16714}
!1026 = !{i64 16717}
!1027 = !{i64 16733}
!1028 = !{i64 16737}
!1029 = !{i64 16745}
!1030 = !{i64 16749}
!1031 = !{i64 16752}
!1032 = !{i64 16768}
!1033 = !{i64 16776}
!1034 = !{i64 16787}
!1035 = !{i64 16801}
!1036 = !{i64 16794}
!1037 = !{i64 16808}
!1038 = !{i64 16811}
!1039 = !{i64 16814}
!1040 = !{i64 16822}
!1041 = !{i64 16830}
!1042 = !{i64 16834}
!1043 = !{i64 16842}
!1044 = !{i64 16850}
!1045 = !{i64 16861}
!1046 = !{i64 16899}
!1047 = !{i64 16908}
!1048 = !{i64 16911}
!1049 = !{i64 16918}
!1050 = !{i64 16925}
!1051 = !{i64 16929}
!1052 = !{i64 16933}
!1053 = !{i64 16934}
!1054 = !{i64 16957}
!1055 = !{i64 16962}
!1056 = !{i64 16986}
!1057 = !{i64 16997}
!1058 = !{i64 17002}
!1059 = !{i64 17015}
!1060 = !{i64 17018}
!1061 = !{i64 17021}
!1062 = !{i64 17033}
!1063 = !{i64 17042}
!1064 = !{i64 17053}
!1065 = !{i64 17060}
!1066 = !{i64 17063}
!1067 = !{i64 17069}
!1068 = !{i64 17076}
!1069 = !{i64 17085}
!1070 = !{i64 17110}
!1071 = !{i64 17119}
!1072 = !{i64 17130}
!1073 = !{i64 17134}
!1074 = !{i64 17135}
!1075 = !{i64 17159}
!1076 = !{i64 17164}
!1077 = !{i64 17170}
!1078 = !{i64 17178}
!1079 = !{i64 17185}
!1080 = !{i64 17241}
!1081 = !{i64 17244}
!1082 = !{i64 17250}
!1083 = !{i64 17264}
!1084 = !{i64 17273}
!1085 = !{i64 17283}
!1086 = !{i64 17294}
!1087 = !{i64 17306}
!1088 = !{i64 17314}
!1089 = !{i64 17330}
!1090 = !{i64 17338}
!1091 = !{i64 17342}
!1092 = !{i64 17345}
!1093 = !{i64 17376}
!1094 = !{i64 17392}
!1095 = !{i64 17398}
!1096 = !{i64 17438}
!1097 = !{i64 17541}
!1098 = !{i64 17574}
!1099 = !{i64 17592}
!1100 = !{i64 17593}
!1101 = !{i64 17609}
!1102 = !{i64 17614}
!1103 = !{i64 17620}
!1104 = !{i64 17624}
!1105 = !{i64 17627}
!1106 = !{i64 17633}
!1107 = !{i64 17637}
!1108 = !{i64 17640}
!1109 = !{i64 17657}
!1110 = !{i64 17661}
!1111 = !{i64 17664}
!1112 = !{i64 17688}
!1113 = !{i64 17729}
!1114 = !{i64 17737}
!1115 = !{i64 17743}
!1116 = !{i64 17744}
!1117 = !{i64 17752}
!1118 = !{i64 17759}
!1119 = !{i64 17762}
!1120 = !{i64 17774}
!1121 = !{i64 17779}
!1122 = !{i64 17791}
!1123 = !{i64 17796}
!1124 = !{i64 17798}
!1125 = !{i64 17825}
!1126 = !{i64 17830}
!1127 = !{i64 17832}
!1128 = !{i64 17868}
!1129 = !{i64 17874}
!1130 = !{i64 17875}
!1131 = !{i64 18054}
!1132 = !{i64 18057}
!1133 = !{i64 18059}
!1134 = !{i64 17919}
!1135 = !{i64 17921}
!1136 = !{i64 17927}
!1137 = !{i64 17942}
!1138 = !{i64 17945}
!1139 = !{i64 17948}
!1140 = !{i64 17950}
!1141 = !{i64 17968}
!1142 = !{i64 17973}
!1143 = !{i64 18003}
!1144 = !{i64 18012}
!1145 = !{i64 18030}
!1146 = !{i64 18033}
!1147 = !{i64 18037}
!1148 = !{i64 18044}
!1149 = !{i64 18051}
!1150 = !{i64 18068}
!1151 = !{i64 18069}
!1152 = !{i64 18126}
!1153 = !{i64 18128}
!1154 = !{i64 18130}
!1155 = !{i64 18134}
!1156 = !{i64 18138}
!1157 = !{i64 18142}
!1158 = !{i64 18146}
!1159 = !{i64 18150}
!1160 = !{i64 18154}
!1161 = !{i64 18158}
!1162 = !{i64 18162}
!1163 = !{i64 18180}
!1164 = !{i64 18187}
!1165 = !{i64 18190}
!1166 = !{i64 18196}
!1167 = !{i64 18241}
!1168 = !{i64 18268}
!1169 = !{i64 18283}
!1170 = !{i64 18288}
!1171 = !{i64 18308}
!1172 = !{i64 18313}
!1173 = !{i64 18323}
!1174 = !{i64 18328}
!1175 = !{i64 18338}
!1176 = !{i64 18347}
!1177 = !{i64 18349}
!1178 = !{i64 18355}
!1179 = !{i64 18368}
