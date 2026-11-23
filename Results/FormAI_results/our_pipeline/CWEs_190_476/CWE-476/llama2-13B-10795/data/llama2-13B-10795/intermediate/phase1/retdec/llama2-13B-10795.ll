source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [3 x i8] c"%c\00"
@global_var_200b = constant [22 x i8] c"\0ARemember the cards! \00"
@global_var_2021 = constant [27 x i8] c"Correct! You won the game!\00"
@global_var_2040 = constant [38 x i8] c"Incorrect. The correct sequence was: \00"
@global_var_2066 = constant [20 x i8] c"\0AYou lost the game.\00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0
@global_var_320 = constant i32 1768697188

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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10d0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @rand(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5402, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (%_IO_FILE** @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4018, align 1, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* @global_var_4018, align 1, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @generate_memory_card(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %stack_var_-17.1.lcssa.reg2mem = alloca i8, !insn.addr !28
  %stack_var_-17.0.reg2mem = alloca i8, !insn.addr !28
  %stack_var_-17.12.reg2mem = alloca i8, !insn.addr !28
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv5.reg2mem = alloca i64, !insn.addr !28
  store i64 0, i64* %indvars.iv5.reg2mem
  br label %dec_label_pc_1205

dec_label_pc_1205:                                ; preds = %dec_label_pc_1293, %dec_label_pc_11e9
  %indvars.iv5.reload = load i64, i64* %indvars.iv5.reg2mem
  %0 = call i32 @rand(), !insn.addr !29
  %1 = srem i32 %0, 26
  %2 = trunc i32 %1 to i8
  %3 = add i8 %2, 65, !insn.addr !30
  %4 = icmp eq i64 %indvars.iv5.reload, 0, !insn.addr !31
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !31
  store i8 %3, i8* %stack_var_-17.12.reg2mem, !insn.addr !31
  store i8 %3, i8* %stack_var_-17.1.lcssa.reg2mem, !insn.addr !31
  br i1 %4, label %dec_label_pc_1293, label %dec_label_pc_123a, !insn.addr !31

dec_label_pc_123a:                                ; preds = %dec_label_pc_1205, %dec_label_pc_1287
  %stack_var_-17.12.reload = load i8, i8* %stack_var_-17.12.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = mul i64 %indvars.iv.reload, 8, !insn.addr !32
  %6 = add i64 %5, %arg1, !insn.addr !33
  %7 = inttoptr i64 %6 to i64*, !insn.addr !34
  %8 = load i64, i64* %7, align 8, !insn.addr !34
  %9 = sext i8 %stack_var_-17.12.reload to i64, !insn.addr !35
  %10 = icmp eq i64 %8, %9, !insn.addr !36
  %11 = icmp eq i1 %10, false, !insn.addr !37
  store i8 %stack_var_-17.12.reload, i8* %stack_var_-17.0.reg2mem, !insn.addr !37
  br i1 %11, label %dec_label_pc_1287, label %dec_label_pc_125b, !insn.addr !37

dec_label_pc_125b:                                ; preds = %dec_label_pc_123a
  %12 = call i32 @rand(), !insn.addr !38
  %13 = srem i32 %12, 26
  %14 = trunc i32 %13 to i8
  %15 = add i8 %14, 65, !insn.addr !39
  store i8 %15, i8* %stack_var_-17.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_1287, !insn.addr !39

dec_label_pc_1287:                                ; preds = %dec_label_pc_125b, %dec_label_pc_123a
  %stack_var_-17.0.reload = load i8, i8* %stack_var_-17.0.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %indvars.iv5.reload
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !31
  store i8 %stack_var_-17.0.reload, i8* %stack_var_-17.12.reg2mem, !insn.addr !31
  store i8 %stack_var_-17.0.reload, i8* %stack_var_-17.1.lcssa.reg2mem, !insn.addr !31
  br i1 %exitcond, label %dec_label_pc_1293, label %dec_label_pc_123a, !insn.addr !31

dec_label_pc_1293:                                ; preds = %dec_label_pc_1287, %dec_label_pc_1205
  %stack_var_-17.1.lcssa.reload = load i8, i8* %stack_var_-17.1.lcssa.reg2mem
  %16 = sext i8 %stack_var_-17.1.lcssa.reload to i64, !insn.addr !40
  %17 = mul i64 %indvars.iv5.reload, 8, !insn.addr !41
  %18 = add i64 %17, %arg1, !insn.addr !42
  %19 = inttoptr i64 %18 to i64*, !insn.addr !43
  store i64 %16, i64* %19, align 8, !insn.addr !43
  %indvars.iv.next6 = add nuw nsw i64 %indvars.iv5.reload, 1
  %exitcond7 = icmp eq i64 %indvars.iv.next6, 100
  store i64 %indvars.iv.next6, i64* %indvars.iv5.reg2mem, !insn.addr !44
  br i1 %exitcond7, label %dec_label_pc_12c0, label %dec_label_pc_1205, !insn.addr !44

dec_label_pc_12c0:                                ; preds = %dec_label_pc_1293
  ret i64 %18, !insn.addr !45

; uselistorder directives
  uselistorder i64 %indvars.iv5.reload, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv5.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i8* %stack_var_-17.12.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_123a, { 1, 0 }
}

define i64 @compare_memory_cards(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_12c4:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %storemerge12.reg2mem = alloca i32, !insn.addr !46
  %0 = ptrtoint i64* %arg2 to i64
  store i32 0, i32* %storemerge12.reg2mem
  br label %dec_label_pc_12dd

dec_label_pc_12dd:                                ; preds = %dec_label_pc_12c4, %dec_label_pc_131b
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %1 = sext i32 %storemerge12.reload to i64, !insn.addr !47
  %2 = mul i64 %1, 8, !insn.addr !48
  %3 = add i64 %2, %arg1, !insn.addr !49
  %4 = inttoptr i64 %3 to i64*, !insn.addr !50
  %5 = load i64, i64* %4, align 8, !insn.addr !50
  %6 = add i64 %2, %0, !insn.addr !51
  %7 = inttoptr i64 %6 to i64*, !insn.addr !52
  %8 = load i64, i64* %7, align 8, !insn.addr !52
  %9 = icmp eq i64 %5, %8, !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !54
  br i1 %9, label %dec_label_pc_131b, label %dec_label_pc_1326, !insn.addr !54

dec_label_pc_131b:                                ; preds = %dec_label_pc_12dd
  %10 = add nuw i32 %storemerge12.reload, 1, !insn.addr !55
  %11 = icmp ult i32 %10, 100, !insn.addr !56
  store i32 %10, i32* %storemerge12.reg2mem, !insn.addr !56
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !56
  br i1 %11, label %dec_label_pc_12dd, label %dec_label_pc_1326, !insn.addr !56

dec_label_pc_1326:                                ; preds = %dec_label_pc_131b, %dec_label_pc_12dd
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !57

; uselistorder directives
  uselistorder i64 %2, { 1, 0 }
  uselistorder i32* %storemerge12.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12dd, { 1, 0 }
}

define i64 @play_memory_game(i64 %arg1) local_unnamed_addr {
dec_label_pc_1328:
  %rax.0.reg2mem = alloca i64, !insn.addr !58
  %indvars.iv.reg2mem = alloca i64, !insn.addr !58
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !58
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !58
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !59
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_1359

dec_label_pc_1359:                                ; preds = %dec_label_pc_1359, %dec_label_pc_1328
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %1 = call i32 @rand(), !insn.addr !60
  %2 = srem i32 %1, 100
  %3 = mul i64 %indvars.iv9.reload, 8, !insn.addr !61
  %4 = add i64 %3, %arg1, !insn.addr !62
  %5 = inttoptr i64 %4 to i64*, !insn.addr !63
  %6 = load i64, i64* %5, align 8, !insn.addr !63
  %7 = sext i32 %2 to i64, !insn.addr !64
  %8 = mul i64 %7, 8, !insn.addr !65
  %9 = add i64 %8, %arg1, !insn.addr !66
  %10 = inttoptr i64 %9 to i64*, !insn.addr !67
  %11 = load i64, i64* %10, align 8, !insn.addr !67
  store i64 %11, i64* %5, align 8, !insn.addr !68
  %sext = mul i64 %6, 72057594037927936
  %12 = ashr exact i64 %sext, 56, !insn.addr !69
  store i64 %12, i64* %10, align 8, !insn.addr !70
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 100
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !71
  store i64 0, i64* %indvars.iv6.reg2mem, !insn.addr !71
  br i1 %exitcond11, label %dec_label_pc_140f, label %dec_label_pc_1359, !insn.addr !71

dec_label_pc_140f:                                ; preds = %dec_label_pc_1359, %dec_label_pc_140f
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %13 = mul i64 %indvars.iv6.reload, 8, !insn.addr !72
  %14 = add i64 %13, %arg1, !insn.addr !73
  %15 = inttoptr i64 %14 to i64*, !insn.addr !74
  %16 = load i64, i64* %15, align 8, !insn.addr !74
  %17 = trunc i64 %16 to i8, !insn.addr !75
  %18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0), i8 %17), !insn.addr !75
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 100
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !76
  br i1 %exitcond8, label %dec_label_pc_144a, label %dec_label_pc_140f, !insn.addr !76

dec_label_pc_144a:                                ; preds = %dec_label_pc_140f
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !77
  %20 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !78
  %21 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !79
  %22 = call i8* @fgets(i8* nonnull %21, i32 100, %_IO_FILE* %20), !insn.addr !79
  %23 = call i64 @compare_memory_cards(i64 %arg1, i64* nonnull %stack_var_-120), !insn.addr !80
  %24 = trunc i64 %23 to i32, !insn.addr !81
  %25 = icmp eq i32 %24, 0, !insn.addr !81
  br i1 %25, label %dec_label_pc_14a1, label %dec_label_pc_1490, !insn.addr !82

dec_label_pc_1490:                                ; preds = %dec_label_pc_144a
  %26 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2021, i64 0, i64 0)), !insn.addr !83
  br label %dec_label_pc_1503, !insn.addr !84

