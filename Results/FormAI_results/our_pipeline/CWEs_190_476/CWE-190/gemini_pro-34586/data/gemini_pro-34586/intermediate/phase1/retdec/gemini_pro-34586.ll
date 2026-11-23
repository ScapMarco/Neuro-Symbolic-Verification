source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [10 x i8] c"image.bmp\00"
@global_var_2015 = constant [27 x i8] c"Error: could not open file\00"
@global_var_2030 = constant [43 x i8] c"Error: could not allocate memory for image\00"
@global_var_205b = constant [3 x i8] c"wb\00"
@global_var_205e = constant [19 x i8] c"modified_image.bmp\00"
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

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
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

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5421, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @flip_horizontal(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1229:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !30
  %storemerge10.reg2mem = alloca i32, !insn.addr !30
  %storemerge89.reg2mem = alloca i32, !insn.addr !30
  %0 = trunc i64 %arg3 to i32, !insn.addr !31
  %1 = icmp sgt i32 %0, 0, !insn.addr !32
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !32
  br i1 %1, label %dec_label_pc_12d5.preheader.lr.ph, label %dec_label_pc_12fa, !insn.addr !32

dec_label_pc_12d5.preheader.lr.ph:                ; preds = %dec_label_pc_1229
  %2 = trunc i64 %arg2 to i32, !insn.addr !33
  %3 = trunc i64 %arg2 to i32
  %4 = icmp slt i32 %3, 0
  %5 = zext i1 %4 to i32
  %6 = add i32 %5, %2, !insn.addr !34
  %7 = ashr i32 %6, 1, !insn.addr !35
  %8 = zext i32 %7 to i64, !insn.addr !35
  %9 = icmp eq i32 %7, 0, !insn.addr !36
  %10 = add i64 %arg1, -1
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_12d5.preheader

dec_label_pc_1253:                                ; preds = %dec_label_pc_1253.lr.ph, %dec_label_pc_1253
  %storemerge89.reload = load i32, i32* %storemerge89.reg2mem
  %11 = add i32 %storemerge89.reload, %25, !insn.addr !37
  %12 = sext i32 %11 to i64, !insn.addr !38
  %13 = add i64 %12, %arg1, !insn.addr !39
  %14 = inttoptr i64 %13 to i8*, !insn.addr !40
  %15 = load i8, i8* %14, align 1, !insn.addr !40
  %16 = sub i32 %26, %storemerge89.reload, !insn.addr !41
  %17 = sext i32 %16 to i64, !insn.addr !42
  %18 = add i64 %10, %17, !insn.addr !43
  %19 = inttoptr i64 %18 to i8*, !insn.addr !44
  %20 = load i8, i8* %19, align 1, !insn.addr !44
  store i8 %20, i8* %14, align 1, !insn.addr !45
  store i8 %15, i8* %19, align 1, !insn.addr !46
  %21 = add i32 %storemerge89.reload, 1, !insn.addr !47
  %22 = sext i32 %21 to i64, !insn.addr !36
  %23 = icmp slt i64 %22, %8, !insn.addr !36
  store i32 %21, i32* %storemerge89.reg2mem, !insn.addr !36
  br i1 %23, label %dec_label_pc_1253, label %dec_label_pc_12ea, !insn.addr !36

dec_label_pc_12ea:                                ; preds = %dec_label_pc_1253, %dec_label_pc_12d5.preheader
  %24 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !48
  %exitcond = icmp eq i32 %24, %0
  store i32 %24, i32* %storemerge10.reg2mem, !insn.addr !32
  br i1 %exitcond, label %dec_label_pc_12ee.dec_label_pc_12fa_crit_edge, label %dec_label_pc_12d5.preheader, !insn.addr !32

dec_label_pc_12d5.preheader:                      ; preds = %dec_label_pc_12ea, %dec_label_pc_12d5.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %9, label %dec_label_pc_12ea, label %dec_label_pc_1253.lr.ph, !insn.addr !36

dec_label_pc_1253.lr.ph:                          ; preds = %dec_label_pc_12d5.preheader
  %25 = mul i32 %storemerge10.reload, %2, !insn.addr !49
  %26 = add i32 %25, %2, !insn.addr !50
  store i32 0, i32* %storemerge89.reg2mem
  br label %dec_label_pc_1253

dec_label_pc_12ee.dec_label_pc_12fa_crit_edge:    ; preds = %dec_label_pc_12ea
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_12fa

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12ee.dec_label_pc_12fa_crit_edge, %dec_label_pc_1229
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !51

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i32 %storemerge89.reload, { 0, 2, 1 }
  uselistorder i32* %storemerge89.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_12ea, { 1, 0 }
}

