source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [38 x i8] c"Enter the number of rows and columns:\00"
@global_var_202e = constant [6 x i8] c"%d %d\00"
@global_var_2034 = constant [22 x i8] c"Enter the characters:\00"
@global_var_204a = constant [3 x i8] c"%c\00"
@global_var_2050 = constant [35 x i8] c"Enter the character to search for:\00"
@global_var_2073 = constant [29 x i8] c"Character found at (%d, %d)\0A\00"
@global_var_2090 = constant [20 x i8] c"Character not found\00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4585, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-44.29.reg2mem = alloca i32, !insn.addr !28
  %storemerge10.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem52 = alloca i64, !insn.addr !28
  %.reg2mem50 = alloca i64, !insn.addr !28
  %.reg2mem48 = alloca i64, !insn.addr !28
  %.reg2mem46 = alloca i64, !insn.addr !28
  %stack_var_-44.1.lcssa.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem44 = alloca i64, !insn.addr !28
  %.reg2mem42 = alloca i64, !insn.addr !28
  %.reg2mem40 = alloca i64, !insn.addr !28
  %stack_var_-44.0.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem38 = alloca i64, !insn.addr !28
  %stack_var_-44.16.reg2mem = alloca i32, !insn.addr !28
  %storemerge27.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem36 = alloca i64, !insn.addr !28
  %.reg2mem34 = alloca i64, !insn.addr !28
  %storemerge314.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem32 = alloca i64, !insn.addr !28
  %.reg2mem30 = alloca i64, !insn.addr !28
  %.reg2mem28 = alloca i64, !insn.addr !28
  %.reg2mem26 = alloca i64, !insn.addr !28
  %.reg2mem24 = alloca i64, !insn.addr !28
  %storemerge413.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem22 = alloca i64, !insn.addr !28
  %storemerge515.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-56 = alloca i32, align 4
  %stack_var_-64 = alloca i64, align 8
  %stack_var_-60 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !30
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202e, i64 0, i64 0), i64* nonnull %stack_var_-64, i64* nonnull %stack_var_-60), !insn.addr !31
  %3 = load i64, i64* %stack_var_-64, align 8, !insn.addr !32
  %.tr = trunc i64 %3 to i32
  %4 = mul i32 %.tr, 8, !insn.addr !33
  %5 = call i64* @malloc(i32 %4), !insn.addr !33
  %6 = ptrtoint i64* %5 to i64, !insn.addr !33
  %7 = load i64, i64* %stack_var_-64, align 8, !insn.addr !34
  %8 = and i64 %7, 4294967295, !insn.addr !34
  %9 = icmp eq i64 %8, 0, !insn.addr !35
  store i64 0, i64* %.reg2mem, !insn.addr !35
  store i32 0, i32* %storemerge515.reg2mem, !insn.addr !35
  br i1 %9, label %dec_label_pc_128f, label %dec_label_pc_125d, !insn.addr !35

dec_label_pc_125d:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_125d
  %storemerge515.reload = load i32, i32* %storemerge515.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = load i64, i64* %stack_var_-60, align 8, !insn.addr !36
  %11 = trunc i64 %10 to i32, !insn.addr !36
  %12 = mul i64 %.reload, 8, !insn.addr !37
  %13 = add i64 %12, %6, !insn.addr !38
  %14 = call i64* @malloc(i32 %11), !insn.addr !39
  %15 = ptrtoint i64* %14 to i64, !insn.addr !39
  %16 = inttoptr i64 %13 to i64*, !insn.addr !40
  store i64 %15, i64* %16, align 8, !insn.addr !40
  %17 = add i32 %storemerge515.reload, 1, !insn.addr !41
  %18 = load i64, i64* %stack_var_-64, align 8, !insn.addr !34
  %19 = and i64 %18, 4294967295, !insn.addr !34
  %20 = sext i32 %17 to i64, !insn.addr !35
  %21 = icmp sgt i64 %19, %20, !insn.addr !35
  store i64 %20, i64* %.reg2mem, !insn.addr !35
  store i32 %17, i32* %storemerge515.reg2mem, !insn.addr !35
  br i1 %21, label %dec_label_pc_125d, label %dec_label_pc_128f, !insn.addr !35

