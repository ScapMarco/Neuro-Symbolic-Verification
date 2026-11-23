source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [17 x i8] c"Enter filename: \00"
@global_var_2015 = constant [3 x i8] c"%s\00"
@global_var_201a = constant [19 x i8] c"Error opening file\00"
@global_var_202d = constant [21 x i8] c"Metadata Extractor:\0A\00"
@global_var_2042 = constant [14 x i8] c"Filename: %s\0A\00"
@global_var_2050 = constant [16 x i8] c"Size: %d bytes\0A\00"
@global_var_2060 = constant [10 x i8] c"Content:\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2018 = constant [2 x i8] c"r\00"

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

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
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

define i32 @function_1160(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define void @function_1190(i8* %s) local_unnamed_addr {
dec_label_pc_1190:
  call void @perror(i8* %s), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_11a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define void @function_11b0(i32 %status) local_unnamed_addr {
dec_label_pc_11b0:
  call void @exit(i32 %status), !insn.addr !18
  ret void, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 4777, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-452.3.lcssa.reg2mem = alloca i32, !insn.addr !34
  %.pre-phi21.reg2mem = alloca i64, !insn.addr !34
  %.pre-phi23.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-452.311.reg2mem = alloca i32, !insn.addr !34
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-452.2.lcssa.reg2mem = alloca i32, !insn.addr !34
  %.pre-phi19.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-452.28.reg2mem = alloca i32, !insn.addr !34
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-452.1.lcssa.reg2mem = alloca i32, !insn.addr !34
  %.pre-phi.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-452.0.reg2mem = alloca i32, !insn.addr !34
  %stack_var_-452.16.reg2mem = alloca i32, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %1 = load i32, i32* %0
  %stack_var_-424 = alloca i64, align 8
  %stack_var_-280 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !36
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !37
  %5 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !38
  %6 = call %_IO_FILE* @fopen(i8* nonnull %5, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !38
  %7 = icmp eq %_IO_FILE* %6, null, !insn.addr !39
  %8 = icmp eq i1 %7, false, !insn.addr !40
  br i1 %8, label %dec_label_pc_1385, label %dec_label_pc_136c, !insn.addr !40

dec_label_pc_136c:                                ; preds = %dec_label_pc_12a9
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_201a, i64 0, i64 0)), !insn.addr !41
  call void @exit(i32 1), !insn.addr !42
  unreachable, !insn.addr !42

dec_label_pc_1385:                                ; preds = %dec_label_pc_12a9
  %9 = bitcast i64* %stack_var_-424 to %stat*, !insn.addr !43
  %10 = call i32 @stat(i8* nonnull %5, %stat* nonnull %9), !insn.addr !43
  %11 = add i32 %1, 1, !insn.addr !44
  %12 = call i64* @malloc(i32 %11), !insn.addr !45
  %13 = call i64* @malloc(i32 %11), !insn.addr !46
  %14 = call i32 @fread(i64* %12, i32 %1, i32 1, %_IO_FILE* %6), !insn.addr !47
  %15 = call i32 @fclose(%_IO_FILE* %6), !insn.addr !48
  %16 = icmp sgt i32 %1, 0, !insn.addr !49
  br i1 %16, label %dec_label_pc_152e.preheader.lr.ph, label %dec_label_pc_1385.dec_label_pc_1559_crit_edge, !insn.addr !49

dec_label_pc_1385.dec_label_pc_1559_crit_edge:    ; preds = %dec_label_pc_1385
  %.pre20 = sext i32 %1 to i64, !insn.addr !50
  %.pre22 = ptrtoint i64* %13 to i64, !insn.addr !51
  store i64 %.pre22, i64* %.pre-phi23.reg2mem
  store i64 %.pre20, i64* %.pre-phi21.reg2mem
  br label %dec_label_pc_1559

dec_label_pc_152e.preheader.lr.ph:                ; preds = %dec_label_pc_1385
  %17 = ptrtoint i64* %12 to i64, !insn.addr !45
  %18 = ptrtoint i64* %13 to i64
  store i64 0, i64* %indvars.iv16.reg2mem
  br label %dec_label_pc_152e.preheader

dec_label_pc_1442:                                ; preds = %dec_label_pc_1442.lr.ph, %dec_label_pc_150e
  %stack_var_-452.16.reload = load i32, i32* %stack_var_-452.16.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %19 = load i64, i64* %46, align 8, !insn.addr !52
  %20 = load i64, i64* %41, align 8, !insn.addr !53
  %21 = icmp eq i64 %19, %20, !insn.addr !54
  %22 = icmp eq i1 %21, false, !insn.addr !55
  store i32 %stack_var_-452.16.reload, i32* %stack_var_-452.0.reg2mem, !insn.addr !55
  br i1 %22, label %dec_label_pc_150e, label %dec_label_pc_1485, !insn.addr !55

dec_label_pc_1485:                                ; preds = %dec_label_pc_1442
  %23 = mul i64 %indvars.iv.reload, 8, !insn.addr !56
  %24 = add i64 %23, %17, !insn.addr !57
  %25 = inttoptr i64 %24 to i64*, !insn.addr !58
  %26 = load i64, i64* %25, align 8, !insn.addr !58
  %27 = icmp eq i64 %20, %26, !insn.addr !59
  %28 = icmp eq i1 %27, false, !insn.addr !60
  %29 = icmp eq i64 %26, 0, !insn.addr !61
  %or.cond = or i1 %29, %28
  store i32 %stack_var_-452.16.reload, i32* %stack_var_-452.0.reg2mem, !insn.addr !60
  br i1 %or.cond, label %dec_label_pc_150e, label %dec_label_pc_14e6, !insn.addr !60

dec_label_pc_14e6:                                ; preds = %dec_label_pc_1485
  %30 = sext i32 %stack_var_-452.16.reload to i64, !insn.addr !62
  %31 = mul i64 %30, 8, !insn.addr !63
  %32 = add i64 %31, %18, !insn.addr !64
  %33 = inttoptr i64 %32 to i64*, !insn.addr !65
  store i64 0, i64* %33, align 8, !insn.addr !65
  %34 = add i32 %stack_var_-452.16.reload, 1, !insn.addr !66
  store i32 %34, i32* %stack_var_-452.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_150e, !insn.addr !66

dec_label_pc_150e:                                ; preds = %dec_label_pc_14e6, %dec_label_pc_1485, %dec_label_pc_1442
  %stack_var_-452.0.reload = load i32, i32* %stack_var_-452.0.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %35 = sext i32 %stack_var_-452.0.reload to i64
  %36 = icmp slt i64 %indvars.iv.next, %35, !insn.addr !67
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !67
  store i32 %stack_var_-452.0.reload, i32* %stack_var_-452.16.reg2mem, !insn.addr !67
  store i64 %35, i64* %.pre-phi.reg2mem, !insn.addr !67
  store i32 %stack_var_-452.0.reload, i32* %stack_var_-452.1.lcssa.reg2mem, !insn.addr !67
  br i1 %36, label %dec_label_pc_1442, label %dec_label_pc_1527, !insn.addr !67

dec_label_pc_1527:                                ; preds = %dec_label_pc_150e, %dec_label_pc_1515.preheader.dec_label_pc_1527_crit_edge
  %stack_var_-452.1.lcssa.reload = load i32, i32* %stack_var_-452.1.lcssa.reg2mem
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %37 = icmp slt i64 %indvars.iv.next15, %.pre-phi.reload, !insn.addr !68
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !68
  store i32 %stack_var_-452.1.lcssa.reload, i32* %stack_var_-452.28.reg2mem, !insn.addr !68
  store i64 %.pre-phi.reload, i64* %.pre-phi19.reg2mem, !insn.addr !68
  store i32 %stack_var_-452.1.lcssa.reload, i32* %stack_var_-452.2.lcssa.reg2mem, !insn.addr !68
  br i1 %37, label %dec_label_pc_1515.preheader, label %dec_label_pc_1540, !insn.addr !68

dec_label_pc_1515.preheader:                      ; preds = %dec_label_pc_1515.preheader.lr.ph, %dec_label_pc_1527
  %stack_var_-452.28.reload = load i32, i32* %stack_var_-452.28.reg2mem
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  %38 = icmp sgt i32 %stack_var_-452.28.reload, 0, !insn.addr !67
  br i1 %38, label %dec_label_pc_1442.lr.ph, label %dec_label_pc_1515.preheader.dec_label_pc_1527_crit_edge, !insn.addr !67

dec_label_pc_1515.preheader.dec_label_pc_1527_crit_edge: ; preds = %dec_label_pc_1515.preheader
  %.pre = sext i32 %stack_var_-452.28.reload to i64
  store i64 %.pre, i64* %.pre-phi.reg2mem
  store i32 %stack_var_-452.28.reload, i32* %stack_var_-452.1.lcssa.reg2mem
  br label %dec_label_pc_1527

dec_label_pc_1442.lr.ph:                          ; preds = %dec_label_pc_1515.preheader
  %39 = mul i64 %indvars.iv14.reload, 8, !insn.addr !69
  %40 = add i64 %39, %17, !insn.addr !70
  %41 = inttoptr i64 %40 to i64*, !insn.addr !53
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 %stack_var_-452.28.reload, i32* %stack_var_-452.16.reg2mem
  br label %dec_label_pc_1442

dec_label_pc_1540:                                ; preds = %dec_label_pc_1527, %dec_label_pc_152e.preheader.dec_label_pc_1540_crit_edge
  %stack_var_-452.2.lcssa.reload = load i32, i32* %stack_var_-452.2.lcssa.reg2mem
  %.pre-phi19.reload = load i64, i64* %.pre-phi19.reg2mem
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %42 = icmp slt i64 %indvars.iv.next17, %.pre-phi19.reload, !insn.addr !49
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !49
  store i32 %stack_var_-452.2.lcssa.reload, i32* %stack_var_-452.311.reg2mem, !insn.addr !49
  store i64 %18, i64* %.pre-phi23.reg2mem, !insn.addr !49
  store i64 %.pre-phi19.reload, i64* %.pre-phi21.reg2mem, !insn.addr !49
  store i32 %stack_var_-452.2.lcssa.reload, i32* %stack_var_-452.3.lcssa.reg2mem, !insn.addr !49
  br i1 %42, label %dec_label_pc_152e.preheader, label %dec_label_pc_1559, !insn.addr !49

dec_label_pc_152e.preheader:                      ; preds = %dec_label_pc_152e.preheader.lr.ph, %dec_label_pc_1540
  %stack_var_-452.311.reload = load i32, i32* %stack_var_-452.311.reg2mem
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  %43 = icmp sgt i32 %stack_var_-452.311.reload, 0, !insn.addr !68
  br i1 %43, label %dec_label_pc_1515.preheader.lr.ph, label %dec_label_pc_152e.preheader.dec_label_pc_1540_crit_edge, !insn.addr !68

dec_label_pc_152e.preheader.dec_label_pc_1540_crit_edge: ; preds = %dec_label_pc_152e.preheader
  %.pre18 = sext i32 %stack_var_-452.311.reload to i64
  store i64 %.pre18, i64* %.pre-phi19.reg2mem
  store i32 %stack_var_-452.311.reload, i32* %stack_var_-452.2.lcssa.reg2mem
  br label %dec_label_pc_1540

dec_label_pc_1515.preheader.lr.ph:                ; preds = %dec_label_pc_152e.preheader
  %44 = mul i64 %indvars.iv16.reload, 8
  %45 = add i64 %44, %17
  %46 = inttoptr i64 %45 to i64*
  store i64 0, i64* %indvars.iv14.reg2mem
  store i32 %stack_var_-452.311.reload, i32* %stack_var_-452.28.reg2mem
  br label %dec_label_pc_1515.preheader

dec_label_pc_1559:                                ; preds = %dec_label_pc_1540, %dec_label_pc_1385.dec_label_pc_1559_crit_edge
  %stack_var_-452.3.lcssa.reload = load i32, i32* %stack_var_-452.3.lcssa.reg2mem
  %.pre-phi21.reload = load i64, i64* %.pre-phi21.reg2mem
  %.pre-phi23.reload = load i64, i64* %.pre-phi23.reg2mem
  %47 = mul i64 %.pre-phi21.reload, 8, !insn.addr !71
  %48 = add i64 %47, %.pre-phi23.reload, !insn.addr !72
  %49 = inttoptr i64 %48 to i64*, !insn.addr !73
  store i64 0, i64* %49, align 8, !insn.addr !73
  %50 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_202d, i64 0, i64 0)), !insn.addr !74
  %51 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2042, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !75
  %52 = zext i32 %stack_var_-452.3.lcssa.reload to i64, !insn.addr !76
  %53 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2050, i64 0, i64 0), i64 %52), !insn.addr !77
  %54 = call i32 @puts(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !78
  %55 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2015, i64 0, i64 0), i64* %13), !insn.addr !79
  call void @free(i64* %12), !insn.addr !80
  call void @free(i64* %13), !insn.addr !81
  %56 = call i64 @__readfsqword(i64 40), !insn.addr !82
  %57 = icmp eq i64 %2, %56, !insn.addr !82
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !83
  br i1 %57, label %dec_label_pc_1627, label %dec_label_pc_1622, !insn.addr !83