define i64 @flip_vertical(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12fe:
  %storemerge10.reg2mem = alloca i32, !insn.addr !52
  %indvars.iv.reg2mem = alloca i64, !insn.addr !52
  %0 = trunc i64 %arg3 to i32, !insn.addr !53
  %1 = trunc i64 %arg3 to i32
  %2 = icmp slt i32 %1, 0
  %3 = zext i1 %2 to i32
  %4 = add i32 %3, %0, !insn.addr !54
  %5 = ashr i32 %4, 1, !insn.addr !55
  %6 = zext i32 %5 to i64, !insn.addr !55
  %7 = icmp eq i32 %5, 0, !insn.addr !56
  br i1 %7, label %dec_label_pc_13cf, label %dec_label_pc_13aa.preheader.lr.ph, !insn.addr !56

dec_label_pc_13aa.preheader.lr.ph:                ; preds = %dec_label_pc_12fe
  %8 = trunc i64 %arg2 to i32, !insn.addr !57
  %9 = icmp sgt i32 %8, 0, !insn.addr !58
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_13aa.preheader

dec_label_pc_1328:                                ; preds = %dec_label_pc_1328, %dec_label_pc_1328.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %10 = trunc i64 %indvars.iv.reload to i32
  %11 = add i32 %24, %10, !insn.addr !59
  %12 = sext i32 %11 to i64, !insn.addr !60
  %13 = add i64 %12, %arg1, !insn.addr !61
  %14 = inttoptr i64 %13 to i8*, !insn.addr !62
  %15 = load i8, i8* %14, align 1, !insn.addr !62
  %16 = add i32 %28, %10, !insn.addr !63
  %17 = sext i32 %16 to i64, !insn.addr !64
  %18 = add i64 %17, %arg1, !insn.addr !65
  %19 = inttoptr i64 %18 to i8*, !insn.addr !66
  %20 = load i8, i8* %19, align 1, !insn.addr !66
  store i8 %20, i8* %14, align 1, !insn.addr !67
  store i8 %15, i8* %19, align 1, !insn.addr !68
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !58
  br i1 %exitcond, label %dec_label_pc_13b6, label %dec_label_pc_1328, !insn.addr !58

dec_label_pc_13b6:                                ; preds = %dec_label_pc_1328, %dec_label_pc_13aa.preheader
  %21 = add i32 %storemerge10.reload, 1, !insn.addr !69
  %22 = sext i32 %21 to i64, !insn.addr !56
  %23 = icmp slt i64 %22, %6, !insn.addr !56
  store i32 %21, i32* %storemerge10.reg2mem, !insn.addr !56
  br i1 %23, label %dec_label_pc_13aa.preheader, label %dec_label_pc_13cf, !insn.addr !56

dec_label_pc_13aa.preheader:                      ; preds = %dec_label_pc_13aa.preheader.lr.ph, %dec_label_pc_13b6
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %9, label %dec_label_pc_1328.lr.ph, label %dec_label_pc_13b6, !insn.addr !58

dec_label_pc_1328.lr.ph:                          ; preds = %dec_label_pc_13aa.preheader
  %24 = mul i32 %storemerge10.reload, %8, !insn.addr !70
  %25 = sub i32 0, %storemerge10.reload
  %26 = sub i32 %25, 1
  %27 = add i32 %26, %0, !insn.addr !71
  %28 = mul i32 %27, %8, !insn.addr !72
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1328

dec_label_pc_13cf:                                ; preds = %dec_label_pc_13b6, %dec_label_pc_12fe
  ret i64 %6, !insn.addr !73

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder label %dec_label_pc_13aa.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13b6, { 1, 0 }
  uselistorder label %dec_label_pc_1328, { 1, 0 }
}

