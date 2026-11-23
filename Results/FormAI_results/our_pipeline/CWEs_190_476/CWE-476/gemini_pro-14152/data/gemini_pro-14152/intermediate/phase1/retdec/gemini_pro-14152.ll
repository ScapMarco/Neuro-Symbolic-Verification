source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [13 x i8] c"To: %s <%s>\0A\00"
@global_var_2011 = constant [14 x i8] c"Subject: %s\0A\0A\00"
@global_var_201f = constant [18 x i8] c"alice@example.com\00"
@global_var_2031 = constant [6 x i8] c"Alice\00"
@global_var_2037 = constant [16 x i8] c"bob@example.com\00"
@global_var_2047 = constant [4 x i8] c"Bob\00"
@global_var_204b = constant [18 x i8] c"carol@example.com\00"
@global_var_205d = constant [6 x i8] c"Carol\00"
@global_var_2063 = constant [22 x i8] c"This is a test email.\00"
@global_var_2079 = constant [14 x i8] c"Hello, world!\00"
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

define i32 @function_10d0(i32 %c) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1100(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64* @function_1120(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i8* @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i8* @strdup(i8* %s), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5454, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @create_mailing_list() local_unnamed_addr {
dec_label_pc_1229:
  %0 = call i64* @malloc(i32 16), !insn.addr !30
  %1 = ptrtoint i64* %0 to i64, !insn.addr !30
  store i64 0, i64* %0, align 8, !insn.addr !31
  %2 = add i64 %1, 8, !insn.addr !32
  %3 = inttoptr i64 %2 to i32*, !insn.addr !32
  store i32 0, i32* %3, align 4, !insn.addr !32
  ret i64 %1, !insn.addr !33
}

define i64 @free_mailing_list(i64 %arg1) local_unnamed_addr {
dec_label_pc_125f:
  %rdi.0.lcssa.reg2mem = alloca i64, !insn.addr !34
  %rdi.01.reg2mem = alloca i64, !insn.addr !34
  %storemerge2.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem = alloca i64, !insn.addr !34
  %0 = add i64 %arg1, 8, !insn.addr !35
  %1 = inttoptr i64 %0 to i32*, !insn.addr !35
  %2 = load i32, i32* %1, align 4, !insn.addr !35
  %3 = icmp eq i32 %2, 0, !insn.addr !36
  store i64 0, i64* %.reg2mem, !insn.addr !36
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !36
  store i64 %arg1, i64* %rdi.01.reg2mem, !insn.addr !36
  store i64 %arg1, i64* %rdi.0.lcssa.reg2mem, !insn.addr !36
  br i1 %3, label %dec_label_pc_12c7, label %dec_label_pc_1278, !insn.addr !36

dec_label_pc_1278:                                ; preds = %dec_label_pc_125f, %dec_label_pc_1278
  %rdi.01.reload = load i64, i64* %rdi.01.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %4 = mul i64 %.reload, 16, !insn.addr !37
  %5 = add i64 %rdi.01.reload, %4, !insn.addr !38
  %6 = inttoptr i64 %5 to i64*, !insn.addr !39
  %7 = load i64, i64* %6, align 8, !insn.addr !39
  %8 = inttoptr i64 %7 to i64*, !insn.addr !40
  call void @free(i64* %8), !insn.addr !40
  %9 = or i64 %4, 8, !insn.addr !41
  %10 = add i64 %7, %9, !insn.addr !42
  %11 = inttoptr i64 %10 to i64*, !insn.addr !42
  %12 = load i64, i64* %11, align 8, !insn.addr !42
  %13 = inttoptr i64 %12 to i64*, !insn.addr !43
  call void @free(i64* %13), !insn.addr !43
  %14 = add i32 %storemerge2.reload, 1, !insn.addr !44
  %15 = load i32, i32* %1, align 4, !insn.addr !35
  %16 = zext i32 %15 to i64, !insn.addr !35
  %17 = sext i32 %14 to i64, !insn.addr !36
  %18 = icmp slt i64 %17, %16, !insn.addr !36
  store i64 %17, i64* %.reg2mem, !insn.addr !36
  store i32 %14, i32* %storemerge2.reg2mem, !insn.addr !36
  store i64 %12, i64* %rdi.01.reg2mem, !insn.addr !36
  store i64 %12, i64* %rdi.0.lcssa.reg2mem, !insn.addr !36
  br i1 %18, label %dec_label_pc_1278, label %dec_label_pc_12c7, !insn.addr !36

dec_label_pc_12c7:                                ; preds = %dec_label_pc_1278, %dec_label_pc_125f
  %rdi.0.lcssa.reload = load i64, i64* %rdi.0.lcssa.reg2mem
  %19 = inttoptr i64 %rdi.0.lcssa.reload to i64*, !insn.addr !45
  call void @free(i64* %19), !insn.addr !45
  %20 = inttoptr i64 %arg1 to i64*, !insn.addr !46
  call void @free(i64* %20), !insn.addr !46
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !47

; uselistorder directives
  uselistorder i32* %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.01.reg2mem, { 2, 0, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder i64 %arg1, { 2, 0, 1, 3 }
  uselistorder label %dec_label_pc_1278, { 1, 0 }
}

define i64 @add_subscriber(i64 %arg1, i64 %arg2, i8* %arg3) local_unnamed_addr {
dec_label_pc_12e5:
  %0 = add i64 %arg1, 8, !insn.addr !48
  %1 = inttoptr i64 %0 to i32*, !insn.addr !48
  %2 = load i32, i32* %1, align 4, !insn.addr !48
  %3 = mul i32 %2, 16, !insn.addr !49
  %4 = add i32 %3, 16, !insn.addr !50
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !51
  %6 = call i64* @realloc(i64* %5, i32 %4), !insn.addr !51
  %7 = ptrtoint i64* %6 to i64, !insn.addr !51
  store i64 %7, i64* %5, align 8, !insn.addr !52
  %8 = load i32, i32* %1, align 4, !insn.addr !53
  %9 = sext i32 %8 to i64, !insn.addr !54
  %10 = mul i64 %9, 16, !insn.addr !55
  %11 = add i64 %10, %arg1, !insn.addr !56
  %12 = inttoptr i64 %arg2 to i8*, !insn.addr !57
  %13 = call i8* @strdup(i8* %12), !insn.addr !57
  %14 = ptrtoint i8* %13 to i64, !insn.addr !57
  %15 = inttoptr i64 %11 to i64*, !insn.addr !58
  store i64 %14, i64* %15, align 8, !insn.addr !58
  %16 = load i32, i32* %1, align 4, !insn.addr !59
  %17 = sext i32 %16 to i64, !insn.addr !60
  %18 = mul i64 %17, 16, !insn.addr !61
  %19 = call i8* @strdup(i8* %arg3), !insn.addr !62
  %20 = ptrtoint i8* %19 to i64, !insn.addr !62
  %21 = add i64 %arg2, 8, !insn.addr !63
  %22 = add i64 %21, %18, !insn.addr !64
  %23 = inttoptr i64 %22 to i64*, !insn.addr !64
  store i64 %20, i64* %23, align 8, !insn.addr !64
  %24 = load i32, i32* %1, align 4, !insn.addr !65
  %25 = add i32 %24, 1, !insn.addr !66
  store i32 %25, i32* %1, align 4, !insn.addr !67
  ret i64 %arg1, !insn.addr !68

; uselistorder directives
  uselistorder i8* (i8*)* @strdup, { 1, 0, 2 }
  uselistorder i32 16, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0, 2, 3 }
}

define i64 @remove_subscriber(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1391:
  %rax.0.reg2mem = alloca i64, !insn.addr !69
  %.lcssa.reg2mem = alloca i32, !insn.addr !69
  %storemerge10.reg2mem = alloca i32, !insn.addr !69
  %.reg2mem35 = alloca i64, !insn.addr !69
  %rdi.011.reg2mem = alloca i64, !insn.addr !69
  %storemerge112.reg2mem = alloca i32, !insn.addr !69
  %.reg2mem = alloca i64, !insn.addr !69
  %0 = add i64 %arg1, 8, !insn.addr !70
  %1 = inttoptr i64 %0 to i32*, !insn.addr !70
  %2 = load i32, i32* %1, align 4, !insn.addr !70
  %3 = icmp eq i32 %2, 0, !insn.addr !71
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !71
  br i1 %3, label %dec_label_pc_149b, label %dec_label_pc_13b1.lr.ph, !insn.addr !71

dec_label_pc_13b1.lr.ph:                          ; preds = %dec_label_pc_1391
  %4 = inttoptr i64 %arg2 to i8*, !insn.addr !72
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge112.reg2mem
  store i64 %arg1, i64* %rdi.011.reg2mem
  br label %dec_label_pc_13b1

dec_label_pc_13b1:                                ; preds = %dec_label_pc_13b1.lr.ph, %dec_label_pc_1486
  %rdi.011.reload = load i64, i64* %rdi.011.reg2mem
  %storemerge112.reload = load i32, i32* %storemerge112.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %5 = mul i64 %.reload, 16, !insn.addr !73
  %6 = add i64 %rdi.011.reload, %5, !insn.addr !74
  %7 = inttoptr i64 %6 to i64*, !insn.addr !75
  %8 = load i64, i64* %7, align 8, !insn.addr !75
  %9 = inttoptr i64 %8 to i8*, !insn.addr !72
  %10 = call i32 @strcmp(i8* %9, i8* %4), !insn.addr !72
  %11 = icmp eq i32 %10, 0, !insn.addr !76
  %12 = icmp eq i1 %11, false, !insn.addr !77
  br i1 %12, label %dec_label_pc_1486, label %dec_label_pc_13df, !insn.addr !77

dec_label_pc_13df:                                ; preds = %dec_label_pc_13b1
  %13 = add i64 %8, %5, !insn.addr !78
  %14 = inttoptr i64 %13 to i64*, !insn.addr !79
  %15 = load i64, i64* %14, align 8, !insn.addr !79
  %16 = inttoptr i64 %15 to i64*, !insn.addr !80
  call void @free(i64* %16), !insn.addr !80
  %17 = or i64 %5, 8, !insn.addr !81
  %18 = add i64 %15, %17, !insn.addr !82
  %19 = inttoptr i64 %18 to i64*, !insn.addr !82
  %20 = load i64, i64* %19, align 8, !insn.addr !82
  %21 = inttoptr i64 %20 to i64*, !insn.addr !83
  call void @free(i64* %21), !insn.addr !83
  %storemerge9 = add i32 %storemerge112.reload, 1
  %22 = load i32, i32* %1, align 4, !insn.addr !84
  %23 = zext i32 %22 to i64, !insn.addr !84
  %24 = sext i32 %storemerge9 to i64, !insn.addr !85
  %25 = icmp slt i64 %24, %23, !insn.addr !85
  store i64 %24, i64* %.reg2mem35, !insn.addr !85
  store i32 %storemerge9, i32* %storemerge10.reg2mem, !insn.addr !85
  store i32 %22, i32* %.lcssa.reg2mem, !insn.addr !85
  br i1 %25, label %dec_label_pc_1429, label %dec_label_pc_1473, !insn.addr !85

dec_label_pc_1429:                                ; preds = %dec_label_pc_13df, %dec_label_pc_1429
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  %.reload36 = load i64, i64* %.reg2mem35
  %26 = mul i64 %.reload36, 16, !insn.addr !86
  %27 = add i64 %26, %20
  %28 = add i64 %27, -16, !insn.addr !87
  %29 = inttoptr i64 %27 to i64*, !insn.addr !88
  %30 = load i64, i64* %29, align 8, !insn.addr !88
  %31 = add i64 %27, 8, !insn.addr !89
  %32 = inttoptr i64 %31 to i64*, !insn.addr !89
  %33 = load i64, i64* %32, align 8, !insn.addr !89
  %34 = inttoptr i64 %28 to i64*, !insn.addr !90
  store i64 %30, i64* %34, align 8, !insn.addr !90
  %35 = add i64 %27, -8, !insn.addr !91
  %36 = inttoptr i64 %35 to i64*, !insn.addr !91
  store i64 %33, i64* %36, align 8, !insn.addr !91
  %storemerge = add i32 %storemerge10.reload, 1
  %37 = load i32, i32* %1, align 4, !insn.addr !84
  %38 = zext i32 %37 to i64, !insn.addr !84
  %39 = sext i32 %storemerge to i64, !insn.addr !85
  %40 = icmp slt i64 %39, %38, !insn.addr !85
  store i64 %39, i64* %.reg2mem35, !insn.addr !85
  store i32 %storemerge, i32* %storemerge10.reg2mem, !insn.addr !85
  store i32 %37, i32* %.lcssa.reg2mem, !insn.addr !85
  br i1 %40, label %dec_label_pc_1429, label %dec_label_pc_1473, !insn.addr !85

dec_label_pc_1473:                                ; preds = %dec_label_pc_1429, %dec_label_pc_13df
  %.lcssa.reload = load i32, i32* %.lcssa.reg2mem
  %41 = add i32 %.lcssa.reload, -1, !insn.addr !92
  store i32 %41, i32* %1, align 4, !insn.addr !93
  store i64 %arg1, i64* %rax.0.reg2mem, !insn.addr !94
  br label %dec_label_pc_149b, !insn.addr !94

dec_label_pc_1486:                                ; preds = %dec_label_pc_13b1
  %42 = add i32 %storemerge112.reload, 1, !insn.addr !95
  %43 = load i32, i32* %1, align 4, !insn.addr !70
  %44 = zext i32 %43 to i64, !insn.addr !70
  %45 = sext i32 %42 to i64, !insn.addr !71
  %46 = icmp slt i64 %45, %44, !insn.addr !71
  store i64 %45, i64* %.reg2mem, !insn.addr !71
  store i32 %42, i32* %storemerge112.reg2mem, !insn.addr !71
  store i64 %8, i64* %rdi.011.reg2mem, !insn.addr !71
  store i64 %44, i64* %rax.0.reg2mem, !insn.addr !71
  br i1 %46, label %dec_label_pc_13b1, label %dec_label_pc_149b, !insn.addr !71

dec_label_pc_149b:                                ; preds = %dec_label_pc_1486, %dec_label_pc_1391, %dec_label_pc_1473
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !96

; uselistorder directives
  uselistorder i64 %27, { 1, 3, 2, 0 }
  uselistorder i64 %5, { 1, 2, 0 }
  uselistorder i32* %1, { 4, 1, 0, 2, 3 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge112.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdi.011.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem35, { 2, 0, 1 }
  uselistorder i32* %storemerge10.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 3, 2 }
  uselistorder void (i64*)* @free, { 5, 4, 1, 0, 3, 2, 6 }
  uselistorder label %dec_label_pc_149b, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1429, { 1, 0 }
  uselistorder label %dec_label_pc_13b1, { 1, 0 }
}

define i64 @send_email(i64 %arg1, i64 %arg2, i8* %arg3) local_unnamed_addr {
dec_label_pc_149e:
  %.lcssa.reg2mem = alloca i64, !insn.addr !97
  %rdi.02.reg2mem = alloca i64, !insn.addr !97
  %storemerge3.reg2mem = alloca i32, !insn.addr !97
  %.reg2mem = alloca i64, !insn.addr !97
  %0 = add i64 %arg1, 8, !insn.addr !98
  %1 = inttoptr i64 %0 to i32*, !insn.addr !98
  %2 = load i32, i32* %1, align 4, !insn.addr !98
  %3 = icmp eq i32 %2, 0, !insn.addr !99
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !99
  br i1 %3, label %dec_label_pc_154a, label %dec_label_pc_14bf.lr.ph, !insn.addr !99

dec_label_pc_14bf.lr.ph:                          ; preds = %dec_label_pc_149e
  %4 = inttoptr i64 %arg2 to i8*
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge3.reg2mem
  store i64 %arg1, i64* %rdi.02.reg2mem
  br label %dec_label_pc_14bf

dec_label_pc_14bf:                                ; preds = %dec_label_pc_14bf.lr.ph, %dec_label_pc_14bf
  %rdi.02.reload = load i64, i64* %rdi.02.reg2mem
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %5 = mul i64 %.reload, 16, !insn.addr !100
  %6 = add i64 %rdi.02.reload, %5, !insn.addr !101
  %7 = add i64 %6, 8, !insn.addr !102
  %8 = inttoptr i64 %7 to i64*, !insn.addr !102
  %9 = load i64, i64* %8, align 8, !insn.addr !102
  %10 = inttoptr i64 %6 to i64*, !insn.addr !103
  %11 = load i64, i64* %10, align 8, !insn.addr !103
  %12 = inttoptr i64 %11 to i8*, !insn.addr !104
  %13 = inttoptr i64 %9 to i8*, !insn.addr !104
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0), i8* %12, i8* %13), !insn.addr !104
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2011, i64 0, i64 0), i8* %4), !insn.addr !105
  %16 = call i32 @puts(i8* %arg3), !insn.addr !106
  %17 = call i32 @putchar(i32 10), !insn.addr !107
  %18 = add i32 %storemerge3.reload, 1, !insn.addr !108
  %19 = load i32, i32* %1, align 4, !insn.addr !98
  %20 = zext i32 %19 to i64, !insn.addr !98
  %21 = sext i32 %18 to i64, !insn.addr !99
  %22 = icmp slt i64 %21, %20, !insn.addr !99
  store i64 %21, i64* %.reg2mem, !insn.addr !99
  store i32 %18, i32* %storemerge3.reg2mem, !insn.addr !99
  store i64 10, i64* %rdi.02.reg2mem, !insn.addr !99
  store i64 %20, i64* %.lcssa.reg2mem, !insn.addr !99
  br i1 %22, label %dec_label_pc_14bf, label %dec_label_pc_154a, !insn.addr !99

