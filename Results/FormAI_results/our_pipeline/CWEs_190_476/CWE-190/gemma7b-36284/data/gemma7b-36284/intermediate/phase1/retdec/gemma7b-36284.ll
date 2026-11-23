source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_438 = local_unnamed_addr global i64 137438953623
@global_var_2008 = constant [32 x i8] c"Enter the number of documents: \00"
@global_var_2028 = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [33 x i8] c"Enter the text for document %d: \00"
@global_var_2051 = constant [9 x i8] c"%[^\0A]%*c\00"
@global_var_205a = constant [28 x i8] c"Document Similarity Matrix:\00"
@global_var_2076 = constant [6 x i8] c"  %d \00"
@global_var_207c = constant [4 x i8] c"%d \00"
@0 = external global i32
@global_var_400 = global i32 0
@global_var_3ff = global i1 false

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

define i32 @function_10c0(i32 %c) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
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
  %3 = call i32 @__libc_start_main(i64 4617, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1209:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %storemerge6.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem17 = alloca i64, !insn.addr !29
  %.reg2mem15 = alloca i64, !insn.addr !29
  %storemerge15.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem13 = alloca i64, !insn.addr !29
  %stack_var_-1084.0.reg2mem = alloca i32, !insn.addr !29
  %stack_var_-1084.18.reg2mem = alloca i32, !insn.addr !29
  %storemerge39.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem11 = alloca i32, !insn.addr !29
  %storemerge210.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem = alloca i64, !insn.addr !29
  %1 = load i64, i64* %0
  %stack_var_-1096 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !31
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-1096), !insn.addr !32
  %5 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !33
  %6 = trunc i64 %5 to i32, !insn.addr !33
  %7 = mul i32 %6, 1024, !insn.addr !34
  %8 = call i64* @malloc(i32 %7), !insn.addr !35
  %9 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !36
  %10 = trunc i64 %9 to i32, !insn.addr !36
  %11 = mul i32 %10, 1024, !insn.addr !37
  %12 = call i64* @malloc(i32 %11), !insn.addr !38
  %13 = ptrtoint i64* %12 to i64, !insn.addr !38
  %14 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !39
  %15 = and i64 %14, 4294967295, !insn.addr !39
  %16 = icmp eq i64 %15, 0, !insn.addr !40
  br i1 %16, label %dec_label_pc_14c7, label %dec_label_pc_12b3.lr.ph, !insn.addr !40

dec_label_pc_12b3.lr.ph:                          ; preds = %dec_label_pc_1209
  %17 = ptrtoint i64* %8 to i64, !insn.addr !35
  %18 = inttoptr i64 %1 to i8*
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge210.reg2mem
  br label %dec_label_pc_12b3

dec_label_pc_12b3:                                ; preds = %dec_label_pc_12b3.lr.ph, %dec_label_pc_14b5.loopexit
  %storemerge210.reload = load i32, i32* %storemerge210.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %19 = add i32 %storemerge210.reload, 1, !insn.addr !41
  %20 = zext i32 %19 to i64, !insn.addr !42
  %21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2030, i64 0, i64 0), i64 %20), !insn.addr !43
  %22 = mul i64 %.reload, 8, !insn.addr !44
  %23 = add i64 %22, %17, !insn.addr !45
  %24 = inttoptr i64 %23 to i64*, !insn.addr !46
  %25 = load i64, i64* %24, align 8, !insn.addr !46
  %26 = inttoptr i64 %25 to i64*, !insn.addr !47
  %27 = inttoptr i64 %22 to i64*, !insn.addr !47
  %28 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2051, i64 0, i64 0), i64* %26, i64* %27, i8* %18), !insn.addr !47
  %29 = add i64 %22, %13, !insn.addr !48
  %30 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !49
  %31 = ptrtoint i64* %30 to i64, !insn.addr !49
  %32 = inttoptr i64 %29 to i64*, !insn.addr !50
  store i64 %31, i64* %32, align 8, !insn.addr !50
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3ff to i32), i32 0), label %dec_label_pc_147b.preheader, label %dec_label_pc_133a.preheader, !insn.addr !51

