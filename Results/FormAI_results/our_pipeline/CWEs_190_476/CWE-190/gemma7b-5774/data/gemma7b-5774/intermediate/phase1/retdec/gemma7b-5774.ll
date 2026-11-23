source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [28 x i8] c"Enter the number of nodes: \00"
@global_var_2024 = constant [3 x i8] c"%d\00"
@global_var_2027 = constant [28 x i8] c"Enter the number of edges: \00"
@global_var_2043 = constant [27 x i8] c"Enter the adjacency list: \00"
@global_var_205e = constant [6 x i8] c"%d %d\00"
@global_var_2068 = constant [44 x i8] c"Error: nodes %d and %d have the same color.\00"
@global_var_2094 = constant [23 x i8] c"The graph coloring is:\00"
@global_var_20ab = constant [23 x i8] c"Node %d has color %d.\0A\00"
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

define i64* @function_10d0(i32 %size) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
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
  %storemerge9.reg2mem = alloca i64, !insn.addr !28
  %storemerge16.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem36 = alloca i64, !insn.addr !28
  %storemerge717.reg2mem = alloca i32, !insn.addr !28
  %storemerge820.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem34 = alloca i64, !insn.addr !28
  %storemerge1018.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem32 = alloca i64, !insn.addr !28
  %storemerge1122.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem30 = alloca i64, !insn.addr !28
  %storemerge1223.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-424 = alloca i64, align 8
  %stack_var_-492 = alloca i64, align 8
  %stack_var_-496 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !29
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !31
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* nonnull %stack_var_-496), !insn.addr !32
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2027, i64 0, i64 0)), !insn.addr !33
  %5 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2024, i64 0, i64 0), i64* nonnull %stack_var_-492), !insn.addr !34
  %6 = load i64, i64* %stack_var_-496, align 8, !insn.addr !35
  %7 = load i64, i64* %stack_var_-492, align 8, !insn.addr !36
  %sext = mul i64 %7, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !37
  %sext1 = mul i64 %6, 4294967296
  %9 = ashr exact i64 %sext1, 32, !insn.addr !37
  %10 = mul nsw i64 %8, %9, !insn.addr !37
  %.tr = trunc i64 %10 to i32
  %11 = mul i32 %.tr, 4, !insn.addr !38
  %12 = call i64* @malloc(i32 %11), !insn.addr !38
  %13 = ptrtoint i64* %12 to i64, !insn.addr !38
  %14 = load i64, i64* %stack_var_-496, align 8, !insn.addr !39
  %15 = load i64, i64* %stack_var_-492, align 8, !insn.addr !40
  %16 = trunc i64 %13 to i32, !insn.addr !41
  %sext3 = mul i64 %15, 4294967296
  %17 = ashr exact i64 %sext3, 32, !insn.addr !42
  %sext4 = mul i64 %14, 4294967296
  %18 = ashr exact i64 %sext4, 32, !insn.addr !43
  %19 = ashr exact i64 %sext4, 30, !insn.addr !44
  %20 = add nsw i64 %19, %18, !insn.addr !45
  %21 = mul i64 %20, 2, !insn.addr !46
  %22 = add nsw i64 %21, %17, !insn.addr !47
  %23 = mul i64 %22, 4, !insn.addr !48
  %24 = add i64 %0, -416, !insn.addr !48
  %25 = add i64 %23, %24, !insn.addr !48
  %26 = inttoptr i64 %25 to i32*, !insn.addr !48
  store i32 %16, i32* %26, align 4, !insn.addr !48
  %27 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2043, i64 0, i64 0)), !insn.addr !49
  %28 = load i64, i64* %stack_var_-492, align 8, !insn.addr !50
  %29 = and i64 %28, 4294967295, !insn.addr !50
  %30 = icmp eq i64 %29, 0, !insn.addr !51
  br i1 %30, label %dec_label_pc_133e, label %dec_label_pc_12e0.lr.ph, !insn.addr !51

