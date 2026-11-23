source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [24 x i8] c"test data for weak hash\00"
@global_var_201c = constant [26 x i8] c"test data for secure hash\00"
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

define i32 @function_1060(i8* %s) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4929, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @mdc2_final(i64* %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1169:
  %.lcssa.reg2mem = alloca i64, !insn.addr !24
  %storemerge3.reg2mem = alloca i32, !insn.addr !24
  %.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1186

dec_label_pc_1186:                                ; preds = %dec_label_pc_1186, %dec_label_pc_1169
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %1 = add i64 %indvars.iv.reload, %0, !insn.addr !25
  %2 = inttoptr i64 %1 to i8*, !insn.addr !26
  store i8 0, i8* %2, align 1, !insn.addr !26
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !27
  br i1 %exitcond, label %dec_label_pc_11e8.preheader, label %dec_label_pc_1186, !insn.addr !27

dec_label_pc_11e8.preheader:                      ; preds = %dec_label_pc_1186
  %3 = icmp eq i64 %arg3, 0, !insn.addr !28
  store i64 0, i64* %.reg2mem, !insn.addr !29
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !29
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !29
  br i1 %3, label %dec_label_pc_11f2, label %dec_label_pc_11aa, !insn.addr !29

dec_label_pc_11aa:                                ; preds = %dec_label_pc_11e8.preheader, %dec_label_pc_11aa
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %4 = urem i32 %storemerge3.reload, 16, !insn.addr !30
  %5 = zext i32 %4 to i64, !insn.addr !30
  %6 = add i64 %5, %0, !insn.addr !31
  %7 = inttoptr i64 %6 to i8*, !insn.addr !32
  %8 = load i8, i8* %7, align 1, !insn.addr !32
  %9 = add i64 %.reload, %arg2, !insn.addr !33
  %10 = inttoptr i64 %9 to i8*, !insn.addr !34
  %11 = load i8, i8* %10, align 1, !insn.addr !34
  %12 = xor i8 %11, %8
  store i8 %12, i8* %7, align 1, !insn.addr !35
  %13 = add i32 %storemerge3.reload, 1, !insn.addr !36
  %14 = sext i32 %13 to i64, !insn.addr !37
  %15 = icmp ult i64 %14, %arg3, !insn.addr !28
  store i64 %14, i64* %.reg2mem, !insn.addr !29
  store i32 %13, i32* %storemerge3.reg2mem, !insn.addr !29
  store i64 %14, i64* %.lcssa.reg2mem, !insn.addr !29
  br i1 %15, label %dec_label_pc_11aa, label %dec_label_pc_11f2, !insn.addr !29

dec_label_pc_11f2:                                ; preds = %dec_label_pc_11aa, %dec_label_pc_11e8.preheader
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !38

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64 %arg3, { 1, 0 }
  uselistorder label %dec_label_pc_11aa, { 1, 0 }
}

