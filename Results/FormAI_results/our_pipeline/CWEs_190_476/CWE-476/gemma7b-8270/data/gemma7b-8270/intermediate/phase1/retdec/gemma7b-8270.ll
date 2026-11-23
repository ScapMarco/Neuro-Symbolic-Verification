source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [24 x i8] c"Vertex %d has color %d\0A\00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4848, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @graphColor(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %storemerge5.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem18 = alloca i64, !insn.addr !25
  %stack_var_-24.28.reg2mem = alloca i32, !insn.addr !25
  %storemerge19.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem16 = alloca i64, !insn.addr !25
  %stack_var_-24.1.lcssa.reg2mem = alloca i32, !insn.addr !25
  %stack_var_-24.16.reg2mem = alloca i32, !insn.addr !25
  %storemerge27.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem14 = alloca i64, !insn.addr !25
  %storemerge311.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem = alloca i64, !insn.addr !25
  %0 = add i64 %arg1, 8, !insn.addr !26
  %1 = inttoptr i64 %0 to i32*, !insn.addr !26
  %2 = load i32, i32* %1, align 4, !insn.addr !26
  %3 = sext i32 %2 to i64, !insn.addr !27
  %4 = mul i64 %3, 4, !insn.addr !28
  %5 = trunc i64 %4 to i32, !insn.addr !29
  %6 = call i64* @malloc(i32 %5), !insn.addr !29
  %7 = ptrtoint i64* %6 to i64, !insn.addr !29
  %8 = load i32, i32* %1, align 4, !insn.addr !30
  %9 = icmp eq i32 %8, 0, !insn.addr !31
  store i64 0, i64* %.reg2mem, !insn.addr !31
  store i32 0, i32* %storemerge311.reg2mem, !insn.addr !31
  br i1 %9, label %dec_label_pc_12e1, label %dec_label_pc_11c9, !insn.addr !31

dec_label_pc_11c9:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11c9
  %storemerge311.reload = load i32, i32* %storemerge311.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %10 = mul i64 %.reload, 4, !insn.addr !32
  %11 = add i64 %10, %7, !insn.addr !33
  %12 = inttoptr i64 %11 to i32*, !insn.addr !34
  store i32 -1, i32* %12, align 4, !insn.addr !34
  %13 = add i32 %storemerge311.reload, 1, !insn.addr !35
  %14 = load i32, i32* %1, align 4, !insn.addr !30
  %15 = zext i32 %14 to i64, !insn.addr !30
  %16 = sext i32 %13 to i64, !insn.addr !31
  %17 = icmp slt i64 %16, %15, !insn.addr !31
  store i64 %16, i64* %.reg2mem, !insn.addr !31
  store i32 %13, i32* %storemerge311.reg2mem, !insn.addr !31
  br i1 %17, label %dec_label_pc_11c9, label %dec_label_pc_1292.preheader, !insn.addr !31

dec_label_pc_1292.preheader:                      ; preds = %dec_label_pc_11c9
  %18 = icmp eq i32 %14, 0
  store i64 0, i64* %.reg2mem16, !insn.addr !36
  store i32 0, i32* %storemerge19.reg2mem, !insn.addr !36
  store i32 0, i32* %stack_var_-24.28.reg2mem, !insn.addr !36
  br i1 %18, label %dec_label_pc_12e1, label %dec_label_pc_126c.preheader, !insn.addr !36

