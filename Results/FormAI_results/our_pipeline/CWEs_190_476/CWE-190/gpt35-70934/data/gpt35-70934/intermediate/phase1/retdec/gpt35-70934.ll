source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [32 x i8] c"Enter desired password length: \00"
@global_var_2028 = constant [3 x i8] c"%d\00"
@global_var_2030 = constant [47 x i8] c"Include lowercase letters? (1 = yes, 0 = no): \00"
@global_var_2060 = constant [47 x i8] c"Include uppercase letters? (1 = yes, 0 = no): \00"
@global_var_2090 = constant [37 x i8] c"Include numbers? (1 = yes, 0 = no): \00"
@global_var_20b8 = constant [48 x i8] c"Include special characters? (1 = yes, 0 = no): \00"
@global_var_20e8 = constant [14 x i8] c"Password: %s\0A\00"
@global_var_20f6 = constant [20 x i8] c"Password is secure.\00"
@global_var_210a = constant [24 x i8] c"Password is not secure.\00"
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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10e0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10e0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1120(i32 %seed) local_unnamed_addr {
dec_label_pc_1120:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1130(i32* %timer) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1160() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i16** @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i16** @__ctype_b_loc(), !insn.addr !16
  ret i16** %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 5843, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @generate_password(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5) local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv28.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-200.5.reg2mem = alloca i32, !insn.addr !32
  %indvars.iv33.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv35.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-200.3.reg2mem = alloca i32, !insn.addr !32
  %indvars.iv38.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv40.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-200.1.reg2mem = alloca i32, !insn.addr !32
  %indvars.iv43.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-248 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-248 to i64, !insn.addr !33
  %1 = trunc i64 %arg2 to i32, !insn.addr !34
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %3 = icmp eq i32 %1, 0, !insn.addr !36
  %spec.select = select i1 %3, i32 0, i32 26
  %4 = trunc i64 %arg3 to i32, !insn.addr !37
  %5 = icmp eq i32 %4, 0, !insn.addr !37
  %6 = add nuw nsw i32 %spec.select, 26
  %stack_var_-204.1 = select i1 %5, i32 %spec.select, i32 %6
  %7 = trunc i64 %arg4 to i32, !insn.addr !38
  %8 = icmp eq i32 %7, 0, !insn.addr !38
  %9 = add nuw nsw i32 %stack_var_-204.1, 10
  %spec.select16 = select i1 %8, i32 %stack_var_-204.1, i32 %9
  %10 = trunc i64 %arg5 to i32, !insn.addr !39
  %11 = icmp eq i32 %10, 0, !insn.addr !39
  %12 = add nuw nsw i32 %spec.select16, 30
  %stack_var_-204.3 = select i1 %11, i32 %spec.select16, i32 %12
  %13 = trunc i32 %stack_var_-204.3 to i8, !insn.addr !40
  %14 = add i8 %13, 15, !insn.addr !41
  %15 = udiv i8 %14, 16
  %16 = mul i8 %15, 16
  %17 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !42
  %18 = zext i8 %16 to i64
  %19 = sub i64 %0, %18, !insn.addr !43
  store i32 0, i32* %stack_var_-200.1.reg2mem, !insn.addr !44
  br i1 %3, label %dec_label_pc_14c3, label %dec_label_pc_14b8.preheader, !insn.addr !44

dec_label_pc_14b8.preheader:                      ; preds = %dec_label_pc_1269
  %20 = add i64 %17, -128, !insn.addr !45
  store i64 0, i64* %indvars.iv43.reg2mem
  br label %dec_label_pc_148b

dec_label_pc_148b:                                ; preds = %dec_label_pc_148b, %dec_label_pc_14b8.preheader
  %indvars.iv43.reload = load i64, i64* %indvars.iv43.reg2mem
  %21 = add i64 %20, %indvars.iv43.reload, !insn.addr !45
  %22 = inttoptr i64 %21 to i8*, !insn.addr !45
  %23 = load i8, i8* %22, align 1, !insn.addr !45
  %24 = add i64 %indvars.iv43.reload, %19, !insn.addr !46
  %25 = inttoptr i64 %24 to i8*, !insn.addr !46
  store i8 %23, i8* %25, align 1, !insn.addr !46
  %indvars.iv.next44 = add nuw nsw i64 %indvars.iv43.reload, 1
  %exitcond45 = icmp eq i64 %indvars.iv.next44, 26
  store i64 %indvars.iv.next44, i64* %indvars.iv43.reg2mem, !insn.addr !47
  store i32 26, i32* %stack_var_-200.1.reg2mem, !insn.addr !47
  br i1 %exitcond45, label %dec_label_pc_14c3, label %dec_label_pc_148b, !insn.addr !47

dec_label_pc_14c3:                                ; preds = %dec_label_pc_148b, %dec_label_pc_1269
  %stack_var_-200.1.reload = load i32, i32* %stack_var_-200.1.reg2mem
  store i32 %stack_var_-200.1.reload, i32* %stack_var_-200.3.reg2mem, !insn.addr !48
  br i1 %5, label %dec_label_pc_1510, label %dec_label_pc_1505.preheader, !insn.addr !48

dec_label_pc_1505.preheader:                      ; preds = %dec_label_pc_14c3
  %26 = add i64 %17, -96, !insn.addr !49
  %27 = zext i32 %stack_var_-200.1.reload to i64
  store i64 %27, i64* %indvars.iv40.reg2mem
  store i64 0, i64* %indvars.iv38.reg2mem
  br label %dec_label_pc_14d8

dec_label_pc_14d8:                                ; preds = %dec_label_pc_14d8, %dec_label_pc_1505.preheader
  %indvars.iv38.reload = load i64, i64* %indvars.iv38.reg2mem
  %indvars.iv40.reload = load i64, i64* %indvars.iv40.reg2mem
  %28 = add i64 %26, %indvars.iv38.reload, !insn.addr !49
  %29 = inttoptr i64 %28 to i8*, !insn.addr !49
  %30 = load i8, i8* %29, align 1, !insn.addr !49
  %31 = add i64 %indvars.iv40.reload, %19, !insn.addr !50
  %32 = inttoptr i64 %31 to i8*, !insn.addr !50
  store i8 %30, i8* %32, align 1, !insn.addr !50
  %indvars.iv.next41 = add nuw nsw i64 %indvars.iv40.reload, 1
  %indvars.iv.next39 = add nuw nsw i64 %indvars.iv38.reload, 1
  %exitcond42 = icmp eq i64 %indvars.iv.next39, 26
  store i64 %indvars.iv.next41, i64* %indvars.iv40.reg2mem, !insn.addr !51
  store i64 %indvars.iv.next39, i64* %indvars.iv38.reg2mem, !insn.addr !51
  br i1 %exitcond42, label %dec_label_pc_1510.loopexit, label %dec_label_pc_14d8, !insn.addr !51

dec_label_pc_1510.loopexit:                       ; preds = %dec_label_pc_14d8
  %33 = trunc i64 %indvars.iv.next41 to i32
  store i32 %33, i32* %stack_var_-200.3.reg2mem
  br label %dec_label_pc_1510

dec_label_pc_1510:                                ; preds = %dec_label_pc_1510.loopexit, %dec_label_pc_14c3
  %stack_var_-200.3.reload = load i32, i32* %stack_var_-200.3.reg2mem
  store i32 %stack_var_-200.3.reload, i32* %stack_var_-200.5.reg2mem, !insn.addr !52
  br i1 %8, label %dec_label_pc_1560, label %dec_label_pc_1555.preheader, !insn.addr !52

dec_label_pc_1555.preheader:                      ; preds = %dec_label_pc_1510
  %34 = add i64 %17, -139, !insn.addr !53
  %35 = zext i32 %stack_var_-200.3.reload to i64
  store i64 %35, i64* %indvars.iv35.reg2mem
  store i64 0, i64* %indvars.iv33.reg2mem
  br label %dec_label_pc_1525

dec_label_pc_1525:                                ; preds = %dec_label_pc_1525, %dec_label_pc_1555.preheader
  %indvars.iv33.reload = load i64, i64* %indvars.iv33.reg2mem
  %indvars.iv35.reload = load i64, i64* %indvars.iv35.reg2mem
  %36 = add i64 %34, %indvars.iv33.reload, !insn.addr !53
  %37 = inttoptr i64 %36 to i8*, !insn.addr !53
  %38 = load i8, i8* %37, align 1, !insn.addr !53
  %39 = add i64 %indvars.iv35.reload, %19, !insn.addr !54
  %40 = inttoptr i64 %39 to i8*, !insn.addr !54
  store i8 %38, i8* %40, align 1, !insn.addr !54
  %indvars.iv.next36 = add nuw nsw i64 %indvars.iv35.reload, 1
  %indvars.iv.next34 = add nuw nsw i64 %indvars.iv33.reload, 1
  %exitcond37 = icmp eq i64 %indvars.iv.next34, 10
  store i64 %indvars.iv.next36, i64* %indvars.iv35.reg2mem, !insn.addr !55
  store i64 %indvars.iv.next34, i64* %indvars.iv33.reg2mem, !insn.addr !55
  br i1 %exitcond37, label %dec_label_pc_1560.loopexit, label %dec_label_pc_1525, !insn.addr !55

dec_label_pc_1560.loopexit:                       ; preds = %dec_label_pc_1525
  %41 = trunc i64 %indvars.iv.next36 to i32
  store i32 %41, i32* %stack_var_-200.5.reg2mem
  br label %dec_label_pc_1560

dec_label_pc_1560:                                ; preds = %dec_label_pc_1560.loopexit, %dec_label_pc_1510
  br i1 %11, label %dec_label_pc_15ad, label %dec_label_pc_15a2.preheader, !insn.addr !56

dec_label_pc_15a2.preheader:                      ; preds = %dec_label_pc_1560
  %stack_var_-200.5.reload = load i32, i32* %stack_var_-200.5.reg2mem
  %42 = add i64 %17, -64, !insn.addr !57
  %43 = zext i32 %stack_var_-200.5.reload to i64
  store i64 %43, i64* %indvars.iv30.reg2mem
  store i64 0, i64* %indvars.iv28.reg2mem
  br label %dec_label_pc_1575

dec_label_pc_1575:                                ; preds = %dec_label_pc_1575, %dec_label_pc_15a2.preheader
  %indvars.iv28.reload = load i64, i64* %indvars.iv28.reg2mem
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  %44 = add i64 %42, %indvars.iv28.reload, !insn.addr !57
  %45 = inttoptr i64 %44 to i8*, !insn.addr !57
  %46 = load i8, i8* %45, align 1, !insn.addr !57
  %47 = add i64 %indvars.iv30.reload, %19, !insn.addr !58
  %48 = inttoptr i64 %47 to i8*, !insn.addr !58
  store i8 %46, i8* %48, align 1, !insn.addr !58
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %indvars.iv.next29 = add nuw nsw i64 %indvars.iv28.reload, 1
  %exitcond32 = icmp eq i64 %indvars.iv.next29, 30
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !59
  store i64 %indvars.iv.next29, i64* %indvars.iv28.reg2mem, !insn.addr !59
  br i1 %exitcond32, label %dec_label_pc_15ad, label %dec_label_pc_1575, !insn.addr !59

dec_label_pc_15ad:                                ; preds = %dec_label_pc_1575, %dec_label_pc_1560
  %sext = mul i64 %arg1, 4294967296
  %49 = ashr exact i64 %sext, 32, !insn.addr !60
  %50 = call i32 @time(i32* null), !insn.addr !61
  call void @srand(i32 %50), !insn.addr !62
  %51 = trunc i64 %49 to i32, !insn.addr !63
  %52 = add i32 %51, 1, !insn.addr !64
  %53 = call i64* @malloc(i32 %52), !insn.addr !65
  %54 = ptrtoint i64* %53 to i64, !insn.addr !65
  %55 = icmp sgt i32 %51, 0, !insn.addr !66
  br i1 %55, label %dec_label_pc_15e4.lr.ph, label %dec_label_pc_1634, !insn.addr !66

dec_label_pc_15e4.lr.ph:                          ; preds = %dec_label_pc_15ad
  %56 = zext i32 %stack_var_-204.3 to i64
  %wide.trip.count = and i64 %49, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_15e4

dec_label_pc_15e4:                                ; preds = %dec_label_pc_15e4, %dec_label_pc_15e4.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %57 = call i32 @rand(), !insn.addr !67
  %58 = ashr i32 %57, 31, !insn.addr !68
  %59 = zext i32 %57 to i64, !insn.addr !69
  %60 = zext i32 %58 to i64, !insn.addr !69
  %61 = mul i64 %60, 4294967296, !insn.addr !69
  %62 = or i64 %61, %59, !insn.addr !69
  %63 = srem i64 %62, %56, !insn.addr !69
  %64 = add i64 %indvars.iv.reload, %54, !insn.addr !70
  %sext11 = mul i64 %63, 4294967296
  %65 = ashr exact i64 %sext11, 32, !insn.addr !71
  %66 = add i64 %65, %19, !insn.addr !72
  %67 = inttoptr i64 %66 to i8*, !insn.addr !72
  %68 = load i8, i8* %67, align 1, !insn.addr !72
  %69 = inttoptr i64 %64 to i8*, !insn.addr !73
  store i8 %68, i8* %69, align 1, !insn.addr !73
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !66
  br i1 %exitcond, label %dec_label_pc_1634, label %dec_label_pc_15e4, !insn.addr !66

dec_label_pc_1634:                                ; preds = %dec_label_pc_15e4, %dec_label_pc_15ad
  %70 = add i64 %49, %54, !insn.addr !74
  %71 = inttoptr i64 %70 to i8*, !insn.addr !75
  store i8 0, i8* %71, align 1, !insn.addr !75
  %72 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %73 = icmp eq i64 %2, %72, !insn.addr !76
  store i64 %54, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %73, label %dec_label_pc_1668, label %dec_label_pc_1663, !insn.addr !77

dec_label_pc_1663:                                ; preds = %dec_label_pc_1634
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_1668, !insn.addr !78

dec_label_pc_1668:                                ; preds = %dec_label_pc_1663, %dec_label_pc_1634
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64 %indvars.iv.next36, { 1, 0 }
  uselistorder i32 %stack_var_-200.3.reload, { 1, 0 }
  uselistorder i64 %indvars.iv.next41, { 1, 0 }
  uselistorder i32 %stack_var_-200.1.reload, { 1, 0 }
  uselistorder i64 %indvars.iv43.reload, { 0, 2, 1 }
  uselistorder i64 %17, { 3, 2, 1, 0 }
  uselistorder i32 %stack_var_-204.3, { 1, 0 }
  uselistorder i64* %indvars.iv43.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv40.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv38.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv35.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv33.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv30.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv28.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 26, { 1, 0 }
  uselistorder i32 26, { 0, 2, 1 }
}

