source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [36 x i8] c"Enter the desired password length: \00"
@global_var_202c = constant [3 x i8] c"%d\00"
@global_var_202f = constant [14 x i8] c"Password: %s\0A\00"
@global_var_203d = constant [23 x i8] c"Password strength: %d\0A\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i8* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @rand(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5305, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @check_password_strength(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %.reg2mem19 = alloca i32, !insn.addr !29
  %storemerge114.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem17 = alloca i32, !insn.addr !29
  %storemerge215.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem = alloca i32, !insn.addr !29
  %storemerge316.reg2mem = alloca i32, !insn.addr !29
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %1 = call i32 @strlen(i8* %0), !insn.addr !30
  %2 = icmp ult i32 %1, 8
  %spec.select = zext i1 %2 to i32
  %3 = call i32 @strlen(i8* %0), !insn.addr !31
  %4 = icmp eq i32 %3, 0, !insn.addr !32
  store i32 0, i32* %storemerge316.reg2mem, !insn.addr !33
  br i1 %4, label %dec_label_pc_1293, label %dec_label_pc_1247, !insn.addr !33

dec_label_pc_1247:                                ; preds = %dec_label_pc_1209, %dec_label_pc_127c
  %storemerge316.reload = load i32, i32* %storemerge316.reg2mem
  %5 = sext i32 %storemerge316.reload to i64, !insn.addr !34
  %6 = add i64 %5, %arg1, !insn.addr !35
  %7 = inttoptr i64 %6 to i8*, !insn.addr !36
  %8 = load i8, i8* %7, align 1, !insn.addr !36
  %.off12 = add i8 %8, -97
  %9 = icmp ugt i8 %.off12, 25
  store i32 %spec.select, i32* %.reg2mem, !insn.addr !37
  br i1 %9, label %dec_label_pc_127c, label %.loopexit13, !insn.addr !37

dec_label_pc_127c:                                ; preds = %dec_label_pc_1247
  %10 = add nuw i32 %storemerge316.reload, 1, !insn.addr !38
  %11 = call i32 @strlen(i8* %0), !insn.addr !31
  %12 = icmp ult i32 %10, %11, !insn.addr !32
  store i32 %10, i32* %storemerge316.reg2mem, !insn.addr !33
  br i1 %12, label %dec_label_pc_1247, label %dec_label_pc_1293, !insn.addr !33

dec_label_pc_1293:                                ; preds = %dec_label_pc_127c, %dec_label_pc_1209
  %13 = select i1 %2, i32 2, i32 1
  store i32 %13, i32* %.reg2mem
  br label %.loopexit13

.loopexit13:                                      ; preds = %dec_label_pc_1247, %dec_label_pc_1293
  %.reload = load i32, i32* %.reg2mem
  %14 = call i32 @strlen(i8* %0), !insn.addr !39
  %15 = icmp eq i32 %14, 0, !insn.addr !40
  store i32 0, i32* %storemerge215.reg2mem, !insn.addr !41
  br i1 %15, label %dec_label_pc_12f9, label %dec_label_pc_12ad, !insn.addr !41

dec_label_pc_12ad:                                ; preds = %.loopexit13, %dec_label_pc_12e2
  %storemerge215.reload = load i32, i32* %storemerge215.reg2mem
  %16 = sext i32 %storemerge215.reload to i64, !insn.addr !42
  %17 = add i64 %16, %arg1, !insn.addr !43
  %18 = inttoptr i64 %17 to i8*, !insn.addr !44
  %19 = load i8, i8* %18, align 1, !insn.addr !44
  %.off11 = add i8 %19, -65
  %20 = icmp ugt i8 %.off11, 25
  store i32 %.reload, i32* %.reg2mem17, !insn.addr !45
  br i1 %20, label %dec_label_pc_12e2, label %.loopexit, !insn.addr !45

dec_label_pc_12e2:                                ; preds = %dec_label_pc_12ad
  %21 = add nuw i32 %storemerge215.reload, 1, !insn.addr !46
  %22 = call i32 @strlen(i8* %0), !insn.addr !39
  %23 = icmp ult i32 %21, %22, !insn.addr !40
  store i32 %21, i32* %storemerge215.reg2mem, !insn.addr !41
  br i1 %23, label %dec_label_pc_12ad, label %dec_label_pc_12f9, !insn.addr !41

dec_label_pc_12f9:                                ; preds = %dec_label_pc_12e2, %.loopexit13
  %24 = add nuw nsw i32 %.reload, 1
  store i32 %24, i32* %.reg2mem17
  br label %.loopexit

.loopexit:                                        ; preds = %dec_label_pc_12ad, %dec_label_pc_12f9
  %.reload18 = load i32, i32* %.reg2mem17
  %25 = call i32 @strlen(i8* %0), !insn.addr !47
  %26 = icmp eq i32 %25, 0, !insn.addr !48
  store i32 0, i32* %storemerge114.reg2mem, !insn.addr !49
  br i1 %26, label %dec_label_pc_135f, label %dec_label_pc_1313, !insn.addr !49

