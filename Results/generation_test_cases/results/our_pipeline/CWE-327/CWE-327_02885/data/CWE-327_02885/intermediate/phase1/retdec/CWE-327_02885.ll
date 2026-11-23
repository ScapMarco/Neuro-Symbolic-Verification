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
  %3 = call i32 @__libc_start_main(i64 4841, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @rc2_encrypt(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg3 to i32, !insn.addr !25
  %1 = icmp sgt i32 %0, 0, !insn.addr !26
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %1, label %dec_label_pc_1185.preheader, label %dec_label_pc_11b3, !insn.addr !26

dec_label_pc_1185.preheader:                      ; preds = %dec_label_pc_1169
  %2 = ptrtoint i64* %arg2 to i64
  %3 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1185

dec_label_pc_1185:                                ; preds = %dec_label_pc_1185.preheader, %dec_label_pc_1185
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = add i64 %indvars.iv.reload, %3, !insn.addr !27
  %5 = inttoptr i64 %4 to i8*, !insn.addr !28
  %6 = load i8, i8* %5, align 1, !insn.addr !28
  %7 = add i64 %indvars.iv.reload, %2, !insn.addr !29
  %8 = xor i8 %6, 85
  %9 = inttoptr i64 %7 to i8*, !insn.addr !30
  store i8 %8, i8* %9, align 1, !insn.addr !30
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !26
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %exitcond, label %dec_label_pc_11b3, label %dec_label_pc_1185, !insn.addr !26

dec_label_pc_11b3:                                ; preds = %dec_label_pc_1185, %dec_label_pc_1169
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !31

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1185, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11b7:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %0 = ptrtoint i64* %arg2 to i64
  %1 = trunc i64 %arg3 to i8, !insn.addr !33
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11d3

dec_label_pc_11d3:                                ; preds = %dec_label_pc_11d3, %dec_label_pc_11b7
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = trunc i64 %indvars.iv.reload to i8
  %3 = add i8 %2, %1, !insn.addr !34
  %4 = add i64 %indvars.iv.reload, %0, !insn.addr !35
  %5 = inttoptr i64 %4 to i8*, !insn.addr !36
  store i8 %3, i8* %5, align 1, !insn.addr !36
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !37
  br i1 %exitcond, label %dec_label_pc_1207, label %dec_label_pc_11d3, !insn.addr !37

dec_label_pc_1207:                                ; preds = %dec_label_pc_11d3
  ret i64 %4, !insn.addr !38

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_120b:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-31 = alloca i64, align 8
  %stack_var_-46 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  store i64 8532478965287118195, i64* %stack_var_-46, align 8, !insn.addr !41
  %1 = bitcast i64* %stack_var_-46 to i8*, !insn.addr !42
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !42
  %3 = zext i32 %2 to i64, !insn.addr !43
  %4 = call i64 @rc2_encrypt(i64* nonnull %stack_var_-46, i64* nonnull %stack_var_-31, i64 %3), !insn.addr !44
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %6 = icmp eq i64 %0, %5, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %6, label %dec_label_pc_1278, label %dec_label_pc_1273, !insn.addr !46

dec_label_pc_1273:                                ; preds = %dec_label_pc_120b
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_1278, !insn.addr !47

dec_label_pc_1278:                                ; preds = %dec_label_pc_1273, %dec_label_pc_120b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_127a:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !50
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !51
  %1 = bitcast i64* %stack_var_-71 to i8*, !insn.addr !52
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !52
  %3 = zext i32 %2 to i64, !insn.addr !53
  %4 = call i64 @sha256(i64* nonnull %stack_var_-71, i64* nonnull %stack_var_-56, i64 %3), !insn.addr !54
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %6 = icmp eq i64 %0, %5, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %6, label %dec_label_pc_12e7, label %dec_label_pc_12e2, !insn.addr !56

dec_label_pc_12e2:                                ; preds = %dec_label_pc_127a
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_12e7, !insn.addr !57

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12e2, %dec_label_pc_127a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e9:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 4, 3, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_130c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 11, 10, 3, 4, 6, 5, 0, 12, 7 }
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
!25 = !{i64 4526}
!26 = !{i64 4529}
!27 = !{i64 4495}
!28 = !{i64 4498}
!29 = !{i64 4511}
!30 = !{i64 4517}
!31 = !{i64 4534}
!32 = !{i64 4535}
!33 = !{i64 4566}
!34 = !{i64 4569}
!35 = !{i64 4598}
!36 = !{i64 4603}
!37 = !{i64 4613}
!38 = !{i64 4618}
!39 = !{i64 4619}
!40 = !{i64 4631}
!41 = !{i64 4656}
!42 = !{i64 4681}
!43 = !{i64 4686}
!44 = !{i64 4702}
!45 = !{i64 4712}
!46 = !{i64 4721}
!47 = !{i64 4723}
!48 = !{i64 4729}
!49 = !{i64 4730}
!50 = !{i64 4742}
!51 = !{i64 4767}
!52 = !{i64 4792}
!53 = !{i64 4797}
!54 = !{i64 4813}
!55 = !{i64 4823}
!56 = !{i64 4832}
!57 = !{i64 4834}
!58 = !{i64 4840}
!59 = !{i64 4854}
!60 = !{i64 4864}
!61 = !{i64 4875}
!62 = !{i64 4888}
