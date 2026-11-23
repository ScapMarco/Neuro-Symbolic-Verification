source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_748 = local_unnamed_addr global i64 16368
@global_var_2010 = constant [31 x i8] c"Error: could not open file %s\0A\00"
@global_var_2031 = constant [4 x i8] c"%s \00"
@global_var_2035 = constant [12 x i8] c"example.csv\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c",\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c"r\00"
@global_var_202f = constant [2 x i8] c",\00"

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

define void @function_10f0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10f0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1100(i32 %c) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i8* @function_1110(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_1160(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i8* @function_1190(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !17
  ret i8* %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5618, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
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

define i64 @csv_create() local_unnamed_addr {
dec_label_pc_1289:
  %0 = call i64* @malloc(i32 16), !insn.addr !33
  %1 = ptrtoint i64* %0 to i64, !insn.addr !33
  store i64 0, i64* %0, align 8, !insn.addr !34
  %2 = add i64 %1, 8, !insn.addr !35
  %3 = inttoptr i64 %2 to i32*, !insn.addr !35
  store i32 0, i32* %3, align 4, !insn.addr !35
  %4 = add i64 %1, 12, !insn.addr !36
  %5 = inttoptr i64 %4 to i32*, !insn.addr !36
  store i32 0, i32* %5, align 4, !insn.addr !36
  ret i64 %1, !insn.addr !37
}

define i64 @csv_destroy(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ca:
  %rdi.1.lcssa.reg2mem = alloca i64, !insn.addr !38
  %rdi.12.reg2mem = alloca i64, !insn.addr !38
  %storemerge3.reg2mem = alloca i32, !insn.addr !38
  %.reg2mem = alloca i64, !insn.addr !38
  %storemerge1.reg2mem = alloca i32, !insn.addr !38
  %rdi.0.reg2mem = alloca i64, !insn.addr !38
  %0 = add i64 %arg1, 8, !insn.addr !39
  %1 = inttoptr i64 %0 to i32*, !insn.addr !39
  %2 = load i32, i32* %1, align 4, !insn.addr !39
  %3 = icmp eq i32 %2, 0, !insn.addr !40
  store i64 %arg1, i64* %rdi.1.lcssa.reg2mem, !insn.addr !40
  br i1 %3, label %dec_label_pc_134a, label %dec_label_pc_130f.preheader.lr.ph, !insn.addr !40

dec_label_pc_130f.preheader.lr.ph:                ; preds = %dec_label_pc_12ca
  %4 = add i64 %arg1, 12, !insn.addr !41
  %5 = inttoptr i64 %4 to i32*, !insn.addr !41
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge3.reg2mem
  store i64 %arg1, i64* %rdi.12.reg2mem
  br label %dec_label_pc_130f.preheader

dec_label_pc_130f:                                ; preds = %dec_label_pc_130f, %dec_label_pc_130f.preheader
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %6 = load i32, i32* %5, align 4, !insn.addr !41
  %7 = zext i32 %6 to i64, !insn.addr !41
  %8 = sext i32 %storemerge1.reload to i64, !insn.addr !42
  %9 = icmp slt i64 %8, %7, !insn.addr !42
  %10 = add i64 %rdi.0.reload, %20
  %11 = inttoptr i64 %10 to i64*
  %12 = load i64, i64* %11, align 8
  %13 = inttoptr i64 %12 to i64*
  call void @free(i64* %13)
  %14 = add i32 %storemerge1.reload, 1, !insn.addr !43
  store i64 %12, i64* %rdi.0.reg2mem, !insn.addr !42
  store i32 %14, i32* %storemerge1.reg2mem, !insn.addr !42
  br i1 %9, label %dec_label_pc_130f, label %dec_label_pc_131b, !insn.addr !42

dec_label_pc_131b:                                ; preds = %dec_label_pc_130f
  %15 = add i32 %storemerge3.reload, 1, !insn.addr !44
  %16 = load i32, i32* %1, align 4, !insn.addr !39
  %17 = zext i32 %16 to i64, !insn.addr !39
  %18 = sext i32 %15 to i64, !insn.addr !40
  %19 = icmp slt i64 %18, %17, !insn.addr !40
  store i64 %18, i64* %.reg2mem, !insn.addr !40
  store i32 %15, i32* %storemerge3.reg2mem, !insn.addr !40
  store i64 %12, i64* %rdi.12.reg2mem, !insn.addr !40
  store i64 %12, i64* %rdi.1.lcssa.reg2mem, !insn.addr !40
  br i1 %19, label %dec_label_pc_130f.preheader, label %dec_label_pc_134a, !insn.addr !40

dec_label_pc_130f.preheader:                      ; preds = %dec_label_pc_130f.preheader.lr.ph, %dec_label_pc_131b
  %rdi.12.reload = load i64, i64* %rdi.12.reg2mem
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %20 = mul i64 %.reload, 8
  store i64 %rdi.12.reload, i64* %rdi.0.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_130f

dec_label_pc_134a:                                ; preds = %dec_label_pc_131b, %dec_label_pc_12ca
  %rdi.1.lcssa.reload = load i64, i64* %rdi.1.lcssa.reg2mem
  %21 = inttoptr i64 %rdi.1.lcssa.reload to i64*, !insn.addr !45
  call void @free(i64* %21), !insn.addr !45
  %22 = inttoptr i64 %arg1 to i64*, !insn.addr !46
  call void @free(i64* %22), !insn.addr !46
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !47

; uselistorder directives
  uselistorder i32 %storemerge1.reload, { 1, 0 }
  uselistorder i32* %1, { 1, 0 }
  uselistorder i64* %rdi.0.reg2mem, { 1, 2, 0 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 2, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2, 3 }
  uselistorder i64 %arg1, { 2, 1, 3, 0, 4 }
  uselistorder label %dec_label_pc_130f.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_130f, { 1, 0 }
}

define i64 @csv_read_file(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1368:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %storemerge.reg2mem = alloca i64, !insn.addr !48
  %storemerge34.reg2mem = alloca i8*, !insn.addr !48
  %stack_var_-10040 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %1 = inttoptr i64 %arg2 to i8*, !insn.addr !50
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !50
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !51
  %4 = icmp eq i1 %3, false, !insn.addr !52
  br i1 %4, label %dec_label_pc_13ff, label %dec_label_pc_13d7, !insn.addr !52

dec_label_pc_13d7:                                ; preds = %dec_label_pc_1368
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2010, i64 0, i64 0), i8* %1), !insn.addr !53
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !54
  br label %dec_label_pc_155a, !insn.addr !54

dec_label_pc_13ff:                                ; preds = %dec_label_pc_1368
  %6 = call i64* @malloc(i32 8000), !insn.addr !55
  %7 = ptrtoint i64* %6 to i64, !insn.addr !55
  %8 = inttoptr i64 %arg1 to i64*, !insn.addr !56
  store i64 %7, i64* %8, align 8, !insn.addr !56
  %9 = add i64 %arg1, 8, !insn.addr !57
  %10 = inttoptr i64 %9 to i32*, !insn.addr !57
  store i32 0, i32* %10, align 4, !insn.addr !57
  %11 = add i64 %arg1, 12, !insn.addr !58
  %12 = inttoptr i64 %11 to i32*, !insn.addr !58
  store i32 0, i32* %12, align 4, !insn.addr !58
  %13 = bitcast i64* %stack_var_-10040 to i8*, !insn.addr !59
  %14 = call i8* @fgets(i8* nonnull %13, i32 10000, %_IO_FILE* %2), !insn.addr !59
  %15 = icmp eq i8* %14, null, !insn.addr !60
  %16 = icmp eq i1 %15, false, !insn.addr !61
  br i1 %16, label %dec_label_pc_1437, label %dec_label_pc_1546, !insn.addr !61

dec_label_pc_1437:                                ; preds = %dec_label_pc_13ff, %dec_label_pc_1522.loopexit
  %17 = call i8* @strtok(i8* nonnull %13, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_202f, i64 0, i64 0)), !insn.addr !62
  %18 = icmp eq i8* %17, null, !insn.addr !63
  %19 = icmp eq i1 %18, false, !insn.addr !64
  store i8* %17, i8** %storemerge34.reg2mem, !insn.addr !64
  br i1 %19, label %dec_label_pc_145c, label %dec_label_pc_1522.loopexit, !insn.addr !64

dec_label_pc_145c:                                ; preds = %dec_label_pc_1437, %dec_label_pc_145c
  %storemerge34.reload = load i8*, i8** %storemerge34.reg2mem
  %20 = load i32, i32* %12, align 4, !insn.addr !65
  %21 = add i32 %20, 1, !insn.addr !66
  store i32 %21, i32* %12, align 4, !insn.addr !67
  %22 = ptrtoint i8* %storemerge34.reload to i64, !insn.addr !68
  %23 = call i32 @strlen(i8* %storemerge34.reload), !insn.addr !69
  %24 = sext i32 %23 to i64, !insn.addr !69
  %25 = add nsw i64 %24, 1, !insn.addr !70
  %26 = load i32, i32* %10, align 4, !insn.addr !71
  %27 = sext i32 %26 to i64, !insn.addr !72
  %28 = mul i64 %27, 8, !insn.addr !73
  %29 = add i64 %28, %22, !insn.addr !74
  %30 = trunc i64 %25 to i32, !insn.addr !75
  %31 = call i64* @malloc(i32 %30), !insn.addr !75
  %32 = ptrtoint i64* %31 to i64, !insn.addr !75
  %33 = inttoptr i64 %29 to i64*, !insn.addr !76
  store i64 %32, i64* %33, align 8, !insn.addr !76
  %34 = load i32, i32* %10, align 4, !insn.addr !77
  %35 = sext i32 %34 to i64, !insn.addr !78
  %36 = mul i64 %35, 8, !insn.addr !79
  %37 = add nsw i64 %36, %25, !insn.addr !80
  %38 = inttoptr i64 %37 to i64*, !insn.addr !81
  %39 = load i64, i64* %38, align 8, !insn.addr !81
  %40 = inttoptr i64 %39 to i8*, !insn.addr !82
  %41 = call i8* @strcpy(i8* %40, i8* %storemerge34.reload), !insn.addr !82
  %42 = load i32, i32* %10, align 4, !insn.addr !83
  %43 = add i32 %42, 1, !insn.addr !84
  store i32 %43, i32* %10, align 4, !insn.addr !85
  %44 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_202f, i64 0, i64 0)), !insn.addr !86
  %45 = icmp eq i8* %44, null, !insn.addr !63
  %46 = icmp eq i1 %45, false, !insn.addr !64
  store i8* %44, i8** %storemerge34.reg2mem, !insn.addr !64
  br i1 %46, label %dec_label_pc_145c, label %dec_label_pc_1522.loopexit, !insn.addr !64