dec_label_pc_1208:                                ; preds = %dec_label_pc_1208.lr.ph, %dec_label_pc_1208
  %stack_var_-24.16.reload = load i32, i32* %stack_var_-24.16.reg2mem
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %.reload15 = load i64, i64* %.reg2mem14
  %19 = mul i64 %.reload15, 4, !insn.addr !37
  %20 = add i64 %19, %39, !insn.addr !38
  %21 = inttoptr i64 %20 to i32*, !insn.addr !39
  %22 = load i32, i32* %21, align 4, !insn.addr !39
  %23 = sext i32 %22 to i64, !insn.addr !40
  %24 = mul i64 %23, 4, !insn.addr !41
  %25 = add i64 %24, %7, !insn.addr !42
  %26 = inttoptr i64 %25 to i32*, !insn.addr !43
  %27 = load i32, i32* %26, align 4, !insn.addr !43
  %28 = icmp eq i32 %27, %46, !insn.addr !44
  %29 = icmp eq i1 %28, false, !insn.addr !45
  %spec.select = select i1 %29, i32 %stack_var_-24.16.reload, i32 1
  %30 = add i32 %storemerge27.reload, 1, !insn.addr !46
  %31 = sext i32 %30 to i64, !insn.addr !47
  %32 = icmp slt i64 %31, %47, !insn.addr !47
  store i64 %31, i64* %.reg2mem14, !insn.addr !47
  store i32 %30, i32* %storemerge27.reg2mem, !insn.addr !47
  store i32 %spec.select, i32* %stack_var_-24.16.reg2mem, !insn.addr !47
  store i32 %spec.select, i32* %stack_var_-24.1.lcssa.reg2mem, !insn.addr !47
  br i1 %32, label %dec_label_pc_1208, label %dec_label_pc_128e, !insn.addr !47

dec_label_pc_128e:                                ; preds = %dec_label_pc_1208, %dec_label_pc_126c.preheader
  %stack_var_-24.1.lcssa.reload = load i32, i32* %stack_var_-24.1.lcssa.reg2mem
  %33 = add i32 %storemerge19.reload, 1, !insn.addr !48
  %34 = sext i32 %33 to i64, !insn.addr !36
  %35 = icmp slt i64 %34, %15, !insn.addr !36
  store i64 %34, i64* %.reg2mem16, !insn.addr !36
  store i32 %33, i32* %storemerge19.reg2mem, !insn.addr !36
  store i32 %stack_var_-24.1.lcssa.reload, i32* %stack_var_-24.28.reg2mem, !insn.addr !36
  br i1 %35, label %dec_label_pc_126c.preheader, label %dec_label_pc_12a2, !insn.addr !36

dec_label_pc_126c.preheader:                      ; preds = %dec_label_pc_1292.preheader, %dec_label_pc_128e
  %stack_var_-24.28.reload = load i32, i32* %stack_var_-24.28.reg2mem
  %storemerge19.reload = load i32, i32* %storemerge19.reg2mem
  %.reload17 = load i64, i64* %.reg2mem16
  %36 = mul i64 %.reload17, 8, !insn.addr !49
  %37 = add nsw i64 %36, %4, !insn.addr !50
  %38 = inttoptr i64 %37 to i64*, !insn.addr !51
  %39 = load i64, i64* %38, align 8, !insn.addr !51
  %40 = inttoptr i64 %39 to i32*
  %41 = load i32, i32* %40, align 4, !insn.addr !52
  %42 = icmp eq i32 %41, 0, !insn.addr !47
  store i32 %stack_var_-24.28.reload, i32* %stack_var_-24.1.lcssa.reg2mem, !insn.addr !47
  br i1 %42, label %dec_label_pc_128e, label %dec_label_pc_1208.lr.ph, !insn.addr !47

dec_label_pc_1208.lr.ph:                          ; preds = %dec_label_pc_126c.preheader
  %43 = mul i64 %.reload17, 4, !insn.addr !53
  %44 = add i64 %43, %7, !insn.addr !54
  %45 = inttoptr i64 %44 to i32*, !insn.addr !55
  %46 = load i32, i32* %45, align 4, !insn.addr !55
  %47 = zext i32 %41 to i64, !insn.addr !52
  store i64 0, i64* %.reg2mem14
  store i32 0, i32* %storemerge27.reg2mem
  store i32 %stack_var_-24.28.reload, i32* %stack_var_-24.16.reg2mem
  br label %dec_label_pc_1208

dec_label_pc_12a2:                                ; preds = %dec_label_pc_128e
  %48 = icmp eq i32 %stack_var_-24.1.lcssa.reload, 0, !insn.addr !56
  %49 = icmp eq i1 %48, false, !insn.addr !57
  store i64 0, i64* %.reg2mem18, !insn.addr !57
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !57
  br i1 %49, label %dec_label_pc_12e1, label %dec_label_pc_12b1, !insn.addr !57

