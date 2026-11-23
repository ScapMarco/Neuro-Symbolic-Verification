source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d \00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i32 %c) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 5419, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @matrix_multiply(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !25
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !25
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_1270.preheader

dec_label_pc_11c1:                                ; preds = %dec_label_pc_11c1, %dec_label_pc_1262.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = load i64, i64* %21, align 8, !insn.addr !26
  %1 = add i64 %0, %18, !insn.addr !27
  %2 = inttoptr i64 %1 to i32*, !insn.addr !28
  %3 = load i32, i32* %2, align 4, !insn.addr !28
  %4 = load i64, i64* %23, align 8, !insn.addr !29
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !30
  %6 = add i64 %4, %5, !insn.addr !31
  %7 = inttoptr i64 %6 to i32*, !insn.addr !32
  %8 = load i32, i32* %7, align 4, !insn.addr !32
  %9 = mul i64 %indvars.iv.reload, 8, !insn.addr !33
  %10 = add i64 %9, %arg2, !insn.addr !34
  %11 = inttoptr i64 %10 to i64*, !insn.addr !35
  %12 = load i64, i64* %11, align 8, !insn.addr !35
  %13 = add i64 %12, %18, !insn.addr !36
  %14 = inttoptr i64 %13 to i32*, !insn.addr !37
  %15 = load i32, i32* %14, align 4, !insn.addr !37
  %16 = mul i32 %15, %8, !insn.addr !38
  %17 = add i32 %16, %3, !insn.addr !39
  store i32 %17, i32* %2, align 4, !insn.addr !40
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_126c, label %dec_label_pc_11c1, !insn.addr !41

dec_label_pc_126c:                                ; preds = %dec_label_pc_11c1
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 3
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !42
  br i1 %exitcond8, label %dec_label_pc_127a, label %dec_label_pc_1262.preheader, !insn.addr !42

dec_label_pc_1262.preheader:                      ; preds = %dec_label_pc_126c, %dec_label_pc_1270.preheader
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %18 = mul i64 %indvars.iv6.reload, 4, !insn.addr !43
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11c1

dec_label_pc_127a:                                ; preds = %dec_label_pc_126c
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 3
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !44
  br i1 %exitcond11, label %dec_label_pc_1288, label %dec_label_pc_1270.preheader, !insn.addr !44

dec_label_pc_1270.preheader:                      ; preds = %dec_label_pc_127a, %dec_label_pc_1189
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %19 = mul i64 %indvars.iv9.reload, 8, !insn.addr !45
  %20 = add i64 %19, %arg3, !insn.addr !46
  %21 = inttoptr i64 %20 to i64*, !insn.addr !26
  %22 = add i64 %19, %arg1, !insn.addr !47
  %23 = inttoptr i64 %22 to i64*, !insn.addr !29
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_1262.preheader

dec_label_pc_1288:                                ; preds = %dec_label_pc_127a
  ret i64 %1, !insn.addr !48

; uselistorder directives
  uselistorder i64 %19, { 1, 0 }
  uselistorder i64 %indvars.iv9.reload, { 1, 0 }
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1262.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_11c1, { 1, 0 }
}

