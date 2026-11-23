source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [59 x i8] c"Welcome to the Cybernetic Levenshtein Distance Calculator!\00"
@global_var_2048 = constant [44 x i8] c"Enter the original string (max length %d): \00"
@global_var_2078 = constant [51 x i8] c"Now enter the transformed string (max length %d): \00"
@global_var_20b0 = constant [37 x i8] c"\0A--- Levenshtein Distance Result ---\00"
@global_var_20d5 = constant [21 x i8] c"Original String: %s\0A\00"
@global_var_20ea = constant [24 x i8] c"Transformed String: %s\0A\00"
@global_var_2102 = constant [26 x i8] c"Levenshtein Distance: %d\0A\00"
@global_var_2120 = constant [86 x i8] c"Thanks for using the Cybernetic Levenshtein Distance Calculator! Until we meet again!\00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0
@global_var_3e8 = global i32 0
@1 = internal constant [2 x i8] c"\0A\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_3e9 = external global i128
@global_var_2074 = constant [2 x i8] c"\0A\00"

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
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1110(i8* %s, i8* %reject) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @strcspn(i8* %s, i8* %reject), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i8* @function_1120(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4649, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (%_IO_FILE** @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4018, align 1, !insn.addr !19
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
  store i8 1, i8* @global_var_4018, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1229:
  %0 = alloca i8*
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %1 = load i8*, i8** %0
  %stack_var_-56 = alloca i8*, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %3 = bitcast i8** %stack_var_-56 to i64*, !insn.addr !32
  %4 = call i64 @initializeData(i64* nonnull %3), !insn.addr !32
  %5 = call i32 @puts(i8* getelementptr inbounds ([59 x i8], [59 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !33
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_2048, i64 0, i64 0), i64 ptrtoint (i32* @global_var_3e8 to i64)), !insn.addr !34
  %7 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !35
  %8 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !36
  %9 = call i8* @fgets(i8* %8, i32 ptrtoint (i32* @global_var_3e8 to i32), %_IO_FILE* %7), !insn.addr !37
  %10 = load i8*, i8** %stack_var_-56, align 8
  %11 = ptrtoint i8* %10 to i64, !insn.addr !38
  %12 = call i32 @strcspn(i8* %10, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2074, i64 0, i64 0)), !insn.addr !39
  %13 = sext i32 %12 to i64, !insn.addr !39
  %14 = add i64 %13, %11, !insn.addr !40
  %15 = inttoptr i64 %14 to i8*, !insn.addr !41
  store i8 0, i8* %15, align 1, !insn.addr !41
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([51 x i8], [51 x i8]* @global_var_2078, i64 0, i64 0), i64 ptrtoint (i32* @global_var_3e8 to i64)), !insn.addr !42
  %17 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !43
  %18 = call i8* @fgets(i8* %1, i32 ptrtoint (i32* @global_var_3e8 to i32), %_IO_FILE* %17), !insn.addr !44
  %19 = ptrtoint i8* %1 to i64, !insn.addr !45
  %20 = call i32 @strcspn(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2074, i64 0, i64 0)), !insn.addr !46
  %21 = sext i32 %20 to i64, !insn.addr !46
  %22 = add i64 %21, %19, !insn.addr !47
  %23 = inttoptr i64 %22 to i8*, !insn.addr !48
  store i8 0, i8* %23, align 1, !insn.addr !48
  %24 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !49
  %25 = ptrtoint i8* %24 to i64, !insn.addr !49
  %26 = call i64 @levenshteinDistance(i64 %25, i64 %19), !insn.addr !50
  %27 = call i64 @displayResult(i64* nonnull %3), !insn.addr !51
  %28 = load i8*, i8** %stack_var_-56, align 8, !insn.addr !52
  %29 = bitcast i8* %28 to i64*
  call void @free(i64* %29), !insn.addr !53
  %30 = bitcast i8* %1 to i64*
  call void @free(i64* %30), !insn.addr !54
  %31 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %32 = icmp eq i64 %2, %31, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %32, label %dec_label_pc_1355, label %dec_label_pc_1350, !insn.addr !56

dec_label_pc_1350:                                ; preds = %dec_label_pc_1229
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1355, !insn.addr !57