dec_label_pc_128f:                                ; preds = %dec_label_pc_125d, %dec_label_pc_11e9
  %22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2034, i64 0, i64 0)), !insn.addr !42
  %23 = load i64, i64* %stack_var_-64, align 8, !insn.addr !43
  %24 = and i64 %23, 4294967295, !insn.addr !43
  %25 = icmp eq i64 %24, 0, !insn.addr !44
  br i1 %25, label %dec_label_pc_1303, label %dec_label_pc_12ef.preheader.lr.ph, !insn.addr !44

dec_label_pc_12ef.preheader.lr.ph:                ; preds = %dec_label_pc_128f
  %.pre = load i64, i64* %stack_var_-60, align 8
  store i64 %23, i64* %.reg2mem28
  store i64 %.pre, i64* %.reg2mem30
  store i64 0, i64* %.reg2mem32
  store i32 0, i32* %storemerge314.reg2mem
  br label %dec_label_pc_12ef.preheader

dec_label_pc_12b5:                                ; preds = %dec_label_pc_12b5.lr.ph, %dec_label_pc_12b5
  %storemerge413.reload = load i32, i32* %storemerge413.reg2mem
  %.reload23 = load i64, i64* %.reg2mem22
  %26 = load i64, i64* %43, align 8, !insn.addr !45
  %27 = add i64 %26, %.reload23, !insn.addr !46
  %28 = inttoptr i64 %27 to i8*, !insn.addr !47
  %29 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), i8* %28), !insn.addr !47
  %30 = add i32 %storemerge413.reload, 1, !insn.addr !48
  %31 = load i64, i64* %stack_var_-60, align 8, !insn.addr !49
  %32 = and i64 %31, 4294967295, !insn.addr !49
  %33 = sext i32 %30 to i64, !insn.addr !50
  %34 = icmp sgt i64 %32, %33, !insn.addr !50
  store i64 %33, i64* %.reg2mem22, !insn.addr !50
  store i32 %30, i32* %storemerge413.reg2mem, !insn.addr !50
  br i1 %34, label %dec_label_pc_12b5, label %dec_label_pc_12ef.dec_label_pc_12f7_crit_edge, !insn.addr !50

dec_label_pc_12ef.dec_label_pc_12f7_crit_edge:    ; preds = %dec_label_pc_12b5
  %.pre16 = load i64, i64* %stack_var_-64, align 8
  store i64 %.pre16, i64* %.reg2mem24
  store i64 %31, i64* %.reg2mem26
  br label %dec_label_pc_12f7

dec_label_pc_12f7:                                ; preds = %dec_label_pc_12ef.preheader, %dec_label_pc_12ef.dec_label_pc_12f7_crit_edge
  %.reload27 = load i64, i64* %.reg2mem26
  %.reload25 = load i64, i64* %.reg2mem24, !insn.addr !43
  %35 = add i32 %storemerge314.reload, 1, !insn.addr !51
  %36 = and i64 %.reload25, 4294967295, !insn.addr !43
  %37 = sext i32 %35 to i64, !insn.addr !44
  %38 = icmp sgt i64 %36, %37, !insn.addr !44
  store i64 %.reload25, i64* %.reg2mem28, !insn.addr !44
  store i64 %.reload27, i64* %.reg2mem30, !insn.addr !44
  store i64 %37, i64* %.reg2mem32, !insn.addr !44
  store i32 %35, i32* %storemerge314.reg2mem, !insn.addr !44
  br i1 %38, label %dec_label_pc_12ef.preheader, label %dec_label_pc_1303, !insn.addr !44

dec_label_pc_12ef.preheader:                      ; preds = %dec_label_pc_12ef.preheader.lr.ph, %dec_label_pc_12f7
  %storemerge314.reload = load i32, i32* %storemerge314.reg2mem
  %.reload31 = load i64, i64* %.reg2mem30, !insn.addr !49
  %.reload29 = load i64, i64* %.reg2mem28
  %39 = and i64 %.reload31, 4294967295, !insn.addr !49
  %40 = icmp eq i64 %39, 0, !insn.addr !50
  store i64 %.reload29, i64* %.reg2mem24, !insn.addr !50
  store i64 %.reload31, i64* %.reg2mem26, !insn.addr !50
  br i1 %40, label %dec_label_pc_12f7, label %dec_label_pc_12b5.lr.ph, !insn.addr !50

