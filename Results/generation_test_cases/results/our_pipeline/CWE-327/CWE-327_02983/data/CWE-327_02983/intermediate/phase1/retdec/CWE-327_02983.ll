source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [28 x i8] c"Weak encryption result: %s\0A\00"
@global_var_2020 = constant [24 x i8] c"Strong hash result: %s\0A\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10b0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @strcat(i8* %dest, i8* %src), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5026, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @des_encrypt2(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11a9:
  %storemerge1.reg2mem = alloca i32, !insn.addr !26
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = bitcast i64* %arg1 to i8*, !insn.addr !27
  %3 = call i32 @strlen(i8* %2), !insn.addr !27
  %4 = icmp eq i32 %3, 0, !insn.addr !28
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !29
  br i1 %4, label %dec_label_pc_1204, label %dec_label_pc_11c7, !insn.addr !29

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11a9, %dec_label_pc_11c7
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %5 = sext i32 %storemerge1.reload to i64, !insn.addr !30
  %6 = add i64 %5, %1, !insn.addr !31
  %7 = inttoptr i64 %6 to i8*, !insn.addr !32
  %8 = load i8, i8* %7, align 1, !insn.addr !32
  %9 = add i64 %5, %0, !insn.addr !33
  %10 = xor i8 %8, 85
  %11 = inttoptr i64 %9 to i8*, !insn.addr !34
  store i8 %10, i8* %11, align 1, !insn.addr !34
  %12 = add nuw i32 %storemerge1.reload, 1, !insn.addr !35
  %13 = call i32 @strlen(i8* %2), !insn.addr !27
  %14 = icmp ult i32 %12, %13, !insn.addr !28
  store i32 %12, i32* %storemerge1.reg2mem, !insn.addr !29
  br i1 %14, label %dec_label_pc_11c7, label %dec_label_pc_1204, !insn.addr !29

dec_label_pc_1204:                                ; preds = %dec_label_pc_11c7, %dec_label_pc_11a9
  %15 = call i32 @strlen(i8* %2), !insn.addr !36
  %16 = sext i32 %15 to i64, !insn.addr !36
  %17 = add i64 %16, %0, !insn.addr !37
  %18 = inttoptr i64 %17 to i8*, !insn.addr !38
  store i8 0, i8* %18, align 1, !insn.addr !38
  ret i64 %17, !insn.addr !39