dec_label_pc_12e0.lr.ph:                          ; preds = %dec_label_pc_11e9
  %31 = ptrtoint i64* %stack_var_-424 to i64, !insn.addr !52
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge1223.reg2mem
  br label %dec_label_pc_12e0

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12e0.lr.ph, %dec_label_pc_12e0
  %storemerge1223.reload = load i32, i32* %storemerge1223.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %32 = mul i64 %.reload, 4, !insn.addr !53
  %33 = add i64 %32, %31
  %34 = add i64 %33, 40, !insn.addr !54
  %35 = inttoptr i64 %33 to i64*, !insn.addr !55
  %36 = inttoptr i64 %34 to i64*, !insn.addr !55
  %37 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_205e, i64 0, i64 0), i64* %35, i64* %36), !insn.addr !55
  %38 = add i32 %storemerge1223.reload, 1, !insn.addr !56
  %39 = load i64, i64* %stack_var_-492, align 8, !insn.addr !50
  %40 = and i64 %39, 4294967295, !insn.addr !50
  %41 = sext i32 %38 to i64, !insn.addr !51
  %42 = icmp sgt i64 %40, %41, !insn.addr !51
  store i64 %41, i64* %.reg2mem, !insn.addr !51
  store i32 %38, i32* %storemerge1223.reg2mem, !insn.addr !51
  br i1 %42, label %dec_label_pc_12e0, label %dec_label_pc_133e, !insn.addr !51

dec_label_pc_133e:                                ; preds = %dec_label_pc_12e0, %dec_label_pc_11e9
  %43 = load i64, i64* %stack_var_-496, align 8, !insn.addr !57
  %.tr13 = trunc i64 %43 to i32
  %44 = mul i32 %.tr13, 4, !insn.addr !58
  %45 = call i64* @malloc(i32 %44), !insn.addr !58
  %46 = ptrtoint i64* %45 to i64, !insn.addr !58
  %47 = load i64, i64* %stack_var_-496, align 8, !insn.addr !59
  %sext6 = mul i64 %47, 4294967296
  %48 = trunc i64 %46 to i32, !insn.addr !60
  %49 = ashr exact i64 %sext6, 30, !insn.addr !60
  %50 = add i64 %0, -464, !insn.addr !60
  %51 = add i64 %49, %50, !insn.addr !60
  %52 = inttoptr i64 %51 to i32*, !insn.addr !60
  store i32 %48, i32* %52, align 4, !insn.addr !60
  %53 = load i64, i64* %stack_var_-496, align 8, !insn.addr !61
  %54 = and i64 %53, 4294967295
  %55 = icmp eq i64 %54, 0, !insn.addr !62
  store i64 0, i64* %.reg2mem30, !insn.addr !62
  store i32 0, i32* %storemerge1122.reg2mem, !insn.addr !62
  br i1 %55, label %dec_label_pc_14a4, label %dec_label_pc_1370, !insn.addr !62

dec_label_pc_1370:                                ; preds = %dec_label_pc_133e, %dec_label_pc_1370
  %storemerge1122.reload = load i32, i32* %storemerge1122.reg2mem
  %.reload31 = load i64, i64* %.reg2mem30
  %56 = mul i64 %.reload31, 4, !insn.addr !63
  %57 = add i64 %56, %50, !insn.addr !63
  %58 = inttoptr i64 %57 to i32*, !insn.addr !63
  store i32 -1, i32* %58, align 4, !insn.addr !63
  %59 = add i32 %storemerge1122.reload, 1, !insn.addr !64
  %60 = load i64, i64* %stack_var_-496, align 8, !insn.addr !61
  %61 = and i64 %60, 4294967295
  %62 = sext i32 %59 to i64, !insn.addr !62
  %63 = icmp sgt i64 %61, %62, !insn.addr !62
  store i64 %62, i64* %.reg2mem30, !insn.addr !62
  store i32 %59, i32* %storemerge1122.reg2mem, !insn.addr !62
  br i1 %63, label %dec_label_pc_1370, label %dec_label_pc_1451.preheader, !insn.addr !62

dec_label_pc_1451.preheader:                      ; preds = %dec_label_pc_1370
  %64 = icmp eq i64 %61, 0
  store i64 0, i64* %.reg2mem34, !insn.addr !65
  store i32 0, i32* %storemerge820.reg2mem, !insn.addr !65
  br i1 %64, label %dec_label_pc_14a4, label %dec_label_pc_13b6.lr.ph, !insn.addr !65

