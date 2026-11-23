source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_448 = local_unnamed_addr global i64 0
@global_var_2004 = constant [4 x i8] c"%s\09\00"
@global_var_2008 = constant [17 x i8] c"Enter filename: \00"
@global_var_2019 = constant [3 x i8] c"%s\00"
@global_var_201e = constant [23 x i8] c"Error: File not found!\00"
@global_var_2035 = constant [6 x i8] c"%d,%d\00"
@0 = external global i32
@global_var_400 = global i32 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_201c = constant [2 x i8] c"r\00"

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

define void @function_1110(i64* %d) local_unnamed_addr {
dec_label_pc_1110:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1120(i64* %ptr) local_unnamed_addr {
dec_label_pc_1120:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1130(i32 %c) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i8* @function_1140(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i32 @function_1150(i8* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @puts(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_1190(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i64* @function_11a0(i32 %size) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_11b0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_11c0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define %_IO_FILE* @function_11d0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define i32 @function_11e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define void @function_11f0(i32 %status) local_unnamed_addr {
dec_label_pc_11f0:
  call void @exit(i32 %status), !insn.addr !20
  ret void, !insn.addr !20
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1200:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !21
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !21
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !21
  %3 = call i32 @__libc_start_main(i64 5513, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
  %4 = call i64 @__asm_hlt(), !insn.addr !22
  unreachable, !insn.addr !22
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1230:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !23
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1260:
  ret i64 0, !insn.addr !24
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  %3 = icmp eq i8 %2, 0, !insn.addr !25
  %4 = icmp eq i1 %3, false, !insn.addr !26
  br i1 %4, label %dec_label_pc_12d8, label %dec_label_pc_12ad, !insn.addr !26

dec_label_pc_12ad:                                ; preds = %dec_label_pc_12a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !27
  %6 = icmp eq i64 %5, 0, !insn.addr !27
  br i1 %6, label %dec_label_pc_12c7, label %dec_label_pc_12bb, !insn.addr !28

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !29
  %8 = inttoptr i64 %7 to i64*, !insn.addr !30
  call void @__cxa_finalize(i64* %8), !insn.addr !30
  br label %dec_label_pc_12c7, !insn.addr !30

dec_label_pc_12c7:                                ; preds = %dec_label_pc_12bb, %dec_label_pc_12ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !31
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a0
  ret i64 %1, !insn.addr !34
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !35
  ret i64 %0, !insn.addr !35
}

define i64 @read_csv(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_12e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-1096.0.in18.reg2mem = alloca i64, !insn.addr !36
  %storemerge.reg2mem = alloca i32, !insn.addr !36
  %stack_var_-1064 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %1 = bitcast i64* %stack_var_-1064 to i8*, !insn.addr !38
  %2 = inttoptr i64 %arg4 to %_IO_FILE*, !insn.addr !38
  %3 = call i8* @fgets(i8* nonnull %1, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %2), !insn.addr !38
  %4 = icmp eq i8* %3, null, !insn.addr !39
  %5 = icmp eq i1 %4, false, !insn.addr !40
  br i1 %5, label %dec_label_pc_133a.preheader.lr.ph, label %dec_label_pc_146e, !insn.addr !40

dec_label_pc_133a.preheader.lr.ph:                ; preds = %dec_label_pc_12e9
  %sext3 = mul i64 %arg3, 4294967296
  %sext = mul i64 %arg2, 4294967296
  %6 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !41
  %7 = add i64 %6, -1056, !insn.addr !42
  %8 = ashr exact i64 %sext, 32, !insn.addr !43
  %9 = trunc i64 %arg2 to i32
  store i64 %sext3, i64* %stack_var_-1096.0.in18.reg2mem
  br label %dec_label_pc_133a.preheader

dec_label_pc_133a:                                ; preds = %dec_label_pc_133a, %dec_label_pc_133a.preheader
  %storemerge.reload = load i32, i32* %storemerge.reg2mem
  %10 = sext i32 %storemerge.reload to i64, !insn.addr !44
  %11 = add i64 %7, %10, !insn.addr !42
  %12 = inttoptr i64 %11 to i8*, !insn.addr !42
  %13 = load i8, i8* %12, align 1, !insn.addr !42
  %14 = icmp eq i8 %13, 44, !insn.addr !45
  %15 = icmp eq i1 %14, false, !insn.addr !46
  %16 = add i32 %storemerge.reload, 1, !insn.addr !47
  store i32 %16, i32* %storemerge.reg2mem, !insn.addr !46
  br i1 %15, label %dec_label_pc_133a, label %dec_label_pc_134e, !insn.addr !46

dec_label_pc_134e:                                ; preds = %dec_label_pc_133a
  %stack_var_-1096.019 = ashr exact i64 %stack_var_-1096.0.in18.reload, 32
  %17 = mul nsw i64 %stack_var_-1096.019, %8, !insn.addr !43
  %18 = add nsw i64 %stack_var_-1096.019, 4294967295, !insn.addr !48
  %19 = add i64 %18, %17, !insn.addr !49
  %sext6 = mul i64 %19, 4294967296
  %20 = ashr exact i64 %sext6, 28, !insn.addr !50
  %21 = add i64 %20, %arg1, !insn.addr !51
  %22 = call i64* @malloc(i32 %storemerge.reload), !insn.addr !52
  %23 = ptrtoint i64* %22 to i64, !insn.addr !52
  %24 = add i64 %21, 8, !insn.addr !53
  %25 = inttoptr i64 %24 to i64*, !insn.addr !53
  store i64 %23, i64* %25, align 8, !insn.addr !53
  %26 = bitcast i64* %22 to i8*, !insn.addr !54
  %27 = call i8* @strncpy(i8* %26, i8* nonnull %1, i32 %storemerge.reload), !insn.addr !54
  %28 = trunc i64 %stack_var_-1096.019 to i32, !insn.addr !55
  %29 = add i32 %28, -1, !insn.addr !56
  %30 = add i64 %21, 4, !insn.addr !57
  %31 = inttoptr i64 %30 to i32*, !insn.addr !57
  store i32 %29, i32* %31, align 4, !insn.addr !57
  %32 = inttoptr i64 %21 to i32*, !insn.addr !58
  store i32 %9, i32* %32, align 4, !insn.addr !58
  %sext16 = add i64 %stack_var_-1096.0.in18.reload, -4294967296
  %33 = call i8* @fgets(i8* nonnull %1, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* %2), !insn.addr !38
  %34 = icmp eq i8* %33, null, !insn.addr !39
  %35 = icmp eq i1 %34, false, !insn.addr !40
  store i64 %sext16, i64* %stack_var_-1096.0.in18.reg2mem, !insn.addr !40
  br i1 %35, label %dec_label_pc_133a.preheader, label %dec_label_pc_146e, !insn.addr !40

dec_label_pc_133a.preheader:                      ; preds = %dec_label_pc_133a.preheader.lr.ph, %dec_label_pc_134e
  %stack_var_-1096.0.in18.reload = load i64, i64* %stack_var_-1096.0.in18.reg2mem
  store i32 0, i32* %storemerge.reg2mem
  br label %dec_label_pc_133a

dec_label_pc_146e:                                ; preds = %dec_label_pc_134e, %dec_label_pc_12e9
  %36 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %37 = icmp eq i64 %0, %36, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %37, label %dec_label_pc_1483, label %dec_label_pc_147e, !insn.addr !60

dec_label_pc_147e:                                ; preds = %dec_label_pc_146e
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_1483, !insn.addr !61

dec_label_pc_1483:                                ; preds = %dec_label_pc_147e, %dec_label_pc_146e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64 %stack_var_-1096.0.in18.reload, { 1, 0 }
  uselistorder i64 %stack_var_-1096.019, { 2, 1, 0 }
  uselistorder i32 %storemerge.reload, { 3, 2, 1, 0 }
  uselistorder %_IO_FILE* %2, { 1, 0 }
  uselistorder i8* %1, { 2, 1, 0 }
  uselistorder i32* %storemerge.reg2mem, { 1, 2, 0 }
  uselistorder i8* null, { 1, 0 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 1, 0 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_133a.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_133a, { 1, 0 }
}

define i64 @print_csv(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1489:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !63
  %storemerge6.reg2mem = alloca i32, !insn.addr !63
  %indvars.iv.reg2mem = alloca i64, !insn.addr !63
  %0 = trunc i64 %arg2 to i32, !insn.addr !64
  %1 = icmp sgt i32 %0, 0, !insn.addr !65
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !65
  br i1 %1, label %dec_label_pc_14ee.preheader.lr.ph, label %dec_label_pc_150c, !insn.addr !65

dec_label_pc_14ee.preheader.lr.ph:                ; preds = %dec_label_pc_1489
  %2 = trunc i64 %arg3 to i32, !insn.addr !66
  %3 = icmp sgt i32 %2, 0, !insn.addr !67
  %4 = add i64 %arg1, 8
  %wide.trip.count = and i64 %arg3, 4294967295
  store i32 0, i32* %storemerge6.reg2mem
  br label %dec_label_pc_14ee.preheader

dec_label_pc_14b1:                                ; preds = %dec_label_pc_14b1, %dec_label_pc_14b1.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = trunc i64 %indvars.iv.reload to i32
  %6 = add i32 %16, %5, !insn.addr !68
  %7 = sext i32 %6 to i64, !insn.addr !69
  %8 = mul i64 %7, 16, !insn.addr !70
  %9 = add i64 %4, %8, !insn.addr !71
  %10 = inttoptr i64 %9 to i64*, !insn.addr !71
  %11 = load i64, i64* %10, align 8, !insn.addr !71
  %12 = inttoptr i64 %11 to i8*, !insn.addr !72
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i8* %12), !insn.addr !72
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !67
  br i1 %exitcond, label %dec_label_pc_14f6, label %dec_label_pc_14b1, !insn.addr !67

dec_label_pc_14f6:                                ; preds = %dec_label_pc_14b1, %dec_label_pc_14ee.preheader
  %14 = call i32 @putchar(i32 10), !insn.addr !73
  %15 = add nuw nsw i32 %storemerge6.reload, 1, !insn.addr !74
  %exitcond8 = icmp eq i32 %15, %0
  store i32 %15, i32* %storemerge6.reg2mem, !insn.addr !65
  br i1 %exitcond8, label %dec_label_pc_1504.dec_label_pc_150c_crit_edge, label %dec_label_pc_14ee.preheader, !insn.addr !65

dec_label_pc_14ee.preheader:                      ; preds = %dec_label_pc_14f6, %dec_label_pc_14ee.preheader.lr.ph
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  br i1 %3, label %dec_label_pc_14b1.lr.ph, label %dec_label_pc_14f6, !insn.addr !67

dec_label_pc_14b1.lr.ph:                          ; preds = %dec_label_pc_14ee.preheader
  %16 = mul i32 %storemerge6.reload, %2, !insn.addr !75
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14b1

dec_label_pc_1504.dec_label_pc_150c_crit_edge:    ; preds = %dec_label_pc_14f6
  %phitmp = and i64 %arg2, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_150c

dec_label_pc_150c:                                ; preds = %dec_label_pc_1504.dec_label_pc_150c_crit_edge, %dec_label_pc_1489
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !76

; uselistorder directives
  uselistorder i32 %storemerge6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_14f6, { 1, 0 }
  uselistorder label %dec_label_pc_14b1, { 1, 0 }
}

define i64 @free_csv(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1510:
  %storemerge6.reg2mem = alloca i32, !insn.addr !77
  %indvars.iv.reg2mem = alloca i64, !insn.addr !77
  %0 = trunc i64 %arg2 to i32, !insn.addr !78
  %1 = icmp sgt i32 %0, 0, !insn.addr !79
  br i1 %1, label %dec_label_pc_1566.preheader.lr.ph, label %dec_label_pc_157a, !insn.addr !79

dec_label_pc_1566.preheader.lr.ph:                ; preds = %dec_label_pc_1510
  %2 = trunc i64 %arg3 to i32, !insn.addr !80
  %3 = icmp sgt i32 %2, 0, !insn.addr !81
  %4 = add i64 %arg1, 8
  %wide.trip.count = and i64 %arg3, 4294967295
  store i32 0, i32* %storemerge6.reg2mem
  br label %dec_label_pc_1566.preheader

dec_label_pc_1538:                                ; preds = %dec_label_pc_1538, %dec_label_pc_1538.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = trunc i64 %indvars.iv.reload to i32
  %6 = add i32 %14, %5, !insn.addr !82
  %7 = sext i32 %6 to i64, !insn.addr !83
  %8 = mul i64 %7, 16, !insn.addr !84
  %9 = add i64 %4, %8, !insn.addr !85
  %10 = inttoptr i64 %9 to i64*, !insn.addr !85
  %11 = load i64, i64* %10, align 8, !insn.addr !85
  %12 = inttoptr i64 %11 to i64*, !insn.addr !86
  call void @free(i64* %12), !insn.addr !86
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !81
  br i1 %exitcond, label %dec_label_pc_156e, label %dec_label_pc_1538, !insn.addr !81

dec_label_pc_156e:                                ; preds = %dec_label_pc_1538, %dec_label_pc_1566.preheader
  %13 = add nuw nsw i32 %storemerge6.reload, 1, !insn.addr !87
  %exitcond8 = icmp eq i32 %13, %0
  store i32 %13, i32* %storemerge6.reg2mem, !insn.addr !79
  br i1 %exitcond8, label %dec_label_pc_157a, label %dec_label_pc_1566.preheader, !insn.addr !79

dec_label_pc_1566.preheader:                      ; preds = %dec_label_pc_156e, %dec_label_pc_1566.preheader.lr.ph
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  br i1 %3, label %dec_label_pc_1538.lr.ph, label %dec_label_pc_156e, !insn.addr !81

dec_label_pc_1538.lr.ph:                          ; preds = %dec_label_pc_1566.preheader
  %14 = mul i32 %storemerge6.reload, %2, !insn.addr !88
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1538

dec_label_pc_157a:                                ; preds = %dec_label_pc_156e, %dec_label_pc_1510
  %15 = inttoptr i64 %arg1 to i64*, !insn.addr !89
  call void @free(i64* %15), !insn.addr !89
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !90

; uselistorder directives
  uselistorder i32 %storemerge6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_156e, { 1, 0 }
  uselistorder label %dec_label_pc_1538, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1589:
  %rax.0.reg2mem = alloca i64, !insn.addr !91
  %stack_var_-144 = alloca i64, align 8
  %stack_var_-140 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !92
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !93
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2019, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !94
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !95
  %4 = call %_IO_FILE* @fopen(i8* nonnull %3, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !95
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !96
  %6 = icmp eq i1 %5, false, !insn.addr !97
  br i1 %6, label %dec_label_pc_1610, label %dec_label_pc_15f7, !insn.addr !97

dec_label_pc_15f7:                                ; preds = %dec_label_pc_1589
  %7 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !98
  call void @exit(i32 1), !insn.addr !99
  unreachable, !insn.addr !99

dec_label_pc_1610:                                ; preds = %dec_label_pc_1589
  %8 = call i32 @fseek(%_IO_FILE* %4, i32 0, i32 0), !insn.addr !100
  %9 = call i8* @fgets(i8* nonnull %3, i32 100, %_IO_FILE* %4), !insn.addr !101
  %10 = call i32 (i8*, i8*, ...) @sscanf(i8* nonnull %3, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2035, i64 0, i64 0), i64* nonnull %stack_var_-144, i64* nonnull %stack_var_-140), !insn.addr !102
  %11 = load i64, i64* %stack_var_-144, align 8, !insn.addr !103
  %12 = load i64, i64* %stack_var_-140, align 8, !insn.addr !104
  %sext = mul i64 %12, 4294967296
  %13 = ashr exact i64 %sext, 32, !insn.addr !105
  %sext2 = mul i64 %11, 4294967296
  %14 = ashr exact i64 %sext2, 32, !insn.addr !105
  %15 = mul nsw i64 %13, %14, !insn.addr !105
  %.tr = trunc i64 %15 to i32
  %16 = mul i32 %.tr, 16, !insn.addr !106
  %17 = call i64* @malloc(i32 %16), !insn.addr !106
  %18 = ptrtoint i64* %17 to i64, !insn.addr !106
  %19 = load i64, i64* %stack_var_-140, align 8, !insn.addr !107
  %20 = and i64 %19, 4294967295, !insn.addr !107
  %21 = load i64, i64* %stack_var_-144, align 8, !insn.addr !108
  %22 = and i64 %21, 4294967295, !insn.addr !108
  %23 = ptrtoint %_IO_FILE* %4 to i64, !insn.addr !109
  %24 = call i64 @read_csv(i64 %18, i64 %22, i64 %20, i64 %23), !insn.addr !110
  %25 = load i64, i64* %stack_var_-140, align 8, !insn.addr !111
  %26 = and i64 %25, 4294967295, !insn.addr !111
  %27 = load i64, i64* %stack_var_-144, align 8, !insn.addr !112
  %28 = and i64 %27, 4294967295, !insn.addr !113
  %29 = call i64 @print_csv(i64 %18, i64 %28, i64 %26), !insn.addr !114
  %30 = load i64, i64* %stack_var_-140, align 8, !insn.addr !115
  %31 = and i64 %30, 4294967295, !insn.addr !115
  %32 = load i64, i64* %stack_var_-144, align 8, !insn.addr !116
  %33 = and i64 %32, 4294967295, !insn.addr !117
  %34 = call i64 @free_csv(i64 %18, i64 %33, i64 %31), !insn.addr !118
  %35 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !119
  %36 = call i64 @__readfsqword(i64 40), !insn.addr !120
  %37 = icmp eq i64 %0, %36, !insn.addr !120
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !121
  br i1 %37, label %dec_label_pc_16f7, label %dec_label_pc_16f2, !insn.addr !121

dec_label_pc_16f2:                                ; preds = %dec_label_pc_1610
  call void @__stack_chk_fail(), !insn.addr !122
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !122
  br label %dec_label_pc_16f7, !insn.addr !122

dec_label_pc_16f7:                                ; preds = %dec_label_pc_16f2, %dec_label_pc_1610
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !123

; uselistorder directives
  uselistorder %_IO_FILE* %4, { 0, 1, 3, 2, 4 }
  uselistorder i64* %stack_var_-120, { 1, 0 }
  uselistorder i64* %stack_var_-140, { 1, 2, 3, 4, 0 }
  uselistorder i64* %stack_var_-144, { 1, 2, 3, 4, 0 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 3, 1, 2 }
  uselistorder i64 4294967295, { 3, 4, 5, 6, 7, 8, 0, 2, 1, 9 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i64 32, { 1, 2, 0, 3 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 2, 1, 0, 3 }
  uselistorder i32 0, { 7, 8, 0, 3, 4, 1, 5, 6, 2, 9 }
  uselistorder i1 false, { 1, 3, 2, 0, 4 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 11, 12, 13, 14, 6, 7, 15, 16, 17, 18, 1, 3, 19, 20, 2, 4, 23, 8, 5, 24, 9, 10, 21, 22 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !124

; uselistorder directives
  uselistorder i32 1, { 1, 12, 15, 14, 13, 2, 19, 4, 3, 20, 7, 6, 5, 21, 17, 16, 10, 9, 8, 0, 18, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!6 = !{i64 4372}
!7 = !{i64 4388}
!8 = !{i64 4404}
!9 = !{i64 4420}
!10 = !{i64 4436}
!11 = !{i64 4452}
!12 = !{i64 4468}
!13 = !{i64 4484}
!14 = !{i64 4500}
!15 = !{i64 4516}
!16 = !{i64 4532}
!17 = !{i64 4548}
!18 = !{i64 4564}
!19 = !{i64 4580}
!20 = !{i64 4596}
!21 = !{i64 4639}
!22 = !{i64 4645}
!23 = !{i64 4696}
!24 = !{i64 4760}
!25 = !{i64 4772}
!26 = !{i64 4779}
!27 = !{i64 4782}
!28 = !{i64 4793}
!29 = !{i64 4795}
!30 = !{i64 4802}
!31 = !{i64 4807}
!32 = !{i64 4812}
!33 = !{i64 4820}
!34 = !{i64 4824}
!35 = !{i64 4836}
!36 = !{i64 4841}
!37 = !{i64 4883}
!38 = !{i64 5216}
!39 = !{i64 5221}
!40 = !{i64 5224}
!41 = !{i64 4846}
!42 = !{i64 4930}
!43 = !{i64 4956}
!44 = !{i64 4928}
!45 = !{i64 4938}
!46 = !{i64 4940}
!47 = !{i64 4915}
!48 = !{i64 4969}
!49 = !{i64 4972}
!50 = !{i64 4980}
!51 = !{i64 4991}
!52 = !{i64 4998}
!53 = !{i64 5003}
!54 = !{i64 5076}
!55 = !{i64 5124}
!56 = !{i64 5130}
!57 = !{i64 5133}
!58 = !{i64 5185}
!59 = !{i64 5235}
!60 = !{i64 5244}
!61 = !{i64 5246}
!62 = !{i64 5256}
!63 = !{i64 5257}
!64 = !{i64 5383}
!65 = !{i64 5386}
!66 = !{i64 5361}
!67 = !{i64 5364}
!68 = !{i64 5309}
!69 = !{i64 5311}
!70 = !{i64 5313}
!71 = !{i64 5327}
!72 = !{i64 5349}
!73 = !{i64 5371}
!74 = !{i64 5376}
!75 = !{i64 5300}
!76 = !{i64 5391}
!77 = !{i64 5392}
!78 = !{i64 5493}
!79 = !{i64 5496}
!80 = !{i64 5481}
!81 = !{i64 5484}
!82 = !{i64 5444}
!83 = !{i64 5446}
!84 = !{i64 5448}
!85 = !{i64 5462}
!86 = !{i64 5469}
!87 = !{i64 5486}
!88 = !{i64 5435}
!89 = !{i64 5505}
!90 = !{i64 5512}
!91 = !{i64 5513}
!92 = !{i64 5528}
!93 = !{i64 5558}
!94 = !{i64 5585}
!95 = !{i64 5607}
!96 = !{i64 5616}
!97 = !{i64 5621}
!98 = !{i64 5633}
!99 = !{i64 5643}
!100 = !{i64 5665}
!101 = !{i64 5686}
!102 = !{i64 5724}
!103 = !{i64 5729}
!104 = !{i64 5735}
!105 = !{i64 5741}
!106 = !{i64 5753}
!107 = !{i64 5762}
!108 = !{i64 5768}
!109 = !{i64 5774}
!110 = !{i64 5785}
!111 = !{i64 5790}
!112 = !{i64 5796}
!113 = !{i64 5806}
!114 = !{i64 5811}
!115 = !{i64 5816}
!116 = !{i64 5822}
!117 = !{i64 5832}
!118 = !{i64 5837}
!119 = !{i64 5849}
!120 = !{i64 5863}
!121 = !{i64 5872}
!122 = !{i64 5874}
!123 = !{i64 5880}
!124 = !{i64 5896}
