source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d \00"
@global_var_2008 = constant [5 x i8] c"%d: \00"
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

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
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
  %3 = call i32 @__libc_start_main(i64 5296, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @create_node(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = call i64* @malloc(i32 16), !insn.addr !27
  %2 = ptrtoint i64* %1 to i64, !insn.addr !27
  %3 = bitcast i64* %1 to i32*, !insn.addr !28
  store i32 %0, i32* %3, align 4, !insn.addr !28
  %4 = add i64 %2, 8, !insn.addr !29
  %5 = inttoptr i64 %4 to i64*, !insn.addr !29
  store i64 0, i64* %5, align 8, !insn.addr !29
  ret i64 %2, !insn.addr !30
}

define i64 @create_tree_node(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e1:
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = call i64* @malloc(i32 24), !insn.addr !32
  %2 = ptrtoint i64* %1 to i64, !insn.addr !32
  %3 = bitcast i64* %1 to i32*, !insn.addr !33
  store i32 %0, i32* %3, align 4, !insn.addr !33
  %4 = add i64 %2, 8, !insn.addr !34
  %5 = inttoptr i64 %4 to i64*, !insn.addr !34
  store i64 0, i64* %5, align 8, !insn.addr !34
  %6 = add i64 %2, 16, !insn.addr !35
  %7 = inttoptr i64 %6 to i64*, !insn.addr !35
  store i64 0, i64* %7, align 8, !insn.addr !35
  ret i64 %2, !insn.addr !36
}

define i64 @create_graph_node(i64 %arg1) local_unnamed_addr {
dec_label_pc_1225:
  %0 = trunc i64 %arg1 to i32, !insn.addr !37
  %1 = call i64* @malloc(i32 24), !insn.addr !38
  %2 = ptrtoint i64* %1 to i64, !insn.addr !38
  %3 = bitcast i64* %1 to i32*, !insn.addr !39
  store i32 %0, i32* %3, align 4, !insn.addr !39
  %4 = add i64 %2, 8, !insn.addr !40
  %5 = inttoptr i64 %4 to i64*, !insn.addr !40
  store i64 0, i64* %5, align 8, !insn.addr !40
  %6 = add i64 %2, 16, !insn.addr !41
  %7 = inttoptr i64 %6 to i64*, !insn.addr !41
  store i64 0, i64* %7, align 8, !insn.addr !41
  ret i64 %2, !insn.addr !42
}

define i64 @insert_node(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1269:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = and i64 %arg2, 4294967295, !insn.addr !43
  %2 = call i64 @create_node(i64 %1), !insn.addr !44
  %3 = add i64 %2, 8, !insn.addr !45
  %4 = inttoptr i64 %3 to i64*, !insn.addr !45
  store i64 %1, i64* %4, align 8, !insn.addr !45
  store i64 %2, i64* %arg1, align 8, !insn.addr !46
  ret i64 %0, !insn.addr !47

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
}

define i64 @insert_tree_node(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12a7:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 32, !insn.addr !49
  %1 = icmp eq i64 %arg1, 0, !insn.addr !50
  %2 = icmp eq i1 %1, false, !insn.addr !51
  br i1 %2, label %dec_label_pc_12d9, label %dec_label_pc_12c6, !insn.addr !51

dec_label_pc_12c6:                                ; preds = %dec_label_pc_12a7
  %3 = and i64 %0, 4294967295, !insn.addr !52
  %4 = call i64 @create_tree_node(i64 %3), !insn.addr !53
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !54
  store i64 %4, i64* %5, align 8, !insn.addr !54
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_1319, !insn.addr !55

dec_label_pc_12d9:                                ; preds = %dec_label_pc_12a7
  %6 = and i64 %arg1, 4294967295, !insn.addr !56
  %7 = icmp sgt i64 %0, %6, !insn.addr !57
  br i1 %7, label %dec_label_pc_1301, label %dec_label_pc_12e7, !insn.addr !57

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12d9
  %8 = add i64 %arg1, 8, !insn.addr !58
  %9 = and i64 %0, 4294967295, !insn.addr !59
  %10 = call i64 @insert_tree_node(i64 %8, i64 %9), !insn.addr !60
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_1319, !insn.addr !61

dec_label_pc_1301:                                ; preds = %dec_label_pc_12d9
  %11 = add i64 %arg1, 16, !insn.addr !62
  %12 = and i64 %0, 4294967295, !insn.addr !63
  %13 = call i64 @insert_tree_node(i64 %11, i64 %12), !insn.addr !64
  store i64 %13, i64* %rax.0.reg2mem, !insn.addr !64
  br label %dec_label_pc_1319, !insn.addr !64

dec_label_pc_1319:                                ; preds = %dec_label_pc_1301, %dec_label_pc_12e7, %dec_label_pc_12c6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !65

; uselistorder directives
  uselistorder i64 %0, { 2, 1, 3, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i64 %arg1, { 1, 2, 0, 3, 4 }
}

define i64 @insert_graph_node(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_131c:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = and i64 %arg2, 4294967295, !insn.addr !66
  %2 = call i64 @create_graph_node(i64 %1), !insn.addr !67
  %3 = add i64 %2, 8, !insn.addr !68
  %4 = inttoptr i64 %3 to i64*, !insn.addr !68
  store i64 %1, i64* %4, align 8, !insn.addr !68
  store i64 %2, i64* %arg1, align 8, !insn.addr !69
  ret i64 %0, !insn.addr !70

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
}

define i64 @print_list(i64 %arg1) local_unnamed_addr {
dec_label_pc_135a:
  %storemerge1.reg2mem = alloca i64, !insn.addr !71
  %0 = icmp eq i64 %arg1, 0, !insn.addr !72
  %1 = icmp eq i1 %0, false, !insn.addr !73
  store i64 %arg1, i64* %storemerge1.reg2mem, !insn.addr !73
  br i1 %1, label %dec_label_pc_136c, label %dec_label_pc_139b, !insn.addr !73

dec_label_pc_136c:                                ; preds = %dec_label_pc_135a, %dec_label_pc_136c
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %2 = inttoptr i64 %storemerge1.reload to i32*, !insn.addr !74
  %3 = load i32, i32* %2, align 4, !insn.addr !74
  %4 = zext i32 %3 to i64, !insn.addr !75
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %4), !insn.addr !76
  %6 = add i64 %storemerge1.reload, 8, !insn.addr !77
  %7 = inttoptr i64 %6 to i64*, !insn.addr !77
  %8 = load i64, i64* %7, align 8, !insn.addr !77
  %9 = icmp eq i64 %8, 0, !insn.addr !72
  %10 = icmp eq i1 %9, false, !insn.addr !73
  store i64 %8, i64* %storemerge1.reg2mem, !insn.addr !73
  br i1 %10, label %dec_label_pc_136c, label %dec_label_pc_139b, !insn.addr !73

dec_label_pc_139b:                                ; preds = %dec_label_pc_136c, %dec_label_pc_135a
  %11 = call i32 @putchar(i32 10), !insn.addr !78
  %12 = sext i32 %11 to i64, !insn.addr !78
  ret i64 %12, !insn.addr !79

; uselistorder directives
  uselistorder i64 %storemerge1.reload, { 1, 0 }
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_136c, { 1, 0 }
}

define i64 @print_tree(i64 %arg1) local_unnamed_addr {
dec_label_pc_13a8:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !80
  %1 = load i64, i64* %0
  %2 = icmp eq i64 %arg1, 0, !insn.addr !81
  br i1 %2, label %dec_label_pc_13fe, label %dec_label_pc_13bf, !insn.addr !82

dec_label_pc_13bf:                                ; preds = %dec_label_pc_13a8
  %3 = add i64 %arg1, 8, !insn.addr !83
  %4 = inttoptr i64 %3 to i64*, !insn.addr !83
  %5 = load i64, i64* %4, align 8, !insn.addr !83
  %6 = call i64 @print_tree(i64 %5), !insn.addr !84
  %7 = and i64 %1, 4294967295, !insn.addr !85
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %7), !insn.addr !86
  %9 = add i64 %arg1, 16, !insn.addr !87
  %10 = inttoptr i64 %9 to i64*, !insn.addr !87
  %11 = load i64, i64* %10, align 8, !insn.addr !87
  %12 = call i64 @print_tree(i64 %11), !insn.addr !88
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !89
  br label %dec_label_pc_13fe, !insn.addr !89

dec_label_pc_13fe:                                ; preds = %dec_label_pc_13a8, %dec_label_pc_13bf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !90

; uselistorder directives
  uselistorder i64 4294967295, { 0, 2, 3, 4, 1, 5, 6 }
  uselistorder label %dec_label_pc_13fe, { 1, 0 }
}

