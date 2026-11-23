source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_350 = local_unnamed_addr global i64 3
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1060() local_unnamed_addr {
dec_label_pc_1060:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i64* @function_1070(i32 %size) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i64* @malloc(i32 %size), !insn.addr !8
  ret i64* %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4866, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @dfs(i64 %arg1) local_unnamed_addr {
dec_label_pc_1169:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = inttoptr i64 %arg1 to i32*, !insn.addr !25
  store i32 1, i32* %0, align 4, !insn.addr !25
  %1 = add i64 %arg1, 16, !insn.addr !26
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_118c

dec_label_pc_118c:                                ; preds = %dec_label_pc_11bd, %dec_label_pc_1169
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = mul i64 %indvars.iv.reload, 8, !insn.addr !27
  %3 = add i64 %1, %2, !insn.addr !26
  %4 = inttoptr i64 %3 to i64*, !insn.addr !26
  %5 = load i64, i64* %4, align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !28
  br i1 %6, label %dec_label_pc_11bd, label %dec_label_pc_11a3, !insn.addr !29

dec_label_pc_11a3:                                ; preds = %dec_label_pc_118c
  %7 = call i64 @dfs(i64 %5), !insn.addr !30
  br label %dec_label_pc_11bd, !insn.addr !30

dec_label_pc_11bd:                                ; preds = %dec_label_pc_11a3, %dec_label_pc_118c
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !31
  br i1 %exitcond, label %dec_label_pc_11c7, label %dec_label_pc_118c, !insn.addr !31

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bd
  store i32 0, i32* %0, align 4, !insn.addr !32
  ret i64 %arg1, !insn.addr !33

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0, 2 }
}