dec_label_pc_14a1:                                ; preds = %dec_label_pc_144a
  %27 = call i32 @puts(i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_2040, i64 0, i64 0)), !insn.addr !85
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14b9

dec_label_pc_14b9:                                ; preds = %dec_label_pc_14b9, %dec_label_pc_14a1
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %28 = mul i64 %indvars.iv.reload, 8, !insn.addr !86
  %29 = add i64 %28, %arg1, !insn.addr !87
  %30 = inttoptr i64 %29 to i64*, !insn.addr !88
  %31 = load i64, i64* %30, align 8, !insn.addr !88
  %32 = trunc i64 %31 to i8, !insn.addr !89
  %33 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0), i8 %32), !insn.addr !89
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !90
  br i1 %exitcond, label %dec_label_pc_14f4, label %dec_label_pc_14b9, !insn.addr !90

dec_label_pc_14f4:                                ; preds = %dec_label_pc_14b9
  %34 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2066, i64 0, i64 0)), !insn.addr !91
  br label %dec_label_pc_1503, !insn.addr !91

dec_label_pc_1503:                                ; preds = %dec_label_pc_14f4, %dec_label_pc_1490
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !92
  %36 = icmp eq i64 %0, %35, !insn.addr !92
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !93
  br i1 %36, label %dec_label_pc_1518, label %dec_label_pc_1513, !insn.addr !93

