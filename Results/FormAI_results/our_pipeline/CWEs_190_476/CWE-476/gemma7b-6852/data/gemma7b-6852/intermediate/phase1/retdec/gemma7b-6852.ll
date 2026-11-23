source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d \00"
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

define void @function_1080(i64* %ptr) local_unnamed_addr {
dec_label_pc_1080:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1090(i32 %c) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4521, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11a9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv42.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv39.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-48.220.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv36.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-48.0.reg2mem = alloca i32, !insn.addr !26
  %stack_var_-48.117.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv33.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv27.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-68.0.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv49.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv46.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv52.reg2mem = alloca i64, !insn.addr !26
  %0 = call i64* @malloc(i32 80), !insn.addr !27
  %1 = ptrtoint i64* %0 to i64, !insn.addr !27
  store i64 0, i64* %indvars.iv52.reg2mem
  br label %dec_label_pc_11cd

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11cd, %dec_label_pc_11a9
  %indvars.iv52.reload = load i64, i64* %indvars.iv52.reg2mem
  %2 = mul i64 %indvars.iv52.reload, 8, !insn.addr !28
  %3 = add i64 %2, %1, !insn.addr !29
  %4 = call i64* @malloc(i32 40), !insn.addr !30
  %5 = ptrtoint i64* %4 to i64, !insn.addr !30
  %6 = inttoptr i64 %3 to i64*, !insn.addr !31
  store i64 %5, i64* %6, align 8, !insn.addr !31
  %indvars.iv.next53 = add nuw nsw i64 %indvars.iv52.reload, 1
  %exitcond54 = icmp eq i64 %indvars.iv.next53, 10
  store i64 %indvars.iv.next53, i64* %indvars.iv52.reg2mem, !insn.addr !32
  store i64 0, i64* %indvars.iv49.reg2mem, !insn.addr !32
  br i1 %exitcond54, label %dec_label_pc_1239.preheader, label %dec_label_pc_11cd, !insn.addr !32

dec_label_pc_120b:                                ; preds = %dec_label_pc_120b, %dec_label_pc_1239.preheader
  %indvars.iv46.reload = load i64, i64* %indvars.iv46.reg2mem
  %7 = load i64, i64* %13, align 8, !insn.addr !33
  %8 = mul i64 %indvars.iv46.reload, 4, !insn.addr !34
  %9 = add i64 %7, %8, !insn.addr !35
  %10 = inttoptr i64 %9 to i32*, !insn.addr !36
  store i32 0, i32* %10, align 4, !insn.addr !36
  %indvars.iv.next47 = add nuw nsw i64 %indvars.iv46.reload, 1
  %exitcond48 = icmp eq i64 %indvars.iv.next47, 10
  store i64 %indvars.iv.next47, i64* %indvars.iv46.reg2mem, !insn.addr !37
  br i1 %exitcond48, label %dec_label_pc_123f, label %dec_label_pc_120b, !insn.addr !37

dec_label_pc_123f:                                ; preds = %dec_label_pc_120b
  %indvars.iv.next50 = add nuw nsw i64 %indvars.iv49.reload, 1
  %exitcond51 = icmp eq i64 %indvars.iv.next50, 10
  store i64 %indvars.iv.next50, i64* %indvars.iv49.reg2mem, !insn.addr !38
  store i32 0, i32* %stack_var_-68.0.reg2mem, !insn.addr !38
  br i1 %exitcond51, label %dec_label_pc_1250, label %dec_label_pc_1239.preheader, !insn.addr !38

dec_label_pc_1239.preheader:                      ; preds = %dec_label_pc_11cd, %dec_label_pc_123f
  %indvars.iv49.reload = load i64, i64* %indvars.iv49.reg2mem
  %11 = mul i64 %indvars.iv49.reload, 8, !insn.addr !39
  %12 = add i64 %11, %1, !insn.addr !40
  %13 = inttoptr i64 %12 to i64*, !insn.addr !33
  store i64 0, i64* %indvars.iv46.reg2mem
  br label %dec_label_pc_120b

dec_label_pc_1250:                                ; preds = %dec_label_pc_123f, %dec_label_pc_141c
  %stack_var_-68.0.reload = load i32, i32* %stack_var_-68.0.reg2mem
  store i64 0, i64* %indvars.iv30.reg2mem
  br label %dec_label_pc_12a2.preheader

dec_label_pc_1262:                                ; preds = %dec_label_pc_1262, %dec_label_pc_12a2.preheader
  %indvars.iv27.reload = load i64, i64* %indvars.iv27.reg2mem
  %14 = load i64, i64* %24, align 8, !insn.addr !41
  %15 = mul i64 %indvars.iv27.reload, 4, !insn.addr !42
  %16 = add i64 %14, %15, !insn.addr !43
  %17 = inttoptr i64 %16 to i32*, !insn.addr !44
  %18 = load i32, i32* %17, align 4, !insn.addr !44
  %19 = zext i32 %18 to i64, !insn.addr !45
  %20 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %19), !insn.addr !46
  %indvars.iv.next28 = add nuw nsw i64 %indvars.iv27.reload, 1
  %exitcond29 = icmp eq i64 %indvars.iv.next28, 10
  store i64 %indvars.iv.next28, i64* %indvars.iv27.reg2mem, !insn.addr !47
  br i1 %exitcond29, label %dec_label_pc_12a8, label %dec_label_pc_1262, !insn.addr !47

