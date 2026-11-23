source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [24 x i8] c"RC4 encrypted data: %s\0A\00"
@global_var_201c = constant [14 x i8] c"SHA256 hash: \00"
@global_var_202a = constant [5 x i8] c"%02x\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i32 %c) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5636, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @rc4(i64* %arg1, i64 %arg2, i64* %arg3, i32 %arg4) local_unnamed_addr {
dec_label_pc_11a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-548.15.reg2mem = alloca i32, !insn.addr !26
  %stack_var_-552.06.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-548.08.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv11.reg2mem = alloca i64, !insn.addr !26
  %storemerge410.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !26
  %0 = ptrtoint i64* %arg1 to i64
  %stack_var_-8 = alloca i64, align 8
  %1 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !27
  %2 = and i64 %arg2, 4294967295
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %4 = add i64 %1, -528
  %5 = add i64 %1, -272
  store i64 0, i64* %indvars.iv14.reg2mem
  store i32 0, i32* %storemerge410.reg2mem
  br label %dec_label_pc_11f7

dec_label_pc_11f7:                                ; preds = %dec_label_pc_11f7, %dec_label_pc_11a9
  %storemerge410.reload = load i32, i32* %storemerge410.reg2mem
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  %6 = trunc i32 %storemerge410.reload to i8, !insn.addr !29
  %7 = add i64 %indvars.iv14.reload, %4, !insn.addr !29
  %8 = inttoptr i64 %7 to i8*, !insn.addr !29
  store i8 %6, i8* %8, align 1, !insn.addr !29
  %9 = trunc i64 %indvars.iv14.reload to i32
  %10 = ashr i32 %9, 31, !insn.addr !30
  %11 = zext i32 %10 to i64, !insn.addr !31
  %12 = mul i64 %11, 4294967296, !insn.addr !31
  %13 = or i64 %12, %indvars.iv14.reload, !insn.addr !31
  %14 = srem i64 %13, %2, !insn.addr !31
  %sext3 = mul i64 %14, 4294967296
  %15 = ashr exact i64 %sext3, 32, !insn.addr !32
  %16 = add i64 %15, %0, !insn.addr !33
  %17 = inttoptr i64 %16 to i8*, !insn.addr !34
  %18 = load i8, i8* %17, align 1, !insn.addr !34
  %19 = add i64 %indvars.iv14.reload, %5, !insn.addr !35
  %20 = inttoptr i64 %19 to i8*, !insn.addr !35
  store i8 %18, i8* %20, align 1, !insn.addr !35
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %21 = add nuw nsw i32 %storemerge410.reload, 1, !insn.addr !36
  %exitcond16 = icmp eq i64 %indvars.iv.next15, 256
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !37
  store i32 %21, i32* %storemerge410.reg2mem, !insn.addr !37
  store i64 0, i64* %indvars.iv11.reg2mem, !insn.addr !37
  store i32 0, i32* %stack_var_-548.08.reg2mem, !insn.addr !37
  br i1 %exitcond16, label %dec_label_pc_125e, label %dec_label_pc_11f7, !insn.addr !37

dec_label_pc_125e:                                ; preds = %dec_label_pc_11f7, %dec_label_pc_125e
  %stack_var_-548.08.reload = load i32, i32* %stack_var_-548.08.reg2mem
  %indvars.iv11.reload = load i64, i64* %indvars.iv11.reg2mem
  %22 = add i64 %indvars.iv11.reload, %4, !insn.addr !38
  %23 = inttoptr i64 %22 to i8*, !insn.addr !38
  %24 = load i8, i8* %23, align 1, !insn.addr !38
  %25 = zext i8 %24 to i32, !insn.addr !39
  %26 = add nsw i32 %stack_var_-548.08.reload, %25, !insn.addr !39
  %27 = add i64 %indvars.iv11.reload, %5, !insn.addr !40
  %28 = inttoptr i64 %27 to i8*, !insn.addr !40
  %29 = load i8, i8* %28, align 1, !insn.addr !40
  %30 = zext i8 %29 to i32, !insn.addr !41
  %31 = add nsw i32 %26, %30, !insn.addr !41
  %32 = srem i32 %31, 256, !insn.addr !42
  %33 = sext i32 %32 to i64, !insn.addr !43
  %34 = add i64 %4, %33, !insn.addr !44
  %35 = inttoptr i64 %34 to i8*, !insn.addr !44
  %36 = load i8, i8* %35, align 1, !insn.addr !44
  store i8 %36, i8* %23, align 1, !insn.addr !45
  store i8 %24, i8* %35, align 1, !insn.addr !46
  %indvars.iv.next12 = add nuw nsw i64 %indvars.iv11.reload, 1
  %exitcond13 = icmp eq i64 %indvars.iv.next12, 256
  store i64 %indvars.iv.next12, i64* %indvars.iv11.reg2mem, !insn.addr !47
  store i32 %32, i32* %stack_var_-548.08.reg2mem, !insn.addr !47
  br i1 %exitcond13, label %dec_label_pc_1430.preheader, label %dec_label_pc_125e, !insn.addr !47