dec_label_pc_133a.preheader:                      ; preds = %dec_label_pc_12b3
  %33 = bitcast i64* %30 to i32*, !insn.addr !52
  store i32 0, i32* %33, align 4, !insn.addr !52
  store i32 1, i32* %.reg2mem11, !insn.addr !51
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3ff to i32), i32 1), label %dec_label_pc_147b.preheader, label %dec_label_pc_133a.dec_label_pc_133a_crit_edge, !insn.addr !51

dec_label_pc_133a.dec_label_pc_133a_crit_edge:    ; preds = %dec_label_pc_133a.preheader, %dec_label_pc_133a.dec_label_pc_133a_crit_edge
  %.reload12 = load i32, i32* %.reg2mem11
  %.pre = load i64, i64* %32, align 8
  %34 = sext i32 %.reload12 to i64, !insn.addr !53
  %35 = mul i64 %34, 4, !insn.addr !54
  %36 = add i64 %35, %.pre, !insn.addr !55
  %37 = inttoptr i64 %36 to i32*, !insn.addr !52
  store i32 0, i32* %37, align 4, !insn.addr !52
  %38 = add i32 %.reload12, 1, !insn.addr !56
  %39 = icmp sgt i32 %38, ptrtoint (i1* @global_var_3ff to i32), !insn.addr !51
  store i32 %38, i32* %.reg2mem11, !insn.addr !51
  br i1 %39, label %dec_label_pc_147b.preheader, label %dec_label_pc_133a.dec_label_pc_133a_crit_edge, !insn.addr !51

dec_label_pc_147b.preheader:                      ; preds = %dec_label_pc_133a.preheader, %dec_label_pc_133a.dec_label_pc_133a_crit_edge, %dec_label_pc_12b3
  %40 = load i64, i64* %24, align 8, !insn.addr !57
  %41 = inttoptr i64 %40 to i8*, !insn.addr !58
  %42 = load i8, i8* %41, align 1, !insn.addr !58
  %43 = icmp eq i8 %42, 0, !insn.addr !59
  %44 = icmp eq i1 %43, false, !insn.addr !60
  store i32 0, i32* %storemerge39.reg2mem, !insn.addr !60
  store i32 0, i32* %stack_var_-1084.18.reg2mem, !insn.addr !60
  br i1 %44, label %dec_label_pc_1399, label %dec_label_pc_14b5.loopexit, !insn.addr !60

dec_label_pc_1399:                                ; preds = %dec_label_pc_147b.preheader, %dec_label_pc_1474
  %stack_var_-1084.18.reload = load i32, i32* %stack_var_-1084.18.reg2mem
  %storemerge39.reload = load i32, i32* %storemerge39.reg2mem
  %45 = load i64, i64* %32, align 8, !insn.addr !61
  %46 = sext i32 %stack_var_-1084.18.reload to i64, !insn.addr !62
  %47 = mul i64 %46, 4, !insn.addr !63
  %48 = add i64 %47, %45, !insn.addr !64
  %49 = inttoptr i64 %48 to i32*, !insn.addr !65
  %50 = load i32, i32* %49, align 4, !insn.addr !65
  %51 = icmp eq i32 %50, 0, !insn.addr !66
  %52 = icmp eq i1 %51, false, !insn.addr !67
  br i1 %52, label %dec_label_pc_1440, label %dec_label_pc_1404, !insn.addr !67

dec_label_pc_1404:                                ; preds = %dec_label_pc_1399
  store i32 1, i32* %49, align 4, !insn.addr !68
  %53 = add i32 %stack_var_-1084.18.reload, 1, !insn.addr !69
  store i32 %53, i32* %stack_var_-1084.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_1474, !insn.addr !70

