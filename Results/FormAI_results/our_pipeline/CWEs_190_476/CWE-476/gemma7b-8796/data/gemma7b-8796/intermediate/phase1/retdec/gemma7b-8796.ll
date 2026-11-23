source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [19 x i8] c"Enter your guess: \00"
@global_var_201b = constant [3 x i8] c"%s\00"
@global_var_201e = constant [26 x i8] c"Congratulations! You won!\00"
@global_var_2038 = constant [32 x i8] c"Sorry, your guess is incorrect.\00"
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
  %3 = call i32 @__libc_start_main(i64 5314, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @createMemoryGame(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %indvars.iv.next5.reg2mem = alloca i64, !insn.addr !29
  %0 = trunc i64 %arg1 to i32, !insn.addr !30
  %1 = call i64* @malloc(i32 16), !insn.addr !31
  %2 = ptrtoint i64* %1 to i64, !insn.addr !31
  %3 = bitcast i64* %1 to i32*, !insn.addr !32
  store i32 %0, i32* %3, align 4, !insn.addr !32
  %4 = mul i32 %0, 8, !insn.addr !33
  %5 = call i64* @malloc(i32 %4), !insn.addr !33
  %6 = ptrtoint i64* %5 to i64, !insn.addr !33
  %7 = add i64 %2, 8, !insn.addr !34
  %8 = inttoptr i64 %7 to i64*, !insn.addr !34
  store i64 %6, i64* %8, align 8, !insn.addr !34
  %9 = icmp sgt i32 %0, 0, !insn.addr !35
  br i1 %9, label %dec_label_pc_1255.preheader, label %dec_label_pc_1287, !insn.addr !35

dec_label_pc_1255.preheader:                      ; preds = %dec_label_pc_1209
  %10 = call i64* @malloc(i32 %0), !insn.addr !36
  %11 = ptrtoint i64* %10 to i64, !insn.addr !36
  store i64 %11, i64* %5, align 8, !insn.addr !37
  %wide.trip.count = and i64 %arg1, 4294967295
  %exitcond4 = icmp eq i64 %wide.trip.count, 1
  store i64 1, i64* %indvars.iv.next5.reg2mem, !insn.addr !35
  br i1 %exitcond4, label %dec_label_pc_1287, label %dec_label_pc_1255.dec_label_pc_1255_crit_edge, !insn.addr !35

dec_label_pc_1255.dec_label_pc_1255_crit_edge:    ; preds = %dec_label_pc_1255.preheader, %dec_label_pc_1255.dec_label_pc_1255_crit_edge
  %indvars.iv.next5.reload = load i64, i64* %indvars.iv.next5.reg2mem
  %.pre = load i64, i64* %8, align 8
  %12 = mul i64 %indvars.iv.next5.reload, 8, !insn.addr !38
  %13 = add i64 %12, %.pre, !insn.addr !39
  %14 = call i64* @malloc(i32 %0), !insn.addr !36
  %15 = ptrtoint i64* %14 to i64, !insn.addr !36
  %16 = inttoptr i64 %13 to i64*, !insn.addr !37
  store i64 %15, i64* %16, align 8, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next5.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.next5.reg2mem, !insn.addr !35
  br i1 %exitcond, label %dec_label_pc_1287, label %dec_label_pc_1255.dec_label_pc_1255_crit_edge, !insn.addr !35

dec_label_pc_1287:                                ; preds = %dec_label_pc_1255.preheader, %dec_label_pc_1255.dec_label_pc_1255_crit_edge, %dec_label_pc_1209
  ret i64 %2, !insn.addr !40

; uselistorder directives
  uselistorder i64 %wide.trip.count, { 1, 0 }
  uselistorder i32 %0, { 3, 1, 2, 0, 4 }
  uselistorder i64* %indvars.iv.next5.reg2mem, { 2, 0, 1 }
  uselistorder i64 1, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 3, 0, 2, 1, 4 }
  uselistorder label %dec_label_pc_1287, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1255.dec_label_pc_1255_crit_edge, { 1, 0 }
}