dec_label_pc_1430.preheader:                      ; preds = %dec_label_pc_125e
  %37 = icmp sgt i32 %arg4, 0, !insn.addr !48
  br i1 %37, label %dec_label_pc_132e.preheader, label %dec_label_pc_1442, !insn.addr !48

dec_label_pc_132e.preheader:                      ; preds = %dec_label_pc_1430.preheader
  %38 = ptrtoint i64* %arg3 to i64
  %wide.trip.count = zext i32 %arg4 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %stack_var_-552.06.reg2mem
  store i32 0, i32* %stack_var_-548.15.reg2mem
  br label %dec_label_pc_132e

dec_label_pc_132e:                                ; preds = %dec_label_pc_132e.preheader, %dec_label_pc_132e
  %stack_var_-548.15.reload = load i32, i32* %stack_var_-548.15.reg2mem
  %stack_var_-552.06.reload = load i32, i32* %stack_var_-552.06.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %39 = add nsw i32 %stack_var_-552.06.reload, 1, !insn.addr !49
  %40 = srem i32 %39, 256, !insn.addr !50
  %41 = sext i32 %40 to i64, !insn.addr !51
  %42 = add i64 %4, %41, !insn.addr !52
  %43 = inttoptr i64 %42 to i8*, !insn.addr !52
  %44 = load i8, i8* %43, align 1, !insn.addr !52
  %45 = zext i8 %44 to i32, !insn.addr !53
  %46 = add nsw i32 %stack_var_-548.15.reload, %45, !insn.addr !53
  %47 = srem i32 %46, 256, !insn.addr !54
  %48 = sext i32 %47 to i64, !insn.addr !55
  %49 = add i64 %4, %48, !insn.addr !56
  %50 = inttoptr i64 %49 to i8*, !insn.addr !56
  %51 = load i8, i8* %50, align 1, !insn.addr !56
  store i8 %51, i8* %43, align 1, !insn.addr !57
  store i8 %44, i8* %50, align 1, !insn.addr !58
  %52 = add i64 %indvars.iv.reload, %38, !insn.addr !59
  %53 = inttoptr i64 %52 to i8*, !insn.addr !60
  %54 = load i8, i8* %53, align 1, !insn.addr !60
  %55 = load i8, i8* %43, align 1, !insn.addr !61
  %56 = add i8 %55, %44, !insn.addr !62
  %57 = zext i8 %56 to i64, !insn.addr !63
  %58 = add i64 %4, %57, !insn.addr !64
  %59 = inttoptr i64 %58 to i8*, !insn.addr !64
  %60 = load i8, i8* %59, align 1, !insn.addr !64
  %61 = xor i8 %60, %54
  store i8 %61, i8* %53, align 1, !insn.addr !65
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !48
  store i32 %40, i32* %stack_var_-552.06.reg2mem, !insn.addr !48
  store i32 %47, i32* %stack_var_-548.15.reg2mem, !insn.addr !48
  br i1 %exitcond, label %dec_label_pc_1442, label %dec_label_pc_132e, !insn.addr !48

dec_label_pc_1442:                                ; preds = %dec_label_pc_132e, %dec_label_pc_1430.preheader
  %62 = call i64 @__readfsqword(i64 40), !insn.addr !66
  %63 = icmp eq i64 %3, %62, !insn.addr !66
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !67
  br i1 %63, label %dec_label_pc_1457, label %dec_label_pc_1452, !insn.addr !67