dec_label_pc_13b6:                                ; preds = %dec_label_pc_13b6.lr.ph, %dec_label_pc_1431
  %storemerge1018.reload = load i32, i32* %storemerge1018.reg2mem
  %.reload33 = load i64, i64* %.reg2mem32
  %65 = add nsw i64 %.reload33, %87, !insn.addr !66
  %66 = mul i64 %65, 4, !insn.addr !67
  %67 = add i64 %66, %24, !insn.addr !67
  %68 = inttoptr i64 %67 to i32*, !insn.addr !67
  %69 = load i32, i32* %68, align 4, !insn.addr !67
  %70 = icmp eq i32 %69, 0, !insn.addr !68
  br i1 %70, label %dec_label_pc_1431, label %dec_label_pc_13e3, !insn.addr !69

dec_label_pc_13e3:                                ; preds = %dec_label_pc_13b6
  %71 = load i32, i32* %90, align 4, !insn.addr !70
  %72 = mul i64 %.reload33, 4, !insn.addr !71
  %73 = add i64 %72, %50, !insn.addr !71
  %74 = inttoptr i64 %73 to i32*, !insn.addr !71
  %75 = load i32, i32* %74, align 4, !insn.addr !71
  %76 = icmp eq i32 %71, %75, !insn.addr !72
  %77 = icmp eq i1 %76, false, !insn.addr !73
  br i1 %77, label %dec_label_pc_1431, label %dec_label_pc_1405, !insn.addr !73

dec_label_pc_1405:                                ; preds = %dec_label_pc_13e3
  %78 = zext i32 %storemerge1018.reload to i64, !insn.addr !74
  %79 = zext i32 %storemerge820.reload to i64, !insn.addr !75
  %80 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_2068, i64 0, i64 0), i64 %79, i64 %78), !insn.addr !76
  store i64 1, i64* %storemerge9.reg2mem, !insn.addr !77
  br label %dec_label_pc_1504, !insn.addr !77

dec_label_pc_1431:                                ; preds = %dec_label_pc_13e3, %dec_label_pc_13b6
  %81 = add i32 %storemerge1018.reload, 1, !insn.addr !78
  %82 = sext i32 %81 to i64, !insn.addr !79
  %83 = icmp sgt i64 %61, %82, !insn.addr !79
  store i64 %82, i64* %.reg2mem32, !insn.addr !79
  store i32 %81, i32* %storemerge1018.reg2mem, !insn.addr !79
  br i1 %83, label %dec_label_pc_13b6, label %dec_label_pc_144a, !insn.addr !79

dec_label_pc_144a:                                ; preds = %dec_label_pc_1431
  %84 = add i32 %storemerge820.reload, 1, !insn.addr !80
  %85 = sext i32 %84 to i64, !insn.addr !65
  %86 = icmp sgt i64 %61, %85, !insn.addr !65
  store i64 %85, i64* %.reg2mem34, !insn.addr !65
  store i32 %84, i32* %storemerge820.reg2mem, !insn.addr !65
  store i32 0, i32* %storemerge717.reg2mem, !insn.addr !65
  br i1 %86, label %dec_label_pc_13b6.lr.ph, label %dec_label_pc_146f, !insn.addr !65

dec_label_pc_13b6.lr.ph:                          ; preds = %dec_label_pc_1451.preheader, %dec_label_pc_144a
  %storemerge820.reload = load i32, i32* %storemerge820.reg2mem
  %.reload35 = load i64, i64* %.reg2mem34
  %87 = mul nsw i64 %.reload35, 10, !insn.addr !81
  %88 = mul i64 %.reload35, 4
  %89 = add i64 %88, %50
  %90 = inttoptr i64 %89 to i32*
  store i64 0, i64* %.reg2mem32
  store i32 0, i32* %storemerge1018.reg2mem
  br label %dec_label_pc_13b6

