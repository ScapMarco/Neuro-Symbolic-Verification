source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [31 x i8] c"Enter the number of elements: \00"
@global_var_2027 = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [35 x i8] c"\0A Error! Memory Allocation failed.\00"
@global_var_2053 = constant [20 x i8] c"Enter element %d : \00"
@global_var_2068 = constant [34 x i8] c"\0A The elements of the array are: \00"
@global_var_208a = constant [4 x i8] c"%d \00"
@global_var_2090 = constant [40 x i8] c"\0A\0A The size of the array is %d Bytes. \0A\00"
@global_var_20b8 = constant [29 x i8] c"\0A\0A Enter %d more elements: \0A\00"
@global_var_20d5 = constant [19 x i8] c"Enter element %d: \00"
@global_var_20e8 = constant [55 x i8] c"\0A\0A The elements of the array in descending order are: \00"
@global_var_211f = constant [29 x i8] c"\0A The memory has been freed.\00"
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

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64* @function_10f0(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1110(i32 %status) local_unnamed_addr {
dec_label_pc_1110:
  call void @exit(i32 %status), !insn.addr !13
  ret void, !insn.addr !13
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
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %storemerge8.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem35 = alloca i64, !insn.addr !29
  %storemerge210.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem33 = alloca i64, !insn.addr !29
  %.reg2mem31 = alloca i64, !insn.addr !29
  %.reg2mem29 = alloca i64, !insn.addr !29
  %.reg2mem27 = alloca i64, !insn.addr !29
  %storemerge39.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem25 = alloca i64, !insn.addr !29
  %.reg2mem23 = alloca i64, !insn.addr !29
  %.reg2mem21 = alloca i64, !insn.addr !29
  %storemerge411.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem19 = alloca i64, !insn.addr !29
  %storemerge512.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem17 = alloca i64, !insn.addr !29
  %storemerge613.reg2mem = alloca i32, !insn.addr !29
  %.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !31
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i64* nonnull %stack_var_-56), !insn.addr !32
  %3 = load i64, i64* %stack_var_-56, align 8, !insn.addr !33
  %.tr = trunc i64 %3 to i32
  %4 = mul i32 %.tr, 4, !insn.addr !34
  %5 = call i64* @malloc(i32 %4), !insn.addr !34
  %6 = icmp eq i64* %5, null, !insn.addr !35
  %7 = icmp eq i1 %6, false, !insn.addr !36
  br i1 %7, label %dec_label_pc_12e1.preheader, label %dec_label_pc_126f, !insn.addr !36

dec_label_pc_12e1.preheader:                      ; preds = %dec_label_pc_1209
  %8 = ptrtoint i64* %5 to i64, !insn.addr !34
  %9 = load i64, i64* %stack_var_-56, align 8, !insn.addr !37
  %10 = and i64 %9, 4294967295, !insn.addr !37
  %11 = icmp eq i64 %10, 0, !insn.addr !38
  store i64 0, i64* %.reg2mem, !insn.addr !38
  store i32 0, i32* %storemerge613.reg2mem, !insn.addr !38
  br i1 %11, label %dec_label_pc_12e9, label %dec_label_pc_1296, !insn.addr !38

dec_label_pc_126f:                                ; preds = %dec_label_pc_1209
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !39
  call void @exit(i32 0), !insn.addr !40
  unreachable, !insn.addr !40

dec_label_pc_1296:                                ; preds = %dec_label_pc_12e1.preheader, %dec_label_pc_1296
  %storemerge613.reload = load i32, i32* %storemerge613.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %13 = add i32 %storemerge613.reload, 1, !insn.addr !41
  %14 = zext i32 %13 to i64, !insn.addr !42
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2053, i64 0, i64 0), i64 %14), !insn.addr !43
  %16 = mul i64 %.reload, 4, !insn.addr !44
  %17 = add i64 %16, %8, !insn.addr !45
  %18 = inttoptr i64 %17 to i64*, !insn.addr !46
  %19 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i64* %18), !insn.addr !46
  %20 = load i64, i64* %stack_var_-56, align 8, !insn.addr !37
  %21 = and i64 %20, 4294967295, !insn.addr !37
  %22 = sext i32 %13 to i64, !insn.addr !38
  %23 = icmp sgt i64 %21, %22, !insn.addr !38
  store i64 %22, i64* %.reg2mem, !insn.addr !38
  store i32 %13, i32* %storemerge613.reg2mem, !insn.addr !38
  br i1 %23, label %dec_label_pc_1296, label %dec_label_pc_12e9, !insn.addr !38

