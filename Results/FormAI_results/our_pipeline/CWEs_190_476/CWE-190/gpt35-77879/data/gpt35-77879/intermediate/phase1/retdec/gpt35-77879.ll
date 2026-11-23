source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [43 x i8] c"Welcome to the Secure Password Generator!\0A\00"
@global_var_2038 = constant [45 x i8] c"How long would you like your password to be?\00"
@global_var_2065 = constant [3 x i8] c"%d\00"
@global_var_2068 = constant [54 x i8] c"Error: Password length must be at least 8 characters.\00"
@global_var_209e = constant [27 x i8] c"\0AYour new password is: %s\0A\00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110(i32 %seed) local_unnamed_addr {
dec_label_pc_1110:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(i32* %timer) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %storemerge.reg2mem = alloca i64, !insn.addr !31
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %1 = call i32 @puts(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !33
  %2 = call i32 @time(i32* null), !insn.addr !34
  call void @srand(i32 %2), !insn.addr !35
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([45 x i8], [45 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !36
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2065, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !37
  %5 = load i64, i64* %stack_var_-28, align 8, !insn.addr !38
  %6 = trunc i64 %5 to i32, !insn.addr !38
  %7 = icmp sgt i32 %6, 7, !insn.addr !39
  br i1 %7, label %dec_label_pc_12d1, label %dec_label_pc_12bb, !insn.addr !39

dec_label_pc_12bb:                                ; preds = %dec_label_pc_1249
  %8 = call i32 @puts(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !40
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !41
  br label %dec_label_pc_130b, !insn.addr !41

dec_label_pc_12d1:                                ; preds = %dec_label_pc_1249
  %9 = and i64 %5, 4294967295, !insn.addr !42
  %10 = call i64 @generate_password(i64 %9), !insn.addr !43
  %11 = inttoptr i64 %10 to i8*, !insn.addr !44
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_209e, i64 0, i64 0), i8* %11), !insn.addr !44
  %13 = inttoptr i64 %10 to i64*, !insn.addr !45
  call void @free(i64* %13), !insn.addr !45
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !46
  br label %dec_label_pc_130b, !insn.addr !46

dec_label_pc_130b:                                ; preds = %dec_label_pc_12d1, %dec_label_pc_12bb
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %15 = icmp eq i64 %0, %14, !insn.addr !47
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %15, label %dec_label_pc_131f, label %dec_label_pc_131a, !insn.addr !48

dec_label_pc_131a:                                ; preds = %dec_label_pc_130b
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_131f, !insn.addr !49

dec_label_pc_131f:                                ; preds = %dec_label_pc_131a, %dec_label_pc_130b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 2, 1, 15, 13 }
}

define i64 @generate_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_1321:
  %rax.0.reg2mem = alloca i64, !insn.addr !51
  %storemerge.in14.reg2mem = alloca i32, !insn.addr !51
  %storemerge15.reg2mem = alloca i32, !insn.addr !51
  %stack_var_-152.3.lcssa.reg2mem = alloca i8*, !insn.addr !51
  %stack_var_-152.316.reg2mem = alloca i8*, !insn.addr !51
  %storemerge517.reg2mem = alloca i32, !insn.addr !51
  %stack_var_-152.0.lcssa.reg2mem = alloca i8*, !insn.addr !51
  %stack_var_-152.024.reg2mem = alloca i8*, !insn.addr !51
  %storemerge825.reg2mem = alloca i32, !insn.addr !51
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !52
  %1 = trunc i64 %arg1 to i32, !insn.addr !53
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %3 = icmp slt i32 %1, 0
  %4 = zext i1 %3 to i32, !insn.addr !55
  %5 = add i32 %4, %1, !insn.addr !56
  %6 = ashr i32 %5, 1, !insn.addr !57
  %7 = add i32 %1, 1, !insn.addr !58
  %8 = call i64* @malloc(i32 %7), !insn.addr !59
  %9 = bitcast i64* %8 to i8*
  %10 = icmp sgt i32 %5, 1, !insn.addr !60
  store i8* %9, i8** %stack_var_-152.0.lcssa.reg2mem, !insn.addr !60
  br i1 %10, label %dec_label_pc_1497.lr.ph, label %dec_label_pc_155b.preheader, !insn.addr !60

dec_label_pc_1497.lr.ph:                          ; preds = %dec_label_pc_1321
  %11 = add i64 %0, -112
  store i32 0, i32* %storemerge825.reg2mem
  store i8* %9, i8** %stack_var_-152.024.reg2mem
  br label %dec_label_pc_1497