dec_label_pc_12b5.lr.ph:                          ; preds = %dec_label_pc_12ef.preheader
  %.reload33 = load i64, i64* %.reg2mem32
  %41 = mul i64 %.reload33, 8, !insn.addr !52
  %42 = add i64 %41, %6, !insn.addr !53
  %43 = inttoptr i64 %42 to i64*, !insn.addr !45
  store i64 0, i64* %.reg2mem22
  store i32 0, i32* %storemerge413.reg2mem
  br label %dec_label_pc_12b5

dec_label_pc_1303:                                ; preds = %dec_label_pc_12f7, %dec_label_pc_128f
  %44 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !54
  %45 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), i32* nonnull %stack_var_-56), !insn.addr !55
  %46 = load i64, i64* %stack_var_-64, align 8, !insn.addr !56
  %47 = and i64 %46, 4294967295, !insn.addr !56
  %48 = icmp eq i64 %47, 0, !insn.addr !57
  br i1 %48, label %dec_label_pc_13b1, label %dec_label_pc_1397.preheader.lr.ph, !insn.addr !57

dec_label_pc_1397.preheader.lr.ph:                ; preds = %dec_label_pc_1303
  %.pre17 = load i64, i64* %stack_var_-60, align 8
  store i64 %46, i64* %.reg2mem46
  store i64 %.pre17, i64* %.reg2mem48
  store i64 %.pre17, i64* %.reg2mem50
  store i64 0, i64* %.reg2mem52
  store i32 0, i32* %storemerge10.reg2mem
  store i32 0, i32* %stack_var_-44.29.reg2mem
  br label %dec_label_pc_1397.preheader

dec_label_pc_1344:                                ; preds = %dec_label_pc_1344.lr.ph, %dec_label_pc_1393
  %stack_var_-44.16.reload = load i32, i32* %stack_var_-44.16.reg2mem
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %.reload37 = load i64, i64* %.reg2mem36
  %.reload35 = load i64, i64* %.reg2mem34
  %49 = load i64, i64* %71, align 8, !insn.addr !58
  %50 = add i64 %49, %.reload37, !insn.addr !59
  %51 = inttoptr i64 %50 to i8*, !insn.addr !60
  %52 = load i8, i8* %51, align 1, !insn.addr !60
  %53 = load i32, i32* %stack_var_-56, align 4, !insn.addr !61
  %54 = sext i8 %52 to i32, !insn.addr !62
  %55 = icmp eq i32 %53, %54, !insn.addr !62
  %56 = icmp eq i1 %55, false, !insn.addr !63
  store i64 %.reload35, i64* %.reg2mem38, !insn.addr !63
  store i32 %stack_var_-44.16.reload, i32* %stack_var_-44.0.reg2mem, !insn.addr !63
  br i1 %56, label %dec_label_pc_1393, label %dec_label_pc_1370, !insn.addr !63

dec_label_pc_1370:                                ; preds = %dec_label_pc_1344
  %57 = zext i32 %storemerge27.reload to i64, !insn.addr !64
  %58 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2073, i64 0, i64 0), i64 %72, i64 %57), !insn.addr !65
  %.pre18 = load i64, i64* %stack_var_-60, align 8
  store i64 %.pre18, i64* %.reg2mem38, !insn.addr !65
  store i32 1, i32* %stack_var_-44.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_1393, !insn.addr !65

dec_label_pc_1393:                                ; preds = %dec_label_pc_1370, %dec_label_pc_1344
  %stack_var_-44.0.reload = load i32, i32* %stack_var_-44.0.reg2mem
  %.reload39 = load i64, i64* %.reg2mem38, !insn.addr !66
  %59 = add i32 %storemerge27.reload, 1, !insn.addr !67
  %60 = and i64 %.reload39, 4294967295, !insn.addr !66
  %61 = sext i32 %59 to i64, !insn.addr !68
  %62 = icmp sgt i64 %60, %61, !insn.addr !68
  store i64 %.reload39, i64* %.reg2mem34, !insn.addr !68
  store i64 %61, i64* %.reg2mem36, !insn.addr !68
  store i32 %59, i32* %storemerge27.reg2mem, !insn.addr !68
  store i32 %stack_var_-44.0.reload, i32* %stack_var_-44.16.reg2mem, !insn.addr !68
  br i1 %62, label %dec_label_pc_1344, label %dec_label_pc_1397.dec_label_pc_139f_crit_edge, !insn.addr !68