dec_label_pc_1522.loopexit:                       ; preds = %dec_label_pc_145c, %dec_label_pc_1437
  %47 = call i8* @fgets(i8* nonnull %13, i32 10000, %_IO_FILE* %2), !insn.addr !59
  %48 = icmp eq i8* %47, null, !insn.addr !60
  %49 = icmp eq i1 %48, false, !insn.addr !61
  br i1 %49, label %dec_label_pc_1437, label %dec_label_pc_1546, !insn.addr !61

dec_label_pc_1546:                                ; preds = %dec_label_pc_1522.loopexit, %dec_label_pc_13ff
  %50 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !87
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !88
  br label %dec_label_pc_155a, !insn.addr !88

dec_label_pc_155a:                                ; preds = %dec_label_pc_1546, %dec_label_pc_13d7
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %51 = call i64 @__readfsqword(i64 40), !insn.addr !89
  %52 = icmp eq i64 %0, %51, !insn.addr !89
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !90
  br i1 %52, label %dec_label_pc_156e, label %dec_label_pc_1569, !insn.addr !90

dec_label_pc_1569:                                ; preds = %dec_label_pc_155a
  call void @__stack_chk_fail(), !insn.addr !91
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !91
  br label %dec_label_pc_156e, !insn.addr !91

dec_label_pc_156e:                                ; preds = %dec_label_pc_1569, %dec_label_pc_155a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !92