define i64 @print_graph(i64 %arg1) local_unnamed_addr {
dec_label_pc_1400:
  %rax.0.lcssa.reg2mem = alloca i64, !insn.addr !91
  %storemerge12.reg2mem = alloca i32, !insn.addr !91
  %.reg2mem = alloca i64, !insn.addr !91
  %storemerge3.reg2mem = alloca i64, !insn.addr !91
  %0 = icmp eq i64 %arg1, 0, !insn.addr !92
  %1 = icmp eq i1 %0, false, !insn.addr !93
  store i64 %arg1, i64* %storemerge3.reg2mem, !insn.addr !93
  br i1 %1, label %dec_label_pc_1415, label %dec_label_pc_14ac, !insn.addr !93

dec_label_pc_1415:                                ; preds = %dec_label_pc_1400, %dec_label_pc_148b
  %storemerge3.reload = load i64, i64* %storemerge3.reg2mem
  %2 = inttoptr i64 %storemerge3.reload to i32*, !insn.addr !94
  %3 = load i32, i32* %2, align 4, !insn.addr !94
  %4 = zext i32 %3 to i64, !insn.addr !95
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2008, i64 0, i64 0), i64 %4), !insn.addr !96
  %6 = add i64 %storemerge3.reload, 16, !insn.addr !97
  %7 = inttoptr i64 %6 to i64*, !insn.addr !97
  %8 = load i64, i64* %7, align 8, !insn.addr !97
  %9 = inttoptr i64 %8 to i64*, !insn.addr !98
  %10 = load i64, i64* %9, align 8, !insn.addr !98
  %11 = icmp eq i64 %10, 0, !insn.addr !99
  %12 = icmp eq i1 %11, false, !insn.addr !100
  store i64 %10, i64* %.reg2mem, !insn.addr !100
  store i32 0, i32* %storemerge12.reg2mem, !insn.addr !100
  br i1 %12, label %dec_label_pc_143a, label %dec_label_pc_148b, !insn.addr !100