dec_label_pc_146f:                                ; preds = %dec_label_pc_144a, %dec_label_pc_146f
  %storemerge717.reload = load i32, i32* %storemerge717.reg2mem
  %91 = call i32 @rand(), !insn.addr !82
  %92 = add i32 %storemerge717.reload, 1, !insn.addr !83
  %93 = load i64, i64* %stack_var_-496, align 8, !insn.addr !84
  %94 = and i64 %93, 4294967295, !insn.addr !84
  %95 = sext i32 %92 to i64, !insn.addr !85
  %96 = icmp sgt i64 %94, %95, !insn.addr !85
  store i32 %92, i32* %storemerge717.reg2mem, !insn.addr !85
  br i1 %96, label %dec_label_pc_146f, label %dec_label_pc_14a4, !insn.addr !85

dec_label_pc_14a4:                                ; preds = %dec_label_pc_146f, %dec_label_pc_1451.preheader, %dec_label_pc_133e
  %97 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2094, i64 0, i64 0)), !insn.addr !86
  %98 = load i64, i64* %stack_var_-496, align 8, !insn.addr !87
  %99 = and i64 %98, 4294967295, !insn.addr !87
  %100 = icmp eq i64 %99, 0, !insn.addr !88
  store i64 0, i64* %.reg2mem36, !insn.addr !88
  store i32 0, i32* %storemerge16.reg2mem, !insn.addr !88
  store i64 0, i64* %storemerge9.reg2mem, !insn.addr !88
  br i1 %100, label %dec_label_pc_1504, label %dec_label_pc_14bf, !insn.addr !88

dec_label_pc_14bf:                                ; preds = %dec_label_pc_14a4, %dec_label_pc_14bf
  %storemerge16.reload = load i32, i32* %storemerge16.reg2mem
  %.reload37 = load i64, i64* %.reg2mem36
  %101 = mul i64 %.reload37, 4, !insn.addr !89
  %102 = add i64 %101, %50, !insn.addr !89
  %103 = inttoptr i64 %102 to i32*, !insn.addr !89
  %104 = load i32, i32* %103, align 4, !insn.addr !89
  %105 = zext i32 %104 to i64, !insn.addr !89
  %106 = zext i32 %storemerge16.reload to i64, !insn.addr !90
  %107 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_20ab, i64 0, i64 0), i64 %106, i64 %105), !insn.addr !91
  %108 = add i32 %storemerge16.reload, 1, !insn.addr !92
  %109 = load i64, i64* %stack_var_-496, align 8, !insn.addr !87
  %110 = and i64 %109, 4294967295, !insn.addr !87
  %111 = sext i32 %108 to i64, !insn.addr !88
  %112 = icmp sgt i64 %110, %111, !insn.addr !88
  store i64 %111, i64* %.reg2mem36, !insn.addr !88
  store i32 %108, i32* %storemerge16.reg2mem, !insn.addr !88
  store i64 0, i64* %storemerge9.reg2mem, !insn.addr !88
  br i1 %112, label %dec_label_pc_14bf, label %dec_label_pc_1504, !insn.addr !88

dec_label_pc_1504:                                ; preds = %dec_label_pc_14bf, %dec_label_pc_14a4, %dec_label_pc_1405
  %storemerge9.reload = load i64, i64* %storemerge9.reg2mem
  %113 = call i64 @__readfsqword(i64 40), !insn.addr !93
  %114 = icmp eq i64 %1, %113, !insn.addr !93
  store i64 %storemerge9.reload, i64* %rax.0.reg2mem, !insn.addr !94
  br i1 %114, label %dec_label_pc_1518, label %dec_label_pc_1513, !insn.addr !94

dec_label_pc_1513:                                ; preds = %dec_label_pc_1504
  call void @__stack_chk_fail(), !insn.addr !95
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !95
  br label %dec_label_pc_1518, !insn.addr !95

dec_label_pc_1518:                                ; preds = %dec_label_pc_1513, %dec_label_pc_1504
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !96