define i64 @change_brightness(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_13d3:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !74
  %storemerge10.reg2mem = alloca i32, !insn.addr !74
  %stack_var_-12.0.reg2mem = alloca i32, !insn.addr !74
  %indvars.iv.reg2mem = alloca i64, !insn.addr !74
  %0 = trunc i64 %arg3 to i32, !insn.addr !75
  %1 = icmp sgt i32 %0, 0, !insn.addr !76
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !76
  br i1 %1, label %dec_label_pc_1460.preheader.lr.ph, label %dec_label_pc_1478, !insn.addr !76

dec_label_pc_1460.preheader.lr.ph:                ; preds = %dec_label_pc_13d3
  %2 = trunc i64 %arg2 to i32, !insn.addr !77
  %3 = icmp sgt i32 %2, 0, !insn.addr !78
  %4 = trunc i64 %arg4 to i32
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_1460.preheader

dec_label_pc_13fa:                                ; preds = %dec_label_pc_143f, %dec_label_pc_13fa.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = trunc i64 %indvars.iv.reload to i32
  %6 = add i32 %18, %5, !insn.addr !79
  %7 = sext i32 %6 to i64, !insn.addr !80
  %8 = add i64 %7, %arg1, !insn.addr !81
  %9 = inttoptr i64 %8 to i8*, !insn.addr !82
  %10 = load i8, i8* %9, align 1, !insn.addr !82
  %11 = zext i8 %10 to i32, !insn.addr !83
  %12 = add i32 %11, %4, !insn.addr !83
  %13 = icmp slt i32 %12, 256, !insn.addr !84
  store i32 255, i32* %stack_var_-12.0.reg2mem, !insn.addr !84
  br i1 %13, label %dec_label_pc_1432, label %dec_label_pc_143f, !insn.addr !84

dec_label_pc_1432:                                ; preds = %dec_label_pc_13fa
  %14 = icmp slt i32 %12, 0, !insn.addr !85
  %15 = icmp eq i1 %14, false, !insn.addr !86
  %spec.select = select i1 %15, i32 %12, i32 0
  store i32 %spec.select, i32* %stack_var_-12.0.reg2mem
  br label %dec_label_pc_143f

dec_label_pc_143f:                                ; preds = %dec_label_pc_1432, %dec_label_pc_13fa
  %stack_var_-12.0.reload = load i32, i32* %stack_var_-12.0.reg2mem
  %16 = trunc i32 %stack_var_-12.0.reload to i8, !insn.addr !87
  store i8 %16, i8* %9, align 1, !insn.addr !87
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !78
  br i1 %exitcond, label %dec_label_pc_1468, label %dec_label_pc_13fa, !insn.addr !78

dec_label_pc_1468:                                ; preds = %dec_label_pc_143f, %dec_label_pc_1460.preheader
  %17 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !88
  %exitcond12 = icmp eq i32 %17, %0
  store i32 %17, i32* %storemerge10.reg2mem, !insn.addr !76
  br i1 %exitcond12, label %dec_label_pc_146c.dec_label_pc_1478_crit_edge, label %dec_label_pc_1460.preheader, !insn.addr !76

dec_label_pc_1460.preheader:                      ; preds = %dec_label_pc_1468, %dec_label_pc_1460.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %3, label %dec_label_pc_13fa.lr.ph, label %dec_label_pc_1468, !insn.addr !78

dec_label_pc_13fa.lr.ph:                          ; preds = %dec_label_pc_1460.preheader
  %18 = mul i32 %storemerge10.reload, %2, !insn.addr !89
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13fa

dec_label_pc_146c.dec_label_pc_1478_crit_edge:    ; preds = %dec_label_pc_1468
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1478

dec_label_pc_1478:                                ; preds = %dec_label_pc_146c.dec_label_pc_1478_crit_edge, %dec_label_pc_13d3
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !90

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1468, { 1, 0 }
  uselistorder label %dec_label_pc_13fa, { 1, 0 }
}