define i64 @playMemoryGame(i64 %arg1) local_unnamed_addr {
dec_label_pc_1291:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %stack_var_-68.15.reg2mem = alloca i32, !insn.addr !41
  %storemerge6.reg2mem = alloca i32, !insn.addr !41
  %.reg2mem40 = alloca i64, !insn.addr !41
  %.lcssa.reg2mem = alloca i32, !insn.addr !41
  %.reg2mem38 = alloca i32, !insn.addr !41
  %.reg2mem36 = alloca i32, !insn.addr !41
  %storemerge18.reg2mem = alloca i32, !insn.addr !41
  %.reg2mem34 = alloca i64, !insn.addr !41
  %.reg2mem32 = alloca i32, !insn.addr !41
  %.reg2mem30 = alloca i32, !insn.addr !41
  %.reg2mem28 = alloca i32, !insn.addr !41
  %.reg2mem26 = alloca i32, !insn.addr !41
  %.reg2mem24 = alloca i32, !insn.addr !41
  %.reg2mem22 = alloca i32, !insn.addr !41
  %.pre-phi.reg2mem = alloca i64, !insn.addr !41
  %storemerge37.reg2mem = alloca i32, !insn.addr !41
  %.reg2mem = alloca i32, !insn.addr !41
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %stack_var_-104 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %3 = trunc i64 %1 to i32
  %4 = icmp eq i32 %3, 0, !insn.addr !43
  store i32 0, i32* %.reg2mem36, !insn.addr !43
  store i32 0, i32* %.reg2mem38, !insn.addr !43
  store i32 0, i32* %.lcssa.reg2mem, !insn.addr !43
  br i1 %4, label %dec_label_pc_136c, label %dec_label_pc_134a.preheader.lr.ph, !insn.addr !43

dec_label_pc_134a.preheader.lr.ph:                ; preds = %dec_label_pc_1291
  %5 = bitcast i64* %rdi to i32*
  %6 = add i64 %arg1, 8
  %7 = inttoptr i64 %6 to i64*
  store i32 %3, i32* %.reg2mem28
  store i32 %3, i32* %.reg2mem30
  store i32 %3, i32* %.reg2mem32
  store i64 0, i64* %.reg2mem34
  store i32 0, i32* %storemerge18.reg2mem
  br label %dec_label_pc_134a.preheader

dec_label_pc_12cc:                                ; preds = %dec_label_pc_12cc.lr.ph, %dec_label_pc_12cc
  %storemerge37.reload = load i32, i32* %storemerge37.reg2mem
  %.reload = load i32, i32* %.reg2mem, !insn.addr !44
  %8 = call i32 @rand(), !insn.addr !45
  %9 = ashr i32 %8, 31, !insn.addr !46
  %10 = zext i32 %8 to i64, !insn.addr !47
  %11 = zext i32 %9 to i64, !insn.addr !47
  %12 = mul i64 %11, 4294967296, !insn.addr !47
  %13 = or i64 %12, %10, !insn.addr !47
  %14 = zext i32 %.reload to i64, !insn.addr !47
  %15 = srem i64 %13, %14, !insn.addr !47
  %16 = load i64, i64* %7, align 8, !insn.addr !48
  %17 = add i64 %16, %36, !insn.addr !49
  %18 = inttoptr i64 %17 to i64*, !insn.addr !50
  %19 = load i64, i64* %18, align 8, !insn.addr !50
  %sext = mul i64 %15, 4294967296
  %20 = ashr exact i64 %sext, 29, !insn.addr !51
  %21 = add i64 %20, %16, !insn.addr !52
  %22 = inttoptr i64 %21 to i64*, !insn.addr !53
  %23 = load i64, i64* %22, align 8, !insn.addr !53
  store i64 %23, i64* %18, align 8, !insn.addr !54
  %24 = load i64, i64* %7, align 8, !insn.addr !55
  %25 = add i64 %24, %20, !insn.addr !56
  %26 = inttoptr i64 %25 to i64*, !insn.addr !57
  store i64 %19, i64* %26, align 8, !insn.addr !57
  %27 = add i32 %storemerge37.reload, 1, !insn.addr !58
  %28 = load i32, i32* %5, align 8, !insn.addr !59
  %29 = zext i32 %28 to i64
  %30 = sext i32 %27 to i64, !insn.addr !60
  %31 = icmp slt i64 %30, %29, !insn.addr !60
  store i32 %28, i32* %.reg2mem, !insn.addr !60
  store i32 %27, i32* %storemerge37.reg2mem, !insn.addr !60
  store i64 %29, i64* %.pre-phi.reg2mem, !insn.addr !60
  store i32 %28, i32* %.reg2mem22, !insn.addr !60
  store i32 %28, i32* %.reg2mem24, !insn.addr !60
  store i32 %28, i32* %.reg2mem26, !insn.addr !60
  br i1 %31, label %dec_label_pc_12cc, label %dec_label_pc_1359, !insn.addr !60

dec_label_pc_1359:                                ; preds = %dec_label_pc_12cc, %dec_label_pc_134a.preheader
  %.reload27 = load i32, i32* %.reg2mem26, !insn.addr !61
  %.reload25 = load i32, i32* %.reg2mem24
  %.reload23 = load i32, i32* %.reg2mem22
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %32 = add i32 %storemerge18.reload, 1, !insn.addr !62
  %33 = sext i32 %32 to i64, !insn.addr !43
  %34 = icmp sgt i64 %.pre-phi.reload, %33, !insn.addr !43
  store i32 %.reload23, i32* %.reg2mem28, !insn.addr !43
  store i32 %.reload25, i32* %.reg2mem30, !insn.addr !43
  store i32 %.reload27, i32* %.reg2mem32, !insn.addr !43
  store i64 %33, i64* %.reg2mem34, !insn.addr !43
  store i32 %32, i32* %storemerge18.reg2mem, !insn.addr !43
  store i32 %.reload23, i32* %.reg2mem36, !insn.addr !43
  store i32 %.reload25, i32* %.reg2mem38, !insn.addr !43
  store i32 %.reload27, i32* %.lcssa.reg2mem, !insn.addr !43
  br i1 %34, label %dec_label_pc_134a.preheader, label %dec_label_pc_136c, !insn.addr !43

dec_label_pc_134a.preheader:                      ; preds = %dec_label_pc_134a.preheader.lr.ph, %dec_label_pc_1359
  %storemerge18.reload = load i32, i32* %storemerge18.reg2mem
  %.reload33 = load i32, i32* %.reg2mem32
  %.reload31 = load i32, i32* %.reg2mem30
  %.reload29 = load i32, i32* %.reg2mem28
  %35 = icmp eq i32 %.reload33, 0, !insn.addr !60
  store i64 0, i64* %.pre-phi.reg2mem, !insn.addr !60
  store i32 %.reload29, i32* %.reg2mem22, !insn.addr !60
  store i32 %.reload31, i32* %.reg2mem24, !insn.addr !60
  store i32 0, i32* %.reg2mem26, !insn.addr !60
  br i1 %35, label %dec_label_pc_1359, label %dec_label_pc_12cc.lr.ph, !insn.addr !60

dec_label_pc_12cc.lr.ph:                          ; preds = %dec_label_pc_134a.preheader
  %.reload35 = load i64, i64* %.reg2mem34
  %36 = mul i64 %.reload35, 8
  store i32 %.reload33, i32* %.reg2mem
  store i32 0, i32* %storemerge37.reg2mem
  br label %dec_label_pc_12cc

dec_label_pc_136c:                                ; preds = %dec_label_pc_1359, %dec_label_pc_1291
  %37 = ptrtoint i64* %stack_var_-104 to i64, !insn.addr !63
  %.lcssa.reload = load i32, i32* %.lcssa.reg2mem
  %.reload39 = load i32, i32* %.reg2mem38, !insn.addr !64
  %38 = sext i32 %.lcssa.reload to i64, !insn.addr !65
  %39 = add nsw i64 %38, 15, !insn.addr !66
  %40 = udiv i64 %39, 16
  %41 = mul i64 %40, 16
  %42 = and i64 %41, -4096, !insn.addr !67
  %43 = sub i64 %37, %42, !insn.addr !68
  %44 = and i64 %41, 4080, !insn.addr !69
  %45 = sub i64 %43, %44, !insn.addr !70
  %46 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !71
  %47 = inttoptr i64 %45 to i8**, !insn.addr !72
  %48 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201b, i64 0, i64 0), i8** %47), !insn.addr !72
  %49 = icmp eq i32 %.reload39, 0, !insn.addr !73
  br i1 %49, label %dec_label_pc_1484, label %dec_label_pc_1437.lr.ph, !insn.addr !73