dec_label_pc_12b1:                                ; preds = %dec_label_pc_12a2, %dec_label_pc_12b1
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload19 = load i64, i64* %.reg2mem18
  %50 = add i32 %storemerge5.reload, 1, !insn.addr !58
  %51 = mul i64 %.reload19, 4, !insn.addr !59
  %52 = add i64 %51, %7, !insn.addr !60
  %53 = inttoptr i64 %52 to i32*, !insn.addr !61
  store i32 %storemerge5.reload, i32* %53, align 4, !insn.addr !61
  %54 = load i32, i32* %1, align 4, !insn.addr !62
  %55 = zext i32 %54 to i64, !insn.addr !62
  %56 = sext i32 %50 to i64, !insn.addr !63
  %57 = icmp slt i64 %56, %55, !insn.addr !63
  store i64 %56, i64* %.reg2mem18, !insn.addr !63
  store i32 %50, i32* %storemerge5.reg2mem, !insn.addr !63
  br i1 %57, label %dec_label_pc_12b1, label %dec_label_pc_12e1, !insn.addr !63

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12b1, %dec_label_pc_12a2, %dec_label_pc_1292.preheader, %dec_label_pc_1189
  call void @free(i64* %6), !insn.addr !64
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !65

; uselistorder directives
  uselistorder i32 %storemerge5.reload, { 1, 0 }
  uselistorder i64 %39, { 1, 0 }
  uselistorder i64 %.reload17, { 1, 0 }
  uselistorder i32 %stack_var_-24.1.lcssa.reload, { 1, 0 }
  uselistorder i64 %7, { 0, 2, 1, 3 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i32* %1, { 1, 2, 0, 3 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge311.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem14, { 2, 1, 0 }
  uselistorder i32* %storemerge27.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-24.16.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-24.1.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem16, { 0, 2, 1 }
  uselistorder i32* %storemerge19.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-24.28.reg2mem, { 0, 2, 1 }
  uselistorder i64* %.reg2mem18, { 2, 0, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 2, 0, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder i1 false, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12b1, { 1, 0 }
  uselistorder label %dec_label_pc_126c.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_128e, { 1, 0 }
  uselistorder label %dec_label_pc_11c9, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f0:
  %storemerge1.reg2mem = alloca i32, !insn.addr !66
  %.reg2mem = alloca i64, !insn.addr !66
  %0 = call i64* @malloc(i32 16), !insn.addr !67
  %1 = ptrtoint i64* %0 to i64, !insn.addr !67
  %2 = add i64 %1, 8, !insn.addr !68
  %3 = inttoptr i64 %2 to i32*, !insn.addr !68
  store i32 5, i32* %3, align 4, !insn.addr !68
  %4 = call i64* @malloc(i32 40), !insn.addr !69
  %5 = ptrtoint i64* %4 to i64, !insn.addr !69
  store i64 %5, i64* %0, align 8, !insn.addr !70
  %6 = call i64* @malloc(i32 8), !insn.addr !71
  %7 = ptrtoint i64* %6 to i64, !insn.addr !71
  store i64 %7, i64* %4, align 8, !insn.addr !72
  %8 = load i64, i64* %0, align 8, !insn.addr !73
  %9 = inttoptr i64 %8 to i64*, !insn.addr !74
  %10 = load i64, i64* %9, align 8, !insn.addr !74
  %11 = inttoptr i64 %10 to i32*, !insn.addr !75
  store i32 1, i32* %11, align 4, !insn.addr !75
  %12 = load i64, i64* %0, align 8, !insn.addr !76
  %13 = inttoptr i64 %12 to i64*, !insn.addr !77
  %14 = load i64, i64* %13, align 8, !insn.addr !77
  %15 = add i64 %14, 4, !insn.addr !78
  %16 = inttoptr i64 %15 to i32*, !insn.addr !79
  store i32 2, i32* %16, align 4, !insn.addr !79
  %17 = load i64, i64* %0, align 8, !insn.addr !80
  %18 = add i64 %17, 8, !insn.addr !81
  %19 = call i64* @malloc(i32 8), !insn.addr !82
  %20 = ptrtoint i64* %19 to i64, !insn.addr !82
  %21 = inttoptr i64 %18 to i64*, !insn.addr !83
  store i64 %20, i64* %21, align 8, !insn.addr !83
  %22 = load i64, i64* %0, align 8, !insn.addr !84
  %23 = add i64 %22, 8, !insn.addr !85
  %24 = inttoptr i64 %23 to i64*, !insn.addr !86
  %25 = load i64, i64* %24, align 8, !insn.addr !86
  %26 = inttoptr i64 %25 to i32*, !insn.addr !87
  store i32 0, i32* %26, align 4, !insn.addr !87
  %27 = load i64, i64* %0, align 8, !insn.addr !88
  %28 = add i64 %27, 8, !insn.addr !89
  %29 = inttoptr i64 %28 to i64*, !insn.addr !90
  %30 = load i64, i64* %29, align 8, !insn.addr !90
  %31 = add i64 %30, 4, !insn.addr !91
  %32 = inttoptr i64 %31 to i32*, !insn.addr !92
  store i32 3, i32* %32, align 4, !insn.addr !92
  %33 = load i64, i64* %0, align 8, !insn.addr !93
  %34 = add i64 %33, 16, !insn.addr !94
  %35 = call i64* @malloc(i32 8), !insn.addr !95
  %36 = ptrtoint i64* %35 to i64, !insn.addr !95
  %37 = inttoptr i64 %34 to i64*, !insn.addr !96
  store i64 %36, i64* %37, align 8, !insn.addr !96
  %38 = load i64, i64* %0, align 8, !insn.addr !97
  %39 = add i64 %38, 16, !insn.addr !98
  %40 = inttoptr i64 %39 to i64*, !insn.addr !99
  %41 = load i64, i64* %40, align 8, !insn.addr !99
  %42 = inttoptr i64 %41 to i32*, !insn.addr !100
  store i32 1, i32* %42, align 4, !insn.addr !100
  %43 = load i64, i64* %0, align 8, !insn.addr !101
  %44 = add i64 %43, 16, !insn.addr !102
  %45 = inttoptr i64 %44 to i64*, !insn.addr !103
  %46 = load i64, i64* %45, align 8, !insn.addr !103
  %47 = add i64 %46, 4, !insn.addr !104
  %48 = inttoptr i64 %47 to i32*, !insn.addr !105
  store i32 4, i32* %48, align 4, !insn.addr !105
  %49 = load i64, i64* %0, align 8, !insn.addr !106
  %50 = add i64 %49, 24, !insn.addr !107
  %51 = call i64* @malloc(i32 8), !insn.addr !108
  %52 = ptrtoint i64* %51 to i64, !insn.addr !108
  %53 = inttoptr i64 %50 to i64*, !insn.addr !109
  store i64 %52, i64* %53, align 8, !insn.addr !109
  %54 = load i64, i64* %0, align 8, !insn.addr !110
  %55 = add i64 %54, 24, !insn.addr !111
  %56 = inttoptr i64 %55 to i64*, !insn.addr !112
  %57 = load i64, i64* %56, align 8, !insn.addr !112
  %58 = inttoptr i64 %57 to i32*, !insn.addr !113
  store i32 2, i32* %58, align 4, !insn.addr !113
  %59 = load i64, i64* %0, align 8, !insn.addr !114
  %60 = add i64 %59, 24, !insn.addr !115
  %61 = inttoptr i64 %60 to i64*, !insn.addr !116
  %62 = load i64, i64* %61, align 8, !insn.addr !116
  %63 = add i64 %62, 4, !insn.addr !117
  %64 = inttoptr i64 %63 to i32*, !insn.addr !118
  store i32 4, i32* %64, align 4, !insn.addr !118
  %65 = load i64, i64* %0, align 8, !insn.addr !119
  %66 = add i64 %65, 32, !insn.addr !120
  %67 = call i64* @malloc(i32 8), !insn.addr !121
  %68 = ptrtoint i64* %67 to i64, !insn.addr !121
  %69 = inttoptr i64 %66 to i64*, !insn.addr !122
  store i64 %68, i64* %69, align 8, !insn.addr !122
  %70 = load i64, i64* %0, align 8, !insn.addr !123
  %71 = add i64 %70, 32, !insn.addr !124
  %72 = inttoptr i64 %71 to i64*, !insn.addr !125
  %73 = load i64, i64* %72, align 8, !insn.addr !125
  %74 = inttoptr i64 %73 to i32*, !insn.addr !126
  store i32 3, i32* %74, align 4, !insn.addr !126
  %75 = load i64, i64* %0, align 8, !insn.addr !127
  %76 = add i64 %75, 32, !insn.addr !128
  %77 = inttoptr i64 %76 to i64*, !insn.addr !129
  %78 = load i64, i64* %77, align 8, !insn.addr !129
  %79 = add i64 %78, 4, !insn.addr !130
  %80 = inttoptr i64 %79 to i32*, !insn.addr !131
  store i32 5, i32* %80, align 4, !insn.addr !131
  %81 = call i64 @graphColor(i64 %1), !insn.addr !132
  %82 = load i32, i32* %3, align 4, !insn.addr !133
  %83 = icmp eq i32 %82, 0, !insn.addr !134
  store i64 0, i64* %.reg2mem, !insn.addr !134
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !134
  br i1 %83, label %dec_label_pc_14d8, label %dec_label_pc_1492, !insn.addr !134

dec_label_pc_1492:                                ; preds = %dec_label_pc_12f0, %dec_label_pc_1492
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %84 = load i64, i64* %0, align 8, !insn.addr !135
  %85 = mul i64 %.reload, 8, !insn.addr !136
  %86 = add i64 %84, %85, !insn.addr !137
  %87 = inttoptr i64 %86 to i64*, !insn.addr !138
  %88 = load i64, i64* %87, align 8, !insn.addr !138
  %89 = add i64 %88, 4, !insn.addr !139
  %90 = inttoptr i64 %89 to i32*, !insn.addr !140
  %91 = load i32, i32* %90, align 4, !insn.addr !140
  %92 = zext i32 %91 to i64, !insn.addr !140
  %93 = zext i32 %storemerge1.reload to i64, !insn.addr !141
  %94 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2004, i64 0, i64 0), i64 %93, i64 %92), !insn.addr !142
  %95 = add i32 %storemerge1.reload, 1, !insn.addr !143
  %96 = load i32, i32* %3, align 4, !insn.addr !133
  %97 = zext i32 %96 to i64, !insn.addr !133
  %98 = sext i32 %95 to i64, !insn.addr !134
  %99 = icmp slt i64 %98, %97, !insn.addr !134
  store i64 %98, i64* %.reg2mem, !insn.addr !134
  store i32 %95, i32* %storemerge1.reg2mem, !insn.addr !134
  br i1 %99, label %dec_label_pc_1492, label %dec_label_pc_14d8, !insn.addr !134

dec_label_pc_14d8:                                ; preds = %dec_label_pc_1492, %dec_label_pc_12f0
  call void @free(i64* %0), !insn.addr !144
  ret i64 0, !insn.addr !145

; uselistorder directives
  uselistorder i32 %storemerge1.reload, { 1, 0 }
  uselistorder i32* %3, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 0, { 6, 8, 9, 0, 1, 3, 2, 4, 11, 7, 5, 12, 10 }
  uselistorder i32 0, { 0, 6, 10, 1, 11, 4, 7, 2, 3, 8, 5, 9 }
  uselistorder i64 4, { 6, 7, 8, 9, 10, 11, 0, 1, 2, 3, 4, 5 }
  uselistorder i64 8, { 0, 2, 3, 4, 5, 1, 6 }
  uselistorder i64* (i32)* @malloc, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
  uselistorder label %dec_label_pc_1492, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !146

; uselistorder directives
  uselistorder i32 1, { 1, 18, 19, 20, 3, 2, 21, 23, 22, 16, 24, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 0, 17, 15 }
}

