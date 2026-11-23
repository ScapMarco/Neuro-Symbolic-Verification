source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [19 x i8] c"Weak hash result: \00"
@global_var_2017 = constant [5 x i8] c"%02x\00"
@global_var_201c = constant [21 x i8] c"Strong hash result: \00"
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

define i32 @function_1080(i32 %c) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5124, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @mdc2_init(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11a9:
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !26
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = bitcast i64* %arg1 to i8*, !insn.addr !27
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_11c7

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11c7, %dec_label_pc_11a9
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = call i32 @strlen(i8* %2), !insn.addr !27
  %4 = sext i32 %3 to i64, !insn.addr !27
  %5 = urem i64 %indvars.iv.reload, %4
  %6 = add i64 %5, %1, !insn.addr !28
  %7 = inttoptr i64 %6 to i8*, !insn.addr !29
  %8 = load i8, i8* %7, align 1, !insn.addr !29
  %9 = add i64 %indvars.iv.reload, %0, !insn.addr !30
  %10 = xor i8 %8, %storemerge.off07.reload, !insn.addr !31
  %11 = inttoptr i64 %9 to i8*, !insn.addr !32
  store i8 %10, i8* %11, align 1, !insn.addr !32
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %12 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !33
  %extract.t = trunc i32 %12 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !34
  store i32 %12, i32* %storemerge.off038.reg2mem, !insn.addr !34
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !34
  br i1 %exitcond, label %dec_label_pc_1219, label %dec_label_pc_11c7, !insn.addr !34

dec_label_pc_1219:                                ; preds = %dec_label_pc_11c7
  ret i64 %9, !insn.addr !35

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1221:
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !36
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !36
  %indvars.iv.reg2mem = alloca i64, !insn.addr !36
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = bitcast i64* %arg1 to i8*, !insn.addr !37
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_123f

dec_label_pc_123f:                                ; preds = %dec_label_pc_123f, %dec_label_pc_1221
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = call i32 @strlen(i8* %2), !insn.addr !37
  %4 = sext i32 %3 to i64, !insn.addr !37
  %5 = urem i64 %indvars.iv.reload, %4
  %6 = add i64 %5, %1, !insn.addr !38
  %7 = inttoptr i64 %6 to i8*, !insn.addr !39
  %8 = load i8, i8* %7, align 1, !insn.addr !39
  %9 = add i8 %8, %storemerge.off07.reload, !insn.addr !40
  %10 = add i64 %indvars.iv.reload, %0, !insn.addr !41
  %11 = inttoptr i64 %10 to i8*, !insn.addr !42
  store i8 %9, i8* %11, align 1, !insn.addr !42
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %12 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !43
  %extract.t = trunc i32 %12 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !44
  store i32 %12, i32* %storemerge.off038.reg2mem, !insn.addr !44
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !44
  br i1 %exitcond, label %dec_label_pc_1292, label %dec_label_pc_123f, !insn.addr !44

dec_label_pc_1292:                                ; preds = %dec_label_pc_123f
  ret i64 %10, !insn.addr !45

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_129a:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %indvars.iv.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-55 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !47
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !48
  store i64 8532478965287118195, i64* %stack_var_-55, align 8, !insn.addr !49
  %2 = call i64 @mdc2_init(i64* nonnull %stack_var_-55, i64* nonnull %stack_var_-40), !insn.addr !50
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !51
  %4 = add i64 %0, -32, !insn.addr !52
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1301

dec_label_pc_1301:                                ; preds = %dec_label_pc_1301, %dec_label_pc_129a
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !52
  %6 = inttoptr i64 %5 to i8*, !insn.addr !52
  %7 = load i8, i8* %6, align 1, !insn.addr !52
  %8 = sext i8 %7 to i32, !insn.addr !53
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2017, i64 0, i64 0), i32 %8), !insn.addr !54
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !55
  br i1 %exitcond, label %dec_label_pc_132e, label %dec_label_pc_1301, !insn.addr !55

dec_label_pc_132e:                                ; preds = %dec_label_pc_1301
  %10 = call i32 @putchar(i32 10), !insn.addr !56
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %12 = icmp eq i64 %1, %11, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %12, label %dec_label_pc_134d, label %dec_label_pc_1348, !insn.addr !58