define i64 @change_contrast(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_147c:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !91
  %storemerge11.reg2mem = alloca i32, !insn.addr !91
  %stack_var_-12.0.reg2mem = alloca i32, !insn.addr !91
  %indvars.iv.reg2mem = alloca i64, !insn.addr !91
  %0 = trunc i64 %arg3 to i32, !insn.addr !92
  %1 = icmp sgt i32 %0, 0, !insn.addr !93
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !93
  br i1 %1, label %dec_label_pc_1511.preheader.lr.ph, label %dec_label_pc_1529, !insn.addr !93

dec_label_pc_1511.preheader.lr.ph:                ; preds = %dec_label_pc_147c
  %sext5 = mul i64 %arg4, 4294967296
  %2 = trunc i64 %arg2 to i32, !insn.addr !94
  %3 = icmp sgt i32 %2, 0, !insn.addr !95
  %4 = ashr exact i64 %sext5, 32
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge11.reg2mem
  br label %dec_label_pc_1511.preheader

dec_label_pc_14a6:                                ; preds = %dec_label_pc_14f0, %dec_label_pc_14a6.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = trunc i64 %indvars.iv.reload to i32
  %6 = add i32 %21, %5, !insn.addr !96
  %7 = sext i32 %6 to i64, !insn.addr !97
  %8 = add i64 %7, %arg1, !insn.addr !98
  %9 = inttoptr i64 %8 to i8*, !insn.addr !99
  %10 = load i8, i8* %9, align 1, !insn.addr !99
  %11 = zext i8 %10 to i64, !insn.addr !100
  %12 = add nsw i64 %11, -128, !insn.addr !100
  %13 = mul nsw i64 %12, %4, !insn.addr !101
  %14 = trunc i64 %13 to i32, !insn.addr !101
  %15 = add i32 %14, 128, !insn.addr !102
  %16 = icmp slt i32 %15, 256, !insn.addr !103
  store i32 255, i32* %stack_var_-12.0.reg2mem, !insn.addr !103
  br i1 %16, label %dec_label_pc_14e3, label %dec_label_pc_14f0, !insn.addr !103

dec_label_pc_14e3:                                ; preds = %dec_label_pc_14a6
  %17 = icmp slt i32 %15, 0, !insn.addr !104
  %18 = icmp eq i1 %17, false, !insn.addr !105
  %spec.select = select i1 %18, i32 %15, i32 0
  store i32 %spec.select, i32* %stack_var_-12.0.reg2mem
  br label %dec_label_pc_14f0

dec_label_pc_14f0:                                ; preds = %dec_label_pc_14e3, %dec_label_pc_14a6
  %stack_var_-12.0.reload = load i32, i32* %stack_var_-12.0.reg2mem
  %19 = trunc i32 %stack_var_-12.0.reload to i8, !insn.addr !106
  store i8 %19, i8* %9, align 1, !insn.addr !106
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !95
  br i1 %exitcond, label %dec_label_pc_1519, label %dec_label_pc_14a6, !insn.addr !95

dec_label_pc_1519:                                ; preds = %dec_label_pc_14f0, %dec_label_pc_1511.preheader
  %20 = add nuw nsw i32 %storemerge11.reload, 1, !insn.addr !107
  %exitcond13 = icmp eq i32 %20, %0
  store i32 %20, i32* %storemerge11.reg2mem, !insn.addr !93
  br i1 %exitcond13, label %dec_label_pc_151d.dec_label_pc_1529_crit_edge, label %dec_label_pc_1511.preheader, !insn.addr !93

dec_label_pc_1511.preheader:                      ; preds = %dec_label_pc_1519, %dec_label_pc_1511.preheader.lr.ph
  %storemerge11.reload = load i32, i32* %storemerge11.reg2mem
  br i1 %3, label %dec_label_pc_14a6.lr.ph, label %dec_label_pc_1519, !insn.addr !95

dec_label_pc_14a6.lr.ph:                          ; preds = %dec_label_pc_1511.preheader
  %21 = mul i32 %storemerge11.reload, %2, !insn.addr !108
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14a6

dec_label_pc_151d.dec_label_pc_1529_crit_edge:    ; preds = %dec_label_pc_1519
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1529

dec_label_pc_1529:                                ; preds = %dec_label_pc_151d.dec_label_pc_1529_crit_edge, %dec_label_pc_147c
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !109

; uselistorder directives
  uselistorder i32 %storemerge11.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 0, { 16, 18, 0, 8, 9, 17, 19, 1, 10, 11, 5, 2, 12, 13, 6, 4, 3, 14, 7, 15 }
  uselistorder label %dec_label_pc_1519, { 1, 0 }
  uselistorder label %dec_label_pc_14a6, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_152d:
  %rax.1.reg2mem = alloca i64, !insn.addr !110
  %rax.0.reg2mem = alloca i64, !insn.addr !110
  %stack_var_-36 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !111
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_200b, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !112
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !113
  %3 = icmp eq i1 %2, false, !insn.addr !114
  br i1 %3, label %dec_label_pc_1585, label %dec_label_pc_156c, !insn.addr !114

dec_label_pc_156c:                                ; preds = %dec_label_pc_152d
  %4 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2015, i64 0, i64 0)), !insn.addr !115
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !116
  br label %dec_label_pc_172b, !insn.addr !116