dec_label_pc_1313:                                ; preds = %.loopexit, %dec_label_pc_1348
  %storemerge114.reload = load i32, i32* %storemerge114.reg2mem
  %27 = sext i32 %storemerge114.reload to i64, !insn.addr !50
  %28 = add i64 %27, %arg1, !insn.addr !51
  %29 = inttoptr i64 %28 to i8*, !insn.addr !52
  %30 = load i8, i8* %29, align 1, !insn.addr !52
  %.off = add i8 %30, -48
  %31 = icmp ugt i8 %.off, 9
  store i32 %.reload18, i32* %.reg2mem19, !insn.addr !53
  br i1 %31, label %dec_label_pc_1348, label %dec_label_pc_1401, !insn.addr !53

dec_label_pc_1348:                                ; preds = %dec_label_pc_1313
  %32 = add nuw i32 %storemerge114.reload, 1, !insn.addr !54
  %33 = call i32 @strlen(i8* %0), !insn.addr !47
  %34 = icmp ult i32 %32, %33, !insn.addr !48
  store i32 %32, i32* %storemerge114.reg2mem, !insn.addr !49
  br i1 %34, label %dec_label_pc_1313, label %dec_label_pc_135f, !insn.addr !49

dec_label_pc_135f:                                ; preds = %dec_label_pc_1348, %.loopexit
  %35 = add nsw i32 %.reload18, 1
  store i32 %35, i32* %.reg2mem19
  br label %dec_label_pc_1401

dec_label_pc_1401:                                ; preds = %dec_label_pc_1313, %dec_label_pc_135f
  %.reload20 = load i32, i32* %.reg2mem19
  %36 = call i32 @strlen(i8* %0), !insn.addr !55
  %37 = icmp eq i32 %36, 0, !insn.addr !56
  %38 = zext i1 %37 to i32
  %spec.select10 = add nsw i32 %.reload20, %38
  %39 = zext i32 %spec.select10 to i64, !insn.addr !57
  ret i64 %39, !insn.addr !58

; uselistorder directives
  uselistorder i32 %.reload18, { 1, 0 }
  uselistorder i32 %.reload, { 1, 0 }
  uselistorder i8* %0, { 3, 4, 2, 5, 1, 6, 0, 7 }
  uselistorder i32* %storemerge316.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge215.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem17, { 0, 2, 1 }
  uselistorder i32* %storemerge114.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem19, { 0, 2, 1 }
  uselistorder i8 25, { 1, 0 }
  uselistorder i32 (i8*)* @strlen, { 5, 4, 2, 3, 1, 7, 0, 6, 8 }
  uselistorder label %dec_label_pc_1401, { 1, 0 }
  uselistorder label %dec_label_pc_1313, { 1, 0 }
  uselistorder label %.loopexit, { 1, 0 }
  uselistorder label %dec_label_pc_12ad, { 1, 0 }
  uselistorder label %.loopexit13, { 1, 0 }
  uselistorder label %dec_label_pc_1247, { 1, 0 }
}

define i64 @generate_random_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_142f:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !59
  %0 = trunc i64 %arg1 to i32, !insn.addr !60
  %1 = add i32 %0, 1, !insn.addr !61
  %2 = call i64* @malloc(i32 %1), !insn.addr !62
  %3 = ptrtoint i64* %2 to i64, !insn.addr !62
  %4 = icmp sgt i32 %0, 0, !insn.addr !63
  br i1 %4, label %dec_label_pc_145b.preheader, label %dec_label_pc_14a3, !insn.addr !63

dec_label_pc_145b.preheader:                      ; preds = %dec_label_pc_142f
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_145b

dec_label_pc_145b:                                ; preds = %dec_label_pc_145b.preheader, %dec_label_pc_145b
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i32 @rand(), !insn.addr !64
  %6 = sext i32 %5 to i64, !insn.addr !65
  %7 = mul nsw i64 %6, -1370734243, !insn.addr !65
  %8 = udiv i64 %7, 4294967296, !insn.addr !66
  %9 = trunc i64 %8 to i32, !insn.addr !67
  %10 = add i32 %5, %9, !insn.addr !67
  %11 = ashr i32 %10, 6, !insn.addr !68
  %12 = ashr i32 %5, 31, !insn.addr !69
  %13 = sub nsw i32 %11, %12, !insn.addr !70
  %14 = mul i32 %13, -94
  %15 = add i32 %14, %5, !insn.addr !71
  %16 = add i64 %indvars.iv.reload, %3, !insn.addr !72
  %17 = trunc i32 %15 to i8
  %18 = add i8 %17, 33, !insn.addr !73
  %19 = inttoptr i64 %16 to i8*, !insn.addr !73
  store i8 %18, i8* %19, align 1, !insn.addr !73
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !63
  br i1 %exitcond, label %dec_label_pc_14a3, label %dec_label_pc_145b, !insn.addr !63