dec_label_pc_1622:                                ; preds = %dec_label_pc_1559
  call void @__stack_chk_fail(), !insn.addr !84
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_1627, !insn.addr !84

dec_label_pc_1627:                                ; preds = %dec_label_pc_1622, %dec_label_pc_1559
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !85

; uselistorder directives
  uselistorder i64 %indvars.iv16.reload, { 1, 0 }
  uselistorder i32 %stack_var_-452.311.reload, { 2, 3, 1, 0 }
  uselistorder i64 %indvars.iv14.reload, { 1, 0 }
  uselistorder i32 %stack_var_-452.28.reload, { 2, 3, 1, 0 }
  uselistorder i32 %stack_var_-452.0.reload, { 0, 2, 1 }
  uselistorder i32 %stack_var_-452.16.reload, { 2, 3, 0, 1 }
  uselistorder i64 %17, { 2, 1, 0 }
  uselistorder i64* %13, { 2, 3, 1, 0 }
  uselistorder i64* %12, { 0, 2, 1 }
  uselistorder %_IO_FILE* %6, { 1, 0, 2 }
  uselistorder i64* %stack_var_-280, { 0, 2, 1 }
  uselistorder i32 %1, { 3, 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-452.16.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.pre-phi.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-452.1.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv14.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-452.28.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.pre-phi19.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-452.2.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 0, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 0, 1, 3, 4 }
  uselistorder i64 0, { 0, 11, 12, 13, 14, 15, 16, 17, 18, 27, 2, 3, 26, 8, 1, 19, 20, 5, 6, 21, 22, 23, 24, 28, 7, 4, 29, 9, 10, 25 }
  uselistorder label %dec_label_pc_152e.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1540, { 1, 0 }
  uselistorder label %dec_label_pc_1527, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_162c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !86

