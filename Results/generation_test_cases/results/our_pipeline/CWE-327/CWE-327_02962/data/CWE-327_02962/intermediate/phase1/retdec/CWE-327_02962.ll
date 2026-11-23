source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"sensitive_data\00"
@global_var_2013 = constant [18 x i8] c"MD5 hash computed\00"
@global_var_2025 = constant [22 x i8] c"SHA-256 hash computed\00"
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

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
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

define i64* @function_10b0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4961, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @md5_final(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11a9:
  %.lcssa.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @memset(i64* %arg1, i32 0, i32 16), !insn.addr !27
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !28
  %3 = call i32 @strlen(i8* %2), !insn.addr !28
  %4 = icmp eq i32 %3, 0, !insn.addr !29
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !30
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !30
  br i1 %4, label %dec_label_pc_121f, label %dec_label_pc_11dd, !insn.addr !30

dec_label_pc_11dd:                                ; preds = %dec_label_pc_11a9, %dec_label_pc_11dd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %indvars.iv.reload, %arg2, !insn.addr !31
  %6 = inttoptr i64 %5 to i8*, !insn.addr !32
  %7 = load i8, i8* %6, align 1, !insn.addr !32
  %8 = add i64 %indvars.iv.reload, %0, !insn.addr !33
  %9 = inttoptr i64 %8 to i8*, !insn.addr !34
  store i8 %7, i8* %9, align 1, !insn.addr !34
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %10 = call i32 @strlen(i8* %2), !insn.addr !28
  %11 = zext i32 %10 to i64
  %12 = icmp ult i64 %indvars.iv.next, %11, !insn.addr !29
  %13 = icmp ult i64 %indvars.iv.next, 16, !insn.addr !35
  %or.cond = icmp eq i1 %13, %12
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !30
  br i1 %or.cond, label %dec_label_pc_11dd, label %dec_label_pc_1202.dec_label_pc_121f_crit_edge, !insn.addr !30

dec_label_pc_1202.dec_label_pc_121f_crit_edge:    ; preds = %dec_label_pc_11dd
  %phitmp = sext i32 %10 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_121f

dec_label_pc_121f:                                ; preds = %dec_label_pc_11a9, %dec_label_pc_1202.dec_label_pc_121f_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 2, 1 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i8* %2, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_121f, { 1, 0 }
  uselistorder label %dec_label_pc_11dd, { 1, 0 }
}

