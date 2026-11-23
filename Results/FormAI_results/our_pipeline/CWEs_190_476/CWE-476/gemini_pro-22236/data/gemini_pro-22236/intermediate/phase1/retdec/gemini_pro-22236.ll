source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [14 x i8] c"P3\0A%d %d\0A255\0A\00"
@global_var_2014 = constant [10 x i8] c"%d %d %d\0A\00"
@global_var_201e = constant [14 x i8] c"pixel_art.ppm\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"w\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"w\00"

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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0(i32 %seed) local_unnamed_addr {
dec_label_pc_10e0:
  call void @srand(i32 %seed), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1100(i32* %timer) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @time(i32* %timer), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define %_IO_FILE* @function_1120(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @rand(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 6499, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @new_canvas(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1229:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %indvars.iv10.reg2mem = alloca i64, !insn.addr !30
  %.reg2mem = alloca i64, !insn.addr !30
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = trunc i64 %arg2 to i32, !insn.addr !32
  %2 = call i64* @malloc(i32 16), !insn.addr !33
  %3 = ptrtoint i64* %2 to i64, !insn.addr !33
  %4 = bitcast i64* %2 to i32*, !insn.addr !34
  store i32 %0, i32* %4, align 4, !insn.addr !34
  %5 = add i64 %3, 4, !insn.addr !35
  %6 = inttoptr i64 %5 to i32*, !insn.addr !35
  store i32 %1, i32* %6, align 4, !insn.addr !35
  %7 = mul i32 %1, 8, !insn.addr !36
  %8 = call i64* @malloc(i32 %7), !insn.addr !36
  %9 = ptrtoint i64* %8 to i64, !insn.addr !36
  %10 = add i64 %3, 8, !insn.addr !37
  %11 = inttoptr i64 %10 to i64*, !insn.addr !37
  store i64 %9, i64* %11, align 8, !insn.addr !37
  %12 = icmp sgt i32 %1, 0, !insn.addr !38
  br i1 %12, label %dec_label_pc_1282.lr.ph, label %dec_label_pc_12f8, !insn.addr !38

dec_label_pc_1282.lr.ph:                          ; preds = %dec_label_pc_1229
  %13 = mul i32 %0, 4, !insn.addr !39
  %14 = icmp sgt i32 %0, 0
  %wide.trip.count = and i64 %arg1, 4294967295
  %wide.trip.count12 = and i64 %arg2, 4294967295
  store i64 %9, i64* %.reg2mem
  store i64 0, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_1282

dec_label_pc_1282:                                ; preds = %dec_label_pc_12ec.dec_label_pc_1282_crit_edge, %dec_label_pc_1282.lr.ph
  %indvars.iv10.reload = load i64, i64* %indvars.iv10.reg2mem
  %.reload = load i64, i64* %.reg2mem, !insn.addr !40
  %15 = mul i64 %indvars.iv10.reload, 8, !insn.addr !41
  %16 = add i64 %15, %.reload, !insn.addr !42
  %17 = call i64* @malloc(i32 %13), !insn.addr !39
  %18 = ptrtoint i64* %17 to i64, !insn.addr !39
  %19 = inttoptr i64 %16 to i64*, !insn.addr !43
  store i64 %18, i64* %19, align 8, !insn.addr !43
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !44
  br i1 %14, label %dec_label_pc_12b5, label %dec_label_pc_12ec, !insn.addr !44

dec_label_pc_12b5:                                ; preds = %dec_label_pc_1282, %dec_label_pc_12b5
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %20 = load i64, i64* %11, align 8, !insn.addr !45
  %21 = add i64 %20, %15, !insn.addr !46
  %22 = inttoptr i64 %21 to i64*, !insn.addr !47
  %23 = load i64, i64* %22, align 8, !insn.addr !47
  %24 = mul i64 %indvars.iv.reload, 4, !insn.addr !48
  %25 = add i64 %23, %24, !insn.addr !49
  %26 = inttoptr i64 %25 to i32*, !insn.addr !50
  store i32 0, i32* %26, align 4, !insn.addr !50
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !44
  br i1 %exitcond, label %dec_label_pc_12ec, label %dec_label_pc_12b5, !insn.addr !44

dec_label_pc_12ec:                                ; preds = %dec_label_pc_12b5, %dec_label_pc_1282
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next11, %wide.trip.count12
  br i1 %exitcond13, label %dec_label_pc_12f8, label %dec_label_pc_12ec.dec_label_pc_1282_crit_edge, !insn.addr !38

dec_label_pc_12ec.dec_label_pc_1282_crit_edge:    ; preds = %dec_label_pc_12ec
  %.pre = load i64, i64* %11, align 8
  store i64 %.pre, i64* %.reg2mem
  store i64 %indvars.iv.next11, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_1282

dec_label_pc_12f8:                                ; preds = %dec_label_pc_12ec, %dec_label_pc_1229
  ret i64 %3, !insn.addr !51

; uselistorder directives
  uselistorder i64 %15, { 1, 0 }
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv10.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_12b5, { 1, 0 }
}

define i64 @free_canvas(i64 %arg1) local_unnamed_addr {
dec_label_pc_1302:
  %.lcssa.reg2mem = alloca i64, !insn.addr !52
  %storemerge1.reg2mem = alloca i32, !insn.addr !52
  %.reg2mem5 = alloca i64, !insn.addr !52
  %.reg2mem = alloca i64, !insn.addr !52
  %0 = add i64 %arg1, 4, !insn.addr !53
  %1 = inttoptr i64 %0 to i32*, !insn.addr !53
  %2 = load i32, i32* %1, align 4, !insn.addr !53
  %3 = icmp eq i32 %2, 0, !insn.addr !54
  %4 = add i64 %arg1, 8
  %5 = inttoptr i64 %4 to i64*
  %6 = load i64, i64* %5, align 8
  store i64 %6, i64* %.reg2mem, !insn.addr !54
  store i64 0, i64* %.reg2mem5, !insn.addr !54
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !54
  store i64 %6, i64* %.lcssa.reg2mem, !insn.addr !54
  br i1 %3, label %dec_label_pc_134b, label %dec_label_pc_131b, !insn.addr !54

dec_label_pc_131b:                                ; preds = %dec_label_pc_1302, %dec_label_pc_131b
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload6 = load i64, i64* %.reg2mem5
  %.reload = load i64, i64* %.reg2mem
  %7 = mul i64 %.reload6, 8, !insn.addr !55
  %8 = add i64 %7, %.reload, !insn.addr !56
  %9 = inttoptr i64 %8 to i64*, !insn.addr !57
  %10 = load i64, i64* %9, align 8, !insn.addr !57
  %11 = inttoptr i64 %10 to i64*, !insn.addr !58
  call void @free(i64* %11), !insn.addr !58
  %12 = add i32 %storemerge1.reload, 1, !insn.addr !59
  %13 = load i32, i32* %1, align 4, !insn.addr !53
  %14 = zext i32 %13 to i64, !insn.addr !53
  %15 = sext i32 %12 to i64, !insn.addr !54
  %16 = icmp slt i64 %15, %14, !insn.addr !54
  %17 = load i64, i64* %5, align 8
  store i64 %17, i64* %.reg2mem, !insn.addr !54
  store i64 %15, i64* %.reg2mem5, !insn.addr !54
  store i32 %12, i32* %storemerge1.reg2mem, !insn.addr !54
  store i64 %17, i64* %.lcssa.reg2mem, !insn.addr !54
  br i1 %16, label %dec_label_pc_131b, label %dec_label_pc_134b, !insn.addr !54

dec_label_pc_134b:                                ; preds = %dec_label_pc_131b, %dec_label_pc_1302
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %18 = inttoptr i64 %.lcssa.reload to i64*, !insn.addr !60
  call void @free(i64* %18), !insn.addr !60
  %19 = inttoptr i64 %arg1 to i64*, !insn.addr !61
  call void @free(i64* %19), !insn.addr !61
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !62

; uselistorder directives
  uselistorder i64* %5, { 1, 0 }
  uselistorder i32* %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem5, { 2, 0, 1 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2, 3 }
  uselistorder i64 %arg1, { 1, 2, 0 }
  uselistorder label %dec_label_pc_131b, { 1, 0 }
}

define i64 @set_pixel(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4) local_unnamed_addr {
dec_label_pc_136a:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !63
  %1 = load i64, i64* %0
  %2 = icmp slt i32 %arg2, 0, !insn.addr !64
  br i1 %2, label %dec_label_pc_13cc, label %dec_label_pc_1385, !insn.addr !65

dec_label_pc_1385:                                ; preds = %dec_label_pc_136a
  %3 = and i64 %1, 4294967295, !insn.addr !66
  %4 = sext i32 %arg2 to i64, !insn.addr !67
  %5 = icmp sle i64 %3, %4, !insn.addr !67
  %6 = icmp slt i32 %arg3, 0, !insn.addr !68
  %or.cond = or i1 %6, %5
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !67
  br i1 %or.cond, label %dec_label_pc_13cc, label %dec_label_pc_1396, !insn.addr !67

dec_label_pc_1396:                                ; preds = %dec_label_pc_1385
  %7 = add i64 %arg1, 4, !insn.addr !69
  %8 = inttoptr i64 %7 to i32*, !insn.addr !69
  %9 = load i32, i32* %8, align 4, !insn.addr !69
  %10 = zext i32 %9 to i64, !insn.addr !69
  %11 = sext i32 %arg3 to i64, !insn.addr !70
  %12 = icmp slt i64 %11, %10, !insn.addr !70
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !70
  br i1 %12, label %dec_label_pc_13a2, label %dec_label_pc_13cc, !insn.addr !70

dec_label_pc_13a2:                                ; preds = %dec_label_pc_1396
  %13 = add i64 %arg1, 8, !insn.addr !71
  %14 = inttoptr i64 %13 to i64*, !insn.addr !71
  %15 = load i64, i64* %14, align 8, !insn.addr !71
  %16 = mul i64 %11, 8, !insn.addr !72
  %17 = add i64 %15, %16, !insn.addr !73
  %18 = inttoptr i64 %17 to i64*, !insn.addr !74
  %19 = load i64, i64* %18, align 8, !insn.addr !74
  %20 = mul i64 %4, 4, !insn.addr !75
  %21 = add i64 %19, %20, !insn.addr !76
  %22 = zext i32 %arg4 to i64, !insn.addr !77
  %23 = inttoptr i64 %21 to i32*, !insn.addr !78
  store i32 %arg4, i32* %23, align 4, !insn.addr !78
  store i64 %22, i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_13cc, !insn.addr !78

dec_label_pc_13cc:                                ; preds = %dec_label_pc_1385, %dec_label_pc_1396, %dec_label_pc_13a2, %dec_label_pc_136a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1, 3 }
  uselistorder i32 %arg4, { 1, 0 }
  uselistorder label %dec_label_pc_13cc, { 2, 1, 0, 3 }
}

define i64 @draw_line(i64 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_13cf:
  %stack_var_-32.0.reg2mem = alloca i32, !insn.addr !80
  %stack_var_-52.0.reg2mem = alloca i32, !insn.addr !80
  %stack_var_-32.0.ph.reg2mem = alloca i32, !insn.addr !80
  %stack_var_-56.0.ph.reg2mem = alloca i32, !insn.addr !80
  %stack_var_-52.0.ph.reg2mem = alloca i32, !insn.addr !80
  %0 = trunc i64 %arg5 to i32
  %1 = sub i32 %arg4, %arg2, !insn.addr !81
  %2 = sub i32 0, %1, !insn.addr !82
  %3 = icmp slt i32 %2, 0, !insn.addr !82
  %4 = icmp eq i1 %3, false, !insn.addr !83
  %5 = select i1 %4, i32 %2, i32 %1, !insn.addr !83
  %6 = sub i32 %0, %arg3
  %7 = sub i32 0, %6, !insn.addr !84
  %8 = icmp slt i32 %7, 0, !insn.addr !84
  %9 = icmp eq i1 %8, false, !insn.addr !85
  %10 = select i1 %9, i32 %7, i32 %6, !insn.addr !85
  %11 = icmp slt i32 %1, 1
  %12 = select i1 %11, i32 -1, i32 1, !insn.addr !86
  %13 = icmp slt i32 %6, 1
  %14 = select i1 %13, i32 -1, i32 1, !insn.addr !87
  %15 = sub i32 %5, %10, !insn.addr !88
  %16 = trunc i64 %arg6 to i32, !insn.addr !89
  %17 = sub i32 0, %10
  %18 = zext i32 %17 to i64
  store i32 %arg2, i32* %stack_var_-52.0.ph.reg2mem, !insn.addr !90
  store i32 %arg3, i32* %stack_var_-56.0.ph.reg2mem, !insn.addr !90
  store i32 %15, i32* %stack_var_-32.0.ph.reg2mem, !insn.addr !90
  br label %dec_label_pc_144b.outer, !insn.addr !90

dec_label_pc_144b.outer:                          ; preds = %dec_label_pc_1496, %dec_label_pc_13cf
  %stack_var_-32.0.ph.reload = load i32, i32* %stack_var_-32.0.ph.reg2mem
  %stack_var_-56.0.ph.reload = load i32, i32* %stack_var_-56.0.ph.reg2mem
  %stack_var_-52.0.ph.reload = load i32, i32* %stack_var_-52.0.ph.reg2mem
  %19 = icmp eq i32 %stack_var_-56.0.ph.reload, %0
  store i32 %stack_var_-52.0.ph.reload, i32* %stack_var_-52.0.reg2mem
  store i32 %stack_var_-32.0.ph.reload, i32* %stack_var_-32.0.reg2mem
  br label %dec_label_pc_144b

dec_label_pc_144b:                                ; preds = %dec_label_pc_144b.outer, %dec_label_pc_1470
  %stack_var_-52.0.reload = load i32, i32* %stack_var_-52.0.reg2mem
  %20 = call i64 @set_pixel(i64 %arg1, i32 %stack_var_-52.0.reload, i32 %stack_var_-56.0.ph.reload, i32 %16), !insn.addr !91
  %21 = icmp eq i32 %stack_var_-52.0.reload, %arg4, !insn.addr !92
  %or.cond = icmp eq i1 %19, %21
  br i1 %or.cond, label %dec_label_pc_14a4, label %dec_label_pc_1470, !insn.addr !93

dec_label_pc_1470:                                ; preds = %dec_label_pc_144b
  %stack_var_-32.0.reload = load i32, i32* %stack_var_-32.0.reg2mem
  %22 = mul i32 %stack_var_-32.0.reload, 2, !insn.addr !94
  %23 = sext i32 %22 to i64, !insn.addr !95
  %24 = icmp sgt i64 %23, %18, !insn.addr !95
  %25 = select i1 %24, i32 %12, i32 0
  %stack_var_-52.1 = add i32 %25, %stack_var_-52.0.reload
  %26 = select i1 %24, i32 %10, i32 0
  %stack_var_-32.1 = sub i32 %stack_var_-32.0.reload, %26
  %27 = icmp slt i32 %22, %5, !insn.addr !96
  store i32 %stack_var_-52.1, i32* %stack_var_-52.0.reg2mem, !insn.addr !96
  store i32 %stack_var_-32.1, i32* %stack_var_-32.0.reg2mem, !insn.addr !96
  br i1 %27, label %dec_label_pc_1496, label %dec_label_pc_144b, !insn.addr !96

dec_label_pc_1496:                                ; preds = %dec_label_pc_1470
  %28 = add i32 %stack_var_-32.1, %5, !insn.addr !97
  %29 = add i32 %stack_var_-56.0.ph.reload, %14, !insn.addr !98
  store i32 %stack_var_-52.1, i32* %stack_var_-52.0.ph.reg2mem, !insn.addr !99
  store i32 %29, i32* %stack_var_-56.0.ph.reg2mem, !insn.addr !99
  store i32 %28, i32* %stack_var_-32.0.ph.reg2mem, !insn.addr !99
  br label %dec_label_pc_144b.outer, !insn.addr !99

dec_label_pc_14a4:                                ; preds = %dec_label_pc_144b
  %30 = and i64 %arg5, 4294967295, !insn.addr !100
  ret i64 %30, !insn.addr !101

; uselistorder directives
  uselistorder i32 %stack_var_-32.1, { 1, 0 }
  uselistorder i32 %stack_var_-52.1, { 1, 0 }
  uselistorder i32 %22, { 1, 0 }
  uselistorder i32 %stack_var_-52.0.reload, { 2, 0, 1 }
  uselistorder i32 %stack_var_-56.0.ph.reload, { 2, 1, 0 }
  uselistorder i32* %stack_var_-52.0.ph.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-56.0.ph.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-32.0.ph.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-52.0.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-32.0.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_144b, { 1, 0 }
}

define i64 @draw_rectangle(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_14a8:
  %0 = trunc i64 %arg2 to i32, !insn.addr !102
  %1 = trunc i64 %arg3 to i32, !insn.addr !103
  %2 = trunc i64 %arg4 to i32, !insn.addr !104
  %3 = trunc i64 %arg5 to i32, !insn.addr !105
  %4 = and i64 %arg6, 4294967295, !insn.addr !106
  %5 = and i64 %arg5, 4294967295, !insn.addr !107
  %6 = call i64 @draw_line(i64 %arg1, i32 %0, i32 %1, i32 %0, i64 %5, i64 %4), !insn.addr !108
  %7 = call i64 @draw_line(i64 %arg1, i32 %0, i32 %3, i32 %2, i64 %5, i64 %4), !insn.addr !109
  %8 = and i64 %arg3, 4294967295, !insn.addr !110
  %9 = call i64 @draw_line(i64 %arg1, i32 %2, i32 %3, i32 %2, i64 %8, i64 %4), !insn.addr !111
  %10 = call i64 @draw_line(i64 %arg1, i32 %2, i32 %1, i32 %0, i64 %8, i64 %4), !insn.addr !112
  ret i64 %10, !insn.addr !113
}

define i64 @draw_circle(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_1554:
  %stack_var_-16.0.lcssa.reg2mem = alloca i64, !insn.addr !114
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !114
  %stack_var_-20.0.reg2mem = alloca i32, !insn.addr !114
  %stack_var_-28.0.reg2mem = alloca i32, !insn.addr !114
  %stack_var_-28.18.reg2mem = alloca i32, !insn.addr !114
  %stack_var_-24.09.reg2mem = alloca i32, !insn.addr !114
  %stack_var_-20.110.reg2mem = alloca i32, !insn.addr !114
  %stack_var_-16.011.reg2mem = alloca i32, !insn.addr !114
  %stack_var_-12.112.reg2mem = alloca i64, !insn.addr !114
  %0 = trunc i64 %arg2 to i32, !insn.addr !115
  %1 = trunc i64 %arg3 to i32, !insn.addr !116
  %2 = trunc i64 %arg4 to i32, !insn.addr !117
  %sext6 = mul i64 %arg4, 4294967296
  %3 = ashr exact i64 %sext6, 32, !insn.addr !118
  %4 = add i64 %arg4, %arg3, !insn.addr !119
  %5 = trunc i64 %4 to i32, !insn.addr !119
  %6 = trunc i64 %arg5 to i32, !insn.addr !120
  %7 = call i64 @set_pixel(i64 %arg1, i32 %0, i32 %5, i32 %6), !insn.addr !121
  %8 = sub i32 %1, %2, !insn.addr !122
  %9 = call i64 @set_pixel(i64 %arg1, i32 %0, i32 %8, i32 %6), !insn.addr !123
  %10 = add i64 %arg4, %arg2, !insn.addr !124
  %11 = trunc i64 %10 to i32, !insn.addr !124
  %12 = call i64 @set_pixel(i64 %arg1, i32 %11, i32 %1, i32 %6), !insn.addr !125
  %13 = sub i32 %0, %2, !insn.addr !126
  %14 = call i64 @set_pixel(i64 %arg1, i32 %13, i32 %1, i32 %6), !insn.addr !127
  %15 = trunc i64 %3 to i32, !insn.addr !128
  %16 = icmp sgt i32 %15, 0, !insn.addr !129
  store i64 0, i64* %stack_var_-16.0.lcssa.reg2mem, !insn.addr !129
  br i1 %16, label %dec_label_pc_1612.lr.ph, label %dec_label_pc_1750, !insn.addr !129

dec_label_pc_1612.lr.ph:                          ; preds = %dec_label_pc_1554
  %sext = mul i64 %arg2, 4294967296
  %17 = ashr exact i64 %sext, 32, !insn.addr !115
  %sext4 = mul i64 %arg3, 4294967296
  %18 = ashr exact i64 %sext4, 32, !insn.addr !116
  %19 = mul i32 %2, 2, !insn.addr !130
  %20 = sub i32 0, %19, !insn.addr !130
  %21 = sub i32 1, %2, !insn.addr !131
  %22 = trunc i64 %17 to i32
  %23 = trunc i64 %18 to i32
  store i64 %3, i64* %stack_var_-12.112.reg2mem
  store i32 0, i32* %stack_var_-16.011.reg2mem
  store i32 %20, i32* %stack_var_-20.110.reg2mem
  store i32 1, i32* %stack_var_-24.09.reg2mem
  store i32 %21, i32* %stack_var_-28.18.reg2mem
  br label %dec_label_pc_1612

dec_label_pc_1612:                                ; preds = %dec_label_pc_1612.lr.ph, %dec_label_pc_1626
  %stack_var_-28.18.reload = load i32, i32* %stack_var_-28.18.reg2mem
  %stack_var_-24.09.reload = load i32, i32* %stack_var_-24.09.reg2mem
  %stack_var_-20.110.reload = load i32, i32* %stack_var_-20.110.reg2mem
  %stack_var_-16.011.reload = load i32, i32* %stack_var_-16.011.reg2mem
  %stack_var_-12.112.reload = load i64, i64* %stack_var_-12.112.reg2mem
  %24 = icmp slt i32 %stack_var_-28.18.reload, 0, !insn.addr !132
  store i32 %stack_var_-28.18.reload, i32* %stack_var_-28.0.reg2mem, !insn.addr !133
  store i32 %stack_var_-20.110.reload, i32* %stack_var_-20.0.reg2mem, !insn.addr !133
  store i64 %stack_var_-12.112.reload, i64* %stack_var_-12.0.reg2mem, !insn.addr !133
  br i1 %24, label %dec_label_pc_1626, label %dec_label_pc_1618, !insn.addr !133

dec_label_pc_1618:                                ; preds = %dec_label_pc_1612
  %25 = mul i64 %stack_var_-12.112.reload, 4294967296, !insn.addr !134
  %sext7 = add i64 %25, -4294967296
  %26 = ashr exact i64 %sext7, 32, !insn.addr !134
  %27 = add i32 %stack_var_-20.110.reload, 2, !insn.addr !135
  %28 = add i32 %stack_var_-28.18.reload, %27, !insn.addr !136
  store i32 %28, i32* %stack_var_-28.0.reg2mem, !insn.addr !136
  store i32 %27, i32* %stack_var_-20.0.reg2mem, !insn.addr !136
  store i64 %26, i64* %stack_var_-12.0.reg2mem, !insn.addr !136
  br label %dec_label_pc_1626, !insn.addr !136

dec_label_pc_1626:                                ; preds = %dec_label_pc_1618, %dec_label_pc_1612
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %stack_var_-20.0.reload = load i32, i32* %stack_var_-20.0.reg2mem
  %stack_var_-28.0.reload = load i32, i32* %stack_var_-28.0.reg2mem
  %29 = add nuw nsw i32 %stack_var_-16.011.reload, 1, !insn.addr !137
  %30 = add nuw i32 %stack_var_-24.09.reload, 2, !insn.addr !138
  %31 = add i32 %stack_var_-28.0.reload, %30, !insn.addr !139
  %32 = add i64 %stack_var_-12.0.reload, %18, !insn.addr !140
  %33 = trunc i64 %32 to i32, !insn.addr !140
  %34 = add i32 %29, %22, !insn.addr !141
  %35 = call i64 @set_pixel(i64 %arg1, i32 %34, i32 %33, i32 %6), !insn.addr !142
  %36 = sub i32 %22, %29, !insn.addr !143
  %37 = call i64 @set_pixel(i64 %arg1, i32 %36, i32 %33, i32 %6), !insn.addr !144
  %38 = trunc i64 %stack_var_-12.0.reload to i32
  %39 = sub i32 %23, %38, !insn.addr !145
  %40 = call i64 @set_pixel(i64 %arg1, i32 %34, i32 %39, i32 %6), !insn.addr !146
  %41 = call i64 @set_pixel(i64 %arg1, i32 %36, i32 %39, i32 %6), !insn.addr !147
  %42 = add i32 %29, %23, !insn.addr !148
  %43 = add i64 %stack_var_-12.0.reload, %17, !insn.addr !149
  %44 = trunc i64 %43 to i32, !insn.addr !149
  %45 = call i64 @set_pixel(i64 %arg1, i32 %44, i32 %42, i32 %6), !insn.addr !150
  %46 = sub i32 %22, %38, !insn.addr !151
  %47 = call i64 @set_pixel(i64 %arg1, i32 %46, i32 %42, i32 %6), !insn.addr !152
  %48 = sub i32 %23, %29, !insn.addr !153
  %49 = call i64 @set_pixel(i64 %arg1, i32 %44, i32 %48, i32 %6), !insn.addr !154
  %50 = call i64 @set_pixel(i64 %arg1, i32 %46, i32 %48, i32 %6), !insn.addr !155
  %51 = icmp slt i32 %29, %38, !insn.addr !129
  store i64 %stack_var_-12.0.reload, i64* %stack_var_-12.112.reg2mem, !insn.addr !129
  store i32 %29, i32* %stack_var_-16.011.reg2mem, !insn.addr !129
  store i32 %stack_var_-20.0.reload, i32* %stack_var_-20.110.reg2mem, !insn.addr !129
  store i32 %30, i32* %stack_var_-24.09.reg2mem, !insn.addr !129
  store i32 %31, i32* %stack_var_-28.18.reg2mem, !insn.addr !129
  br i1 %51, label %dec_label_pc_1612, label %dec_label_pc_1744.dec_label_pc_1750_crit_edge, !insn.addr !129

dec_label_pc_1744.dec_label_pc_1750_crit_edge:    ; preds = %dec_label_pc_1626
  %phitmp = zext i32 %29 to i64
  store i64 %phitmp, i64* %stack_var_-16.0.lcssa.reg2mem
  br label %dec_label_pc_1750

dec_label_pc_1750:                                ; preds = %dec_label_pc_1744.dec_label_pc_1750_crit_edge, %dec_label_pc_1554
  %stack_var_-16.0.lcssa.reload = load i64, i64* %stack_var_-16.0.lcssa.reg2mem
  ret i64 %stack_var_-16.0.lcssa.reload, !insn.addr !156

; uselistorder directives
  uselistorder i32 %29, { 1, 0, 4, 6, 2, 5, 3 }
  uselistorder i64 %stack_var_-12.0.reload, { 3, 2, 0, 1 }
  uselistorder i64 %stack_var_-12.112.reload, { 1, 0 }
  uselistorder i32 %stack_var_-20.110.reload, { 1, 0 }
  uselistorder i32 %stack_var_-28.18.reload, { 2, 0, 1 }
  uselistorder i32 %23, { 1, 0, 2 }
  uselistorder i32 %22, { 1, 2, 0 }
  uselistorder i32 %6, { 0, 1, 2, 3, 4, 5, 6, 7, 9, 8, 10, 11 }
  uselistorder i32 %2, { 1, 0, 3, 2 }
  uselistorder i64* %stack_var_-12.112.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-16.011.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-20.110.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-24.09.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-28.18.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-16.0.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 2, { 2, 3, 0, 1 }
  uselistorder i64 (i64, i32, i32, i32)* @set_pixel, { 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i64 %arg4, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_1612, { 1, 0 }
}

define i64 @fill_region(i64 %arg1, i64 %arg2, i32 %arg3, i32 %arg4) local_unnamed_addr {
dec_label_pc_1754:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !157
  %1 = load i64, i64* %0
  %2 = trunc i64 %arg2 to i32, !insn.addr !158
  %3 = icmp slt i32 %2, 0, !insn.addr !159
  br i1 %3, label %dec_label_pc_1862, label %dec_label_pc_1777, !insn.addr !160

dec_label_pc_1777:                                ; preds = %dec_label_pc_1754
  %sext = mul i64 %arg2, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !158
  %5 = and i64 %1, 4294967295, !insn.addr !161
  %6 = icmp sge i64 %4, %5, !insn.addr !162
  %7 = icmp slt i32 %arg3, 0, !insn.addr !163
  %or.cond = or i1 %7, %6
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !162
  br i1 %or.cond, label %dec_label_pc_1862, label %dec_label_pc_1790, !insn.addr !162

dec_label_pc_1790:                                ; preds = %dec_label_pc_1777
  %8 = add i64 %arg1, 4, !insn.addr !164
  %9 = inttoptr i64 %8 to i32*, !insn.addr !164
  %10 = load i32, i32* %9, align 4, !insn.addr !164
  %11 = zext i32 %10 to i64, !insn.addr !164
  %12 = sext i32 %arg3 to i64, !insn.addr !165
  %13 = icmp slt i64 %12, %11, !insn.addr !165
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !165
  br i1 %13, label %dec_label_pc_17a0, label %dec_label_pc_1862, !insn.addr !165

dec_label_pc_17a0:                                ; preds = %dec_label_pc_1790
  %14 = add i64 %arg1, 8, !insn.addr !166
  %15 = inttoptr i64 %14 to i64*, !insn.addr !166
  %16 = load i64, i64* %15, align 8, !insn.addr !166
  %17 = mul i64 %12, 8, !insn.addr !167
  %18 = add i64 %16, %17, !insn.addr !168
  %19 = inttoptr i64 %18 to i64*, !insn.addr !169
  %20 = load i64, i64* %19, align 8, !insn.addr !169
  %21 = ashr exact i64 %sext, 30, !insn.addr !170
  %22 = add i64 %20, %21, !insn.addr !171
  %23 = inttoptr i64 %22 to i32*, !insn.addr !172
  %24 = load i32, i32* %23, align 4, !insn.addr !172
  %25 = zext i32 %24 to i64, !insn.addr !172
  %26 = icmp eq i32 %24, %arg4, !insn.addr !173
  store i64 %25, i64* %rax.0.reg2mem, !insn.addr !174
  br i1 %26, label %dec_label_pc_1862, label %dec_label_pc_17d0, !insn.addr !174

dec_label_pc_17d0:                                ; preds = %dec_label_pc_17a0
  store i32 %arg4, i32* %23, align 4, !insn.addr !175
  %27 = add nsw i64 %4, 1, !insn.addr !176
  %28 = and i64 %27, 4294967295, !insn.addr !176
  %29 = call i64 @fill_region(i64 %arg1, i64 %28, i32 %arg3, i32 %arg4), !insn.addr !177
  %30 = add nsw i64 %4, 4294967295, !insn.addr !178
  %31 = and i64 %30, 4294967295, !insn.addr !178
  %32 = call i64 @fill_region(i64 %arg1, i64 %31, i32 %arg3, i32 %arg4), !insn.addr !179
  %33 = add i32 %arg3, 1, !insn.addr !180
  %34 = and i64 %4, 4294967295, !insn.addr !181
  %35 = call i64 @fill_region(i64 %arg1, i64 %34, i32 %33, i32 %arg4), !insn.addr !182
  %36 = add i32 %arg3, -1, !insn.addr !183
  %37 = call i64 @fill_region(i64 %arg1, i64 %34, i32 %36, i32 %arg4), !insn.addr !184
  store i64 %37, i64* %rax.0.reg2mem, !insn.addr !184
  br label %dec_label_pc_1862, !insn.addr !184

dec_label_pc_1862:                                ; preds = %dec_label_pc_1777, %dec_label_pc_1790, %dec_label_pc_17d0, %dec_label_pc_17a0, %dec_label_pc_1754
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !185

; uselistorder directives
  uselistorder i64 %4, { 1, 2, 3, 0 }
  uselistorder i64 %sext, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 3, 1, 4 }
  uselistorder i32 -1, { 2, 0, 1 }
  uselistorder i64 (i64, i64, i32, i32)* @fill_region, { 3, 2, 1, 0 }
  uselistorder i64 1, { 2, 0, 1 }
  uselistorder i32 %arg4, { 1, 3, 2, 4, 5, 0 }
  uselistorder i32 %arg3, { 0, 2, 1, 3, 4, 5 }
  uselistorder i64 %arg1, { 0, 2, 1, 3, 4, 5 }
  uselistorder label %dec_label_pc_1862, { 2, 3, 1, 0, 4 }
}

define i64 @save_ppm(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1865:
  %0 = alloca i64
  %storemerge4.reg2mem = alloca i32, !insn.addr !186
  %.reg2mem13 = alloca i64, !insn.addr !186
  %.reg2mem11 = alloca i32, !insn.addr !186
  %.reg2mem9 = alloca i32, !insn.addr !186
  %.reg2mem7 = alloca i32, !insn.addr !186
  %.reg2mem5 = alloca i32, !insn.addr !186
  %storemerge23.reg2mem = alloca i32, !insn.addr !186
  %.reg2mem = alloca i64, !insn.addr !186
  %1 = load i64, i64* %0
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !187
  %3 = call %_IO_FILE* @fopen(i8* %2, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !187
  %4 = add i64 %arg1, 4, !insn.addr !188
  %5 = inttoptr i64 %4 to i32*, !insn.addr !188
  %6 = load i32, i32* %5, align 4, !insn.addr !188
  %7 = zext i32 %6 to i64, !insn.addr !188
  %8 = and i64 %1, 4294967295
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2006, i64 0, i64 0), i64 %8, i64 %7), !insn.addr !189
  %10 = load i32, i32* %5, align 4, !insn.addr !190
  %11 = icmp eq i32 %10, 0, !insn.addr !191
  br i1 %11, label %dec_label_pc_1954, label %dec_label_pc_1935.preheader.lr.ph, !insn.addr !191

dec_label_pc_1935.preheader.lr.ph:                ; preds = %dec_label_pc_1865
  %12 = trunc i64 %1 to i32
  %13 = add i64 %arg1, 8
  %14 = inttoptr i64 %13 to i64*
  store i32 %10, i32* %.reg2mem9
  store i32 %12, i32* %.reg2mem11
  store i64 0, i64* %.reg2mem13
  store i32 0, i32* %storemerge4.reg2mem
  br label %dec_label_pc_1935.preheader

dec_label_pc_18cd:                                ; preds = %dec_label_pc_18cd.lr.ph, %dec_label_pc_18cd
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %15 = load i64, i64* %14, align 8, !insn.addr !192
  %16 = add i64 %15, %40, !insn.addr !193
  %17 = inttoptr i64 %16 to i64*, !insn.addr !194
  %18 = load i64, i64* %17, align 8, !insn.addr !194
  %19 = mul i64 %.reload, 4, !insn.addr !195
  %20 = add i64 %18, %19, !insn.addr !196
  %21 = inttoptr i64 %20 to i32*, !insn.addr !197
  %22 = load i32, i32* %21, align 4, !insn.addr !197
  %23 = udiv i32 %22, 64, !insn.addr !198
  %24 = urem i32 %23, 4, !insn.addr !199
  %25 = udiv i32 %22, 4, !insn.addr !200
  %26 = and i32 %25, 14, !insn.addr !201
  %27 = zext i32 %26 to i64, !insn.addr !202
  %.tr = zext i32 %22 to i64
  %28 = mul i64 %.tr, 32, !insn.addr !203
  %29 = and i64 %28, 224, !insn.addr !203
  %30 = zext i32 %24 to i64, !insn.addr !204
  %31 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %3, i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2014, i64 0, i64 0), i64 %29, i64 %27, i64 %30), !insn.addr !205
  %32 = add i32 %storemerge23.reload, 1, !insn.addr !206
  %33 = sext i32 %32 to i64, !insn.addr !207
  %34 = icmp sgt i64 %8, %33, !insn.addr !207
  store i64 %33, i64* %.reg2mem, !insn.addr !207
  store i32 %32, i32* %storemerge23.reg2mem, !insn.addr !207
  br i1 %34, label %dec_label_pc_18cd, label %dec_label_pc_1935.dec_label_pc_1940_crit_edge, !insn.addr !207