dec_label_pc_12e9:                                ; preds = %dec_label_pc_1296, %dec_label_pc_12e1.preheader
  %24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !47
  %25 = load i64, i64* %stack_var_-56, align 8, !insn.addr !48
  %26 = and i64 %25, 4294967295, !insn.addr !48
  %27 = icmp eq i64 %26, 0, !insn.addr !49
  store i64 0, i64* %.reg2mem17, !insn.addr !49
  store i32 0, i32* %storemerge512.reg2mem, !insn.addr !49
  br i1 %27, label %dec_label_pc_133e, label %dec_label_pc_1306, !insn.addr !49

dec_label_pc_1306:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_1306
  %storemerge512.reload = load i32, i32* %storemerge512.reg2mem
  %.reload18 = load i64, i64* %.reg2mem17
  %28 = mul i64 %.reload18, 4, !insn.addr !50
  %29 = add i64 %28, %8, !insn.addr !51
  %30 = inttoptr i64 %29 to i32*, !insn.addr !52
  %31 = load i32, i32* %30, align 4, !insn.addr !52
  %32 = zext i32 %31 to i64, !insn.addr !53
  %33 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_208a, i64 0, i64 0), i64 %32), !insn.addr !54
  %34 = add i32 %storemerge512.reload, 1, !insn.addr !55
  %35 = load i64, i64* %stack_var_-56, align 8, !insn.addr !48
  %36 = and i64 %35, 4294967295, !insn.addr !48
  %37 = sext i32 %34 to i64, !insn.addr !49
  %38 = icmp sgt i64 %36, %37, !insn.addr !49
  store i64 %37, i64* %.reg2mem17, !insn.addr !49
  store i32 %34, i32* %storemerge512.reg2mem, !insn.addr !49
  br i1 %38, label %dec_label_pc_1306, label %dec_label_pc_133e, !insn.addr !49

dec_label_pc_133e:                                ; preds = %dec_label_pc_1306, %dec_label_pc_12e9
  %39 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_2090, i64 0, i64 0), i64 8), !insn.addr !56
  %40 = load i64, i64* %stack_var_-56, align 8, !insn.addr !57
  %.tr7 = trunc i64 %40 to i32
  %41 = mul i32 %.tr7, 8, !insn.addr !58
  %42 = call i64* @realloc(i64* %5, i32 %41), !insn.addr !58
  %43 = icmp eq i64* %42, null, !insn.addr !59
  %44 = icmp eq i1 %43, false, !insn.addr !60
  br i1 %44, label %dec_label_pc_13aa, label %dec_label_pc_1380, !insn.addr !60

dec_label_pc_1380:                                ; preds = %dec_label_pc_133e
  %45 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !61
  call void @free(i64* %5), !insn.addr !62
  call void @exit(i32 0), !insn.addr !63
  unreachable, !insn.addr !63

dec_label_pc_13aa:                                ; preds = %dec_label_pc_133e
  %46 = ptrtoint i64* %42 to i64, !insn.addr !58
  %47 = load i64, i64* %stack_var_-56, align 8, !insn.addr !64
  %48 = and i64 %47, 4294967295, !insn.addr !65
  %49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_20b8, i64 0, i64 0), i64 %48), !insn.addr !66
  %50 = load i64, i64* %stack_var_-56, align 8
  %51 = mul i64 %50, 2, !insn.addr !67
  %52 = and i64 %51, 4294967294, !insn.addr !67
  %sext = mul i64 %50, 4294967296
  %53 = ashr exact i64 %sext, 32, !insn.addr !68
  %54 = icmp sgt i64 %52, %53, !insn.addr !68
  br i1 %54, label %dec_label_pc_13d3.lr.ph, label %dec_label_pc_1428, !insn.addr !68

