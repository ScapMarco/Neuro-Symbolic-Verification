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
  %3 = call i32 @__libc_start_main(i64 4885, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @rc2_encrypt(i64* %arg1, i64 %arg2, i64* %arg3, i64* %arg4) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg2 to i32, !insn.addr !25
  %1 = icmp sgt i32 %0, 0, !insn.addr !26
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %1, label %dec_label_pc_1189.preheader, label %dec_label_pc_11d9, !insn.addr !26

dec_label_pc_1189.preheader:                      ; preds = %dec_label_pc_1169
  %2 = ptrtoint i64* %arg4 to i64
  %3 = ptrtoint i64* %arg3 to i64
  %4 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1189

dec_label_pc_1189:                                ; preds = %dec_label_pc_1189.preheader, %dec_label_pc_1189
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %indvars.iv.reload, %4, !insn.addr !27
  %6 = inttoptr i64 %5 to i8*, !insn.addr !28
  %7 = load i8, i8* %6, align 1, !insn.addr !28
  %8 = trunc i64 %indvars.iv.reload to i32
  %9 = srem i32 %8, 8, !insn.addr !29
  %10 = sext i32 %9 to i64, !insn.addr !30
  %11 = add i64 %10, %3, !insn.addr !31
  %12 = inttoptr i64 %11 to i8*, !insn.addr !32
  %13 = load i8, i8* %12, align 1, !insn.addr !32
  %14 = add i64 %indvars.iv.reload, %2, !insn.addr !33
  %15 = xor i8 %13, %7
  %16 = inttoptr i64 %14 to i8*, !insn.addr !34
  store i8 %15, i8* %16, align 1, !insn.addr !34
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !26
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %exitcond, label %dec_label_pc_11d9, label %dec_label_pc_1189, !insn.addr !26

dec_label_pc_11d9:                                ; preds = %dec_label_pc_1189, %dec_label_pc_1169
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !35

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 1, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1189, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11dd:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !36
  %0 = ptrtoint i64* %arg3 to i64
  %1 = trunc i64 %arg2 to i8
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11f9

dec_label_pc_11f9:                                ; preds = %dec_label_pc_11f9, %dec_label_pc_11dd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %0, !insn.addr !37
  %3 = trunc i64 %indvars.iv.reload to i8
  %4 = add i8 %3, %1, !insn.addr !38
  %5 = inttoptr i64 %2 to i8*, !insn.addr !39
  store i8 %4, i8* %5, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !40
  br i1 %exitcond, label %dec_label_pc_121f, label %dec_label_pc_11f9, !insn.addr !40

dec_label_pc_121f:                                ; preds = %dec_label_pc_11f9
  ret i64 %2, !insn.addr !41

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1223:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-65 = alloca i64, align 8
  %stack_var_-55 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  store i64 8532478965287118163, i64* %stack_var_-55, align 8, !insn.addr !44
  store i64 7308062799398397299, i64* %stack_var_-65, align 8, !insn.addr !45
  %1 = bitcast i64* %stack_var_-55 to i8*, !insn.addr !46
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !46
  %3 = zext i32 %2 to i64, !insn.addr !47
  %4 = call i64 @rc2_encrypt(i64* nonnull %stack_var_-55, i64 %3, i64* nonnull %stack_var_-65, i64* nonnull %stack_var_-40), !insn.addr !48
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %6 = icmp eq i64 %0, %5, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %6, label %dec_label_pc_12a5, label %dec_label_pc_12a0, !insn.addr !50

dec_label_pc_12a0:                                ; preds = %dec_label_pc_1223
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_12a5, !insn.addr !51

dec_label_pc_12a5:                                ; preds = %dec_label_pc_12a0, %dec_label_pc_1223
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12a7:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  store i64 8532478965287118163, i64* %stack_var_-71, align 8, !insn.addr !55
  %1 = bitcast i64* %stack_var_-71 to i8*, !insn.addr !56
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !56
  %3 = zext i32 %2 to i64, !insn.addr !57
  %4 = call i64 @sha256(i64* nonnull %stack_var_-71, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !58
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %6 = icmp eq i64 %0, %5, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %6, label %dec_label_pc_1313, label %dec_label_pc_130e, !insn.addr !60

dec_label_pc_130e:                                ; preds = %dec_label_pc_12a7
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_1313, !insn.addr !61

dec_label_pc_1313:                                ; preds = %dec_label_pc_130e, %dec_label_pc_12a7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1315:
  %0 = call i64 @function_bad(), !insn.addr !63
  %1 = call i64 @function_good(), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 4, 3, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1338:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 12, 11, 10, 3, 4, 6, 5, 0, 13, 7 }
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
!25 = !{i64 4564}
!26 = !{i64 4567}
!27 = !{i64 4499}
!28 = !{i64 4502}
!29 = !{i64 4521}
!30 = !{i64 4525}
!31 = !{i64 4532}
!32 = !{i64 4535}
!33 = !{i64 4548}
!34 = !{i64 4555}
!35 = !{i64 4572}
!36 = !{i64 4573}
!37 = !{i64 4621}
!38 = !{i64 4624}
!39 = !{i64 4627}
!40 = !{i64 4637}
!41 = !{i64 4642}
!42 = !{i64 4643}
!43 = !{i64 4655}
!44 = !{i64 4680}
!45 = !{i64 4708}
!46 = !{i64 4725}
!47 = !{i64 4730}
!48 = !{i64 4747}
!49 = !{i64 4757}
!50 = !{i64 4766}
!51 = !{i64 4768}
!52 = !{i64 4774}
!53 = !{i64 4775}
!54 = !{i64 4787}
!55 = !{i64 4812}
!56 = !{i64 4837}
!57 = !{i64 4852}
!58 = !{i64 4857}
!59 = !{i64 4867}
!60 = !{i64 4876}
!61 = !{i64 4878}
!62 = !{i64 4884}
!63 = !{i64 4898}
!64 = !{i64 4908}
!65 = !{i64 4919}
!66 = !{i64 4932}
