source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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
  %3 = call i32 @__libc_start_main(i64 4933, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @des_cbc_encrypt(i64* %arg1, i64* %arg2, i64 %arg3, i64* %arg4, i64* %arg5) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg3 to i32, !insn.addr !25
  %1 = icmp sgt i32 %0, 0, !insn.addr !26
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %1, label %dec_label_pc_118d.preheader, label %dec_label_pc_1202, !insn.addr !26

dec_label_pc_118d.preheader:                      ; preds = %dec_label_pc_1169
  %2 = ptrtoint i64* %arg5 to i64
  %3 = ptrtoint i64* %arg4 to i64
  %4 = ptrtoint i64* %arg2 to i64
  %5 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_118d

dec_label_pc_118d:                                ; preds = %dec_label_pc_118d.preheader, %dec_label_pc_118d
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = add i64 %indvars.iv.reload, %5, !insn.addr !27
  %7 = inttoptr i64 %6 to i8*, !insn.addr !28
  %8 = load i8, i8* %7, align 1, !insn.addr !28
  %9 = trunc i64 %indvars.iv.reload to i32
  %10 = srem i32 %9, 8, !insn.addr !29
  %11 = sext i32 %10 to i64, !insn.addr !30
  %12 = add i64 %11, %3, !insn.addr !31
  %13 = inttoptr i64 %12 to i8*, !insn.addr !32
  %14 = load i8, i8* %13, align 1, !insn.addr !32
  %15 = xor i8 %14, %8
  %16 = add i64 %11, %2, !insn.addr !33
  %17 = inttoptr i64 %16 to i8*, !insn.addr !34
  %18 = load i8, i8* %17, align 1, !insn.addr !34
  %19 = add i64 %indvars.iv.reload, %4, !insn.addr !35
  %20 = xor i8 %15, %18
  %21 = inttoptr i64 %19 to i8*, !insn.addr !36
  store i8 %20, i8* %21, align 1, !insn.addr !36
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !26
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %exitcond, label %dec_label_pc_1202, label %dec_label_pc_118d, !insn.addr !26

dec_label_pc_1202:                                ; preds = %dec_label_pc_118d, %dec_label_pc_1169
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !37

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_118d, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1206:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !38
  %0 = ptrtoint i64* %arg2 to i64
  %1 = trunc i64 %arg3 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1222

dec_label_pc_1222:                                ; preds = %dec_label_pc_1222, %dec_label_pc_1206
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !39
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !40
  %5 = inttoptr i64 %2 to i8*, !insn.addr !41
  store i8 %4, i8* %5, align 1, !insn.addr !41
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !42
  br i1 %exitcond, label %dec_label_pc_1248, label %dec_label_pc_1222, !insn.addr !42

dec_label_pc_1248:                                ; preds = %dec_label_pc_1222
  ret i64 %2, !insn.addr !43

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_124c:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-28 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 -1167088091436534766, i64* %stack_var_-56, align 8, !insn.addr !46
  store i64 8603657889541918976, i64* %stack_var_-48, align 8, !insn.addr !47
  store i64 8022916924116329800, i64* %stack_var_-40, align 8, !insn.addr !48
  %1 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !49
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !49
  %3 = zext i32 %2 to i64, !insn.addr !50
  %4 = call i64 @des_cbc_encrypt(i64* nonnull %stack_var_-40, i64* nonnull %stack_var_-28, i64 %3, i64* nonnull %stack_var_-56, i64* nonnull %stack_var_-48), !insn.addr !51
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %6 = icmp eq i64 %0, %5, !insn.addr !52
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %6, label %dec_label_pc_12db, label %dec_label_pc_12d6, !insn.addr !53

dec_label_pc_12d6:                                ; preds = %dec_label_pc_124c
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_12db, !insn.addr !54

dec_label_pc_12db:                                ; preds = %dec_label_pc_12d6, %dec_label_pc_124c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !55
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12dd:
  %rax.0.reg2mem = alloca i64, !insn.addr !56
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !57
  store i64 8022916924116329800, i64* %stack_var_-68, align 8, !insn.addr !58
  %1 = bitcast i64* %stack_var_-68 to i8*, !insn.addr !59
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !59
  %3 = zext i32 %2 to i64, !insn.addr !60
  %4 = call i64 @sha256(i64* nonnull %stack_var_-68, i64* nonnull %stack_var_-56, i64 %3), !insn.addr !61
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !62
  %6 = icmp eq i64 %0, %5, !insn.addr !62
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %6, label %dec_label_pc_1343, label %dec_label_pc_133e, !insn.addr !63

dec_label_pc_133e:                                ; preds = %dec_label_pc_12dd
  call void @__stack_chk_fail(), !insn.addr !64
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !64
  br label %dec_label_pc_1343, !insn.addr !64

dec_label_pc_1343:                                ; preds = %dec_label_pc_133e, %dec_label_pc_12dd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !65

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1345:
  %0 = call i64 @function_bad(), !insn.addr !66
  %1 = call i64 @function_good(), !insn.addr !67
  ret i64 0, !insn.addr !68

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 4, 3, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1368:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !69

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 13, 12, 11, 10, 3, 4, 6, 5, 0, 14, 7 }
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
!25 = !{i64 4605}
!26 = !{i64 4608}
!27 = !{i64 4503}
!28 = !{i64 4506}
!29 = !{i64 4525}
!30 = !{i64 4529}
!31 = !{i64 4536}
!32 = !{i64 4539}
!33 = !{i64 4573}
!34 = !{i64 4576}
!35 = !{i64 4589}
!36 = !{i64 4596}
!37 = !{i64 4613}
!38 = !{i64 4614}
!39 = !{i64 4662}
!40 = !{i64 4665}
!41 = !{i64 4668}
!42 = !{i64 4678}
!43 = !{i64 4683}
!44 = !{i64 4684}
!45 = !{i64 4696}
!46 = !{i64 4721}
!47 = !{i64 4735}
!48 = !{i64 4749}
!49 = !{i64 4767}
!50 = !{i64 4796}
!51 = !{i64 4801}
!52 = !{i64 4811}
!53 = !{i64 4820}
!54 = !{i64 4822}
!55 = !{i64 4828}
!56 = !{i64 4829}
!57 = !{i64 4841}
!58 = !{i64 4866}
!59 = !{i64 4884}
!60 = !{i64 4889}
!61 = !{i64 4905}
!62 = !{i64 4915}
!63 = !{i64 4924}
!64 = !{i64 4926}
!65 = !{i64 4932}
!66 = !{i64 4946}
!67 = !{i64 4956}
!68 = !{i64 4967}
!69 = !{i64 4980}
