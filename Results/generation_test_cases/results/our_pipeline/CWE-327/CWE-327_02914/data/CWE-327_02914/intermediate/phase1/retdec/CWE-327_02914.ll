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
  %3 = call i32 @__libc_start_main(i64 4919, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @sha1(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %.lcssa.reg2mem = alloca i64, !insn.addr !25
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = call i64* @memset(i64* %arg2, i32 0, i32 20), !insn.addr !26
  %3 = bitcast i64* %arg1 to i8*, !insn.addr !27
  %4 = call i32 @strlen(i8* %3), !insn.addr !27
  %5 = icmp eq i32 %4, 0, !insn.addr !28
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !29
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !29
  br i1 %5, label %dec_label_pc_11ff, label %dec_label_pc_11bd, !insn.addr !29

dec_label_pc_11bd:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11bd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = add i64 %indvars.iv.reload, %1, !insn.addr !30
  %7 = inttoptr i64 %6 to i8*, !insn.addr !31
  %8 = load i8, i8* %7, align 1, !insn.addr !31
  %9 = add i64 %indvars.iv.reload, %0, !insn.addr !32
  %10 = inttoptr i64 %9 to i8*, !insn.addr !33
  store i8 %8, i8* %10, align 1, !insn.addr !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %11 = call i32 @strlen(i8* %3), !insn.addr !27
  %12 = zext i32 %11 to i64
  %13 = icmp ult i64 %indvars.iv.next, %12, !insn.addr !28
  %14 = icmp ult i64 %indvars.iv.next, 20, !insn.addr !34
  %or.cond = icmp eq i1 %14, %13
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !29
  br i1 %or.cond, label %dec_label_pc_11bd, label %dec_label_pc_11e2.dec_label_pc_11ff_crit_edge, !insn.addr !29

dec_label_pc_11e2.dec_label_pc_11ff_crit_edge:    ; preds = %dec_label_pc_11bd
  %phitmp = sext i32 %11 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_11ff

dec_label_pc_11ff:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11e2.dec_label_pc_11ff_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !35

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 2, 1 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i8* %3, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_11ff, { 1, 0 }
  uselistorder label %dec_label_pc_11bd, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1206:
  %.lcssa.reg2mem = alloca i64, !insn.addr !36
  %indvars.iv.reg2mem = alloca i64, !insn.addr !36
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = call i64* @memset(i64* %arg2, i32 0, i32 32), !insn.addr !37
  %3 = bitcast i64* %arg1 to i8*, !insn.addr !38
  %4 = call i32 @strlen(i8* %3), !insn.addr !38
  %5 = icmp eq i32 %4, 0, !insn.addr !39
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !40
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !40
  br i1 %5, label %dec_label_pc_127c, label %dec_label_pc_123a, !insn.addr !40

dec_label_pc_123a:                                ; preds = %dec_label_pc_1206, %dec_label_pc_123a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = add i64 %indvars.iv.reload, %1, !insn.addr !41
  %7 = inttoptr i64 %6 to i8*, !insn.addr !42
  %8 = load i8, i8* %7, align 1, !insn.addr !42
  %9 = add i64 %indvars.iv.reload, %0, !insn.addr !43
  %10 = inttoptr i64 %9 to i8*, !insn.addr !44
  store i8 %8, i8* %10, align 1, !insn.addr !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %11 = call i32 @strlen(i8* %3), !insn.addr !38
  %12 = zext i32 %11 to i64
  %13 = icmp ult i64 %indvars.iv.next, %12, !insn.addr !39
  %14 = icmp ult i64 %indvars.iv.next, 32, !insn.addr !45
  %or.cond = icmp eq i1 %14, %13
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !40
  br i1 %or.cond, label %dec_label_pc_123a, label %dec_label_pc_125f.dec_label_pc_127c_crit_edge, !insn.addr !40

dec_label_pc_125f.dec_label_pc_127c_crit_edge:    ; preds = %dec_label_pc_123a
  %phitmp = sext i32 %11 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_127c

dec_label_pc_127c:                                ; preds = %dec_label_pc_1206, %dec_label_pc_125f.dec_label_pc_127c_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !46

; uselistorder directives
  uselistorder i64 %indvars.iv.next, { 0, 2, 1 }
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i8* %3, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @strlen, { 3, 0, 2, 1, 4 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_127c, { 1, 0 }
  uselistorder label %dec_label_pc_123a, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1283:
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-52 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !48
  store i64 7232627505639941491, i64* %stack_var_-52, align 8, !insn.addr !49
  %1 = call i64 @sha1(i64* nonnull %stack_var_-52, i64* nonnull %stack_var_-40), !insn.addr !50
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %3 = icmp eq i64 %0, %2, !insn.addr !51
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %3, label %dec_label_pc_12db, label %dec_label_pc_12d6, !insn.addr !52

dec_label_pc_12d6:                                ; preds = %dec_label_pc_1283
  call void @__stack_chk_fail(), !insn.addr !53
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_12db, !insn.addr !53

dec_label_pc_12db:                                ; preds = %dec_label_pc_12d6, %dec_label_pc_1283
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12dd:
  %rax.0.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !56
  store i64 7232627505639941491, i64* %stack_var_-68, align 8, !insn.addr !57
  %1 = call i64 @sha256(i64* nonnull %stack_var_-68, i64* nonnull %stack_var_-56), !insn.addr !58
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %3 = icmp eq i64 %0, %2, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %3, label %dec_label_pc_1335, label %dec_label_pc_1330, !insn.addr !60

dec_label_pc_1330:                                ; preds = %dec_label_pc_12dd
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_1335, !insn.addr !61

dec_label_pc_1335:                                ; preds = %dec_label_pc_1330, %dec_label_pc_12dd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1337:
  %0 = call i64 @function_bad(), !insn.addr !63
  %1 = call i64 @function_good(), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 2, 3, 4, 5, 10, 8, 6, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_135c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 10, 9, 2, 12, 11, 3, 5, 4, 7, 6, 0, 13, 8 }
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
!26 = !{i64 4527}
!27 = !{i64 4591}
!28 = !{i64 4596}
!29 = !{i64 4599}
!30 = !{i64 4551}
!31 = !{i64 4554}
!32 = !{i64 4567}
!33 = !{i64 4572}
!34 = !{i64 4605}
!35 = !{i64 4613}
!36 = !{i64 4614}
!37 = !{i64 4652}
!38 = !{i64 4716}
!39 = !{i64 4721}
!40 = !{i64 4724}
!41 = !{i64 4676}
!42 = !{i64 4679}
!43 = !{i64 4692}
!44 = !{i64 4697}
!45 = !{i64 4730}
!46 = !{i64 4738}
!47 = !{i64 4739}
!48 = !{i64 4751}
!49 = !{i64 4776}
!50 = !{i64 4801}
!51 = !{i64 4811}
!52 = !{i64 4820}
!53 = !{i64 4822}
!54 = !{i64 4828}
!55 = !{i64 4829}
!56 = !{i64 4841}
!57 = !{i64 4866}
!58 = !{i64 4891}
!59 = !{i64 4901}
!60 = !{i64 4910}
!61 = !{i64 4912}
!62 = !{i64 4918}
!63 = !{i64 4932}
!64 = !{i64 4942}
!65 = !{i64 4953}
!66 = !{i64 4968}