dec_label_pc_1497:                                ; preds = %dec_label_pc_1497.lr.ph, %dec_label_pc_1497
  %stack_var_-152.024.reload = load i8*, i8** %stack_var_-152.024.reg2mem
  %storemerge825.reload = load i32, i32* %storemerge825.reg2mem
  %12 = call i32 @rand(), !insn.addr !61
  %13 = sext i32 %12 to i64, !insn.addr !62
  %14 = ptrtoint i8* %stack_var_-152.024.reload to i64, !insn.addr !63
  %15 = add i64 %14, 1, !insn.addr !64
  %16 = inttoptr i64 %15 to i8*
  %17 = add i64 %11, %13, !insn.addr !65
  %18 = inttoptr i64 %17 to i8*, !insn.addr !65
  %19 = load i8, i8* %18, align 1, !insn.addr !65
  store i8 %19, i8* %stack_var_-152.024.reload, align 1, !insn.addr !66
  %20 = add nuw nsw i32 %storemerge825.reload, 1, !insn.addr !67
  %21 = icmp slt i32 %20, %6, !insn.addr !60
  store i32 %20, i32* %storemerge825.reg2mem, !insn.addr !60
  store i8* %16, i8** %stack_var_-152.024.reg2mem, !insn.addr !60
  store i8* %16, i8** %stack_var_-152.0.lcssa.reg2mem, !insn.addr !60
  br i1 %21, label %dec_label_pc_1497, label %dec_label_pc_155b.preheader, !insn.addr !60

dec_label_pc_155b.preheader:                      ; preds = %dec_label_pc_1497, %dec_label_pc_1321
  %stack_var_-152.0.lcssa.reload = load i8*, i8** %stack_var_-152.0.lcssa.reg2mem
  br i1 false, label %dec_label_pc_1506.lr.ph, label %dec_label_pc_1640.preheader, !insn.addr !68

dec_label_pc_1506.lr.ph:                          ; preds = %dec_label_pc_155b.preheader
  br label %dec_label_pc_1506

dec_label_pc_1506:                                ; preds = %dec_label_pc_1506.lr.ph, %dec_label_pc_1506
  br i1 undef, label %dec_label_pc_1506, label %dec_label_pc_1575.lr.ph, !insn.addr !68

dec_label_pc_1575.lr.ph:                          ; preds = %dec_label_pc_1506
  br label %dec_label_pc_1575

dec_label_pc_1575:                                ; preds = %dec_label_pc_1575.lr.ph, %dec_label_pc_1575
  br i1 undef, label %dec_label_pc_1575, label %dec_label_pc_1640.preheader.loopexit, !insn.addr !69

dec_label_pc_1640.preheader.loopexit:             ; preds = %dec_label_pc_1575
  br label %dec_label_pc_1640.preheader

dec_label_pc_1640.preheader:                      ; preds = %dec_label_pc_1640.preheader.loopexit, %dec_label_pc_155b.preheader
  %22 = sdiv i32 %1, 8, !insn.addr !70
  %factor = mul nsw i32 %22, -2
  %23 = sub i32 %1, %6, !insn.addr !71
  %24 = add i32 %23, %factor, !insn.addr !72
  %25 = icmp sgt i32 %24, 0, !insn.addr !73
  store i8* %stack_var_-152.0.lcssa.reload, i8** %stack_var_-152.3.lcssa.reg2mem, !insn.addr !73
  br i1 %25, label %dec_label_pc_15de.lr.ph, label %dec_label_pc_164e, !insn.addr !73

dec_label_pc_15de.lr.ph:                          ; preds = %dec_label_pc_1640.preheader
  %26 = add i64 %0, -48
  store i32 0, i32* %storemerge517.reg2mem
  store i8* %stack_var_-152.0.lcssa.reload, i8** %stack_var_-152.316.reg2mem
  br label %dec_label_pc_15de