dec_label_pc_13d3.lr.ph:                          ; preds = %dec_label_pc_13aa
  %55 = trunc i64 %50 to i32, !insn.addr !69
  store i64 %53, i64* %.reg2mem19
  store i32 %55, i32* %storemerge411.reg2mem
  br label %dec_label_pc_13d3

dec_label_pc_13d3:                                ; preds = %dec_label_pc_13d3.lr.ph, %dec_label_pc_13d3
  %storemerge411.reload = load i32, i32* %storemerge411.reg2mem
  %.reload20 = load i64, i64* %.reg2mem19
  %56 = add i32 %storemerge411.reload, 1, !insn.addr !70
  %57 = zext i32 %56 to i64, !insn.addr !71
  %58 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_20d5, i64 0, i64 0), i64 %57), !insn.addr !72
  %59 = mul i64 %.reload20, 4, !insn.addr !73
  %60 = add i64 %59, %46, !insn.addr !74
  %61 = inttoptr i64 %60 to i64*, !insn.addr !75
  %62 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i64* %61), !insn.addr !75
  %63 = load i64, i64* %stack_var_-56, align 8, !insn.addr !76
  %64 = mul i64 %63, 2, !insn.addr !67
  %65 = and i64 %64, 4294967294, !insn.addr !67
  %66 = sext i32 %56 to i64, !insn.addr !68
  %67 = icmp sgt i64 %65, %66, !insn.addr !68
  store i64 %66, i64* %.reg2mem19, !insn.addr !68
  store i32 %56, i32* %storemerge411.reg2mem, !insn.addr !68
  br i1 %67, label %dec_label_pc_13d3, label %dec_label_pc_1428, !insn.addr !68

dec_label_pc_1428:                                ; preds = %dec_label_pc_13d3, %dec_label_pc_13aa
  %68 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([55 x i8], [55 x i8]* @global_var_20e8, i64 0, i64 0)), !insn.addr !77
  %69 = load i64, i64* %stack_var_-56, align 8, !insn.addr !78
  %70 = urem i64 %69, 2147483648
  %71 = icmp eq i64 %70, 0, !insn.addr !79
  store i64 %69, i64* %.reg2mem33, !insn.addr !79
  store i32 0, i32* %storemerge210.reg2mem, !insn.addr !79
  br i1 %71, label %dec_label_pc_155c, label %dec_label_pc_14f3.preheader, !insn.addr !79

dec_label_pc_1454:                                ; preds = %dec_label_pc_14f3.preheader, %dec_label_pc_14ef
  %storemerge39.reload = load i32, i32* %storemerge39.reg2mem
  %.reload26 = load i64, i64* %.reg2mem25
  %.reload24 = load i64, i64* %.reg2mem23
  %.reload22 = load i64, i64* %.reg2mem21
  %72 = mul i64 %.reload26, 4, !insn.addr !80
  %73 = add i64 %72, %46
  %74 = inttoptr i64 %73 to i32*, !insn.addr !81
  %75 = load i32, i32* %74, align 4, !insn.addr !81
  %76 = add i64 %73, 4, !insn.addr !82
  %77 = inttoptr i64 %76 to i32*, !insn.addr !83
  %78 = load i32, i32* %77, align 4, !insn.addr !83
  %79 = icmp ult i32 %75, %78, !insn.addr !84
  store i64 %.reload22, i64* %.reg2mem27, !insn.addr !84
  store i64 %.reload24, i64* %.reg2mem29, !insn.addr !84
  br i1 %79, label %dec_label_pc_1488, label %dec_label_pc_14ef, !insn.addr !84

