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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1090(i64* %ptr) local_unnamed_addr {
dec_label_pc_1090:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10a0(i32 %c) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10c0(i32 %size) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @rand(), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4553, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11c9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv24.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv21.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv31.reg2mem = alloca i64, !insn.addr !27
  %storemerge516.reg2mem = alloca i32, !insn.addr !27
  %indvars.iv27.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv34.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv37.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv40.reg2mem = alloca i64, !insn.addr !27
  %0 = call i64* @malloc(i32 64), !insn.addr !28
  %1 = ptrtoint i64* %0 to i64, !insn.addr !28
  store i64 0, i64* %indvars.iv40.reg2mem
  br label %dec_label_pc_120d

dec_label_pc_120d:                                ; preds = %dec_label_pc_120d, %dec_label_pc_11c9
  %indvars.iv40.reload = load i64, i64* %indvars.iv40.reg2mem
  %2 = mul i64 %indvars.iv40.reload, 8, !insn.addr !29
  %3 = add i64 %2, %1, !insn.addr !30
  %4 = call i64* @malloc(i32 32), !insn.addr !31
  %5 = ptrtoint i64* %4 to i64, !insn.addr !31
  %6 = inttoptr i64 %3 to i64*, !insn.addr !32
  store i64 %5, i64* %6, align 8, !insn.addr !32
  %indvars.iv.next41 = add nuw nsw i64 %indvars.iv40.reload, 1
  %exitcond42 = icmp eq i64 %indvars.iv.next41, 8
  store i64 %indvars.iv.next41, i64* %indvars.iv40.reg2mem, !insn.addr !33
  store i64 0, i64* %indvars.iv37.reg2mem, !insn.addr !33
  br i1 %exitcond42, label %dec_label_pc_124c, label %dec_label_pc_120d, !insn.addr !33

dec_label_pc_124c:                                ; preds = %dec_label_pc_120d, %dec_label_pc_124c
  %indvars.iv37.reload = load i64, i64* %indvars.iv37.reg2mem
  %7 = mul i64 %indvars.iv37.reload, 8, !insn.addr !34
  %8 = add i64 %7, %1, !insn.addr !35
  %9 = inttoptr i64 %8 to i64*, !insn.addr !36
  %10 = load i64, i64* %9, align 8, !insn.addr !36
  %indvars.iv.next38 = add nuw nsw i64 %indvars.iv37.reload, 1
  %11 = inttoptr i64 %10 to i32*, !insn.addr !37
  %12 = trunc i64 %indvars.iv.next38 to i32
  store i32 %12, i32* %11, align 4, !insn.addr !37
  %exitcond39 = icmp eq i64 %indvars.iv.next38, 5
  store i64 %indvars.iv.next38, i64* %indvars.iv37.reg2mem, !insn.addr !38
  store i64 5, i64* %indvars.iv34.reg2mem, !insn.addr !38
  br i1 %exitcond39, label %dec_label_pc_127f, label %dec_label_pc_124c, !insn.addr !38

dec_label_pc_127f:                                ; preds = %dec_label_pc_124c, %dec_label_pc_127f
  %indvars.iv34.reload = load i64, i64* %indvars.iv34.reg2mem
  %13 = mul i64 %indvars.iv34.reload, 8, !insn.addr !39
  %14 = add i64 %13, %1, !insn.addr !40
  %15 = inttoptr i64 %14 to i64*, !insn.addr !41
  %16 = load i64, i64* %15, align 8, !insn.addr !41
  %indvars.iv.next35 = add nuw nsw i64 %indvars.iv34.reload, 1
  %17 = inttoptr i64 %16 to i32*, !insn.addr !42
  %18 = trunc i64 %indvars.iv.next35 to i32
  store i32 %18, i32* %17, align 4, !insn.addr !42
  %exitcond36 = icmp eq i64 %indvars.iv.next35, 8
  store i64 %indvars.iv.next35, i64* %indvars.iv34.reg2mem, !insn.addr !43
  store i64 0, i64* %indvars.iv31.reg2mem, !insn.addr !43
  br i1 %exitcond36, label %dec_label_pc_132e.preheader, label %dec_label_pc_127f, !insn.addr !43

dec_label_pc_12bf:                                ; preds = %dec_label_pc_12bf, %dec_label_pc_132e.preheader
  %indvars.iv27.reload = load i64, i64* %indvars.iv27.reg2mem
  %19 = call i32 @rand(), !insn.addr !44
  %20 = ashr i32 %19, 31, !insn.addr !45
  %21 = zext i32 %19 to i64, !insn.addr !46
  %22 = zext i32 %20 to i64, !insn.addr !46
  %23 = mul i64 %22, 4294967296, !insn.addr !46
  %24 = or i64 %23, %21, !insn.addr !46
  %25 = srem i64 %24, 3, !insn.addr !46
  %26 = mul i64 %25, 8, !insn.addr !47
  %27 = add i64 %26, %1, !insn.addr !48
  %28 = inttoptr i64 %27 to i64*, !insn.addr !49
  %29 = load i64, i64* %28, align 8, !insn.addr !49
  %30 = inttoptr i64 %29 to i32*, !insn.addr !50
  %31 = load i32, i32* %30, align 4, !insn.addr !50
  %32 = mul i64 %indvars.iv27.reload, 8, !insn.addr !51
  %33 = add i64 %32, %1, !insn.addr !52
  %34 = inttoptr i64 %33 to i64*, !insn.addr !53
  %35 = load i64, i64* %34, align 8, !insn.addr !53
  %36 = inttoptr i64 %35 to i32*, !insn.addr !54
  %37 = load i32, i32* %36, align 4, !insn.addr !54
  %38 = add i64 %29, %56, !insn.addr !55
  %39 = sub i32 %31, %37, !insn.addr !56
  %40 = inttoptr i64 %38 to i32*, !insn.addr !57
  store i32 %39, i32* %40, align 4, !insn.addr !57
  %indvars.iv.next28 = add nuw nsw i64 %indvars.iv27.reload, 1
  %exitcond29 = icmp eq i64 %indvars.iv.next28, 5
  store i64 %indvars.iv.next28, i64* %indvars.iv27.reg2mem, !insn.addr !58
  store i32 0, i32* %storemerge516.reg2mem, !insn.addr !58
  br i1 %exitcond29, label %dec_label_pc_133f, label %dec_label_pc_12bf, !insn.addr !58

dec_label_pc_133f:                                ; preds = %dec_label_pc_12bf, %dec_label_pc_133f
  %storemerge516.reload = load i32, i32* %storemerge516.reg2mem
  %41 = call i32 @rand(), !insn.addr !59
  %42 = ashr i32 %41, 31, !insn.addr !60
  %43 = zext i32 %41 to i64, !insn.addr !61
  %44 = zext i32 %42 to i64, !insn.addr !61
  %45 = mul i64 %44, 4294967296, !insn.addr !61
  %46 = or i64 %45, %43, !insn.addr !61
  %47 = srem i64 %46, 5, !insn.addr !61
  %48 = mul i64 %47, 8, !insn.addr !62
  %49 = add i64 %48, %1, !insn.addr !63
  %50 = inttoptr i64 %49 to i64*, !insn.addr !64
  %51 = load i64, i64* %50, align 8, !insn.addr !64
  %52 = add i64 %51, %56, !insn.addr !65
  %53 = inttoptr i64 %52 to i32*, !insn.addr !66
  store i32 0, i32* %53, align 4, !insn.addr !66
  %54 = add nuw nsw i32 %storemerge516.reload, 1, !insn.addr !67
  %exitcond30 = icmp eq i32 %54, 3
  store i32 %54, i32* %storemerge516.reg2mem, !insn.addr !68
  br i1 %exitcond30, label %dec_label_pc_1385, label %dec_label_pc_133f, !insn.addr !68

dec_label_pc_1385:                                ; preds = %dec_label_pc_133f
  %indvars.iv.next32 = add nuw nsw i64 %indvars.iv31.reload, 1
  %exitcond33 = icmp eq i64 %indvars.iv.next32, 10
  store i64 %indvars.iv.next32, i64* %indvars.iv31.reg2mem, !insn.addr !69
  store i64 0, i64* %indvars.iv24.reg2mem, !insn.addr !69
  br i1 %exitcond33, label %dec_label_pc_13e5.preheader, label %dec_label_pc_132e.preheader, !insn.addr !69

dec_label_pc_132e.preheader:                      ; preds = %dec_label_pc_127f, %dec_label_pc_1385
  %indvars.iv31.reload = load i64, i64* %indvars.iv31.reg2mem
  %55 = mul i64 %indvars.iv31.reload, 4
  %56 = add nuw nsw i64 %55, 4
  store i64 0, i64* %indvars.iv27.reg2mem
  br label %dec_label_pc_12bf

dec_label_pc_13a5:                                ; preds = %dec_label_pc_13a5, %dec_label_pc_13e5.preheader
  %indvars.iv21.reload = load i64, i64* %indvars.iv21.reg2mem
  %57 = load i64, i64* %67, align 8, !insn.addr !70
  %58 = mul i64 %indvars.iv21.reload, 4, !insn.addr !71
  %59 = add i64 %57, %58, !insn.addr !72
  %60 = inttoptr i64 %59 to i32*, !insn.addr !73
  %61 = load i32, i32* %60, align 4, !insn.addr !73
  %62 = zext i32 %61 to i64, !insn.addr !74
  %63 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %62), !insn.addr !75
  %indvars.iv.next22 = add nuw nsw i64 %indvars.iv21.reload, 1
  %exitcond23 = icmp eq i64 %indvars.iv.next22, 10
  store i64 %indvars.iv.next22, i64* %indvars.iv21.reg2mem, !insn.addr !76
  br i1 %exitcond23, label %dec_label_pc_13eb, label %dec_label_pc_13a5, !insn.addr !76