dec_label_pc_15de:                                ; preds = %dec_label_pc_15de, %dec_label_pc_15de.lr.ph
  %stack_var_-152.316.reload = load i8*, i8** %stack_var_-152.316.reg2mem
  %storemerge517.reload = load i32, i32* %storemerge517.reg2mem
  %27 = call i32 @rand(), !insn.addr !74
  %28 = sext i32 %27 to i64, !insn.addr !75
  %29 = ptrtoint i8* %stack_var_-152.316.reload to i64, !insn.addr !76
  %30 = add i64 %29, 1, !insn.addr !77
  %31 = inttoptr i64 %30 to i8*
  %32 = add i64 %26, %28, !insn.addr !78
  %33 = inttoptr i64 %32 to i8*, !insn.addr !78
  %34 = load i8, i8* %33, align 1, !insn.addr !78
  store i8 %34, i8* %stack_var_-152.316.reload, align 1, !insn.addr !79
  %35 = add nuw nsw i32 %storemerge517.reload, 1, !insn.addr !80
  %exitcond = icmp eq i32 %35, %24
  store i32 %35, i32* %storemerge517.reg2mem, !insn.addr !73
  store i8* %31, i8** %stack_var_-152.316.reg2mem, !insn.addr !73
  store i8* %31, i8** %stack_var_-152.3.lcssa.reg2mem, !insn.addr !73
  br i1 %exitcond, label %dec_label_pc_164e, label %dec_label_pc_15de, !insn.addr !73

dec_label_pc_164e:                                ; preds = %dec_label_pc_15de, %dec_label_pc_1640.preheader
  %36 = ptrtoint i64* %8 to i64, !insn.addr !59
  %stack_var_-152.3.lcssa.reload = load i8*, i8** %stack_var_-152.3.lcssa.reg2mem
  store i8 0, i8* %stack_var_-152.3.lcssa.reload, align 1, !insn.addr !81
  %storemerge13 = add i32 %1, -1
  %37 = icmp eq i32 %storemerge13, 0, !insn.addr !82
  %38 = icmp slt i32 %storemerge13, 0, !insn.addr !82
  %39 = icmp eq i1 %38, false, !insn.addr !83
  %40 = icmp eq i1 %37, false, !insn.addr !83
  %41 = icmp eq i1 %39, %40, !insn.addr !83
  store i32 %storemerge13, i32* %storemerge15.reg2mem, !insn.addr !83
  store i32 %1, i32* %storemerge.in14.reg2mem, !insn.addr !83
  br i1 %41, label %dec_label_pc_166c, label %dec_label_pc_16fa, !insn.addr !83

dec_label_pc_166c:                                ; preds = %dec_label_pc_164e, %dec_label_pc_166c
  %storemerge.in14.reload = load i32, i32* %storemerge.in14.reg2mem
  %storemerge15.reload = load i32, i32* %storemerge15.reg2mem
  %42 = call i32 @rand(), !insn.addr !84
  %43 = ashr i32 %42, 31, !insn.addr !85
  %44 = zext i32 %42 to i64, !insn.addr !86
  %45 = zext i32 %43 to i64, !insn.addr !86
  %46 = mul i64 %45, 4294967296, !insn.addr !86
  %47 = or i64 %46, %44, !insn.addr !86
  %48 = zext i32 %storemerge.in14.reload to i64, !insn.addr !86
  %49 = srem i64 %47, %48, !insn.addr !86
  %50 = sext i32 %storemerge15.reload to i64, !insn.addr !87
  %51 = add i64 %50, %36, !insn.addr !88
  %52 = inttoptr i64 %51 to i8*, !insn.addr !89
  %53 = load i8, i8* %52, align 1, !insn.addr !89
  %sext3 = mul i64 %49, 4294967296
  %54 = ashr exact i64 %sext3, 32, !insn.addr !90
  %55 = add i64 %54, %36, !insn.addr !91
  %56 = inttoptr i64 %55 to i8*, !insn.addr !92
  %57 = load i8, i8* %56, align 1, !insn.addr !92
  store i8 %57, i8* %52, align 1, !insn.addr !93
  store i8 %53, i8* %56, align 1, !insn.addr !94
  %storemerge = add i32 %storemerge15.reload, -1
  %58 = icmp eq i32 %storemerge, 0, !insn.addr !82
  %59 = icmp slt i32 %storemerge, 0, !insn.addr !82
  %60 = icmp eq i1 %59, false, !insn.addr !83
  %61 = icmp eq i1 %58, false, !insn.addr !83
  %62 = icmp eq i1 %60, %61, !insn.addr !83
  store i32 %storemerge, i32* %storemerge15.reg2mem, !insn.addr !83
  store i32 %storemerge15.reload, i32* %storemerge.in14.reg2mem, !insn.addr !83
  br i1 %62, label %dec_label_pc_166c, label %dec_label_pc_16fa, !insn.addr !83