dec_label_pc_1513:                                ; preds = %dec_label_pc_1503
  call void @__stack_chk_fail(), !insn.addr !94
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !94
  br label %dec_label_pc_1518, !insn.addr !94

dec_label_pc_1518:                                ; preds = %dec_label_pc_1513, %dec_label_pc_1503
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !95

; uselistorder directives
  uselistorder i64* %indvars.iv9.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv6.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 2, 0, 1, 3 }
  uselistorder i32 0, { 1, 0 }
  uselistorder %_IO_FILE** @global_var_4010, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 2, 0, 3 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0), { 1, 0 }
  uselistorder i32 100, { 1, 0, 2 }
  uselistorder i32 ()* @rand, { 1, 2, 0, 3 }
  uselistorder i64 %arg1, { 0, 4, 1, 2, 3 }
  uselistorder label %dec_label_pc_140f, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_151a:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !96
  %0 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !97
  %1 = ptrtoint i64* %0 to i64, !insn.addr !97
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_153e

dec_label_pc_153e:                                ; preds = %dec_label_pc_153e, %dec_label_pc_151a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = mul i64 %indvars.iv.reload, 8, !insn.addr !98
  %3 = add i64 %2, %1, !insn.addr !99
  %4 = call i64* @malloc(i32 10), !insn.addr !100
  %5 = ptrtoint i64* %4 to i64, !insn.addr !100
  %6 = inttoptr i64 %3 to i64*, !insn.addr !101
  store i64 %5, i64* %6, align 8, !insn.addr !101
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !102
  br i1 %exitcond, label %dec_label_pc_156a, label %dec_label_pc_153e, !insn.addr !102