dec_label_pc_1488:                                ; preds = %dec_label_pc_1454
  store i32 %78, i32* %74, align 4, !insn.addr !85
  store i32 %75, i32* %77, align 4, !insn.addr !86
  %.pre = load i64, i64* %stack_var_-56, align 8
  store i64 %.pre, i64* %.reg2mem27, !insn.addr !86
  store i64 %.pre, i64* %.reg2mem29, !insn.addr !86
  br label %dec_label_pc_14ef, !insn.addr !86

dec_label_pc_14ef:                                ; preds = %dec_label_pc_1454, %dec_label_pc_1488
  %.reload30 = load i64, i64* %.reg2mem29, !insn.addr !87
  %.reload28 = load i64, i64* %.reg2mem27
  %80 = add i32 %storemerge39.reload, 1, !insn.addr !88
  %81 = trunc i64 %.reload30 to i32, !insn.addr !89
  %82 = mul i32 %81, 2, !insn.addr !89
  %83 = add i32 %82, %94, !insn.addr !90
  %84 = zext i32 %83 to i64, !insn.addr !90
  %85 = sext i32 %80 to i64, !insn.addr !91
  %86 = icmp slt i64 %85, %84, !insn.addr !91
  store i64 %.reload28, i64* %.reg2mem21, !insn.addr !91
  store i64 %.reload30, i64* %.reg2mem23, !insn.addr !91
  store i64 %85, i64* %.reg2mem25, !insn.addr !91
  store i32 %80, i32* %storemerge39.reg2mem, !insn.addr !91
  store i64 %.reload28, i64* %.reg2mem31, !insn.addr !91
  br i1 %86, label %dec_label_pc_1454, label %dec_label_pc_1507, !insn.addr !91

dec_label_pc_1507:                                ; preds = %dec_label_pc_14ef, %dec_label_pc_14f3.preheader
  %.reload32 = load i64, i64* %.reg2mem31, !insn.addr !78
  %87 = mul i64 %.reload32, 2, !insn.addr !92
  %88 = and i64 %87, 4294967294, !insn.addr !92
  %89 = sext i32 %95 to i64, !insn.addr !79
  %90 = icmp sgt i64 %88, %89, !insn.addr !79
  store i64 %.reload32, i64* %.reg2mem33, !insn.addr !79
  store i32 %95, i32* %storemerge210.reg2mem, !insn.addr !79
  br i1 %90, label %dec_label_pc_14f3.preheader, label %dec_label_pc_1552.preheader, !insn.addr !79

dec_label_pc_14f3.preheader:                      ; preds = %dec_label_pc_1428, %dec_label_pc_1507
  %storemerge210.reload = load i32, i32* %storemerge210.reg2mem
  %.reload34 = load i64, i64* %.reg2mem33
  %91 = trunc i64 %.reload34 to i32, !insn.addr !89
  %92 = mul i32 %91, 2, !insn.addr !89
  %93 = sub i32 0, %storemerge210.reload
  %94 = sub i32 %93, 1
  %95 = add i32 %storemerge210.reload, 1
  %96 = icmp eq i32 %92, %95, !insn.addr !91
  store i64 %.reload34, i64* %.reg2mem21, !insn.addr !91
  store i64 %.reload34, i64* %.reg2mem23, !insn.addr !91
  store i64 0, i64* %.reg2mem25, !insn.addr !91
  store i32 0, i32* %storemerge39.reg2mem, !insn.addr !91
  store i64 %.reload34, i64* %.reg2mem31, !insn.addr !91
  br i1 %96, label %dec_label_pc_1507, label %dec_label_pc_1454, !insn.addr !91

