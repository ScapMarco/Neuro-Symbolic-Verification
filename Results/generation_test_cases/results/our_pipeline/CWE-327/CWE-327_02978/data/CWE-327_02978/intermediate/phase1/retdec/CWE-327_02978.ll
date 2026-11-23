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
  %3 = call i32 @__libc_start_main(i64 4901, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @mdc2_update(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !24
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_1186

dec_label_pc_1186:                                ; preds = %dec_label_pc_1186, %dec_label_pc_1169
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = urem i64 %indvars.iv.reload, %arg2
  %3 = add i64 %2, %1, !insn.addr !25
  %4 = inttoptr i64 %3 to i8*, !insn.addr !26
  %5 = load i8, i8* %4, align 1, !insn.addr !26
  %6 = add i8 %5, %storemerge.off07.reload, !insn.addr !27
  %7 = add i64 %indvars.iv.reload, %0, !insn.addr !28
  %8 = inttoptr i64 %7 to i8*, !insn.addr !29
  store i8 %6, i8* %8, align 1, !insn.addr !29
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %9 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !30
  %extract.t = trunc i32 %9 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !31
  store i32 %9, i32* %storemerge.off038.reg2mem, !insn.addr !31
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !31
  br i1 %exitcond, label %dec_label_pc_11d2, label %dec_label_pc_1186, !insn.addr !31

dec_label_pc_11d2:                                ; preds = %dec_label_pc_1186
  ret i64 %7, !insn.addr !32

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11d6:
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !33
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !33
  %indvars.iv.reg2mem = alloca i64, !insn.addr !33
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_11f3

dec_label_pc_11f3:                                ; preds = %dec_label_pc_11f3, %dec_label_pc_11d6
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = urem i64 %indvars.iv.reload, %arg2
  %3 = add i64 %2, %1, !insn.addr !34
  %4 = inttoptr i64 %3 to i8*, !insn.addr !35
  %5 = load i8, i8* %4, align 1, !insn.addr !35
  %6 = mul i8 %storemerge.off07.reload, 2, !insn.addr !36
  %7 = add i8 %5, %6, !insn.addr !37
  %8 = add i64 %indvars.iv.reload, %0, !insn.addr !38
  %9 = inttoptr i64 %8 to i8*, !insn.addr !39
  store i8 %7, i8* %9, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %10 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !40
  %extract.t = trunc i32 %10 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  store i32 %10, i32* %storemerge.off038.reg2mem, !insn.addr !41
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_1241, label %dec_label_pc_11f3, !insn.addr !41

dec_label_pc_1241:                                ; preds = %dec_label_pc_11f3
  ret i64 %8, !insn.addr !42

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1245:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-55 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  store i64 8532478965287118195, i64* %stack_var_-55, align 8, !insn.addr !45
  %1 = bitcast i64* %stack_var_-55 to i8*, !insn.addr !46
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !46
  %3 = sext i32 %2 to i64, !insn.addr !46
  %4 = call i64 @mdc2_update(i64* nonnull %stack_var_-55, i64 %3, i64* nonnull %stack_var_-40), !insn.addr !47
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %6 = icmp eq i64 %0, %5, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %6, label %dec_label_pc_12b3, label %dec_label_pc_12ae, !insn.addr !49

dec_label_pc_12ae:                                ; preds = %dec_label_pc_1245
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_12b3, !insn.addr !50

dec_label_pc_12b3:                                ; preds = %dec_label_pc_12ae, %dec_label_pc_1245
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12b5:
  %rax.0.reg2mem = alloca i64, !insn.addr !52
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !53
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !54
  %1 = bitcast i64* %stack_var_-71 to i8*, !insn.addr !55
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !55
  %3 = sext i32 %2 to i64, !insn.addr !55
  %4 = call i64 @sha256(i64* nonnull %stack_var_-71, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !56
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %6 = icmp eq i64 %0, %5, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %6, label %dec_label_pc_1323, label %dec_label_pc_131e, !insn.addr !58

dec_label_pc_131e:                                ; preds = %dec_label_pc_12b5
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_1323, !insn.addr !59

dec_label_pc_1323:                                ; preds = %dec_label_pc_131e, %dec_label_pc_12b5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1325:
  %0 = call i64 @function_bad(), !insn.addr !61
  %1 = call i64 @function_good(), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 2, 3, 8, 6, 4, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1348:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 12, 11, 2, 14, 13, 3, 16, 6, 5, 4, 17, 9, 8, 7, 0, 15, 10 }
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
!25 = !{i64 4504}
!26 = !{i64 4507}
!27 = !{i64 4516}
!28 = !{i64 4545}
!29 = !{i64 4550}
!30 = !{i64 4552}
!31 = !{i64 4560}
!32 = !{i64 4565}
!33 = !{i64 4566}
!34 = !{i64 4613}
!35 = !{i64 4616}
!36 = !{i64 4625}
!37 = !{i64 4627}
!38 = !{i64 4656}
!39 = !{i64 4661}
!40 = !{i64 4663}
!41 = !{i64 4671}
!42 = !{i64 4676}
!43 = !{i64 4677}
!44 = !{i64 4689}
!45 = !{i64 4714}
!46 = !{i64 4739}
!47 = !{i64 4761}
!48 = !{i64 4771}
!49 = !{i64 4780}
!50 = !{i64 4782}
!51 = !{i64 4788}
!52 = !{i64 4789}
!53 = !{i64 4801}
!54 = !{i64 4826}
!55 = !{i64 4851}
!56 = !{i64 4873}
!57 = !{i64 4883}
!58 = !{i64 4892}
!59 = !{i64 4894}
!60 = !{i64 4900}
!61 = !{i64 4914}
!62 = !{i64 4924}
!63 = !{i64 4935}
!64 = !{i64 4948}