dec_label_pc_1440:                                ; preds = %dec_label_pc_1399
  %54 = add i32 %50, 1, !insn.addr !71
  store i32 %54, i32* %49, align 4, !insn.addr !72
  store i32 %stack_var_-1084.18.reload, i32* %stack_var_-1084.0.reg2mem, !insn.addr !72
  br label %dec_label_pc_1474, !insn.addr !72

dec_label_pc_1474:                                ; preds = %dec_label_pc_1440, %dec_label_pc_1404
  %stack_var_-1084.0.reload = load i32, i32* %stack_var_-1084.0.reg2mem
  %55 = add i32 %storemerge39.reload, 1, !insn.addr !73
  %56 = load i64, i64* %24, align 8, !insn.addr !57
  %57 = sext i32 %55 to i64, !insn.addr !74
  %58 = add i64 %56, %57, !insn.addr !75
  %59 = inttoptr i64 %58 to i8*, !insn.addr !58
  %60 = load i8, i8* %59, align 1, !insn.addr !58
  %61 = icmp eq i8 %60, 0, !insn.addr !59
  %62 = icmp eq i1 %61, false, !insn.addr !60
  store i32 %55, i32* %storemerge39.reg2mem, !insn.addr !60
  store i32 %stack_var_-1084.0.reload, i32* %stack_var_-1084.18.reg2mem, !insn.addr !60
  br i1 %62, label %dec_label_pc_1399, label %dec_label_pc_14b5.loopexit, !insn.addr !60

dec_label_pc_14b5.loopexit:                       ; preds = %dec_label_pc_1474, %dec_label_pc_147b.preheader
  %63 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !39
  %64 = and i64 %63, 4294967295, !insn.addr !39
  %65 = sext i32 %19 to i64, !insn.addr !40
  %66 = icmp sgt i64 %64, %65, !insn.addr !40
  store i64 %65, i64* %.reg2mem, !insn.addr !40
  store i32 %19, i32* %storemerge210.reg2mem, !insn.addr !40
  br i1 %66, label %dec_label_pc_12b3, label %dec_label_pc_14c7, !insn.addr !40

dec_label_pc_14c7:                                ; preds = %dec_label_pc_14b5.loopexit, %dec_label_pc_1209
  %67 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_205a, i64 0, i64 0)), !insn.addr !76
  %68 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !77
  %69 = and i64 %68, 4294967295, !insn.addr !77
  %70 = icmp eq i64 %69, 0, !insn.addr !78
  store i64 %68, i64* %.reg2mem15, !insn.addr !78
  store i64 0, i64* %.reg2mem17, !insn.addr !78
  store i32 0, i32* %storemerge6.reg2mem, !insn.addr !78
  br i1 %70, label %dec_label_pc_15ca, label %dec_label_pc_1595.preheader, !insn.addr !78

dec_label_pc_14f4:                                ; preds = %dec_label_pc_14f4.lr.ph, %dec_label_pc_158e
  %storemerge15.reload = load i32, i32* %storemerge15.reg2mem
  %.reload14 = load i64, i64* %.reg2mem13
  %71 = icmp eq i32 %storemerge6.reload, %storemerge15.reload, !insn.addr !79
  %72 = icmp eq i1 %71, false, !insn.addr !80
  %73 = load i64, i64* %96, align 8
  %74 = mul i64 %.reload14, 4
  %75 = add i64 %73, %74
  %76 = inttoptr i64 %75 to i32*
  %77 = load i32, i32* %76, align 4
  %78 = zext i32 %77 to i64
  br i1 %72, label %dec_label_pc_1549, label %dec_label_pc_1502, !insn.addr !80

dec_label_pc_1502:                                ; preds = %dec_label_pc_14f4
  %79 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2076, i64 0, i64 0), i64 %78), !insn.addr !81
  br label %dec_label_pc_158e, !insn.addr !82

dec_label_pc_1549:                                ; preds = %dec_label_pc_14f4
  %80 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_207c, i64 0, i64 0), i64 %78), !insn.addr !83
  br label %dec_label_pc_158e, !insn.addr !83