dec_label_pc_143a:                                ; preds = %dec_label_pc_1415, %dec_label_pc_143a
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %13 = inttoptr i64 %.reload to i32*, !insn.addr !101
  %14 = load i32, i32* %13, align 4, !insn.addr !101
  %15 = zext i32 %14 to i64, !insn.addr !102
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %15), !insn.addr !103
  %17 = add i32 %storemerge12.reload, 1, !insn.addr !104
  %18 = load i64, i64* %7, align 8, !insn.addr !97
  %19 = sext i32 %17 to i64, !insn.addr !105
  %20 = mul i64 %19, 8, !insn.addr !106
  %21 = add i64 %20, %18, !insn.addr !107
  %22 = inttoptr i64 %21 to i64*, !insn.addr !98
  %23 = load i64, i64* %22, align 8, !insn.addr !98
  %24 = icmp eq i64 %23, 0, !insn.addr !99
  %25 = icmp eq i1 %24, false, !insn.addr !100
  store i64 %23, i64* %.reg2mem, !insn.addr !100
  store i32 %17, i32* %storemerge12.reg2mem, !insn.addr !100
  br i1 %25, label %dec_label_pc_143a, label %dec_label_pc_148b, !insn.addr !100

dec_label_pc_148b:                                ; preds = %dec_label_pc_143a, %dec_label_pc_1415
  %26 = call i32 @putchar(i32 10), !insn.addr !108
  %27 = add i64 %storemerge3.reload, 8, !insn.addr !109
  %28 = inttoptr i64 %27 to i64*, !insn.addr !109
  %29 = load i64, i64* %28, align 8, !insn.addr !109
  %30 = icmp eq i64 %29, 0, !insn.addr !92
  %31 = icmp eq i1 %30, false, !insn.addr !93
  store i64 %29, i64* %storemerge3.reg2mem, !insn.addr !93
  store i64 %29, i64* %rax.0.lcssa.reg2mem, !insn.addr !93
  br i1 %31, label %dec_label_pc_1415, label %dec_label_pc_14ac, !insn.addr !93

dec_label_pc_14ac:                                ; preds = %dec_label_pc_148b, %dec_label_pc_1400
  %rax.0.lcssa.reload = load i64, i64* %rax.0.lcssa.reg2mem
  ret i64 %rax.0.lcssa.reload, !insn.addr !110

