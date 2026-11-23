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
  %3 = call i32 @__libc_start_main(i64 4831, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @rc2_ecb_encrypt(i64* %arg1, i64 %arg2, i64* %arg3, i64* %arg4) local_unnamed_addr {
dec_label_pc_1149:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !23
  %indvars.iv.reg2mem = alloca i64, !insn.addr !23
  %0 = trunc i64 %arg2 to i32, !insn.addr !24
  %1 = icmp sgt i32 %0, 0, !insn.addr !25
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !25
  br i1 %1, label %dec_label_pc_1169.preheader, label %dec_label_pc_11b9, !insn.addr !25

dec_label_pc_1169.preheader:                      ; preds = %dec_label_pc_1149
  %2 = ptrtoint i64* %arg4 to i64
  %3 = ptrtoint i64* %arg3 to i64
  %4 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1169

dec_label_pc_1169:                                ; preds = %dec_label_pc_1169.preheader, %dec_label_pc_1169
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %indvars.iv.reload, %4, !insn.addr !26
  %6 = inttoptr i64 %5 to i8*, !insn.addr !27
  %7 = load i8, i8* %6, align 1, !insn.addr !27
  %8 = trunc i64 %indvars.iv.reload to i32
  %9 = srem i32 %8, 8, !insn.addr !28
  %10 = sext i32 %9 to i64, !insn.addr !29
  %11 = add i64 %10, %3, !insn.addr !30
  %12 = inttoptr i64 %11 to i8*, !insn.addr !31
  %13 = load i8, i8* %12, align 1, !insn.addr !31
  %14 = add i64 %indvars.iv.reload, %2, !insn.addr !32
  %15 = xor i8 %13, %7
  %16 = inttoptr i64 %14 to i8*, !insn.addr !33
  store i8 %15, i8* %16, align 1, !insn.addr !33
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !25
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !25
  br i1 %exitcond, label %dec_label_pc_11b9, label %dec_label_pc_1169, !insn.addr !25

dec_label_pc_11b9:                                ; preds = %dec_label_pc_1169, %dec_label_pc_1149
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !34

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1169, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11bd:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !35
  %0 = ptrtoint i64* %arg3 to i64
  %1 = trunc i64 %arg2 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11d9

dec_label_pc_11d9:                                ; preds = %dec_label_pc_11d9, %dec_label_pc_11bd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !36
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !37
  %5 = inttoptr i64 %2 to i8*, !insn.addr !38
  store i8 %4, i8* %5, align 1, !insn.addr !38
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !39
  br i1 %exitcond, label %dec_label_pc_11ff, label %dec_label_pc_11d9, !insn.addr !39

dec_label_pc_11ff:                                ; preds = %dec_label_pc_11d9
  ret i64 %2, !insn.addr !40

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1203:
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %stack_var_-42 = alloca i64, align 8
  %stack_var_-51 = alloca i64, align 8
  %stack_var_-30 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !42
  store i64 8532478965287118163, i64* %stack_var_-30, align 8, !insn.addr !43
  store i64 4050765991979987505, i64* %stack_var_-51, align 8, !insn.addr !44
  %1 = call i64 @rc2_ecb_encrypt(i64* nonnull %stack_var_-30, i64 12, i64* nonnull %stack_var_-51, i64* nonnull %stack_var_-42), !insn.addr !45
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %3 = icmp eq i64 %0, %2, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %3, label %dec_label_pc_127a, label %dec_label_pc_1275, !insn.addr !47

dec_label_pc_1275:                                ; preds = %dec_label_pc_1203
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_127a, !insn.addr !48

dec_label_pc_127a:                                ; preds = %dec_label_pc_1275, %dec_label_pc_1203
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_127c:
  %rax.0.reg2mem = alloca i64, !insn.addr !50
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-70 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !51
  store i64 8532478965287118163, i64* %stack_var_-70, align 8, !insn.addr !52
  %1 = call i64 @sha256(i64* nonnull %stack_var_-70, i64 12, i64* nonnull %stack_var_-56), !insn.addr !53
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %3 = icmp eq i64 %0, %2, !insn.addr !54
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %3, label %dec_label_pc_12dd, label %dec_label_pc_12d8, !insn.addr !55

dec_label_pc_12d8:                                ; preds = %dec_label_pc_127c
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !56
  br label %dec_label_pc_12dd, !insn.addr !56

dec_label_pc_12dd:                                ; preds = %dec_label_pc_12d8, %dec_label_pc_127c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !57

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12df:
  %0 = call i64 @function_bad(), !insn.addr !58
  %1 = call i64 @function_good(), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 4, 3, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 12, 11, 10, 3, 4, 6, 5, 0, 13, 7 }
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
!24 = !{i64 4532}
!25 = !{i64 4535}
!26 = !{i64 4467}
!27 = !{i64 4470}
!28 = !{i64 4489}
!29 = !{i64 4493}
!30 = !{i64 4500}
!31 = !{i64 4503}
!32 = !{i64 4516}
!33 = !{i64 4523}
!34 = !{i64 4540}
!35 = !{i64 4541}
!36 = !{i64 4589}
!37 = !{i64 4592}
!38 = !{i64 4595}
!39 = !{i64 4605}
!40 = !{i64 4610}
!41 = !{i64 4611}
!42 = !{i64 4623}
!43 = !{i64 4648}
!44 = !{i64 4676}
!45 = !{i64 4704}
!46 = !{i64 4714}
!47 = !{i64 4723}
!48 = !{i64 4725}
!49 = !{i64 4731}
!50 = !{i64 4732}
!51 = !{i64 4744}
!52 = !{i64 4769}
!53 = !{i64 4803}
!54 = !{i64 4813}
!55 = !{i64 4822}
!56 = !{i64 4824}
!57 = !{i64 4830}
!58 = !{i64 4844}
!59 = !{i64 4854}
!60 = !{i64 4865}
!61 = !{i64 4880}