dec_label_pc_156a:                                ; preds = %dec_label_pc_153e
  %7 = call i64 @generate_memory_card(i64 %1), !insn.addr !103
  %8 = call i64 @play_memory_game(i64 %1), !insn.addr !104
  ret i64 0, !insn.addr !105

; uselistorder directives
  uselistorder i64 %1, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 100, { 0, 3, 2, 1, 4 }
  uselistorder i64 1, { 1, 4, 3, 2, 0, 5, 6 }
  uselistorder i64 0, { 9, 0, 1, 14, 15, 2, 16, 17, 18, 19, 20, 21, 12, 13, 3, 4, 5, 6, 11, 7, 22, 10, 8, 23 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1590:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !106

; uselistorder directives
  uselistorder i32 1, { 1, 2, 15, 6, 5, 4, 3, 17, 8, 7, 13, 12, 11, 10, 9, 0, 16, 14 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4613}
!30 = !{i64 4654}
!31 = !{i64 4753}
!32 = !{i64 4671}
!33 = !{i64 4683}
!34 = !{i64 4686}
!35 = !{i64 4689}
!36 = !{i64 4694}
!37 = !{i64 4697}
!38 = !{i64 4699}
!39 = !{i64 4740}
!40 = !{i64 4755}
!41 = !{i64 4765}
!42 = !{i64 4777}
!43 = !{i64 4783}
!44 = !{i64 4794}
!45 = !{i64 4803}
!46 = !{i64 4804}
!47 = !{i64 4832}
!48 = !{i64 4834}
!49 = !{i64 4846}
!50 = !{i64 4849}
!51 = !{i64 4869}
!52 = !{i64 4872}
!53 = !{i64 4875}
!54 = !{i64 4878}
!55 = !{i64 4887}
!56 = !{i64 4895}
!57 = !{i64 4903}
!58 = !{i64 4904}
!59 = !{i64 4926}
!60 = !{i64 4953}
!61 = !{i64 5001}
!62 = !{i64 5016}
!63 = !{i64 5019}
!64 = !{i64 5028}
!65 = !{i64 5030}
!66 = !{i64 5045}
!67 = !{i64 5072}
!68 = !{i64 5075}
!69 = !{i64 5078}
!70 = !{i64 5109}
!71 = !{i64 5120}
!72 = !{i64 5140}
!73 = !{i64 5155}
!74 = !{i64 5158}
!75 = !{i64 5179}
!76 = !{i64 5192}
!77 = !{i64 5209}
!78 = !{i64 5214}
!79 = !{i64 5233}
!80 = !{i64 5255}
!81 = !{i64 5260}
!82 = !{i64 5262}
!83 = !{i64 5274}
!84 = !{i64 5279}
!85 = !{i64 5291}
!86 = !{i64 5310}
!87 = !{i64 5325}
!88 = !{i64 5328}
!89 = !{i64 5349}
!90 = !{i64 5362}
!91 = !{i64 5374}
!92 = !{i64 5384}
!93 = !{i64 5393}
!94 = !{i64 5395}
!95 = !{i64 5401}
!96 = !{i64 5402}
!97 = !{i64 5420}
!98 = !{i64 5443}
!99 = !{i64 5455}
!100 = !{i64 5464}
!101 = !{i64 5469}
!102 = !{i64 5480}
!103 = !{i64 5489}
!104 = !{i64 5501}
!105 = !{i64 5516}
!106 = !{i64 5532}
