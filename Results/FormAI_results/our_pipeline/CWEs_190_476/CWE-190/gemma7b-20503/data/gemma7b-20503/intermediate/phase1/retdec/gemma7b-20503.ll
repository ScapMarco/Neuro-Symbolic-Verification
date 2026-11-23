source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [26 x i8] c"Enter the medicine name: \00"
@global_var_201e = constant [3 x i8] c"%s\00"
@global_var_2021 = constant [21 x i8] c"Enter the quantity: \00"
@global_var_2036 = constant [3 x i8] c"%d\00"
@global_var_2039 = constant [18 x i8] c"Enter the price: \00"
@global_var_204b = constant [3 x i8] c"%f\00"
@global_var_204e = constant [24 x i8] c"Enter the description: \00"
@global_var_2066 = constant [10 x i8] c"Name: %s\0A\00"
@global_var_2070 = constant [14 x i8] c"Quantity: %d\0A\00"
@global_var_207e = constant [13 x i8] c"Price: %.2f\0A\00"
@global_var_208b = constant [17 x i8] c"Description: %s\0A\00"
@global_var_209c = constant [19 x i8] c"No medicine found.\00"
@global_var_20af = constant [25 x i8] c"Enter the new quantity: \00"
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
  %0 = call i32 @puts(i8* %s), !insn.addr !8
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

define i32 @function_10f0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1100(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5699, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @add_medicine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %0 = add i64 %arg1, 52, !insn.addr !29
  %1 = inttoptr i64 %0 to i32*, !insn.addr !29
  %2 = load i32, i32* %1, align 4, !insn.addr !29
  %3 = mul i32 %2, 160
  %4 = add i32 %3, 160, !insn.addr !30
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !31
  %6 = call i64* @realloc(i64* %5, i32 %4), !insn.addr !31
  %7 = ptrtoint i64* %6 to i64, !insn.addr !31
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %9 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201e, i64 0, i64 0), i64* %6), !insn.addr !33
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2021, i64 0, i64 0)), !insn.addr !34
  %11 = add i64 %7, 52, !insn.addr !35
  %12 = inttoptr i64 %11 to i64*, !insn.addr !36
  %13 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2036, i64 0, i64 0), i64* %12), !insn.addr !36
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2039, i64 0, i64 0)), !insn.addr !37
  %15 = add i64 %7, 56, !insn.addr !38
  %16 = inttoptr i64 %15 to double*, !insn.addr !39
  %17 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204b, i64 0, i64 0), double* %16), !insn.addr !39
  %18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_204e, i64 0, i64 0)), !insn.addr !40
  %19 = add i64 %7, 60, !insn.addr !41
  %20 = inttoptr i64 %19 to i8**, !insn.addr !42
  %21 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201e, i64 0, i64 0), i8** %20), !insn.addr !42
  %22 = inttoptr i64 %11 to i32*, !insn.addr !43
  %23 = load i32, i32* %22, align 4, !insn.addr !43
  %24 = add i32 %23, 1, !insn.addr !44
  store i32 %24, i32* %22, align 4, !insn.addr !45
  ret i64 %7, !insn.addr !46
}

define i64 @search_medicine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1326:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %storemerge2.reg2mem = alloca i64, !insn.addr !47
  %1 = load i128, i128* %0
  %stack_var_-72 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !49
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201e, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !50
  %5 = icmp eq i64 %arg1, 0, !insn.addr !51
  %6 = icmp eq i1 %5, false, !insn.addr !52
  br i1 %6, label %dec_label_pc_1386.lr.ph, label %dec_label_pc_1449, !insn.addr !52

dec_label_pc_1386.lr.ph:                          ; preds = %dec_label_pc_1326
  %7 = bitcast i64* %stack_var_-72 to i8*, !insn.addr !53
  store i64 %arg1, i64* %storemerge2.reg2mem
  br label %dec_label_pc_1386

dec_label_pc_1386:                                ; preds = %dec_label_pc_1386.lr.ph, %dec_label_pc_13a7
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %8 = inttoptr i64 %storemerge2.reload to i8*
  %9 = call i32 @strcmp(i8* %8, i8* nonnull %7), !insn.addr !53
  %10 = icmp eq i32 %9, 0, !insn.addr !54
  %11 = icmp eq i1 %10, false, !insn.addr !55
  br i1 %11, label %dec_label_pc_13a7, label %dec_label_pc_13b6, !insn.addr !55

