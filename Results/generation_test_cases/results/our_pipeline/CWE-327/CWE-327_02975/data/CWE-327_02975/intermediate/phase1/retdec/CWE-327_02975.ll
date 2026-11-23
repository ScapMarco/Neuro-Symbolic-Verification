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
  %3 = call i32 @__libc_start_main(i64 4881, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @des_cbc_encrypt(i64* %arg1, i64* %arg2, i64 %arg3, i64* %arg4, i64* %arg5) local_unnamed_addr {
dec_label_pc_1149:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !23
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %0 = trunc i64 %arg3 to i32, !insn.addr !24
  %1 = icmp sgt i32 %0, 0, !insn.addr !25
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !25
  br i1 %1, label %dec_label_pc_116d.preheader, label %dec_label_pc_11e2, !insn.addr !25

dec_label_pc_116d.preheader:                      ; preds = %dec_label_pc_1149
  %2 = ptrtoint i64* %arg5 to i64
  %3 = ptrtoint i64* %arg4 to i64
  %4 = ptrtoint i64* %arg2 to i64
  %5 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_116d

dec_label_pc_116d:                                ; preds = %dec_label_pc_116d.preheader, %dec_label_pc_116d
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = add i64 %indvars.iv.reload, %5, !insn.addr !26
  %7 = inttoptr i64 %6 to i8*, !insn.addr !27
  %8 = load i8, i8* %7, align 1, !insn.addr !27
  %9 = trunc i64 %indvars.iv.reload to i32
  %10 = srem i32 %9, 8, !insn.addr !28
  %11 = sext i32 %10 to i64, !insn.addr !29
  %12 = add i64 %11, %3, !insn.addr !30
  %13 = inttoptr i64 %12 to i8*, !insn.addr !31
  %14 = load i8, i8* %13, align 1, !insn.addr !31
  %15 = xor i8 %14, %8
  %16 = add i64 %11, %2, !insn.addr !32
  %17 = inttoptr i64 %16 to i8*, !insn.addr !33
  %18 = load i8, i8* %17, align 1, !insn.addr !33
  %19 = add i64 %indvars.iv.reload, %4, !insn.addr !34
  %20 = xor i8 %15, %18
  %21 = inttoptr i64 %19 to i8*, !insn.addr !35
  store i8 %20, i8* %21, align 1, !insn.addr !35
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !25
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !25
  br i1 %exitcond, label %dec_label_pc_11e2, label %dec_label_pc_116d, !insn.addr !25

dec_label_pc_11e2:                                ; preds = %dec_label_pc_116d, %dec_label_pc_1149
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_116d, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11e6:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !37
  %0 = ptrtoint i64* %arg2 to i64
  %1 = trunc i64 %arg3 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1202

dec_label_pc_1202:                                ; preds = %dec_label_pc_1202, %dec_label_pc_11e6
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !38
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !39
  %5 = inttoptr i64 %2 to i8*, !insn.addr !40
  store i8 %4, i8* %5, align 1, !insn.addr !40
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_1228, label %dec_label_pc_1202, !insn.addr !41

dec_label_pc_1228:                                ; preds = %dec_label_pc_1202
  ret i64 %2, !insn.addr !42

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_122c:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-28 = alloca i64, align 8
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  store i64 -1167088091436534766, i64* %stack_var_-56, align 8, !insn.addr !45
  store i64 8603657889541918976, i64* %stack_var_-48, align 8, !insn.addr !46
  store i64 8022916924116329800, i64* %stack_var_-40, align 8, !insn.addr !47
  %1 = call i64 @des_cbc_encrypt(i64* nonnull %stack_var_-40, i64* nonnull %stack_var_-28, i64 11, i64* nonnull %stack_var_-56, i64* nonnull %stack_var_-48), !insn.addr !48
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %3 = icmp eq i64 %0, %2, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %3, label %dec_label_pc_12b0, label %dec_label_pc_12ab, !insn.addr !50

dec_label_pc_12ab:                                ; preds = %dec_label_pc_122c
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_12b0, !insn.addr !51

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_122c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12b2:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  store i64 8022916924116329800, i64* %stack_var_-68, align 8, !insn.addr !55
  %1 = call i64 @sha256(i64* nonnull %stack_var_-68, i64* nonnull %stack_var_-56, i64 11), !insn.addr !56
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %3 = icmp eq i64 %0, %2, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %3, label %dec_label_pc_130f, label %dec_label_pc_130a, !insn.addr !58

dec_label_pc_130a:                                ; preds = %dec_label_pc_12b2
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_130f, !insn.addr !59

dec_label_pc_130f:                                ; preds = %dec_label_pc_130a, %dec_label_pc_12b2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1311:
  %0 = call i64 @function_bad(), !insn.addr !61
  %1 = call i64 @function_good(), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 4, 3, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1334:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 13, 12, 11, 10, 3, 4, 6, 5, 0, 14, 7 }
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
!24 = !{i64 4573}
!25 = !{i64 4576}
!26 = !{i64 4471}
!27 = !{i64 4474}
!28 = !{i64 4493}
!29 = !{i64 4497}
!30 = !{i64 4504}
!31 = !{i64 4507}
!32 = !{i64 4541}
!33 = !{i64 4544}
!34 = !{i64 4557}
!35 = !{i64 4564}
!36 = !{i64 4581}
!37 = !{i64 4582}
!38 = !{i64 4630}
!39 = !{i64 4633}
!40 = !{i64 4636}
!41 = !{i64 4646}
!42 = !{i64 4651}
!43 = !{i64 4652}
!44 = !{i64 4664}
!45 = !{i64 4689}
!46 = !{i64 4703}
!47 = !{i64 4717}
!48 = !{i64 4758}
!49 = !{i64 4768}
!50 = !{i64 4777}
!51 = !{i64 4779}
!52 = !{i64 4785}
!53 = !{i64 4786}
!54 = !{i64 4798}
!55 = !{i64 4823}
!56 = !{i64 4853}
!57 = !{i64 4863}
!58 = !{i64 4872}
!59 = !{i64 4874}
!60 = !{i64 4880}
!61 = !{i64 4894}
!62 = !{i64 4904}
!63 = !{i64 4915}
!64 = !{i64 4928}