; uselistorder directives
  uselistorder i8* %storemerge34.reload, { 0, 2, 1 }
  uselistorder i8* %13, { 2, 1, 0 }
  uselistorder i32* %12, { 1, 0, 2 }
  uselistorder i32* %10, { 1, 0, 2, 3, 4 }
  uselistorder %_IO_FILE* %2, { 1, 2, 0, 3 }
  uselistorder i8** %storemerge34.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 1 }
  uselistorder i8* (i8*, i8*)* @strtok, { 1, 0, 2 }
  uselistorder i8* null, { 3, 2, 4, 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder i32 10000, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i1 false, { 3, 2, 1, 0, 4, 5 }
  uselistorder label %dec_label_pc_145c, { 1, 0 }
  uselistorder label %dec_label_pc_1437, { 1, 0 }
}

define i64 @csv_print(i64 %arg1) local_unnamed_addr {
dec_label_pc_1574:
  %.lcssa.reg2mem = alloca i64, !insn.addr !93
  %rdi.14.reg2mem = alloca i64, !insn.addr !93
  %storemerge5.reg2mem = alloca i32, !insn.addr !93
  %.reg2mem = alloca i64, !insn.addr !93
  %rdi.02.reg2mem = alloca i64, !insn.addr !93
  %storemerge13.reg2mem = alloca i32, !insn.addr !93
  %0 = add i64 %arg1, 8, !insn.addr !94
  %1 = inttoptr i64 %0 to i32*, !insn.addr !94
  %2 = load i32, i32* %1, align 4, !insn.addr !94
  %3 = icmp eq i32 %2, 0, !insn.addr !95
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !95
  br i1 %3, label %dec_label_pc_15ee, label %dec_label_pc_15c8.preheader.lr.ph, !insn.addr !95

dec_label_pc_15c8.preheader.lr.ph:                ; preds = %dec_label_pc_1574
  %4 = add i64 %arg1, 12, !insn.addr !96
  %5 = inttoptr i64 %4 to i32*, !insn.addr !96
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge5.reg2mem
  store i64 %arg1, i64* %rdi.14.reg2mem
  br label %dec_label_pc_15c8.preheader

dec_label_pc_1596:                                ; preds = %dec_label_pc_1596.lr.ph, %dec_label_pc_1596
  %rdi.02.reload = load i64, i64* %rdi.02.reg2mem
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %6 = add i64 %rdi.02.reload, %24, !insn.addr !97
  %7 = inttoptr i64 %6 to i64*, !insn.addr !98
  %8 = load i64, i64* %7, align 8, !insn.addr !98
  %9 = inttoptr i64 %8 to i8*, !insn.addr !99
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2031, i64 0, i64 0), i8* %9), !insn.addr !99
  %11 = add i32 %storemerge13.reload, 1, !insn.addr !100
  %12 = load i32, i32* %5, align 4, !insn.addr !96
  %13 = zext i32 %12 to i64, !insn.addr !96
  %14 = sext i32 %11 to i64, !insn.addr !101
  %15 = icmp slt i64 %14, %13, !insn.addr !101
  store i32 %11, i32* %storemerge13.reg2mem, !insn.addr !101
  store i64 ptrtoint ([4 x i8]* @global_var_2031 to i64), i64* %rdi.02.reg2mem, !insn.addr !101
  br i1 %15, label %dec_label_pc_1596, label %dec_label_pc_15d4, !insn.addr !101

