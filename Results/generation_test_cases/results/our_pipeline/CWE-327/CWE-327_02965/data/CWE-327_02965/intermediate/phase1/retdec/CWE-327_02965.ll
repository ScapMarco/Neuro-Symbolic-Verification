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

define void @function_1040(i64* %d) local_unnamed_addr {
dec_label_pc_1040:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1050() local_unnamed_addr {
dec_label_pc_1050:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1060:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !8
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !8
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !8
  %3 = call i32 @__libc_start_main(i64 4805, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
  %4 = call i64 @__asm_hlt(), !insn.addr !9
  unreachable, !insn.addr !9
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1090:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !10
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10c0:
  ret i64 0, !insn.addr !11
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1100:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !12
  %3 = icmp eq i8 %2, 0, !insn.addr !12
  %4 = icmp eq i1 %3, false, !insn.addr !13
  br i1 %4, label %dec_label_pc_1138, label %dec_label_pc_110d, !insn.addr !13

dec_label_pc_110d:                                ; preds = %dec_label_pc_1100
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !14
  %6 = icmp eq i64 %5, 0, !insn.addr !14
  br i1 %6, label %dec_label_pc_1127, label %dec_label_pc_111b, !insn.addr !15

dec_label_pc_111b:                                ; preds = %dec_label_pc_110d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !16
  %8 = inttoptr i64 %7 to i64*, !insn.addr !17
  call void @__cxa_finalize(i64* %8), !insn.addr !17
  br label %dec_label_pc_1127, !insn.addr !17

dec_label_pc_1127:                                ; preds = %dec_label_pc_111b, %dec_label_pc_110d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !18
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  ret i64 %9, !insn.addr !20

dec_label_pc_1138:                                ; preds = %dec_label_pc_1100
  ret i64 %1, !insn.addr !21
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64 @register_tm_clones(), !insn.addr !22
  ret i64 %0, !insn.addr !22
}

define i64 @rc2_set_key(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1149:
  %rax.0.reg2mem = alloca i64, !insn.addr !23
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %stack_var_-8 = alloca i64, align 8
  %0 = trunc i64 %arg2 to i32, !insn.addr !24
  %sext = mul i64 %arg2, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !24
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !25
  %3 = icmp slt i32 %0, 5, !insn.addr !26
  %4 = trunc i64 %1 to i32, !insn.addr !27
  %5 = icmp sgt i32 %4, 128, !insn.addr !28
  %or.cond = or i1 %3, %5
  br i1 %or.cond, label %dec_label_pc_11af, label %dec_label_pc_11a6.preheader, !insn.addr !26

dec_label_pc_11a6.preheader:                      ; preds = %dec_label_pc_1149
  %6 = ptrtoint i64* %arg1 to i64
  %7 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !29
  %8 = and i64 %1, 4294967295, !insn.addr !30
  %9 = add i64 %7, -32, !insn.addr !31
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1183

dec_label_pc_1183:                                ; preds = %dec_label_pc_1183, %dec_label_pc_11a6.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %10 = trunc i64 %indvars.iv.reload to i32
  %11 = ashr i32 %10, 31, !insn.addr !32
  %12 = zext i32 %11 to i64, !insn.addr !30
  %13 = mul i64 %12, 4294967296, !insn.addr !30
  %14 = or i64 %13, %indvars.iv.reload, !insn.addr !30
  %15 = srem i64 %14, %8, !insn.addr !30
  %sext2 = mul i64 %15, 4294967296
  %16 = ashr exact i64 %sext2, 32, !insn.addr !33
  %17 = add i64 %16, %6, !insn.addr !34
  %18 = inttoptr i64 %17 to i8*, !insn.addr !35
  %19 = load i8, i8* %18, align 1, !insn.addr !35
  %20 = add i64 %9, %indvars.iv.reload, !insn.addr !31
  %21 = inttoptr i64 %20 to i8*, !insn.addr !31
  store i8 %19, i8* %21, align 1, !insn.addr !31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_11af, label %dec_label_pc_1183, !insn.addr !36

dec_label_pc_11af:                                ; preds = %dec_label_pc_1183, %dec_label_pc_1149
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %23 = icmp eq i64 %2, %22, !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %23, label %dec_label_pc_11c3, label %dec_label_pc_11be, !insn.addr !38

dec_label_pc_11be:                                ; preds = %dec_label_pc_11af
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_11c3, !insn.addr !39

dec_label_pc_11c3:                                ; preds = %dec_label_pc_11be, %dec_label_pc_11af
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 1, 3, 2 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11c5:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !41
  %0 = ptrtoint i64* %arg3 to i64
  %1 = trunc i64 %arg2 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11e1

dec_label_pc_11e1:                                ; preds = %dec_label_pc_11e1, %dec_label_pc_11c5
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !42
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !43
  %5 = inttoptr i64 %2 to i8*, !insn.addr !44
  store i8 %4, i8* %5, align 1, !insn.addr !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !45
  br i1 %exitcond, label %dec_label_pc_1207, label %dec_label_pc_11e1, !insn.addr !45

dec_label_pc_1207:                                ; preds = %dec_label_pc_11e1
  ret i64 %2, !insn.addr !46

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_120b:
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !48
  store i64 3564992092077909367, i64* %stack_var_-40, align 8, !insn.addr !49
  %1 = call i64 @rc2_set_key(i64* nonnull %stack_var_-40, i64 16), !insn.addr !50
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %3 = icmp eq i64 %0, %2, !insn.addr !51
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %3, label %dec_label_pc_1268, label %dec_label_pc_1263, !insn.addr !52

dec_label_pc_1263:                                ; preds = %dec_label_pc_120b
  call void @__stack_chk_fail(), !insn.addr !53
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_1268, !insn.addr !53

dec_label_pc_1268:                                ; preds = %dec_label_pc_1263, %dec_label_pc_120b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54

; uselistorder directives
  uselistorder i64 16, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_126a:
  %rax.0.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-66 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !56
  store i64 7017845661620200819, i64* %stack_var_-66, align 8, !insn.addr !57
  %1 = call i64 @sha256(i64* nonnull %stack_var_-66, i64 10, i64* nonnull %stack_var_-56), !insn.addr !58
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %3 = icmp eq i64 %0, %2, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %3, label %dec_label_pc_12c3, label %dec_label_pc_12be, !insn.addr !60

dec_label_pc_12be:                                ; preds = %dec_label_pc_126a
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_12c3, !insn.addr !61

dec_label_pc_12c3:                                ; preds = %dec_label_pc_12be, %dec_label_pc_126a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 2, 0, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c5:
  %0 = call i64 @function_bad(), !insn.addr !63
  %1 = call i64 @function_good(), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 3, 4, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 10, 3, 4, 11, 6, 5, 0, 12, 7 }
}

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
!6 = !{i64 4164}
!7 = !{i64 4180}
!8 = !{i64 4223}
!9 = !{i64 4229}
!10 = !{i64 4280}
!11 = !{i64 4344}
!12 = !{i64 4356}
!13 = !{i64 4363}
!14 = !{i64 4366}
!15 = !{i64 4377}
!16 = !{i64 4379}
!17 = !{i64 4386}
!18 = !{i64 4391}
!19 = !{i64 4396}
!20 = !{i64 4404}
!21 = !{i64 4408}
!22 = !{i64 4420}
!23 = !{i64 4425}
!24 = !{i64 4441}
!25 = !{i64 4444}
!26 = !{i64 4463}
!27 = !{i64 4465}
!28 = !{i64 4472}
!29 = !{i64 4430}
!30 = !{i64 4487}
!31 = !{i64 4510}
!32 = !{i64 4486}
!33 = !{i64 4492}
!34 = !{i64 4499}
!35 = !{i64 4502}
!36 = !{i64 4522}
!37 = !{i64 4531}
!38 = !{i64 4540}
!39 = !{i64 4542}
!40 = !{i64 4548}
!41 = !{i64 4549}
!42 = !{i64 4597}
!43 = !{i64 4600}
!44 = !{i64 4603}
!45 = !{i64 4613}
!46 = !{i64 4618}
!47 = !{i64 4619}
!48 = !{i64 4631}
!49 = !{i64 4666}
!50 = !{i64 4686}
!51 = !{i64 4696}
!52 = !{i64 4705}
!53 = !{i64 4707}
!54 = !{i64 4713}
!55 = !{i64 4714}
!56 = !{i64 4726}
!57 = !{i64 4751}
!58 = !{i64 4777}
!59 = !{i64 4787}
!60 = !{i64 4796}
!61 = !{i64 4798}
!62 = !{i64 4804}
!63 = !{i64 4818}
!64 = !{i64 4828}
!65 = !{i64 4839}
!66 = !{i64 4852}