dec_label_pc_1552.preheader:                      ; preds = %dec_label_pc_1507
  %.pre14 = urem i64 %.reload32, 2147483648, !insn.addr !93
  %97 = icmp eq i64 %.pre14, 0, !insn.addr !94
  store i64 0, i64* %.reg2mem35, !insn.addr !94
  store i32 0, i32* %storemerge8.reg2mem, !insn.addr !94
  br i1 %97, label %dec_label_pc_155c, label %dec_label_pc_1522, !insn.addr !94

dec_label_pc_1522:                                ; preds = %dec_label_pc_1552.preheader, %dec_label_pc_1522
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload36 = load i64, i64* %.reg2mem35
  %98 = mul i64 %.reload36, 4, !insn.addr !95
  %99 = add i64 %98, %46, !insn.addr !96
  %100 = inttoptr i64 %99 to i32*, !insn.addr !97
  %101 = load i32, i32* %100, align 4, !insn.addr !97
  %102 = zext i32 %101 to i64, !insn.addr !98
  %103 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_208a, i64 0, i64 0), i64 %102), !insn.addr !99
  %104 = add i32 %storemerge8.reload, 1, !insn.addr !100
  %105 = load i64, i64* %stack_var_-56, align 8, !insn.addr !101
  %106 = mul i64 %105, 2, !insn.addr !93
  %107 = and i64 %106, 4294967294, !insn.addr !93
  %108 = sext i32 %104 to i64, !insn.addr !94
  %109 = icmp sgt i64 %107, %108, !insn.addr !94
  store i64 %108, i64* %.reg2mem35, !insn.addr !94
  store i32 %104, i32* %storemerge8.reg2mem, !insn.addr !94
  br i1 %109, label %dec_label_pc_1522, label %dec_label_pc_155c, !insn.addr !94

dec_label_pc_155c:                                ; preds = %dec_label_pc_1522, %dec_label_pc_1428, %dec_label_pc_1552.preheader
  %110 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_2090, i64 0, i64 0), i64 8), !insn.addr !102
  call void @free(i64* %42), !insn.addr !103
  %111 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_211f, i64 0, i64 0)), !insn.addr !104
  %112 = call i64 @__readfsqword(i64 40), !insn.addr !105
  %113 = icmp eq i64 %0, %112, !insn.addr !105
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !106
  br i1 %113, label %dec_label_pc_15b6, label %dec_label_pc_15b1, !insn.addr !106

dec_label_pc_15b1:                                ; preds = %dec_label_pc_155c
  call void @__stack_chk_fail(), !insn.addr !107
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !107
  br label %dec_label_pc_15b6, !insn.addr !107

dec_label_pc_15b6:                                ; preds = %dec_label_pc_15b1, %dec_label_pc_155c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !108

; uselistorder directives
  uselistorder i32 %95, { 2, 1, 0 }
  uselistorder i64 %.reload34, { 3, 2, 1, 0 }
  uselistorder i64 %.reload32, { 1, 0, 2 }
  uselistorder i64 %.reload30, { 1, 0 }
  uselistorder i64 %50, { 2, 0, 1 }
  uselistorder i64* %42, { 0, 2, 1 }
  uselistorder i64* %5, { 0, 1, 3, 2 }
  uselistorder i64* %stack_var_-56, { 5, 0, 3, 6, 7, 8, 9, 10, 2, 11, 1, 12, 4 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge613.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem17, { 2, 0, 1 }
  uselistorder i32* %storemerge512.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem19, { 1, 0, 2 }
  uselistorder i32* %storemerge411.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem21, { 1, 2, 0 }
  uselistorder i64* %.reg2mem23, { 1, 2, 0 }
  uselistorder i64* %.reg2mem25, { 1, 2, 0 }
  uselistorder i32* %storemerge39.reg2mem, { 1, 2, 0 }
  uselistorder i64* %.reg2mem31, { 2, 0, 1 }
  uselistorder i64* %.reg2mem33, { 0, 2, 1 }
  uselistorder i32* %storemerge210.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem35, { 2, 0, 1 }
  uselistorder i32* %storemerge8.reg2mem, { 2, 0, 1 }
  uselistorder i64 4294967294, { 1, 2, 3, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_208a, i64 0, i64 0), { 1, 0 }
  uselistorder i64 4, { 0, 5, 1, 2, 3, 4 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 5, 1, 6, 3, 7, 4 }
  uselistorder i64 4294967295, { 2, 3, 1, 4, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 1, 0, 3 }
  uselistorder i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 12, 1, 0, 11, 3, 2, 9, 8, 10, 6, 7, 5, 4, 13 }
  uselistorder i64 0, { 0, 17, 18, 1, 7, 2, 8, 19, 20, 13, 14, 21, 22, 23, 24, 15, 16, 3, 9, 25, 26, 11, 12, 27, 28, 4, 10, 29, 30, 31, 32, 34, 6, 5, 35, 33 }
  uselistorder label %dec_label_pc_155c, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1522, { 1, 0 }
  uselistorder label %dec_label_pc_14f3.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1507, { 1, 0 }
  uselistorder label %dec_label_pc_14ef, { 1, 0 }
  uselistorder label %dec_label_pc_13d3, { 1, 0 }
  uselistorder label %dec_label_pc_1306, { 1, 0 }
  uselistorder label %dec_label_pc_1296, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !109

