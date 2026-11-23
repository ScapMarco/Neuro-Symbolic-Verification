source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i8] c"test\00"
@global_var_2009 = constant [13 x i8] c"MD5 result: \00"
@global_var_2016 = constant [5 x i8] c"%02x\00"
@global_var_201b = constant [16 x i8] c"SHA256 result: \00"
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

define i32 @function_1090(i32 %c) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10c0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10d0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 5535, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @md5(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !27
  %0 = call i64* @memset(i64* %arg2, i32 0, i32 16), !insn.addr !28
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !29
  %2 = call i32 @strcmp(i8* %1, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !29
  %3 = sext i32 %2 to i64, !insn.addr !29
  %4 = icmp eq i32 %2, 0, !insn.addr !30
  %5 = icmp eq i1 %4, false, !insn.addr !31
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %5, label %dec_label_pc_12bd, label %dec_label_pc_1211, !insn.addr !31

dec_label_pc_1211:                                ; preds = %dec_label_pc_11c9
  %6 = ptrtoint i64* %arg2 to i64
  %7 = bitcast i64* %arg2 to i8*, !insn.addr !32
  store i8 9, i8* %7, align 1, !insn.addr !32
  %8 = add i64 %6, 1, !insn.addr !33
  %9 = inttoptr i64 %8 to i8*, !insn.addr !34
  store i8 0, i8* %9, align 1, !insn.addr !34
  %10 = add i64 %6, 2, !insn.addr !35
  %11 = inttoptr i64 %10 to i8*, !insn.addr !36
  store i8 0, i8* %11, align 1, !insn.addr !36
  %12 = add i64 %6, 3, !insn.addr !37
  %13 = inttoptr i64 %12 to i8*, !insn.addr !38
  store i8 0, i8* %13, align 1, !insn.addr !38
  %14 = add i64 %6, 4, !insn.addr !39
  %15 = inttoptr i64 %14 to i8*, !insn.addr !40
  store i8 0, i8* %15, align 1, !insn.addr !40
  %16 = add i64 %6, 5, !insn.addr !41
  %17 = inttoptr i64 %16 to i8*, !insn.addr !42
  store i8 0, i8* %17, align 1, !insn.addr !42
  %18 = add i64 %6, 6, !insn.addr !43
  %19 = inttoptr i64 %18 to i8*, !insn.addr !44
  store i8 0, i8* %19, align 1, !insn.addr !44
  %20 = add i64 %6, 7, !insn.addr !45
  %21 = inttoptr i64 %20 to i8*, !insn.addr !46
  store i8 0, i8* %21, align 1, !insn.addr !46
  %22 = add i64 %6, 8, !insn.addr !47
  %23 = inttoptr i64 %22 to i8*, !insn.addr !48
  store i8 0, i8* %23, align 1, !insn.addr !48
  %24 = add i64 %6, 9, !insn.addr !49
  %25 = inttoptr i64 %24 to i8*, !insn.addr !50
  store i8 0, i8* %25, align 1, !insn.addr !50
  %26 = add i64 %6, 10, !insn.addr !51
  %27 = inttoptr i64 %26 to i8*, !insn.addr !52
  store i8 0, i8* %27, align 1, !insn.addr !52
  %28 = add i64 %6, 11, !insn.addr !53
  %29 = inttoptr i64 %28 to i8*, !insn.addr !54
  store i8 0, i8* %29, align 1, !insn.addr !54
  %30 = add i64 %6, 12, !insn.addr !55
  %31 = inttoptr i64 %30 to i8*, !insn.addr !56
  store i8 0, i8* %31, align 1, !insn.addr !56
  %32 = add i64 %6, 13, !insn.addr !57
  %33 = inttoptr i64 %32 to i8*, !insn.addr !58
  store i8 0, i8* %33, align 1, !insn.addr !58
  %34 = add i64 %6, 14, !insn.addr !59
  %35 = inttoptr i64 %34 to i8*, !insn.addr !60
  store i8 0, i8* %35, align 1, !insn.addr !60
  %36 = add i64 %6, 15, !insn.addr !61
  %37 = inttoptr i64 %36 to i8*, !insn.addr !62
  store i8 0, i8* %37, align 1, !insn.addr !62
  store i64 %36, i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_12bd, !insn.addr !62

dec_label_pc_12bd:                                ; preds = %dec_label_pc_1211, %dec_label_pc_11c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %arg2, { 0, 2, 1 }
}

define i64 @sha256(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_12c0:
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %0 = call i64* @memset(i64* %arg2, i32 0, i32 32), !insn.addr !65
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !66
  %2 = call i32 @strcmp(i8* %1, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !66
  %3 = sext i32 %2 to i64, !insn.addr !66
  %4 = icmp eq i32 %2, 0, !insn.addr !67
  %5 = icmp eq i1 %4, false, !insn.addr !68
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %5, label %dec_label_pc_1464, label %dec_label_pc_1308, !insn.addr !68

dec_label_pc_1308:                                ; preds = %dec_label_pc_12c0
  %6 = ptrtoint i64* %arg2 to i64
  %7 = bitcast i64* %arg2 to i8*, !insn.addr !69
  store i8 9, i8* %7, align 1, !insn.addr !69
  %8 = add i64 %6, 1, !insn.addr !70
  %9 = inttoptr i64 %8 to i8*, !insn.addr !71
  store i8 0, i8* %9, align 1, !insn.addr !71
  %10 = add i64 %6, 2, !insn.addr !72
  %11 = inttoptr i64 %10 to i8*, !insn.addr !73
  store i8 0, i8* %11, align 1, !insn.addr !73
  %12 = add i64 %6, 3, !insn.addr !74
  %13 = inttoptr i64 %12 to i8*, !insn.addr !75
  store i8 0, i8* %13, align 1, !insn.addr !75
  %14 = add i64 %6, 4, !insn.addr !76
  %15 = inttoptr i64 %14 to i8*, !insn.addr !77
  store i8 0, i8* %15, align 1, !insn.addr !77
  %16 = add i64 %6, 5, !insn.addr !78
  %17 = inttoptr i64 %16 to i8*, !insn.addr !79
  store i8 0, i8* %17, align 1, !insn.addr !79
  %18 = add i64 %6, 6, !insn.addr !80
  %19 = inttoptr i64 %18 to i8*, !insn.addr !81
  store i8 0, i8* %19, align 1, !insn.addr !81
  %20 = add i64 %6, 7, !insn.addr !82
  %21 = inttoptr i64 %20 to i8*, !insn.addr !83
  store i8 0, i8* %21, align 1, !insn.addr !83
  %22 = add i64 %6, 8, !insn.addr !84
  %23 = inttoptr i64 %22 to i8*, !insn.addr !85
  store i8 0, i8* %23, align 1, !insn.addr !85
  %24 = add i64 %6, 9, !insn.addr !86
  %25 = inttoptr i64 %24 to i8*, !insn.addr !87
  store i8 0, i8* %25, align 1, !insn.addr !87
  %26 = add i64 %6, 10, !insn.addr !88
  %27 = inttoptr i64 %26 to i8*, !insn.addr !89
  store i8 0, i8* %27, align 1, !insn.addr !89
  %28 = add i64 %6, 11, !insn.addr !90
  %29 = inttoptr i64 %28 to i8*, !insn.addr !91
  store i8 0, i8* %29, align 1, !insn.addr !91
  %30 = add i64 %6, 12, !insn.addr !92
  %31 = inttoptr i64 %30 to i8*, !insn.addr !93
  store i8 0, i8* %31, align 1, !insn.addr !93
  %32 = add i64 %6, 13, !insn.addr !94
  %33 = inttoptr i64 %32 to i8*, !insn.addr !95
  store i8 0, i8* %33, align 1, !insn.addr !95
  %34 = add i64 %6, 14, !insn.addr !96
  %35 = inttoptr i64 %34 to i8*, !insn.addr !97
  store i8 0, i8* %35, align 1, !insn.addr !97
  %36 = add i64 %6, 15, !insn.addr !98
  %37 = inttoptr i64 %36 to i8*, !insn.addr !99
  store i8 0, i8* %37, align 1, !insn.addr !99
  %38 = add i64 %6, 16, !insn.addr !100
  %39 = inttoptr i64 %38 to i8*, !insn.addr !101
  store i8 0, i8* %39, align 1, !insn.addr !101
  %40 = add i64 %6, 17, !insn.addr !102
  %41 = inttoptr i64 %40 to i8*, !insn.addr !103
  store i8 0, i8* %41, align 1, !insn.addr !103
  %42 = add i64 %6, 18, !insn.addr !104
  %43 = inttoptr i64 %42 to i8*, !insn.addr !105
  store i8 0, i8* %43, align 1, !insn.addr !105
  %44 = add i64 %6, 19, !insn.addr !106
  %45 = inttoptr i64 %44 to i8*, !insn.addr !107
  store i8 0, i8* %45, align 1, !insn.addr !107
  %46 = add i64 %6, 20, !insn.addr !108
  %47 = inttoptr i64 %46 to i8*, !insn.addr !109
  store i8 0, i8* %47, align 1, !insn.addr !109
  %48 = add i64 %6, 21, !insn.addr !110
  %49 = inttoptr i64 %48 to i8*, !insn.addr !111
  store i8 0, i8* %49, align 1, !insn.addr !111
  %50 = add i64 %6, 22, !insn.addr !112
  %51 = inttoptr i64 %50 to i8*, !insn.addr !113
  store i8 0, i8* %51, align 1, !insn.addr !113
  %52 = add i64 %6, 23, !insn.addr !114
  %53 = inttoptr i64 %52 to i8*, !insn.addr !115
  store i8 0, i8* %53, align 1, !insn.addr !115
  %54 = add i64 %6, 24, !insn.addr !116
  %55 = inttoptr i64 %54 to i8*, !insn.addr !117
  store i8 0, i8* %55, align 1, !insn.addr !117
  %56 = add i64 %6, 25, !insn.addr !118
  %57 = inttoptr i64 %56 to i8*, !insn.addr !119
  store i8 0, i8* %57, align 1, !insn.addr !119
  %58 = add i64 %6, 26, !insn.addr !120
  %59 = inttoptr i64 %58 to i8*, !insn.addr !121
  store i8 0, i8* %59, align 1, !insn.addr !121
  %60 = add i64 %6, 27, !insn.addr !122
  %61 = inttoptr i64 %60 to i8*, !insn.addr !123
  store i8 0, i8* %61, align 1, !insn.addr !123
  %62 = add i64 %6, 28, !insn.addr !124
  %63 = inttoptr i64 %62 to i8*, !insn.addr !125
  store i8 0, i8* %63, align 1, !insn.addr !125
  %64 = add i64 %6, 29, !insn.addr !126
  %65 = inttoptr i64 %64 to i8*, !insn.addr !127
  store i8 0, i8* %65, align 1, !insn.addr !127
  %66 = add i64 %6, 30, !insn.addr !128
  %67 = inttoptr i64 %66 to i8*, !insn.addr !129
  store i8 0, i8* %67, align 1, !insn.addr !129
  %68 = add i64 %6, 31, !insn.addr !130
  %69 = inttoptr i64 %68 to i8*, !insn.addr !131
  store i8 0, i8* %69, align 1, !insn.addr !131
  store i64 %68, i64* %rax.0.reg2mem, !insn.addr !131
  br label %dec_label_pc_1464, !insn.addr !131

dec_label_pc_1464:                                ; preds = %dec_label_pc_1308, %dec_label_pc_12c0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !132

; uselistorder directives
  uselistorder i32 (i8*, i8*)* @strcmp, { 1, 0, 2 }
  uselistorder i32 0, { 2, 0, 3, 1 }
  uselistorder i64* %arg2, { 0, 2, 1 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1467:
  %rax.0.reg2mem = alloca i64, !insn.addr !133
  %indvars.iv.reg2mem = alloca i64, !insn.addr !133
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !134
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !135
  %2 = call i64 @md5(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64), i64* nonnull %stack_var_-40), !insn.addr !136
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2009, i64 0, i64 0)), !insn.addr !137
  %4 = add i64 %0, -32, !insn.addr !138
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14b5

dec_label_pc_14b5:                                ; preds = %dec_label_pc_14b5, %dec_label_pc_1467
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !138
  %6 = inttoptr i64 %5 to i8*, !insn.addr !138
  %7 = load i8, i8* %6, align 1, !insn.addr !138
  %8 = zext i8 %7 to i32, !insn.addr !139
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2016, i64 0, i64 0), i32 %8), !insn.addr !140
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !141
  br i1 %exitcond, label %dec_label_pc_14e2, label %dec_label_pc_14b5, !insn.addr !141