define i64 @is_alphanumeric(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_166e:
  %storemerge.reg2mem = alloca i64, !insn.addr !80
  %storemerge23.reg2mem = alloca i32, !insn.addr !80
  %0 = trunc i64 %arg2 to i32, !insn.addr !81
  %1 = icmp sgt i32 %0, 0, !insn.addr !82
  store i32 0, i32* %storemerge23.reg2mem, !insn.addr !82
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !82
  br i1 %1, label %dec_label_pc_168a, label %dec_label_pc_16d1, !insn.addr !82

dec_label_pc_168a:                                ; preds = %dec_label_pc_166e, %dec_label_pc_16c4
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %2 = call i16** @__ctype_b_loc(), !insn.addr !83
  %3 = load i16*, i16** %2, align 8, !insn.addr !84
  %4 = ptrtoint i16* %3 to i64, !insn.addr !84
  %5 = sext i32 %storemerge23.reload to i64, !insn.addr !85
  %6 = add i64 %5, %arg1, !insn.addr !86
  %7 = inttoptr i64 %6 to i8*, !insn.addr !87
  %8 = load i8, i8* %7, align 1, !insn.addr !87
  %9 = sext i8 %8 to i64, !insn.addr !88
  %10 = mul i64 %9, 2, !insn.addr !89
  %11 = add i64 %10, %4, !insn.addr !90
  %12 = inttoptr i64 %11 to i16*, !insn.addr !91
  %13 = load i16, i16* %12, align 2, !insn.addr !91
  %14 = and i16 %13, 8
  %15 = icmp eq i16 %14, 0, !insn.addr !92
  %16 = icmp eq i1 %15, false, !insn.addr !93
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !93
  br i1 %16, label %dec_label_pc_16c4, label %dec_label_pc_16d1, !insn.addr !93

dec_label_pc_16c4:                                ; preds = %dec_label_pc_168a
  %17 = add nuw i32 %storemerge23.reload, 1, !insn.addr !94
  %18 = icmp slt i32 %17, %0, !insn.addr !82
  store i32 %17, i32* %storemerge23.reg2mem, !insn.addr !82
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !82
  br i1 %18, label %dec_label_pc_168a, label %dec_label_pc_16d1, !insn.addr !82

dec_label_pc_16d1:                                ; preds = %dec_label_pc_168a, %dec_label_pc_16c4, %dec_label_pc_166e
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !95

; uselistorder directives
  uselistorder i32 %storemerge23.reload, { 1, 0 }
  uselistorder i32 %0, { 1, 0 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 0, 1 }
  uselistorder i64 1, { 0, 1, 9, 8, 7, 6, 5, 4, 3, 2 }
  uselistorder label %dec_label_pc_16d1, { 1, 0, 2 }
  uselistorder label %dec_label_pc_168a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_16d3:
  %rax.0.reg2mem = alloca i64, !insn.addr !96
  %stack_var_-32 = alloca i64, align 8
  %stack_var_-36 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !97
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !98
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-48), !insn.addr !99
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !100
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-44), !insn.addr !101
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !102
  %6 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !103
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([37 x i8], [37 x i8]* @global_var_2090, i64 0, i64 0)), !insn.addr !104
  %8 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-36), !insn.addr !105
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([48 x i8], [48 x i8]* @global_var_20b8, i64 0, i64 0)), !insn.addr !106
  %10 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-32), !insn.addr !107
  %11 = load i64, i64* %stack_var_-32, align 8, !insn.addr !108
  %12 = load i64, i64* %stack_var_-36, align 8, !insn.addr !109
  %13 = and i64 %12, 4294967295, !insn.addr !109
  %14 = load i64, i64* %stack_var_-40, align 8, !insn.addr !110
  %15 = and i64 %14, 4294967295, !insn.addr !110
  %16 = load i64, i64* %stack_var_-44, align 8, !insn.addr !111
  %17 = and i64 %16, 4294967295, !insn.addr !111
  %18 = load i64, i64* %stack_var_-48, align 8, !insn.addr !112
  %19 = and i64 %11, 4294967295, !insn.addr !113
  %20 = and i64 %18, 4294967295, !insn.addr !114
  %21 = call i64 @generate_password(i64 %20, i64 %17, i64 %15, i64 %13, i64 %19), !insn.addr !115
  %22 = load i64, i64* %stack_var_-48, align 8, !insn.addr !116
  %23 = and i64 %22, 4294967295, !insn.addr !117
  %24 = call i64 @is_alphanumeric(i64 %21, i64 %23), !insn.addr !118
  %25 = trunc i64 %24 to i32, !insn.addr !119
  %26 = inttoptr i64 %21 to i8*, !insn.addr !120
  %27 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_20e8, i64 0, i64 0), i8* %26), !insn.addr !120
  %28 = icmp eq i32 %25, 0, !insn.addr !121
  br i1 %28, label %dec_label_pc_183c, label %dec_label_pc_182b, !insn.addr !122

