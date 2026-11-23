source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"#%02x%02x%02x \00"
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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1090(i64* %ptr) local_unnamed_addr {
dec_label_pc_1090:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10a0(i32 %c) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10c0(i32 %size) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64* @function_10d0(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 5807, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @new_image() local_unnamed_addr {
dec_label_pc_11c9:
  %0 = call i64* @malloc(i32 48), !insn.addr !27
  %1 = ptrtoint i64* %0 to i64, !insn.addr !27
  %2 = call i64* @malloc(i32 0), !insn.addr !28
  %3 = ptrtoint i64* %2 to i64, !insn.addr !28
  store i64 %3, i64* %0, align 8, !insn.addr !29
  %4 = add i64 %1, 8, !insn.addr !30
  %5 = inttoptr i64 %4 to i32*, !insn.addr !30
  store i32 0, i32* %5, align 4, !insn.addr !30
  %6 = call i64* @malloc(i32 0), !insn.addr !31
  %7 = ptrtoint i64* %6 to i64, !insn.addr !31
  %8 = add i64 %1, 16, !insn.addr !32
  %9 = inttoptr i64 %8 to i64*, !insn.addr !32
  store i64 %7, i64* %9, align 8, !insn.addr !32
  %10 = add i64 %1, 24, !insn.addr !33
  %11 = inttoptr i64 %10 to i32*, !insn.addr !33
  store i32 0, i32* %11, align 4, !insn.addr !33
  %12 = call i64* @malloc(i32 0), !insn.addr !34
  %13 = ptrtoint i64* %12 to i64, !insn.addr !34
  %14 = add i64 %1, 32, !insn.addr !35
  %15 = inttoptr i64 %14 to i64*, !insn.addr !35
  store i64 %13, i64* %15, align 8, !insn.addr !35
  %16 = add i64 %1, 40, !insn.addr !36
  %17 = inttoptr i64 %16 to i32*, !insn.addr !36
  store i32 0, i32* %17, align 4, !insn.addr !36
  ret i64 %1, !insn.addr !37

; uselistorder directives
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
}

define i64 @free_image(i64 %arg1) local_unnamed_addr {
dec_label_pc_1248:
  %0 = inttoptr i64 %arg1 to i64*, !insn.addr !38
  call void @free(i64* %0), !insn.addr !38
  %1 = add i64 %arg1, 16, !insn.addr !39
  %2 = inttoptr i64 %1 to i64*, !insn.addr !39
  %3 = load i64, i64* %2, align 8, !insn.addr !39
  %4 = inttoptr i64 %3 to i64*, !insn.addr !40
  call void @free(i64* %4), !insn.addr !40
  %5 = add i64 %arg1, 32, !insn.addr !41
  %6 = inttoptr i64 %5 to i64*, !insn.addr !41
  %7 = load i64, i64* %6, align 8, !insn.addr !41
  %8 = inttoptr i64 %7 to i64*, !insn.addr !42
  call void @free(i64* %8), !insn.addr !42
  call void @free(i64* %0), !insn.addr !43
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !44

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder void (i64*)* @free, { 3, 2, 1, 0, 4 }
}

define i64 @add_line(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_1296:
  %0 = add i64 %arg1, 8, !insn.addr !45
  %1 = inttoptr i64 %0 to i32*, !insn.addr !45
  %2 = load i32, i32* %1, align 4, !insn.addr !45
  %3 = mul i32 %2, 28
  %4 = add i32 %3, 28, !insn.addr !46
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !47
  %6 = call i64* @realloc(i64* %5, i32 %4), !insn.addr !47
  %7 = ptrtoint i64* %6 to i64, !insn.addr !47
  store i64 %7, i64* %5, align 8, !insn.addr !48
  %8 = load i32, i32* %1, align 4, !insn.addr !49
  %9 = sext i32 %8 to i64, !insn.addr !50
  %10 = mul nsw i64 %9, 28, !insn.addr !51
  %11 = add i64 %10, %arg1, !insn.addr !52
  %12 = inttoptr i64 %11 to i64*, !insn.addr !53
  store i64 %arg2, i64* %12, align 8, !insn.addr !53
  %13 = add i64 %11, 8, !insn.addr !54
  %14 = inttoptr i64 %13 to i64*, !insn.addr !54
  store i64 %arg3, i64* %14, align 8, !insn.addr !54
  %15 = add i64 %11, 12, !insn.addr !55
  %16 = inttoptr i64 %15 to i64*, !insn.addr !55
  store i64 %arg4, i64* %16, align 8, !insn.addr !55
  %17 = add i64 %11, 20, !insn.addr !56
  %18 = inttoptr i64 %17 to i64*, !insn.addr !56
  store i64 %arg5, i64* %18, align 8, !insn.addr !56
  %19 = load i32, i32* %1, align 4, !insn.addr !57
  %20 = add i32 %19, 1, !insn.addr !58
  store i32 %20, i32* %1, align 4, !insn.addr !59
  ret i64 %arg1, !insn.addr !60

; uselistorder directives
  uselistorder i64 %11, { 3, 2, 1, 0 }
  uselistorder i64 %arg1, { 1, 0, 2, 3 }
}

define i64 @add_triangle(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1332:
  %0 = trunc i64 %arg6 to i32
  %1 = add i64 %arg1, 24, !insn.addr !61
  %2 = inttoptr i64 %1 to i32*, !insn.addr !61
  %3 = load i32, i32* %2, align 4, !insn.addr !61
  %4 = mul i32 %3, 36
  %5 = add i32 %4, 36, !insn.addr !62
  %6 = add i64 %arg1, 16, !insn.addr !63
  %7 = inttoptr i64 %6 to i64*, !insn.addr !63
  %8 = load i64, i64* %7, align 8, !insn.addr !63
  %9 = inttoptr i64 %8 to i64*, !insn.addr !64
  %10 = call i64* @realloc(i64* %9, i32 %5), !insn.addr !64
  %11 = ptrtoint i64* %10 to i64, !insn.addr !64
  store i64 %11, i64* %7, align 8, !insn.addr !65
  %12 = load i32, i32* %2, align 4, !insn.addr !66
  %13 = sext i32 %12 to i64, !insn.addr !67
  %14 = mul nsw i64 %13, 36, !insn.addr !68
  %15 = add i64 %14, %11, !insn.addr !69
  %16 = inttoptr i64 %15 to i64*, !insn.addr !70
  store i64 %arg2, i64* %16, align 8, !insn.addr !70
  %17 = add i64 %15, 8, !insn.addr !71
  %18 = inttoptr i64 %17 to i64*, !insn.addr !71
  store i64 %arg3, i64* %18, align 8, !insn.addr !71
  %19 = add i64 %15, 16, !insn.addr !72
  %20 = inttoptr i64 %19 to i64*, !insn.addr !72
  store i64 %arg4, i64* %20, align 8, !insn.addr !72
  %21 = add i64 %15, 24, !insn.addr !73
  %22 = inttoptr i64 %21 to i64*, !insn.addr !73
  store i64 %arg5, i64* %22, align 8, !insn.addr !73
  %23 = add i64 %15, 32, !insn.addr !74
  %24 = inttoptr i64 %23 to i32*, !insn.addr !74
  store i32 %0, i32* %24, align 4, !insn.addr !74
  %25 = load i32, i32* %2, align 4, !insn.addr !75
  %26 = add i32 %25, 1, !insn.addr !76
  store i32 %26, i32* %2, align 4, !insn.addr !77
  ret i64 %arg1, !insn.addr !78

; uselistorder directives
  uselistorder i64 %15, { 4, 3, 2, 1, 0 }
}

define i64 @add_circle(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_13dc:
  %0 = add i64 %arg1, 40, !insn.addr !79
  %1 = inttoptr i64 %0 to i32*, !insn.addr !79
  %2 = load i32, i32* %1, align 4, !insn.addr !79
  %3 = mul i32 %2, 24
  %4 = add i32 %3, 24, !insn.addr !80
  %5 = add i64 %arg1, 32, !insn.addr !81
  %6 = inttoptr i64 %5 to i64*, !insn.addr !81
  %7 = load i64, i64* %6, align 8, !insn.addr !81
  %8 = inttoptr i64 %7 to i64*, !insn.addr !82
  %9 = call i64* @realloc(i64* %8, i32 %4), !insn.addr !82
  %10 = ptrtoint i64* %9 to i64, !insn.addr !82
  store i64 %10, i64* %6, align 8, !insn.addr !83
  %11 = load i32, i32* %1, align 4, !insn.addr !84
  %12 = sext i32 %11 to i64, !insn.addr !85
  %13 = mul nsw i64 %12, 24, !insn.addr !86
  %14 = add i64 %13, %10, !insn.addr !87
  %15 = inttoptr i64 %14 to i64*, !insn.addr !88
  store i64 %arg2, i64* %15, align 8, !insn.addr !88
  %16 = add i64 %14, 8, !insn.addr !89
  %17 = inttoptr i64 %16 to i64*, !insn.addr !89
  store i64 %arg3, i64* %17, align 8, !insn.addr !89
  %18 = add i64 %14, 16, !insn.addr !90
  %19 = inttoptr i64 %18 to i64*, !insn.addr !90
  store i64 %arg4, i64* %19, align 8, !insn.addr !90
  %20 = load i32, i32* %1, align 4, !insn.addr !91
  %21 = add i32 %20, 1, !insn.addr !92
  store i32 %21, i32* %1, align 4, !insn.addr !93
  ret i64 %arg1, !insn.addr !94

; uselistorder directives
  uselistorder i64 %14, { 2, 1, 0 }
  uselistorder i64* (i64*, i32)* @realloc, { 2, 0, 1, 3 }
}

define i64 @render(i64 %arg1) local_unnamed_addr {
dec_label_pc_1471:
  %0 = alloca i32
  %stack_var_-60.247.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-52.248.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-56.349.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-48.250.reg2mem = alloca i32, !insn.addr !95
  %rdi.151.reg2mem = alloca i64, !insn.addr !95
  %indvars.iv66.reg2mem = alloca i64, !insn.addr !95
  %stack_var_-60.141.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-52.142.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-56.243.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-48.144.reg2mem = alloca i32, !insn.addr !95
  %rdi.045.reg2mem = alloca i64, !insn.addr !95
  %indvars.iv.reg2mem = alloca i64, !insn.addr !95
  %stack_var_-56.1.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.5.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.5.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.5.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.4.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.4.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.4.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.533.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.534.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.535.reg2mem = alloca i32, !insn.addr !95
  %storemerge536.reg2mem = alloca i32, !insn.addr !95
  %.reg2mem82 = alloca i64, !insn.addr !95
  %stack_var_-48.0.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-56.0.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.3.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.3.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.3.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.2.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.2.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.2.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.324.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.325.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.326.reg2mem = alloca i32, !insn.addr !95
  %storemerge627.reg2mem = alloca i32, !insn.addr !95
  %.reg2mem80 = alloca i64, !insn.addr !95
  %stack_var_-52.0.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-60.0.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.1.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.1.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.1.lcssa.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.0.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.0.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.0.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-84.116.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-80.117.reg2mem = alloca i32, !insn.addr !95
  %stack_var_-76.118.reg2mem = alloca i32, !insn.addr !95
  %storemerge719.reg2mem = alloca i32, !insn.addr !95
  %.reg2mem = alloca i64, !insn.addr !95
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = add i64 %arg1, 8, !insn.addr !96
  %4 = inttoptr i64 %3 to i32*, !insn.addr !96
  %5 = zext i32 %2 to i64
  %6 = add i64 %arg1, 24, !insn.addr !97
  %7 = inttoptr i64 %6 to i32*, !insn.addr !97
  %8 = add i64 %arg1, 16
  %9 = inttoptr i64 %8 to i64*
  %10 = add i64 %arg1, 40, !insn.addr !98
  %11 = inttoptr i64 %10 to i32*, !insn.addr !98
  %12 = add i64 %arg1, 32
  %13 = inttoptr i64 %12 to i64*
  store i64 0, i64* %indvars.iv66.reg2mem
  store i64 %arg1, i64* %rdi.151.reg2mem
  br label %dec_label_pc_1685.preheader

dec_label_pc_14b8:                                ; preds = %dec_label_pc_14b8.lr.ph, %dec_label_pc_1527
  %stack_var_-84.116.reload = load i32, i32* %stack_var_-84.116.reg2mem
  %stack_var_-80.117.reload = load i32, i32* %stack_var_-80.117.reg2mem
  %stack_var_-76.118.reload = load i32, i32* %stack_var_-76.118.reg2mem
  %storemerge719.reload = load i32, i32* %storemerge719.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %14 = mul nsw i64 %.reload, 28, !insn.addr !99
  %15 = add i64 %14, %rdi.045.reload, !insn.addr !100
  %16 = inttoptr i64 %15 to i64*, !insn.addr !101
  %17 = load i64, i64* %16, align 8, !insn.addr !101
  %18 = add i64 %15, 12, !insn.addr !102
  %19 = inttoptr i64 %18 to i64*, !insn.addr !102
  %20 = load i64, i64* %19, align 8, !insn.addr !102
  %21 = add i64 %15, 20, !insn.addr !103
  %22 = inttoptr i64 %21 to i64*, !insn.addr !103
  %23 = load i64, i64* %22, align 8, !insn.addr !103
  %24 = trunc i64 %23 to i32
  %25 = and i64 %17, 4294967295, !insn.addr !104
  %26 = icmp ugt i64 %25, %indvars.iv.reload, !insn.addr !105
  store i32 %stack_var_-84.116.reload, i32* %stack_var_-84.0.reg2mem, !insn.addr !105
  store i32 %stack_var_-80.117.reload, i32* %stack_var_-80.0.reg2mem, !insn.addr !105
  store i32 %stack_var_-76.118.reload, i32* %stack_var_-76.0.reg2mem, !insn.addr !105
  br i1 %26, label %dec_label_pc_1527, label %dec_label_pc_14fd, !insn.addr !105

dec_label_pc_14fd:                                ; preds = %dec_label_pc_14b8
  %27 = add i64 %15, 8, !insn.addr !106
  %28 = inttoptr i64 %27 to i64*, !insn.addr !106
  %29 = load i64, i64* %28, align 8, !insn.addr !106
  %30 = and i64 %29, 4294967295, !insn.addr !107
  %31 = icmp ult i64 %30, %indvars.iv.reload, !insn.addr !108
  store i32 %stack_var_-84.116.reload, i32* %stack_var_-84.0.reg2mem, !insn.addr !108
  store i32 %stack_var_-80.117.reload, i32* %stack_var_-80.0.reg2mem, !insn.addr !108
  store i32 %stack_var_-76.118.reload, i32* %stack_var_-76.0.reg2mem, !insn.addr !108
  br i1 %31, label %dec_label_pc_1527, label %dec_label_pc_1505, !insn.addr !108

dec_label_pc_1505:                                ; preds = %dec_label_pc_14fd
  %32 = and i64 %20, 4294967295, !insn.addr !109
  %33 = icmp ult i64 %32, %indvars.iv66.reload, !insn.addr !110
  %or.cond = or i1 %101, %33
  %spec.select = select i1 %or.cond, i32 %stack_var_-84.116.reload, i32 %stack_var_-56.243.reload
  %spec.select11 = select i1 %or.cond, i32 %stack_var_-80.117.reload, i32 %24
  %spec.select12 = select i1 %or.cond, i32 %stack_var_-76.118.reload, i32 %stack_var_-48.144.reload
  store i32 %spec.select, i32* %stack_var_-84.0.reg2mem
  store i32 %spec.select11, i32* %stack_var_-80.0.reg2mem
  store i32 %spec.select12, i32* %stack_var_-76.0.reg2mem
  br label %dec_label_pc_1527

dec_label_pc_1527:                                ; preds = %dec_label_pc_1505, %dec_label_pc_14fd, %dec_label_pc_14b8
  %stack_var_-76.0.reload = load i32, i32* %stack_var_-76.0.reg2mem
  %stack_var_-80.0.reload = load i32, i32* %stack_var_-80.0.reg2mem
  %stack_var_-84.0.reload = load i32, i32* %stack_var_-84.0.reg2mem
  %34 = add i32 %storemerge719.reload, 1, !insn.addr !111
  %35 = sext i32 %34 to i64, !insn.addr !112
  %36 = icmp slt i64 %35, %99, !insn.addr !112
  store i64 %35, i64* %.reg2mem, !insn.addr !112
  store i32 %34, i32* %storemerge719.reg2mem, !insn.addr !112
  store i32 %stack_var_-76.0.reload, i32* %stack_var_-76.118.reg2mem, !insn.addr !112
  store i32 %stack_var_-80.0.reload, i32* %stack_var_-80.117.reg2mem, !insn.addr !112
  store i32 %stack_var_-84.0.reload, i32* %stack_var_-84.116.reg2mem, !insn.addr !112
  br i1 %36, label %dec_label_pc_14b8, label %dec_label_pc_152b.dec_label_pc_15ba.preheader_crit_edge, !insn.addr !112

dec_label_pc_152b.dec_label_pc_15ba.preheader_crit_edge: ; preds = %dec_label_pc_1527
  %37 = trunc i64 %20 to i32, !insn.addr !113
  store i32 %stack_var_-84.0.reload, i32* %stack_var_-84.1.lcssa.reg2mem
  store i32 %stack_var_-80.0.reload, i32* %stack_var_-80.1.lcssa.reg2mem
  store i32 %stack_var_-76.0.reload, i32* %stack_var_-76.1.lcssa.reg2mem
  store i32 %37, i32* %stack_var_-60.0.lcssa.reg2mem
  store i32 %24, i32* %stack_var_-52.0.lcssa.reg2mem
  br label %dec_label_pc_15ba.preheader

dec_label_pc_15ba.preheader:                      ; preds = %dec_label_pc_152b.preheader, %dec_label_pc_152b.dec_label_pc_15ba.preheader_crit_edge
  %stack_var_-52.0.lcssa.reload = load i32, i32* %stack_var_-52.0.lcssa.reg2mem
  %stack_var_-60.0.lcssa.reload = load i32, i32* %stack_var_-60.0.lcssa.reg2mem
  %stack_var_-76.1.lcssa.reload = load i32, i32* %stack_var_-76.1.lcssa.reg2mem
  %stack_var_-80.1.lcssa.reload = load i32, i32* %stack_var_-80.1.lcssa.reg2mem
  %stack_var_-84.1.lcssa.reload = load i32, i32* %stack_var_-84.1.lcssa.reg2mem
  %38 = load i32, i32* %7, align 4, !insn.addr !97
  %39 = icmp eq i32 %38, 0, !insn.addr !114
  store i32 %stack_var_-84.1.lcssa.reload, i32* %stack_var_-84.3.lcssa.reg2mem, !insn.addr !114
  store i32 %stack_var_-80.1.lcssa.reload, i32* %stack_var_-80.3.lcssa.reg2mem, !insn.addr !114
  store i32 %stack_var_-76.1.lcssa.reload, i32* %stack_var_-76.3.lcssa.reg2mem, !insn.addr !114
  store i32 %stack_var_-56.243.reload, i32* %stack_var_-56.0.lcssa.reg2mem, !insn.addr !114
  store i32 %stack_var_-48.144.reload, i32* %stack_var_-48.0.lcssa.reg2mem, !insn.addr !114
  br i1 %39, label %dec_label_pc_1652.preheader, label %dec_label_pc_1540.lr.ph, !insn.addr !114

dec_label_pc_1540.lr.ph:                          ; preds = %dec_label_pc_15ba.preheader
  %40 = load i64, i64* %9, align 8, !insn.addr !115
  %41 = zext i32 %stack_var_-52.0.lcssa.reload to i64
  %42 = icmp ugt i64 %indvars.iv66.reload, %41
  %or.cond10 = or i1 %101, %42
  %43 = zext i32 %38 to i64, !insn.addr !97
  store i64 0, i64* %.reg2mem80
  store i32 0, i32* %storemerge627.reg2mem
  store i32 %stack_var_-76.1.lcssa.reload, i32* %stack_var_-76.326.reg2mem
  store i32 %stack_var_-80.1.lcssa.reload, i32* %stack_var_-80.325.reg2mem
  store i32 %stack_var_-84.1.lcssa.reload, i32* %stack_var_-84.324.reg2mem
  br label %dec_label_pc_1540

dec_label_pc_1540:                                ; preds = %dec_label_pc_1540.lr.ph, %dec_label_pc_15b6
  %stack_var_-84.324.reload = load i32, i32* %stack_var_-84.324.reg2mem
  %stack_var_-80.325.reload = load i32, i32* %stack_var_-80.325.reg2mem
  %stack_var_-76.326.reload = load i32, i32* %stack_var_-76.326.reg2mem
  %storemerge627.reload = load i32, i32* %storemerge627.reg2mem
  %.reload81 = load i64, i64* %.reg2mem80
  %44 = mul nsw i64 %.reload81, 36, !insn.addr !116
  %45 = add i64 %44, %40, !insn.addr !117
  %46 = inttoptr i64 %45 to i64*, !insn.addr !118
  %47 = load i64, i64* %46, align 8, !insn.addr !118
  %48 = add i64 %45, 24, !insn.addr !119
  %49 = inttoptr i64 %48 to i64*, !insn.addr !119
  %50 = load i64, i64* %49, align 8, !insn.addr !119
  %51 = trunc i64 %50 to i32
  %52 = add i64 %45, 32, !insn.addr !120
  %53 = inttoptr i64 %52 to i32*, !insn.addr !120
  %54 = load i32, i32* %53, align 4, !insn.addr !120
  %55 = and i64 %47, 4294967295, !insn.addr !121
  %56 = icmp ugt i64 %55, %indvars.iv.reload, !insn.addr !122
  store i32 %stack_var_-84.324.reload, i32* %stack_var_-84.2.reg2mem, !insn.addr !122
  store i32 %stack_var_-80.325.reload, i32* %stack_var_-80.2.reg2mem, !insn.addr !122
  store i32 %stack_var_-76.326.reload, i32* %stack_var_-76.2.reg2mem, !insn.addr !122
  br i1 %56, label %dec_label_pc_15b6, label %dec_label_pc_158c, !insn.addr !122

dec_label_pc_158c:                                ; preds = %dec_label_pc_1540
  %57 = add i64 %45, 8, !insn.addr !123
  %58 = inttoptr i64 %57 to i64*, !insn.addr !123
  %59 = load i64, i64* %58, align 8, !insn.addr !123
  %60 = and i64 %59, 4294967295, !insn.addr !124
  %61 = icmp ult i64 %60, %indvars.iv.reload, !insn.addr !125
  store i32 %stack_var_-84.324.reload, i32* %stack_var_-84.2.reg2mem, !insn.addr !125
  store i32 %stack_var_-80.325.reload, i32* %stack_var_-80.2.reg2mem, !insn.addr !125
  store i32 %stack_var_-76.326.reload, i32* %stack_var_-76.2.reg2mem, !insn.addr !125
  br i1 %61, label %dec_label_pc_15b6, label %dec_label_pc_1594, !insn.addr !125

dec_label_pc_1594:                                ; preds = %dec_label_pc_158c
  %spec.select13 = select i1 %or.cond10, i32 %stack_var_-84.324.reload, i32 %51
  %spec.select14 = select i1 %or.cond10, i32 %stack_var_-80.325.reload, i32 %1
  %spec.select15 = select i1 %or.cond10, i32 %stack_var_-76.326.reload, i32 %54
  store i32 %spec.select13, i32* %stack_var_-84.2.reg2mem
  store i32 %spec.select14, i32* %stack_var_-80.2.reg2mem
  store i32 %spec.select15, i32* %stack_var_-76.2.reg2mem
  br label %dec_label_pc_15b6

dec_label_pc_15b6:                                ; preds = %dec_label_pc_1594, %dec_label_pc_158c, %dec_label_pc_1540
  %stack_var_-76.2.reload = load i32, i32* %stack_var_-76.2.reg2mem
  %stack_var_-80.2.reload = load i32, i32* %stack_var_-80.2.reg2mem
  %stack_var_-84.2.reload = load i32, i32* %stack_var_-84.2.reg2mem
  %62 = add i32 %storemerge627.reload, 1, !insn.addr !126
  %63 = sext i32 %62 to i64, !insn.addr !114
  %64 = icmp slt i64 %63, %43, !insn.addr !114
  store i64 %63, i64* %.reg2mem80, !insn.addr !114
  store i32 %62, i32* %storemerge627.reg2mem, !insn.addr !114
  store i32 %stack_var_-76.2.reload, i32* %stack_var_-76.326.reg2mem, !insn.addr !114
  store i32 %stack_var_-80.2.reload, i32* %stack_var_-80.325.reg2mem, !insn.addr !114
  store i32 %stack_var_-84.2.reload, i32* %stack_var_-84.324.reg2mem, !insn.addr !114
  br i1 %64, label %dec_label_pc_1540, label %dec_label_pc_15ba.dec_label_pc_1652.preheader_crit_edge, !insn.addr !114

dec_label_pc_15ba.dec_label_pc_1652.preheader_crit_edge: ; preds = %dec_label_pc_15b6
  %65 = add i64 %45, 16, !insn.addr !127
  %66 = inttoptr i64 %65 to i64*, !insn.addr !127
  %67 = load i64, i64* %66, align 8, !insn.addr !127
  %68 = trunc i64 %67 to i32, !insn.addr !128
  store i32 %stack_var_-84.2.reload, i32* %stack_var_-84.3.lcssa.reg2mem
  store i32 %stack_var_-80.2.reload, i32* %stack_var_-80.3.lcssa.reg2mem
  store i32 %stack_var_-76.2.reload, i32* %stack_var_-76.3.lcssa.reg2mem
  store i32 %68, i32* %stack_var_-56.0.lcssa.reg2mem
  store i32 %51, i32* %stack_var_-48.0.lcssa.reg2mem
  br label %dec_label_pc_1652.preheader

dec_label_pc_1652.preheader:                      ; preds = %dec_label_pc_15ba.preheader, %dec_label_pc_15ba.dec_label_pc_1652.preheader_crit_edge
  %stack_var_-48.0.lcssa.reload = load i32, i32* %stack_var_-48.0.lcssa.reg2mem
  %stack_var_-56.0.lcssa.reload = load i32, i32* %stack_var_-56.0.lcssa.reg2mem
  %stack_var_-76.3.lcssa.reload = load i32, i32* %stack_var_-76.3.lcssa.reg2mem
  %stack_var_-80.3.lcssa.reload = load i32, i32* %stack_var_-80.3.lcssa.reg2mem
  %stack_var_-84.3.lcssa.reload = load i32, i32* %stack_var_-84.3.lcssa.reg2mem
  %69 = load i32, i32* %11, align 4, !insn.addr !98
  %70 = icmp eq i32 %69, 0, !insn.addr !129
  store i32 %stack_var_-84.3.lcssa.reload, i32* %stack_var_-84.5.lcssa.reg2mem, !insn.addr !129
  store i32 %stack_var_-80.3.lcssa.reload, i32* %stack_var_-80.5.lcssa.reg2mem, !insn.addr !129
  store i32 %stack_var_-76.3.lcssa.reload, i32* %stack_var_-76.5.lcssa.reg2mem, !insn.addr !129
  store i32 %stack_var_-56.0.lcssa.reload, i32* %stack_var_-56.1.lcssa.reg2mem, !insn.addr !129
  br i1 %70, label %dec_label_pc_1662, label %dec_label_pc_15d3.lr.ph, !insn.addr !129

dec_label_pc_15d3.lr.ph:                          ; preds = %dec_label_pc_1652.preheader
  %71 = load i64, i64* %13, align 8, !insn.addr !130
  %72 = mul i32 %stack_var_-52.0.lcssa.reload, %stack_var_-52.0.lcssa.reload, !insn.addr !131
  %73 = zext i32 %69 to i64, !insn.addr !98
  %74 = trunc i64 %indvars.iv.reload to i32
  store i64 0, i64* %.reg2mem82
  store i32 0, i32* %storemerge536.reg2mem
  store i32 %stack_var_-76.3.lcssa.reload, i32* %stack_var_-76.535.reg2mem
  store i32 %stack_var_-80.3.lcssa.reload, i32* %stack_var_-80.534.reg2mem
  store i32 %stack_var_-84.3.lcssa.reload, i32* %stack_var_-84.533.reg2mem
  br label %dec_label_pc_15d3

dec_label_pc_15d3:                                ; preds = %dec_label_pc_15d3.lr.ph, %dec_label_pc_164e
  %stack_var_-84.533.reload = load i32, i32* %stack_var_-84.533.reg2mem
  %stack_var_-80.534.reload = load i32, i32* %stack_var_-80.534.reg2mem
  %stack_var_-76.535.reload = load i32, i32* %stack_var_-76.535.reg2mem
  %storemerge536.reload = load i32, i32* %storemerge536.reg2mem
  %.reload83 = load i64, i64* %.reg2mem82
  %75 = mul nsw i64 %.reload83, 24, !insn.addr !132
  %76 = add i64 %75, %71, !insn.addr !133
  %77 = inttoptr i64 %76 to i64*, !insn.addr !134
  %78 = load i64, i64* %77, align 8, !insn.addr !134
  %79 = add i64 %76, 16, !insn.addr !135
  %80 = inttoptr i64 %79 to i64*, !insn.addr !135
  %81 = load i64, i64* %80, align 8, !insn.addr !135
  %82 = trunc i64 %78 to i32, !insn.addr !136
  %83 = sub i32 %74, %82, !insn.addr !137
  %84 = mul i32 %83, %83, !insn.addr !138
  %85 = add i32 %84, %104, !insn.addr !139
  %86 = icmp ugt i32 %85, %72, !insn.addr !140
  store i32 %stack_var_-84.533.reload, i32* %stack_var_-84.4.reg2mem, !insn.addr !140
  store i32 %stack_var_-80.534.reload, i32* %stack_var_-80.4.reg2mem, !insn.addr !140
  store i32 %stack_var_-76.535.reload, i32* %stack_var_-76.4.reg2mem, !insn.addr !140
  br i1 %86, label %dec_label_pc_164e, label %dec_label_pc_163c, !insn.addr !140

dec_label_pc_163c:                                ; preds = %dec_label_pc_15d3
  %87 = trunc i64 %81 to i32, !insn.addr !141
  %88 = add i64 %76, 8, !insn.addr !142
  %89 = inttoptr i64 %88 to i64*, !insn.addr !142
  %90 = load i64, i64* %89, align 8, !insn.addr !142
  %91 = trunc i64 %90 to i32, !insn.addr !143
  store i32 %91, i32* %stack_var_-84.4.reg2mem, !insn.addr !144
  store i32 %stack_var_-60.0.lcssa.reload, i32* %stack_var_-80.4.reg2mem, !insn.addr !144
  store i32 %87, i32* %stack_var_-76.4.reg2mem, !insn.addr !144
  br label %dec_label_pc_164e, !insn.addr !144

dec_label_pc_164e:                                ; preds = %dec_label_pc_163c, %dec_label_pc_15d3
  %stack_var_-76.4.reload = load i32, i32* %stack_var_-76.4.reg2mem
  %stack_var_-80.4.reload = load i32, i32* %stack_var_-80.4.reg2mem
  %stack_var_-84.4.reload = load i32, i32* %stack_var_-84.4.reg2mem
  %92 = add i32 %storemerge536.reload, 1, !insn.addr !145
  %93 = sext i32 %92 to i64, !insn.addr !129
  %94 = icmp slt i64 %93, %73, !insn.addr !129
  store i64 %93, i64* %.reg2mem82, !insn.addr !129
  store i32 %92, i32* %storemerge536.reg2mem, !insn.addr !129
  store i32 %stack_var_-76.4.reload, i32* %stack_var_-76.535.reg2mem, !insn.addr !129
  store i32 %stack_var_-80.4.reload, i32* %stack_var_-80.534.reg2mem, !insn.addr !129
  store i32 %stack_var_-84.4.reload, i32* %stack_var_-84.533.reg2mem, !insn.addr !129
  br i1 %94, label %dec_label_pc_15d3, label %dec_label_pc_1652.dec_label_pc_1662_crit_edge, !insn.addr !129

dec_label_pc_1652.dec_label_pc_1662_crit_edge:    ; preds = %dec_label_pc_164e
  %95 = trunc i64 %81 to i32, !insn.addr !141
  store i32 %stack_var_-84.4.reload, i32* %stack_var_-84.5.lcssa.reg2mem
  store i32 %stack_var_-80.4.reload, i32* %stack_var_-80.5.lcssa.reg2mem
  store i32 %stack_var_-76.4.reload, i32* %stack_var_-76.5.lcssa.reg2mem
  store i32 %95, i32* %stack_var_-56.1.lcssa.reg2mem
  br label %dec_label_pc_1662

dec_label_pc_1662:                                ; preds = %dec_label_pc_1652.preheader, %dec_label_pc_1652.dec_label_pc_1662_crit_edge
  %stack_var_-56.1.lcssa.reload = load i32, i32* %stack_var_-56.1.lcssa.reg2mem
  %stack_var_-76.5.lcssa.reload = load i32, i32* %stack_var_-76.5.lcssa.reg2mem
  %stack_var_-80.5.lcssa.reload = load i32, i32* %stack_var_-80.5.lcssa.reg2mem
  %stack_var_-84.5.lcssa.reload = load i32, i32* %stack_var_-84.5.lcssa.reg2mem
  %96 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i32 %stack_var_-84.5.lcssa.reload, i32 %stack_var_-80.5.lcssa.reload, i32 %stack_var_-76.5.lcssa.reload), !insn.addr !146
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !147
  store i64 ptrtoint ([15 x i8]* @global_var_2004 to i64), i64* %rdi.045.reg2mem, !insn.addr !147
  store i32 %stack_var_-48.0.lcssa.reload, i32* %stack_var_-48.144.reg2mem, !insn.addr !147
  store i32 %stack_var_-56.1.lcssa.reload, i32* %stack_var_-56.243.reg2mem, !insn.addr !147
  store i32 %stack_var_-52.0.lcssa.reload, i32* %stack_var_-52.142.reg2mem, !insn.addr !147
  store i32 %stack_var_-60.0.lcssa.reload, i32* %stack_var_-60.141.reg2mem, !insn.addr !147
  br i1 %exitcond, label %dec_label_pc_168f, label %dec_label_pc_152b.preheader, !insn.addr !147

dec_label_pc_152b.preheader:                      ; preds = %dec_label_pc_1662, %dec_label_pc_1685.preheader
  %stack_var_-60.141.reload = load i32, i32* %stack_var_-60.141.reg2mem
  %stack_var_-52.142.reload = load i32, i32* %stack_var_-52.142.reg2mem
  %stack_var_-56.243.reload = load i32, i32* %stack_var_-56.243.reg2mem
  %stack_var_-48.144.reload = load i32, i32* %stack_var_-48.144.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %97 = load i32, i32* %4, align 4, !insn.addr !96
  %98 = icmp eq i32 %97, 0, !insn.addr !112
  store i32 0, i32* %stack_var_-84.1.lcssa.reg2mem, !insn.addr !112
  store i32 0, i32* %stack_var_-80.1.lcssa.reg2mem, !insn.addr !112
  store i32 0, i32* %stack_var_-76.1.lcssa.reg2mem, !insn.addr !112
  store i32 %stack_var_-60.141.reload, i32* %stack_var_-60.0.lcssa.reg2mem, !insn.addr !112
  store i32 %stack_var_-52.142.reload, i32* %stack_var_-52.0.lcssa.reg2mem, !insn.addr !112
  br i1 %98, label %dec_label_pc_15ba.preheader, label %dec_label_pc_14b8.lr.ph, !insn.addr !112

dec_label_pc_14b8.lr.ph:                          ; preds = %dec_label_pc_152b.preheader
  %rdi.045.reload = load i64, i64* %rdi.045.reg2mem
  %99 = zext i32 %97 to i64, !insn.addr !96
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge719.reg2mem
  store i32 0, i32* %stack_var_-76.118.reg2mem
  store i32 0, i32* %stack_var_-80.117.reg2mem
  store i32 0, i32* %stack_var_-84.116.reg2mem
  br label %dec_label_pc_14b8

dec_label_pc_168f:                                ; preds = %dec_label_pc_1662
  %100 = call i32 @putchar(i32 10), !insn.addr !148
  %indvars.iv.next67 = add nuw nsw i64 %indvars.iv66.reload, 1
  %exitcond68 = icmp eq i64 %indvars.iv.next67, 100
  store i64 %indvars.iv.next67, i64* %indvars.iv66.reg2mem, !insn.addr !149
  store i64 10, i64* %rdi.151.reg2mem, !insn.addr !149
  store i32 %stack_var_-48.0.lcssa.reload, i32* %stack_var_-48.250.reg2mem, !insn.addr !149
  store i32 %stack_var_-56.1.lcssa.reload, i32* %stack_var_-56.349.reg2mem, !insn.addr !149
  store i32 %stack_var_-52.0.lcssa.reload, i32* %stack_var_-52.248.reg2mem, !insn.addr !149
  store i32 %stack_var_-60.0.lcssa.reload, i32* %stack_var_-60.247.reg2mem, !insn.addr !149
  br i1 %exitcond68, label %dec_label_pc_16a7, label %dec_label_pc_1685.preheader, !insn.addr !149

dec_label_pc_1685.preheader:                      ; preds = %dec_label_pc_168f, %dec_label_pc_1471
  %stack_var_-60.247.reload = load i32, i32* %stack_var_-60.247.reg2mem
  %stack_var_-52.248.reload = load i32, i32* %stack_var_-52.248.reg2mem
  %stack_var_-56.349.reload = load i32, i32* %stack_var_-56.349.reg2mem
  %stack_var_-48.250.reload = load i32, i32* %stack_var_-48.250.reg2mem
  %rdi.151.reload = load i64, i64* %rdi.151.reg2mem
  %indvars.iv66.reload = load i64, i64* %indvars.iv66.reg2mem
  %101 = icmp ult i64 %indvars.iv66.reload, %5
  %102 = trunc i64 %indvars.iv66.reload to i32
  %103 = sub i32 %102, %2
  %104 = mul i32 %103, %103
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %rdi.151.reload, i64* %rdi.045.reg2mem
  store i32 %stack_var_-48.250.reload, i32* %stack_var_-48.144.reg2mem
  store i32 %stack_var_-56.349.reload, i32* %stack_var_-56.243.reg2mem
  store i32 %stack_var_-52.248.reload, i32* %stack_var_-52.142.reg2mem
  store i32 %stack_var_-60.247.reload, i32* %stack_var_-60.141.reg2mem
  br label %dec_label_pc_152b.preheader

dec_label_pc_16a7:                                ; preds = %dec_label_pc_168f
  %105 = sext i32 %100 to i64, !insn.addr !148
  ret i64 %105, !insn.addr !150

; uselistorder directives
  uselistorder i1 %101, { 1, 0 }
  uselistorder i64 %indvars.iv66.reload, { 1, 4, 3, 2, 0 }
  uselistorder i64 %indvars.iv.reload, { 5, 4, 3, 2, 1, 0 }
  uselistorder i64 %76, { 1, 2, 0 }
  uselistorder i32 %stack_var_-84.3.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-80.3.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-76.3.lcssa.reload, { 1, 0 }
  uselistorder i64 %45, { 0, 2, 4, 3, 1 }
  uselistorder i32 %stack_var_-76.326.reload, { 2, 0, 1 }
  uselistorder i32 %stack_var_-80.325.reload, { 2, 0, 1 }
  uselistorder i32 %stack_var_-84.324.reload, { 2, 0, 1 }
  uselistorder i32 %stack_var_-84.1.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-80.1.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-76.1.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-52.0.lcssa.reload, { 0, 1, 4, 3, 2 }
  uselistorder i64 %15, { 1, 3, 2, 0 }
  uselistorder i32 %stack_var_-76.118.reload, { 2, 0, 1 }
  uselistorder i32 %stack_var_-80.117.reload, { 2, 0, 1 }
  uselistorder i32 %stack_var_-84.116.reload, { 2, 0, 1 }
  uselistorder i64* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge719.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-76.118.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-80.117.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-84.116.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-84.1.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-80.1.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-76.1.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-60.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-52.0.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem80, { 1, 0, 2 }
  uselistorder i32* %storemerge627.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-76.326.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-80.325.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-84.324.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-84.3.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-80.3.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-76.3.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-56.0.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-48.0.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem82, { 1, 0, 2 }
  uselistorder i32* %storemerge536.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-76.535.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-80.534.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-84.533.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-84.5.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-80.5.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-76.5.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-56.1.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.045.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-48.144.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-56.243.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-52.142.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-60.141.reg2mem, { 2, 0, 1 }
  uselistorder i32* %0, { 1, 0 }
  uselistorder [15 x i8]* @global_var_2004, { 1, 0 }
  uselistorder i32 0, { 5, 6, 7, 8, 2, 3, 4, 11, 0, 9, 1, 10, 15, 12, 16, 13, 17, 14 }
  uselistorder i64 4294967295, { 2, 4, 0, 1, 3 }
  uselistorder i64 32, { 1, 0, 2, 3, 4, 5 }
  uselistorder i64 16, { 1, 0, 2, 3, 4, 5, 6, 7 }
  uselistorder i64 24, { 0, 2, 3, 1, 4, 5, 6 }
  uselistorder i64 %arg1, { 0, 2, 1, 4, 3, 5 }
  uselistorder label %dec_label_pc_152b.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1662, { 1, 0 }
  uselistorder label %dec_label_pc_15d3, { 1, 0 }
  uselistorder label %dec_label_pc_1652.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1540, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_16af:
  %0 = call i64 @new_image(), !insn.addr !151
  %1 = call i64 @add_line(i64 %0, i64 10, i64 90, i64 90, i64 0), !insn.addr !152
  %2 = call i64 @add_triangle(i64 %0, i64 20, i64 80, i64 50, i64 0, i64 0), !insn.addr !153
  %3 = call i64 @add_circle(i64 %0, i64 50, i64 0, i64 255), !insn.addr !154
  %4 = call i64 @render(i64 %0), !insn.addr !155
  %5 = call i64 @free_image(i64 %0), !insn.addr !156
  ret i64 0, !insn.addr !157

; uselistorder directives
  uselistorder i64 0, { 6, 8, 9, 10, 11, 1, 4, 12, 13, 2, 3, 0, 15, 7, 5, 16, 14 }
  uselistorder i64 10, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1844:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !158

; uselistorder directives
  uselistorder i32 1, { 1, 58, 59, 60, 52, 51, 50, 49, 48, 47, 46, 45, 44, 43, 42, 41, 40, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 54, 55, 56, 0, 57, 53 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4570}
!28 = !{i64 4584}
!29 = !{i64 4596}
!30 = !{i64 4603}
!31 = !{i64 4615}
!32 = !{i64 4627}
!33 = !{i64 4635}
!34 = !{i64 4647}
!35 = !{i64 4659}
!36 = !{i64 4667}
!37 = !{i64 4679}
!38 = !{i64 4706}
!39 = !{i64 4715}
!40 = !{i64 4722}
!41 = !{i64 4731}
!42 = !{i64 4738}
!43 = !{i64 4750}
!44 = !{i64 4757}
!45 = !{i64 4778}
!46 = !{i64 4797}
!47 = !{i64 4817}
!48 = !{i64 4826}
!49 = !{i64 4840}
!50 = !{i64 4843}
!51 = !{i64 4856}
!52 = !{i64 4860}
!53 = !{i64 4871}
!54 = !{i64 4874}
!55 = !{i64 4886}
!56 = !{i64 4890}
!57 = !{i64 4898}
!58 = !{i64 4901}
!59 = !{i64 4908}
!60 = !{i64 4913}
!61 = !{i64 4935}
!62 = !{i64 4954}
!63 = !{i64 4965}
!64 = !{i64 4975}
!65 = !{i64 4984}
!66 = !{i64 5000}
!67 = !{i64 5003}
!68 = !{i64 5016}
!69 = !{i64 5020}
!70 = !{i64 5031}
!71 = !{i64 5034}
!72 = !{i64 5046}
!73 = !{i64 5050}
!74 = !{i64 5057}
!75 = !{i64 5064}
!76 = !{i64 5067}
!77 = !{i64 5074}
!78 = !{i64 5083}
!79 = !{i64 5104}
!80 = !{i64 5122}
!81 = !{i64 5133}
!82 = !{i64 5143}
!83 = !{i64 5152}
!84 = !{i64 5168}
!85 = !{i64 5171}
!86 = !{i64 5183}
!87 = !{i64 5187}
!88 = !{i64 5198}
!89 = !{i64 5201}
!90 = !{i64 5209}
!91 = !{i64 5217}
!92 = !{i64 5220}
!93 = !{i64 5227}
!94 = !{i64 5232}
!95 = !{i64 5233}
!96 = !{i64 5423}
!97 = !{i64 5566}
!98 = !{i64 5718}
!99 = !{i64 5327}
!100 = !{i64 5331}
!101 = !{i64 5334}
!102 = !{i64 5349}
!103 = !{i64 5353}
!104 = !{i64 5365}
!105 = !{i64 5371}
!106 = !{i64 5337}
!107 = !{i64 5373}
!108 = !{i64 5379}
!109 = !{i64 5389}
!110 = !{i64 5395}
!111 = !{i64 5415}
!112 = !{i64 5429}
!113 = !{i64 5357}
!114 = !{i64 5572}
!115 = !{i64 5444}
!116 = !{i64 5464}
!117 = !{i64 5468}
!118 = !{i64 5471}
!119 = !{i64 5490}
!120 = !{i64 5502}
!121 = !{i64 5508}
!122 = !{i64 5514}
!123 = !{i64 5474}
!124 = !{i64 5516}
!125 = !{i64 5522}
!126 = !{i64 5558}
!127 = !{i64 5486}
!128 = !{i64 5494}
!129 = !{i64 5724}
!130 = !{i64 5591}
!131 = !{i64 5685}
!132 = !{i64 5610}
!133 = !{i64 5614}
!134 = !{i64 5617}
!135 = !{i64 5632}
!136 = !{i64 5640}
!137 = !{i64 5646}
!138 = !{i64 5665}
!139 = !{i64 5676}
!140 = !{i64 5690}
!141 = !{i64 5636}
!142 = !{i64 5620}
!143 = !{i64 5628}
!144 = !{i64 5707}
!145 = !{i64 5710}
!146 = !{i64 5756}
!147 = !{i64 5769}
!148 = !{i64 5780}
!149 = !{i64 5793}
!150 = !{i64 5806}
!151 = !{i64 5828}
!152 = !{i64 5937}
!153 = !{i64 6067}
!154 = !{i64 6162}
!155 = !{i64 6181}
!156 = !{i64 6196}
!157 = !{i64 6211}
!158 = !{i64 6224}
