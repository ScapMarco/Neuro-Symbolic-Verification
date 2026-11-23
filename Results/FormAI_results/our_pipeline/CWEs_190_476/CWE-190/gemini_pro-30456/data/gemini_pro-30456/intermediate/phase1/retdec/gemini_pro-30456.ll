source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [10 x i8] c"image.bmp\00"
@global_var_2011 = constant [19 x i8] c"Error opening file\00"
@global_var_2024 = constant [3 x i8] c"wb\00"
@global_var_2027 = constant [14 x i8] c"new_image.bmp\00"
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

define i32 @function_10d0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define void @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  call void @perror(i8* %s), !insn.addr !13
  ret void, !insn.addr !13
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
  %3 = call i32 @__libc_start_main(i64 5345, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @flip_vertical(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1229:
  %storemerge10.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %0 = trunc i64 %arg3 to i32, !insn.addr !31
  %1 = trunc i64 %arg3 to i32
  %2 = icmp slt i32 %1, 0
  %3 = zext i1 %2 to i32
  %4 = add i32 %3, %0, !insn.addr !32
  %5 = ashr i32 %4, 1, !insn.addr !33
  %6 = zext i32 %5 to i64, !insn.addr !33
  %7 = icmp eq i32 %5, 0, !insn.addr !34
  br i1 %7, label %dec_label_pc_12fa, label %dec_label_pc_12d5.preheader.lr.ph, !insn.addr !34

dec_label_pc_12d5.preheader.lr.ph:                ; preds = %dec_label_pc_1229
  %8 = trunc i64 %arg2 to i32, !insn.addr !35
  %9 = icmp sgt i32 %8, 0, !insn.addr !36
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_12d5.preheader

dec_label_pc_1253:                                ; preds = %dec_label_pc_1253, %dec_label_pc_1253.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %10 = trunc i64 %indvars.iv.reload to i32
  %11 = add i32 %24, %10, !insn.addr !37
  %12 = sext i32 %11 to i64, !insn.addr !38
  %13 = add i64 %12, %arg1, !insn.addr !39
  %14 = inttoptr i64 %13 to i8*, !insn.addr !40
  %15 = load i8, i8* %14, align 1, !insn.addr !40
  %16 = add i32 %28, %10, !insn.addr !41
  %17 = sext i32 %16 to i64, !insn.addr !42
  %18 = add i64 %17, %arg1, !insn.addr !43
  %19 = inttoptr i64 %18 to i8*, !insn.addr !44
  %20 = load i8, i8* %19, align 1, !insn.addr !44
  store i8 %20, i8* %14, align 1, !insn.addr !45
  store i8 %15, i8* %19, align 1, !insn.addr !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_12e1, label %dec_label_pc_1253, !insn.addr !36

dec_label_pc_12e1:                                ; preds = %dec_label_pc_1253, %dec_label_pc_12d5.preheader
  %21 = add i32 %storemerge10.reload, 1, !insn.addr !47
  %22 = sext i32 %21 to i64, !insn.addr !34
  %23 = icmp slt i64 %22, %6, !insn.addr !34
  store i32 %21, i32* %storemerge10.reg2mem, !insn.addr !34
  br i1 %23, label %dec_label_pc_12d5.preheader, label %dec_label_pc_12fa, !insn.addr !34

dec_label_pc_12d5.preheader:                      ; preds = %dec_label_pc_12d5.preheader.lr.ph, %dec_label_pc_12e1
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %9, label %dec_label_pc_1253.lr.ph, label %dec_label_pc_12e1, !insn.addr !36

dec_label_pc_1253.lr.ph:                          ; preds = %dec_label_pc_12d5.preheader
  %24 = mul i32 %storemerge10.reload, %8, !insn.addr !48
  %25 = sub i32 0, %storemerge10.reload
  %26 = sub i32 %25, 1
  %27 = add i32 %26, %0, !insn.addr !49
  %28 = mul i32 %27, %8, !insn.addr !50
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1253

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_1229
  ret i64 %6, !insn.addr !51

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder label %dec_label_pc_12d5.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12e1, { 1, 0 }
  uselistorder label %dec_label_pc_1253, { 1, 0 }
}

define i64 @flip_horizontal(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12fe:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !52
  %storemerge10.reg2mem = alloca i32, !insn.addr !52
  %storemerge89.reg2mem = alloca i32, !insn.addr !52
  %0 = trunc i64 %arg3 to i32, !insn.addr !53
  %1 = icmp sgt i32 %0, 0, !insn.addr !54
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !54
  br i1 %1, label %dec_label_pc_13aa.preheader.lr.ph, label %dec_label_pc_13cf, !insn.addr !54

dec_label_pc_13aa.preheader.lr.ph:                ; preds = %dec_label_pc_12fe
  %2 = trunc i64 %arg2 to i32, !insn.addr !55
  %3 = trunc i64 %arg2 to i32
  %4 = icmp slt i32 %3, 0
  %5 = zext i1 %4 to i32
  %6 = add i32 %5, %2, !insn.addr !56
  %7 = ashr i32 %6, 1, !insn.addr !57
  %8 = zext i32 %7 to i64, !insn.addr !57
  %9 = icmp eq i32 %7, 0, !insn.addr !58
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_13aa.preheader

dec_label_pc_1328:                                ; preds = %dec_label_pc_1328.lr.ph, %dec_label_pc_1328
  %storemerge89.reload = load i32, i32* %storemerge89.reg2mem
  %10 = add i32 %storemerge89.reload, %26, !insn.addr !59
  %11 = sext i32 %10 to i64, !insn.addr !60
  %12 = add i64 %11, %arg1, !insn.addr !61
  %13 = inttoptr i64 %12 to i8*, !insn.addr !62
  %14 = load i8, i8* %13, align 1, !insn.addr !62
  %15 = sub i32 0, %storemerge89.reload
  %16 = sub i32 %15, 1
  %17 = add i32 %27, %16, !insn.addr !63
  %18 = sext i32 %17 to i64, !insn.addr !64
  %19 = add i64 %18, %arg1, !insn.addr !65
  %20 = inttoptr i64 %19 to i8*, !insn.addr !66
  %21 = load i8, i8* %20, align 1, !insn.addr !66
  store i8 %21, i8* %13, align 1, !insn.addr !67
  store i8 %14, i8* %20, align 1, !insn.addr !68
  %22 = add i32 %storemerge89.reload, 1, !insn.addr !69
  %23 = sext i32 %22 to i64, !insn.addr !58
  %24 = icmp slt i64 %23, %8, !insn.addr !58
  store i32 %22, i32* %storemerge89.reg2mem, !insn.addr !58
  br i1 %24, label %dec_label_pc_1328, label %dec_label_pc_13bf, !insn.addr !58

dec_label_pc_13bf:                                ; preds = %dec_label_pc_1328, %dec_label_pc_13aa.preheader
  %25 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !70
  %exitcond = icmp eq i32 %25, %0
  store i32 %25, i32* %storemerge10.reg2mem, !insn.addr !54
  br i1 %exitcond, label %dec_label_pc_13c3.dec_label_pc_13cf_crit_edge, label %dec_label_pc_13aa.preheader, !insn.addr !54

dec_label_pc_13aa.preheader:                      ; preds = %dec_label_pc_13bf, %dec_label_pc_13aa.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %9, label %dec_label_pc_13bf, label %dec_label_pc_1328.lr.ph, !insn.addr !58

dec_label_pc_1328.lr.ph:                          ; preds = %dec_label_pc_13aa.preheader
  %26 = mul i32 %storemerge10.reload, %2, !insn.addr !71
  %27 = add i32 %26, %2, !insn.addr !72
  store i32 0, i32* %storemerge89.reg2mem
  br label %dec_label_pc_1328

dec_label_pc_13c3.dec_label_pc_13cf_crit_edge:    ; preds = %dec_label_pc_13bf
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_13cf

dec_label_pc_13cf:                                ; preds = %dec_label_pc_13c3.dec_label_pc_13cf_crit_edge, %dec_label_pc_12fe
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !73

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i32 %storemerge89.reload, { 0, 2, 1 }
  uselistorder i32* %storemerge89.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_13bf, { 1, 0 }
}

define i64 @change_brightness(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_13d3:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !74
  %storemerge10.reg2mem = alloca i32, !insn.addr !74
  %indvars.iv.reg2mem = alloca i64, !insn.addr !74
  %0 = trunc i64 %arg3 to i32, !insn.addr !75
  %1 = icmp sgt i32 %0, 0, !insn.addr !76
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !76
  br i1 %1, label %dec_label_pc_143b.preheader.lr.ph, label %dec_label_pc_144f, !insn.addr !76

dec_label_pc_143b.preheader.lr.ph:                ; preds = %dec_label_pc_13d3
  %2 = trunc i64 %arg2 to i32, !insn.addr !77
  %3 = icmp sgt i32 %2, 0, !insn.addr !78
  %4 = trunc i64 %arg4 to i8
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_143b.preheader

dec_label_pc_13fa:                                ; preds = %dec_label_pc_13fa, %dec_label_pc_13fa.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = trunc i64 %indvars.iv.reload to i32
  %6 = add i32 %13, %5, !insn.addr !79
  %7 = sext i32 %6 to i64, !insn.addr !80
  %8 = add i64 %7, %arg1, !insn.addr !81
  %9 = inttoptr i64 %8 to i8*, !insn.addr !82
  %10 = load i8, i8* %9, align 1, !insn.addr !82
  %11 = add i8 %10, %4, !insn.addr !83
  store i8 %11, i8* %9, align 1, !insn.addr !83
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !78
  br i1 %exitcond, label %dec_label_pc_1443, label %dec_label_pc_13fa, !insn.addr !78

dec_label_pc_1443:                                ; preds = %dec_label_pc_13fa, %dec_label_pc_143b.preheader
  %12 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !84
  %exitcond12 = icmp eq i32 %12, %0
  store i32 %12, i32* %storemerge10.reg2mem, !insn.addr !76
  br i1 %exitcond12, label %dec_label_pc_1447.dec_label_pc_144f_crit_edge, label %dec_label_pc_143b.preheader, !insn.addr !76

dec_label_pc_143b.preheader:                      ; preds = %dec_label_pc_1443, %dec_label_pc_143b.preheader.lr.ph
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  br i1 %3, label %dec_label_pc_13fa.lr.ph, label %dec_label_pc_1443, !insn.addr !78

dec_label_pc_13fa.lr.ph:                          ; preds = %dec_label_pc_143b.preheader
  %13 = mul i32 %storemerge10.reload, %2, !insn.addr !85
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13fa

dec_label_pc_1447.dec_label_pc_144f_crit_edge:    ; preds = %dec_label_pc_1443
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_144f

dec_label_pc_144f:                                ; preds = %dec_label_pc_1447.dec_label_pc_144f_crit_edge, %dec_label_pc_13d3
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !86

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1443, { 1, 0 }
  uselistorder label %dec_label_pc_13fa, { 1, 0 }
}

define i64 @change_contrast(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1453:
  %0 = alloca i128
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !87
  %xmm0.19.reg2mem = alloca i128, !insn.addr !87
  %storemerge10.reg2mem = alloca i32, !insn.addr !87
  %xmm0.0.lcssa.reg2mem = alloca i128, !insn.addr !87
  %xmm0.07.reg2mem = alloca i128, !insn.addr !87
  %indvars.iv.reg2mem = alloca i64, !insn.addr !87
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movss(i128 %1), !insn.addr !88
  %3 = trunc i64 %arg3 to i32, !insn.addr !89
  %4 = icmp sgt i32 %3, 0, !insn.addr !90
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !90
  br i1 %4, label %dec_label_pc_14c9.preheader.lr.ph, label %dec_label_pc_14dd, !insn.addr !90

dec_label_pc_14c9.preheader.lr.ph:                ; preds = %dec_label_pc_1453
  %5 = trunc i64 %2 to i32, !insn.addr !88
  %6 = trunc i64 %arg2 to i32, !insn.addr !91
  %7 = icmp sgt i32 %6, 0, !insn.addr !92
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge10.reg2mem
  br label %dec_label_pc_14c9.preheader

dec_label_pc_147c:                                ; preds = %dec_label_pc_147c, %dec_label_pc_147c.lr.ph
  %xmm0.07.reload = load i128, i128* %xmm0.07.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = trunc i64 %indvars.iv.reload to i32
  %9 = add i32 %21, %8, !insn.addr !93
  %10 = sext i32 %9 to i64, !insn.addr !94
  %11 = add i64 %10, %arg1, !insn.addr !95
  %12 = inttoptr i64 %11 to i8*, !insn.addr !96
  %13 = load i8, i8* %12, align 1, !insn.addr !96
  %14 = call i128 @__asm_pxor(i128 %xmm0.07.reload, i128 %xmm0.07.reload), !insn.addr !97
  %15 = zext i8 %13 to i32, !insn.addr !98
  %16 = call i128 @__asm_cvtsi2ss(i32 %15), !insn.addr !98
  %17 = call i128 @__asm_mulss(i128 %16, i32 %5), !insn.addr !99
  %18 = call i32 @__asm_cvttss2si(i128 %17), !insn.addr !100
  %19 = trunc i32 %18 to i8, !insn.addr !101
  store i8 %19, i8* %12, align 1, !insn.addr !101
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !92
  store i128 %17, i128* %xmm0.07.reg2mem, !insn.addr !92
  store i128 %17, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !92
  br i1 %exitcond, label %dec_label_pc_14d1, label %dec_label_pc_147c, !insn.addr !92

dec_label_pc_14d1:                                ; preds = %dec_label_pc_147c, %dec_label_pc_14c9.preheader
  %xmm0.0.lcssa.reload = load i128, i128* %xmm0.0.lcssa.reg2mem
  %20 = add nuw nsw i32 %storemerge10.reload, 1, !insn.addr !102
  %exitcond14 = icmp eq i32 %20, %3
  store i32 %20, i32* %storemerge10.reg2mem, !insn.addr !90
  store i128 %xmm0.0.lcssa.reload, i128* %xmm0.19.reg2mem, !insn.addr !90
  br i1 %exitcond14, label %dec_label_pc_14d5.dec_label_pc_14dd_crit_edge, label %dec_label_pc_14c9.preheader, !insn.addr !90

dec_label_pc_14c9.preheader:                      ; preds = %dec_label_pc_14d1, %dec_label_pc_14c9.preheader.lr.ph
  %xmm0.19.reload = load i128, i128* %xmm0.19.reg2mem
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  store i128 %xmm0.19.reload, i128* %xmm0.0.lcssa.reg2mem, !insn.addr !92
  br i1 %7, label %dec_label_pc_147c.lr.ph, label %dec_label_pc_14d1, !insn.addr !92

dec_label_pc_147c.lr.ph:                          ; preds = %dec_label_pc_14c9.preheader
  %21 = mul i32 %storemerge10.reload, %6, !insn.addr !103
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %xmm0.19.reload, i128* %xmm0.07.reg2mem
  br label %dec_label_pc_147c

dec_label_pc_14d5.dec_label_pc_14dd_crit_edge:    ; preds = %dec_label_pc_14d1
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_14dd

dec_label_pc_14dd:                                ; preds = %dec_label_pc_14d5.dec_label_pc_14dd_crit_edge, %dec_label_pc_1453
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !104

; uselistorder directives
  uselistorder i32 %storemerge10.reload, { 1, 0 }
  uselistorder i128 %xmm0.07.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.07.reg2mem, { 2, 1, 0 }
  uselistorder i128* %xmm0.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 0, { 0, 9, 10, 1, 11, 12, 3, 5, 2, 13, 7, 14, 6, 4, 15, 16, 8 }
  uselistorder label %dec_label_pc_14d1, { 1, 0 }
  uselistorder label %dec_label_pc_147c, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14e1:
  %rax.1.reg2mem = alloca i64, !insn.addr !105
  %rax.0.reg2mem = alloca i64, !insn.addr !105
  %stack_var_-36 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !106
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2007, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !107
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !108
  %3 = icmp eq i1 %2, false, !insn.addr !109
  br i1 %3, label %dec_label_pc_1539, label %dec_label_pc_1520, !insn.addr !109

dec_label_pc_1520:                                ; preds = %dec_label_pc_14e1
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !110
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !111
  br label %dec_label_pc_16c6, !insn.addr !111

dec_label_pc_1539:                                ; preds = %dec_label_pc_14e1
  %4 = call i32 @fread(i64* nonnull %stack_var_-40, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !112
  %5 = call i32 @fread(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !113
  %6 = load i64, i64* %stack_var_-40, align 8, !insn.addr !114
  %7 = load i64, i64* %stack_var_-36, align 8, !insn.addr !115
  %sext = mul i64 %7, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !116
  %sext2 = mul i64 %6, 4294967296
  %9 = ashr exact i64 %sext2, 32, !insn.addr !116
  %10 = mul nsw i64 %8, %9, !insn.addr !116
  %11 = trunc i64 %10 to i32, !insn.addr !116
  %12 = call i64* @malloc(i32 %11), !insn.addr !117
  %13 = ptrtoint i64* %12 to i64, !insn.addr !117
  %14 = load i64, i64* %stack_var_-40, align 8, !insn.addr !118
  %15 = load i64, i64* %stack_var_-36, align 8, !insn.addr !119
  %sext3 = mul i64 %15, 4294967296
  %16 = ashr exact i64 %sext3, 32, !insn.addr !120
  %sext4 = mul i64 %14, 4294967296
  %17 = ashr exact i64 %sext4, 32, !insn.addr !120
  %18 = mul nsw i64 %16, %17, !insn.addr !120
  %19 = trunc i64 %18 to i32, !insn.addr !120
  %20 = call i32 @fread(i64* %12, i32 1, i32 %19, %_IO_FILE* %1), !insn.addr !121
  %21 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !122
  %22 = load i64, i64* %stack_var_-36, align 8, !insn.addr !123
  %23 = and i64 %22, 4294967295, !insn.addr !123
  %24 = load i64, i64* %stack_var_-40, align 8, !insn.addr !124
  %25 = and i64 %24, 4294967295, !insn.addr !125
  %26 = call i64 @flip_vertical(i64 %13, i64 %25, i64 %23), !insn.addr !126
  %27 = load i64, i64* %stack_var_-36, align 8, !insn.addr !127
  %28 = and i64 %27, 4294967295, !insn.addr !127
  %29 = load i64, i64* %stack_var_-40, align 8, !insn.addr !128
  %30 = and i64 %29, 4294967295, !insn.addr !129
  %31 = call i64 @flip_horizontal(i64 %13, i64 %30, i64 %28), !insn.addr !130
  %32 = load i64, i64* %stack_var_-36, align 8, !insn.addr !131
  %33 = and i64 %32, 4294967295, !insn.addr !131
  %34 = load i64, i64* %stack_var_-40, align 8, !insn.addr !132
  %35 = and i64 %34, 4294967295, !insn.addr !132
  %36 = call i64 @change_brightness(i64 %13, i64 %35, i64 %33, i64 50), !insn.addr !133
  %37 = load i64, i64* %stack_var_-36, align 8, !insn.addr !134
  %38 = and i64 %37, 4294967295, !insn.addr !134
  %39 = load i64, i64* %stack_var_-40, align 8, !insn.addr !135
  %40 = load i32, i32* inttoptr (i64 8248 to i32*), align 8, !insn.addr !136
  %41 = call i128 @__asm_movd(i32 %40), !insn.addr !137
  %42 = and i64 %39, 4294967295, !insn.addr !138
  %43 = call i64 @change_contrast(i64 %13, i64 %42, i64 %38), !insn.addr !139
  %44 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2027, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0)), !insn.addr !140
  %45 = icmp eq %_IO_FILE* %44, null, !insn.addr !141
  %46 = icmp eq i1 %45, false, !insn.addr !142
  br i1 %46, label %dec_label_pc_164e, label %dec_label_pc_1638, !insn.addr !142

dec_label_pc_1638:                                ; preds = %dec_label_pc_1539
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !143
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !144
  br label %dec_label_pc_16c6, !insn.addr !144

dec_label_pc_164e:                                ; preds = %dec_label_pc_1539
  %47 = call i32 @fwrite(i64* nonnull %stack_var_-40, i32 4, i32 1, %_IO_FILE* %44), !insn.addr !145
  %48 = call i32 @fwrite(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* %44), !insn.addr !146
  %49 = load i64, i64* %stack_var_-40, align 8, !insn.addr !147
  %50 = load i64, i64* %stack_var_-36, align 8, !insn.addr !148
  %sext5 = mul i64 %50, 4294967296
  %51 = ashr exact i64 %sext5, 32, !insn.addr !149
  %sext6 = mul i64 %49, 4294967296
  %52 = ashr exact i64 %sext6, 32, !insn.addr !149
  %53 = mul nsw i64 %51, %52, !insn.addr !149
  %54 = trunc i64 %53 to i32, !insn.addr !149
  %55 = call i32 @fwrite(i64* %12, i32 1, i32 %54, %_IO_FILE* %44), !insn.addr !150
  %56 = call i32 @fclose(%_IO_FILE* %44), !insn.addr !151
  call void @free(i64* %12), !insn.addr !152
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !153
  br label %dec_label_pc_16c6, !insn.addr !153

dec_label_pc_16c6:                                ; preds = %dec_label_pc_164e, %dec_label_pc_1638, %dec_label_pc_1520
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %57 = call i64 @__readfsqword(i64 40), !insn.addr !154
  %58 = icmp eq i64 %0, %57, !insn.addr !154
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !155
  br i1 %58, label %dec_label_pc_16da, label %dec_label_pc_16d5, !insn.addr !155

dec_label_pc_16d5:                                ; preds = %dec_label_pc_16c6
  call void @__stack_chk_fail(), !insn.addr !156
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !156
  br label %dec_label_pc_16da, !insn.addr !156

dec_label_pc_16da:                                ; preds = %dec_label_pc_16d5, %dec_label_pc_16c6
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !157

; uselistorder directives
  uselistorder %_IO_FILE* %44, { 1, 0, 3, 2, 4 }
  uselistorder %_IO_FILE* %1, { 1, 0, 3, 2, 4 }
  uselistorder i64* %stack_var_-40, { 2, 0, 3, 4, 5, 6, 7, 8, 1 }
  uselistorder i64* %stack_var_-36, { 2, 0, 3, 4, 5, 6, 7, 8, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 2, 1, 0, 3 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder i64 4294967295, { 1, 8, 9, 10, 11, 12, 13, 14, 15, 0, 3, 2, 5, 4, 6, 7 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 0, { 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 2, 1, 4, 3, 5, 6, 20, 8, 7, 21, 19 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16dc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !158

; uselistorder directives
  uselistorder i32 1, { 2, 22, 23, 24, 25, 26, 27, 29, 28, 4, 3, 31, 10, 9, 8, 7, 6, 5, 0, 32, 13, 12, 11, 34, 33, 20, 35, 16, 15, 14, 21, 36, 37, 18, 17, 1, 30, 19 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_mulss(i128, i32) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

declare i128 @__asm_movd(i32) local_unnamed_addr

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
!31 = !{i64 4840}
!32 = !{i64 4845}
!33 = !{i64 4847}
!34 = !{i64 4852}
!35 = !{i64 4824}
!36 = !{i64 4827}
!37 = !{i64 4703}
!38 = !{i64 4705}
!39 = !{i64 4712}
!40 = !{i64 4715}
!41 = !{i64 4739}
!42 = !{i64 4741}
!43 = !{i64 4748}
!44 = !{i64 4776}
!45 = !{i64 4779}
!46 = !{i64 4815}
!47 = !{i64 4833}
!48 = !{i64 4694}
!49 = !{i64 4727}
!50 = !{i64 4730}
!51 = !{i64 4861}
!52 = !{i64 4862}
!53 = !{i64 5062}
!54 = !{i64 5065}
!55 = !{i64 5037}
!56 = !{i64 5042}
!57 = !{i64 5044}
!58 = !{i64 5049}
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
!69 = !{i64 5030}
!70 = !{i64 5055}
!71 = !{i64 4907}
!72 = !{i64 4949}
!73 = !{i64 5074}
!74 = !{i64 5075}
!75 = !{i64 5194}
!76 = !{i64 5197}
!77 = !{i64 5182}
!78 = !{i64 5185}
!79 = !{i64 5126}
!80 = !{i64 5128}
!81 = !{i64 5135}
!82 = !{i64 5138}
!83 = !{i64 5173}
!84 = !{i64 5187}
!85 = !{i64 5117}
!86 = !{i64 5202}
!87 = !{i64 5203}
!88 = !{i64 5221}
!89 = !{i64 5336}
!90 = !{i64 5339}
!91 = !{i64 5324}
!92 = !{i64 5327}
!93 = !{i64 5256}
!94 = !{i64 5258}
!95 = !{i64 5265}
!96 = !{i64 5268}
!97 = !{i64 5274}
!98 = !{i64 5278}
!99 = !{i64 5282}
!100 = !{i64 5311}
!101 = !{i64 5315}
!102 = !{i64 5329}
!103 = !{i64 5247}
!104 = !{i64 5344}
!105 = !{i64 5345}
!106 = !{i64 5357}
!107 = !{i64 5392}
!108 = !{i64 5401}
!109 = !{i64 5406}
!110 = !{i64 5418}
!111 = !{i64 5428}
!112 = !{i64 5457}
!113 = !{i64 5486}
!114 = !{i64 5491}
!115 = !{i64 5494}
!116 = !{i64 5497}
!117 = !{i64 5505}
!118 = !{i64 5514}
!119 = !{i64 5517}
!120 = !{i64 5520}
!121 = !{i64 5542}
!122 = !{i64 5554}
!123 = !{i64 5559}
!124 = !{i64 5562}
!125 = !{i64 5569}
!126 = !{i64 5574}
!127 = !{i64 5579}
!128 = !{i64 5582}
!129 = !{i64 5589}
!130 = !{i64 5594}
!131 = !{i64 5599}
!132 = !{i64 5602}
!133 = !{i64 5617}
!134 = !{i64 5622}
!135 = !{i64 5625}
!136 = !{i64 5632}
!137 = !{i64 5638}
!138 = !{i64 5642}
!139 = !{i64 5647}
!140 = !{i64 5672}
!141 = !{i64 5681}
!142 = !{i64 5686}
!143 = !{i64 5698}
!144 = !{i64 5708}
!145 = !{i64 5734}
!146 = !{i64 5763}
!147 = !{i64 5768}
!148 = !{i64 5771}
!149 = !{i64 5774}
!150 = !{i64 5796}
!151 = !{i64 5808}
!152 = !{i64 5820}
!153 = !{i64 5825}
!154 = !{i64 5834}
!155 = !{i64 5843}
!156 = !{i64 5845}
!157 = !{i64 5851}
!158 = !{i64 5864}