declare void @free(i64*) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4523}
!27 = !{i64 4526}
!28 = !{i64 4528}
!29 = !{i64 4535}
!30 = !{i64 4587}
!31 = !{i64 4593}
!32 = !{i64 4558}
!33 = !{i64 4570}
!34 = !{i64 4573}
!35 = !{i64 4579}
!36 = !{i64 4764}
!37 = !{i64 4645}
!38 = !{i64 4649}
!39 = !{i64 4652}
!40 = !{i64 4660}
!41 = !{i64 4662}
!42 = !{i64 4674}
!43 = !{i64 4677}
!44 = !{i64 4701}
!45 = !{i64 4703}
!46 = !{i64 4712}
!47 = !{i64 4744}
!48 = !{i64 4750}
!49 = !{i64 4729}
!50 = !{i64 4733}
!51 = !{i64 4736}
!52 = !{i64 4739}
!53 = !{i64 4684}
!54 = !{i64 4696}
!55 = !{i64 4699}
!56 = !{i64 4770}
!57 = !{i64 4774}
!58 = !{i64 4817}
!59 = !{i64 4800}
!60 = !{i64 4812}
!61 = !{i64 4815}
!62 = !{i64 4825}
!63 = !{i64 4831}
!64 = !{i64 4840}
!65 = !{i64 4847}
!66 = !{i64 4848}
!67 = !{i64 4866}
!68 = !{i64 4879}
!69 = !{i64 4902}
!70 = !{i64 4914}
!71 = !{i64 4929}
!72 = !{i64 4934}
!73 = !{i64 4941}
!74 = !{i64 4944}
!75 = !{i64 4947}
!76 = !{i64 4957}
!77 = !{i64 4960}
!78 = !{i64 4963}
!79 = !{i64 4967}
!80 = !{i64 4977}
!81 = !{i64 4980}
!82 = !{i64 4989}
!83 = !{i64 4994}
!84 = !{i64 5001}
!85 = !{i64 5004}
!86 = !{i64 5008}
!87 = !{i64 5011}
!88 = !{i64 5021}
!89 = !{i64 5024}
!90 = !{i64 5028}
!91 = !{i64 5031}
!92 = !{i64 5035}
!93 = !{i64 5045}
!94 = !{i64 5048}
!95 = !{i64 5057}
!96 = !{i64 5062}
!97 = !{i64 5069}
!98 = !{i64 5072}
!99 = !{i64 5076}
!100 = !{i64 5079}
!101 = !{i64 5089}
!102 = !{i64 5092}
!103 = !{i64 5096}
!104 = !{i64 5099}
!105 = !{i64 5103}
!106 = !{i64 5113}
!107 = !{i64 5116}
!108 = !{i64 5125}
!109 = !{i64 5130}
!110 = !{i64 5137}
!111 = !{i64 5140}
!112 = !{i64 5144}
!113 = !{i64 5147}
!114 = !{i64 5157}
!115 = !{i64 5160}
!116 = !{i64 5164}
!117 = !{i64 5167}
!118 = !{i64 5171}
!119 = !{i64 5181}
!120 = !{i64 5184}
!121 = !{i64 5193}
!122 = !{i64 5198}
!123 = !{i64 5205}
!124 = !{i64 5208}
!125 = !{i64 5212}
!126 = !{i64 5215}
!127 = !{i64 5225}
!128 = !{i64 5228}
!129 = !{i64 5232}
!130 = !{i64 5235}
!131 = !{i64 5239}
!132 = !{i64 5252}
!133 = !{i64 5328}
!134 = !{i64 5334}
!135 = !{i64 5270}
!136 = !{i64 5279}
!137 = !{i64 5283}
!138 = !{i64 5286}
!139 = !{i64 5289}
!140 = !{i64 5293}
!141 = !{i64 5298}
!142 = !{i64 5315}
!143 = !{i64 5320}
!144 = !{i64 5343}
!145 = !{i64 5358}
!146 = !{i64 5372}
