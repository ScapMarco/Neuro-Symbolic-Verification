source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [21 x i8] c"Weak crypto result: \00"
@global_var_2019 = constant [5 x i8] c"%02x\00"
@global_var_201e = constant [23 x i8] c"Strong crypto result: \00"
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

define i32 @function_1090(i32 %c) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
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
  %3 = call i32 @__libc_start_main(i64 5167, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @mdc2_update(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11c9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !27
  %storemerge2.reg2mem = alloca i64, !insn.addr !27
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = call i64* @memset(i64* %arg3, i32 0, i32 16), !insn.addr !28
  %3 = icmp eq i64 %arg2, 0, !insn.addr !29
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !30
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %3, label %dec_label_pc_1235, label %dec_label_pc_1201, !insn.addr !30

dec_label_pc_1201:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_1201
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %4 = add i64 %storemerge2.reload, %1, !insn.addr !31
  %5 = inttoptr i64 %4 to i8*, !insn.addr !32
  %6 = load i8, i8* %5, align 1, !insn.addr !32
  %7 = add i64 %storemerge2.reload, %0, !insn.addr !33
  %8 = xor i8 %6, 85
  %9 = inttoptr i64 %7 to i8*, !insn.addr !34
  store i8 %8, i8* %9, align 1, !insn.addr !34
  %10 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !35
  %11 = icmp ult i64 %10, %arg2, !insn.addr !29
  %12 = icmp ult i64 %10, 16
  %or.cond = icmp eq i1 %11, %12
  store i64 %10, i64* %storemerge2.reg2mem, !insn.addr !30
  store i64 %10, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %or.cond, label %dec_label_pc_1201, label %dec_label_pc_1235, !insn.addr !30

dec_label_pc_1235:                                ; preds = %dec_label_pc_1201, %dec_label_pc_11c9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64 %10, { 0, 1, 3, 2 }
  uselistorder i64 %storemerge2.reload, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1201, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1238:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !37
  %storemerge2.reg2mem = alloca i64, !insn.addr !37
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = call i64* @memset(i64* %arg3, i32 0, i32 32), !insn.addr !38
  %3 = icmp eq i64 %arg2, 0, !insn.addr !39
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !40
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !40
  br i1 %3, label %dec_label_pc_12a4, label %dec_label_pc_1270, !insn.addr !40

dec_label_pc_1270:                                ; preds = %dec_label_pc_1238, %dec_label_pc_1270
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %4 = add i64 %storemerge2.reload, %1, !insn.addr !41
  %5 = inttoptr i64 %4 to i8*, !insn.addr !42
  %6 = load i8, i8* %5, align 1, !insn.addr !42
  %7 = add i64 %storemerge2.reload, %0, !insn.addr !43
  %8 = xor i8 %6, -86, !insn.addr !44
  %9 = inttoptr i64 %7 to i8*, !insn.addr !45
  store i8 %8, i8* %9, align 1, !insn.addr !45
  %10 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !46
  %11 = icmp ult i64 %10, %arg2, !insn.addr !39
  %12 = icmp ult i64 %10, 32
  %or.cond = icmp eq i1 %11, %12
  store i64 %10, i64* %storemerge2.reg2mem, !insn.addr !40
  store i64 %10, i64* %storemerge.lcssa.reg2mem, !insn.addr !40
  br i1 %or.cond, label %dec_label_pc_1270, label %dec_label_pc_12a4, !insn.addr !40

dec_label_pc_12a4:                                ; preds = %dec_label_pc_1270, %dec_label_pc_1238
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !47

; uselistorder directives
  uselistorder i64 %10, { 0, 1, 3, 2 }
  uselistorder i64 %storemerge2.reload, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_1270, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_12a7:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv.reg2mem = alloca i64, !insn.addr !48
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-55 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !49
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !50
  store i64 8532478965287118195, i64* %stack_var_-55, align 8, !insn.addr !51
  %2 = bitcast i64* %stack_var_-55 to i8*, !insn.addr !52
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !52
  %4 = sext i32 %3 to i64, !insn.addr !52
  %5 = call i64 @mdc2_update(i64* nonnull %stack_var_-55, i64 %4, i64* nonnull %stack_var_-40), !insn.addr !53
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !54
  %7 = add i64 %0, -32, !insn.addr !55
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_131d

dec_label_pc_131d:                                ; preds = %dec_label_pc_131d, %dec_label_pc_12a7
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = add i64 %7, %indvars.iv.reload, !insn.addr !55
  %9 = inttoptr i64 %8 to i8*, !insn.addr !55
  %10 = load i8, i8* %9, align 1, !insn.addr !55
  %11 = zext i8 %10 to i32, !insn.addr !56
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2019, i64 0, i64 0), i32 %11), !insn.addr !57
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !58
  br i1 %exitcond, label %dec_label_pc_134a, label %dec_label_pc_131d, !insn.addr !58

