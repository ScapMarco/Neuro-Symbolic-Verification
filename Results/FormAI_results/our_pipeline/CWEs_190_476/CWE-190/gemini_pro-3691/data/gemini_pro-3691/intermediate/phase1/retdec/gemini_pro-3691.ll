source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2080 = local_unnamed_addr constant i64 4746794007244308480
@global_var_2088 = local_unnamed_addr constant i64 4598175219545276416
@global_var_2090 = local_unnamed_addr constant i64 4602678819172646912
@global_var_2098 = local_unnamed_addr constant i64 4604930618986332160
@global_var_20a0 = local_unnamed_addr constant i64 4562254508917369340
@global_var_2008 = constant [51 x i8] c"Enter the length of the sequence to be generated: \00"
@global_var_203b = constant [3 x i8] c"%d\00"
@global_var_203e = constant [23 x i8] c"Original sequence: %s\0A\00"
@global_var_2058 = constant [37 x i8] c"Sequence with sequencing errors: %s\0A\00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_10e0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64* @function_1130(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5408, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @random_nucleotide() local_unnamed_addr {
dec_label_pc_1249:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %1 = load i128, i128* %0
  %stack_var_-8 = alloca i64, align 8
  %2 = call i32 @rand(), !insn.addr !32
  %3 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !33
  %4 = call i128 @__asm_cvtsi2sd(i32 %2), !insn.addr !34
  %5 = call i128 @__asm_movsd(i64 4746794007244308480), !insn.addr !35
  %6 = call i128 @__asm_divsd(i128 %4, i128 %5), !insn.addr !36
  %7 = call i64 @__asm_movsd.1(i128 %6), !insn.addr !37
  %8 = sext i64 %7 to i128, !insn.addr !37
  %9 = call i128 @__asm_movsd(i64 4598175219545276416), !insn.addr !38
  call void @__asm_comisd(i128 %9, i128 %8), !insn.addr !39
  %10 = icmp ugt i64* %stack_var_-8, inttoptr (i64 16 to i64*)
  store i64 65, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %10, label %dec_label_pc_12ba, label %dec_label_pc_1289, !insn.addr !40

dec_label_pc_1289:                                ; preds = %dec_label_pc_1249
  %11 = call i128 @__asm_movsd(i64 4602678819172646912), !insn.addr !41
  call void @__asm_comisd(i128 %11, i128 %8), !insn.addr !42
  %12 = call i128 @__asm_movsd(i64 4604930618986332160), !insn.addr !43
  call void @__asm_comisd(i128 %12, i128 %8), !insn.addr !44
  store i64 84, i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_12ba, !insn.addr !45

dec_label_pc_12ba:                                ; preds = %dec_label_pc_1249, %dec_label_pc_1289
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_12ba, { 1, 0 }
}

define i64 @random_sequence(i64 %arg1) local_unnamed_addr {
dec_label_pc_12bc:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !47
  %0 = trunc i64 %arg1 to i32, !insn.addr !48
  %1 = add i32 %0, 1, !insn.addr !49
  %2 = call i64* @malloc(i32 %1), !insn.addr !50
  %3 = ptrtoint i64* %2 to i64, !insn.addr !50
  %4 = icmp sgt i32 %0, 0, !insn.addr !51
  br i1 %4, label %dec_label_pc_12e9.preheader, label %dec_label_pc_130f, !insn.addr !51

dec_label_pc_12e9.preheader:                      ; preds = %dec_label_pc_12bc
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12e9

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12e9.preheader, %dec_label_pc_12e9
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %indvars.iv.reload, %3, !insn.addr !52
  %6 = call i64 @random_nucleotide(), !insn.addr !53
  %7 = trunc i64 %6 to i8, !insn.addr !54
  %8 = inttoptr i64 %5 to i8*, !insn.addr !54
  store i8 %7, i8* %8, align 1, !insn.addr !54
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !51
  br i1 %exitcond, label %dec_label_pc_130f, label %dec_label_pc_12e9, !insn.addr !51

dec_label_pc_130f:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_12bc
  %sext = mul i64 %arg1, 4294967296
  %9 = ashr exact i64 %sext, 32, !insn.addr !55
  %10 = add i64 %9, %3, !insn.addr !56
  %11 = inttoptr i64 %10 to i8*, !insn.addr !57
  store i8 0, i8* %11, align 1, !insn.addr !57
  ret i64 %3, !insn.addr !58

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_12e9, { 1, 0 }
}