dec_label_pc_14a3:                                ; preds = %dec_label_pc_145b, %dec_label_pc_142f
  %sext = mul i64 %arg1, 4294967296
  %20 = ashr exact i64 %sext, 32, !insn.addr !74
  %21 = add i64 %20, %3, !insn.addr !75
  %22 = inttoptr i64 %21 to i8*, !insn.addr !76
  store i8 0, i8* %22, align 1, !insn.addr !76
  ret i64 %3, !insn.addr !77

; uselistorder directives
  uselistorder i32 %5, { 1, 2, 0, 3 }
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32 0, { 3, 7, 0, 4, 1, 5, 2, 6 }
  uselistorder label %dec_label_pc_145b, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14b9:
  %rax.0.reg2mem = alloca i64, !insn.addr !78
  %stack_var_-32 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !79
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !80
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202c, i64 0, i64 0), i64* nonnull %stack_var_-32), !insn.addr !81
  %3 = load i64, i64* %stack_var_-32, align 8, !insn.addr !82
  %4 = and i64 %3, 4294967295, !insn.addr !83
  %5 = call i64 @generate_random_password(i64 %4), !insn.addr !84
  %6 = call i64 @check_password_strength(i64 %5), !insn.addr !85
  %7 = inttoptr i64 %5 to i8*, !insn.addr !86
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_202f, i64 0, i64 0), i8* %7), !insn.addr !86
  %9 = and i64 %6, 4294967295, !insn.addr !87
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_203d, i64 0, i64 0), i64 %9), !insn.addr !88
  %11 = inttoptr i64 %5 to i64*, !insn.addr !89
  call void @free(i64* %11), !insn.addr !89
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !90
  %13 = icmp eq i64 %0, %12, !insn.addr !90
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !91
  br i1 %13, label %dec_label_pc_1579, label %dec_label_pc_1574, !insn.addr !91

dec_label_pc_1574:                                ; preds = %dec_label_pc_14b9
  call void @__stack_chk_fail(), !insn.addr !92
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !92
  br label %dec_label_pc_1579, !insn.addr !92

dec_label_pc_1579:                                ; preds = %dec_label_pc_1574, %dec_label_pc_14b9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !93

; uselistorder directives
  uselistorder i64* %stack_var_-32, { 1, 0 }
  uselistorder i64 4294967295, { 1, 2, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 2, 1, 3 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 11, 1, 13, 3, 2, 14, 12 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_157c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !94

; uselistorder directives
  uselistorder i32 1, { 1, 12, 2, 14, 3, 16, 15, 18, 17, 11, 19, 9, 8, 7, 6, 5, 4, 0, 13, 10 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4648}
!31 = !{i64 4745}
!32 = !{i64 4750}
!33 = !{i64 4753}
!34 = !{i64 4682}
!35 = !{i64 4689}
!36 = !{i64 4692}
!37 = !{i64 4697}
!38 = !{i64 4728}
!39 = !{i64 4847}
!40 = !{i64 4852}
!41 = !{i64 4855}
!42 = !{i64 4784}
!43 = !{i64 4791}
!44 = !{i64 4794}
!45 = !{i64 4799}
!46 = !{i64 4830}
!47 = !{i64 4949}
!48 = !{i64 4954}
!49 = !{i64 4957}
!50 = !{i64 4886}
!51 = !{i64 4893}
!52 = !{i64 4896}
!53 = !{i64 4901}
!54 = !{i64 4932}
!55 = !{i64 5134}
!56 = !{i64 5139}
!57 = !{i64 5158}
!58 = !{i64 5166}
!59 = !{i64 5167}
!60 = !{i64 5179}
!61 = !{i64 5185}
!62 = !{i64 5193}
!63 = !{i64 5281}
!64 = !{i64 5211}
!65 = !{i64 5219}
!66 = !{i64 5226}
!67 = !{i64 5230}
!68 = !{i64 5232}
!69 = !{i64 5237}
!70 = !{i64 5240}
!71 = !{i64 5245}
!72 = !{i64 5264}
!73 = !{i64 5269}
!74 = !{i64 5286}
!75 = !{i64 5293}
!76 = !{i64 5296}
!77 = !{i64 5304}
!78 = !{i64 5305}
!79 = !{i64 5317}
!80 = !{i64 5347}
!81 = !{i64 5374}
!82 = !{i64 5379}
!83 = !{i64 5382}
!84 = !{i64 5384}
!85 = !{i64 5400}
!86 = !{i64 5430}
!87 = !{i64 5438}
!88 = !{i64 5455}
!89 = !{i64 5467}
!90 = !{i64 5481}
!91 = !{i64 5490}
!92 = !{i64 5492}
!93 = !{i64 5498}
!94 = !{i64 5512}