dec_label_pc_134a:                                ; preds = %dec_label_pc_131d
  %13 = call i32 @putchar(i32 10), !insn.addr !59
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %15 = icmp eq i64 %1, %14, !insn.addr !60
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %15, label %dec_label_pc_1369, label %dec_label_pc_1364, !insn.addr !61

dec_label_pc_1364:                                ; preds = %dec_label_pc_134a
  call void @__stack_chk_fail(), !insn.addr !62
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_1369, !insn.addr !62

dec_label_pc_1369:                                ; preds = %dec_label_pc_1364, %dec_label_pc_134a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_136b:
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %indvars.iv.reg2mem = alloca i64, !insn.addr !64
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !65
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !66
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !67
  %2 = bitcast i64* %stack_var_-71 to i8*, !insn.addr !68
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !68
  %4 = sext i32 %3 to i64, !insn.addr !68
  %5 = call i64 @sha256(i64* nonnull %stack_var_-71, i64 %4, i64* nonnull %stack_var_-56), !insn.addr !69
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !70
  %7 = add i64 %0, -48, !insn.addr !71
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13e1

dec_label_pc_13e1:                                ; preds = %dec_label_pc_13e1, %dec_label_pc_136b
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = add i64 %7, %indvars.iv.reload, !insn.addr !71
  %9 = inttoptr i64 %8 to i8*, !insn.addr !71
  %10 = load i8, i8* %9, align 1, !insn.addr !71
  %11 = zext i8 %10 to i32, !insn.addr !72
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2019, i64 0, i64 0), i32 %11), !insn.addr !73
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !74
  br i1 %exitcond, label %dec_label_pc_140e, label %dec_label_pc_13e1, !insn.addr !74

dec_label_pc_140e:                                ; preds = %dec_label_pc_13e1
  %13 = call i32 @putchar(i32 10), !insn.addr !75
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %15 = icmp eq i64 %1, %14, !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %15, label %dec_label_pc_142d, label %dec_label_pc_1428, !insn.addr !77

dec_label_pc_1428:                                ; preds = %dec_label_pc_140e
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_142d, !insn.addr !78

dec_label_pc_142d:                                ; preds = %dec_label_pc_1428, %dec_label_pc_140e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 1, 2, 0, 4 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_142f:
  %0 = call i64 @function_bad(), !insn.addr !80
  %1 = call i64 @function_good(), !insn.addr !81
  ret i64 0, !insn.addr !82

; uselistorder directives
  uselistorder i64 0, { 9, 0, 1, 13, 14, 2, 15, 16, 3, 17, 18, 4, 5, 11, 6, 7, 12, 20, 10, 8, 21, 19 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1454:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !83

; uselistorder directives
  uselistorder i32 1, { 1, 13, 12, 11, 3, 2, 16, 15, 14, 5, 4, 7, 6, 9, 8, 0, 17, 10 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!28 = !{i64 4594}
!29 = !{i64 4648}
!30 = !{i64 4652}
!31 = !{i64 4617}
!32 = !{i64 4620}
!33 = !{i64 4631}
!34 = !{i64 4637}
!35 = !{i64 4639}
!36 = !{i64 4663}
!37 = !{i64 4664}
!38 = !{i64 4705}
!39 = !{i64 4759}
!40 = !{i64 4763}
!41 = !{i64 4728}
!42 = !{i64 4731}
!43 = !{i64 4742}
!44 = !{i64 4745}
!45 = !{i64 4748}
!46 = !{i64 4750}
!47 = !{i64 4774}
!48 = !{i64 4775}
!49 = !{i64 4780}
!50 = !{i64 4787}
!51 = !{i64 4812}
!52 = !{i64 4837}
!53 = !{i64 4859}
!54 = !{i64 4879}
!55 = !{i64 4898}
!56 = !{i64 4906}
!57 = !{i64 4923}
!58 = !{i64 4936}
!59 = !{i64 4943}
!60 = !{i64 4953}
!61 = !{i64 4962}
!62 = !{i64 4964}
!63 = !{i64 4970}
!64 = !{i64 4971}
!65 = !{i64 4976}
!66 = !{i64 4983}
!67 = !{i64 5008}
!68 = !{i64 5033}
!69 = !{i64 5055}
!70 = !{i64 5075}
!71 = !{i64 5094}
!72 = !{i64 5102}
!73 = !{i64 5119}
!74 = !{i64 5132}
!75 = !{i64 5139}
!76 = !{i64 5149}
!77 = !{i64 5158}
!78 = !{i64 5160}
!79 = !{i64 5166}
!80 = !{i64 5180}
!81 = !{i64 5190}
!82 = !{i64 5201}
!83 = !{i64 5216}
