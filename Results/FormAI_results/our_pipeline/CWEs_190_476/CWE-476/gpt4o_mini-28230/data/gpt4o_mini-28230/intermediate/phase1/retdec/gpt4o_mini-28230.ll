source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [21 x i8] c"Enter first string: \00"
@global_var_201d = constant [29 x i8] c"Error reading first string.\0A\00"
@global_var_203c = constant [22 x i8] c"Enter second string: \00"
@global_var_2052 = constant [30 x i8] c"Error reading second string.\0A\00"
@global_var_2070 = constant [55 x i8] c"The Levenshtein Distance between \22%s\22 and \22%s\22 is: %d\0A\00"
@0 = external global i32
@global_var_4048 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_4040 = local_unnamed_addr global %_IO_FILE* null
@1 = internal constant [2 x i8] c"\0A\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_203a = constant [2 x i8] c"\0A\00"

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

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1100(i8* %s, i8* %reject) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @strcspn(i8* %s, i8* %reject), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i8* @function_1110(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5337, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16400, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4048, align 1, !insn.addr !19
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
  store i8 1, i8* @global_var_4048, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8* @global_var_4048, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @min(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_1229:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !30
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = trunc i64 %arg2 to i32, !insn.addr !32
  %2 = icmp slt i32 %0, %1, !insn.addr !33
  br i1 %2, label %dec_label_pc_1242, label %dec_label_pc_124f, !insn.addr !33

dec_label_pc_1242:                                ; preds = %dec_label_pc_1229
  %3 = sub i32 %arg3, %0, !insn.addr !34
  %4 = xor i32 %0, %arg3, !insn.addr !34
  %5 = xor i32 %3, %arg3, !insn.addr !34
  %6 = and i32 %5, %4, !insn.addr !34
  %7 = icmp slt i32 %6, 0, !insn.addr !34
  %8 = icmp eq i32 %3, 0, !insn.addr !34
  %9 = icmp slt i32 %3, 0, !insn.addr !34
  %10 = icmp ne i1 %9, %7, !insn.addr !35
  %11 = or i1 %8, %10, !insn.addr !35
  %12 = select i1 %11, i32 %arg3, i32 %0, !insn.addr !35
  store i32 %12, i32* %storemerge.in.reg2mem, !insn.addr !36
  br label %dec_label_pc_125a, !insn.addr !36

dec_label_pc_124f:                                ; preds = %dec_label_pc_1229
  %13 = sub i32 %arg3, %1, !insn.addr !37
  %14 = xor i32 %1, %arg3, !insn.addr !37
  %15 = xor i32 %13, %arg3, !insn.addr !37
  %16 = and i32 %15, %14, !insn.addr !37
  %17 = icmp slt i32 %16, 0, !insn.addr !37
  %18 = icmp eq i32 %13, 0, !insn.addr !37
  %19 = icmp slt i32 %13, 0, !insn.addr !37
  %20 = icmp ne i1 %19, %17, !insn.addr !38
  %21 = or i1 %18, %20, !insn.addr !38
  %22 = select i1 %21, i32 %arg3, i32 %1, !insn.addr !38
  store i32 %22, i32* %storemerge.in.reg2mem, !insn.addr !38
  br label %dec_label_pc_125a, !insn.addr !38

dec_label_pc_125a:                                ; preds = %dec_label_pc_124f, %dec_label_pc_1242
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = zext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !39

; uselistorder directives
  uselistorder i32 %13, { 1, 2, 0 }
  uselistorder i32 %3, { 1, 2, 0 }
  uselistorder i32 %1, { 1, 2, 0, 3 }
  uselistorder i32 %0, { 2, 0, 1, 3 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 %arg3, { 6, 2, 3, 7, 5, 1, 0, 4 }
}

define i64 @levenshtein_distance(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_125c:
  %storemerge6.reg2mem = alloca i32, !insn.addr !40
  %storemerge18.reg2mem = alloca i32, !insn.addr !40
  %storemerge27.reg2mem = alloca i32, !insn.addr !40
  %storemerge39.reg2mem = alloca i32, !insn.addr !40
  %storemerge410.reg2mem = alloca i32, !insn.addr !40
  %storemerge511.reg2mem = alloca i32, !insn.addr !40
  %0 = bitcast i64* %arg1 to i8*, !insn.addr !41
  %1 = call i32 @strlen(i8* %0), !insn.addr !41
  %2 = bitcast i64* %arg2 to i8*, !insn.addr !42
  %3 = call i32 @strlen(i8* %2), !insn.addr !42
  %4 = mul i32 %1, 8, !insn.addr !43
  %5 = add i32 %4, 8, !insn.addr !44
  %6 = call i64* @malloc(i32 %5), !insn.addr !45
  %7 = ptrtoint i64* %6 to i64, !insn.addr !45
  %8 = icmp slt i32 %1, 0
  br i1 %8, label %dec_label_pc_1340.preheader, label %dec_label_pc_12b0.lr.ph, !insn.addr !46

dec_label_pc_12b0.lr.ph:                          ; preds = %dec_label_pc_125c
  %9 = mul i32 %3, 4, !insn.addr !47
  %10 = add i32 %9, 4, !insn.addr !48
  store i32 0, i32* %storemerge511.reg2mem
  br label %dec_label_pc_12b0

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12b0.lr.ph, %dec_label_pc_12b0
  %storemerge511.reload = load i32, i32* %storemerge511.reg2mem
  %11 = sext i32 %storemerge511.reload to i64, !insn.addr !49
  %12 = mul i64 %11, 8, !insn.addr !50
  %13 = add i64 %12, %7, !insn.addr !51
  %14 = call i64* @malloc(i32 %10), !insn.addr !52
  %15 = ptrtoint i64* %14 to i64, !insn.addr !52
  %16 = inttoptr i64 %13 to i64*, !insn.addr !53
  store i64 %15, i64* %16, align 8, !insn.addr !53
  %17 = add i32 %storemerge511.reload, 1, !insn.addr !54
  %18 = icmp sgt i32 %17, %1, !insn.addr !46
  store i32 %17, i32* %storemerge511.reg2mem, !insn.addr !46
  store i32 0, i32* %storemerge410.reg2mem, !insn.addr !46
  br i1 %18, label %dec_label_pc_12f2, label %dec_label_pc_12b0, !insn.addr !46

dec_label_pc_12f2:                                ; preds = %dec_label_pc_12b0, %dec_label_pc_12f2
  %storemerge410.reload = load i32, i32* %storemerge410.reg2mem
  %19 = sext i32 %storemerge410.reload to i64, !insn.addr !55
  %20 = mul i64 %19, 8, !insn.addr !56
  %21 = add i64 %20, %7, !insn.addr !57
  %22 = inttoptr i64 %21 to i64*, !insn.addr !58
  %23 = load i64, i64* %22, align 8, !insn.addr !58
  %24 = inttoptr i64 %23 to i32*, !insn.addr !59
  store i32 %storemerge410.reload, i32* %24, align 4, !insn.addr !59
  %25 = add i32 %storemerge410.reload, 1, !insn.addr !60
  %26 = icmp sgt i32 %25, %1, !insn.addr !61
  store i32 %25, i32* %storemerge410.reg2mem, !insn.addr !61
  br i1 %26, label %dec_label_pc_1340.preheader, label %dec_label_pc_12f2, !insn.addr !61

dec_label_pc_1340.preheader:                      ; preds = %dec_label_pc_12f2, %dec_label_pc_125c
  %27 = icmp slt i32 %3, 0, !insn.addr !62
  store i32 0, i32* %storemerge39.reg2mem, !insn.addr !62
  br i1 %27, label %dec_label_pc_145b.preheader, label %dec_label_pc_1323, !insn.addr !62

dec_label_pc_1323:                                ; preds = %dec_label_pc_1340.preheader, %dec_label_pc_1323
  %storemerge39.reload = load i32, i32* %storemerge39.reg2mem
  %28 = load i64, i64* %6, align 8, !insn.addr !63
  %29 = sext i32 %storemerge39.reload to i64, !insn.addr !64
  %30 = mul i64 %29, 4, !insn.addr !65
  %31 = add i64 %30, %28, !insn.addr !66
  %32 = inttoptr i64 %31 to i32*, !insn.addr !67
  store i32 %storemerge39.reload, i32* %32, align 4, !insn.addr !67
  %33 = add i32 %storemerge39.reload, 1, !insn.addr !68
  %34 = icmp sgt i32 %33, %3, !insn.addr !62
  store i32 %33, i32* %storemerge39.reg2mem, !insn.addr !62
  br i1 %34, label %dec_label_pc_145b.preheader, label %dec_label_pc_1323, !insn.addr !62

dec_label_pc_145b.preheader:                      ; preds = %dec_label_pc_1323, %dec_label_pc_1340.preheader
  %35 = icmp slt i32 %1, 1, !insn.addr !69
  br i1 %35, label %dec_label_pc_1467, label %dec_label_pc_144b.preheader.lr.ph, !insn.addr !69

dec_label_pc_144b.preheader.lr.ph:                ; preds = %dec_label_pc_145b.preheader
  %36 = ptrtoint i64* %arg2 to i64
  %37 = ptrtoint i64* %arg1 to i64
  %38 = icmp slt i32 %3, 1, !insn.addr !70
  %39 = add i64 %37, -1
  %40 = add i64 %36, -1
  store i32 1, i32* %storemerge18.reg2mem
  br label %dec_label_pc_144b.preheader

dec_label_pc_1360:                                ; preds = %dec_label_pc_1360.lr.ph, %dec_label_pc_1360
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %41 = load i8, i8* %77, align 1, !insn.addr !71
  %42 = sext i32 %storemerge27.reload to i64, !insn.addr !72
  %43 = add i64 %40, %42, !insn.addr !73
  %44 = inttoptr i64 %43 to i8*, !insn.addr !74
  %45 = load i8, i8* %44, align 1, !insn.addr !74
  %46 = icmp eq i8 %41, %45, !insn.addr !75
  %47 = icmp eq i1 %46, false, !insn.addr !76
  %48 = zext i1 %47 to i32, !insn.addr !77
  %49 = load i64, i64* %81, align 8, !insn.addr !78
  %50 = mul i64 %42, 4, !insn.addr !79
  %51 = add nsw i64 %50, -4, !insn.addr !80
  %52 = add i64 %49, %51, !insn.addr !81
  %53 = inttoptr i64 %52 to i32*, !insn.addr !82
  %54 = load i32, i32* %53, align 4, !insn.addr !82
  %55 = add i32 %54, %48, !insn.addr !83
  %56 = load i64, i64* %82, align 8, !insn.addr !84
  %57 = add i64 %56, %51, !insn.addr !85
  %58 = inttoptr i64 %57 to i32*, !insn.addr !86
  %59 = load i32, i32* %58, align 4, !insn.addr !86
  %60 = add i32 %59, 1, !insn.addr !87
  %61 = add i64 %49, %50, !insn.addr !88
  %62 = inttoptr i64 %61 to i32*, !insn.addr !89
  %63 = load i32, i32* %62, align 4, !insn.addr !89
  %64 = add i32 %63, 1, !insn.addr !90
  %65 = add i64 %56, %50, !insn.addr !91
  %66 = zext i32 %60 to i64, !insn.addr !92
  %67 = zext i32 %64 to i64, !insn.addr !93
  %68 = call i64 @min(i64 %67, i64 %66, i32 %55), !insn.addr !94
  %69 = trunc i64 %68 to i32, !insn.addr !95
  %70 = inttoptr i64 %65 to i32*, !insn.addr !95
  store i32 %69, i32* %70, align 4, !insn.addr !95
  %71 = add i32 %storemerge27.reload, 1, !insn.addr !96
  %72 = icmp sgt i32 %71, %3, !insn.addr !70
  store i32 %71, i32* %storemerge27.reg2mem, !insn.addr !70
  br i1 %72, label %dec_label_pc_1457, label %dec_label_pc_1360, !insn.addr !70

dec_label_pc_1457:                                ; preds = %dec_label_pc_1360, %dec_label_pc_144b.preheader
  %73 = add i32 %storemerge18.reload, 1, !insn.addr !97
  %74 = icmp sgt i32 %73, %1, !insn.addr !69
  store i32 %73, i32* %storemerge18.reg2mem, !insn.addr !69
  br i1 %74, label %dec_label_pc_1467, label %dec_label_pc_144b.preheader, !insn.addr !69

dec_label_pc_144b.preheader:                      ; preds = %dec_label_pc_144b.preheader.lr.ph, %dec_label_pc_1457
  %storemerge18.reload = load i32, i32* %storemerge18.reg2mem
  br i1 %38, label %dec_label_pc_1457, label %dec_label_pc_1360.lr.ph, !insn.addr !70

dec_label_pc_1360.lr.ph:                          ; preds = %dec_label_pc_144b.preheader
  %75 = sext i32 %storemerge18.reload to i64, !insn.addr !98
  %76 = add i64 %39, %75, !insn.addr !99
  %77 = inttoptr i64 %76 to i8*, !insn.addr !71
  %78 = mul i64 %75, 8, !insn.addr !100
  %79 = add i64 %78, %7
  %80 = add i64 %79, -8, !insn.addr !101
  %81 = inttoptr i64 %80 to i64*, !insn.addr !78
  %82 = inttoptr i64 %79 to i64*, !insn.addr !84
  store i32 1, i32* %storemerge27.reg2mem
  br label %dec_label_pc_1360

dec_label_pc_1467:                                ; preds = %dec_label_pc_1457, %dec_label_pc_145b.preheader
  %83 = sext i32 %1 to i64, !insn.addr !102
  %84 = mul i64 %83, 8, !insn.addr !103
  %85 = add i64 %84, %7, !insn.addr !104
  %86 = inttoptr i64 %85 to i64*, !insn.addr !105
  %87 = load i64, i64* %86, align 8, !insn.addr !105
  %88 = sext i32 %3 to i64, !insn.addr !106
  %89 = mul i64 %88, 4, !insn.addr !107
  %90 = add i64 %87, %89, !insn.addr !108
  %91 = inttoptr i64 %90 to i32*, !insn.addr !109
  %92 = load i32, i32* %91, align 4, !insn.addr !109
  store i32 0, i32* %storemerge6.reg2mem, !insn.addr !110
  br i1 %8, label %dec_label_pc_14c4, label %dec_label_pc_1499, !insn.addr !110

dec_label_pc_1499:                                ; preds = %dec_label_pc_1467, %dec_label_pc_1499
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %93 = sext i32 %storemerge6.reload to i64, !insn.addr !111
  %94 = mul i64 %93, 8, !insn.addr !112
  %95 = add i64 %94, %7, !insn.addr !113
  %96 = inttoptr i64 %95 to i64*, !insn.addr !114
  %97 = load i64, i64* %96, align 8, !insn.addr !114
  %98 = inttoptr i64 %97 to i64*, !insn.addr !115
  call void @free(i64* %98), !insn.addr !115
  %99 = add i32 %storemerge6.reload, 1, !insn.addr !116
  %100 = icmp sgt i32 %99, %1, !insn.addr !110
  store i32 %99, i32* %storemerge6.reg2mem, !insn.addr !110
  br i1 %100, label %dec_label_pc_14c4, label %dec_label_pc_1499, !insn.addr !110

dec_label_pc_14c4:                                ; preds = %dec_label_pc_1499, %dec_label_pc_1467
  call void @free(i64* %6), !insn.addr !117
  %101 = zext i32 %92 to i64, !insn.addr !118
  ret i64 %101, !insn.addr !119

; uselistorder directives
  uselistorder i32 %storemerge18.reload, { 1, 0 }
  uselistorder i64 %50, { 2, 1, 0 }
  uselistorder i32 %storemerge39.reload, { 0, 2, 1 }
  uselistorder i64 %7, { 1, 0, 2, 3, 4 }
  uselistorder i32 %3, { 4, 3, 1, 5, 2, 0 }
  uselistorder i32 %1, { 3, 5, 4, 1, 6, 7, 2, 0 }
  uselistorder i32* %storemerge511.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge410.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge39.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge27.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge6.reg2mem, { 2, 0, 1 }
  uselistorder i32 4, { 1, 0 }
  uselistorder i32 0, { 0, 1, 4, 2, 3, 5, 6, 7, 8, 9, 10, 11 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 8, { 1, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i64* %arg2, { 1, 0 }
  uselistorder i64* %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1499, { 1, 0 }
  uselistorder label %dec_label_pc_144b.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1457, { 1, 0 }
  uselistorder label %dec_label_pc_1323, { 1, 0 }
  uselistorder label %dec_label_pc_12f2, { 1, 0 }
  uselistorder label %dec_label_pc_12b0, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14d9:
  %rax.1.reg2mem = alloca i64, !insn.addr !120
  %rax.0.reg2mem = alloca i64, !insn.addr !120
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !121
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !122
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !123
  %3 = bitcast i64* %stack_var_-232 to i8*, !insn.addr !124
  %4 = call i8* @fgets(i8* nonnull %3, i32 100, %_IO_FILE* %2), !insn.addr !124
  %5 = icmp eq i8* %4, null, !insn.addr !125
  %6 = icmp eq i1 %5, false, !insn.addr !126
  br i1 %6, label %dec_label_pc_1558, label %dec_label_pc_152b, !insn.addr !126

dec_label_pc_152b:                                ; preds = %dec_label_pc_14d9
  %7 = load %_IO_FILE*, %_IO_FILE** @global_var_4040, align 8, !insn.addr !127
  %8 = call i32 @fwrite(i64* bitcast ([29 x i8]* @global_var_201d to i64*), i32 1, i32 28, %_IO_FILE* %7), !insn.addr !128
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !129
  br label %dec_label_pc_1638, !insn.addr !129

dec_label_pc_1558:                                ; preds = %dec_label_pc_14d9
  %9 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !130
  %10 = call i32 @strcspn(i8* nonnull %3, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_203a, i64 0, i64 0)), !insn.addr !131
  %11 = sext i32 %10 to i64, !insn.addr !131
  %12 = add i64 %9, -224, !insn.addr !132
  %13 = add i64 %12, %11, !insn.addr !132
  %14 = inttoptr i64 %13 to i8*, !insn.addr !132
  store i8 0, i8* %14, align 1, !insn.addr !132
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_203c, i64 0, i64 0)), !insn.addr !133
  %16 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !134
  %17 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !135
  %18 = call i8* @fgets(i8* nonnull %17, i32 100, %_IO_FILE* %16), !insn.addr !135
  %19 = icmp eq i8* %18, null, !insn.addr !136
  %20 = icmp eq i1 %19, false, !insn.addr !137
  br i1 %20, label %dec_label_pc_15d4, label %dec_label_pc_15aa, !insn.addr !137

dec_label_pc_15aa:                                ; preds = %dec_label_pc_1558
  %21 = load %_IO_FILE*, %_IO_FILE** @global_var_4040, align 8, !insn.addr !138
  %22 = call i32 @fwrite(i64* bitcast ([30 x i8]* @global_var_2052 to i64*), i32 1, i32 29, %_IO_FILE* %21), !insn.addr !139
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !140
  br label %dec_label_pc_1638, !insn.addr !140

dec_label_pc_15d4:                                ; preds = %dec_label_pc_1558
  %23 = call i32 @strcspn(i8* nonnull %17, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_203a, i64 0, i64 0)), !insn.addr !141
  %24 = sext i32 %23 to i64, !insn.addr !141
  %25 = add i64 %9, -112, !insn.addr !142
  %26 = add i64 %25, %24, !insn.addr !142
  %27 = inttoptr i64 %26 to i8*, !insn.addr !142
  store i8 0, i8* %27, align 1, !insn.addr !142
  %28 = call i64 @levenshtein_distance(i64* nonnull %stack_var_-232, i64* nonnull %stack_var_-120), !insn.addr !143
  %29 = and i64 %28, 4294967295, !insn.addr !144
  %30 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([55 x i8], [55 x i8]* @global_var_2070, i64 0, i64 0), i64* nonnull %stack_var_-232, i64* nonnull %stack_var_-120, i64 %29), !insn.addr !145
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !146
  br label %dec_label_pc_1638, !insn.addr !146