define i64 @matrix_add(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_128c:
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !49
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !49
  %indvars.iv.reg2mem = alloca i64, !insn.addr !49
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_1373.preheader

dec_label_pc_12c4:                                ; preds = %dec_label_pc_12c4, %dec_label_pc_1365.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = load i64, i64* %18, align 8, !insn.addr !50
  %1 = add i64 %0, %15, !insn.addr !51
  %2 = inttoptr i64 %1 to i32*, !insn.addr !52
  %3 = load i32, i32* %2, align 4, !insn.addr !52
  %4 = load i64, i64* %20, align 8, !insn.addr !53
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !54
  %6 = add i64 %4, %5, !insn.addr !55
  %7 = inttoptr i64 %6 to i32*, !insn.addr !56
  %8 = load i32, i32* %7, align 4, !insn.addr !56
  %9 = load i64, i64* %22, align 8, !insn.addr !57
  %10 = add i64 %9, %5, !insn.addr !58
  %11 = inttoptr i64 %10 to i32*, !insn.addr !59
  %12 = load i32, i32* %11, align 4, !insn.addr !59
  %13 = add i32 %8, %3, !insn.addr !60
  %14 = add i32 %13, %12, !insn.addr !61
  store i32 %14, i32* %2, align 4, !insn.addr !62
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !63
  br i1 %exitcond, label %dec_label_pc_136f, label %dec_label_pc_12c4, !insn.addr !63

dec_label_pc_136f:                                ; preds = %dec_label_pc_12c4
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 3
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !64
  br i1 %exitcond8, label %dec_label_pc_137d, label %dec_label_pc_1365.preheader, !insn.addr !64

dec_label_pc_1365.preheader:                      ; preds = %dec_label_pc_136f, %dec_label_pc_1373.preheader
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %15 = mul i64 %indvars.iv6.reload, 4, !insn.addr !65
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12c4

dec_label_pc_137d:                                ; preds = %dec_label_pc_136f
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 3
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !66
  br i1 %exitcond11, label %dec_label_pc_138b, label %dec_label_pc_1373.preheader, !insn.addr !66

dec_label_pc_1373.preheader:                      ; preds = %dec_label_pc_137d, %dec_label_pc_128c
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %16 = mul i64 %indvars.iv9.reload, 8, !insn.addr !67
  %17 = add i64 %16, %arg3, !insn.addr !68
  %18 = inttoptr i64 %17 to i64*, !insn.addr !50
  %19 = add i64 %16, %arg1, !insn.addr !69
  %20 = inttoptr i64 %19 to i64*, !insn.addr !53
  %21 = add i64 %16, %arg2, !insn.addr !70
  %22 = inttoptr i64 %21 to i64*, !insn.addr !57
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_1365.preheader

dec_label_pc_138b:                                ; preds = %dec_label_pc_137d
  ret i64 %1, !insn.addr !71

; uselistorder directives
  uselistorder i64 %16, { 2, 1, 0 }
  uselistorder i64 %indvars.iv9.reload, { 1, 0 }
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1365.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12c4, { 1, 0 }
}

define i64 @matrix_subtract(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_138f:
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !72
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !72
  %indvars.iv.reg2mem = alloca i64, !insn.addr !72
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_1475.preheader

dec_label_pc_13c7:                                ; preds = %dec_label_pc_13c7, %dec_label_pc_1467.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = load i64, i64* %18, align 8, !insn.addr !73
  %1 = add i64 %0, %15, !insn.addr !74
  %2 = inttoptr i64 %1 to i32*, !insn.addr !75
  %3 = load i32, i32* %2, align 4, !insn.addr !75
  %4 = load i64, i64* %20, align 8, !insn.addr !76
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !77
  %6 = add i64 %4, %5, !insn.addr !78
  %7 = inttoptr i64 %6 to i32*, !insn.addr !79
  %8 = load i32, i32* %7, align 4, !insn.addr !79
  %9 = load i64, i64* %22, align 8, !insn.addr !80
  %10 = add i64 %9, %5, !insn.addr !81
  %11 = inttoptr i64 %10 to i32*, !insn.addr !82
  %12 = load i32, i32* %11, align 4, !insn.addr !82
  %13 = sub i32 %3, %8
  %14 = add i32 %13, %12, !insn.addr !83
  store i32 %14, i32* %2, align 4, !insn.addr !84
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !85
  br i1 %exitcond, label %dec_label_pc_1471, label %dec_label_pc_13c7, !insn.addr !85

dec_label_pc_1471:                                ; preds = %dec_label_pc_13c7
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 3
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !86
  br i1 %exitcond8, label %dec_label_pc_147f, label %dec_label_pc_1467.preheader, !insn.addr !86

dec_label_pc_1467.preheader:                      ; preds = %dec_label_pc_1471, %dec_label_pc_1475.preheader
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %15 = mul i64 %indvars.iv6.reload, 4, !insn.addr !87
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13c7

dec_label_pc_147f:                                ; preds = %dec_label_pc_1471
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 3
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !88
  br i1 %exitcond11, label %dec_label_pc_148d, label %dec_label_pc_1475.preheader, !insn.addr !88

dec_label_pc_1475.preheader:                      ; preds = %dec_label_pc_147f, %dec_label_pc_138f
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %16 = mul i64 %indvars.iv9.reload, 8, !insn.addr !89
  %17 = add i64 %16, %arg3, !insn.addr !90
  %18 = inttoptr i64 %17 to i64*, !insn.addr !73
  %19 = add i64 %16, %arg1, !insn.addr !91
  %20 = inttoptr i64 %19 to i64*, !insn.addr !76
  %21 = add i64 %16, %arg2, !insn.addr !92
  %22 = inttoptr i64 %21 to i64*, !insn.addr !80
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_1467.preheader

dec_label_pc_148d:                                ; preds = %dec_label_pc_147f
  ret i64 %1, !insn.addr !93

; uselistorder directives
  uselistorder i64 %16, { 2, 1, 0 }
  uselistorder i64 %indvars.iv9.reload, { 1, 0 }
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1467.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13c7, { 1, 0 }
}