define i64 @sha256_final(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1226:
  %.lcssa.reg2mem = alloca i64, !insn.addr !37
  %indvars.iv.reg2mem = alloca i64, !insn.addr !37
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @memset(i64* %arg1, i32 0, i32 32), !insn.addr !38
  %2 = inttoptr i64 %arg2 to i8*, !insn.addr !39
  %3 = call i32 @strlen(i8* %2), !insn.addr !39
  %4 = icmp eq i32 %3, 0, !insn.addr !40
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !41
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !41
  br i1 %4, label %dec_label_pc_129c, label %dec_label_pc_125a, !insn.addr !41

dec_label_pc_125a:                                ; preds = %dec_label_pc_1226, %dec_label_pc_125a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %indvars.iv.reload, %arg2, !insn.addr !42
  %6 = inttoptr i64 %5 to i8*, !insn.addr !43
  %7 = load i8, i8* %6, align 1, !insn.addr !43
  %8 = add i64 %indvars.iv.reload, %0, !insn.addr !44
  %9 = inttoptr i64 %8 to i8*, !insn.addr !45
  store i8 %7, i8* %9, align 1, !insn.addr !45
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %10 = call i32 @strlen(i8* %2), !insn.addr !39
  %11 = zext i32 %10 to i64
  %12 = icmp ult i64 %indvars.iv.next, %11, !insn.addr !40
  %13 = icmp ult i64 %indvars.iv.next, 32, !insn.addr !46
  %or.cond = icmp eq i1 %13, %12
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  br i1 %or.cond, label %dec_label_pc_125a, label %dec_label_pc_127f.dec_label_pc_129c_crit_edge, !insn.addr !41

dec_label_pc_127f.dec_label_pc_129c_crit_edge:    ; preds = %dec_label_pc_125a
  %phitmp = sext i32 %10 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_129c

dec_label_pc_129c:                                ; preds = %dec_label_pc_1226, %dec_label_pc_127f.dec_label_pc_129c_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !47

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 2, 1 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i8* %2, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @strlen, { 3, 0, 2, 1, 4 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_129c, { 1, 0 }
  uselistorder label %dec_label_pc_125a, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_12a3:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %1 = call i64 @md5_final(i64* nonnull %stack_var_-40, i64 ptrtoint ([15 x i8]* @global_var_2004 to i64)), !insn.addr !50
  %2 = call i32 @puts(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !51
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %4 = icmp eq i64 %0, %3, !insn.addr !52
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %4, label %dec_label_pc_1300, label %dec_label_pc_12fb, !insn.addr !53

dec_label_pc_12fb:                                ; preds = %dec_label_pc_12a3
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1300, !insn.addr !54

dec_label_pc_1300:                                ; preds = %dec_label_pc_12fb, %dec_label_pc_12a3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !55
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1302:
  %rax.0.reg2mem = alloca i64, !insn.addr !56
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %1 = call i64 @sha256_final(i64* nonnull %stack_var_-56, i64 ptrtoint ([15 x i8]* @global_var_2004 to i64)), !insn.addr !58
  %2 = call i32 @puts(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2025, i64 0, i64 0)), !insn.addr !59
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %4 = icmp eq i64 %0, %3, !insn.addr !60
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %4, label %dec_label_pc_135f, label %dec_label_pc_135a, !insn.addr !61

dec_label_pc_135a:                                ; preds = %dec_label_pc_1302
  call void @__stack_chk_fail(), !insn.addr !62
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_135f, !insn.addr !62

dec_label_pc_135f:                                ; preds = %dec_label_pc_135a, %dec_label_pc_1302
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1361:
  %0 = call i64 @function_bad(), !insn.addr !64
  %1 = call i64 @function_good(), !insn.addr !65
  ret i64 0, !insn.addr !66

; uselistorder directives
  uselistorder i64 0, { 7, 0, 9, 10, 1, 11, 12, 2, 3, 4, 5, 14, 8, 6, 15, 13 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1384:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !67

; uselistorder directives
  uselistorder i32 1, { 1, 9, 2, 10, 3, 5, 4, 7, 6, 0, 11, 8 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!27 = !{i64 4559}
!28 = !{i64 4623}
!29 = !{i64 4628}
!30 = !{i64 4631}
!31 = !{i64 4583}
!32 = !{i64 4586}
!33 = !{i64 4599}
!34 = !{i64 4604}
!35 = !{i64 4637}
!36 = !{i64 4645}
!37 = !{i64 4646}
!38 = !{i64 4684}
!39 = !{i64 4748}
!40 = !{i64 4753}
!41 = !{i64 4756}
!42 = !{i64 4708}
!43 = !{i64 4711}
!44 = !{i64 4724}
!45 = !{i64 4729}
!46 = !{i64 4762}
!47 = !{i64 4770}
!48 = !{i64 4771}
!49 = !{i64 4783}
!50 = !{i64 4823}
!51 = !{i64 4838}
!52 = !{i64 4848}
!53 = !{i64 4857}
!54 = !{i64 4859}
!55 = !{i64 4865}
!56 = !{i64 4866}
!57 = !{i64 4878}
!58 = !{i64 4918}
!59 = !{i64 4933}
!60 = !{i64 4943}
!61 = !{i64 4952}
!62 = !{i64 4954}
!63 = !{i64 4960}
!64 = !{i64 4974}
!65 = !{i64 4984}
!66 = !{i64 4995}
!67 = !{i64 5008}