dec_label_pc_16fa:                                ; preds = %dec_label_pc_166c, %dec_label_pc_164e
  %63 = call i64 @__readfsqword(i64 40), !insn.addr !95
  %64 = icmp eq i64 %2, %63, !insn.addr !95
  store i64 %36, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %64, label %dec_label_pc_1715, label %dec_label_pc_1710, !insn.addr !96

dec_label_pc_1710:                                ; preds = %dec_label_pc_16fa
  call void @__stack_chk_fail(), !insn.addr !97
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !97
  br label %dec_label_pc_1715, !insn.addr !97

dec_label_pc_1715:                                ; preds = %dec_label_pc_1710, %dec_label_pc_16fa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !98

; uselistorder directives
  uselistorder i32 %storemerge, { 0, 2, 1 }
  uselistorder i32 %storemerge15.reload, { 0, 2, 1 }
  uselistorder i8* %stack_var_-152.316.reload, { 1, 0 }
  uselistorder i8* %stack_var_-152.0.lcssa.reload, { 1, 0 }
  uselistorder i8* %stack_var_-152.024.reload, { 1, 0 }
  uselistorder i8* %9, { 1, 0 }
  uselistorder i64* %8, { 1, 0 }
  uselistorder i32 %1, { 0, 5, 4, 2, 6, 3, 1 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i32* %storemerge825.reg2mem, { 1, 0, 2 }
  uselistorder i8** %stack_var_-152.024.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge517.reg2mem, { 1, 0, 2 }
  uselistorder i8** %stack_var_-152.316.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge15.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge.in14.reg2mem, { 2, 0, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 -1, { 1, 0 }
  uselistorder i1 false, { 4, 3, 1, 2, 0, 5 }
  uselistorder i64 1, { 1, 2, 0 }
  uselistorder i32 ()* @rand, { 2, 0, 1, 3 }
  uselistorder i32 0, { 6, 7, 4, 5, 0, 3, 1, 2 }
  uselistorder label %dec_label_pc_166c, { 1, 0 }
  uselistorder label %dec_label_pc_1575, { 1, 0 }
  uselistorder label %dec_label_pc_1506, { 1, 0 }
  uselistorder label %dec_label_pc_1497, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1718:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !99

; uselistorder directives
  uselistorder i32 1, { 1, 18, 19, 14, 20, 21, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 16, 12, 11, 0, 17, 13 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4693}
!33 = !{i64 4718}
!34 = !{i64 4728}
!35 = !{i64 4735}
!36 = !{i64 4755}
!37 = !{i64 4782}
!38 = !{i64 4787}
!39 = !{i64 4793}
!40 = !{i64 4805}
!41 = !{i64 4815}
!42 = !{i64 4820}
!43 = !{i64 4822}
!44 = !{i64 4853}
!45 = !{i64 4865}
!46 = !{i64 4870}
!47 = !{i64 4879}
!48 = !{i64 4888}
!49 = !{i64 4890}
!50 = !{i64 4896}
!51 = !{i64 4897}
!52 = !{i64 4902}
!53 = !{i64 4912}
!54 = !{i64 4918}
!55 = !{i64 5130}
!56 = !{i64 5133}
!57 = !{i64 5135}
!58 = !{i64 5225}
!59 = !{i64 5233}
!60 = !{i64 5368}
!61 = !{i64 5271}
!62 = !{i64 5276}
!63 = !{i64 5324}
!64 = !{i64 5331}
!65 = !{i64 5342}
!66 = !{i64 5347}
!67 = !{i64 5349}
!68 = !{i64 5479}
!69 = !{i64 5584}
!70 = !{i64 5157}
!71 = !{i64 5201}
!72 = !{i64 5207}
!73 = !{i64 5708}
!74 = !{i64 5598}
!75 = !{i64 5603}
!76 = !{i64 5664}
!77 = !{i64 5671}
!78 = !{i64 5682}
!79 = !{i64 5687}
!80 = !{i64 5689}
!81 = !{i64 5717}
!82 = !{i64 5869}
!83 = !{i64 5876}
!84 = !{i64 5740}
!85 = !{i64 5754}
!86 = !{i64 5755}
!87 = !{i64 5769}
!88 = !{i64 5779}
!89 = !{i64 5782}
!90 = !{i64 5797}
!91 = !{i64 5807}
!92 = !{i64 5829}
!93 = !{i64 5832}
!94 = !{i64 5860}
!95 = !{i64 5893}
!96 = !{i64 5902}
!97 = !{i64 5904}
!98 = !{i64 5910}
!99 = !{i64 5924}