dec_label_pc_13eb:                                ; preds = %dec_label_pc_13a5
  %64 = call i32 @putchar(i32 10), !insn.addr !77
  %indvars.iv.next25 = add nuw nsw i64 %indvars.iv24.reload, 1
  %exitcond26 = icmp eq i64 %indvars.iv.next25, 8
  store i64 %indvars.iv.next25, i64* %indvars.iv24.reg2mem, !insn.addr !78
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !78
  br i1 %exitcond26, label %dec_label_pc_140a, label %dec_label_pc_13e5.preheader, !insn.addr !78

dec_label_pc_13e5.preheader:                      ; preds = %dec_label_pc_1385, %dec_label_pc_13eb
  %indvars.iv24.reload = load i64, i64* %indvars.iv24.reg2mem
  %65 = mul i64 %indvars.iv24.reload, 8, !insn.addr !79
  %66 = add i64 %65, %1, !insn.addr !80
  %67 = inttoptr i64 %66 to i64*, !insn.addr !70
  store i64 0, i64* %indvars.iv21.reg2mem
  br label %dec_label_pc_13a5

dec_label_pc_140a:                                ; preds = %dec_label_pc_13eb, %dec_label_pc_140a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %68 = mul i64 %indvars.iv.reload, 8, !insn.addr !81
  %69 = add i64 %68, %1, !insn.addr !82
  %70 = inttoptr i64 %69 to i64*, !insn.addr !83
  %71 = load i64, i64* %70, align 8, !insn.addr !83
  %72 = inttoptr i64 %71 to i64*, !insn.addr !84
  call void @free(i64* %72), !insn.addr !84
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !85
  br i1 %exitcond, label %dec_label_pc_1435, label %dec_label_pc_140a, !insn.addr !85