dec_label_pc_13a7:                                ; preds = %dec_label_pc_1386
  %12 = add i64 %storemerge2.reload, 160, !insn.addr !56
  %13 = icmp eq i64 %12, 0, !insn.addr !51
  %14 = icmp eq i1 %13, false, !insn.addr !52
  store i64 %12, i64* %storemerge2.reg2mem, !insn.addr !52
  br i1 %14, label %dec_label_pc_1386, label %dec_label_pc_1449, !insn.addr !52

dec_label_pc_13b6:                                ; preds = %dec_label_pc_1386
  %15 = icmp eq i64 %storemerge2.reload, 0, !insn.addr !57
  br i1 %15, label %dec_label_pc_1449, label %dec_label_pc_13c1, !insn.addr !58

dec_label_pc_13c1:                                ; preds = %dec_label_pc_13b6
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2066, i64 0, i64 0), i8* %8), !insn.addr !59
  %17 = add i64 %storemerge2.reload, 52, !insn.addr !60
  %18 = inttoptr i64 %17 to i32*, !insn.addr !60
  %19 = load i32, i32* %18, align 4, !insn.addr !60
  %20 = zext i32 %19 to i64, !insn.addr !61
  %21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2070, i64 0, i64 0), i64 %20), !insn.addr !62
  %22 = add i64 %storemerge2.reload, 56, !insn.addr !63
  %23 = inttoptr i64 %22 to i32*, !insn.addr !63
  %24 = load i32, i32* %23, align 4, !insn.addr !63
  %25 = call i128 @__asm_movss(i32 %24), !insn.addr !63
  %26 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !64
  %27 = call i128 @__asm_cvtss2sd(i128 %25), !insn.addr !65
  %28 = call i64 @__asm_movq(i128 %27), !insn.addr !66
  %29 = call i128 @__asm_movq.1(i64 %28), !insn.addr !67
  %30 = trunc i128 %29 to i64, !insn.addr !68
  %31 = bitcast i64 %30 to double, !insn.addr !68
  %32 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_207e, i64 0, i64 0), double %31), !insn.addr !68
  %33 = add i64 %storemerge2.reload, 60, !insn.addr !69
  %34 = inttoptr i64 %33 to i8*, !insn.addr !70
  %35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_208b, i64 0, i64 0), i8* %34), !insn.addr !70
  br label %dec_label_pc_1458, !insn.addr !71

dec_label_pc_1449:                                ; preds = %dec_label_pc_13a7, %dec_label_pc_1326, %dec_label_pc_13b6
  %36 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_209c, i64 0, i64 0)), !insn.addr !72
  br label %dec_label_pc_1458, !insn.addr !72

dec_label_pc_1458:                                ; preds = %dec_label_pc_1449, %dec_label_pc_13c1
  %37 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %38 = icmp eq i64 %2, %37, !insn.addr !73
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !74
  br i1 %38, label %dec_label_pc_146d, label %dec_label_pc_1468, !insn.addr !74

dec_label_pc_1468:                                ; preds = %dec_label_pc_1458
  call void @__stack_chk_fail(), !insn.addr !75
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !75
  br label %dec_label_pc_146d, !insn.addr !75

dec_label_pc_146d:                                ; preds = %dec_label_pc_1468, %dec_label_pc_1458
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !76

; uselistorder directives
  uselistorder i64 %storemerge2.reload, { 2, 3, 4, 5, 0, 1 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1449, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1386, { 1, 0 }
}