; uselistorder directives
  uselistorder i32 1, { 1, 25, 22, 21, 26, 27, 28, 29, 23, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 24, 20 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!30 = !{i64 4629}
!31 = !{i64 4659}
!32 = !{i64 4686}
!33 = !{i64 4691}
!34 = !{i64 4703}
!35 = !{i64 4712}
!36 = !{i64 4717}
!37 = !{i64 4833}
!38 = !{i64 4839}
!39 = !{i64 4734}
!40 = !{i64 4744}
!41 = !{i64 4761}
!42 = !{i64 4764}
!43 = !{i64 4781}
!44 = !{i64 4791}
!45 = !{i64 4803}
!46 = !{i64 4824}
!47 = !{i64 4856}
!48 = !{i64 4918}
!49 = !{i64 4924}
!50 = !{i64 4875}
!51 = !{i64 4887}
!52 = !{i64 4890}
!53 = !{i64 4892}
!54 = !{i64 4909}
!55 = !{i64 4914}
!56 = !{i64 4946}
!57 = !{i64 4951}
!58 = !{i64 4976}
!59 = !{i64 4985}
!60 = !{i64 4990}
!61 = !{i64 5007}
!62 = !{i64 5019}
!63 = !{i64 5029}
!64 = !{i64 5042}
!65 = !{i64 5045}
!66 = !{i64 5062}
!67 = !{i64 5153}
!68 = !{i64 5158}
!69 = !{i64 5067}
!70 = !{i64 5078}
!71 = !{i64 5081}
!72 = !{i64 5098}
!73 = !{i64 5108}
!74 = !{i64 5120}
!75 = !{i64 5141}
!76 = !{i64 5150}
!77 = !{i64 5175}
!78 = !{i64 5387}
!79 = !{i64 5395}
!80 = !{i64 5209}
!81 = !{i64 5224}
!82 = !{i64 5247}
!83 = !{i64 5250}
!84 = !{i64 5254}
!85 = !{i64 5328}
!86 = !{i64 5357}
!87 = !{i64 5363}
!88 = !{i64 5359}
!89 = !{i64 5366}
!90 = !{i64 5371}
!91 = !{i64 5377}
!92 = !{i64 5390}
!93 = !{i64 5461}
!94 = !{i64 5466}
!95 = !{i64 5415}
!96 = !{i64 5427}
!97 = !{i64 5430}
!98 = !{i64 5432}
!99 = !{i64 5449}
!100 = !{i64 5454}
!101 = !{i64 5458}
!102 = !{i64 5488}
!103 = !{i64 5508}
!104 = !{i64 5528}
!105 = !{i64 5542}
!106 = !{i64 5551}
!107 = !{i64 5553}
!108 = !{i64 5559}
!109 = !{i64 5572}