dec_label_pc_12a8:                                ; preds = %dec_label_pc_1262
  %21 = call i32 @putchar(i32 10), !insn.addr !48
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %exitcond32 = icmp eq i64 %indvars.iv.next31, 10
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !49
  store i64 0, i64* %indvars.iv42.reg2mem, !insn.addr !49
  br i1 %exitcond32, label %dec_label_pc_1404.preheader, label %dec_label_pc_12a2.preheader, !insn.addr !49

dec_label_pc_12a2.preheader:                      ; preds = %dec_label_pc_12a8, %dec_label_pc_1250
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  %22 = mul i64 %indvars.iv30.reload, 8, !insn.addr !50
  %23 = add i64 %22, %1, !insn.addr !51
  %24 = inttoptr i64 %23 to i64*, !insn.addr !41
  store i64 0, i64* %indvars.iv27.reg2mem
  br label %dec_label_pc_1262

dec_label_pc_12ed:                                ; preds = %dec_label_pc_1335, %dec_label_pc_1339.preheader
  %stack_var_-48.117.reload = load i32, i32* %stack_var_-48.117.reg2mem
  %indvars.iv33.reload = load i64, i64* %indvars.iv33.reg2mem
  %25 = or i64 %indvars.iv33.reload, %indvars.iv36.reload
  %26 = trunc i64 %25 to i32
  %27 = icmp eq i32 %26, 0
  store i32 %stack_var_-48.117.reload, i32* %stack_var_-48.0.reg2mem, !insn.addr !52
  br i1 %27, label %dec_label_pc_1335, label %dec_label_pc_12f9, !insn.addr !52

dec_label_pc_12f9:                                ; preds = %dec_label_pc_12ed
  %28 = load i64, i64* %39, align 8, !insn.addr !53
  %29 = add nsw i64 %indvars.iv33.reload, %indvars.iv39.reload
  %30 = mul i64 %29, 4, !insn.addr !54
  %31 = add i64 %28, %30, !insn.addr !55
  %32 = inttoptr i64 %31 to i32*, !insn.addr !56
  %33 = load i32, i32* %32, align 4, !insn.addr !56
  %34 = icmp eq i32 %33, 1, !insn.addr !57
  %35 = zext i1 %34 to i32
  %spec.select = add i32 %stack_var_-48.117.reload, %35
  store i32 %spec.select, i32* %stack_var_-48.0.reg2mem
  br label %dec_label_pc_1335

dec_label_pc_1335:                                ; preds = %dec_label_pc_12f9, %dec_label_pc_12ed
  %stack_var_-48.0.reload = load i32, i32* %stack_var_-48.0.reg2mem
  %indvars.iv.next34 = add nsw i64 %indvars.iv33.reload, 1
  %exitcond35 = icmp eq i64 %indvars.iv.next34, 2
  store i64 %indvars.iv.next34, i64* %indvars.iv33.reg2mem, !insn.addr !58
  store i32 %stack_var_-48.0.reload, i32* %stack_var_-48.117.reg2mem, !insn.addr !58
  br i1 %exitcond35, label %dec_label_pc_133f, label %dec_label_pc_12ed, !insn.addr !58

dec_label_pc_133f:                                ; preds = %dec_label_pc_1335
  %indvars.iv.next37 = add nsw i64 %indvars.iv36.reload, 1
  %exitcond38 = icmp eq i64 %indvars.iv.next37, 2
  store i64 %indvars.iv.next37, i64* %indvars.iv36.reg2mem, !insn.addr !59
  store i32 %stack_var_-48.0.reload, i32* %stack_var_-48.220.reg2mem, !insn.addr !59
  br i1 %exitcond38, label %dec_label_pc_1349, label %dec_label_pc_1339.preheader, !insn.addr !59