dec_label_pc_1437.lr.ph:                          ; preds = %dec_label_pc_136c
  %.reload37 = load i32, i32* %.reg2mem36, !insn.addr !64
  %50 = add i64 %arg1, 8, !insn.addr !74
  %51 = inttoptr i64 %50 to i64*, !insn.addr !74
  %52 = load i64, i64* %51, align 8, !insn.addr !74
  %53 = zext i32 %.reload37 to i64, !insn.addr !64
  store i64 0, i64* %.reg2mem40
  store i32 0, i32* %storemerge6.reg2mem
  store i32 1, i32* %stack_var_-68.15.reg2mem
  br label %dec_label_pc_1437

dec_label_pc_1437:                                ; preds = %dec_label_pc_1437.lr.ph, %dec_label_pc_1437
  %stack_var_-68.15.reload = load i32, i32* %stack_var_-68.15.reg2mem
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload41 = load i64, i64* %.reg2mem40
  %54 = add i64 %.reload41, %45, !insn.addr !75
  %55 = inttoptr i64 %54 to i8*, !insn.addr !75
  %56 = load i8, i8* %55, align 1, !insn.addr !75
  %57 = sext i8 %56 to i64, !insn.addr !76
  %58 = mul i64 %.reload41, 8, !insn.addr !77
  %59 = add i64 %58, %52, !insn.addr !78
  %60 = inttoptr i64 %59 to i64*, !insn.addr !79
  %61 = load i64, i64* %60, align 8, !insn.addr !79
  %62 = icmp eq i64 %61, %57, !insn.addr !80
  %spec.select = select i1 %62, i32 %stack_var_-68.15.reload, i32 0
  %63 = add i32 %storemerge6.reload, 1, !insn.addr !81
  %64 = sext i32 %63 to i64, !insn.addr !73
  %65 = icmp slt i64 %64, %53, !insn.addr !73
  store i64 %64, i64* %.reg2mem40, !insn.addr !73
  store i32 %63, i32* %storemerge6.reg2mem, !insn.addr !73
  store i32 %spec.select, i32* %stack_var_-68.15.reg2mem, !insn.addr !73
  br i1 %65, label %dec_label_pc_1437, label %dec_label_pc_147e, !insn.addr !73