; uselistorder directives
  uselistorder i64* %7, { 1, 0 }
  uselistorder i64* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 3, 1, 2, 4 }
  uselistorder i1 false, { 4, 3, 1, 0, 5, 2, 6, 7 }
  uselistorder label %dec_label_pc_143a, { 1, 0 }
  uselistorder label %dec_label_pc_1415, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14b0:
  %rax.0.reg2mem = alloca i64, !insn.addr !111
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !112
  store i64 0, i64* %stack_var_-56, align 8, !insn.addr !113
  %1 = call i64 @insert_node(i64* nonnull %stack_var_-56, i64 1), !insn.addr !114
  %2 = call i64 @insert_node(i64* nonnull %stack_var_-56, i64 2), !insn.addr !115
  %3 = call i64 @insert_node(i64* nonnull %stack_var_-56, i64 3), !insn.addr !116
  %4 = load i64, i64* %stack_var_-56, align 8, !insn.addr !117
  %5 = call i64 @print_list(i64 %4), !insn.addr !118
  store i64 0, i64* %stack_var_-48, align 8, !insn.addr !119
  %6 = ptrtoint i64* %stack_var_-48 to i64, !insn.addr !120
  %7 = call i64 @insert_tree_node(i64 %6, i64 4), !insn.addr !121
  %8 = call i64 @insert_tree_node(i64 %6, i64 2), !insn.addr !122
  %9 = call i64 @insert_tree_node(i64 %6, i64 6), !insn.addr !123
  %10 = call i64 @insert_tree_node(i64 %6, i64 1), !insn.addr !124
  %11 = call i64 @insert_tree_node(i64 %6, i64 3), !insn.addr !125
  %12 = call i64 @insert_tree_node(i64 %6, i64 5), !insn.addr !126
  %13 = call i64 @insert_tree_node(i64 %6, i64 7), !insn.addr !127
  %14 = load i64, i64* %stack_var_-48, align 8, !insn.addr !128
  %15 = call i64 @print_tree(i64 %14), !insn.addr !129
  store i64 0, i64* %stack_var_-40, align 8, !insn.addr !130
  %16 = call i64 @insert_graph_node(i64* nonnull %stack_var_-40, i64 0), !insn.addr !131
  %17 = call i64 @insert_graph_node(i64* nonnull %stack_var_-40, i64 1), !insn.addr !132
  %18 = call i64 @insert_graph_node(i64* nonnull %stack_var_-40, i64 2), !insn.addr !133
  %19 = call i64 @insert_graph_node(i64* nonnull %stack_var_-40, i64 3), !insn.addr !134
  %20 = load i64, i64* %stack_var_-40, align 8, !insn.addr !135
  %21 = call i64* @malloc(i32 16), !insn.addr !136
  %22 = ptrtoint i64* %21 to i64, !insn.addr !136
  %23 = add i64 %20, 16, !insn.addr !137
  %24 = inttoptr i64 %23 to i64*, !insn.addr !137
  store i64 %22, i64* %24, align 8, !insn.addr !137
  %25 = load i64, i64* %stack_var_-40, align 8
  %26 = add i64 %25, 16, !insn.addr !138
  %27 = inttoptr i64 %26 to i64*, !insn.addr !138
  %28 = load i64, i64* %27, align 8, !insn.addr !138
  %29 = add i64 %25, 24, !insn.addr !139
  %30 = inttoptr i64 %28 to i64*, !insn.addr !140
  store i64 %29, i64* %30, align 8, !insn.addr !140
  %31 = load i64, i64* %stack_var_-40, align 8
  %32 = add i64 %31, 16, !insn.addr !141
  %33 = inttoptr i64 %32 to i64*, !insn.addr !141
  %34 = load i64, i64* %33, align 8, !insn.addr !141
  %35 = add i64 %34, 8, !insn.addr !142
  %36 = add i64 %31, 48, !insn.addr !143
  %37 = inttoptr i64 %35 to i64*, !insn.addr !144
  store i64 %36, i64* %37, align 8, !insn.addr !144
  %38 = load i64, i64* %stack_var_-40, align 8, !insn.addr !145
  %39 = call i64* @malloc(i32 8), !insn.addr !146
  %40 = ptrtoint i64* %39 to i64, !insn.addr !146
  %41 = add i64 %38, 40, !insn.addr !147
  %42 = inttoptr i64 %41 to i64*, !insn.addr !147
  store i64 %40, i64* %42, align 8, !insn.addr !147
  %43 = load i64, i64* %stack_var_-40, align 8
  %44 = add i64 %43, 40, !insn.addr !148
  %45 = inttoptr i64 %44 to i64*, !insn.addr !148
  %46 = load i64, i64* %45, align 8, !insn.addr !148
  %47 = add i64 %43, 48, !insn.addr !149
  %48 = inttoptr i64 %46 to i64*, !insn.addr !150
  store i64 %47, i64* %48, align 8, !insn.addr !150
  %49 = load i64, i64* %stack_var_-40, align 8, !insn.addr !151
  %50 = call i64* @malloc(i32 8), !insn.addr !152
  %51 = ptrtoint i64* %50 to i64, !insn.addr !152
  %52 = add i64 %49, 64, !insn.addr !153
  %53 = inttoptr i64 %52 to i64*, !insn.addr !153
  store i64 %51, i64* %53, align 8, !insn.addr !153
  %54 = load i64, i64* %stack_var_-40, align 8
  %55 = add i64 %54, 64, !insn.addr !154
  %56 = inttoptr i64 %55 to i64*, !insn.addr !154
  %57 = load i64, i64* %56, align 8, !insn.addr !154
  %58 = add i64 %54, 72, !insn.addr !155
  %59 = inttoptr i64 %57 to i64*, !insn.addr !156
  store i64 %58, i64* %59, align 8, !insn.addr !156
  %60 = load i64, i64* %stack_var_-40, align 8, !insn.addr !157
  %61 = call i64* @malloc(i32 8), !insn.addr !158
  %62 = ptrtoint i64* %61 to i64, !insn.addr !158
  %63 = add i64 %60, 88, !insn.addr !159
  %64 = inttoptr i64 %63 to i64*, !insn.addr !159
  store i64 %62, i64* %64, align 8, !insn.addr !159
  %65 = load i64, i64* %stack_var_-40, align 8
  %66 = add i64 %65, 88, !insn.addr !160
  %67 = inttoptr i64 %66 to i64*, !insn.addr !160
  %68 = load i64, i64* %67, align 8, !insn.addr !160
  %69 = inttoptr i64 %68 to i64*, !insn.addr !161
  store i64 %65, i64* %69, align 8, !insn.addr !161
  %70 = load i64, i64* %stack_var_-40, align 8, !insn.addr !162
  %71 = call i64 @print_graph(i64 %70), !insn.addr !163
  %72 = call i64 @__readfsqword(i64 40), !insn.addr !164
  %73 = icmp eq i64 %0, %72, !insn.addr !164
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !165
  br i1 %73, label %dec_label_pc_16ce, label %dec_label_pc_16c9, !insn.addr !165