dec_label_pc_15d4:                                ; preds = %dec_label_pc_1596, %dec_label_pc_15c8.preheader
  %16 = call i32 @putchar(i32 10), !insn.addr !102
  %17 = add i32 %storemerge5.reload, 1, !insn.addr !103
  %18 = load i32, i32* %1, align 4, !insn.addr !94
  %19 = zext i32 %18 to i64, !insn.addr !94
  %20 = sext i32 %17 to i64, !insn.addr !95
  %21 = icmp slt i64 %20, %19, !insn.addr !95
  store i64 %20, i64* %.reg2mem, !insn.addr !95
  store i32 %17, i32* %storemerge5.reg2mem, !insn.addr !95
  store i64 10, i64* %rdi.14.reg2mem, !insn.addr !95
  store i64 %19, i64* %.lcssa.reg2mem, !insn.addr !95
  br i1 %21, label %dec_label_pc_15c8.preheader, label %dec_label_pc_15ee, !insn.addr !95

dec_label_pc_15c8.preheader:                      ; preds = %dec_label_pc_15c8.preheader.lr.ph, %dec_label_pc_15d4
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %22 = load i32, i32* %5, align 4, !insn.addr !96
  %23 = icmp eq i32 %22, 0, !insn.addr !101
  br i1 %23, label %dec_label_pc_15d4, label %dec_label_pc_1596.lr.ph, !insn.addr !101

dec_label_pc_1596.lr.ph:                          ; preds = %dec_label_pc_15c8.preheader
  %rdi.14.reload = load i64, i64* %rdi.14.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %24 = mul i64 %.reload, 8, !insn.addr !104
  store i32 0, i32* %storemerge13.reg2mem
  store i64 %rdi.14.reload, i64* %rdi.02.reg2mem
  br label %dec_label_pc_1596