define i64 @sha256_final(i64* %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11f6:
  %.lcssa.reg2mem = alloca i64, !insn.addr !39
  %storemerge3.reg2mem = alloca i32, !insn.addr !39
  %.reg2mem = alloca i64, !insn.addr !39
  %indvars.iv.reg2mem = alloca i64, !insn.addr !39
  %0 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1213

dec_label_pc_1213:                                ; preds = %dec_label_pc_1213, %dec_label_pc_11f6
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %1 = add i64 %indvars.iv.reload, %0, !insn.addr !40
  %2 = inttoptr i64 %1 to i8*, !insn.addr !41
  store i8 0, i8* %2, align 1, !insn.addr !41
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !42
  br i1 %exitcond, label %dec_label_pc_1275.preheader, label %dec_label_pc_1213, !insn.addr !42

dec_label_pc_1275.preheader:                      ; preds = %dec_label_pc_1213
  %3 = icmp eq i64 %arg3, 0, !insn.addr !43
  store i64 0, i64* %.reg2mem, !insn.addr !44
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !44
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !44
  br i1 %3, label %dec_label_pc_127f, label %dec_label_pc_1237, !insn.addr !44

dec_label_pc_1237:                                ; preds = %dec_label_pc_1275.preheader, %dec_label_pc_1237
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %4 = urem i32 %storemerge3.reload, 32, !insn.addr !45
  %5 = zext i32 %4 to i64, !insn.addr !45
  %6 = add i64 %5, %0, !insn.addr !46
  %7 = inttoptr i64 %6 to i8*, !insn.addr !47
  %8 = load i8, i8* %7, align 1, !insn.addr !47
  %9 = add i64 %.reload, %arg2, !insn.addr !48
  %10 = inttoptr i64 %9 to i8*, !insn.addr !49
  %11 = load i8, i8* %10, align 1, !insn.addr !49
  %12 = xor i8 %11, %8
  store i8 %12, i8* %7, align 1, !insn.addr !50
  %13 = add i32 %storemerge3.reload, 1, !insn.addr !51
  %14 = sext i32 %13 to i64, !insn.addr !52
  %15 = icmp ult i64 %14, %arg3, !insn.addr !43
  store i64 %14, i64* %.reg2mem, !insn.addr !44
  store i32 %13, i32* %storemerge3.reg2mem, !insn.addr !44
  store i64 %14, i64* %.lcssa.reg2mem, !insn.addr !44
  br i1 %15, label %dec_label_pc_1237, label %dec_label_pc_127f, !insn.addr !44

dec_label_pc_127f:                                ; preds = %dec_label_pc_1237, %dec_label_pc_1275.preheader
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !53

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64 %arg3, { 1, 0 }
  uselistorder label %dec_label_pc_1237, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1283:
  %rax.0.reg2mem = alloca i64, !insn.addr !54
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %1 = call i32 @strlen(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !56
  %2 = sext i32 %1 to i64, !insn.addr !56
  %3 = call i64 @mdc2_final(i64* nonnull %stack_var_-40, i64 ptrtoint ([24 x i8]* @global_var_2004 to i64), i64 %2), !insn.addr !57
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %5 = icmp eq i64 %0, %4, !insn.addr !58
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %5, label %dec_label_pc_12e0, label %dec_label_pc_12db, !insn.addr !59

dec_label_pc_12db:                                ; preds = %dec_label_pc_1283
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_12e0, !insn.addr !60

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12db, %dec_label_pc_1283
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !61

; uselistorder directives
  uselistorder [24 x i8]* @global_var_2004, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12e2:
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %1 = call i32 @strlen(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !64
  %2 = sext i32 %1 to i64, !insn.addr !64
  %3 = call i64 @sha256_final(i64* nonnull %stack_var_-56, i64 ptrtoint ([26 x i8]* @global_var_201c to i64), i64 %2), !insn.addr !65
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !66
  %5 = icmp eq i64 %0, %4, !insn.addr !66
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !67
  br i1 %5, label %dec_label_pc_133f, label %dec_label_pc_133a, !insn.addr !67

dec_label_pc_133a:                                ; preds = %dec_label_pc_12e2
  call void @__stack_chk_fail(), !insn.addr !68
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_133f, !insn.addr !68

dec_label_pc_133f:                                ; preds = %dec_label_pc_133a, %dec_label_pc_12e2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !69

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder [26 x i8]* @global_var_201c, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1341:
  %0 = call i64 @function_bad(), !insn.addr !70
  %1 = call i64 @function_good(), !insn.addr !71
  ret i64 0, !insn.addr !72

; uselistorder directives
  uselistorder i64 0, { 9, 0, 13, 14, 1, 15, 16, 2, 3, 11, 4, 5, 6, 12, 7, 18, 10, 8, 19, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1364:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !73

; uselistorder directives
  uselistorder i32 1, { 1, 15, 2, 16, 3, 13, 7, 6, 5, 4, 14, 11, 10, 9, 8, 0, 17, 12 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!25 = !{i64 4496}
!26 = !{i64 4499}
!27 = !{i64 4510}
!28 = !{i64 4588}
!29 = !{i64 4592}
!30 = !{i64 4526}
!31 = !{i64 4536}
!32 = !{i64 4539}
!33 = !{i64 4550}
!34 = !{i64 4553}
!35 = !{i64 4577}
!36 = !{i64 4579}
!37 = !{i64 4584}
!38 = !{i64 4597}
!39 = !{i64 4598}
!40 = !{i64 4637}
!41 = !{i64 4640}
!42 = !{i64 4651}
!43 = !{i64 4729}
!44 = !{i64 4733}
!45 = !{i64 4667}
!46 = !{i64 4677}
!47 = !{i64 4680}
!48 = !{i64 4691}
!49 = !{i64 4694}
!50 = !{i64 4718}
!51 = !{i64 4720}
!52 = !{i64 4725}
!53 = !{i64 4738}
!54 = !{i64 4739}
!55 = !{i64 4751}
!56 = !{i64 4784}
!57 = !{i64 4806}
!58 = !{i64 4816}
!59 = !{i64 4825}
!60 = !{i64 4827}
!61 = !{i64 4833}
!62 = !{i64 4834}
!63 = !{i64 4846}
!64 = !{i64 4879}
!65 = !{i64 4901}
!66 = !{i64 4911}
!67 = !{i64 4920}
!68 = !{i64 4922}
!69 = !{i64 4928}
!70 = !{i64 4942}
!71 = !{i64 4952}
!72 = !{i64 4963}
!73 = !{i64 4976}