define i64 @matrix_transpose(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1491:
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !94
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !94
  %indvars.iv.reg2mem = alloca i64, !insn.addr !94
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_1517.preheader

dec_label_pc_14bc:                                ; preds = %dec_label_pc_14bc, %dec_label_pc_150d.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = load i64, i64* %11, align 8, !insn.addr !95
  %1 = mul i64 %indvars.iv.reload, 4, !insn.addr !96
  %2 = add i64 %0, %1, !insn.addr !97
  %3 = load i64, i64* %13, align 8, !insn.addr !98
  %4 = add i64 %3, %8, !insn.addr !99
  %5 = inttoptr i64 %2 to i32*, !insn.addr !100
  %6 = load i32, i32* %5, align 4, !insn.addr !100
  %7 = inttoptr i64 %4 to i32*, !insn.addr !101
  store i32 %6, i32* %7, align 4, !insn.addr !101
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !102
  br i1 %exitcond, label %dec_label_pc_1513, label %dec_label_pc_14bc, !insn.addr !102

dec_label_pc_1513:                                ; preds = %dec_label_pc_14bc
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 3
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !103
  br i1 %exitcond8, label %dec_label_pc_151d, label %dec_label_pc_150d.preheader, !insn.addr !103

dec_label_pc_150d.preheader:                      ; preds = %dec_label_pc_1513, %dec_label_pc_1517.preheader
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %8 = mul i64 %indvars.iv6.reload, 4, !insn.addr !104
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14bc

dec_label_pc_151d:                                ; preds = %dec_label_pc_1513
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 3
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !105
  br i1 %exitcond11, label %dec_label_pc_1527, label %dec_label_pc_1517.preheader, !insn.addr !105

dec_label_pc_1517.preheader:                      ; preds = %dec_label_pc_151d, %dec_label_pc_1491
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %9 = mul i64 %indvars.iv9.reload, 8, !insn.addr !106
  %10 = add i64 %9, %arg1, !insn.addr !107
  %11 = inttoptr i64 %10 to i64*, !insn.addr !95
  %12 = add i64 %9, %arg2, !insn.addr !108
  %13 = inttoptr i64 %12 to i64*, !insn.addr !98
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_150d.preheader

dec_label_pc_1527:                                ; preds = %dec_label_pc_151d
  %14 = zext i32 %6 to i64, !insn.addr !100
  ret i64 %14, !insn.addr !109

; uselistorder directives
  uselistorder i64 %9, { 1, 0 }
  uselistorder i64 %indvars.iv9.reload, { 1, 0 }
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_150d.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_14bc, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_152b:
  %indvars.iv17.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv.next2140.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv23.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv.next2741.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv29.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv.next3342.reg2mem = alloca i64, !insn.addr !110
  %indvars.iv35.reg2mem = alloca i64, !insn.addr !110
  %0 = call i64* @malloc(i32 24), !insn.addr !111
  %1 = ptrtoint i64* %0 to i64, !insn.addr !111
  store i64 0, i64* %indvars.iv35.reg2mem
  br label %dec_label_pc_154f

dec_label_pc_154f:                                ; preds = %dec_label_pc_15b1, %dec_label_pc_152b
  %indvars.iv35.reload = load i64, i64* %indvars.iv35.reg2mem
  %2 = mul i64 %indvars.iv35.reload, 8, !insn.addr !112
  %3 = add i64 %2, %1, !insn.addr !113
  %4 = call i64* @malloc(i32 12), !insn.addr !114
  %5 = ptrtoint i64* %4 to i64, !insn.addr !114
  %6 = inttoptr i64 %3 to i64*, !insn.addr !115
  store i64 %5, i64* %6, align 8, !insn.addr !115
  %7 = bitcast i64* %4 to i32*, !insn.addr !116
  store i32 0, i32* %7, align 4, !insn.addr !116
  store i64 1, i64* %indvars.iv.next3342.reg2mem
  br label %dec_label_pc_157a.dec_label_pc_157a_crit_edge

dec_label_pc_157a.dec_label_pc_157a_crit_edge:    ; preds = %dec_label_pc_154f, %dec_label_pc_157a.dec_label_pc_157a_crit_edge
  %indvars.iv.next3342.reload = load i64, i64* %indvars.iv.next3342.reg2mem
  %.pre = load i64, i64* %6, align 8
  %8 = mul i64 %indvars.iv.next3342.reload, 4, !insn.addr !117
  %9 = add i64 %8, %.pre, !insn.addr !118
  %10 = mul nuw nsw i64 %indvars.iv.next3342.reload, %indvars.iv35.reload
  %11 = inttoptr i64 %9 to i32*, !insn.addr !116
  %12 = trunc i64 %10 to i32
  store i32 %12, i32* %11, align 4, !insn.addr !116
  %indvars.iv.next33 = add nuw nsw i64 %indvars.iv.next3342.reload, 1
  %exitcond34 = icmp eq i64 %indvars.iv.next33, 3
  store i64 %indvars.iv.next33, i64* %indvars.iv.next3342.reg2mem, !insn.addr !119
  br i1 %exitcond34, label %dec_label_pc_15b1, label %dec_label_pc_157a.dec_label_pc_157a_crit_edge, !insn.addr !119

dec_label_pc_15b1:                                ; preds = %dec_label_pc_157a.dec_label_pc_157a_crit_edge
  %indvars.iv.next36 = add nuw nsw i64 %indvars.iv35.reload, 1
  %exitcond37 = icmp eq i64 %indvars.iv.next36, 3
  store i64 %indvars.iv.next36, i64* %indvars.iv35.reg2mem, !insn.addr !120
  br i1 %exitcond37, label %dec_label_pc_15bb, label %dec_label_pc_154f, !insn.addr !120

dec_label_pc_15bb:                                ; preds = %dec_label_pc_15b1
  %13 = call i64* @malloc(i32 24), !insn.addr !121
  %14 = ptrtoint i64* %13 to i64, !insn.addr !121
  store i64 0, i64* %indvars.iv29.reg2mem
  br label %dec_label_pc_15d2

dec_label_pc_15d2:                                ; preds = %dec_label_pc_1639, %dec_label_pc_15bb
  %indvars.iv29.reload = load i64, i64* %indvars.iv29.reg2mem
  %15 = mul i64 %indvars.iv29.reload, 8, !insn.addr !122
  %16 = add i64 %15, %14, !insn.addr !123
  %17 = call i64* @malloc(i32 12), !insn.addr !124
  %18 = ptrtoint i64* %17 to i64, !insn.addr !124
  %19 = inttoptr i64 %16 to i64*, !insn.addr !125
  store i64 %18, i64* %19, align 8, !insn.addr !125
  %20 = bitcast i64* %17 to i32*, !insn.addr !126
  store i32 1, i32* %20, align 4, !insn.addr !126
  store i64 1, i64* %indvars.iv.next2741.reg2mem
  br label %dec_label_pc_15fd.dec_label_pc_15fd_crit_edge

dec_label_pc_15fd.dec_label_pc_15fd_crit_edge:    ; preds = %dec_label_pc_15d2, %dec_label_pc_15fd.dec_label_pc_15fd_crit_edge
  %indvars.iv.next2741.reload = load i64, i64* %indvars.iv.next2741.reg2mem
  %.pre38 = load i64, i64* %19, align 8
  %21 = mul nuw nsw i64 %indvars.iv.next2741.reload, %indvars.iv29.reload
  %22 = mul i64 %indvars.iv.next2741.reload, 4, !insn.addr !127
  %23 = add i64 %22, %.pre38, !insn.addr !128
  %24 = inttoptr i64 %23 to i32*, !insn.addr !126
  %25 = trunc i64 %21 to i32
  %26 = add i32 %25, 1
  store i32 %26, i32* %24, align 4, !insn.addr !126
  %indvars.iv.next27 = add nuw nsw i64 %indvars.iv.next2741.reload, 1
  %exitcond28 = icmp eq i64 %indvars.iv.next27, 3
  store i64 %indvars.iv.next27, i64* %indvars.iv.next2741.reg2mem, !insn.addr !129
  br i1 %exitcond28, label %dec_label_pc_1639, label %dec_label_pc_15fd.dec_label_pc_15fd_crit_edge, !insn.addr !129

dec_label_pc_1639:                                ; preds = %dec_label_pc_15fd.dec_label_pc_15fd_crit_edge
  %indvars.iv.next30 = add nuw nsw i64 %indvars.iv29.reload, 1
  %exitcond31 = icmp eq i64 %indvars.iv.next30, 3
  store i64 %indvars.iv.next30, i64* %indvars.iv29.reg2mem, !insn.addr !130
  br i1 %exitcond31, label %dec_label_pc_1643, label %dec_label_pc_15d2, !insn.addr !130

dec_label_pc_1643:                                ; preds = %dec_label_pc_1639
  %27 = call i64* @malloc(i32 24), !insn.addr !131
  %28 = ptrtoint i64* %27 to i64, !insn.addr !131
  store i64 0, i64* %indvars.iv23.reg2mem
  br label %dec_label_pc_165a

dec_label_pc_165a:                                ; preds = %dec_label_pc_16b9, %dec_label_pc_1643
  %indvars.iv23.reload = load i64, i64* %indvars.iv23.reg2mem
  %29 = mul i64 %indvars.iv23.reload, 8, !insn.addr !132
  %30 = add i64 %29, %28, !insn.addr !133
  %31 = call i64* @malloc(i32 12), !insn.addr !134
  %32 = ptrtoint i64* %31 to i64, !insn.addr !134
  %33 = inttoptr i64 %30 to i64*, !insn.addr !135
  store i64 %32, i64* %33, align 8, !insn.addr !135
  %34 = bitcast i64* %31 to i32*, !insn.addr !136
  store i32 0, i32* %34, align 4, !insn.addr !136
  store i64 1, i64* %indvars.iv.next2140.reg2mem
  br label %dec_label_pc_1685.dec_label_pc_1685_crit_edge

dec_label_pc_1685.dec_label_pc_1685_crit_edge:    ; preds = %dec_label_pc_165a, %dec_label_pc_1685.dec_label_pc_1685_crit_edge
  %indvars.iv.next2140.reload = load i64, i64* %indvars.iv.next2140.reg2mem
  %.pre39 = load i64, i64* %33, align 8
  %35 = mul i64 %indvars.iv.next2140.reload, 4, !insn.addr !137
  %36 = add i64 %35, %.pre39, !insn.addr !138
  %37 = inttoptr i64 %36 to i32*, !insn.addr !136
  store i32 0, i32* %37, align 4, !insn.addr !136
  %indvars.iv.next21 = add nuw nsw i64 %indvars.iv.next2140.reload, 1
  %exitcond22 = icmp eq i64 %indvars.iv.next21, 3
  store i64 %indvars.iv.next21, i64* %indvars.iv.next2140.reg2mem, !insn.addr !139
  br i1 %exitcond22, label %dec_label_pc_16b9, label %dec_label_pc_1685.dec_label_pc_1685_crit_edge, !insn.addr !139

dec_label_pc_16b9:                                ; preds = %dec_label_pc_1685.dec_label_pc_1685_crit_edge
  %indvars.iv.next24 = add nuw nsw i64 %indvars.iv23.reload, 1
  %exitcond25 = icmp eq i64 %indvars.iv.next24, 3
  store i64 %indvars.iv.next24, i64* %indvars.iv23.reg2mem, !insn.addr !140
  br i1 %exitcond25, label %dec_label_pc_16c3, label %dec_label_pc_165a, !insn.addr !140

dec_label_pc_16c3:                                ; preds = %dec_label_pc_16b9
  %38 = call i64 @matrix_multiply(i64 %1, i64 %14, i64 %28), !insn.addr !141
  %39 = call i64 @matrix_add(i64 %1, i64 %14, i64 %28), !insn.addr !142
  %40 = call i64 @matrix_subtract(i64 %1, i64 %14, i64 %28), !insn.addr !143
  %41 = call i64 @matrix_transpose(i64 %1, i64 %28), !insn.addr !144
  store i64 0, i64* %indvars.iv17.reg2mem
  br label %dec_label_pc_176d.preheader

dec_label_pc_172d:                                ; preds = %dec_label_pc_172d, %dec_label_pc_176d.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %42 = load i64, i64* %52, align 8, !insn.addr !145
  %43 = mul i64 %indvars.iv.reload, 4, !insn.addr !146
  %44 = add i64 %42, %43, !insn.addr !147
  %45 = inttoptr i64 %44 to i32*, !insn.addr !148
  %46 = load i32, i32* %45, align 4, !insn.addr !148
  %47 = zext i32 %46 to i64, !insn.addr !149
  %48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %47), !insn.addr !150
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 3
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !151
  br i1 %exitcond, label %dec_label_pc_1773, label %dec_label_pc_172d, !insn.addr !151