dec_label_pc_182b:                                ; preds = %dec_label_pc_16d3
  %29 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_20f6, i64 0, i64 0)), !insn.addr !123
  br label %dec_label_pc_184b, !insn.addr !124

dec_label_pc_183c:                                ; preds = %dec_label_pc_16d3
  %30 = call i32 @puts(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_210a, i64 0, i64 0)), !insn.addr !125
  br label %dec_label_pc_184b, !insn.addr !125

dec_label_pc_184b:                                ; preds = %dec_label_pc_183c, %dec_label_pc_182b
  %31 = inttoptr i64 %21 to i64*, !insn.addr !126
  call void @free(i64* %31), !insn.addr !126
  %32 = call i64 @__readfsqword(i64 40), !insn.addr !127
  %33 = icmp eq i64 %0, %32, !insn.addr !127
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !128
  br i1 %33, label %dec_label_pc_1870, label %dec_label_pc_186b, !insn.addr !128

dec_label_pc_186b:                                ; preds = %dec_label_pc_184b
  call void @__stack_chk_fail(), !insn.addr !129
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !129
  br label %dec_label_pc_1870, !insn.addr !129

dec_label_pc_1870:                                ; preds = %dec_label_pc_186b, %dec_label_pc_184b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !130

; uselistorder directives
  uselistorder i64* %stack_var_-48, { 1, 2, 0 }
  uselistorder i64* %stack_var_-44, { 1, 0 }
  uselistorder i64* %stack_var_-40, { 1, 0 }
  uselistorder i64* %stack_var_-36, { 1, 0 }
  uselistorder i64* %stack_var_-32, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 0, { 5, 0, 2, 3, 1, 6, 7, 8, 4, 9 }
  uselistorder i64 4294967295, { 1, 2, 3, 4, 5, 6, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 2, 4, 3, 0, 5 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 5, 4, 1, 0, 6 }
  uselistorder i64 0, { 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 1, 2, 3, 4, 5, 6, 28, 8, 7, 29, 27 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1874:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !131

; uselistorder directives
  uselistorder i32 1, { 1, 22, 21, 20, 19, 18, 2, 26, 4, 3, 27, 24, 23, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 0, 25, 17 }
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

declare i16** @__ctype_b_loc() local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4722}
!34 = !{i64 4735}
!35 = !{i64 4760}
!36 = !{i64 4986}
!37 = !{i64 5010}
!38 = !{i64 5034}
!39 = !{i64 5058}
!40 = !{i64 5102}
!41 = !{i64 5113}
!42 = !{i64 4718}
!43 = !{i64 5181}
!44 = !{i64 5245}
!45 = !{i64 5267}
!46 = !{i64 5287}
!47 = !{i64 5313}
!48 = !{i64 5322}
!49 = !{i64 5344}
!50 = !{i64 5364}
!51 = !{i64 5390}
!52 = !{i64 5399}
!53 = !{i64 5421}
!54 = !{i64 5444}
!55 = !{i64 5470}
!56 = !{i64 5479}
!57 = !{i64 5501}
!58 = !{i64 5521}
!59 = !{i64 5547}
!60 = !{i64 4729}
!61 = !{i64 5554}
!62 = !{i64 5561}
!63 = !{i64 5566}
!64 = !{i64 5572}
!65 = !{i64 5580}
!66 = !{i64 5682}
!67 = !{i64 5604}
!68 = !{i64 5609}
!69 = !{i64 5610}
!70 = !{i64 5638}
!71 = !{i64 5655}
!72 = !{i64 5657}
!73 = !{i64 5661}
!74 = !{i64 5700}
!75 = !{i64 5703}
!76 = !{i64 5720}
!77 = !{i64 5729}
!78 = !{i64 5731}
!79 = !{i64 5741}
!80 = !{i64 5742}
!81 = !{i64 5831}
!82 = !{i64 5834}
!83 = !{i64 5770}
!84 = !{i64 5775}
!85 = !{i64 5781}
!86 = !{i64 5788}
!87 = !{i64 5791}
!88 = !{i64 5794}
!89 = !{i64 5798}
!90 = !{i64 5801}
!91 = !{i64 5804}
!92 = !{i64 5813}
!93 = !{i64 5815}
!94 = !{i64 5824}
!95 = !{i64 5842}
!96 = !{i64 5843}
!97 = !{i64 5855}
!98 = !{i64 5885}
!99 = !{i64 5912}
!100 = !{i64 5932}
!101 = !{i64 5959}
!102 = !{i64 5979}
!103 = !{i64 6006}
!104 = !{i64 6026}
!105 = !{i64 6053}
!106 = !{i64 6073}
!107 = !{i64 6100}
!108 = !{i64 6105}
!109 = !{i64 6108}
!110 = !{i64 6111}
!111 = !{i64 6114}
!112 = !{i64 6117}
!113 = !{i64 6120}
!114 = !{i64 6123}
!115 = !{i64 6125}
!116 = !{i64 6134}
!117 = !{i64 6141}
!118 = !{i64 6146}
!119 = !{i64 6151}
!120 = !{i64 6176}
!121 = !{i64 6181}
!122 = !{i64 6185}
!123 = !{i64 6197}
!124 = !{i64 6202}
!125 = !{i64 6214}
!126 = !{i64 6226}
!127 = !{i64 6240}
!128 = !{i64 6249}
!129 = !{i64 6251}
!130 = !{i64 6257}
!131 = !{i64 6272}