dec_label_pc_1397.dec_label_pc_139f_crit_edge:    ; preds = %dec_label_pc_1393
  %.pre19 = load i64, i64* %stack_var_-64, align 8
  store i64 %.pre19, i64* %.reg2mem40
  store i64 %.reload39, i64* %.reg2mem42
  store i64 %.reload39, i64* %.reg2mem44
  store i32 %stack_var_-44.0.reload, i32* %stack_var_-44.1.lcssa.reg2mem
  br label %dec_label_pc_139f

dec_label_pc_139f:                                ; preds = %dec_label_pc_1397.preheader, %dec_label_pc_1397.dec_label_pc_139f_crit_edge
  %stack_var_-44.1.lcssa.reload = load i32, i32* %stack_var_-44.1.lcssa.reg2mem
  %.reload45 = load i64, i64* %.reg2mem44
  %.reload43 = load i64, i64* %.reg2mem42
  %.reload41 = load i64, i64* %.reg2mem40, !insn.addr !56
  %63 = add i32 %storemerge10.reload, 1, !insn.addr !69
  %64 = and i64 %.reload41, 4294967295, !insn.addr !56
  %65 = sext i32 %63 to i64, !insn.addr !57
  %66 = icmp sgt i64 %64, %65, !insn.addr !57
  store i64 %.reload41, i64* %.reg2mem46, !insn.addr !57
  store i64 %.reload43, i64* %.reg2mem48, !insn.addr !57
  store i64 %.reload45, i64* %.reg2mem50, !insn.addr !57
  store i64 %65, i64* %.reg2mem52, !insn.addr !57
  store i32 %63, i32* %storemerge10.reg2mem, !insn.addr !57
  store i32 %stack_var_-44.1.lcssa.reload, i32* %stack_var_-44.29.reg2mem, !insn.addr !57
  br i1 %66, label %dec_label_pc_1397.preheader, label %dec_label_pc_13ab, !insn.addr !57

dec_label_pc_1397.preheader:                      ; preds = %dec_label_pc_1397.preheader.lr.ph, %dec_label_pc_139f
  %stack_var_-44.29.reload = load i32, i32* %stack_var_-44.29.reg2mem
  %storemerge10.reload = load i32, i32* %storemerge10.reg2mem
  %.reload51 = load i64, i64* %.reg2mem50, !insn.addr !66
  %.reload49 = load i64, i64* %.reg2mem48
  %.reload47 = load i64, i64* %.reg2mem46
  %67 = and i64 %.reload51, 4294967295, !insn.addr !66
  %68 = icmp eq i64 %67, 0, !insn.addr !68
  store i64 %.reload47, i64* %.reg2mem40, !insn.addr !68
  store i64 %.reload49, i64* %.reg2mem42, !insn.addr !68
  store i64 %.reload51, i64* %.reg2mem44, !insn.addr !68
  store i32 %stack_var_-44.29.reload, i32* %stack_var_-44.1.lcssa.reg2mem, !insn.addr !68
  br i1 %68, label %dec_label_pc_139f, label %dec_label_pc_1344.lr.ph, !insn.addr !68

dec_label_pc_1344.lr.ph:                          ; preds = %dec_label_pc_1397.preheader
  %.reload53 = load i64, i64* %.reg2mem52
  %69 = mul i64 %.reload53, 8, !insn.addr !70
  %70 = add i64 %69, %6, !insn.addr !71
  %71 = inttoptr i64 %70 to i64*, !insn.addr !58
  %72 = zext i32 %storemerge10.reload to i64
  store i64 %.reload49, i64* %.reg2mem34
  store i64 0, i64* %.reg2mem36
  store i32 0, i32* %storemerge27.reg2mem
  store i32 %stack_var_-44.29.reload, i32* %stack_var_-44.16.reg2mem
  br label %dec_label_pc_1344

dec_label_pc_13ab:                                ; preds = %dec_label_pc_139f
  %73 = icmp eq i32 %stack_var_-44.1.lcssa.reload, 0, !insn.addr !72
  %74 = icmp eq i1 %73, false, !insn.addr !73
  br i1 %74, label %dec_label_pc_13c0, label %dec_label_pc_13b1, !insn.addr !73

dec_label_pc_13b1:                                ; preds = %dec_label_pc_1303, %dec_label_pc_13ab
  %75 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !74
  br label %dec_label_pc_13c0, !insn.addr !74