dec_label_pc_1339.preheader:                      ; preds = %dec_label_pc_133f, %dec_label_pc_1343.preheader
  %stack_var_-48.220.reload = load i32, i32* %stack_var_-48.220.reg2mem
  %indvars.iv36.reload = load i64, i64* %indvars.iv36.reg2mem
  %36 = add nsw i64 %indvars.iv36.reload, %indvars.iv42.reload
  %37 = mul i64 %36, 8
  %38 = add i64 %37, %1
  %39 = inttoptr i64 %38 to i64*
  store i64 -1, i64* %indvars.iv33.reg2mem
  store i32 %stack_var_-48.220.reload, i32* %stack_var_-48.117.reg2mem
  br label %dec_label_pc_12ed

dec_label_pc_1349:                                ; preds = %dec_label_pc_133f
  %40 = load i64, i64* %53, align 8, !insn.addr !60
  %41 = mul i64 %indvars.iv39.reload, 4, !insn.addr !61
  %42 = add i64 %40, %41, !insn.addr !62
  %43 = inttoptr i64 %42 to i32*, !insn.addr !63
  %44 = load i32, i32* %43, align 4, !insn.addr !63
  %45 = icmp eq i32 %44, 1, !insn.addr !64
  %46 = icmp eq i1 %45, false, !insn.addr !65
  %47 = icmp sgt i32 %stack_var_-48.0.reload, 1, !insn.addr !66
  %or.cond12 = or i1 %47, %46
  br i1 %or.cond12, label %dec_label_pc_13a6, label %dec_label_pc_137a, !insn.addr !65

dec_label_pc_137a:                                ; preds = %dec_label_pc_1349
  store i32 0, i32* %43, align 4, !insn.addr !67
  br label %dec_label_pc_1400, !insn.addr !68

dec_label_pc_13a6:                                ; preds = %dec_label_pc_1349
  %48 = icmp eq i32 %44, 0, !insn.addr !69
  %49 = icmp eq i32 %stack_var_-48.0.reload, 3, !insn.addr !70
  %50 = icmp eq i1 %49, %48
  br i1 %50, label %dec_label_pc_13d6, label %dec_label_pc_1400, !insn.addr !71

dec_label_pc_13d6:                                ; preds = %dec_label_pc_13a6
  store i32 1, i32* %43, align 4, !insn.addr !72
  br label %dec_label_pc_1400, !insn.addr !72

dec_label_pc_1400:                                ; preds = %dec_label_pc_13a6, %dec_label_pc_13d6, %dec_label_pc_137a
  %indvars.iv.next40 = add nuw nsw i64 %indvars.iv39.reload, 1
  %exitcond41 = icmp eq i64 %indvars.iv.next40, 10
  store i64 %indvars.iv.next40, i64* %indvars.iv39.reg2mem, !insn.addr !73
  br i1 %exitcond41, label %dec_label_pc_140e, label %dec_label_pc_1343.preheader, !insn.addr !73

dec_label_pc_1343.preheader:                      ; preds = %dec_label_pc_1400, %dec_label_pc_1404.preheader
  %indvars.iv39.reload = load i64, i64* %indvars.iv39.reg2mem
  store i64 -1, i64* %indvars.iv36.reg2mem
  store i32 0, i32* %stack_var_-48.220.reg2mem
  br label %dec_label_pc_1339.preheader

dec_label_pc_140e:                                ; preds = %dec_label_pc_1400
  %indvars.iv.next43 = add nuw nsw i64 %indvars.iv42.reload, 1
  %exitcond44 = icmp eq i64 %indvars.iv.next43, 10
  store i64 %indvars.iv.next43, i64* %indvars.iv42.reg2mem, !insn.addr !74
  br i1 %exitcond44, label %dec_label_pc_141c, label %dec_label_pc_1404.preheader, !insn.addr !74

dec_label_pc_1404.preheader:                      ; preds = %dec_label_pc_12a8, %dec_label_pc_140e
  %indvars.iv42.reload = load i64, i64* %indvars.iv42.reg2mem
  %51 = mul i64 %indvars.iv42.reload, 8, !insn.addr !75
  %52 = add i64 %51, %1, !insn.addr !76
  %53 = inttoptr i64 %52 to i64*, !insn.addr !60
  store i64 0, i64* %indvars.iv39.reg2mem
  br label %dec_label_pc_1343.preheader

dec_label_pc_141c:                                ; preds = %dec_label_pc_140e
  %54 = add nuw nsw i32 %stack_var_-68.0.reload, 1, !insn.addr !77
  %exitcond45 = icmp eq i32 %54, 10
  store i32 %54, i32* %stack_var_-68.0.reg2mem, !insn.addr !78
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !78
  br i1 %exitcond45, label %dec_label_pc_1435, label %dec_label_pc_1250, !insn.addr !78