define i64 @introduce_errors(i64 %arg1) local_unnamed_addr {
dec_label_pc_1329:
  %stack_var_-56.1.lcssa3738.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-80.3.lcssa39.reg2mem = alloca i32, !insn.addr !59
  %xmm0.25.reg2mem = alloca i128, !insn.addr !59
  %indvars.iv.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-80.2.reg2mem = alloca i32, !insn.addr !59
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-80.310.reg2mem = alloca i32, !insn.addr !59
  %xmm0.112.reg2mem = alloca i128, !insn.addr !59
  %storemerge113.reg2mem = alloca i32, !insn.addr !59
  %indvars.iv28.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-56.0.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-80.0.reg2mem = alloca i32, !insn.addr !59
  %indvars.iv33.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-80.117.reg2mem = alloca i32, !insn.addr !59
  %stack_var_-56.119.reg2mem = alloca i64, !insn.addr !59
  %xmm0.020.reg2mem = alloca i128, !insn.addr !59
  %indvars.iv35.reg2mem = alloca i64, !insn.addr !59
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !60
  %1 = call i32 @strlen(i8* %0), !insn.addr !60
  %2 = add i32 %1, 1, !insn.addr !61
  %3 = call i64* @malloc(i32 %2), !insn.addr !62
  %4 = ptrtoint i64* %3 to i64, !insn.addr !62
  %5 = bitcast i64* %3 to i8*, !insn.addr !63
  %6 = call i8* @strcpy(i8* %5, i8* %0), !insn.addr !63
  %7 = icmp sgt i32 %1, 0, !insn.addr !64
  store i64 0, i64* %indvars.iv35.reg2mem, !insn.addr !64
  store i64 %4, i64* %stack_var_-56.119.reg2mem, !insn.addr !64
  store i32 %1, i32* %stack_var_-80.117.reg2mem, !insn.addr !64
  store i32 %1, i32* %stack_var_-80.3.lcssa39.reg2mem, !insn.addr !64
  store i64 %4, i64* %stack_var_-56.1.lcssa3738.reg2mem, !insn.addr !64
  br i1 %7, label %dec_label_pc_137c, label %dec_label_pc_1506, !insn.addr !64

dec_label_pc_137c:                                ; preds = %dec_label_pc_1329, %dec_label_pc_141a
  %stack_var_-80.117.reload = load i32, i32* %stack_var_-80.117.reg2mem
  %stack_var_-56.119.reload = load i64, i64* %stack_var_-56.119.reg2mem
  %xmm0.020.reload = load i128, i128* %xmm0.020.reg2mem
  %indvars.iv35.reload = load i64, i64* %indvars.iv35.reg2mem
  %8 = zext i32 %stack_var_-80.117.reload to i64
  %9 = icmp ult i64 %indvars.iv35.reload, %8, !insn.addr !65
  %10 = call i32 @rand(), !insn.addr !66
  %11 = call i128 @__asm_pxor(i128 %xmm0.020.reload, i128 %xmm0.020.reload), !insn.addr !67
  %12 = call i128 @__asm_cvtsi2sd(i32 %10), !insn.addr !68
  %13 = call i128 @__asm_movsd(i64 4746794007244308480), !insn.addr !69
  %14 = call i128 @__asm_divsd(i128 %12, i128 %13), !insn.addr !70
  %15 = call i64 @__asm_movsd.1(i128 %14), !insn.addr !71
  %16 = call i128 @__asm_movsd(i64 4562254508917369340), !insn.addr !72
  %17 = sext i64 %15 to i128, !insn.addr !73
  call void @__asm_comisd(i128 %16, i128 %17), !insn.addr !73
  store i32 %stack_var_-80.117.reload, i32* %stack_var_-80.0.reg2mem, !insn.addr !74
  store i64 %stack_var_-56.119.reload, i64* %stack_var_-56.0.reg2mem, !insn.addr !74
  br i1 %9, label %dec_label_pc_141a, label %dec_label_pc_13a9, !insn.addr !74

dec_label_pc_13a9:                                ; preds = %dec_label_pc_137c
  %18 = add i32 %stack_var_-80.117.reload, 2, !insn.addr !75
  %19 = inttoptr i64 %stack_var_-56.119.reload to i64*, !insn.addr !76
  %20 = call i64* @realloc(i64* %19, i32 %18), !insn.addr !76
  %21 = ptrtoint i64* %20 to i64, !insn.addr !76
  %22 = sext i32 %stack_var_-80.117.reload to i64
  %23 = icmp slt i64 %indvars.iv35.reload, %22, !insn.addr !77
  store i64 %22, i64* %indvars.iv33.reg2mem, !insn.addr !77
  br i1 %23, label %dec_label_pc_13cd, label %dec_label_pc_13fc, !insn.addr !77

dec_label_pc_13cd:                                ; preds = %dec_label_pc_13a9, %dec_label_pc_13cd
  %indvars.iv33.reload = load i64, i64* %indvars.iv33.reg2mem
  %24 = add i64 %indvars.iv33.reload, %21
  %25 = add i64 %24, 1, !insn.addr !78
  %26 = inttoptr i64 %24 to i8*, !insn.addr !79
  %27 = load i8, i8* %26, align 1, !insn.addr !79
  %28 = inttoptr i64 %25 to i8*, !insn.addr !80
  store i8 %27, i8* %28, align 1, !insn.addr !80
  %indvars.iv.next34 = add nsw i64 %indvars.iv33.reload, -1
  %29 = icmp sgt i64 %indvars.iv.next34, %indvars.iv35.reload, !insn.addr !77
  store i64 %indvars.iv.next34, i64* %indvars.iv33.reg2mem, !insn.addr !77
  br i1 %29, label %dec_label_pc_13cd, label %dec_label_pc_13fc, !insn.addr !77

dec_label_pc_13fc:                                ; preds = %dec_label_pc_13cd, %dec_label_pc_13a9
  %30 = add i64 %indvars.iv35.reload, %21, !insn.addr !81
  %31 = call i64 @random_nucleotide(), !insn.addr !82
  %32 = trunc i64 %31 to i8, !insn.addr !83
  %33 = inttoptr i64 %30 to i8*, !insn.addr !83
  store i8 %32, i8* %33, align 1, !insn.addr !83
  %34 = add i32 %stack_var_-80.117.reload, 1, !insn.addr !84
  store i32 %34, i32* %stack_var_-80.0.reg2mem, !insn.addr !84
  store i64 %21, i64* %stack_var_-56.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_141a, !insn.addr !84

dec_label_pc_141a:                                ; preds = %dec_label_pc_13fc, %dec_label_pc_137c
  %stack_var_-56.0.reload = load i64, i64* %stack_var_-56.0.reg2mem
  %stack_var_-80.0.reload = load i32, i32* %stack_var_-80.0.reg2mem
  %indvars.iv.next36 = add nuw nsw i64 %indvars.iv35.reload, 1
  %35 = sext i32 %stack_var_-80.0.reload to i64
  %36 = icmp slt i64 %indvars.iv.next36, %35, !insn.addr !64
  store i64 %indvars.iv.next36, i64* %indvars.iv35.reg2mem, !insn.addr !64
  store i128 %16, i128* %xmm0.020.reg2mem, !insn.addr !64
  store i64 %stack_var_-56.0.reload, i64* %stack_var_-56.119.reg2mem, !insn.addr !64
  store i32 %stack_var_-80.0.reload, i32* %stack_var_-80.117.reg2mem, !insn.addr !64
  br i1 %36, label %dec_label_pc_137c, label %dec_label_pc_14a2.preheader, !insn.addr !64

dec_label_pc_14a2.preheader:                      ; preds = %dec_label_pc_141a
  %37 = icmp sgt i32 %stack_var_-80.0.reload, 0, !insn.addr !85
  store i64 1, i64* %indvars.iv28.reg2mem, !insn.addr !85
  store i32 0, i32* %storemerge113.reg2mem, !insn.addr !85
  store i128 %16, i128* %xmm0.112.reg2mem, !insn.addr !85
  store i32 %stack_var_-80.0.reload, i32* %stack_var_-80.310.reg2mem, !insn.addr !85
  store i32 %stack_var_-80.0.reload, i32* %stack_var_-80.3.lcssa39.reg2mem, !insn.addr !85
  store i64 %stack_var_-56.0.reload, i64* %stack_var_-56.1.lcssa3738.reg2mem, !insn.addr !85
  br i1 %37, label %dec_label_pc_1433, label %dec_label_pc_1506, !insn.addr !85

dec_label_pc_1433:                                ; preds = %dec_label_pc_14a2.preheader, %dec_label_pc_149e
  %stack_var_-80.310.reload = load i32, i32* %stack_var_-80.310.reg2mem
  %xmm0.112.reload = load i128, i128* %xmm0.112.reg2mem
  %storemerge113.reload = load i32, i32* %storemerge113.reg2mem
  %indvars.iv28.reload = load i64, i64* %indvars.iv28.reg2mem
  %38 = icmp ult i32 %storemerge113.reload, %stack_var_-80.310.reload, !insn.addr !86
  %39 = call i32 @rand(), !insn.addr !87
  %40 = call i128 @__asm_pxor(i128 %xmm0.112.reload, i128 %xmm0.112.reload), !insn.addr !88
  %41 = call i128 @__asm_cvtsi2sd(i32 %39), !insn.addr !89
  %42 = call i128 @__asm_movsd(i64 4746794007244308480), !insn.addr !90
  %43 = call i128 @__asm_divsd(i128 %41, i128 %42), !insn.addr !91
  %44 = call i64 @__asm_movsd.1(i128 %43), !insn.addr !92
  %45 = call i128 @__asm_movsd(i64 4562254508917369340), !insn.addr !93
  %46 = sext i64 %44 to i128, !insn.addr !94
  call void @__asm_comisd(i128 %45, i128 %46), !insn.addr !94
  %.pre = add nuw nsw i32 %storemerge113.reload, 1
  store i32 %stack_var_-80.310.reload, i32* %stack_var_-80.2.reg2mem, !insn.addr !95
  br i1 %38, label %dec_label_pc_149e, label %dec_label_pc_1492.preheader, !insn.addr !95

dec_label_pc_1492.preheader:                      ; preds = %dec_label_pc_1433
  %47 = icmp slt i32 %.pre, %stack_var_-80.310.reload, !insn.addr !96
  store i64 %indvars.iv28.reload, i64* %indvars.iv30.reg2mem, !insn.addr !96
  br i1 %47, label %dec_label_pc_146b, label %dec_label_pc_149a, !insn.addr !96

dec_label_pc_146b:                                ; preds = %dec_label_pc_1492.preheader, %dec_label_pc_146b
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  %48 = add i64 %indvars.iv30.reload, %stack_var_-56.0.reload
  %49 = add i64 %48, -1, !insn.addr !97
  %50 = inttoptr i64 %48 to i8*, !insn.addr !98
  %51 = load i8, i8* %50, align 1, !insn.addr !98
  %52 = inttoptr i64 %49 to i8*, !insn.addr !99
  store i8 %51, i8* %52, align 1, !insn.addr !99
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %lftr.wideiv42 = trunc i64 %indvars.iv.next31 to i32
  %exitcond43 = icmp eq i32 %stack_var_-80.310.reload, %lftr.wideiv42
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !96
  br i1 %exitcond43, label %dec_label_pc_149a, label %dec_label_pc_146b, !insn.addr !96

dec_label_pc_149a:                                ; preds = %dec_label_pc_146b, %dec_label_pc_1492.preheader
  %53 = add i32 %stack_var_-80.310.reload, -1, !insn.addr !100
  store i32 %53, i32* %stack_var_-80.2.reg2mem, !insn.addr !100
  br label %dec_label_pc_149e, !insn.addr !100

dec_label_pc_149e:                                ; preds = %dec_label_pc_1433, %dec_label_pc_149a
  %stack_var_-80.2.reload = load i32, i32* %stack_var_-80.2.reg2mem
  %54 = icmp slt i32 %.pre, %stack_var_-80.2.reload, !insn.addr !85
  %indvars.iv.next29 = add nuw nsw i64 %indvars.iv28.reload, 1
  store i64 %indvars.iv.next29, i64* %indvars.iv28.reg2mem, !insn.addr !85
  store i32 %.pre, i32* %storemerge113.reg2mem, !insn.addr !85
  store i128 %45, i128* %xmm0.112.reg2mem, !insn.addr !85
  store i32 %stack_var_-80.2.reload, i32* %stack_var_-80.310.reg2mem, !insn.addr !85
  br i1 %54, label %dec_label_pc_1433, label %dec_label_pc_14fe.preheader, !insn.addr !85

dec_label_pc_14fe.preheader:                      ; preds = %dec_label_pc_149e
  %55 = icmp sgt i32 %stack_var_-80.2.reload, 0, !insn.addr !101
  store i32 %stack_var_-80.2.reload, i32* %stack_var_-80.3.lcssa39.reg2mem, !insn.addr !101
  store i64 %stack_var_-56.0.reload, i64* %stack_var_-56.1.lcssa3738.reg2mem, !insn.addr !101
  br i1 %55, label %dec_label_pc_14fa.preheader, label %dec_label_pc_1506, !insn.addr !101

dec_label_pc_14fa.preheader:                      ; preds = %dec_label_pc_14fe.preheader
  %wide.trip.count = zext i32 %stack_var_-80.2.reload to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i128 %45, i128* %xmm0.25.reg2mem
  br label %dec_label_pc_14fa

dec_label_pc_14fa:                                ; preds = %dec_label_pc_14fa.preheader, %dec_label_pc_14fa
  %xmm0.25.reload = load i128, i128* %xmm0.25.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %56 = call i32 @rand(), !insn.addr !102
  %57 = call i128 @__asm_pxor(i128 %xmm0.25.reload, i128 %xmm0.25.reload), !insn.addr !103
  %58 = call i128 @__asm_cvtsi2sd(i32 %56), !insn.addr !104
  %59 = call i128 @__asm_movsd(i64 4746794007244308480), !insn.addr !105
  %60 = call i128 @__asm_divsd(i128 %58, i128 %59), !insn.addr !106
  %61 = call i64 @__asm_movsd.1(i128 %60), !insn.addr !107
  %62 = call i128 @__asm_movsd(i64 4562254508917369340), !insn.addr !108
  %63 = sext i64 %61 to i128, !insn.addr !109
  call void @__asm_comisd(i128 %62, i128 %63), !insn.addr !109
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !101
  store i128 %62, i128* %xmm0.25.reg2mem, !insn.addr !101
  store i32 %stack_var_-80.2.reload, i32* %stack_var_-80.3.lcssa39.reg2mem, !insn.addr !101
  store i64 %stack_var_-56.0.reload, i64* %stack_var_-56.1.lcssa3738.reg2mem, !insn.addr !101
  br i1 %exitcond, label %dec_label_pc_1506, label %dec_label_pc_14fa, !insn.addr !101

dec_label_pc_1506:                                ; preds = %dec_label_pc_14fa, %dec_label_pc_1329, %dec_label_pc_14a2.preheader, %dec_label_pc_14fe.preheader
  %stack_var_-56.1.lcssa3738.reload = load i64, i64* %stack_var_-56.1.lcssa3738.reg2mem
  %stack_var_-80.3.lcssa39.reload = load i32, i32* %stack_var_-80.3.lcssa39.reg2mem
  %64 = sext i32 %stack_var_-80.3.lcssa39.reload to i64, !insn.addr !110
  %65 = add i64 %stack_var_-56.1.lcssa3738.reload, %64, !insn.addr !111
  %66 = inttoptr i64 %65 to i8*, !insn.addr !112
  store i8 0, i8* %66, align 1, !insn.addr !112
  ret i64 %stack_var_-56.1.lcssa3738.reload, !insn.addr !113

; uselistorder directives
  uselistorder i128 %xmm0.25.reload, { 1, 0 }
  uselistorder i32 %stack_var_-80.2.reload, { 0, 3, 1, 4, 5, 2 }
  uselistorder i64 %48, { 1, 0 }
  uselistorder i64 %indvars.iv28.reload, { 1, 0 }
  uselistorder i32 %storemerge113.reload, { 1, 0 }
  uselistorder i128 %xmm0.112.reload, { 1, 0 }
  uselistorder i32 %stack_var_-80.310.reload, { 3, 4, 1, 0, 2 }
  uselistorder i32 %stack_var_-80.0.reload, { 0, 1, 3, 4, 2 }
  uselistorder i64 %stack_var_-56.0.reload, { 0, 2, 3, 1, 4 }
  uselistorder i64 %24, { 1, 0 }
  uselistorder i64 %indvars.iv35.reload, { 0, 4, 2, 3, 1 }
  uselistorder i128 %xmm0.020.reload, { 1, 0 }
  uselistorder i64 %stack_var_-56.119.reload, { 1, 0 }
  uselistorder i32 %stack_var_-80.117.reload, { 2, 3, 1, 0, 4 }
  uselistorder i64* %indvars.iv35.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm0.020.reg2mem, { 1, 0 }
  uselistorder i64* %stack_var_-56.119.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-80.117.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv33.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv28.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge113.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm0.112.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-80.310.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv30.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-80.2.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i128* %xmm0.25.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-80.3.lcssa39.reg2mem, { 0, 1, 4, 3, 2 }
  uselistorder i64* %stack_var_-56.1.lcssa3738.reg2mem, { 0, 1, 4, 3, 2 }
  uselistorder i64 ()* @random_nucleotide, { 1, 0 }
  uselistorder i64 -1, { 1, 0 }
  uselistorder i64 1, { 4, 3, 2, 0, 1, 6, 5 }
  uselistorder i64 4562254508917369340, { 2, 1, 0, 3 }
  uselistorder i64 4746794007244308480, { 2, 1, 0, 3, 4 }
  uselistorder i32 ()* @rand, { 1, 2, 3, 0, 4 }
  uselistorder i32 0, { 1, 0, 2, 3, 4 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1506, { 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_14fa, { 1, 0 }
  uselistorder label %dec_label_pc_149e, { 1, 0 }
  uselistorder label %dec_label_pc_146b, { 1, 0 }
  uselistorder label %dec_label_pc_1433, { 1, 0 }
  uselistorder label %dec_label_pc_13cd, { 1, 0 }
  uselistorder label %dec_label_pc_137c, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1520:
  %rax.0.reg2mem = alloca i64, !insn.addr !114
  %stack_var_-36 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !115
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([51 x i8], [51 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !116
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_203b, i64 0, i64 0), i64* nonnull %stack_var_-36), !insn.addr !117
  %3 = load i64, i64* %stack_var_-36, align 8, !insn.addr !118
  %4 = and i64 %3, 4294967295, !insn.addr !119
  %5 = call i64 @random_sequence(i64 %4), !insn.addr !120
  %6 = call i64 @introduce_errors(i64 %5), !insn.addr !121
  %7 = inttoptr i64 %5 to i8*, !insn.addr !122
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_203e, i64 0, i64 0), i8* %7), !insn.addr !122
  %9 = inttoptr i64 %6 to i8*, !insn.addr !123
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([37 x i8], [37 x i8]* @global_var_2058, i64 0, i64 0), i8* %9), !insn.addr !123
  %11 = inttoptr i64 %5 to i64*, !insn.addr !124
  call void @free(i64* %11), !insn.addr !124
  %12 = inttoptr i64 %6 to i64*, !insn.addr !125
  call void @free(i64* %12), !insn.addr !125
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !126
  %14 = icmp eq i64 %0, %13, !insn.addr !126
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !127
  br i1 %14, label %dec_label_pc_15ef, label %dec_label_pc_15ea, !insn.addr !127