dec_label_pc_154a:                                ; preds = %dec_label_pc_14bf, %dec_label_pc_149e
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !109

; uselistorder directives
  uselistorder i32* %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdi.02.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 0, { 0, 3, 6, 1, 4, 2, 5, 7 }
  uselistorder i64 8, { 3, 4, 5, 0, 6, 2, 7, 1, 8, 9 }
  uselistorder label %dec_label_pc_14bf, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_154e:
  %0 = call i64 @create_mailing_list(), !insn.addr !110
  %1 = call i64 @add_subscriber(i64 %0, i64 ptrtoint ([6 x i8]* @global_var_2031 to i64), i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_201f, i64 0, i64 0)), !insn.addr !111
  %2 = call i64 @add_subscriber(i64 %0, i64 ptrtoint ([4 x i8]* @global_var_2047 to i64), i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2037, i64 0, i64 0)), !insn.addr !112
  %3 = call i64 @add_subscriber(i64 %0, i64 ptrtoint ([6 x i8]* @global_var_205d to i64), i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_204b, i64 0, i64 0)), !insn.addr !113
  %4 = call i64 @send_email(i64 %0, i64 ptrtoint ([14 x i8]* @global_var_2079 to i64), i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2063, i64 0, i64 0)), !insn.addr !114
  %5 = call i64 @remove_subscriber(i64 %0, i64 ptrtoint ([6 x i8]* @global_var_2031 to i64)), !insn.addr !115
  %6 = call i64 @free_mailing_list(i64 %0), !insn.addr !116
  ret i64 0, !insn.addr !117