dec_label_pc_1452:                                ; preds = %dec_label_pc_1442
  call void @__stack_chk_fail(), !insn.addr !68
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_1457, !insn.addr !68

dec_label_pc_1457:                                ; preds = %dec_label_pc_1452, %dec_label_pc_1442
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !69

; uselistorder directives
  uselistorder i64 %indvars.iv11.reload, { 0, 2, 1 }
  uselistorder i64 %indvars.iv14.reload, { 0, 4, 3, 1, 2 }
  uselistorder i64* %indvars.iv14.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge410.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv11.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-548.08.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-552.06.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-548.15.reg2mem, { 2, 0, 1 }
  uselistorder i64 256, { 1, 0 }
  uselistorder i32 0, { 0, 1, 4, 2, 3 }
  uselistorder label %dec_label_pc_132e, { 1, 0 }
  uselistorder label %dec_label_pc_125e, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1459:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !70
  %0 = ptrtoint i64* %arg3 to i64
  %1 = trunc i64 %arg2 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1475

dec_label_pc_1475:                                ; preds = %dec_label_pc_1475, %dec_label_pc_1459
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !71
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !72
  %5 = inttoptr i64 %2 to i8*, !insn.addr !73
  store i8 %4, i8* %5, align 1, !insn.addr !73
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !74
  br i1 %exitcond, label %dec_label_pc_149b, label %dec_label_pc_1475, !insn.addr !74

dec_label_pc_149b:                                ; preds = %dec_label_pc_1475
  ret i64 %2, !insn.addr !75

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_149f:
  %rax.0.reg2mem = alloca i64, !insn.addr !76
  %stack_var_-28 = alloca i64, align 8
  %stack_var_-38 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !77
  store i64 7308062799398397299, i64* %stack_var_-38, align 8, !insn.addr !78
  store i64 8022916924116329800, i64* %stack_var_-28, align 8, !insn.addr !79
  %1 = bitcast i64* %stack_var_-28 to i8*, !insn.addr !80
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !80
  %3 = bitcast i64* %stack_var_-38 to i8*, !insn.addr !81
  %4 = call i32 @strlen(i8* nonnull %3), !insn.addr !81
  %5 = zext i32 %4 to i64, !insn.addr !82
  %6 = call i64 @rc4(i64* nonnull %stack_var_-38, i64 %5, i64* nonnull %stack_var_-28, i32 %2), !insn.addr !83
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !84
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !85
  %9 = icmp eq i64 %0, %8, !insn.addr !85
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !86
  br i1 %9, label %dec_label_pc_1543, label %dec_label_pc_153e, !insn.addr !86

dec_label_pc_153e:                                ; preds = %dec_label_pc_149f
  call void @__stack_chk_fail(), !insn.addr !87
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !87
  br label %dec_label_pc_1543, !insn.addr !87

dec_label_pc_1543:                                ; preds = %dec_label_pc_153e, %dec_label_pc_149f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !88
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1545:
  %rax.0.reg2mem = alloca i64, !insn.addr !89
  %indvars.iv.reg2mem = alloca i64, !insn.addr !89
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !90
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !91
  store i64 8022916924116329800, i64* %stack_var_-68, align 8, !insn.addr !92
  %2 = bitcast i64* %stack_var_-68 to i8*, !insn.addr !93
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !93
  %4 = zext i32 %3 to i64, !insn.addr !94
  %5 = call i64 @sha256(i64* nonnull %stack_var_-68, i64 %4, i64* nonnull %stack_var_-56), !insn.addr !95
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !96
  %7 = add i64 %0, -48, !insn.addr !97
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_15b6

dec_label_pc_15b6:                                ; preds = %dec_label_pc_15b6, %dec_label_pc_1545
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = add i64 %7, %indvars.iv.reload, !insn.addr !97
  %9 = inttoptr i64 %8 to i8*, !insn.addr !97
  %10 = load i8, i8* %9, align 1, !insn.addr !97
  %11 = zext i8 %10 to i32, !insn.addr !98
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_202a, i64 0, i64 0), i32 %11), !insn.addr !99
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !100
  br i1 %exitcond, label %dec_label_pc_15e3, label %dec_label_pc_15b6, !insn.addr !100