dec_label_pc_1638:                                ; preds = %dec_label_pc_15d4, %dec_label_pc_15aa, %dec_label_pc_152b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %31 = call i64 @__readfsqword(i64 40), !insn.addr !147
  %32 = icmp eq i64 %0, %31, !insn.addr !147
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !148
  br i1 %32, label %dec_label_pc_164c, label %dec_label_pc_1647, !insn.addr !148

dec_label_pc_1647:                                ; preds = %dec_label_pc_1638
  call void @__stack_chk_fail(), !insn.addr !149
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !149
  br label %dec_label_pc_164c, !insn.addr !149

dec_label_pc_164c:                                ; preds = %dec_label_pc_1647, %dec_label_pc_1638
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !150

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i8 0, { 1, 2, 3, 0 }
  uselistorder i32 (i8*, i8*)* @strcspn, { 1, 0, 2 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4040, { 1, 0 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 7, 8, 9, 10, 2, 3, 11, 12, 13, 4, 1, 14, 5, 6 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1650:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !151

; uselistorder directives
  uselistorder i32 1, { 1, 16, 17, 21, 20, 19, 3, 2, 23, 7, 26, 24, 25, 18, 5, 14, 15, 27, 28, 29, 11, 10, 9, 8, 6, 4, 12, 0, 22, 13 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @strcspn(i8*, i8*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!30 = !{i64 4649}
!31 = !{i64 4657}
!32 = !{i64 4660}
!33 = !{i64 4672}
!34 = !{i64 4680}
!35 = !{i64 4682}
!36 = !{i64 4685}
!37 = !{i64 4693}
!38 = !{i64 4695}
!39 = !{i64 4699}
!40 = !{i64 4700}
!41 = !{i64 4728}
!42 = !{i64 4743}
!43 = !{i64 4754}
!44 = !{i64 4759}
!45 = !{i64 4766}
!46 = !{i64 4839}
!47 = !{i64 4787}
!48 = !{i64 4792}
!49 = !{i64 4799}
!50 = !{i64 4802}
!51 = !{i64 4814}
!52 = !{i64 4821}
!53 = !{i64 4826}
!54 = !{i64 4829}
!55 = !{i64 4853}
!56 = !{i64 4855}
!57 = !{i64 4867}
!58 = !{i64 4870}
!59 = !{i64 4876}
!60 = !{i64 4878}
!61 = !{i64 4888}
!62 = !{i64 4934}
!63 = !{i64 4903}
!64 = !{i64 4909}
!65 = !{i64 4912}
!66 = !{i64 4916}
!67 = !{i64 4922}
!68 = !{i64 4924}
!69 = !{i64 5217}
!70 = !{i64 5201}
!71 = !{i64 4976}
!72 = !{i64 4982}
!73 = !{i64 4992}
!74 = !{i64 4995}
!75 = !{i64 4998}
!76 = !{i64 5000}
!77 = !{i64 5006}
!78 = !{i64 5029}
!79 = !{i64 5038}
!80 = !{i64 5042}
!81 = !{i64 5046}
!82 = !{i64 5049}
!83 = !{i64 5054}
!84 = !{i64 5076}
!85 = !{i64 5093}
!86 = !{i64 5096}
!87 = !{i64 5098}
!88 = !{i64 5134}
!89 = !{i64 5137}
!90 = !{i64 5139}
!91 = !{i64 5176}
!92 = !{i64 5180}
!93 = !{i64 5182}
!94 = !{i64 5184}
!95 = !{i64 5189}
!96 = !{i64 5191}
!97 = !{i64 5207}
!98 = !{i64 4963}
!99 = !{i64 4973}
!100 = !{i64 5014}
!101 = !{i64 5026}
!102 = !{i64 5226}
!103 = !{i64 5228}
!104 = !{i64 5240}
!105 = !{i64 5243}
!106 = !{i64 5249}
!107 = !{i64 5252}
!108 = !{i64 5256}
!109 = !{i64 5259}
!110 = !{i64 5314}
!111 = !{i64 5276}
!112 = !{i64 5278}
!113 = !{i64 5290}
!114 = !{i64 5293}
!115 = !{i64 5299}
!116 = !{i64 5304}
!117 = !{i64 5323}
!118 = !{i64 5328}
!119 = !{i64 5336}
!120 = !{i64 5337}
!121 = !{i64 5352}
!122 = !{i64 5382}
!123 = !{i64 5387}
!124 = !{i64 5409}
!125 = !{i64 5414}
!126 = !{i64 5417}
!127 = !{i64 5419}
!128 = !{i64 5449}
!129 = !{i64 5459}
!130 = !{i64 5342}
!131 = !{i64 5484}
!132 = !{i64 5489}
!133 = !{i64 5512}
!134 = !{i64 5517}
!135 = !{i64 5536}
!136 = !{i64 5541}
!137 = !{i64 5544}
!138 = !{i64 5546}
!139 = !{i64 5576}
!140 = !{i64 5586}
!141 = !{i64 5605}
!142 = !{i64 5610}
!143 = !{i64 5632}
!144 = !{i64 5643}
!145 = !{i64 5678}
!146 = !{i64 5683}
!147 = !{i64 5692}
!148 = !{i64 5701}
!149 = !{i64 5703}
!150 = !{i64 5709}
!151 = !{i64 5724}