dec_label_pc_1935.dec_label_pc_1940_crit_edge:    ; preds = %dec_label_pc_18cd
  %.pre = load i32, i32* %5, align 4
  store i32 %.pre, i32* %.reg2mem5
  store i32 %12, i32* %.reg2mem7
  br label %dec_label_pc_1940

dec_label_pc_1940:                                ; preds = %dec_label_pc_1935.preheader, %dec_label_pc_1935.dec_label_pc_1940_crit_edge
  %.reload8 = load i32, i32* %.reg2mem7
  %.reload6 = load i32, i32* %.reg2mem5, !insn.addr !190
  %35 = add i32 %storemerge4.reload, 1, !insn.addr !208
  %36 = zext i32 %.reload6 to i64, !insn.addr !190
  %37 = sext i32 %35 to i64, !insn.addr !191
  %38 = icmp slt i64 %37, %36, !insn.addr !191
  store i32 %.reload6, i32* %.reg2mem9, !insn.addr !191
  store i32 %.reload8, i32* %.reg2mem11, !insn.addr !191
  store i64 %37, i64* %.reg2mem13, !insn.addr !191
  store i32 %35, i32* %storemerge4.reg2mem, !insn.addr !191
  br i1 %38, label %dec_label_pc_1935.preheader, label %dec_label_pc_1954, !insn.addr !191