; uselistorder directives
  uselistorder i32 %storemerge16.reload, { 1, 0 }
  uselistorder i64 %.reload35, { 1, 0 }
  uselistorder i32 %storemerge820.reload, { 1, 0 }
  uselistorder i64 %.reload33, { 1, 0 }
  uselistorder i64 %61, { 1, 2, 0, 3 }
  uselistorder i64 %50, { 0, 2, 1, 3, 4 }
  uselistorder i64 %sext4, { 1, 0 }
  uselistorder i64* %stack_var_-496, { 3, 1, 4, 5, 0, 6, 7, 8, 9, 2 }
  uselistorder i64* %stack_var_-492, { 2, 0, 3, 4, 1 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1223.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem30, { 2, 0, 1 }
  uselistorder i32* %storemerge1122.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem32, { 2, 1, 0 }
  uselistorder i32* %storemerge1018.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem34, { 0, 2, 1 }
  uselistorder i32* %storemerge820.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge717.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem36, { 2, 0, 1 }
  uselistorder i32* %storemerge16.reg2mem, { 2, 0, 1 }
  uselistorder i32 0, { 0, 3, 1, 6, 2, 4, 5 }
  uselistorder i64 4294967295, { 3, 2, 4, 5, 1, 6, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 4, 0, 2, 1, 3, 5 }
  uselistorder i64 0, { 0, 17, 18, 1, 2, 9, 19, 20, 4, 15, 16, 3, 10, 5, 11, 13, 14, 6, 12, 21, 22, 23, 24, 25, 26, 27, 28, 30, 8, 7, 31, 29 }
  uselistorder i64 40, { 1, 0, 2 }
  uselistorder label %dec_label_pc_14bf, { 1, 0 }
  uselistorder label %dec_label_pc_146f, { 1, 0 }
  uselistorder label %dec_label_pc_13b6.lr.ph, { 1, 0 }
  uselistorder label %dec_label_pc_1370, { 1, 0 }
  uselistorder label %dec_label_pc_12e0, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_151c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !97

; uselistorder directives
  uselistorder i32 1, { 1, 21, 22, 24, 23, 25, 26, 19, 18, 17, 16, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 20, 15 }
}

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
!29 = !{i64 4590}
!30 = !{i64 4600}
!31 = !{i64 4640}
!32 = !{i64 4670}
!33 = !{i64 4690}
!34 = !{i64 4720}
!35 = !{i64 4725}
!36 = !{i64 4731}
!37 = !{i64 4737}
!38 = !{i64 4749}
!39 = !{i64 4757}
!40 = !{i64 4763}
!41 = !{i64 4769}
!42 = !{i64 4771}
!43 = !{i64 4774}
!44 = !{i64 4780}
!45 = !{i64 4784}
!46 = !{i64 4787}
!47 = !{i64 4790}
!48 = !{i64 4793}
!49 = !{i64 4815}
!50 = !{i64 4912}
!51 = !{i64 4924}
!52 = !{i64 4832}
!53 = !{i64 4848}
!54 = !{i64 4856}
!55 = !{i64 4900}
!56 = !{i64 4905}
!57 = !{i64 4926}
!58 = !{i64 4941}
!59 = !{i64 4949}
!60 = !{i64 4957}
!61 = !{i64 5002}
!62 = !{i64 5014}
!63 = !{i64 4984}
!64 = !{i64 4995}
!65 = !{i64 5213}
!66 = !{i64 5077}
!67 = !{i64 5080}
!68 = !{i64 5087}
!69 = !{i64 5089}
!70 = !{i64 5099}
!71 = !{i64 5114}
!72 = !{i64 5121}
!73 = !{i64 5123}
!74 = !{i64 5125}
!75 = !{i64 5137}
!76 = !{i64 5154}
!77 = !{i64 5164}
!78 = !{i64 5169}
!79 = !{i64 5188}
!80 = !{i64 5194}
!81 = !{i64 5074}
!82 = !{i64 5231}
!83 = !{i64 5263}
!84 = !{i64 5270}
!85 = !{i64 5282}
!86 = !{i64 5294}
!87 = !{i64 5361}
!88 = !{i64 5373}
!89 = !{i64 5319}
!90 = !{i64 5332}
!91 = !{i64 5349}
!92 = !{i64 5354}
!93 = !{i64 5384}
!94 = !{i64 5393}
!95 = !{i64 5395}
!96 = !{i64 5401}
!97 = !{i64 5416}