dec_label_pc_158e:                                ; preds = %dec_label_pc_1549, %dec_label_pc_1502
  %81 = add i32 %storemerge15.reload, 1, !insn.addr !84
  %82 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !85
  %83 = and i64 %82, 4294967295, !insn.addr !85
  %84 = sext i32 %81 to i64, !insn.addr !86
  %85 = icmp sgt i64 %83, %84, !insn.addr !86
  store i64 %84, i64* %.reg2mem13, !insn.addr !86
  store i32 %81, i32* %storemerge15.reg2mem, !insn.addr !86
  br i1 %85, label %dec_label_pc_14f4, label %dec_label_pc_15a7, !insn.addr !86

dec_label_pc_15a7:                                ; preds = %dec_label_pc_158e, %dec_label_pc_1595.preheader
  %86 = call i32 @putchar(i32 10), !insn.addr !87
  %87 = add i32 %storemerge6.reload, 1, !insn.addr !88
  %88 = load i64, i64* %stack_var_-1096, align 8, !insn.addr !77
  %89 = and i64 %88, 4294967295, !insn.addr !77
  %90 = sext i32 %87 to i64, !insn.addr !78
  %91 = icmp sgt i64 %89, %90, !insn.addr !78
  store i64 %88, i64* %.reg2mem15, !insn.addr !78
  store i64 %90, i64* %.reg2mem17, !insn.addr !78
  store i32 %87, i32* %storemerge6.reg2mem, !insn.addr !78
  br i1 %91, label %dec_label_pc_1595.preheader, label %dec_label_pc_15ca, !insn.addr !78

dec_label_pc_1595.preheader:                      ; preds = %dec_label_pc_14c7, %dec_label_pc_15a7
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload16 = load i64, i64* %.reg2mem15, !insn.addr !85
  %92 = and i64 %.reload16, 4294967295, !insn.addr !85
  %93 = icmp eq i64 %92, 0, !insn.addr !86
  br i1 %93, label %dec_label_pc_15a7, label %dec_label_pc_14f4.lr.ph, !insn.addr !86

dec_label_pc_14f4.lr.ph:                          ; preds = %dec_label_pc_1595.preheader
  %.reload18 = load i64, i64* %.reg2mem17
  %94 = mul i64 %.reload18, 8
  %95 = add i64 %94, %13
  %96 = inttoptr i64 %95 to i64*
  store i64 0, i64* %.reg2mem13
  store i32 0, i32* %storemerge15.reg2mem
  br label %dec_label_pc_14f4

dec_label_pc_15ca:                                ; preds = %dec_label_pc_15a7, %dec_label_pc_14c7
  call void @free(i64* %8), !insn.addr !89
  call void @free(i64* %12), !insn.addr !90
  %97 = call i64 @__readfsqword(i64 40), !insn.addr !91
  %98 = icmp eq i64 %2, %97, !insn.addr !91
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !92
  br i1 %98, label %dec_label_pc_1601, label %dec_label_pc_15fc, !insn.addr !92

dec_label_pc_15fc:                                ; preds = %dec_label_pc_15ca
  call void @__stack_chk_fail(), !insn.addr !93
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !93
  br label %dec_label_pc_1601, !insn.addr !93

dec_label_pc_1601:                                ; preds = %dec_label_pc_15fc, %dec_label_pc_15ca
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !94

