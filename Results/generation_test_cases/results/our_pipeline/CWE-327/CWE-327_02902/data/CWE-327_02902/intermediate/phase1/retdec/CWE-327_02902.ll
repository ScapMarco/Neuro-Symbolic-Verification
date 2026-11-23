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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64* @function_1090(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4925, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @des_set_odd_parity(i64* %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %stack_var_-16.15.reg2mem = alloca i32, !insn.addr !25
  %storemerge26.reg2mem = alloca i32, !insn.addr !25
  %0 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11dc.preheader

dec_label_pc_11b1:                                ; preds = %dec_label_pc_11b1, %dec_label_pc_11dc.preheader
  %stack_var_-16.15.reload = load i32, i32* %stack_var_-16.15.reg2mem
  %storemerge26.reload = load i32, i32* %storemerge26.reg2mem
  %1 = icmp eq i32 %storemerge26.reload, 0, !insn.addr !26
  %2 = lshr i32 %17, %storemerge26.reload
  %3 = zext i32 %2 to i64
  %rdx.0 = select i1 %1, i64 %16, i64 %3
  %4 = urem i64 %rdx.0, 2
  %5 = icmp ne i64 %4, 0, !insn.addr !27
  %6 = zext i1 %5 to i32
  %spec.select = add i32 %stack_var_-16.15.reload, %6
  %7 = add nuw nsw i32 %storemerge26.reload, 1, !insn.addr !28
  %exitcond = icmp eq i32 %7, 7
  store i32 %7, i32* %storemerge26.reg2mem, !insn.addr !29
  store i32 %spec.select, i32* %stack_var_-16.15.reg2mem, !insn.addr !29
  br i1 %exitcond, label %dec_label_pc_11e2, label %dec_label_pc_11b1, !insn.addr !29

dec_label_pc_11e2:                                ; preds = %dec_label_pc_11b1
  %8 = urem i8 %15, -128
  %9 = trunc i32 %spec.select to i8
  %10 = shl i8 %9, 7
  %11 = or i8 %10, %8
  %12 = xor i8 %11, -128
  store i8 %12, i8* %14, align 1, !insn.addr !30
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next, 8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !31
  br i1 %exitcond8, label %dec_label_pc_1230, label %dec_label_pc_11dc.preheader, !insn.addr !31

dec_label_pc_11dc.preheader:                      ; preds = %dec_label_pc_11e2, %dec_label_pc_1189
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %13 = add i64 %indvars.iv.reload, %0
  %14 = inttoptr i64 %13 to i8*
  %15 = load i8, i8* %14, align 1
  %16 = zext i8 %15 to i64, !insn.addr !32
  %17 = zext i8 %15 to i32
  store i32 0, i32* %storemerge26.reg2mem
  store i32 0, i32* %stack_var_-16.15.reg2mem
  br label %dec_label_pc_11b1

dec_label_pc_1230:                                ; preds = %dec_label_pc_11e2
  ret i64 %13, !insn.addr !33

; uselistorder directives
  uselistorder i8 %15, { 1, 2, 0 }
  uselistorder i8* %14, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 1, 0 }
  uselistorder i32 %spec.select, { 1, 0 }
  uselistorder i32* %storemerge26.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-16.15.reg2mem, { 2, 1, 0 }
  uselistorder i8 -128, { 1, 0 }
  uselistorder label %dec_label_pc_11b1, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1234:
  %0 = call i64* @memset(i64* %arg3, i32 66, i32 32), !insn.addr !34
  %1 = ptrtoint i64* %0 to i64, !insn.addr !34
  ret i64 %1, !insn.addr !35
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1265:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  store i64 -1167088091436534766, i64* %stack_var_-24, align 8, !insn.addr !38
  %1 = call i64 @des_set_odd_parity(i64* nonnull %stack_var_-24), !insn.addr !39
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %3 = icmp eq i64 %0, %2, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %3, label %dec_label_pc_12af, label %dec_label_pc_12aa, !insn.addr !41

dec_label_pc_12aa:                                ; preds = %dec_label_pc_1265
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12af, !insn.addr !42

dec_label_pc_12af:                                ; preds = %dec_label_pc_12aa, %dec_label_pc_1265
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12b1:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 8386094071696024948, i64* %stack_var_-88, align 8, !insn.addr !46
  %1 = bitcast i64* %stack_var_-88 to i8*, !insn.addr !47
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !47
  %3 = sext i32 %2 to i64, !insn.addr !47
  %4 = call i64 @sha256(i64* nonnull %stack_var_-88, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !48
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %6 = icmp eq i64 %0, %5, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %6, label %dec_label_pc_133b, label %dec_label_pc_1336, !insn.addr !50

dec_label_pc_1336:                                ; preds = %dec_label_pc_12b1
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_133b, !insn.addr !51

dec_label_pc_133b:                                ; preds = %dec_label_pc_1336, %dec_label_pc_12b1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_133d:
  %0 = call i64 @function_bad(), !insn.addr !53
  %1 = call i64 @function_good(), !insn.addr !54
  ret i64 0, !insn.addr !55

; uselistorder directives
  uselistorder i64 0, { 4, 0, 1, 6, 2, 8, 5, 3, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1360:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !56

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 10, 3, 12, 6, 5, 4, 0, 11, 7 }
}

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4553}
!27 = !{i64 4560}
!28 = !{i64 4568}
!29 = !{i64 4576}
!30 = !{i64 4640}
!31 = !{i64 4650}
!32 = !{i64 4545}
!33 = !{i64 4659}
!34 = !{i64 4701}
!35 = !{i64 4708}
!36 = !{i64 4709}
!37 = !{i64 4721}
!38 = !{i64 4746}
!39 = !{i64 4757}
!40 = !{i64 4767}
!41 = !{i64 4776}
!42 = !{i64 4778}
!43 = !{i64 4784}
!44 = !{i64 4785}
!45 = !{i64 4797}
!46 = !{i64 4832}
!47 = !{i64 4875}
!48 = !{i64 4897}
!49 = !{i64 4907}
!50 = !{i64 4916}
!51 = !{i64 4918}
!52 = !{i64 4924}
!53 = !{i64 4938}
!54 = !{i64 4948}
!55 = !{i64 4959}
!56 = !{i64 4972}