; uselistorder directives
  uselistorder i64 %17, { 1, 0 }
  uselistorder i8* %2, { 0, 2, 1 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_11c7, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1221:
  %.lcssa.reg2mem = alloca i64, !insn.addr !40
  %storemerge1.reg2mem = alloca i32, !insn.addr !40
  %0 = ptrtoint i64* %arg2 to i64
  store i64 26799724893923443, i64* %arg2, align 8, !insn.addr !41
  %1 = bitcast i64* %arg2 to i8*, !insn.addr !42
  %2 = bitcast i64* %arg1 to i8*, !insn.addr !42
  %3 = call i8* @strcat(i8* %1, i8* %2), !insn.addr !42
  %4 = call i32 @strlen(i8* %1), !insn.addr !43
  %5 = icmp eq i32 %4, 0, !insn.addr !44
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !45
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !45
  br i1 %5, label %dec_label_pc_12a2, label %dec_label_pc_1263, !insn.addr !45

dec_label_pc_1263:                                ; preds = %dec_label_pc_1221, %dec_label_pc_1263
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %6 = sext i32 %storemerge1.reload to i64, !insn.addr !46
  %7 = add i64 %6, %0, !insn.addr !47
  %8 = inttoptr i64 %7 to i8*, !insn.addr !48
  %9 = load i8, i8* %8, align 1, !insn.addr !48
  %10 = add i8 %9, 1, !insn.addr !49
  store i8 %10, i8* %8, align 1, !insn.addr !50
  %11 = add nuw i32 %storemerge1.reload, 1, !insn.addr !51
  %12 = call i32 @strlen(i8* %1), !insn.addr !43
  %13 = icmp ult i32 %11, %12, !insn.addr !44
  store i32 %11, i32* %storemerge1.reg2mem, !insn.addr !45
  br i1 %13, label %dec_label_pc_1263, label %dec_label_pc_128b.dec_label_pc_12a2_crit_edge, !insn.addr !45

dec_label_pc_128b.dec_label_pc_12a2_crit_edge:    ; preds = %dec_label_pc_1263
  %phitmp = sext i32 %12 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_12a2

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1221, %dec_label_pc_128b.dec_label_pc_12a2_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !52

; uselistorder directives
  uselistorder i8* %1, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder i32 (i8*)* @strlen, { 4, 0, 3, 2, 1, 5 }
  uselistorder label %dec_label_pc_12a2, { 1, 0 }
  uselistorder label %dec_label_pc_1263, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_12aa:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-135 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  store i64 8532478965287118195, i64* %stack_var_-135, align 8, !insn.addr !55
  %1 = call i64 @des_encrypt2(i64* nonnull %stack_var_-135, i64* nonnull %stack_var_-120), !insn.addr !56
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !57
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %4 = icmp eq i64 %0, %3, !insn.addr !58
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %4, label %dec_label_pc_1324, label %dec_label_pc_131f, !insn.addr !59

dec_label_pc_131f:                                ; preds = %dec_label_pc_12aa
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_1324, !insn.addr !60

dec_label_pc_1324:                                ; preds = %dec_label_pc_131f, %dec_label_pc_12aa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !61
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1326:
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-135 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !63
  store i64 8532478965287118195, i64* %stack_var_-135, align 8, !insn.addr !64
  %1 = call i64 @sha256(i64* nonnull %stack_var_-135, i64* nonnull %stack_var_-120), !insn.addr !65
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !66
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %4 = icmp eq i64 %0, %3, !insn.addr !67
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %4, label %dec_label_pc_13a0, label %dec_label_pc_139b, !insn.addr !68

dec_label_pc_139b:                                ; preds = %dec_label_pc_1326
  call void @__stack_chk_fail(), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_13a0, !insn.addr !69

dec_label_pc_13a0:                                ; preds = %dec_label_pc_139b, %dec_label_pc_1326
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13a2:
  %0 = call i64 @function_bad(), !insn.addr !71
  %1 = call i64 @function_good(), !insn.addr !72
  ret i64 0, !insn.addr !73

; uselistorder directives
  uselistorder i64 0, { 4, 0, 6, 7, 1, 8, 9, 2, 11, 5, 3, 12, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13c8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !74

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 11, 10, 3, 13, 5, 4, 14, 6, 0, 12, 7 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @strcat(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4521}
!27 = !{i64 4602}
!28 = !{i64 4607}
!29 = !{i64 4610}
!30 = !{i64 4554}
!31 = !{i64 4561}
!32 = !{i64 4564}
!33 = !{i64 4577}
!34 = !{i64 4583}
!35 = !{i64 4585}
!36 = !{i64 4619}
!37 = !{i64 4628}
!38 = !{i64 4631}
!39 = !{i64 4640}
!40 = !{i64 4641}
!41 = !{i64 4676}
!42 = !{i64 4693}
!43 = !{i64 4760}
!44 = !{i64 4765}
!45 = !{i64 4768}
!46 = !{i64 4710}
!47 = !{i64 4717}
!48 = !{i64 4720}
!49 = !{i64 4723}
!50 = !{i64 4741}
!51 = !{i64 4743}
!52 = !{i64 4777}
!53 = !{i64 4778}
!54 = !{i64 4790}
!55 = !{i64 4815}
!56 = !{i64 4847}
!57 = !{i64 4874}
!58 = !{i64 4884}
!59 = !{i64 4893}
!60 = !{i64 4895}
!61 = !{i64 4901}
!62 = !{i64 4902}
!63 = !{i64 4914}
!64 = !{i64 4939}
!65 = !{i64 4971}
!66 = !{i64 4998}
!67 = !{i64 5008}
!68 = !{i64 5017}
!69 = !{i64 5019}
!70 = !{i64 5025}
!71 = !{i64 5039}
!72 = !{i64 5049}
!73 = !{i64 5060}
!74 = !{i64 5076}