dec_label_pc_1585:                                ; preds = %dec_label_pc_152d
  %5 = call i32 @fread(i64* nonnull %stack_var_-40, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !117
  %6 = call i32 @fread(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !118
  %7 = load i64, i64* %stack_var_-40, align 8, !insn.addr !119
  %8 = load i64, i64* %stack_var_-36, align 8, !insn.addr !120
  %sext = mul i64 %8, 4294967296
  %9 = ashr exact i64 %sext, 32, !insn.addr !121
  %sext2 = mul i64 %7, 4294967296
  %10 = ashr exact i64 %sext2, 32, !insn.addr !121
  %11 = mul nsw i64 %9, %10, !insn.addr !121
  %12 = trunc i64 %11 to i32, !insn.addr !121
  %13 = call i64* @malloc(i32 %12), !insn.addr !122
  %14 = icmp eq i64* %13, null, !insn.addr !123
  %15 = icmp eq i1 %14, false, !insn.addr !124
  br i1 %15, label %dec_label_pc_15f6, label %dec_label_pc_15dd, !insn.addr !124

dec_label_pc_15dd:                                ; preds = %dec_label_pc_1585
  %16 = call i32 @puts(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !125
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !126
  br label %dec_label_pc_172b, !insn.addr !126

dec_label_pc_15f6:                                ; preds = %dec_label_pc_1585
  %17 = ptrtoint i64* %13 to i64, !insn.addr !122
  %18 = load i64, i64* %stack_var_-40, align 8, !insn.addr !127
  %19 = load i64, i64* %stack_var_-36, align 8, !insn.addr !128
  %sext3 = mul i64 %19, 4294967296
  %20 = ashr exact i64 %sext3, 32, !insn.addr !129
  %sext4 = mul i64 %18, 4294967296
  %21 = ashr exact i64 %sext4, 32, !insn.addr !129
  %22 = mul nsw i64 %20, %21, !insn.addr !129
  %23 = trunc i64 %22 to i32, !insn.addr !129
  %24 = call i32 @fread(i64* %13, i32 1, i32 %23, %_IO_FILE* %1), !insn.addr !130
  %25 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !131
  %26 = load i64, i64* %stack_var_-36, align 8, !insn.addr !132
  %27 = and i64 %26, 4294967295, !insn.addr !132
  %28 = load i64, i64* %stack_var_-40, align 8, !insn.addr !133
  %29 = and i64 %28, 4294967295, !insn.addr !134
  %30 = call i64 @flip_horizontal(i64 %17, i64 %29, i64 %27), !insn.addr !135
  %31 = load i64, i64* %stack_var_-36, align 8, !insn.addr !136
  %32 = and i64 %31, 4294967295, !insn.addr !136
  %33 = load i64, i64* %stack_var_-40, align 8, !insn.addr !137
  %34 = and i64 %33, 4294967295, !insn.addr !138
  %35 = call i64 @flip_vertical(i64 %17, i64 %34, i64 %32), !insn.addr !139
  %36 = load i64, i64* %stack_var_-36, align 8, !insn.addr !140
  %37 = and i64 %36, 4294967295, !insn.addr !140
  %38 = load i64, i64* %stack_var_-40, align 8, !insn.addr !141
  %39 = and i64 %38, 4294967295, !insn.addr !141
  %40 = call i64 @change_brightness(i64 %17, i64 %39, i64 %37, i64 50), !insn.addr !142
  %41 = load i64, i64* %stack_var_-36, align 8, !insn.addr !143
  %42 = and i64 %41, 4294967295, !insn.addr !143
  %43 = load i64, i64* %stack_var_-40, align 8, !insn.addr !144
  %44 = and i64 %43, 4294967295, !insn.addr !144
  %45 = call i64 @change_contrast(i64 %17, i64 %44, i64 %42, i64 1), !insn.addr !145
  %46 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_205e, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_205b, i64 0, i64 0)), !insn.addr !146
  %47 = icmp eq %_IO_FILE* %46, null, !insn.addr !147
  %48 = icmp eq i1 %47, false, !insn.addr !148
  br i1 %48, label %dec_label_pc_16b3, label %dec_label_pc_169d, !insn.addr !148

dec_label_pc_169d:                                ; preds = %dec_label_pc_15f6
  %49 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2015, i64 0, i64 0)), !insn.addr !149
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !150
  br label %dec_label_pc_172b, !insn.addr !150