; uselistorder directives
  uselistorder i64 (i64, i64, i8*)* @add_subscriber, { 2, 1, 0 }
  uselistorder i64 0, { 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 1, 0, 3, 2, 4, 21, 22, 7, 5, 23, 20 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1608:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !118

; uselistorder directives
  uselistorder i32 1, { 1, 22, 5, 4, 3, 2, 23, 19, 18, 12, 11, 10, 9, 8, 7, 6, 20, 24, 16, 15, 14, 13, 0, 21, 17 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i8* @strdup(i8*) local_unnamed_addr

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
!30 = !{i64 4666}
!31 = !{i64 4679}
!32 = !{i64 4690}
!33 = !{i64 4702}
!34 = !{i64 4703}
!35 = !{i64 4799}
!36 = !{i64 4805}
!37 = !{i64 4741}
!38 = !{i64 4745}
!39 = !{i64 4748}
!40 = !{i64 4754}
!41 = !{i64 4776}
!42 = !{i64 4779}
!43 = !{i64 4786}
!44 = !{i64 4791}
!45 = !{i64 4817}
!46 = !{i64 4829}
!47 = !{i64 4836}
!48 = !{i64 4866}
!49 = !{i64 4869}
!50 = !{i64 4874}
!51 = !{i64 4894}
!52 = !{i64 4903}
!53 = !{i64 4917}
!54 = !{i64 4920}
!55 = !{i64 4922}
!56 = !{i64 4926}
!57 = !{i64 4937}
!58 = !{i64 4942}
!59 = !{i64 4956}
!60 = !{i64 4959}
!61 = !{i64 4961}
!62 = !{i64 4976}
!63 = !{i64 4965}
!64 = !{i64 4981}
!65 = !{i64 4989}
!66 = !{i64 4992}
!67 = !{i64 4999}
!68 = !{i64 5008}
!69 = !{i64 5009}
!70 = !{i64 5262}
!71 = !{i64 5268}
!72 = !{i64 5074}
!73 = !{i64 5054}
!74 = !{i64 5058}
!75 = !{i64 5061}
!76 = !{i64 5079}
!77 = !{i64 5081}
!78 = !{i64 5104}
!79 = !{i64 5107}
!80 = !{i64 5113}
!81 = !{i64 5135}
!82 = !{i64 5138}
!83 = !{i64 5145}
!84 = !{i64 5227}
!85 = !{i64 5233}
!86 = !{i64 5174}
!87 = !{i64 5202}
!88 = !{i64 5205}
!89 = !{i64 5208}
!90 = !{i64 5212}
!91 = !{i64 5215}
!92 = !{i64 5242}
!93 = !{i64 5249}
!94 = !{i64 5252}
!95 = !{i64 5254}
!96 = !{i64 5277}
!97 = !{i64 5278}
!98 = !{i64 5438}
!99 = !{i64 5444}
!100 = !{i64 5324}
!101 = !{i64 5328}
!102 = !{i64 5331}
!103 = !{i64 5355}
!104 = !{i64 5376}
!105 = !{i64 5403}
!106 = !{i64 5415}
!107 = !{i64 5425}
!108 = !{i64 5430}
!109 = !{i64 5453}
!110 = !{i64 5471}
!111 = !{i64 5504}
!112 = !{i64 5533}
!113 = !{i64 5562}
!114 = !{i64 5591}
!115 = !{i64 5613}
!116 = !{i64 5625}
!117 = !{i64 5636}
!118 = !{i64 5652}
