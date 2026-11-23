source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [13 x i8] c"/dev/urandom\00"
@global_var_2011 = constant [15 x i8] c"Bad token: %s\0A\00"
@global_var_2020 = constant [16 x i8] c"Good token: %s\0A\00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i32 %fd) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @rand(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5263, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @random() local_unnamed_addr {
dec_label_pc_11e9:
  %0 = call i32 @rand(), !insn.addr !28
  %1 = sext i32 %0 to i64, !insn.addr !29
  ret i64 %1, !insn.addr !30
}

define i64 @generate_session_token_bad(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11fa:
  %storemerge3.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem = alloca i64, !insn.addr !31
  %0 = ptrtoint i64* %arg1 to i64
  %1 = add i64 %arg2, 4294967295, !insn.addr !32
  %2 = and i64 %1, 4294967295, !insn.addr !32
  %3 = icmp eq i64 %2, 0, !insn.addr !33
  store i64 0, i64* %.reg2mem, !insn.addr !33
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !33
  br i1 %3, label %dec_label_pc_127a, label %dec_label_pc_1216, !insn.addr !33

dec_label_pc_1216:                                ; preds = %dec_label_pc_11fa, %dec_label_pc_1216
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %4 = call i64 @random(), !insn.addr !34
  %5 = ashr i64 %4, 63
  %6 = and i64 %5, 230
  %7 = add i64 %6, %4, !insn.addr !35
  %8 = trunc i64 %7 to i8
  %9 = add i8 %8, 65, !insn.addr !36
  %10 = add i64 %.reload, %0, !insn.addr !37
  %11 = inttoptr i64 %10 to i8*, !insn.addr !38
  store i8 %9, i8* %11, align 1, !insn.addr !38
  %12 = add i32 %storemerge3.reload, 1, !insn.addr !39
  %13 = sext i32 %12 to i64, !insn.addr !33
  %14 = icmp sgt i64 %2, %13, !insn.addr !33
  store i64 %13, i64* %.reg2mem, !insn.addr !33
  store i32 %12, i32* %storemerge3.reg2mem, !insn.addr !33
  br i1 %14, label %dec_label_pc_1216, label %dec_label_pc_127a, !insn.addr !33

dec_label_pc_127a:                                ; preds = %dec_label_pc_1216, %dec_label_pc_11fa
  %sext = mul i64 %arg2, 4294967296
  %15 = ashr exact i64 %sext, 32, !insn.addr !40
  %16 = add i64 %0, -1, !insn.addr !41
  %17 = add i64 %16, %15, !insn.addr !42
  %18 = inttoptr i64 %17 to i8*, !insn.addr !43
  store i8 0, i8* %18, align 1, !insn.addr !43
  ret i64 %17, !insn.addr !44

; uselistorder directives
  uselistorder i64 %17, { 1, 0 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder i64 %2, { 1, 0 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1216, { 1, 0 }
}

define i64 @generate_session_token_good(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1290:
  %storemerge35.reg2mem = alloca i32, !insn.addr !45
  %.reg2mem8 = alloca i64, !insn.addr !45
  %storemerge6.reg2mem = alloca i32, !insn.addr !45
  %.reg2mem = alloca i64, !insn.addr !45
  %0 = ptrtoint i64* %arg1 to i64
  %sext = mul i64 %arg2, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !46
  %2 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !47
  %3 = icmp eq i32 %2, -1, !insn.addr !48
  br i1 %3, label %dec_label_pc_13b2.preheader, label %dec_label_pc_12c9, !insn.addr !49

dec_label_pc_13b2.preheader:                      ; preds = %dec_label_pc_1290
  %4 = add nsw i64 %1, 4294967295, !insn.addr !50
  %5 = and i64 %4, 4294967295, !insn.addr !50
  %6 = icmp eq i64 %5, 0, !insn.addr !51
  store i64 0, i64* %.reg2mem8, !insn.addr !51
  store i32 0, i32* %storemerge35.reg2mem, !insn.addr !51
  br i1 %6, label %dec_label_pc_13bd, label %dec_label_pc_1359, !insn.addr !51

dec_label_pc_12c9:                                ; preds = %dec_label_pc_1290
  %7 = trunc i64 %1 to i32, !insn.addr !52
  %8 = add i32 %7, -1, !insn.addr !53
  %9 = call i32 @read(i32 %2, i64* %arg1, i32 %8), !insn.addr !54
  %10 = call i32 @close(i32 %2), !insn.addr !55
  %11 = add nsw i64 %1, 4294967295, !insn.addr !56
  %12 = and i64 %11, 4294967295, !insn.addr !56
  %13 = icmp eq i64 %12, 0, !insn.addr !57
  store i64 0, i64* %.reg2mem, !insn.addr !57
  store i32 0, i32* %storemerge6.reg2mem, !insn.addr !57
  br i1 %13, label %dec_label_pc_13bd, label %dec_label_pc_12f6, !insn.addr !57

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12c9, %dec_label_pc_12f6
  %storemerge6.reload = load i32, i32* %storemerge6.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %14 = add i64 %.reload, %0, !insn.addr !58
  %15 = inttoptr i64 %14 to i8*, !insn.addr !59
  %16 = load i8, i8* %15, align 1, !insn.addr !59
  %17 = sext i8 %16 to i64, !insn.addr !60
  %18 = mul nsw i64 %17, 79, !insn.addr !60
  %19 = udiv i64 %18, 256, !insn.addr !61
  %20 = trunc i64 %19 to i8, !insn.addr !62
  %21 = ashr i8 %20, 3, !insn.addr !62
  %22 = ashr i8 %16, 7, !insn.addr !63
  %23 = sub nsw i8 %21, %22, !insn.addr !64
  %24 = mul i8 %23, -26
  %25 = add i8 %16, 65, !insn.addr !65
  %26 = add i8 %25, %24
  store i8 %26, i8* %15, align 1, !insn.addr !66
  %27 = add i32 %storemerge6.reload, 1, !insn.addr !67
  %28 = sext i32 %27 to i64, !insn.addr !57
  %29 = icmp sgt i64 %12, %28, !insn.addr !57
  store i64 %28, i64* %.reg2mem, !insn.addr !57
  store i32 %27, i32* %storemerge6.reg2mem, !insn.addr !57
  br i1 %29, label %dec_label_pc_12f6, label %dec_label_pc_13bd, !insn.addr !57

dec_label_pc_1359:                                ; preds = %dec_label_pc_13b2.preheader, %dec_label_pc_1359
  %storemerge35.reload = load i32, i32* %storemerge35.reg2mem
  %.reload9 = load i64, i64* %.reg2mem8
  %30 = call i64 @random(), !insn.addr !68
  %31 = ashr i64 %30, 63
  %32 = and i64 %31, 230
  %33 = add i64 %32, %30, !insn.addr !69
  %34 = trunc i64 %33 to i8
  %35 = add i8 %34, 65, !insn.addr !70
  %36 = add i64 %.reload9, %0, !insn.addr !71
  %37 = inttoptr i64 %36 to i8*, !insn.addr !72
  store i8 %35, i8* %37, align 1, !insn.addr !72
  %38 = add i32 %storemerge35.reload, 1, !insn.addr !73
  %39 = sext i32 %38 to i64, !insn.addr !51
  %40 = icmp sgt i64 %5, %39, !insn.addr !51
  store i64 %39, i64* %.reg2mem8, !insn.addr !51
  store i32 %38, i32* %storemerge35.reg2mem, !insn.addr !51
  br i1 %40, label %dec_label_pc_1359, label %dec_label_pc_13bd, !insn.addr !51

dec_label_pc_13bd:                                ; preds = %dec_label_pc_12f6, %dec_label_pc_1359, %dec_label_pc_12c9, %dec_label_pc_13b2.preheader
  %41 = add i64 %0, -1, !insn.addr !74
  %42 = add i64 %41, %1, !insn.addr !75
  %43 = inttoptr i64 %42 to i8*, !insn.addr !76
  store i8 0, i8* %43, align 1, !insn.addr !76
  ret i64 %42, !insn.addr !77

; uselistorder directives
  uselistorder i64 %42, { 1, 0 }
  uselistorder i64 %30, { 1, 0 }
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder i32 %2, { 1, 0, 2 }
  uselistorder i64 %0, { 2, 0, 1 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge6.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem8, { 2, 0, 1 }
  uselistorder i32* %storemerge35.reg2mem, { 2, 0, 1 }
  uselistorder i64 ()* @random, { 1, 0 }
  uselistorder i8 65, { 1, 0, 2 }
  uselistorder i64 4294967295, { 2, 3, 0, 1, 4, 5 }
  uselistorder i32 0, { 1, 0, 3, 2 }
  uselistorder label %dec_label_pc_13bd, { 1, 0, 2, 3 }
  uselistorder label %dec_label_pc_1359, { 1, 0 }
  uselistorder label %dec_label_pc_12f6, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_13d3:
  %rax.0.reg2mem = alloca i64, !insn.addr !78
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !79
  %1 = call i64 @generate_session_token_bad(i64* nonnull %stack_var_-56, i64 33), !insn.addr !80
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2011, i64 0, i64 0), i64* nonnull %stack_var_-56), !insn.addr !81
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !82
  %4 = icmp eq i64 %0, %3, !insn.addr !82
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !83
  br i1 %4, label %dec_label_pc_142f, label %dec_label_pc_142a, !insn.addr !83

dec_label_pc_142a:                                ; preds = %dec_label_pc_13d3
  call void @__stack_chk_fail(), !insn.addr !84
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_142f, !insn.addr !84

dec_label_pc_142f:                                ; preds = %dec_label_pc_142a, %dec_label_pc_13d3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !85
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1431:
  %rax.0.reg2mem = alloca i64, !insn.addr !86
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !87
  %1 = call i64 @generate_session_token_good(i64* nonnull %stack_var_-56, i64 33), !insn.addr !88
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-56), !insn.addr !89
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !90
  %4 = icmp eq i64 %0, %3, !insn.addr !90
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !91
  br i1 %4, label %dec_label_pc_148d, label %dec_label_pc_1488, !insn.addr !91

dec_label_pc_1488:                                ; preds = %dec_label_pc_1431
  call void @__stack_chk_fail(), !insn.addr !92
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !92
  br label %dec_label_pc_148d, !insn.addr !92

dec_label_pc_148d:                                ; preds = %dec_label_pc_1488, %dec_label_pc_1431
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !93

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_148f:
  %0 = call i64 @function_bad(), !insn.addr !94
  %1 = call i64 @function_good(), !insn.addr !95
  ret i64 0, !insn.addr !96

; uselistorder directives
  uselistorder i64 0, { 6, 0, 11, 12, 1, 13, 14, 3, 9, 2, 8, 15, 16, 4, 10, 18, 7, 5, 19, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !97

; uselistorder directives
  uselistorder i32 1, { 1, 11, 2, 12, 3, 14, 15, 7, 6, 5, 4, 16, 9, 8, 0, 13, 10 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4593}
!29 = !{i64 4598}
!30 = !{i64 4601}
!31 = !{i64 4602}
!32 = !{i64 4722}
!33 = !{i64 4728}
!34 = !{i64 4630}
!35 = !{i64 4687}
!36 = !{i64 4695}
!37 = !{i64 4708}
!38 = !{i64 4713}
!39 = !{i64 4715}
!40 = !{i64 4733}
!41 = !{i64 4735}
!42 = !{i64 4743}
!43 = !{i64 4746}
!44 = !{i64 4751}
!45 = !{i64 4752}
!46 = !{i64 4768}
!47 = !{i64 4791}
!48 = !{i64 4799}
!49 = !{i64 4803}
!50 = !{i64 5045}
!51 = !{i64 5051}
!52 = !{i64 4809}
!53 = !{i64 4812}
!54 = !{i64 4830}
!55 = !{i64 4840}
!56 = !{i64 4934}
!57 = !{i64 4940}
!58 = !{i64 4864}
!59 = !{i64 4867}
!60 = !{i64 4877}
!61 = !{i64 4879}
!62 = !{i64 4883}
!63 = !{i64 4888}
!64 = !{i64 4891}
!65 = !{i64 4905}
!66 = !{i64 4925}
!67 = !{i64 4927}
!68 = !{i64 4953}
!69 = !{i64 5010}
!70 = !{i64 5018}
!71 = !{i64 5031}
!72 = !{i64 5036}
!73 = !{i64 5038}
!74 = !{i64 5058}
!75 = !{i64 5066}
!76 = !{i64 5069}
!77 = !{i64 5074}
!78 = !{i64 5075}
!79 = !{i64 5087}
!80 = !{i64 5114}
!81 = !{i64 5141}
!82 = !{i64 5151}
!83 = !{i64 5160}
!84 = !{i64 5162}
!85 = !{i64 5168}
!86 = !{i64 5169}
!87 = !{i64 5181}
!88 = !{i64 5208}
!89 = !{i64 5235}
!90 = !{i64 5245}
!91 = !{i64 5254}
!92 = !{i64 5256}
!93 = !{i64 5262}
!94 = !{i64 5276}
!95 = !{i64 5286}
!96 = !{i64 5297}
!97 = !{i64 5312}
