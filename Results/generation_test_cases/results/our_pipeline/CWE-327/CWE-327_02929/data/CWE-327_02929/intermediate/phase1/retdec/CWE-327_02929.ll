source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [11 x i8] c"MD5 hash: \00"
@global_var_200f = constant [5 x i8] c"%02x\00"
@global_var_2014 = constant [15 x i8] c"SHA-256 hash: \00"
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
  %3 = call i32 @__libc_start_main(i64 5137, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @md5(i32* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11c9:
  %.lcssa.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv.reg2mem = alloca i64, !insn.addr !27
  %0 = call i64* @memset(i64* %arg2, i32 0, i32 16), !insn.addr !28
  %1 = bitcast i32* %arg1 to i8*
  %2 = call i32 @strlen(i8* %1), !insn.addr !29
  %3 = icmp eq i32 %2, 0, !insn.addr !30
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !31
  br i1 %3, label %dec_label_pc_123f, label %dec_label_pc_11fd.lr.ph, !insn.addr !31

dec_label_pc_11fd.lr.ph:                          ; preds = %dec_label_pc_11c9
  %4 = ptrtoint i64* %arg2 to i64
  %5 = ptrtoint i32* %arg1 to i64, !insn.addr !32
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11fd

dec_label_pc_11fd:                                ; preds = %dec_label_pc_11fd.lr.ph, %dec_label_pc_11fd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = add i64 %indvars.iv.reload, %5, !insn.addr !33
  %7 = inttoptr i64 %6 to i8*, !insn.addr !34
  %8 = load i8, i8* %7, align 1, !insn.addr !34
  %9 = add i64 %indvars.iv.reload, %4, !insn.addr !35
  %10 = inttoptr i64 %9 to i8*, !insn.addr !36
  store i8 %8, i8* %10, align 1, !insn.addr !36
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %11 = call i32 @strlen(i8* %1), !insn.addr !29
  %12 = zext i32 %11 to i64
  %13 = icmp ult i64 %indvars.iv.next, %12, !insn.addr !30
  %14 = icmp ult i64 %indvars.iv.next, 16, !insn.addr !37
  %or.cond = icmp eq i1 %14, %13
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !31
  br i1 %or.cond, label %dec_label_pc_11fd, label %dec_label_pc_1222.dec_label_pc_123f_crit_edge, !insn.addr !31

dec_label_pc_1222.dec_label_pc_123f_crit_edge:    ; preds = %dec_label_pc_11fd
  %phitmp = sext i32 %11 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_123f

dec_label_pc_123f:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_1222.dec_label_pc_123f_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !38

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 2, 1 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i8* %1, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64* %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_123f, { 1, 0 }
  uselistorder label %dec_label_pc_11fd, { 1, 0 }
}

define i64 @sha256(i32* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1246:
  %.lcssa.reg2mem = alloca i64, !insn.addr !39
  %indvars.iv.reg2mem = alloca i64, !insn.addr !39
  %0 = call i64* @memset(i64* %arg2, i32 0, i32 32), !insn.addr !40
  %1 = bitcast i32* %arg1 to i8*
  %2 = call i32 @strlen(i8* %1), !insn.addr !41
  %3 = icmp eq i32 %2, 0, !insn.addr !42
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !43
  br i1 %3, label %dec_label_pc_12bc, label %dec_label_pc_127a.lr.ph, !insn.addr !43

dec_label_pc_127a.lr.ph:                          ; preds = %dec_label_pc_1246
  %4 = ptrtoint i64* %arg2 to i64
  %5 = ptrtoint i32* %arg1 to i64, !insn.addr !44
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_127a

dec_label_pc_127a:                                ; preds = %dec_label_pc_127a.lr.ph, %dec_label_pc_127a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = add i64 %indvars.iv.reload, %5, !insn.addr !45
  %7 = inttoptr i64 %6 to i8*, !insn.addr !46
  %8 = load i8, i8* %7, align 1, !insn.addr !46
  %9 = add i64 %indvars.iv.reload, %4, !insn.addr !47
  %10 = inttoptr i64 %9 to i8*, !insn.addr !48
  store i8 %8, i8* %10, align 1, !insn.addr !48
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %11 = call i32 @strlen(i8* %1), !insn.addr !41
  %12 = zext i32 %11 to i64
  %13 = icmp ult i64 %indvars.iv.next, %12, !insn.addr !42
  %14 = icmp ult i64 %indvars.iv.next, 32, !insn.addr !49
  %or.cond = icmp eq i1 %14, %13
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !43
  br i1 %or.cond, label %dec_label_pc_127a, label %dec_label_pc_129f.dec_label_pc_12bc_crit_edge, !insn.addr !43

dec_label_pc_129f.dec_label_pc_12bc_crit_edge:    ; preds = %dec_label_pc_127a
  %phitmp = sext i32 %11 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_12bc

dec_label_pc_12bc:                                ; preds = %dec_label_pc_1246, %dec_label_pc_129f.dec_label_pc_12bc_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 2, 1 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i8* %1, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @strlen, { 3, 0, 2, 1, 4 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder i64* %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_12bc, { 1, 0 }
  uselistorder label %dec_label_pc_127a, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_12c3:
  %rax.0.reg2mem = alloca i64, !insn.addr !51
  %indvars.iv.reg2mem = alloca i64, !insn.addr !51
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-47 = alloca i32, align 4
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !52
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !53
  store i32 1919116659, i32* %stack_var_-47, align 4, !insn.addr !54
  %2 = call i64 @md5(i32* nonnull %stack_var_-47, i64* nonnull %stack_var_-40), !insn.addr !55
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !56
  %4 = add i64 %0, -32, !insn.addr !57
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_131c

dec_label_pc_131c:                                ; preds = %dec_label_pc_131c, %dec_label_pc_12c3
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !57
  %6 = inttoptr i64 %5 to i8*, !insn.addr !57
  %7 = load i8, i8* %6, align 1, !insn.addr !57
  %8 = zext i8 %7 to i32, !insn.addr !58
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_200f, i64 0, i64 0), i32 %8), !insn.addr !59
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !60
  br i1 %exitcond, label %dec_label_pc_1349, label %dec_label_pc_131c, !insn.addr !60

dec_label_pc_1349:                                ; preds = %dec_label_pc_131c
  %10 = call i32 @putchar(i32 10), !insn.addr !61
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !62
  %12 = icmp eq i64 %1, %11, !insn.addr !62
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %12, label %dec_label_pc_1368, label %dec_label_pc_1363, !insn.addr !63

dec_label_pc_1363:                                ; preds = %dec_label_pc_1349
  call void @__stack_chk_fail(), !insn.addr !64
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !64
  br label %dec_label_pc_1368, !insn.addr !64

dec_label_pc_1368:                                ; preds = %dec_label_pc_1363, %dec_label_pc_1349
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !65

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_136a:
  %rax.0.reg2mem = alloca i64, !insn.addr !66
  %indvars.iv.reg2mem = alloca i64, !insn.addr !66
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-63 = alloca i32, align 4
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !67
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !68
  store i32 1919116659, i32* %stack_var_-63, align 4, !insn.addr !69
  %2 = call i64 @sha256(i32* nonnull %stack_var_-63, i64* nonnull %stack_var_-56), !insn.addr !70
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2014, i64 0, i64 0)), !insn.addr !71
  %4 = add i64 %0, -48, !insn.addr !72
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13c3

