source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [28 x i8] c"Weak crypto applied to: %s\0A\00"
@global_var_2020 = constant [21 x i8] c"Secure hash computed\00"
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

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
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
  %3 = call i32 @__libc_start_main(i64 5001, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @rc2_decrypt(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11c9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !27
  %indvars.iv.reg2mem = alloca i64, !insn.addr !27
  %0 = trunc i64 %arg2 to i32, !insn.addr !28
  %1 = icmp sgt i32 %0, 0, !insn.addr !29
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !29
  br i1 %1, label %dec_label_pc_11e1.preheader, label %dec_label_pc_120f, !insn.addr !29

dec_label_pc_11e1.preheader:                      ; preds = %dec_label_pc_11c9
  %2 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11e1

dec_label_pc_11e1:                                ; preds = %dec_label_pc_11e1.preheader, %dec_label_pc_11e1
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = add i64 %indvars.iv.reload, %2, !insn.addr !30
  %4 = inttoptr i64 %3 to i8*, !insn.addr !31
  %5 = load i8, i8* %4, align 1, !insn.addr !31
  %6 = xor i8 %5, 66
  store i8 %6, i8* %4, align 1, !insn.addr !32
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !29
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !29
  br i1 %exitcond, label %dec_label_pc_120f, label %dec_label_pc_11e1, !insn.addr !29

dec_label_pc_120f:                                ; preds = %dec_label_pc_11e1, %dec_label_pc_11c9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !33

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_11e1, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1213:
  %0 = call i64* @memset(i64* %arg3, i32 66, i32 32), !insn.addr !34
  %1 = ptrtoint i64* %0 to i64, !insn.addr !34
  ret i64 %1, !insn.addr !35
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1243:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  store i64 8532478965287118163, i64* %stack_var_-56, align 8, !insn.addr !38
  %1 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !39
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !39
  %3 = zext i32 %2 to i64, !insn.addr !40
  %4 = call i64 @rc2_decrypt(i64* nonnull %stack_var_-56, i64 %3), !insn.addr !41
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-56), !insn.addr !42
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %7 = icmp eq i64 %0, %6, !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %7, label %dec_label_pc_12e6, label %dec_label_pc_12e1, !insn.addr !44

dec_label_pc_12e1:                                ; preds = %dec_label_pc_1243
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_12e6, !insn.addr !45

dec_label_pc_12e6:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_1243
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12e8:
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !48
  store i64 8532478965287118163, i64* %stack_var_-56, align 8, !insn.addr !49
  %1 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !50
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !50
  %3 = zext i32 %2 to i64, !insn.addr !51
  %4 = call i64 @sha256(i64* nonnull %stack_var_-56, i64 %3, i64* nonnull %stack_var_-88), !insn.addr !52
  %5 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !53
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %7 = icmp eq i64 %0, %6, !insn.addr !54
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %7, label %dec_label_pc_1387, label %dec_label_pc_1382, !insn.addr !55

dec_label_pc_1382:                                ; preds = %dec_label_pc_12e8
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !56
  br label %dec_label_pc_1387, !insn.addr !56

dec_label_pc_1387:                                ; preds = %dec_label_pc_1382, %dec_label_pc_12e8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !57

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1389:
  %0 = call i64 @function_bad(), !insn.addr !58
  %1 = call i64 @function_good(), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 5, 0, 7, 8, 1, 9, 10, 3, 2, 12, 6, 4, 13, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 8, 7, 2, 9, 3, 5, 4, 0, 10, 6 }
}

declare i32 @puts(i8*) local_unnamed_addr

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
!28 = !{i64 4618}
!29 = !{i64 4621}
!30 = !{i64 4587}
!31 = !{i64 4590}
!32 = !{i64 4609}
!33 = !{i64 4626}
!34 = !{i64 4667}
!35 = !{i64 4674}
!36 = !{i64 4675}
!37 = !{i64 4687}
!38 = !{i64 4722}
!39 = !{i64 4765}
!40 = !{i64 4780}
!41 = !{i64 4785}
!42 = !{i64 4812}
!43 = !{i64 4822}
!44 = !{i64 4831}
!45 = !{i64 4833}
!46 = !{i64 4839}
!47 = !{i64 4840}
!48 = !{i64 4852}
!49 = !{i64 4887}
!50 = !{i64 4934}
!51 = !{i64 4953}
!52 = !{i64 4958}
!53 = !{i64 4973}
!54 = !{i64 4983}
!55 = !{i64 4992}
!56 = !{i64 4994}
!57 = !{i64 5000}
!58 = !{i64 5014}
!59 = !{i64 5024}
!60 = !{i64 5035}
!61 = !{i64 5048}