dec_label_pc_14e2:                                ; preds = %dec_label_pc_14b5
  %10 = call i32 @putchar(i32 10), !insn.addr !142
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !143
  %12 = icmp eq i64 %1, %11, !insn.addr !143
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !144
  br i1 %12, label %dec_label_pc_1501, label %dec_label_pc_14fc, !insn.addr !144

dec_label_pc_14fc:                                ; preds = %dec_label_pc_14e2
  call void @__stack_chk_fail(), !insn.addr !145
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !145
  br label %dec_label_pc_1501, !insn.addr !145

dec_label_pc_1501:                                ; preds = %dec_label_pc_14fc, %dec_label_pc_14e2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !146

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1503:
  %rax.0.reg2mem = alloca i64, !insn.addr !147
  %indvars.iv.reg2mem = alloca i64, !insn.addr !147
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !148
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !149
  %2 = call i64 @sha256(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64), i64* nonnull %stack_var_-56), !insn.addr !150
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_201b, i64 0, i64 0)), !insn.addr !151
  %4 = add i64 %0, -48, !insn.addr !152
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1551

dec_label_pc_1551:                                ; preds = %dec_label_pc_1551, %dec_label_pc_1503
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !152
  %6 = inttoptr i64 %5 to i8*, !insn.addr !152
  %7 = load i8, i8* %6, align 1, !insn.addr !152
  %8 = zext i8 %7 to i32, !insn.addr !153
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2016, i64 0, i64 0), i32 %8), !insn.addr !154
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !155
  br i1 %exitcond, label %dec_label_pc_157e, label %dec_label_pc_1551, !insn.addr !155