dec_label_pc_15ee:                                ; preds = %dec_label_pc_15d4, %dec_label_pc_1574
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !105

; uselistorder directives
  uselistorder i32* %1, { 1, 0 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 1, 0 }
  uselistorder i64* %rdi.02.reg2mem, { 2, 1, 0 }
  uselistorder [4 x i8]* @global_var_2031, { 1, 0 }
  uselistorder i32 0, { 1, 4, 0, 5, 7, 8, 3, 2, 6, 9, 10 }
  uselistorder i64 8, { 0, 4, 1, 2, 5, 3, 6, 7 }
  uselistorder label %dec_label_pc_15c8.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_15d4, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15f2:
  %0 = call i64 @csv_create(), !insn.addr !106
  %1 = call i64 @csv_read_file(i64 %0, i64 ptrtoint ([12 x i8]* @global_var_2035 to i64)), !insn.addr !107
  %2 = call i64 @csv_print(i64 %0), !insn.addr !108
  %3 = call i64 @csv_destroy(i64 %0), !insn.addr !109
  ret i64 0, !insn.addr !110

; uselistorder directives
  uselistorder i64 0, { 5, 15, 16, 1, 0, 2, 6, 7, 17, 18, 8, 9, 3, 20, 21, 10, 4, 22, 11, 12, 13, 14, 19 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1644:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !111

; uselistorder directives
  uselistorder i32 1, { 1, 23, 22, 7, 6, 5, 4, 3, 2, 18, 19, 20, 10, 9, 8, 25, 24, 16, 15, 14, 13, 12, 11, 0, 21, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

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
!33 = !{i64 4762}
!34 = !{i64 4775}
!35 = !{i64 4786}
!36 = !{i64 4797}
!37 = !{i64 4809}
!38 = !{i64 4810}
!39 = !{i64 4930}
!40 = !{i64 4936}
!41 = !{i64 4883}
!42 = !{i64 4889}
!43 = !{i64 4875}
!44 = !{i64 4922}
!45 = !{i64 4948}
!46 = !{i64 4960}
!47 = !{i64 4967}
!48 = !{i64 4968}
!49 = !{i64 5022}
!50 = !{i64 5057}
!51 = !{i64 5069}
!52 = !{i64 5077}
!53 = !{i64 5104}
!54 = !{i64 5114}
!55 = !{i64 5124}
!56 = !{i64 5139}
!57 = !{i64 5149}
!58 = !{i64 5163}
!59 = !{i64 5432}
!60 = !{i64 5437}
!61 = !{i64 5440}
!62 = !{i64 5195}
!63 = !{i64 5396}
!64 = !{i64 5404}
!65 = !{i64 5219}
!66 = !{i64 5222}
!67 = !{i64 5232}
!68 = !{i64 5235}
!69 = !{i64 5245}
!70 = !{i64 5250}
!71 = !{i64 5271}
!72 = !{i64 5274}
!73 = !{i64 5277}
!74 = !{i64 5281}
!75 = !{i64 5288}
!76 = !{i64 5293}
!77 = !{i64 5313}
!78 = !{i64 5316}
!79 = !{i64 5318}
!80 = !{i64 5322}
!81 = !{i64 5325}
!82 = !{i64 5341}
!83 = !{i64 5353}
!84 = !{i64 5356}
!85 = !{i64 5366}
!86 = !{i64 5384}
!87 = !{i64 5456}
!88 = !{i64 5461}
!89 = !{i64 5470}
!90 = !{i64 5479}
!91 = !{i64 5481}
!92 = !{i64 5491}
!93 = !{i64 5492}
!94 = !{i64 5606}
!95 = !{i64 5612}
!96 = !{i64 5580}
!97 = !{i64 5543}
!98 = !{i64 5546}
!99 = !{i64 5567}
!100 = !{i64 5572}
!101 = !{i64 5586}
!102 = !{i64 5593}
!103 = !{i64 5598}
!104 = !{i64 5539}
!105 = !{i64 5617}
!106 = !{i64 5637}
!107 = !{i64 5663}
!108 = !{i64 5675}
!109 = !{i64 5687}
!110 = !{i64 5698}
!111 = !{i64 5712}