define i64 @update_medicine(i64 %arg1) local_unnamed_addr {
dec_label_pc_146f:
  %rax.0.reg2mem = alloca i64, !insn.addr !77
  %storemerge2.reg2mem = alloca i64, !insn.addr !77
  %stack_var_-92 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !78
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !79
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201e, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !80
  %3 = icmp eq i64 %arg1, 0, !insn.addr !81
  %4 = icmp eq i1 %3, false, !insn.addr !82
  br i1 %4, label %dec_label_pc_14cf.lr.ph, label %dec_label_pc_1541, !insn.addr !82

dec_label_pc_14cf.lr.ph:                          ; preds = %dec_label_pc_146f
  %5 = bitcast i64* %stack_var_-72 to i8*, !insn.addr !83
  store i64 %arg1, i64* %storemerge2.reg2mem
  br label %dec_label_pc_14cf

dec_label_pc_14cf:                                ; preds = %dec_label_pc_14cf.lr.ph, %dec_label_pc_14f0
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %6 = inttoptr i64 %storemerge2.reload to i8*, !insn.addr !83
  %7 = call i32 @strcmp(i8* %6, i8* nonnull %5), !insn.addr !83
  %8 = icmp eq i32 %7, 0, !insn.addr !84
  %9 = icmp eq i1 %8, false, !insn.addr !85
  br i1 %9, label %dec_label_pc_14f0, label %dec_label_pc_14ff, !insn.addr !85

dec_label_pc_14f0:                                ; preds = %dec_label_pc_14cf
  %10 = add i64 %storemerge2.reload, 160, !insn.addr !86
  %11 = icmp eq i64 %10, 0, !insn.addr !81
  %12 = icmp eq i1 %11, false, !insn.addr !82
  store i64 %10, i64* %storemerge2.reg2mem, !insn.addr !82
  br i1 %12, label %dec_label_pc_14cf, label %dec_label_pc_1541, !insn.addr !82

dec_label_pc_14ff:                                ; preds = %dec_label_pc_14cf
  %13 = icmp eq i64 %storemerge2.reload, 0, !insn.addr !87
  br i1 %13, label %dec_label_pc_1541, label %dec_label_pc_1506, !insn.addr !88

dec_label_pc_1506:                                ; preds = %dec_label_pc_14ff
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_20af, i64 0, i64 0)), !insn.addr !89
  %15 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2036, i64 0, i64 0), i64* nonnull %stack_var_-92), !insn.addr !90
  %16 = load i64, i64* %stack_var_-92, align 8, !insn.addr !91
  %17 = trunc i64 %16 to i32, !insn.addr !91
  %18 = add i64 %storemerge2.reload, 52, !insn.addr !92
  %19 = inttoptr i64 %18 to i32*, !insn.addr !92
  store i32 %17, i32* %19, align 4, !insn.addr !92
  br label %dec_label_pc_1550, !insn.addr !93

dec_label_pc_1541:                                ; preds = %dec_label_pc_14f0, %dec_label_pc_146f, %dec_label_pc_14ff
  %20 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_209c, i64 0, i64 0)), !insn.addr !94
  br label %dec_label_pc_1550, !insn.addr !94

dec_label_pc_1550:                                ; preds = %dec_label_pc_1541, %dec_label_pc_1506
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !95
  %22 = icmp eq i64 %0, %21, !insn.addr !95
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %22, label %dec_label_pc_1565, label %dec_label_pc_1560, !insn.addr !96

dec_label_pc_1560:                                ; preds = %dec_label_pc_1550
  call void @__stack_chk_fail(), !insn.addr !97
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !97
  br label %dec_label_pc_1565, !insn.addr !97

dec_label_pc_1565:                                ; preds = %dec_label_pc_1560, %dec_label_pc_1550
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !98

; uselistorder directives
  uselistorder i64 %storemerge2.reload, { 2, 3, 0, 1 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i64* %stack_var_-92, { 1, 0 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1541, { 2, 0, 1 }
  uselistorder label %dec_label_pc_14cf, { 1, 0 }
}

define i64 @delete_medicine(i64 %arg1) local_unnamed_addr {
dec_label_pc_1567:
  %rax.0.reg2mem = alloca i64, !insn.addr !99
  %storemerge2.reg2mem = alloca i64, !insn.addr !99
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !100
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !101
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201e, i64 0, i64 0), i64* nonnull %stack_var_-72), !insn.addr !102
  %3 = icmp eq i64 %arg1, 0, !insn.addr !103
  %4 = icmp eq i1 %3, false, !insn.addr !104
  br i1 %4, label %dec_label_pc_15c7.lr.ph, label %dec_label_pc_161d, !insn.addr !104