dec_label_pc_1773:                                ; preds = %dec_label_pc_172d
  %49 = call i32 @putchar(i32 10), !insn.addr !152
  %indvars.iv.next18 = add nuw nsw i64 %indvars.iv17.reload, 1
  %exitcond19 = icmp eq i64 %indvars.iv.next18, 3
  store i64 %indvars.iv.next18, i64* %indvars.iv17.reg2mem, !insn.addr !153
  br i1 %exitcond19, label %dec_label_pc_1787, label %dec_label_pc_176d.preheader, !insn.addr !153

dec_label_pc_176d.preheader:                      ; preds = %dec_label_pc_1773, %dec_label_pc_16c3
  %indvars.iv17.reload = load i64, i64* %indvars.iv17.reg2mem
  %50 = mul i64 %indvars.iv17.reload, 8, !insn.addr !154
  %51 = add i64 %50, %28, !insn.addr !155
  %52 = inttoptr i64 %51 to i64*, !insn.addr !145
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_172d

dec_label_pc_1787:                                ; preds = %dec_label_pc_1773
  ret i64 0, !insn.addr !156

; uselistorder directives
  uselistorder i64 %indvars.iv17.reload, { 1, 0 }
  uselistorder i64 %28, { 0, 5, 4, 3, 2, 1 }
  uselistorder i64 %indvars.iv.next2741.reload, { 1, 2, 0 }
  uselistorder i64 %14, { 3, 2, 1, 0 }
  uselistorder i64 %indvars.iv.next3342.reload, { 1, 0, 2 }
  uselistorder i64 %1, { 4, 3, 2, 1, 0 }
  uselistorder i64* %indvars.iv35.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next3342.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv29.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next2741.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv23.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next2140.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64 3, { 6, 7, 4, 5, 2, 3, 0, 1, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19 }
  uselistorder i64 1, { 9, 10, 7, 8, 0, 5, 6, 1, 3, 4, 2, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22 }
  uselistorder i32 0, { 2, 1, 0 }
  uselistorder i32 12, { 2, 1, 0 }
  uselistorder i64 0, { 18, 1, 20, 21, 0, 2, 3, 4, 6, 7, 5, 9, 10, 8, 12, 13, 11, 15, 16, 14, 23, 19, 17, 24, 22 }
  uselistorder i64* (i32)* @malloc, { 2, 5, 0, 3, 4, 1, 6 }
  uselistorder label %dec_label_pc_172d, { 1, 0 }
  uselistorder label %dec_label_pc_1685.dec_label_pc_1685_crit_edge, { 1, 0 }
  uselistorder label %dec_label_pc_15fd.dec_label_pc_15fd_crit_edge, { 1, 0 }
  uselistorder label %dec_label_pc_157a.dec_label_pc_157a_crit_edge, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1794:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !157