dec_label_pc_16b3:                                ; preds = %dec_label_pc_15f6
  %50 = call i32 @fwrite(i64* nonnull %stack_var_-40, i32 4, i32 1, %_IO_FILE* %46), !insn.addr !151
  %51 = call i32 @fwrite(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* %46), !insn.addr !152
  %52 = load i64, i64* %stack_var_-40, align 8, !insn.addr !153
  %53 = load i64, i64* %stack_var_-36, align 8, !insn.addr !154
  %sext5 = mul i64 %53, 4294967296
  %54 = ashr exact i64 %sext5, 32, !insn.addr !155
  %sext6 = mul i64 %52, 4294967296
  %55 = ashr exact i64 %sext6, 32, !insn.addr !155
  %56 = mul nsw i64 %54, %55, !insn.addr !155
  %57 = trunc i64 %56 to i32, !insn.addr !155
  %58 = call i32 @fwrite(i64* %13, i32 1, i32 %57, %_IO_FILE* %46), !insn.addr !156
  %59 = call i32 @fclose(%_IO_FILE* %46), !insn.addr !157
  call void @free(i64* %13), !insn.addr !158
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !159
  br label %dec_label_pc_172b, !insn.addr !159

dec_label_pc_172b:                                ; preds = %dec_label_pc_16b3, %dec_label_pc_169d, %dec_label_pc_15dd, %dec_label_pc_156c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %60 = call i64 @__readfsqword(i64 40), !insn.addr !160
  %61 = icmp eq i64 %0, %60, !insn.addr !160
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !161
  br i1 %61, label %dec_label_pc_173f, label %dec_label_pc_173a, !insn.addr !161

dec_label_pc_173a:                                ; preds = %dec_label_pc_172b
  call void @__stack_chk_fail(), !insn.addr !162
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !162
  br label %dec_label_pc_173f, !insn.addr !162

dec_label_pc_173f:                                ; preds = %dec_label_pc_173a, %dec_label_pc_172b
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !163