dec_label_pc_15c7.lr.ph:                          ; preds = %dec_label_pc_1567
  %5 = bitcast i64* %stack_var_-72 to i8*, !insn.addr !105
  store i64 %arg1, i64* %storemerge2.reg2mem
  br label %dec_label_pc_15c7

dec_label_pc_15c7:                                ; preds = %dec_label_pc_15c7.lr.ph, %dec_label_pc_15e8
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %6 = inttoptr i64 %storemerge2.reload to i8*, !insn.addr !105
  %7 = call i32 @strcmp(i8* %6, i8* nonnull %5), !insn.addr !105
  %8 = icmp eq i32 %7, 0, !insn.addr !106
  %9 = icmp eq i1 %8, false, !insn.addr !107
  br i1 %9, label %dec_label_pc_15e8, label %dec_label_pc_15f7, !insn.addr !107

dec_label_pc_15e8:                                ; preds = %dec_label_pc_15c7
  %10 = add i64 %storemerge2.reload, 160, !insn.addr !108
  %11 = icmp eq i64 %10, 0, !insn.addr !103
  %12 = icmp eq i1 %11, false, !insn.addr !104
  store i64 %10, i64* %storemerge2.reg2mem, !insn.addr !104
  br i1 %12, label %dec_label_pc_15c7, label %dec_label_pc_161d, !insn.addr !104

dec_label_pc_15f7:                                ; preds = %dec_label_pc_15c7
  %13 = icmp eq i64 %storemerge2.reload, 0, !insn.addr !109
  br i1 %13, label %dec_label_pc_161d, label %dec_label_pc_15fe, !insn.addr !110

dec_label_pc_15fe:                                ; preds = %dec_label_pc_15f7
  %14 = inttoptr i64 %storemerge2.reload to i64*, !insn.addr !111
  call void @free(i64* %14), !insn.addr !111
  %15 = add i64 %storemerge2.reload, 52, !insn.addr !112
  %16 = inttoptr i64 %15 to i32*, !insn.addr !112
  %17 = load i32, i32* %16, align 4, !insn.addr !112
  %18 = add i32 %17, -1, !insn.addr !113
  store i32 %18, i32* %16, align 4, !insn.addr !114
  br label %dec_label_pc_162c, !insn.addr !115

dec_label_pc_161d:                                ; preds = %dec_label_pc_15e8, %dec_label_pc_1567, %dec_label_pc_15f7
  %19 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_209c, i64 0, i64 0)), !insn.addr !116
  br label %dec_label_pc_162c, !insn.addr !116

dec_label_pc_162c:                                ; preds = %dec_label_pc_161d, %dec_label_pc_15fe
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !117
  %21 = icmp eq i64 %0, %20, !insn.addr !117
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !118
  br i1 %21, label %dec_label_pc_1641, label %dec_label_pc_163c, !insn.addr !118

dec_label_pc_163c:                                ; preds = %dec_label_pc_162c
  call void @__stack_chk_fail(), !insn.addr !119
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !119
  br label %dec_label_pc_1641, !insn.addr !119

dec_label_pc_1641:                                ; preds = %dec_label_pc_163c, %dec_label_pc_162c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !120

; uselistorder directives
  uselistorder i64 %storemerge2.reload, { 2, 3, 4, 0, 1 }
  uselistorder i64* %stack_var_-72, { 1, 0 }
  uselistorder i64* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 2, 0, 1, 3 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2, 3 }
  uselistorder i32 (i8*, i8*)* @strcmp, { 2, 1, 0, 3 }
  uselistorder i1 false, { 4, 3, 0, 6, 5, 1, 8, 7, 2, 9 }
  uselistorder i32 (i8*, ...)* @scanf, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
  uselistorder i32 (i8*, ...)* @printf, { 11, 10, 9, 0, 2, 1, 8, 7, 6, 5, 4, 3, 12 }
  uselistorder label %dec_label_pc_161d, { 2, 0, 1 }
  uselistorder label %dec_label_pc_15c7, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1643:
  %0 = call i64 @add_medicine(i64 0), !insn.addr !121
  %1 = call i64 @add_medicine(i64 0), !insn.addr !122
  %2 = call i64 @add_medicine(i64 0), !insn.addr !123
  %3 = call i64 @search_medicine(i64 0), !insn.addr !124
  %4 = call i64 @update_medicine(i64 0), !insn.addr !125
  %5 = call i64 @delete_medicine(i64 0), !insn.addr !126
  ret i64 0, !insn.addr !127

