source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [20 x i8] c"secret_password_123\00"
@global_var_2018 = constant [11 x i8] c"MD5 hash: \00"
@global_var_2023 = constant [5 x i8] c"%02x\00"
@global_var_2028 = constant [15 x i8] c"SHA-256 hash: \00"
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

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10d0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 5193, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @md5_final(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11c9:
  %.lcssa.reg2mem = alloca i64, !insn.addr !27
  %storemerge1.reg2mem = alloca i32, !insn.addr !27
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @memset(i64* %arg1, i32 0, i32 16), !insn.addr !28
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !29
  %3 = call i32 @strlen(i8* %2), !insn.addr !29
  %4 = icmp eq i32 %3, 0, !insn.addr !30
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !31
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !31
  br i1 %4, label %dec_label_pc_125d, label %dec_label_pc_11fd, !insn.addr !31

dec_label_pc_11fd:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_11fd
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %5 = srem i32 %storemerge1.reload, 16, !insn.addr !32
  %6 = sext i32 %5 to i64, !insn.addr !33
  %7 = add i64 %6, %0, !insn.addr !34
  %8 = inttoptr i64 %7 to i8*, !insn.addr !35
  %9 = load i8, i8* %8, align 1, !insn.addr !35
  %10 = sext i32 %storemerge1.reload to i64, !insn.addr !36
  %11 = add i64 %10, %arg2, !insn.addr !37
  %12 = inttoptr i64 %11 to i8*, !insn.addr !38
  %13 = load i8, i8* %12, align 1, !insn.addr !38
  %14 = xor i8 %13, %9
  store i8 %14, i8* %8, align 1, !insn.addr !39
  %15 = add nuw i32 %storemerge1.reload, 1, !insn.addr !40
  %16 = call i32 @strlen(i8* %2), !insn.addr !29
  %17 = icmp ult i32 %15, %16, !insn.addr !30
  store i32 %15, i32* %storemerge1.reg2mem, !insn.addr !31
  br i1 %17, label %dec_label_pc_11fd, label %dec_label_pc_1246.dec_label_pc_125d_crit_edge, !insn.addr !31

dec_label_pc_1246.dec_label_pc_125d_crit_edge:    ; preds = %dec_label_pc_11fd
  %phitmp = sext i32 %16 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_125d

dec_label_pc_125d:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_1246.dec_label_pc_125d_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !41

; uselistorder directives
  uselistorder i8* %2, { 1, 0 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_125d, { 1, 0 }
  uselistorder label %dec_label_pc_11fd, { 1, 0 }
}

define i64 @sha256_final(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1265:
  %.lcssa.reg2mem = alloca i64, !insn.addr !42
  %storemerge1.reg2mem = alloca i32, !insn.addr !42
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @memset(i64* %arg1, i32 0, i32 32), !insn.addr !43
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !44
  %3 = call i32 @strlen(i8* %2), !insn.addr !44
  %4 = icmp eq i32 %3, 0, !insn.addr !45
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !46
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !46
  br i1 %4, label %dec_label_pc_12f9, label %dec_label_pc_1299, !insn.addr !46

dec_label_pc_1299:                                ; preds = %dec_label_pc_1265, %dec_label_pc_1299
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %5 = srem i32 %storemerge1.reload, 32, !insn.addr !47
  %6 = sext i32 %5 to i64, !insn.addr !48
  %7 = add i64 %6, %0, !insn.addr !49
  %8 = inttoptr i64 %7 to i8*, !insn.addr !50
  %9 = load i8, i8* %8, align 1, !insn.addr !50
  %10 = sext i32 %storemerge1.reload to i64, !insn.addr !51
  %11 = add i64 %10, %arg2, !insn.addr !52
  %12 = inttoptr i64 %11 to i8*, !insn.addr !53
  %13 = load i8, i8* %12, align 1, !insn.addr !53
  %14 = xor i8 %13, %9
  store i8 %14, i8* %8, align 1, !insn.addr !54
  %15 = add nuw i32 %storemerge1.reload, 1, !insn.addr !55
  %16 = call i32 @strlen(i8* %2), !insn.addr !44
  %17 = icmp ult i32 %15, %16, !insn.addr !45
  store i32 %15, i32* %storemerge1.reg2mem, !insn.addr !46
  br i1 %17, label %dec_label_pc_1299, label %dec_label_pc_12e2.dec_label_pc_12f9_crit_edge, !insn.addr !46

dec_label_pc_12e2.dec_label_pc_12f9_crit_edge:    ; preds = %dec_label_pc_1299
  %phitmp = sext i32 %16 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_12f9

dec_label_pc_12f9:                                ; preds = %dec_label_pc_1265, %dec_label_pc_12e2.dec_label_pc_12f9_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !56

; uselistorder directives
  uselistorder i8* %2, { 1, 0 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @strlen, { 3, 0, 2, 1, 4 }
  uselistorder i32 0, { 0, 2, 4, 1, 3, 5 }
  uselistorder label %dec_label_pc_12f9, { 1, 0 }
  uselistorder label %dec_label_pc_1299, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1301:
  %rax.0.reg2mem = alloca i64, !insn.addr !57
  %indvars.iv.reg2mem = alloca i64, !insn.addr !57
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !58
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %2 = call i64 @md5_final(i64* nonnull %stack_var_-40, i64 ptrtoint ([20 x i8]* @global_var_2004 to i64)), !insn.addr !60
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !61
  %4 = add i64 %0, -32, !insn.addr !62
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1357

dec_label_pc_1357:                                ; preds = %dec_label_pc_1357, %dec_label_pc_1301
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !62
  %6 = inttoptr i64 %5 to i8*, !insn.addr !62
  %7 = load i8, i8* %6, align 1, !insn.addr !62
  %8 = zext i8 %7 to i32, !insn.addr !63
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2023, i64 0, i64 0), i32 %8), !insn.addr !64
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !65
  br i1 %exitcond, label %dec_label_pc_1384, label %dec_label_pc_1357, !insn.addr !65

dec_label_pc_1384:                                ; preds = %dec_label_pc_1357
  %10 = call i32 @putchar(i32 10), !insn.addr !66
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %12 = icmp eq i64 %1, %11, !insn.addr !67
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %12, label %dec_label_pc_13a3, label %dec_label_pc_139e, !insn.addr !68

dec_label_pc_139e:                                ; preds = %dec_label_pc_1384
  call void @__stack_chk_fail(), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_13a3, !insn.addr !69

dec_label_pc_13a3:                                ; preds = %dec_label_pc_139e, %dec_label_pc_1384
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_13a5:
  %rax.0.reg2mem = alloca i64, !insn.addr !71
  %indvars.iv.reg2mem = alloca i64, !insn.addr !71
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !72
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %2 = call i64 @sha256_final(i64* nonnull %stack_var_-56, i64 ptrtoint ([20 x i8]* @global_var_2004 to i64)), !insn.addr !74
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !75
  %4 = add i64 %0, -48, !insn.addr !76
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13fb

dec_label_pc_13fb:                                ; preds = %dec_label_pc_13fb, %dec_label_pc_13a5
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !76
  %6 = inttoptr i64 %5 to i8*, !insn.addr !76
  %7 = load i8, i8* %6, align 1, !insn.addr !76
  %8 = zext i8 %7 to i32, !insn.addr !77
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2023, i64 0, i64 0), i32 %8), !insn.addr !78
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !79
  br i1 %exitcond, label %dec_label_pc_1428, label %dec_label_pc_13fb, !insn.addr !79