; uselistorder directives
  uselistorder %_IO_FILE* %46, { 1, 0, 3, 2, 4 }
  uselistorder i64 %17, { 1, 0, 3, 2 }
  uselistorder i64* %13, { 0, 1, 2, 4, 3 }
  uselistorder %_IO_FILE* %1, { 1, 0, 3, 2, 4 }
  uselistorder i64* %stack_var_-40, { 2, 0, 3, 4, 5, 6, 7, 8, 1 }
  uselistorder i64* %stack_var_-36, { 2, 0, 3, 4, 5, 6, 7, 8, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 2, 1, 0, 3 }
  uselistorder i64 4294967295, { 6, 7, 8, 9, 10, 11, 12, 13, 1, 0, 3, 2, 4, 5 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 2, 0, 3 }
  uselistorder i64 1, { 2, 6, 1, 0, 3, 4, 5 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 0, { 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 2, 1, 4, 3, 5, 6, 22, 8, 7, 23, 21 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1744:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !164

; uselistorder directives
  uselistorder i32 1, { 1, 19, 20, 21, 22, 23, 24, 26, 25, 3, 2, 28, 7, 6, 5, 4, 29, 11, 10, 9, 8, 18, 30, 31, 13, 12, 33, 32, 34, 16, 15, 14, 0, 27, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!31 = !{i64 4849}
!32 = !{i64 4852}
!33 = !{i64 4824}
!34 = !{i64 4829}
!35 = !{i64 4831}
!36 = !{i64 4836}
!37 = !{i64 4703}
!38 = !{i64 4705}
!39 = !{i64 4712}
!40 = !{i64 4715}
!41 = !{i64 4735}
!42 = !{i64 4738}
!43 = !{i64 4748}
!44 = !{i64 4776}
!45 = !{i64 4779}
!46 = !{i64 4815}
!47 = !{i64 4817}
!48 = !{i64 4842}
!49 = !{i64 4694}
!50 = !{i64 4733}
!51 = !{i64 4861}
!52 = !{i64 4862}
!53 = !{i64 5053}
!54 = !{i64 5058}
!55 = !{i64 5060}
!56 = !{i64 5065}
!57 = !{i64 5037}
!58 = !{i64 5040}
!59 = !{i64 4916}
!60 = !{i64 4918}
!61 = !{i64 4925}
!62 = !{i64 4928}
!63 = !{i64 4952}
!64 = !{i64 4954}
!65 = !{i64 4961}
!66 = !{i64 4989}
!67 = !{i64 4992}
!68 = !{i64 5028}
!69 = !{i64 5046}
!70 = !{i64 4907}
!71 = !{i64 4940}
!72 = !{i64 4943}
!73 = !{i64 5074}
!74 = !{i64 5075}
!75 = !{i64 5231}
!76 = !{i64 5234}
!77 = !{i64 5219}
!78 = !{i64 5222}
!79 = !{i64 5126}
!80 = !{i64 5128}
!81 = !{i64 5135}
!82 = !{i64 5138}
!83 = !{i64 5147}
!84 = !{i64 5159}
!85 = !{i64 5170}
!86 = !{i64 5174}
!87 = !{i64 5210}
!88 = !{i64 5224}
!89 = !{i64 5117}
!90 = !{i64 5243}
!91 = !{i64 5244}
!92 = !{i64 5408}
!93 = !{i64 5411}
!94 = !{i64 5396}
!95 = !{i64 5399}
!96 = !{i64 5298}
!97 = !{i64 5300}
!98 = !{i64 5307}
!99 = !{i64 5310}
!100 = !{i64 5316}
!101 = !{i64 5319}
!102 = !{i64 5323}
!103 = !{i64 5336}
!104 = !{i64 5347}
!105 = !{i64 5351}
!106 = !{i64 5387}
!107 = !{i64 5401}
!108 = !{i64 5289}
!109 = !{i64 5420}
!110 = !{i64 5421}
!111 = !{i64 5433}
!112 = !{i64 5468}
!113 = !{i64 5477}
!114 = !{i64 5482}
!115 = !{i64 5494}
!116 = !{i64 5504}
!117 = !{i64 5533}
!118 = !{i64 5562}
!119 = !{i64 5567}
!120 = !{i64 5570}
!121 = !{i64 5573}
!122 = !{i64 5581}
!123 = !{i64 5590}
!124 = !{i64 5595}
!125 = !{i64 5607}
!126 = !{i64 5617}
!127 = !{i64 5622}
!128 = !{i64 5625}
!129 = !{i64 5628}
!130 = !{i64 5650}
!131 = !{i64 5662}
!132 = !{i64 5667}
!133 = !{i64 5670}
!134 = !{i64 5677}
!135 = !{i64 5682}
!136 = !{i64 5687}
!137 = !{i64 5690}
!138 = !{i64 5697}
!139 = !{i64 5702}
!140 = !{i64 5707}
!141 = !{i64 5710}
!142 = !{i64 5725}
!143 = !{i64 5730}
!144 = !{i64 5733}
!145 = !{i64 5748}
!146 = !{i64 5773}
!147 = !{i64 5782}
!148 = !{i64 5787}
!149 = !{i64 5799}
!150 = !{i64 5809}
!151 = !{i64 5835}
!152 = !{i64 5864}
!153 = !{i64 5869}
!154 = !{i64 5872}
!155 = !{i64 5875}
!156 = !{i64 5897}
!157 = !{i64 5909}
!158 = !{i64 5921}
!159 = !{i64 5926}
!160 = !{i64 5935}
!161 = !{i64 5944}
!162 = !{i64 5946}
!163 = !{i64 5952}
!164 = !{i64 5968}