dec_label_pc_1435:                                ; preds = %dec_label_pc_140a
  call void @free(i64* %0), !insn.addr !86
  ret i64 0, !insn.addr !87

; uselistorder directives
  uselistorder i64 %indvars.iv24.reload, { 1, 0 }
  uselistorder i64 %56, { 1, 0 }
  uselistorder i64 %indvars.iv31.reload, { 1, 0 }
  uselistorder i64* %indvars.iv40.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv37.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv34.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv27.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge516.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv31.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv21.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv24.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 4, { 0, 2, 1 }
  uselistorder i64 10, { 1, 0 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i64 5, { 3, 2, 0, 1 }
  uselistorder i64 1, { 7, 5, 6, 3, 4, 2, 1, 0 }
  uselistorder i64 8, { 11, 0, 1, 10, 2, 3, 4, 9, 5, 6, 8, 7 }
  uselistorder i64 0, { 8, 2, 0, 10, 11, 4, 1, 3, 5, 6, 13, 9, 7, 14, 12 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_140a, { 1, 0 }
  uselistorder label %dec_label_pc_13e5.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_13a5, { 1, 0 }
  uselistorder label %dec_label_pc_132e.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_133f, { 1, 0 }
  uselistorder label %dec_label_pc_12bf, { 1, 0 }
  uselistorder label %dec_label_pc_127f, { 1, 0 }
  uselistorder label %dec_label_pc_124c, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_144c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !88

; uselistorder directives
  uselistorder i32 1, { 1, 13, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 12, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4553}
!28 = !{i64 4603}
!29 = !{i64 4636}
!30 = !{i64 4648}
!31 = !{i64 4655}
!32 = !{i64 4660}
!33 = !{i64 4673}
!34 = !{i64 4689}
!35 = !{i64 4701}
!36 = !{i64 4704}
!37 = !{i64 4713}
!38 = !{i64 4725}
!39 = !{i64 4740}
!40 = !{i64 4752}
!41 = !{i64 4755}
!42 = !{i64 4764}
!43 = !{i64 4776}
!44 = !{i64 4799}
!45 = !{i64 4804}
!46 = !{i64 4805}
!47 = !{i64 4816}
!48 = !{i64 4828}
!49 = !{i64 4831}
!50 = !{i64 4834}
!51 = !{i64 4841}
!52 = !{i64 4853}
!53 = !{i64 4856}
!54 = !{i64 4859}
!55 = !{i64 4899}
!56 = !{i64 4902}
!57 = !{i64 4904}
!58 = !{i64 4916}
!59 = !{i64 4927}
!60 = !{i64 4932}
!61 = !{i64 4933}
!62 = !{i64 4944}
!63 = !{i64 4956}
!64 = !{i64 4959}
!65 = !{i64 4976}
!66 = !{i64 4979}
!67 = !{i64 4985}
!68 = !{i64 4995}
!69 = !{i64 5005}
!70 = !{i64 5049}
!71 = !{i64 5058}
!72 = !{i64 5062}
!73 = !{i64 5065}
!74 = !{i64 5067}
!75 = !{i64 5084}
!76 = !{i64 5097}
!77 = !{i64 5104}
!78 = !{i64 5119}
!79 = !{i64 5034}
!80 = !{i64 5046}
!81 = !{i64 5135}
!82 = !{i64 5147}
!83 = !{i64 5150}
!84 = !{i64 5156}
!85 = !{i64 5171}
!86 = !{i64 5180}
!87 = !{i64 5195}
!88 = !{i64 5208}