; uselistorder directives
  uselistorder i32 %storemerge6.reload, { 1, 0 }
  uselistorder i64 %78, { 1, 0 }
  uselistorder i32 %.reload12, { 1, 0 }
  uselistorder i64* %32, { 1, 0, 2 }
  uselistorder i64* %24, { 1, 0, 2 }
  uselistorder i64 %22, { 2, 0, 1 }
  uselistorder i64* %stack_var_-1096, { 3, 4, 1, 5, 0, 6, 7, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge210.reg2mem, { 1, 0, 2 }
  uselistorder i32* %.reg2mem11, { 2, 0, 1 }
  uselistorder i32* %storemerge39.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-1084.18.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-1084.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem13, { 2, 1, 0 }
  uselistorder i32* %storemerge15.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem15, { 0, 2, 1 }
  uselistorder i64* %.reg2mem17, { 0, 2, 1 }
  uselistorder i32* %storemerge6.reg2mem, { 0, 2, 1 }
  uselistorder i8 0, { 1, 0, 2 }
  uselistorder i1 false, { 2, 4, 3, 0, 5, 1 }
  uselistorder i32 ptrtoint (i1* @global_var_3ff to i32), { 2, 0, 1 }
  uselistorder i32 0, { 1, 0, 8, 2, 3, 9, 5, 6, 4, 7 }
  uselistorder i64 4294967295, { 2, 4, 3, 1, 5, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2, 3 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 1, 0, 2, 4 }
  uselistorder i64 0, { 0, 2, 6, 13, 14, 15, 16, 1, 7, 17, 18, 9, 10, 11, 12, 3, 8, 19, 20, 21, 22, 24, 5, 4, 25, 23 }
  uselistorder label %dec_label_pc_1595.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_15a7, { 1, 0 }
  uselistorder label %dec_label_pc_1399, { 1, 0 }
  uselistorder label %dec_label_pc_147b.preheader, { 1, 0, 2 }
  uselistorder label %dec_label_pc_133a.dec_label_pc_133a_crit_edge, { 1, 0 }
  uselistorder label %dec_label_pc_12b3, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1608:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !95

; uselistorder directives
  uselistorder i32 1, { 2, 21, 20, 22, 23, 24, 25, 26, 17, 12, 27, 18, 15, 14, 13, 11, 10, 9, 8, 7, 6, 5, 4, 3, 1, 0, 19, 16 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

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
!30 = !{i64 4633}
!31 = !{i64 4685}
!32 = !{i64 4715}
!33 = !{i64 4720}
!34 = !{i64 4726}
!35 = !{i64 4734}
!36 = !{i64 4746}
!37 = !{i64 4752}
!38 = !{i64 4760}
!39 = !{i64 5301}
!40 = !{i64 5313}
!41 = !{i64 4793}
!42 = !{i64 4796}
!43 = !{i64 4813}
!44 = !{i64 4826}
!45 = !{i64 4841}
!46 = !{i64 4844}
!47 = !{i64 4865}
!48 = !{i64 4893}
!49 = !{i64 4902}
!50 = !{i64 4907}
!51 = !{i64 4990}
!52 = !{i64 4967}
!53 = !{i64 4957}
!54 = !{i64 4960}
!55 = !{i64 4964}
!56 = !{i64 4973}
!57 = !{i64 5269}
!58 = !{i64 5283}
!59 = !{i64 5286}
!60 = !{i64 5288}
!61 = !{i64 5099}
!62 = !{i64 5108}
!63 = !{i64 5111}
!64 = !{i64 5115}
!65 = !{i64 5118}
!66 = !{i64 5120}
!67 = !{i64 5122}
!68 = !{i64 5169}
!69 = !{i64 5175}
!70 = !{i64 5182}
!71 = !{i64 5231}
!72 = !{i64 5234}
!73 = !{i64 5236}
!74 = !{i64 5278}
!75 = !{i64 5280}
!76 = !{i64 5329}
!77 = !{i64 5560}
!78 = !{i64 5572}
!79 = !{i64 5370}
!80 = !{i64 5376}
!81 = !{i64 5442}
!82 = !{i64 5447}
!83 = !{i64 5513}
!84 = !{i64 5518}
!85 = !{i64 5525}
!86 = !{i64 5537}
!87 = !{i64 5548}
!88 = !{i64 5553}
!89 = !{i64 5588}
!90 = !{i64 5603}
!91 = !{i64 5617}
!92 = !{i64 5626}
!93 = !{i64 5628}
!94 = !{i64 5638}
!95 = !{i64 5652}