define i64 @bfs(i64 %arg1) local_unnamed_addr {
dec_label_pc_11d4:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-840.0.reg2mem = alloca i32, !insn.addr !34
  %stack_var_-840.11.reg2mem = alloca i32, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-840.23.reg2mem = alloca i32, !insn.addr !34
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !35
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %2 = add i64 %0, -816, !insn.addr !37
  %3 = inttoptr i64 %2 to i64*, !insn.addr !37
  store i64 %arg1, i64* %3, align 8, !insn.addr !37
  store i32 1, i32* %stack_var_-840.23.reg2mem
  br label %dec_label_pc_1228

dec_label_pc_1228:                                ; preds = %dec_label_pc_11d4, %dec_label_pc_12de.loopexit
  %stack_var_-840.23.reload = load i32, i32* %stack_var_-840.23.reg2mem
  %4 = add i32 %stack_var_-840.23.reload, -1, !insn.addr !38
  %5 = sext i32 %4 to i64, !insn.addr !39
  %6 = mul i64 %5, 8, !insn.addr !40
  %7 = add i64 %6, %2, !insn.addr !40
  %8 = inttoptr i64 %7 to i64*, !insn.addr !40
  %9 = load i64, i64* %8, align 8, !insn.addr !40
  %10 = inttoptr i64 %9 to i32*, !insn.addr !41
  store i32 1, i32* %10, align 4, !insn.addr !41
  %11 = add i64 %9, 16, !insn.addr !42
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 %4, i32* %stack_var_-840.11.reg2mem
  br label %dec_label_pc_1262

dec_label_pc_1262:                                ; preds = %dec_label_pc_12ce, %dec_label_pc_1228
  %stack_var_-840.11.reload = load i32, i32* %stack_var_-840.11.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %12 = mul i64 %indvars.iv.reload, 8, !insn.addr !43
  %13 = add i64 %11, %12, !insn.addr !42
  %14 = inttoptr i64 %13 to i64*, !insn.addr !42
  %15 = load i64, i64* %14, align 8, !insn.addr !42
  %16 = icmp eq i64 %15, 0, !insn.addr !44
  store i32 %stack_var_-840.11.reload, i32* %stack_var_-840.0.reg2mem, !insn.addr !45
  br i1 %16, label %dec_label_pc_12ce, label %dec_label_pc_127f, !insn.addr !45

dec_label_pc_127f:                                ; preds = %dec_label_pc_1262
  %17 = inttoptr i64 %15 to i32*, !insn.addr !46
  %18 = load i32, i32* %17, align 4, !insn.addr !46
  %19 = icmp eq i32 %18, 0, !insn.addr !47
  %20 = icmp eq i1 %19, false, !insn.addr !48
  store i32 %stack_var_-840.11.reload, i32* %stack_var_-840.0.reg2mem, !insn.addr !48
  br i1 %20, label %dec_label_pc_12ce, label %dec_label_pc_129d, !insn.addr !48

dec_label_pc_129d:                                ; preds = %dec_label_pc_127f
  %21 = add i32 %stack_var_-840.11.reload, 1, !insn.addr !49
  %22 = sext i32 %stack_var_-840.11.reload to i64, !insn.addr !50
  %23 = mul i64 %22, 8, !insn.addr !51
  %24 = add i64 %23, %2, !insn.addr !51
  %25 = inttoptr i64 %24 to i64*, !insn.addr !51
  store i64 %15, i64* %25, align 8, !insn.addr !51
  store i32 %21, i32* %stack_var_-840.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_12ce, !insn.addr !51

dec_label_pc_12ce:                                ; preds = %dec_label_pc_129d, %dec_label_pc_127f, %dec_label_pc_1262
  %stack_var_-840.0.reload = load i32, i32* %stack_var_-840.0.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !52
  store i32 %stack_var_-840.0.reload, i32* %stack_var_-840.11.reg2mem, !insn.addr !52
  br i1 %exitcond, label %dec_label_pc_12de.loopexit, label %dec_label_pc_1262, !insn.addr !52

dec_label_pc_12de.loopexit:                       ; preds = %dec_label_pc_12ce
  %26 = icmp eq i32 %stack_var_-840.0.reload, 0, !insn.addr !53
  %27 = icmp slt i32 %stack_var_-840.0.reload, 0, !insn.addr !53
  %28 = icmp eq i1 %27, false, !insn.addr !54
  %29 = icmp eq i1 %26, false, !insn.addr !54
  %30 = icmp eq i1 %28, %29, !insn.addr !54
  store i32 %stack_var_-840.0.reload, i32* %stack_var_-840.23.reg2mem, !insn.addr !54
  br i1 %30, label %dec_label_pc_1228, label %dec_label_pc_12eb, !insn.addr !54

dec_label_pc_12eb:                                ; preds = %dec_label_pc_12de.loopexit
  %31 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %32 = icmp eq i64 %1, %31, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %32, label %dec_label_pc_1300, label %dec_label_pc_12fb, !insn.addr !56

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12eb
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1300, !insn.addr !57

dec_label_pc_1300:                                ; preds = %dec_label_pc_12fb, %dec_label_pc_12eb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i32 %stack_var_-840.0.reload, { 2, 0, 1, 3 }
  uselistorder i32 %stack_var_-840.11.reload, { 3, 2, 0, 1 }
  uselistorder i32* %stack_var_-840.23.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-840.11.reg2mem, { 1, 0, 2 }
  uselistorder i1 false, { 2, 0, 1, 3 }
  uselistorder i32 0, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_1228, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1302:
  %0 = call i64* @malloc(i32 96), !insn.addr !59
  %1 = ptrtoint i64* %0 to i64, !insn.addr !59
  %2 = bitcast i64* %0 to i32*, !insn.addr !60
  store i32 1, i32* %2, align 4, !insn.addr !60
  %3 = add i64 %1, 8, !insn.addr !61
  %4 = inttoptr i64 %3 to i64*, !insn.addr !61
  store i64 0, i64* %4, align 8, !insn.addr !61
  %5 = call i64* @malloc(i32 96), !insn.addr !62
  %6 = ptrtoint i64* %5 to i64, !insn.addr !62
  %7 = add i64 %1, 16, !insn.addr !63
  %8 = inttoptr i64 %7 to i64*, !insn.addr !63
  store i64 %6, i64* %8, align 8, !insn.addr !63
  %9 = bitcast i64* %5 to i32*, !insn.addr !64
  store i32 2, i32* %9, align 4, !insn.addr !64
  %10 = load i64, i64* %8, align 8, !insn.addr !65
  %11 = add i64 %10, 8, !insn.addr !66
  %12 = inttoptr i64 %11 to i64*, !insn.addr !66
  store i64 %1, i64* %12, align 8, !insn.addr !66
  %13 = call i64* @malloc(i32 96), !insn.addr !67
  %14 = ptrtoint i64* %13 to i64, !insn.addr !67
  %15 = add i64 %1, 24, !insn.addr !68
  %16 = inttoptr i64 %15 to i64*, !insn.addr !68
  store i64 %14, i64* %16, align 8, !insn.addr !68
  %17 = bitcast i64* %13 to i32*, !insn.addr !69
  store i32 3, i32* %17, align 4, !insn.addr !69
  %18 = load i64, i64* %16, align 8, !insn.addr !70
  %19 = add i64 %18, 8, !insn.addr !71
  %20 = inttoptr i64 %19 to i64*, !insn.addr !71
  store i64 %1, i64* %20, align 8, !insn.addr !71
  %21 = call i64* @malloc(i32 96), !insn.addr !72
  %22 = ptrtoint i64* %21 to i64, !insn.addr !72
  %23 = add i64 %1, 32, !insn.addr !73
  %24 = inttoptr i64 %23 to i64*, !insn.addr !73
  store i64 %22, i64* %24, align 8, !insn.addr !73
  %25 = bitcast i64* %21 to i32*, !insn.addr !74
  store i32 4, i32* %25, align 4, !insn.addr !74
  %26 = load i64, i64* %24, align 8, !insn.addr !75
  %27 = load i64, i64* %8, align 8, !insn.addr !76
  %28 = add i64 %26, 8, !insn.addr !77
  %29 = inttoptr i64 %28 to i64*, !insn.addr !77
  store i64 %27, i64* %29, align 8, !insn.addr !77
  %30 = call i64* @malloc(i32 96), !insn.addr !78
  %31 = ptrtoint i64* %30 to i64, !insn.addr !78
  %32 = add i64 %1, 40, !insn.addr !79
  %33 = inttoptr i64 %32 to i64*, !insn.addr !79
  store i64 %31, i64* %33, align 8, !insn.addr !79
  %34 = bitcast i64* %30 to i32*, !insn.addr !80
  store i32 5, i32* %34, align 4, !insn.addr !80
  %35 = load i64, i64* %33, align 8, !insn.addr !81
  %36 = load i64, i64* %16, align 8, !insn.addr !82
  %37 = add i64 %35, 8, !insn.addr !83
  %38 = inttoptr i64 %37 to i64*, !insn.addr !83
  store i64 %36, i64* %38, align 8, !insn.addr !83
  %39 = call i64* @malloc(i32 96), !insn.addr !84
  %40 = ptrtoint i64* %39 to i64, !insn.addr !84
  %41 = add i64 %1, 48, !insn.addr !85
  %42 = inttoptr i64 %41 to i64*, !insn.addr !85
  store i64 %40, i64* %42, align 8, !insn.addr !85
  %43 = bitcast i64* %39 to i32*, !insn.addr !86
  store i32 6, i32* %43, align 4, !insn.addr !86
  %44 = load i64, i64* %42, align 8, !insn.addr !87
  %45 = load i64, i64* %24, align 8, !insn.addr !88
  %46 = add i64 %44, 8, !insn.addr !89
  %47 = inttoptr i64 %46 to i64*, !insn.addr !89
  store i64 %45, i64* %47, align 8, !insn.addr !89
  %48 = call i64* @malloc(i32 96), !insn.addr !90
  %49 = ptrtoint i64* %48 to i64, !insn.addr !90
  %50 = add i64 %1, 56, !insn.addr !91
  %51 = inttoptr i64 %50 to i64*, !insn.addr !91
  store i64 %49, i64* %51, align 8, !insn.addr !91
  %52 = bitcast i64* %48 to i32*, !insn.addr !92
  store i32 7, i32* %52, align 4, !insn.addr !92
  %53 = load i64, i64* %51, align 8, !insn.addr !93
  %54 = add i64 %53, 8, !insn.addr !94
  %55 = inttoptr i64 %54 to i64*, !insn.addr !94
  store i64 %1, i64* %55, align 8, !insn.addr !94
  %56 = call i64 @dfs(i64 %1), !insn.addr !95
  %57 = call i64 @bfs(i64 %1), !insn.addr !96
  ret i64 0, !insn.addr !97

; uselistorder directives
  uselistorder i64 (i64)* @dfs, { 1, 0 }
  uselistorder i64 40, { 2, 0, 1 }
  uselistorder i64 16, { 2, 0, 1 }
  uselistorder i64 0, { 4, 7, 0, 8, 1, 9, 2, 10, 5, 3, 11, 6 }
  uselistorder i64 8, { 4, 5, 6, 7, 8, 9, 10, 0, 1, 2, 3 }
  uselistorder i64* (i32)* @malloc, { 6, 5, 4, 3, 2, 1, 0, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1490:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !98

; uselistorder directives
  uselistorder i32 1, { 1, 13, 10, 14, 6, 11, 7, 5, 4, 3, 2, 15, 8, 0, 12, 9 }
}

declare void @__stack_chk_fail() local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4477}
!26 = !{i64 4506}
!27 = !{i64 4502}
!28 = !{i64 4510}
!29 = !{i64 4513}
!30 = !{i64 4536}
!31 = !{i64 4549}
!32 = !{i64 4555}
!33 = !{i64 4563}
!34 = !{i64 4564}
!35 = !{i64 4569}
!36 = !{i64 4586}
!37 = !{i64 4635}
!38 = !{i64 4654}
!39 = !{i64 4657}
!40 = !{i64 4659}
!41 = !{i64 4688}
!42 = !{i64 4726}
!43 = !{i64 4722}
!44 = !{i64 4730}
!45 = !{i64 4733}
!46 = !{i64 4759}
!47 = !{i64 4761}
!48 = !{i64 4763}
!49 = !{i64 4771}
!50 = !{i64 4804}
!51 = !{i64 4806}
!52 = !{i64 4828}
!53 = !{i64 4830}
!54 = !{i64 4837}
!55 = !{i64 4848}
!56 = !{i64 4857}
!57 = !{i64 4859}
!58 = !{i64 4865}
!59 = !{i64 4883}
!60 = !{i64 4896}
!61 = !{i64 4906}
!62 = !{i64 4919}
!63 = !{i64 4931}
!64 = !{i64 4943}
!65 = !{i64 4953}
!66 = !{i64 4961}
!67 = !{i64 4970}
!68 = !{i64 4982}
!69 = !{i64 4994}
!70 = !{i64 5004}
!71 = !{i64 5012}
!72 = !{i64 5021}
!73 = !{i64 5033}
!74 = !{i64 5045}
!75 = !{i64 5055}
!76 = !{i64 5063}
!77 = !{i64 5067}
!78 = !{i64 5076}
!79 = !{i64 5088}
!80 = !{i64 5100}
!81 = !{i64 5110}
!82 = !{i64 5118}
!83 = !{i64 5122}
!84 = !{i64 5131}
!85 = !{i64 5143}
!86 = !{i64 5155}
!87 = !{i64 5165}
!88 = !{i64 5173}
!89 = !{i64 5177}
!90 = !{i64 5186}
!91 = !{i64 5198}
!92 = !{i64 5210}
!93 = !{i64 5220}
!94 = !{i64 5228}
!95 = !{i64 5239}
!96 = !{i64 5251}
!97 = !{i64 5262}
!98 = !{i64 5276}