; uselistorder directives
  uselistorder i32 1, { 1, 24, 23, 9, 8, 7, 6, 5, 4, 3, 2, 12, 11, 10, 15, 14, 13, 18, 17, 16, 21, 20, 19, 0, 25, 22 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4565}
!27 = !{i64 4578}
!28 = !{i64 4581}
!29 = !{i64 4603}
!30 = !{i64 4612}
!31 = !{i64 4616}
!32 = !{i64 4619}
!33 = !{i64 4626}
!34 = !{i64 4638}
!35 = !{i64 4641}
!36 = !{i64 4654}
!37 = !{i64 4657}
!38 = !{i64 4659}
!39 = !{i64 4698}
!40 = !{i64 4700}
!41 = !{i64 4710}
!42 = !{i64 4724}
!43 = !{i64 4574}
!44 = !{i64 4738}
!45 = !{i64 4550}
!46 = !{i64 4562}
!47 = !{i64 4600}
!48 = !{i64 4747}
!49 = !{i64 4748}
!50 = !{i64 4824}
!51 = !{i64 4837}
!52 = !{i64 4840}
!53 = !{i64 4862}
!54 = !{i64 4871}
!55 = !{i64 4875}
!56 = !{i64 4878}
!57 = !{i64 4900}
!58 = !{i64 4913}
!59 = !{i64 4916}
!60 = !{i64 4918}
!61 = !{i64 4957}
!62 = !{i64 4959}
!63 = !{i64 4969}
!64 = !{i64 4983}
!65 = !{i64 4833}
!66 = !{i64 4997}
!67 = !{i64 4809}
!68 = !{i64 4821}
!69 = !{i64 4859}
!70 = !{i64 4897}
!71 = !{i64 5006}
!72 = !{i64 5007}
!73 = !{i64 5083}
!74 = !{i64 5096}
!75 = !{i64 5099}
!76 = !{i64 5121}
!77 = !{i64 5130}
!78 = !{i64 5134}
!79 = !{i64 5137}
!80 = !{i64 5159}
!81 = !{i64 5172}
!82 = !{i64 5175}
!83 = !{i64 5215}
!84 = !{i64 5217}
!85 = !{i64 5227}
!86 = !{i64 5241}
!87 = !{i64 5092}
!88 = !{i64 5255}
!89 = !{i64 5068}
!90 = !{i64 5080}
!91 = !{i64 5118}
!92 = !{i64 5156}
!93 = !{i64 5264}
!94 = !{i64 5265}
!95 = !{i64 5328}
!96 = !{i64 5337}
!97 = !{i64 5341}
!98 = !{i64 5365}
!99 = !{i64 5378}
!100 = !{i64 5381}
!101 = !{i64 5383}
!102 = !{i64 5393}
!103 = !{i64 5403}
!104 = !{i64 5374}
!105 = !{i64 5413}
!106 = !{i64 5313}
!107 = !{i64 5325}
!108 = !{i64 5362}
!109 = !{i64 5418}
!110 = !{i64 5419}
!111 = !{i64 5437}
!112 = !{i64 5460}
!113 = !{i64 5472}
!114 = !{i64 5481}
!115 = !{i64 5486}
!116 = !{i64 5541}
!117 = !{i64 5527}
!118 = !{i64 5531}
!119 = !{i64 5551}
!120 = !{i64 5561}
!121 = !{i64 5568}
!122 = !{i64 5591}
!123 = !{i64 5603}
!124 = !{i64 5612}
!125 = !{i64 5617}
!126 = !{i64 5677}
!127 = !{i64 5667}
!128 = !{i64 5671}
!129 = !{i64 5687}
!130 = !{i64 5697}
!131 = !{i64 5704}
!132 = !{i64 5727}
!133 = !{i64 5739}
!134 = !{i64 5748}
!135 = !{i64 5753}
!136 = !{i64 5801}
!137 = !{i64 5794}
!138 = !{i64 5798}
!139 = !{i64 5815}
!140 = !{i64 5825}
!141 = !{i64 5845}
!142 = !{i64 5868}
!143 = !{i64 5891}
!144 = !{i64 5910}
!145 = !{i64 5953}
!146 = !{i64 5962}
!147 = !{i64 5966}
!148 = !{i64 5969}
!149 = !{i64 5971}
!150 = !{i64 5988}
!151 = !{i64 6001}
!152 = !{i64 6008}
!153 = !{i64 6021}
!154 = !{i64 5938}
!155 = !{i64 5950}
!156 = !{i64 6033}
!157 = !{i64 6048}