dec_label_pc_15e3:                                ; preds = %dec_label_pc_15b6
  %13 = call i32 @putchar(i32 10), !insn.addr !101
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !102
  %15 = icmp eq i64 %1, %14, !insn.addr !102
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !103
  br i1 %15, label %dec_label_pc_1602, label %dec_label_pc_15fd, !insn.addr !103

dec_label_pc_15fd:                                ; preds = %dec_label_pc_15e3
  call void @__stack_chk_fail(), !insn.addr !104
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !104
  br label %dec_label_pc_1602, !insn.addr !104

dec_label_pc_1602:                                ; preds = %dec_label_pc_15fd, %dec_label_pc_15e3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !105

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2, 3 }
  uselistorder i64 1, { 0, 1, 4, 3, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 2, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1604:
  %0 = call i64 @function_bad(), !insn.addr !106
  %1 = call i64 @function_good(), !insn.addr !107
  ret i64 0, !insn.addr !108

; uselistorder directives
  uselistorder i64 0, { 9, 0, 11, 12, 1, 13, 14, 2, 15, 16, 3, 4, 5, 6, 7, 18, 10, 8, 19, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1628:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !109

; uselistorder directives
  uselistorder i32 1, { 1, 18, 17, 16, 3, 2, 20, 19, 4, 5, 15, 23, 21, 13, 12, 11, 10, 9, 8, 7, 6, 0, 22, 14 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4521}
!27 = !{i64 4526}
!28 = !{i64 4562}
!29 = !{i64 4615}
!30 = !{i64 4628}
!31 = !{i64 4629}
!32 = !{i64 4637}
!33 = !{i64 4647}
!34 = !{i64 4650}
!35 = !{i64 4661}
!36 = !{i64 4668}
!37 = !{i64 4685}
!38 = !{i64 4710}
!39 = !{i64 4727}
!40 = !{i64 4737}
!41 = !{i64 4748}
!42 = !{i64 4763}
!43 = !{i64 4802}
!44 = !{i64 4804}
!45 = !{i64 4820}
!46 = !{i64 4843}
!47 = !{i64 4867}
!48 = !{i64 5180}
!49 = !{i64 4916}
!50 = !{i64 4932}
!51 = !{i64 4946}
!52 = !{i64 4948}
!53 = !{i64 4965}
!54 = !{i64 4980}
!55 = !{i64 5019}
!56 = !{i64 5021}
!57 = !{i64 5037}
!58 = !{i64 5060}
!59 = !{i64 5083}
!60 = !{i64 5086}
!61 = !{i64 5097}
!62 = !{i64 5121}
!63 = !{i64 5126}
!64 = !{i64 5128}
!65 = !{i64 5159}
!66 = !{i64 5191}
!67 = !{i64 5200}
!68 = !{i64 5202}
!69 = !{i64 5208}
!70 = !{i64 5209}
!71 = !{i64 5257}
!72 = !{i64 5260}
!73 = !{i64 5263}
!74 = !{i64 5273}
!75 = !{i64 5278}
!76 = !{i64 5279}
!77 = !{i64 5291}
!78 = !{i64 5316}
!79 = !{i64 5336}
!80 = !{i64 5354}
!81 = !{i64 5369}
!82 = !{i64 5374}
!83 = !{i64 5390}
!84 = !{i64 5417}
!85 = !{i64 5427}
!86 = !{i64 5436}
!87 = !{i64 5438}
!88 = !{i64 5444}
!89 = !{i64 5445}
!90 = !{i64 5450}
!91 = !{i64 5457}
!92 = !{i64 5482}
!93 = !{i64 5500}
!94 = !{i64 5519}
!95 = !{i64 5524}
!96 = !{i64 5544}
!97 = !{i64 5563}
!98 = !{i64 5571}
!99 = !{i64 5588}
!100 = !{i64 5601}
!101 = !{i64 5608}
!102 = !{i64 5618}
!103 = !{i64 5627}
!104 = !{i64 5629}
!105 = !{i64 5635}
!106 = !{i64 5649}
!107 = !{i64 5659}
!108 = !{i64 5670}
!109 = !{i64 5684}