dec_label_pc_1355:                                ; preds = %dec_label_pc_1350, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i64 %19, { 1, 0 }
  uselistorder i8** %stack_var_-56, { 3, 2, 1, 0, 4 }
  uselistorder i8* %1, { 3, 0, 1, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i8 0, { 1, 2, 3, 0 }
  uselistorder i32 (i8*, i8*)* @strcspn, { 1, 0, 2 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4010, { 2, 1, 0 }
  uselistorder i64 ptrtoint (i32* @global_var_3e8 to i64), { 1, 0 }
}

define i64 @min(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_135b:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !59
  %0 = trunc i64 %arg1 to i32, !insn.addr !60
  %1 = trunc i64 %arg2 to i32, !insn.addr !61
  %2 = icmp slt i32 %0, %1, !insn.addr !62
  br i1 %2, label %dec_label_pc_1374, label %dec_label_pc_1381, !insn.addr !62

dec_label_pc_1374:                                ; preds = %dec_label_pc_135b
  %3 = sub i32 %arg3, %0, !insn.addr !63
  %4 = xor i32 %0, %arg3, !insn.addr !63
  %5 = xor i32 %3, %arg3, !insn.addr !63
  %6 = and i32 %5, %4, !insn.addr !63
  %7 = icmp slt i32 %6, 0, !insn.addr !63
  %8 = icmp eq i32 %3, 0, !insn.addr !63
  %9 = icmp slt i32 %3, 0, !insn.addr !63
  %10 = icmp ne i1 %9, %7, !insn.addr !64
  %11 = or i1 %8, %10, !insn.addr !64
  %12 = select i1 %11, i32 %arg3, i32 %0, !insn.addr !64
  store i32 %12, i32* %storemerge.in.reg2mem, !insn.addr !65
  br label %dec_label_pc_138c, !insn.addr !65

dec_label_pc_1381:                                ; preds = %dec_label_pc_135b
  %13 = sub i32 %arg3, %1, !insn.addr !66
  %14 = xor i32 %1, %arg3, !insn.addr !66
  %15 = xor i32 %13, %arg3, !insn.addr !66
  %16 = and i32 %15, %14, !insn.addr !66
  %17 = icmp slt i32 %16, 0, !insn.addr !66
  %18 = icmp eq i32 %13, 0, !insn.addr !66
  %19 = icmp slt i32 %13, 0, !insn.addr !66
  %20 = icmp ne i1 %19, %17, !insn.addr !67
  %21 = or i1 %18, %20, !insn.addr !67
  %22 = select i1 %21, i32 %arg3, i32 %1, !insn.addr !67
  store i32 %22, i32* %storemerge.in.reg2mem, !insn.addr !67
  br label %dec_label_pc_138c, !insn.addr !67

dec_label_pc_138c:                                ; preds = %dec_label_pc_1381, %dec_label_pc_1374
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = zext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !68

; uselistorder directives
  uselistorder i32 %13, { 1, 2, 0 }
  uselistorder i32 %3, { 1, 2, 0 }
  uselistorder i32 %1, { 1, 2, 0, 3 }
  uselistorder i32 %0, { 2, 0, 1, 3 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 %arg3, { 6, 2, 3, 7, 5, 1, 0, 4 }
}

define i64 @levenshteinDistance(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_138e:
  %rax.0.reg2mem = alloca i64, !insn.addr !69
  %.pre-phi.reg2mem = alloca i64, !insn.addr !69
  %storemerge.off013.reg2mem = alloca i32, !insn.addr !69
  %storemerge.off01014.reg2mem = alloca i64, !insn.addr !69
  %storemerge312.reg2mem = alloca i32, !insn.addr !69
  %rsp.0.reg2mem = alloca i64, !insn.addr !69
  %stack_var_-4005896 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !70
  %1 = ptrtoint i64* %stack_var_-4005896 to i64, !insn.addr !71
  store i64 %0, i64* %rsp.0.reg2mem, !insn.addr !71
  br label %dec_label_pc_139e, !insn.addr !71

dec_label_pc_139e:                                ; preds = %dec_label_pc_139e, %dec_label_pc_138e
  %rsp.0.reload = load i64, i64* %rsp.0.reg2mem
  %2 = add i64 %rsp.0.reload, -4096, !insn.addr !72
  %3 = icmp eq i64 %2, %1, !insn.addr !73
  %4 = icmp eq i1 %3, false, !insn.addr !74
  store i64 %2, i64* %rsp.0.reg2mem, !insn.addr !74
  br i1 %4, label %dec_label_pc_139e, label %dec_label_pc_13af, !insn.addr !74

dec_label_pc_13af:                                ; preds = %dec_label_pc_139e
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !75
  %6 = inttoptr i64 %arg1 to i8*, !insn.addr !76
  %7 = call i32 @strlen(i8* %6), !insn.addr !76
  %8 = inttoptr i64 %arg2 to i8*, !insn.addr !77
  %9 = call i32 @strlen(i8* %8), !insn.addr !77
  %10 = icmp slt i32 %7, 0, !insn.addr !78
  br i1 %10, label %dec_label_pc_13af.dec_label_pc_15df_crit_edge, label %dec_label_pc_15b4.preheader.lr.ph, !insn.addr !78

dec_label_pc_13af.dec_label_pc_15df_crit_edge:    ; preds = %dec_label_pc_13af
  %.pre = add i64 %0, -4008016, !insn.addr !79
  store i64 %.pre, i64* %.pre-phi.reg2mem
  br label %dec_label_pc_15df

dec_label_pc_15b4.preheader.lr.ph:                ; preds = %dec_label_pc_13af
  %11 = icmp slt i32 %9, 0, !insn.addr !80
  %12 = add i64 %0, -4008016
  %13 = add i64 %arg1, -1
  %14 = add i64 %arg2, -1
  store i64 0, i64* %storemerge.off01014.reg2mem
  store i32 0, i32* %storemerge.off013.reg2mem
  br label %dec_label_pc_15b4.preheader

dec_label_pc_141b:                                ; preds = %dec_label_pc_141b.lr.ph, %dec_label_pc_15ad
  %storemerge312.reload = load i32, i32* %storemerge312.reg2mem
  br i1 %69, label %dec_label_pc_1451, label %dec_label_pc_1424, !insn.addr !81

dec_label_pc_1424:                                ; preds = %dec_label_pc_141b
  %15 = sext i32 %storemerge312.reload to i64, !insn.addr !82
  %16 = add i64 %70, %15, !insn.addr !83
  %17 = mul i64 %16, 4, !insn.addr !84
  %18 = add i64 %17, %12, !insn.addr !84
  %19 = inttoptr i64 %18 to i32*, !insn.addr !84
  store i32 %storemerge312.reload, i32* %19, align 4, !insn.addr !84
  br label %dec_label_pc_15ad, !insn.addr !85

dec_label_pc_1451:                                ; preds = %dec_label_pc_141b
  %20 = icmp eq i32 %storemerge312.reload, 0, !insn.addr !86
  %21 = icmp eq i1 %20, false, !insn.addr !87
  br i1 %21, label %dec_label_pc_1487, label %dec_label_pc_145a, !insn.addr !87

dec_label_pc_145a:                                ; preds = %dec_label_pc_1451
  %22 = sext i32 %storemerge312.reload to i64, !insn.addr !88
  %23 = add i64 %70, %22, !insn.addr !89
  %24 = mul i64 %23, 4, !insn.addr !90
  %25 = add i64 %24, %12, !insn.addr !90
  %26 = inttoptr i64 %25 to i32*, !insn.addr !90
  store i32 %storemerge.off013.reload, i32* %26, align 4, !insn.addr !90
  br label %dec_label_pc_15ad, !insn.addr !91

dec_label_pc_1487:                                ; preds = %dec_label_pc_1451
  %27 = load i8, i8* %72, align 1, !insn.addr !92
  %28 = sext i32 %storemerge312.reload to i64, !insn.addr !93
  %29 = add i64 %14, %28, !insn.addr !94
  %30 = inttoptr i64 %29 to i8*, !insn.addr !95
  %31 = load i8, i8* %30, align 1, !insn.addr !95
  %32 = icmp eq i8 %27, %31, !insn.addr !96
  %33 = icmp eq i1 %32, false, !insn.addr !97
  %34 = add i32 %storemerge312.reload, -1
  %35 = sext i32 %34 to i64
  %36 = add i64 %74, %35
  %37 = mul i64 %36, 4
  %38 = add i64 %37, %12
  %39 = inttoptr i64 %38 to i32*
  %40 = load i32, i32* %39, align 4
  br i1 %33, label %dec_label_pc_150d, label %dec_label_pc_14bd, !insn.addr !97

dec_label_pc_14bd:                                ; preds = %dec_label_pc_1487
  %41 = add i64 %70, %28, !insn.addr !98
  %42 = mul i64 %41, 4, !insn.addr !99
  %43 = add i64 %42, %12, !insn.addr !99
  %44 = inttoptr i64 %43 to i32*, !insn.addr !99
  store i32 %40, i32* %44, align 4, !insn.addr !99
  br label %dec_label_pc_15ad, !insn.addr !100

dec_label_pc_150d:                                ; preds = %dec_label_pc_1487
  %45 = add i64 %70, %35, !insn.addr !101
  %46 = mul i64 %45, 4, !insn.addr !102
  %47 = add i64 %46, %12, !insn.addr !102
  %48 = inttoptr i64 %47 to i32*, !insn.addr !102
  %49 = load i32, i32* %48, align 4, !insn.addr !102
  %50 = add i64 %74, %28, !insn.addr !103
  %51 = mul i64 %50, 4, !insn.addr !104
  %52 = add i64 %51, %12, !insn.addr !104
  %53 = inttoptr i64 %52 to i32*, !insn.addr !104
  %54 = load i32, i32* %53, align 4, !insn.addr !104
  %55 = zext i32 %49 to i64, !insn.addr !105
  %56 = zext i32 %54 to i64, !insn.addr !106
  %57 = call i64 @min(i64 %56, i64 %55, i32 %40), !insn.addr !107
  %58 = trunc i64 %57 to i32
  %59 = add i32 %58, 1, !insn.addr !108
  %60 = add i64 %70, %28, !insn.addr !109
  %61 = mul i64 %60, 4, !insn.addr !110
  %62 = add i64 %61, %12, !insn.addr !110
  %63 = inttoptr i64 %62 to i32*, !insn.addr !110
  store i32 %59, i32* %63, align 4, !insn.addr !110
  br label %dec_label_pc_15ad, !insn.addr !110

dec_label_pc_15ad:                                ; preds = %dec_label_pc_150d, %dec_label_pc_14bd, %dec_label_pc_145a, %dec_label_pc_1424
  %64 = add i32 %storemerge312.reload, 1, !insn.addr !111
  %65 = icmp sgt i32 %64, %9, !insn.addr !80
  store i32 %64, i32* %storemerge312.reg2mem, !insn.addr !80
  br i1 %65, label %dec_label_pc_15c6, label %dec_label_pc_141b, !insn.addr !80

dec_label_pc_15c6:                                ; preds = %dec_label_pc_15ad, %dec_label_pc_15b4.preheader
  %66 = add i32 %storemerge.off013.reload, 1, !insn.addr !112
  %extract.t11 = sext i32 %66 to i64
  %67 = icmp slt i32 %7, %66, !insn.addr !78
  store i64 %extract.t11, i64* %storemerge.off01014.reg2mem, !insn.addr !78
  store i32 %66, i32* %storemerge.off013.reg2mem, !insn.addr !78
  store i64 %12, i64* %.pre-phi.reg2mem, !insn.addr !78
  br i1 %67, label %dec_label_pc_15df, label %dec_label_pc_15b4.preheader, !insn.addr !78

dec_label_pc_15b4.preheader:                      ; preds = %dec_label_pc_15b4.preheader.lr.ph, %dec_label_pc_15c6
  %storemerge.off013.reload = load i32, i32* %storemerge.off013.reg2mem
  br i1 %11, label %dec_label_pc_15c6, label %dec_label_pc_141b.lr.ph, !insn.addr !80

dec_label_pc_141b.lr.ph:                          ; preds = %dec_label_pc_15b4.preheader
  %storemerge.off01014.reload = load i64, i64* %storemerge.off01014.reg2mem
  %68 = icmp eq i32 %storemerge.off013.reload, 0, !insn.addr !113
  %69 = icmp eq i1 %68, false, !insn.addr !81
  %70 = mul i64 %storemerge.off01014.reload, ptrtoint (i128* @global_var_3e9 to i64)
  %sext = mul i64 %storemerge.off01014.reload, 4294967296
  %71 = add i64 %13, %storemerge.off01014.reload
  %72 = inttoptr i64 %71 to i8*
  %sext6 = add i64 %sext, -4294967296
  %73 = ashr exact i64 %sext6, 32
  %74 = mul i64 %73, ptrtoint (i128* @global_var_3e9 to i64)
  store i32 0, i32* %storemerge312.reg2mem
  br label %dec_label_pc_141b

dec_label_pc_15df:                                ; preds = %dec_label_pc_15c6, %dec_label_pc_13af.dec_label_pc_15df_crit_edge
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %75 = sext i32 %9 to i64, !insn.addr !114
  %76 = sext i32 %7 to i64
  %77 = mul i64 %76, ptrtoint (i128* @global_var_3e9 to i64), !insn.addr !115
  %78 = add i64 %77, %75, !insn.addr !116
  %79 = mul i64 %78, 4, !insn.addr !79
  %80 = add i64 %.pre-phi.reload, %79, !insn.addr !79
  %81 = inttoptr i64 %80 to i32*, !insn.addr !79
  %82 = load i32, i32* %81, align 4, !insn.addr !79
  %83 = zext i32 %82 to i64, !insn.addr !79
  %84 = call i64 @__readfsqword(i64 40), !insn.addr !117
  %85 = icmp eq i64 %5, %84, !insn.addr !117
  store i64 %83, i64* %rax.0.reg2mem, !insn.addr !118
  br i1 %85, label %dec_label_pc_1615, label %dec_label_pc_1610, !insn.addr !118

dec_label_pc_1610:                                ; preds = %dec_label_pc_15df
  call void @__stack_chk_fail(), !insn.addr !119
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !119
  br label %dec_label_pc_1615, !insn.addr !119

dec_label_pc_1615:                                ; preds = %dec_label_pc_1610, %dec_label_pc_15df
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !120

; uselistorder directives
  uselistorder i64 %74, { 1, 0 }
  uselistorder i64 %70, { 4, 3, 2, 1, 0 }
  uselistorder i64 %storemerge.off01014.reload, { 0, 2, 1 }
  uselistorder i32 %storemerge.off013.reload, { 1, 2, 0 }
  uselistorder i32 %40, { 1, 0 }
  uselistorder i32 %storemerge312.reload, { 0, 3, 4, 2, 5, 1, 6 }
  uselistorder i32 %9, { 2, 1, 0 }
  uselistorder i32 %7, { 1, 2, 0 }
  uselistorder i64 %0, { 2, 1, 0 }
  uselistorder i64* %rsp.0.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge312.reg2mem, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 ptrtoint (i128* @global_var_3e9 to i64), { 2, 0, 1 }
  uselistorder i64 -4008016, { 1, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i1 false, { 2, 0, 1, 3, 4 }
  uselistorder label %dec_label_pc_15b4.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_15c6, { 1, 0 }
}

define i64 @initializeData(i64* %arg1) local_unnamed_addr {
dec_label_pc_1617:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @malloc(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !121
  %2 = ptrtoint i64* %1 to i64, !insn.addr !121
  store i64 %2, i64* %arg1, align 8, !insn.addr !122
  %3 = call i64* @malloc(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !123
  %4 = ptrtoint i64* %3 to i64, !insn.addr !123
  %5 = add i64 %0, 8, !insn.addr !124
  %6 = inttoptr i64 %5 to i64*, !insn.addr !124
  store i64 %4, i64* %6, align 8, !insn.addr !124
  %7 = add i64 %0, 16, !insn.addr !125
  %8 = inttoptr i64 %7 to i32*, !insn.addr !125
  store i32 ptrtoint (i32* @global_var_3e8 to i32), i32* %8, align 4, !insn.addr !125
  ret i64 %0, !insn.addr !126

; uselistorder directives
  uselistorder i64 %0, { 1, 0, 2 }
  uselistorder i32 0, { 1, 12, 11, 0, 2, 3, 5, 6, 7, 8, 9, 10, 4 }
  uselistorder i32* @global_var_3e8, { 1, 0 }
  uselistorder i32 ptrtoint (i32* @global_var_3e8 to i32), { 4, 0, 1, 2, 3 }
}

define i64 @displayResult(i64* %arg1) local_unnamed_addr {
dec_label_pc_165e:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i32 @puts(i8* getelementptr inbounds ([37 x i8], [37 x i8]* @global_var_20b0, i64 0, i64 0)), !insn.addr !127
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_20d5, i64 0, i64 0), i8* getelementptr inbounds ([37 x i8], [37 x i8]* @global_var_20b0, i64 0, i64 0)), !insn.addr !128
  %3 = add i64 %0, 8, !insn.addr !129
  %4 = inttoptr i64 %3 to i64*, !insn.addr !129
  %5 = load i64, i64* %4, align 8, !insn.addr !129
  %6 = inttoptr i64 %5 to i8*, !insn.addr !130
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_20ea, i64 0, i64 0), i8* %6), !insn.addr !130
  %8 = add i64 %0, 16, !insn.addr !131
  %9 = inttoptr i64 %8 to i32*, !insn.addr !131
  %10 = load i32, i32* %9, align 4, !insn.addr !131
  %11 = zext i32 %10 to i64, !insn.addr !132
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2102, i64 0, i64 0), i64 %11), !insn.addr !133
  %13 = call i32 @puts(i8* getelementptr inbounds ([86 x i8], [86 x i8]* @global_var_2120, i64 0, i64 0)), !insn.addr !134
  %14 = sext i32 %13 to i64, !insn.addr !134
  ret i64 %14, !insn.addr !135

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 4, 3, 2, 5 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 0, { 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 0, 1, 18, 19, 3, 4, 20, 21, 22, 23, 24, 5, 2, 25, 6, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !136

; uselistorder directives
  uselistorder i32 1, { 2, 18, 17, 12, 15, 14, 8, 7, 6, 5, 4, 3, 9, 13, 10, 0, 1, 16, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @strcspn(i8*, i8*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!31 = !{i64 4662}
!32 = !{i64 4684}
!33 = !{i64 4699}
!34 = !{i64 4724}
!35 = !{i64 4729}
!36 = !{i64 4736}
!37 = !{i64 4748}
!38 = !{i64 4753}
!39 = !{i64 4774}
!40 = !{i64 4779}
!41 = !{i64 4782}
!42 = !{i64 4805}
!43 = !{i64 4810}
!44 = !{i64 4829}
!45 = !{i64 4834}
!46 = !{i64 4855}
!47 = !{i64 4860}
!48 = !{i64 4863}
!49 = !{i64 4870}
!50 = !{i64 4880}
!51 = !{i64 4895}
!52 = !{i64 4900}
!53 = !{i64 4907}
!54 = !{i64 4919}
!55 = !{i64 4933}
!56 = !{i64 4942}
!57 = !{i64 4944}
!58 = !{i64 4954}
!59 = !{i64 4955}
!60 = !{i64 4963}
!61 = !{i64 4966}
!62 = !{i64 4978}
!63 = !{i64 4986}
!64 = !{i64 4988}
!65 = !{i64 4991}
!66 = !{i64 4999}
!67 = !{i64 5001}
!68 = !{i64 5005}
!69 = !{i64 5006}
!70 = !{i64 5010}
!71 = !{i64 5014}
!72 = !{i64 5022}
!73 = !{i64 5034}
!74 = !{i64 5037}
!75 = !{i64 5060}
!76 = !{i64 5085}
!77 = !{i64 5106}
!78 = !{i64 5593}
!79 = !{i64 5626}
!80 = !{i64 5568}
!81 = !{i64 5154}
!82 = !{i64 5162}
!83 = !{i64 5180}
!84 = !{i64 5189}
!85 = !{i64 5196}
!86 = !{i64 5201}
!87 = !{i64 5208}
!88 = !{i64 5216}
!89 = !{i64 5234}
!90 = !{i64 5243}
!91 = !{i64 5250}
!92 = !{i64 5277}
!93 = !{i64 5286}
!94 = !{i64 5299}
!95 = !{i64 5302}
!96 = !{i64 5305}
!97 = !{i64 5307}
!98 = !{i64 5374}
!99 = !{i64 5377}
!100 = !{i64 5384}
!101 = !{i64 5456}
!102 = !{i64 5459}
!103 = !{i64 5493}
!104 = !{i64 5496}
!105 = !{i64 5503}
!106 = !{i64 5505}
!107 = !{i64 5507}
!108 = !{i64 5512}
!109 = !{i64 5539}
!110 = !{i64 5542}
!111 = !{i64 5549}
!112 = !{i64 5574}
!113 = !{i64 5147}
!114 = !{i64 5605}
!115 = !{i64 5616}
!116 = !{i64 5623}
!117 = !{i64 5637}
!118 = !{i64 5646}
!119 = !{i64 5648}
!120 = !{i64 5654}
!121 = !{i64 5676}
!122 = !{i64 5688}
!123 = !{i64 5696}
!124 = !{i64 5708}
!125 = !{i64 5716}
!126 = !{i64 5725}
!127 = !{i64 5752}
!128 = !{i64 5782}
!129 = !{i64 5791}
!130 = !{i64 5813}
!131 = !{i64 5822}
!132 = !{i64 5825}
!133 = !{i64 5842}
!134 = !{i64 5857}
!135 = !{i64 5864}
!136 = !{i64 5880}