dec_label_pc_13c0:                                ; preds = %dec_label_pc_13b1, %dec_label_pc_13ab
  call void @free(i64* %5), !insn.addr !75
  %76 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %77 = icmp eq i64 %0, %76, !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %77, label %dec_label_pc_13e5, label %dec_label_pc_13e0, !insn.addr !77

dec_label_pc_13e0:                                ; preds = %dec_label_pc_13c0
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_13e5, !insn.addr !78

dec_label_pc_13e5:                                ; preds = %dec_label_pc_13e0, %dec_label_pc_13c0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64 %.reload51, { 1, 0 }
  uselistorder i32 %stack_var_-44.1.lcssa.reload, { 1, 0 }
  uselistorder i64 %.reload39, { 0, 1, 3, 2 }
  uselistorder i32 %storemerge27.reload, { 1, 0 }
  uselistorder i64 %.reload31, { 1, 0 }
  uselistorder i64* %stack_var_-60, { 0, 1, 4, 2, 5, 3 }
  uselistorder i64* %stack_var_-64, { 0, 4, 1, 3, 6, 2, 7, 5 }
  uselistorder i32* %stack_var_-56, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge515.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem22, { 2, 1, 0 }
  uselistorder i32* %storemerge413.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem24, { 2, 0, 1 }
  uselistorder i64* %.reg2mem26, { 2, 0, 1 }
  uselistorder i64* %.reg2mem34, { 2, 1, 0 }
  uselistorder i64* %.reg2mem36, { 2, 1, 0 }
  uselistorder i32* %storemerge27.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-44.16.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem40, { 1, 0, 2 }
  uselistorder i64* %.reg2mem42, { 1, 0, 2 }
  uselistorder i64* %.reg2mem44, { 1, 0, 2 }
  uselistorder i32* %stack_var_-44.1.lcssa.reg2mem, { 1, 0, 2 }
  uselistorder i1 false, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204a, i64 0, i64 0), { 1, 0 }
  uselistorder i32 0, { 6, 2, 0, 1, 4, 3, 5 }
  uselistorder i64 4294967295, { 4, 7, 6, 3, 2, 8, 5, 1, 9, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 3, 2, 0, 4 }
  uselistorder i64 0, { 0, 15, 16, 2, 9, 13, 14, 1, 10, 19, 20, 4, 8, 17, 18, 3, 11, 21, 22, 5, 12, 23, 24, 25, 26, 28, 7, 6, 29, 27 }
  uselistorder label %dec_label_pc_13b1, { 1, 0 }
  uselistorder label %dec_label_pc_1397.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12ef.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_125d, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !80

; uselistorder directives
  uselistorder i32 1, { 1, 36, 35, 13, 38, 37, 39, 33, 32, 31, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 34, 30 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!29 = !{i64 4598}
!30 = !{i64 4635}
!31 = !{i64 4666}
!32 = !{i64 4671}
!33 = !{i64 4683}
!34 = !{i64 4743}
!35 = !{i64 4749}
!36 = !{i64 4701}
!37 = !{i64 4712}
!38 = !{i64 4724}
!39 = !{i64 4731}
!40 = !{i64 4736}
!41 = !{i64 4739}
!42 = !{i64 4766}
!43 = !{i64 4859}
!44 = !{i64 4865}
!45 = !{i64 4809}
!46 = !{i64 4817}
!47 = !{i64 4838}
!48 = !{i64 4843}
!49 = !{i64 4847}
!50 = !{i64 4853}
!51 = !{i64 4855}
!52 = !{i64 4794}
!53 = !{i64 4806}
!54 = !{i64 4882}
!55 = !{i64 4909}
!56 = !{i64 5027}
!57 = !{i64 5033}
!58 = !{i64 4952}
!59 = !{i64 4960}
!60 = !{i64 4963}
!61 = !{i64 4969}
!62 = !{i64 4972}
!63 = !{i64 4974}
!64 = !{i64 4983}
!65 = !{i64 5006}
!66 = !{i64 5015}
!67 = !{i64 5011}
!68 = !{i64 5021}
!69 = !{i64 5023}
!70 = !{i64 4937}
!71 = !{i64 4949}
!72 = !{i64 5035}
!73 = !{i64 5039}
!74 = !{i64 5051}
!75 = !{i64 5063}
!76 = !{i64 5077}
!77 = !{i64 5086}
!78 = !{i64 5088}
!79 = !{i64 5098}
!80 = !{i64 5112}