dec_label_pc_15ea:                                ; preds = %dec_label_pc_1520
  call void @__stack_chk_fail(), !insn.addr !128
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !128
  br label %dec_label_pc_15ef, !insn.addr !128

dec_label_pc_15ef:                                ; preds = %dec_label_pc_15ea, %dec_label_pc_1520
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !129

; uselistorder directives
  uselistorder i64* %stack_var_-36, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 6, 7, 8, 9, 10, 11, 12, 13, 1, 2, 3, 15, 5, 4, 16, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !130

; uselistorder directives
  uselistorder i32 1, { 2, 25, 3, 24, 28, 29, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 30, 21, 26, 22, 0, 1, 27, 23 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i64 @__asm_movsd.1(i128) local_unnamed_addr

declare void @__asm_comisd(i128, i128) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4693}
!33 = !{i64 4698}
!34 = !{i64 4702}
!35 = !{i64 4706}
!36 = !{i64 4714}
!37 = !{i64 4718}
!38 = !{i64 4723}
!39 = !{i64 4731}
!40 = !{i64 4736}
!41 = !{i64 4745}
!42 = !{i64 4753}
!43 = !{i64 4767}
!44 = !{i64 4775}
!45 = !{i64 4789}
!46 = !{i64 4795}
!47 = !{i64 4796}
!48 = !{i64 4809}
!49 = !{i64 4815}
!50 = !{i64 4823}
!51 = !{i64 4877}
!52 = !{i64 4851}
!53 = !{i64 4860}
!54 = !{i64 4865}
!55 = !{i64 4882}
!56 = !{i64 4889}
!57 = !{i64 4892}
!58 = !{i64 4904}
!59 = !{i64 4905}
!60 = !{i64 4929}
!61 = !{i64 4940}
!62 = !{i64 4948}
!63 = !{i64 4971}
!64 = !{i64 5156}
!65 = !{i64 5153}
!66 = !{i64 4988}
!67 = !{i64 4993}
!68 = !{i64 4997}
!69 = !{i64 5001}
!70 = !{i64 5009}
!71 = !{i64 5013}
!72 = !{i64 5018}
!73 = !{i64 5026}
!74 = !{i64 5031}
!75 = !{i64 5036}
!76 = !{i64 5052}
!77 = !{i64 5114}
!78 = !{i64 5096}
!79 = !{i64 5099}
!80 = !{i64 5102}
!81 = !{i64 5126}
!82 = !{i64 5135}
!83 = !{i64 5140}
!84 = !{i64 5142}
!85 = !{i64 5288}
!86 = !{i64 5285}
!87 = !{i64 5171}
!88 = !{i64 5176}
!89 = !{i64 5180}
!90 = !{i64 5184}
!91 = !{i64 5192}
!92 = !{i64 5196}
!93 = !{i64 5201}
!94 = !{i64 5209}
!95 = !{i64 5214}
!96 = !{i64 5272}
!97 = !{i64 5254}
!98 = !{i64 5257}
!99 = !{i64 5260}
!100 = !{i64 5274}
!101 = !{i64 5380}
!102 = !{i64 5299}
!103 = !{i64 5304}
!104 = !{i64 5308}
!105 = !{i64 5312}
!106 = !{i64 5320}
!107 = !{i64 5324}
!108 = !{i64 5329}
!109 = !{i64 5337}
!110 = !{i64 5385}
!111 = !{i64 5392}
!112 = !{i64 5395}
!113 = !{i64 5407}
!114 = !{i64 5408}
!115 = !{i64 5420}
!116 = !{i64 5450}
!117 = !{i64 5477}
!118 = !{i64 5482}
!119 = !{i64 5485}
!120 = !{i64 5487}
!121 = !{i64 5503}
!122 = !{i64 5534}
!123 = !{i64 5561}
!124 = !{i64 5573}
!125 = !{i64 5585}
!126 = !{i64 5599}
!127 = !{i64 5608}
!128 = !{i64 5610}
!129 = !{i64 5616}
!130 = !{i64 5632}