dec_label_pc_157e:                                ; preds = %dec_label_pc_1551
  %10 = call i32 @putchar(i32 10), !insn.addr !156
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !157
  %12 = icmp eq i64 %1, %11, !insn.addr !157
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !158
  br i1 %12, label %dec_label_pc_159d, label %dec_label_pc_1598, !insn.addr !158

dec_label_pc_1598:                                ; preds = %dec_label_pc_157e
  call void @__stack_chk_fail(), !insn.addr !159
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !159
  br label %dec_label_pc_159d, !insn.addr !159

dec_label_pc_159d:                                ; preds = %dec_label_pc_1598, %dec_label_pc_157e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !160

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 3, 1, 0, 4 }
  uselistorder [5 x i8]* @global_var_2004, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_159f:
  %0 = call i64 @function_bad(), !insn.addr !161
  %1 = call i64 @function_good(), !insn.addr !162
  ret i64 0, !insn.addr !163

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 7, 8, 2, 9, 10, 3, 11, 12, 13, 14, 16, 6, 4, 17, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !164

; uselistorder directives
  uselistorder i32 1, { 1, 10, 9, 3, 2, 12, 11, 5, 4, 6, 7, 0, 13, 8 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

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
!28 = !{i64 4590}
!29 = !{i64 4612}
!30 = !{i64 4617}
!31 = !{i64 4619}
!32 = !{i64 4629}
!33 = !{i64 4636}
!34 = !{i64 4640}
!35 = !{i64 4647}
!36 = !{i64 4651}
!37 = !{i64 4658}
!38 = !{i64 4662}
!39 = !{i64 4669}
!40 = !{i64 4673}
!41 = !{i64 4680}
!42 = !{i64 4684}
!43 = !{i64 4691}
!44 = !{i64 4695}
!45 = !{i64 4702}
!46 = !{i64 4706}
!47 = !{i64 4713}
!48 = !{i64 4717}
!49 = !{i64 4724}
!50 = !{i64 4728}
!51 = !{i64 4735}
!52 = !{i64 4739}
!53 = !{i64 4746}
!54 = !{i64 4750}
!55 = !{i64 4757}
!56 = !{i64 4761}
!57 = !{i64 4768}
!58 = !{i64 4772}
!59 = !{i64 4779}
!60 = !{i64 4783}
!61 = !{i64 4790}
!62 = !{i64 4794}
!63 = !{i64 4799}
!64 = !{i64 4800}
!65 = !{i64 4837}
!66 = !{i64 4859}
!67 = !{i64 4864}
!68 = !{i64 4866}
!69 = !{i64 4876}
!70 = !{i64 4883}
!71 = !{i64 4887}
!72 = !{i64 4894}
!73 = !{i64 4898}
!74 = !{i64 4905}
!75 = !{i64 4909}
!76 = !{i64 4916}
!77 = !{i64 4920}
!78 = !{i64 4927}
!79 = !{i64 4931}
!80 = !{i64 4938}
!81 = !{i64 4942}
!82 = !{i64 4949}
!83 = !{i64 4953}
!84 = !{i64 4960}
!85 = !{i64 4964}
!86 = !{i64 4971}
!87 = !{i64 4975}
!88 = !{i64 4982}
!89 = !{i64 4986}
!90 = !{i64 4993}
!91 = !{i64 4997}
!92 = !{i64 5004}
!93 = !{i64 5008}
!94 = !{i64 5015}
!95 = !{i64 5019}
!96 = !{i64 5026}
!97 = !{i64 5030}
!98 = !{i64 5037}
!99 = !{i64 5041}
!100 = !{i64 5048}
!101 = !{i64 5052}
!102 = !{i64 5059}
!103 = !{i64 5063}
!104 = !{i64 5070}
!105 = !{i64 5074}
!106 = !{i64 5081}
!107 = !{i64 5085}
!108 = !{i64 5092}
!109 = !{i64 5096}
!110 = !{i64 5103}
!111 = !{i64 5107}
!112 = !{i64 5114}
!113 = !{i64 5118}
!114 = !{i64 5125}
!115 = !{i64 5129}
!116 = !{i64 5136}
!117 = !{i64 5140}
!118 = !{i64 5147}
!119 = !{i64 5151}
!120 = !{i64 5158}
!121 = !{i64 5162}
!122 = !{i64 5169}
!123 = !{i64 5173}
!124 = !{i64 5180}
!125 = !{i64 5184}
!126 = !{i64 5191}
!127 = !{i64 5195}
!128 = !{i64 5202}
!129 = !{i64 5206}
!130 = !{i64 5213}
!131 = !{i64 5217}
!132 = !{i64 5222}
!133 = !{i64 5223}
!134 = !{i64 5228}
!135 = !{i64 5235}
!136 = !{i64 5267}
!137 = !{i64 5287}
!138 = !{i64 5306}
!139 = !{i64 5314}
!140 = !{i64 5331}
!141 = !{i64 5344}
!142 = !{i64 5351}
!143 = !{i64 5361}
!144 = !{i64 5370}
!145 = !{i64 5372}
!146 = !{i64 5378}
!147 = !{i64 5379}
!148 = !{i64 5384}
!149 = !{i64 5391}
!150 = !{i64 5423}
!151 = !{i64 5443}
!152 = !{i64 5462}
!153 = !{i64 5470}
!154 = !{i64 5487}
!155 = !{i64 5500}
!156 = !{i64 5507}
!157 = !{i64 5517}
!158 = !{i64 5526}
!159 = !{i64 5528}
!160 = !{i64 5534}
!161 = !{i64 5548}
!162 = !{i64 5558}
!163 = !{i64 5569}
!164 = !{i64 5584}