dec_label_pc_1428:                                ; preds = %dec_label_pc_13fb
  %10 = call i32 @putchar(i32 10), !insn.addr !80
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !81
  %12 = icmp eq i64 %1, %11, !insn.addr !81
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !82
  br i1 %12, label %dec_label_pc_1447, label %dec_label_pc_1442, !insn.addr !82

dec_label_pc_1442:                                ; preds = %dec_label_pc_1428
  call void @__stack_chk_fail(), !insn.addr !83
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !83
  br label %dec_label_pc_1447, !insn.addr !83

dec_label_pc_1447:                                ; preds = %dec_label_pc_1442, %dec_label_pc_1428
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !84

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 2, 3, 0, 4 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1449:
  %0 = call i64 @function_bad(), !insn.addr !85
  %1 = call i64 @function_good(), !insn.addr !86
  ret i64 0, !insn.addr !87

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 9, 10, 2, 11, 12, 3, 13, 14, 4, 5, 16, 8, 6, 17, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_146c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !88

; uselistorder directives
  uselistorder i32 1, { 1, 12, 11, 3, 2, 14, 13, 5, 4, 16, 7, 6, 17, 9, 8, 0, 15, 10 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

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
!28 = !{i64 4591}
!29 = !{i64 4691}
!30 = !{i64 4696}
!31 = !{i64 4699}
!32 = !{i64 4621}
!33 = !{i64 4625}
!34 = !{i64 4632}
!35 = !{i64 4635}
!36 = !{i64 4643}
!37 = !{i64 4650}
!38 = !{i64 4653}
!39 = !{i64 4672}
!40 = !{i64 4674}
!41 = !{i64 4708}
!42 = !{i64 4709}
!43 = !{i64 4747}
!44 = !{i64 4847}
!45 = !{i64 4852}
!46 = !{i64 4855}
!47 = !{i64 4777}
!48 = !{i64 4781}
!49 = !{i64 4788}
!50 = !{i64 4791}
!51 = !{i64 4799}
!52 = !{i64 4806}
!53 = !{i64 4809}
!54 = !{i64 4828}
!55 = !{i64 4830}
!56 = !{i64 4864}
!57 = !{i64 4865}
!58 = !{i64 4870}
!59 = !{i64 4877}
!60 = !{i64 4917}
!61 = !{i64 4937}
!62 = !{i64 4956}
!63 = !{i64 4964}
!64 = !{i64 4981}
!65 = !{i64 4994}
!66 = !{i64 5001}
!67 = !{i64 5011}
!68 = !{i64 5020}
!69 = !{i64 5022}
!70 = !{i64 5028}
!71 = !{i64 5029}
!72 = !{i64 5034}
!73 = !{i64 5041}
!74 = !{i64 5081}
!75 = !{i64 5101}
!76 = !{i64 5120}
!77 = !{i64 5128}
!78 = !{i64 5145}
!79 = !{i64 5158}
!80 = !{i64 5165}
!81 = !{i64 5175}
!82 = !{i64 5184}
!83 = !{i64 5186}
!84 = !{i64 5192}
!85 = !{i64 5206}
!86 = !{i64 5216}
!87 = !{i64 5227}
!88 = !{i64 5240}