dec_label_pc_13c3:                                ; preds = %dec_label_pc_13c3, %dec_label_pc_136a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !72
  %6 = inttoptr i64 %5 to i8*, !insn.addr !72
  %7 = load i8, i8* %6, align 1, !insn.addr !72
  %8 = zext i8 %7 to i32, !insn.addr !73
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_200f, i64 0, i64 0), i32 %8), !insn.addr !74
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !75
  br i1 %exitcond, label %dec_label_pc_13f0, label %dec_label_pc_13c3, !insn.addr !75

dec_label_pc_13f0:                                ; preds = %dec_label_pc_13c3
  %10 = call i32 @putchar(i32 10), !insn.addr !76
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !77
  %12 = icmp eq i64 %1, %11, !insn.addr !77
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !78
  br i1 %12, label %dec_label_pc_140f, label %dec_label_pc_140a, !insn.addr !78

dec_label_pc_140a:                                ; preds = %dec_label_pc_13f0
  call void @__stack_chk_fail(), !insn.addr !79
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !79
  br label %dec_label_pc_140f, !insn.addr !79

dec_label_pc_140f:                                ; preds = %dec_label_pc_140a, %dec_label_pc_13f0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !80

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1411:
  %0 = call i64 @function_bad(), !insn.addr !81
  %1 = call i64 @function_good(), !insn.addr !82
  ret i64 0, !insn.addr !83

; uselistorder directives
  uselistorder i64 0, { 9, 0, 1, 11, 12, 2, 13, 14, 3, 15, 16, 5, 4, 7, 6, 18, 10, 8, 19, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1434:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !84

; uselistorder directives
  uselistorder i32 1, { 1, 13, 12, 11, 3, 2, 16, 15, 14, 5, 4, 7, 6, 9, 8, 0, 17, 10 }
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
!29 = !{i64 4655}
!30 = !{i64 4660}
!31 = !{i64 4663}
!32 = !{i64 4611}
!33 = !{i64 4615}
!34 = !{i64 4618}
!35 = !{i64 4631}
!36 = !{i64 4636}
!37 = !{i64 4669}
!38 = !{i64 4677}
!39 = !{i64 4678}
!40 = !{i64 4716}
!41 = !{i64 4780}
!42 = !{i64 4785}
!43 = !{i64 4788}
!44 = !{i64 4736}
!45 = !{i64 4740}
!46 = !{i64 4743}
!47 = !{i64 4756}
!48 = !{i64 4761}
!49 = !{i64 4794}
!50 = !{i64 4802}
!51 = !{i64 4803}
!52 = !{i64 4808}
!53 = !{i64 4815}
!54 = !{i64 4830}
!55 = !{i64 4858}
!56 = !{i64 4878}
!57 = !{i64 4897}
!58 = !{i64 4905}
!59 = !{i64 4922}
!60 = !{i64 4935}
!61 = !{i64 4942}
!62 = !{i64 4952}
!63 = !{i64 4961}
!64 = !{i64 4963}
!65 = !{i64 4969}
!66 = !{i64 4970}
!67 = !{i64 4975}
!68 = !{i64 4982}
!69 = !{i64 4997}
!70 = !{i64 5025}
!71 = !{i64 5045}
!72 = !{i64 5064}
!73 = !{i64 5072}
!74 = !{i64 5089}
!75 = !{i64 5102}
!76 = !{i64 5109}
!77 = !{i64 5119}
!78 = !{i64 5128}
!79 = !{i64 5130}
!80 = !{i64 5136}
!81 = !{i64 5150}
!82 = !{i64 5160}
!83 = !{i64 5171}
!84 = !{i64 5184}