dec_label_pc_1935.preheader:                      ; preds = %dec_label_pc_1935.preheader.lr.ph, %dec_label_pc_1940
  %storemerge4.reload = load i32, i32* %storemerge4.reg2mem
  %.reload12 = load i32, i32* %.reg2mem11, !insn.addr !209
  %.reload10 = load i32, i32* %.reg2mem9
  %39 = icmp eq i32 %.reload12, 0, !insn.addr !207
  store i32 %.reload10, i32* %.reg2mem5, !insn.addr !207
  store i32 0, i32* %.reg2mem7, !insn.addr !207
  br i1 %39, label %dec_label_pc_1940, label %dec_label_pc_18cd.lr.ph, !insn.addr !207

dec_label_pc_18cd.lr.ph:                          ; preds = %dec_label_pc_1935.preheader
  %.reload14 = load i64, i64* %.reg2mem13
  %40 = mul i64 %.reload14, 8, !insn.addr !210
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge23.reg2mem
  br label %dec_label_pc_18cd

dec_label_pc_1954:                                ; preds = %dec_label_pc_1940, %dec_label_pc_1865
  %41 = call i32 @fclose(%_IO_FILE* %3), !insn.addr !211
  %42 = sext i32 %41 to i64, !insn.addr !211
  ret i64 %42, !insn.addr !212