dec_label_pc_1348:                                ; preds = %dec_label_pc_132e
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_134d, !insn.addr !59

dec_label_pc_134d:                                ; preds = %dec_label_pc_1348, %dec_label_pc_132e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_134f:
  %rax.0.reg2mem = alloca i64, !insn.addr !61
  %indvars.iv.reg2mem = alloca i64, !insn.addr !61
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !62
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !63
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !64
  %2 = call i64 @sha256(i64* nonnull %stack_var_-71, i64* nonnull %stack_var_-56), !insn.addr !65
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !66
  %4 = add i64 %0, -48, !insn.addr !67
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13b6

dec_label_pc_13b6:                                ; preds = %dec_label_pc_13b6, %dec_label_pc_134f
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !67
  %6 = inttoptr i64 %5 to i8*, !insn.addr !67
  %7 = load i8, i8* %6, align 1, !insn.addr !67
  %8 = sext i8 %7 to i32, !insn.addr !68
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2017, i64 0, i64 0), i32 %8), !insn.addr !69
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !70
  br i1 %exitcond, label %dec_label_pc_13e3, label %dec_label_pc_13b6, !insn.addr !70

dec_label_pc_13e3:                                ; preds = %dec_label_pc_13b6
  %10 = call i32 @putchar(i32 10), !insn.addr !71
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !72
  %12 = icmp eq i64 %1, %11, !insn.addr !72
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !73
  br i1 %12, label %dec_label_pc_1402, label %dec_label_pc_13fd, !insn.addr !73

dec_label_pc_13fd:                                ; preds = %dec_label_pc_13e3
  call void @__stack_chk_fail(), !insn.addr !74
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_1402, !insn.addr !74

dec_label_pc_1402:                                ; preds = %dec_label_pc_13fd, %dec_label_pc_13e3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !75

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 3, 1, 0, 4 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1404:
  %0 = call i64 @function_bad(), !insn.addr !76
  %1 = call i64 @function_good(), !insn.addr !77
  ret i64 0, !insn.addr !78

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 9, 10, 2, 11, 12, 3, 13, 14, 4, 5, 16, 8, 6, 17, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1428:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !79

; uselistorder directives
  uselistorder i32 1, { 1, 15, 14, 13, 3, 2, 18, 17, 16, 5, 4, 20, 8, 7, 6, 21, 11, 10, 9, 0, 19, 12 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!27 = !{i64 4564}
!28 = !{i64 4593}
!29 = !{i64 4596}
!30 = !{i64 4614}
!31 = !{i64 4617}
!32 = !{i64 4621}
!33 = !{i64 4623}
!34 = !{i64 4631}
!35 = !{i64 4640}
!36 = !{i64 4641}
!37 = !{i64 4684}
!38 = !{i64 4713}
!39 = !{i64 4716}
!40 = !{i64 4724}
!41 = !{i64 4737}
!42 = !{i64 4742}
!43 = !{i64 4744}
!44 = !{i64 4752}
!45 = !{i64 4761}
!46 = !{i64 4762}
!47 = !{i64 4767}
!48 = !{i64 4774}
!49 = !{i64 4799}
!50 = !{i64 4831}
!51 = !{i64 4851}
!52 = !{i64 4870}
!53 = !{i64 4878}
!54 = !{i64 4895}
!55 = !{i64 4908}
!56 = !{i64 4915}
!57 = !{i64 4925}
!58 = !{i64 4934}
!59 = !{i64 4936}
!60 = !{i64 4942}
!61 = !{i64 4943}
!62 = !{i64 4948}
!63 = !{i64 4955}
!64 = !{i64 4980}
!65 = !{i64 5012}
!66 = !{i64 5032}
!67 = !{i64 5051}
!68 = !{i64 5059}
!69 = !{i64 5076}
!70 = !{i64 5089}
!71 = !{i64 5096}
!72 = !{i64 5106}
!73 = !{i64 5115}
!74 = !{i64 5117}
!75 = !{i64 5123}
!76 = !{i64 5137}
!77 = !{i64 5147}
!78 = !{i64 5158}
!79 = !{i64 5172}