dec_label_pc_16c9:                                ; preds = %dec_label_pc_14b0
  call void @__stack_chk_fail(), !insn.addr !166
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !166
  br label %dec_label_pc_16ce, !insn.addr !166

dec_label_pc_16ce:                                ; preds = %dec_label_pc_16c9, %dec_label_pc_14b0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !167

; uselistorder directives
  uselistorder i64 %54, { 1, 0 }
  uselistorder i64 %43, { 1, 0 }
  uselistorder i64 %31, { 1, 0 }
  uselistorder i64 %25, { 1, 0 }
  uselistorder i64* %stack_var_-56, { 3, 0, 1, 2, 4 }
  uselistorder i64* %stack_var_-40, { 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 0, 1, 2, 3, 14 }
  uselistorder i64 8, { 1, 2, 0, 3, 4, 5, 6, 7, 8, 9, 10 }
  uselistorder i64* (i32)* @malloc, { 6, 5, 4, 3, 2, 1, 0, 7 }
  uselistorder i64 (i64*, i64)* @insert_graph_node, { 3, 2, 1, 0 }
  uselistorder i64 (i64)* @print_tree, { 2, 1, 0 }
  uselistorder i64 (i64, i64)* @insert_tree_node, { 8, 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i64 (i64*, i64)* @insert_node, { 2, 1, 0 }
  uselistorder i64 0, { 0, 10, 12, 13, 14, 16, 15, 4, 6, 7, 3, 17, 18, 8, 9, 5, 19, 20, 21, 22, 23, 24, 25, 2, 1, 26, 11 }
  uselistorder i64 40, { 2, 0, 1, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !168

; uselistorder directives
  uselistorder i32 1, { 2, 14, 13, 12, 3, 16, 7, 6, 5, 4, 8, 1, 9, 10, 0, 15, 11 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!26 = !{i64 4533}
!27 = !{i64 4541}
!28 = !{i64 4557}
!29 = !{i64 4563}
!30 = !{i64 4576}
!31 = !{i64 4589}
!32 = !{i64 4597}
!33 = !{i64 4613}
!34 = !{i64 4619}
!35 = !{i64 4631}
!36 = !{i64 4644}
!37 = !{i64 4657}
!38 = !{i64 4665}
!39 = !{i64 4681}
!40 = !{i64 4687}
!41 = !{i64 4699}
!42 = !{i64 4712}
!43 = !{i64 4735}
!44 = !{i64 4737}
!45 = !{i64 4757}
!46 = !{i64 4769}
!47 = !{i64 4774}
!48 = !{i64 4775}
!49 = !{i64 4791}
!50 = !{i64 4801}
!51 = !{i64 4804}
!52 = !{i64 4809}
!53 = !{i64 4811}
!54 = !{i64 4820}
!55 = !{i64 4823}
!56 = !{i64 4832}
!57 = !{i64 4837}
!58 = !{i64 4846}
!59 = !{i64 4853}
!60 = !{i64 4858}
!61 = !{i64 4863}
!62 = !{i64 4872}
!63 = !{i64 4879}
!64 = !{i64 4884}
!65 = !{i64 4891}
!66 = !{i64 4914}
!67 = !{i64 4916}
!68 = !{i64 4936}
!69 = !{i64 4948}
!70 = !{i64 4953}
!71 = !{i64 4954}
!72 = !{i64 5012}
!73 = !{i64 5017}
!74 = !{i64 4976}
!75 = !{i64 4978}
!76 = !{i64 4995}
!77 = !{i64 5004}
!78 = !{i64 5024}
!79 = !{i64 5031}
!80 = !{i64 5032}
!81 = !{i64 5048}
!82 = !{i64 5053}
!83 = !{i64 5059}
!84 = !{i64 5066}
!85 = !{i64 5077}
!86 = !{i64 5094}
!87 = !{i64 5103}
!88 = !{i64 5110}
!89 = !{i64 5115}
!90 = !{i64 5119}
!91 = !{i64 5120}
!92 = !{i64 5281}
!93 = !{i64 5286}
!94 = !{i64 5145}
!95 = !{i64 5147}
!96 = !{i64 5164}
!97 = !{i64 5234}
!98 = !{i64 5251}
!99 = !{i64 5254}
!100 = !{i64 5257}
!101 = !{i64 5202}
!102 = !{i64 5204}
!103 = !{i64 5221}
!104 = !{i64 5226}
!105 = !{i64 5241}
!106 = !{i64 5244}
!107 = !{i64 5248}
!108 = !{i64 5264}
!109 = !{i64 5273}
!110 = !{i64 5295}
!111 = !{i64 5296}
!112 = !{i64 5309}
!113 = !{i64 5324}
!114 = !{i64 5344}
!115 = !{i64 5361}
!116 = !{i64 5378}
!117 = !{i64 5383}
!118 = !{i64 5390}
!119 = !{i64 5395}
!120 = !{i64 5412}
!121 = !{i64 5415}
!122 = !{i64 5432}
!123 = !{i64 5449}
!124 = !{i64 5466}
!125 = !{i64 5483}
!126 = !{i64 5500}
!127 = !{i64 5517}
!128 = !{i64 5522}
!129 = !{i64 5529}
!130 = !{i64 5534}
!131 = !{i64 5554}
!132 = !{i64 5571}
!133 = !{i64 5588}
!134 = !{i64 5605}
!135 = !{i64 5610}
!136 = !{i64 5619}
!137 = !{i64 5624}
!138 = !{i64 5636}
!139 = !{i64 5640}
!140 = !{i64 5644}
!141 = !{i64 5655}
!142 = !{i64 5659}
!143 = !{i64 5663}
!144 = !{i64 5667}
!145 = !{i64 5670}
!146 = !{i64 5683}
!147 = !{i64 5688}
!148 = !{i64 5704}
!149 = !{i64 5708}
!150 = !{i64 5712}
!151 = !{i64 5715}
!152 = !{i64 5728}
!153 = !{i64 5733}
!154 = !{i64 5749}
!155 = !{i64 5753}
!156 = !{i64 5757}
!157 = !{i64 5760}
!158 = !{i64 5773}
!159 = !{i64 5778}
!160 = !{i64 5790}
!161 = !{i64 5798}
!162 = !{i64 5801}
!163 = !{i64 5808}
!164 = !{i64 5822}
!165 = !{i64 5831}
!166 = !{i64 5833}
!167 = !{i64 5843}
!168 = !{i64 5856}