; uselistorder directives
  uselistorder i32 %22, { 2, 0, 1 }
  uselistorder i32 %12, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem5, { 2, 0, 1 }
  uselistorder i32* %.reg2mem7, { 2, 0, 1 }
  uselistorder i64 32, { 0, 1, 2, 4, 5, 3 }
  uselistorder i32 4, { 1, 2, 0 }
  uselistorder i64 8, { 0, 5, 1, 6, 2, 7, 3, 8, 4, 9 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1935.preheader, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1963:
  %storemerge3.reg2mem = alloca i32, !insn.addr !213
  %0 = call i32 @time(i32* null), !insn.addr !214
  call void @srand(i32 %0), !insn.addr !215
  %1 = call i64 @new_canvas(i64 640, i64 480), !insn.addr !216
  %2 = inttoptr i64 %1 to i32*, !insn.addr !217
  %3 = add i64 %1, 4
  %4 = inttoptr i64 %3 to i32*
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_199f

dec_label_pc_199f:                                ; preds = %dec_label_pc_199f, %dec_label_pc_1963
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %5 = call i32 @rand(), !insn.addr !218
  %6 = load i32, i32* %2, align 4, !insn.addr !219
  %7 = ashr i32 %5, 31, !insn.addr !220
  %8 = zext i32 %5 to i64, !insn.addr !221
  %9 = zext i32 %7 to i64, !insn.addr !221
  %10 = mul i64 %9, 4294967296, !insn.addr !221
  %11 = or i64 %10, %8, !insn.addr !221
  %12 = zext i32 %6 to i64, !insn.addr !221
  %13 = srem i64 %11, %12, !insn.addr !221
  %14 = trunc i64 %13 to i32, !insn.addr !221
  %15 = call i32 @rand(), !insn.addr !222
  %16 = load i32, i32* %4, align 4, !insn.addr !223
  %17 = ashr i32 %15, 31, !insn.addr !224
  %18 = zext i32 %15 to i64, !insn.addr !225
  %19 = zext i32 %17 to i64, !insn.addr !225
  %20 = mul i64 %19, 4294967296, !insn.addr !225
  %21 = or i64 %20, %18, !insn.addr !225
  %22 = zext i32 %16 to i64, !insn.addr !225
  %23 = srem i64 %21, %22, !insn.addr !225
  %24 = trunc i64 %23 to i32, !insn.addr !225
  %25 = call i32 @rand(), !insn.addr !226
  %26 = load i32, i32* %2, align 4, !insn.addr !227
  %27 = ashr i32 %25, 31, !insn.addr !228
  %28 = zext i32 %25 to i64, !insn.addr !229
  %29 = zext i32 %27 to i64, !insn.addr !229
  %30 = mul i64 %29, 4294967296, !insn.addr !229
  %31 = or i64 %30, %28, !insn.addr !229
  %32 = zext i32 %26 to i64, !insn.addr !229
  %33 = srem i64 %31, %32, !insn.addr !229
  %34 = trunc i64 %33 to i32, !insn.addr !229
  %35 = call i32 @rand(), !insn.addr !230
  %36 = load i32, i32* %4, align 4, !insn.addr !231
  %37 = ashr i32 %35, 31, !insn.addr !232
  %38 = zext i32 %35 to i64, !insn.addr !233
  %39 = zext i32 %37 to i64, !insn.addr !233
  %40 = mul i64 %39, 4294967296, !insn.addr !233
  %41 = or i64 %40, %38, !insn.addr !233
  %42 = zext i32 %36 to i64, !insn.addr !233
  %43 = srem i64 %41, %42, !insn.addr !233
  %44 = call i32 @rand(), !insn.addr !234
  %45 = srem i32 %44, 8, !insn.addr !235
  %46 = zext i32 %45 to i64, !insn.addr !236
  %47 = and i64 %43, 4294967295, !insn.addr !237
  %48 = call i64 @draw_line(i64 %1, i32 %14, i32 %24, i32 %34, i64 %47, i64 %46), !insn.addr !238
  %49 = add nuw nsw i32 %storemerge3.reload, 1, !insn.addr !239
  %exitcond = icmp eq i32 %49, 100
  store i32 %49, i32* %storemerge3.reg2mem, !insn.addr !240
  br i1 %exitcond, label %dec_label_pc_1a30, label %dec_label_pc_199f, !insn.addr !240

dec_label_pc_1a30:                                ; preds = %dec_label_pc_199f
  %50 = call i64 @save_ppm(i64 %1, i64 ptrtoint ([14 x i8]* @global_var_201e to i64)), !insn.addr !241
  %51 = call i64 @free_canvas(i64 %1), !insn.addr !242
  ret i64 0, !insn.addr !243

; uselistorder directives
  uselistorder i64 %1, { 2, 3, 0, 1, 4 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i64 0, { 7, 1, 13, 14, 0, 15, 16, 8, 9, 2, 3, 4, 5, 18, 10, 6, 19, 11, 12, 17 }
  uselistorder i64 (i64, i32, i32, i32, i64, i64)* @draw_line, { 4, 3, 2, 1, 0 }
  uselistorder i64 4294967295, { 6, 0, 7, 8, 9, 10, 1, 11, 12, 13, 2, 3, 5, 4 }
  uselistorder i32 8, { 1, 0 }
  uselistorder i64 4294967296, { 0, 1, 2, 3, 4, 5, 7, 8, 6 }
  uselistorder i32 ()* @rand, { 4, 0, 1, 2, 3, 5 }
  uselistorder i32 0, { 0, 3, 2, 6, 1, 7, 15, 17, 18, 4, 14, 8, 12, 13, 19, 20, 21, 22, 23, 16, 24, 5, 9, 25, 10, 11 }
  uselistorder i64 4, { 3, 0, 4, 5, 1, 6, 7, 2, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1a5c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !244

; uselistorder directives
  uselistorder i32 1, { 4, 46, 5, 48, 47, 13, 12, 11, 10, 9, 8, 7, 6, 3, 41, 14, 2, 49, 20, 42, 24, 23, 22, 21, 19, 18, 17, 16, 15, 39, 43, 40, 44, 29, 28, 27, 26, 25, 30, 1, 50, 34, 33, 32, 31, 37, 36, 35, 0, 45, 38 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4662}
!32 = !{i64 4665}
!33 = !{i64 4673}
!34 = !{i64 4689}
!35 = !{i64 4698}
!36 = !{i64 4713}
!37 = !{i64 4725}
!38 = !{i64 4854}
!39 = !{i64 4772}
!40 = !{i64 4751}
!41 = !{i64 4761}
!42 = !{i64 4765}
!43 = !{i64 4777}
!44 = !{i64 4842}
!45 = !{i64 4793}
!46 = !{i64 4807}
!47 = !{i64 4810}
!48 = !{i64 4819}
!49 = !{i64 4823}
!50 = !{i64 4826}
!51 = !{i64 4865}
!52 = !{i64 4866}
!53 = !{i64 4931}
!54 = !{i64 4937}
!55 = !{i64 4905}
!56 = !{i64 4909}
!57 = !{i64 4912}
!58 = !{i64 4918}
!59 = !{i64 4923}
!60 = !{i64 4950}
!61 = !{i64 4962}
!62 = !{i64 4969}
!63 = !{i64 4970}
!64 = !{i64 4991}
!65 = !{i64 4995}
!66 = !{i64 5001}
!67 = !{i64 5006}
!68 = !{i64 5008}
!69 = !{i64 5018}
!70 = !{i64 5024}
!71 = !{i64 5030}
!72 = !{i64 5040}
!73 = !{i64 5044}
!74 = !{i64 5047}
!75 = !{i64 5056}
!76 = !{i64 5060}
!77 = !{i64 5063}
!78 = !{i64 5066}
!79 = !{i64 5070}
!80 = !{i64 5071}
!81 = !{i64 5107}
!82 = !{i64 5112}
!83 = !{i64 5114}
!84 = !{i64 5128}
!85 = !{i64 5130}
!86 = !{i64 5158}
!87 = !{i64 5183}
!88 = !{i64 5189}
!89 = !{i64 5195}
!90 = !{i64 5192}
!91 = !{i64 5211}
!92 = !{i64 5219}
!93 = !{i64 5222}
!94 = !{i64 5235}
!95 = !{i64 5248}
!96 = !{i64 5268}
!97 = !{i64 5273}
!98 = !{i64 5279}
!99 = !{i64 5282}
!100 = !{i64 5224}
!101 = !{i64 5287}
!102 = !{i64 5304}
!103 = !{i64 5307}
!104 = !{i64 5310}
!105 = !{i64 5313}
!106 = !{i64 5341}
!107 = !{i64 5344}
!108 = !{i64 5350}
!109 = !{i64 5384}
!110 = !{i64 5412}
!111 = !{i64 5418}
!112 = !{i64 5452}
!113 = !{i64 5459}
!114 = !{i64 5460}
!115 = !{i64 5476}
!116 = !{i64 5479}
!117 = !{i64 5482}
!118 = !{i64 5532}
!119 = !{i64 5541}
!120 = !{i64 5544}
!121 = !{i64 5561}
!122 = !{i64 5569}
!123 = !{i64 5587}
!124 = !{i64 5598}
!125 = !{i64 5614}
!126 = !{i64 5622}
!127 = !{i64 5640}
!128 = !{i64 5959}
!129 = !{i64 5962}
!130 = !{i64 5517}
!131 = !{i64 5494}
!132 = !{i64 5650}
!133 = !{i64 5654}
!134 = !{i64 5656}
!135 = !{i64 5660}
!136 = !{i64 5667}
!137 = !{i64 5670}
!138 = !{i64 5674}
!139 = !{i64 5681}
!140 = !{i64 5690}
!141 = !{i64 5699}
!142 = !{i64 5716}
!143 = !{i64 5733}
!144 = !{i64 5752}
!145 = !{i64 5760}
!146 = !{i64 5784}
!147 = !{i64 5815}
!148 = !{i64 5826}
!149 = !{i64 5835}
!150 = !{i64 5852}
!151 = !{i64 5869}
!152 = !{i64 5888}
!153 = !{i64 5896}
!154 = !{i64 5920}
!155 = !{i64 5951}
!156 = !{i64 5971}
!157 = !{i64 5972}
!158 = !{i64 5988}
!159 = !{i64 5997}
!160 = !{i64 6001}
!161 = !{i64 6011}
!162 = !{i64 6016}
!163 = !{i64 6022}
!164 = !{i64 6036}
!165 = !{i64 6042}
!166 = !{i64 6052}
!167 = !{i64 6062}
!168 = !{i64 6066}
!169 = !{i64 6069}
!170 = !{i64 6078}
!171 = !{i64 6082}
!172 = !{i64 6085}
!173 = !{i64 6087}
!174 = !{i64 6090}
!175 = !{i64 6136}
!176 = !{i64 6141}
!177 = !{i64 6157}
!178 = !{i64 6165}
!179 = !{i64 6181}
!180 = !{i64 6189}
!181 = !{i64 6195}
!182 = !{i64 6209}
!183 = !{i64 6217}
!184 = !{i64 6237}
!185 = !{i64 6244}
!186 = !{i64 6245}
!187 = !{i64 6282}
!188 = !{i64 6295}
!189 = !{i64 6323}
!190 = !{i64 6472}
!191 = !{i64 6478}
!192 = !{i64 6353}
!193 = !{i64 6367}
!194 = !{i64 6370}
!195 = !{i64 6379}
!196 = !{i64 6383}
!197 = !{i64 6386}
!198 = !{i64 6394}
!199 = !{i64 6397}
!200 = !{i64 6405}
!201 = !{i64 6408}
!202 = !{i64 6411}
!203 = !{i64 6419}
!204 = !{i64 6426}
!205 = !{i64 6444}
!206 = !{i64 6449}
!207 = !{i64 6462}
!208 = !{i64 6464}
!209 = !{i64 6457}
!210 = !{i64 6363}
!211 = !{i64 6491}
!212 = !{i64 6498}
!213 = !{i64 6499}
!214 = !{i64 6516}
!215 = !{i64 6523}
!216 = !{i64 6538}
!217 = !{i64 6543}
!218 = !{i64 6559}
!219 = !{i64 6568}
!220 = !{i64 6570}
!221 = !{i64 6571}
!222 = !{i64 6576}
!223 = !{i64 6585}
!224 = !{i64 6588}
!225 = !{i64 6589}
!226 = !{i64 6594}
!227 = !{i64 6603}
!228 = !{i64 6605}
!229 = !{i64 6606}
!230 = !{i64 6611}
!231 = !{i64 6620}
!232 = !{i64 6623}
!233 = !{i64 6624}
!234 = !{i64 6629}
!235 = !{i64 6649}
!236 = !{i64 6676}
!237 = !{i64 6679}
!238 = !{i64 6685}
!239 = !{i64 6690}
!240 = !{i64 6698}
!241 = !{i64 6721}
!242 = !{i64 6733}
!243 = !{i64 6744}
!244 = !{i64 6760}