; uselistorder directives
  uselistorder i64 (i64)* @add_medicine, { 2, 1, 0 }
  uselistorder i64 0, { 4, 35, 36, 37, 38, 39, 40, 0, 42, 43, 6, 1, 9, 10, 44, 45, 7, 2, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 46, 47, 8, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 48, 5, 3, 49, 41 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !128

; uselistorder directives
  uselistorder i32 1, { 2, 11, 4, 3, 13, 12, 6, 5, 14, 8, 7, 0, 10, 1, 15, 9 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_movss(i32) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtss2sd(i128) local_unnamed_addr

declare i64 @__asm_movq(i128) local_unnamed_addr

declare i128 @__asm_movq.1(i64) local_unnamed_addr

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
!29 = !{i64 4637}
!30 = !{i64 4656}
!31 = !{i64 4673}
!32 = !{i64 4697}
!33 = !{i64 4724}
!34 = !{i64 4744}
!35 = !{i64 4753}
!36 = !{i64 4775}
!37 = !{i64 4795}
!38 = !{i64 4804}
!39 = !{i64 4826}
!40 = !{i64 4846}
!41 = !{i64 4855}
!42 = !{i64 4877}
!43 = !{i64 4886}
!44 = !{i64 4889}
!45 = !{i64 4896}
!46 = !{i64 4901}
!47 = !{i64 4902}
!48 = !{i64 4918}
!49 = !{i64 4948}
!50 = !{i64 4975}
!51 = !{i64 5039}
!52 = !{i64 5044}
!53 = !{i64 5012}
!54 = !{i64 5017}
!55 = !{i64 5019}
!56 = !{i64 5031}
!57 = !{i64 5046}
!58 = !{i64 5051}
!59 = !{i64 5079}
!60 = !{i64 5088}
!61 = !{i64 5091}
!62 = !{i64 5108}
!63 = !{i64 5117}
!64 = !{i64 5122}
!65 = !{i64 5126}
!66 = !{i64 5130}
!67 = !{i64 5135}
!68 = !{i64 5155}
!69 = !{i64 5164}
!70 = !{i64 5186}
!71 = !{i64 5191}
!72 = !{i64 5203}
!73 = !{i64 5213}
!74 = !{i64 5222}
!75 = !{i64 5224}
!76 = !{i64 5230}
!77 = !{i64 5231}
!78 = !{i64 5247}
!79 = !{i64 5277}
!80 = !{i64 5304}
!81 = !{i64 5368}
!82 = !{i64 5373}
!83 = !{i64 5341}
!84 = !{i64 5346}
!85 = !{i64 5348}
!86 = !{i64 5360}
!87 = !{i64 5375}
!88 = !{i64 5380}
!89 = !{i64 5397}
!90 = !{i64 5424}
!91 = !{i64 5429}
!92 = !{i64 5436}
!93 = !{i64 5439}
!94 = !{i64 5451}
!95 = !{i64 5461}
!96 = !{i64 5470}
!97 = !{i64 5472}
!98 = !{i64 5478}
!99 = !{i64 5479}
!100 = !{i64 5495}
!101 = !{i64 5525}
!102 = !{i64 5552}
!103 = !{i64 5616}
!104 = !{i64 5621}
!105 = !{i64 5589}
!106 = !{i64 5594}
!107 = !{i64 5596}
!108 = !{i64 5608}
!109 = !{i64 5623}
!110 = !{i64 5628}
!111 = !{i64 5637}
!112 = !{i64 5646}
!113 = !{i64 5649}
!114 = !{i64 5656}
!115 = !{i64 5659}
!116 = !{i64 5671}
!117 = !{i64 5681}
!118 = !{i64 5690}
!119 = !{i64 5692}
!120 = !{i64 5698}
!121 = !{i64 5726}
!122 = !{i64 5738}
!123 = !{i64 5750}
!124 = !{i64 5762}
!125 = !{i64 5774}
!126 = !{i64 5786}
!127 = !{i64 5797}
!128 = !{i64 5812}