; uselistorder directives
  uselistorder i32 1, { 1, 24, 19, 25, 20, 22, 21, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 23, 18 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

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
!35 = !{i64 4792}
!36 = !{i64 4895}
!37 = !{i64 4925}
!38 = !{i64 4950}
!39 = !{i64 4962}
!40 = !{i64 4970}
!41 = !{i64 4982}
!42 = !{i64 4992}
!43 = !{i64 5017}
!44 = !{i64 5041}
!45 = !{i64 5049}
!46 = !{i64 5075}
!47 = !{i64 5121}
!48 = !{i64 5136}
!49 = !{i64 5459}
!50 = !{i64 5471}
!51 = !{i64 5481}
!52 = !{i64 5212}
!53 = !{i64 5241}
!54 = !{i64 5244}
!55 = !{i64 5247}
!56 = !{i64 5290}
!57 = !{i64 5305}
!58 = !{i64 5308}
!59 = !{i64 5311}
!60 = !{i64 5314}
!61 = !{i64 5345}
!62 = !{i64 5356}
!63 = !{i64 5358}
!64 = !{i64 5373}
!65 = !{i64 5376}
!66 = !{i64 5383}
!67 = !{i64 5409}
!68 = !{i64 5434}
!69 = !{i64 5223}
!70 = !{i64 5238}
!71 = !{i64 5473}
!72 = !{i64 5488}
!73 = !{i64 5491}
!74 = !{i64 5508}
!75 = !{i64 5538}
!76 = !{i64 5549}
!77 = !{i64 5566}
!78 = !{i64 5581}
!79 = !{i64 5611}
!80 = !{i64 5626}
!81 = !{i64 5641}
!82 = !{i64 5655}
!83 = !{i64 5664}
!84 = !{i64 5666}
!85 = !{i64 5672}
!86 = !{i64 5688}