dec_label_pc_147e:                                ; preds = %dec_label_pc_1437
  %phitmp = icmp eq i32 %spec.select, 0
  br i1 %phitmp, label %dec_label_pc_1495, label %dec_label_pc_1484, !insn.addr !82

dec_label_pc_1484:                                ; preds = %dec_label_pc_136c, %dec_label_pc_147e
  %66 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !83
  br label %dec_label_pc_14a4, !insn.addr !84

dec_label_pc_1495:                                ; preds = %dec_label_pc_147e
  %67 = call i32 @puts(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !85
  br label %dec_label_pc_14a4, !insn.addr !85

dec_label_pc_14a4:                                ; preds = %dec_label_pc_1495, %dec_label_pc_1484
  %68 = call i64 @__readfsqword(i64 40), !insn.addr !86
  %69 = icmp eq i64 %2, %68, !insn.addr !86
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !87
  br i1 %69, label %dec_label_pc_14bc, label %dec_label_pc_14b7, !insn.addr !87

dec_label_pc_14b7:                                ; preds = %dec_label_pc_14a4
  call void @__stack_chk_fail(), !insn.addr !88
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !88
  br label %dec_label_pc_14bc, !insn.addr !88

dec_label_pc_14bc:                                ; preds = %dec_label_pc_14b7, %dec_label_pc_14a4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !89

; uselistorder directives
  uselistorder i32 %spec.select, { 1, 0 }
  uselistorder i64 %.reload41, { 1, 0 }
  uselistorder i64 %45, { 1, 0 }
  uselistorder i64 %41, { 1, 0 }
  uselistorder i32 %.reload33, { 1, 0 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge37.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.pre-phi.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem22, { 2, 0, 1 }
  uselistorder i32* %.reg2mem24, { 2, 0, 1 }
  uselistorder i32* %.reg2mem26, { 2, 0, 1 }
  uselistorder i64* %.reg2mem40, { 1, 0, 2 }
  uselistorder i32* %storemerge6.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-68.15.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 0, { 7, 12, 0, 9, 6, 5, 8, 4, 1, 2, 3, 10, 11 }
  uselistorder label %dec_label_pc_1484, { 1, 0 }
  uselistorder label %dec_label_pc_1437, { 1, 0 }
  uselistorder label %dec_label_pc_134a.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1359, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14c2:
  %0 = call i64 @createMemoryGame(i64 4), !insn.addr !90
  %1 = call i64 @playMemoryGame(i64 %0), !insn.addr !91
  %2 = add i64 %0, 8, !insn.addr !92
  %3 = inttoptr i64 %2 to i64*, !insn.addr !92
  %4 = load i64, i64* %3, align 8, !insn.addr !92
  %5 = inttoptr i64 %4 to i64*, !insn.addr !93
  call void @free(i64* %5), !insn.addr !93
  %6 = inttoptr i64 %0 to i64*, !insn.addr !94
  call void @free(i64* %6), !insn.addr !94
  ret i64 0, !insn.addr !95

; uselistorder directives
  uselistorder i64 0, { 5, 0, 7, 8, 9, 10, 1, 11, 12, 13, 14, 3, 2, 16, 6, 4, 17, 15 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 8, { 3, 0, 4, 1, 5, 2, 6 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_150c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !96

; uselistorder directives
  uselistorder i32 1, { 2, 27, 4, 29, 28, 25, 24, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 3, 1, 22, 0, 26, 23 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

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
!30 = !{i64 4630}
!31 = !{i64 4638}
!32 = !{i64 4654}
!33 = !{i64 4668}
!34 = !{i64 4680}
!35 = !{i64 4741}
!36 = !{i64 4723}
!37 = !{i64 4728}
!38 = !{i64 4712}
!39 = !{i64 4716}
!40 = !{i64 4752}
!41 = !{i64 4753}
!42 = !{i64 4770}
!43 = !{i64 4966}
!44 = !{i64 4821}
!45 = !{i64 4812}
!46 = !{i64 4823}
!47 = !{i64 4824}
!48 = !{i64 4833}
!49 = !{i64 4847}
!50 = !{i64 4850}
!51 = !{i64 4871}
!52 = !{i64 4875}
!53 = !{i64 4900}
!54 = !{i64 4903}
!55 = !{i64 4910}
!56 = !{i64 4924}
!57 = !{i64 4931}
!58 = !{i64 4934}
!59 = !{i64 4942}
!60 = !{i64 4947}
!61 = !{i64 4961}
!62 = !{i64 4953}
!63 = !{i64 4762}
!64 = !{i64 5239}
!65 = !{i64 4989}
!66 = !{i64 5000}
!67 = !{i64 5023}
!68 = !{i64 5033}
!69 = !{i64 5062}
!70 = !{i64 5068}
!71 = !{i64 5127}
!72 = !{i64 5154}
!73 = !{i64 5244}
!74 = !{i64 5199}
!75 = !{i64 5184}
!76 = !{i64 5188}
!77 = !{i64 5209}
!78 = !{i64 5213}
!79 = !{i64 5216}
!80 = !{i64 5219}
!81 = !{i64 5231}
!82 = !{i64 5250}
!83 = !{i64 5262}
!84 = !{i64 5267}
!85 = !{i64 5279}
!86 = !{i64 5292}
!87 = !{i64 5301}
!88 = !{i64 5303}
!89 = !{i64 5313}
!90 = !{i64 5331}
!91 = !{i64 5347}
!92 = !{i64 5356}
!93 = !{i64 5363}
!94 = !{i64 5375}
!95 = !{i64 5386}
!96 = !{i64 5400}