dec_label_pc_1435:                                ; preds = %dec_label_pc_141c, %dec_label_pc_1435
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %55 = mul i64 %indvars.iv.reload, 8, !insn.addr !79
  %56 = add i64 %55, %1, !insn.addr !80
  %57 = inttoptr i64 %56 to i64*, !insn.addr !81
  %58 = load i64, i64* %57, align 8, !insn.addr !81
  %59 = inttoptr i64 %58 to i64*, !insn.addr !82
  call void @free(i64* %59), !insn.addr !82
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !83
  br i1 %exitcond, label %dec_label_pc_145e, label %dec_label_pc_1435, !insn.addr !83

dec_label_pc_145e:                                ; preds = %dec_label_pc_1435
  call void @free(i64* %0), !insn.addr !84
  ret i64 0, !insn.addr !85

; uselistorder directives
  uselistorder i64 %indvars.iv42.reload, { 2, 1, 0 }
  uselistorder i64 %indvars.iv39.reload, { 1, 2, 0 }
  uselistorder i64 %indvars.iv36.reload, { 1, 2, 0 }
  uselistorder i32 %stack_var_-48.0.reload, { 1, 2, 0, 3 }
  uselistorder i64 %indvars.iv33.reload, { 0, 2, 1 }
  uselistorder i32 %stack_var_-48.117.reload, { 1, 0 }
  uselistorder i64 %indvars.iv30.reload, { 1, 0 }
  uselistorder i64 %indvars.iv49.reload, { 1, 0 }
  uselistorder i64 %1, { 0, 2, 1, 3, 4, 5 }
  uselistorder i64* %indvars.iv52.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv46.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv49.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-68.0.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv27.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv33.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-48.117.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv36.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-48.220.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv39.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv42.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32 0, { 0, 3, 4, 2, 1, 5 }
  uselistorder i64 10, { 7, 3, 4, 5, 6, 1, 2, 0 }
  uselistorder i64 1, { 9, 3, 4, 5, 6, 7, 8, 1, 2, 0 }
  uselistorder i64 0, { 9, 0, 2, 4, 1, 11, 12, 3, 6, 5, 7, 14, 10, 8, 15, 13 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1435, { 1, 0 }
  uselistorder label %dec_label_pc_1404.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1343.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1400, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1339.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12ed, { 1, 0 }
  uselistorder label %dec_label_pc_1262, { 1, 0 }
  uselistorder label %dec_label_pc_1250, { 1, 0 }
  uselistorder label %dec_label_pc_1239.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_120b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1478:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !86

; uselistorder directives
  uselistorder i32 1, { 1, 22, 21, 17, 19, 18, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 20, 16 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!27 = !{i64 4539}
!28 = !{i64 4562}
!29 = !{i64 4574}
!30 = !{i64 4583}
!31 = !{i64 4588}
!32 = !{i64 4599}
!33 = !{i64 4639}
!34 = !{i64 4648}
!35 = !{i64 4652}
!36 = !{i64 4655}
!37 = !{i64 4669}
!38 = !{i64 4679}
!39 = !{i64 4624}
!40 = !{i64 4636}
!41 = !{i64 4726}
!42 = !{i64 4735}
!43 = !{i64 4739}
!44 = !{i64 4742}
!45 = !{i64 4744}
!46 = !{i64 4761}
!47 = !{i64 4774}
!48 = !{i64 4781}
!49 = !{i64 4794}
!50 = !{i64 4711}
!51 = !{i64 4723}
!52 = !{i64 4849}
!53 = !{i64 4882}
!54 = !{i64 4896}
!55 = !{i64 4900}
!56 = !{i64 4903}
!57 = !{i64 4905}
!58 = !{i64 4925}
!59 = !{i64 4935}
!60 = !{i64 4957}
!61 = !{i64 4966}
!62 = !{i64 4970}
!63 = !{i64 4973}
!64 = !{i64 4975}
!65 = !{i64 4978}
!66 = !{i64 4984}
!67 = !{i64 5022}
!68 = !{i64 5028}
!69 = !{i64 5068}
!70 = !{i64 5072}
!71 = !{i64 5070}
!72 = !{i64 5114}
!73 = !{i64 5128}
!74 = !{i64 5142}
!75 = !{i64 4942}
!76 = !{i64 4954}
!77 = !{i64 5148}
!78 = !{i64 5156}
!79 = !{i64 5178}
!80 = !{i64 5190}
!81 = !{i64 5193}
!82 = !{i64 5199}
!83 = !{i64 5212}
!84 = !{i64 5221}
!85 = !{i64 5236}
!86 = !{i64 5252}
