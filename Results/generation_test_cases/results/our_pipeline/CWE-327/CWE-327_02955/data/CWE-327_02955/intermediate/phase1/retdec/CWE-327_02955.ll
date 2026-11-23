source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [25 x i8] c"Weak hash result (MD2): \00"
@global_var_2021 = constant [5 x i8] c"%02x\00"
@global_var_2028 = constant [31 x i8] c"Strong hash result (SHA-256): \00"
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

define i32 @function_1070(i32 %c) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 5053, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @mdc2(i64* %arg1, i64* %arg2, i32* %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11a6

dec_label_pc_11a6:                                ; preds = %dec_label_pc_11a6, %dec_label_pc_1189
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %1, !insn.addr !26
  %3 = inttoptr i64 %2 to i8*, !insn.addr !27
  %4 = load i8, i8* %3, align 1, !insn.addr !27
  %5 = add i64 %indvars.iv.reload, %0, !insn.addr !28
  %6 = xor i8 %4, 85
  %7 = inttoptr i64 %5 to i8*, !insn.addr !29
  store i8 %6, i8* %7, align 1, !insn.addr !29
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !30
  br i1 %exitcond, label %dec_label_pc_11d2, label %dec_label_pc_11a6, !insn.addr !30

dec_label_pc_11d2:                                ; preds = %dec_label_pc_11a6
  %8 = ptrtoint i32* %arg3 to i64, !insn.addr !31
  store i32 16, i32* %arg3, align 4, !insn.addr !32
  ret i64 %8, !insn.addr !33

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %arg3, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i32* %arg3) local_unnamed_addr {
dec_label_pc_11df:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11fc

dec_label_pc_11fc:                                ; preds = %dec_label_pc_11fc, %dec_label_pc_11df
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %1, !insn.addr !35
  %3 = inttoptr i64 %2 to i8*, !insn.addr !36
  %4 = load i8, i8* %3, align 1, !insn.addr !36
  %5 = add i64 %indvars.iv.reload, %0, !insn.addr !37
  %6 = xor i8 %4, -86, !insn.addr !38
  %7 = inttoptr i64 %5 to i8*, !insn.addr !39
  store i8 %6, i8* %7, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !40
  br i1 %exitcond, label %dec_label_pc_1228, label %dec_label_pc_11fc, !insn.addr !40

dec_label_pc_1228:                                ; preds = %dec_label_pc_11fc
  %8 = ptrtoint i32* %arg3 to i64, !insn.addr !41
  store i32 32, i32* %arg3, align 4, !insn.addr !42
  ret i64 %8, !insn.addr !43

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %arg3, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1235:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %storemerge1.reg2mem = alloca i32, !insn.addr !44
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-64 = alloca i32, align 4
  %stack_var_-54 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 6278066737626506568, i64* %stack_var_-54, align 8, !insn.addr !46
  store i32 0, i32* %stack_var_-64, align 4, !insn.addr !47
  %1 = call i64 @mdc2(i64* nonnull %stack_var_-54, i64* nonnull %stack_var_-40, i32* nonnull %stack_var_-64), !insn.addr !48
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !49
  %3 = load i32, i32* %stack_var_-64, align 4, !insn.addr !50
  %4 = icmp eq i32 %3, 0, !insn.addr !51
  br i1 %4, label %dec_label_pc_12d8, label %dec_label_pc_12a7.lr.ph, !insn.addr !52

dec_label_pc_12a7.lr.ph:                          ; preds = %dec_label_pc_1235
  %5 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !53
  %6 = add i64 %5, -32, !insn.addr !54
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_12a7

dec_label_pc_12a7:                                ; preds = %dec_label_pc_12a7.lr.ph, %dec_label_pc_12a7
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %7 = sext i32 %storemerge1.reload to i64, !insn.addr !55
  %8 = add i64 %6, %7, !insn.addr !54
  %9 = inttoptr i64 %8 to i8*, !insn.addr !54
  %10 = load i8, i8* %9, align 1, !insn.addr !54
  %11 = zext i8 %10 to i32, !insn.addr !56
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2021, i64 0, i64 0), i32 %11), !insn.addr !57
  %13 = add nuw i32 %storemerge1.reload, 1, !insn.addr !58
  %14 = load i32, i32* %stack_var_-64, align 4, !insn.addr !50
  %15 = icmp ult i32 %13, %14, !insn.addr !51
  store i32 %13, i32* %storemerge1.reg2mem, !insn.addr !52
  br i1 %15, label %dec_label_pc_12a7, label %dec_label_pc_12d8, !insn.addr !52

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a7, %dec_label_pc_1235
  %16 = call i32 @putchar(i32 10), !insn.addr !59
  %17 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %18 = icmp eq i64 %0, %17, !insn.addr !60
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %18, label %dec_label_pc_12f7, label %dec_label_pc_12f2, !insn.addr !61

dec_label_pc_12f2:                                ; preds = %dec_label_pc_12d8
  call void @__stack_chk_fail(), !insn.addr !62
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_12f7, !insn.addr !62

dec_label_pc_12f7:                                ; preds = %dec_label_pc_12f2, %dec_label_pc_12d8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i32* %stack_var_-64, { 2, 0, 1, 3 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12a7, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12f9:
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %storemerge1.reg2mem = alloca i32, !insn.addr !64
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-80 = alloca i32, align 4
  %stack_var_-70 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !65
  store i64 6278066737626506568, i64* %stack_var_-70, align 8, !insn.addr !66
  store i32 0, i32* %stack_var_-80, align 4, !insn.addr !67
  %1 = call i64 @sha256(i64* nonnull %stack_var_-70, i64* nonnull %stack_var_-56, i32* nonnull %stack_var_-80), !insn.addr !68
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !69
  %3 = load i32, i32* %stack_var_-80, align 4, !insn.addr !70
  %4 = icmp eq i32 %3, 0, !insn.addr !71
  br i1 %4, label %dec_label_pc_139c, label %dec_label_pc_136b.lr.ph, !insn.addr !72

dec_label_pc_136b.lr.ph:                          ; preds = %dec_label_pc_12f9
  %5 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !73
  %6 = add i64 %5, -48, !insn.addr !74
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_136b

dec_label_pc_136b:                                ; preds = %dec_label_pc_136b.lr.ph, %dec_label_pc_136b
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %7 = sext i32 %storemerge1.reload to i64, !insn.addr !75
  %8 = add i64 %6, %7, !insn.addr !74
  %9 = inttoptr i64 %8 to i8*, !insn.addr !74
  %10 = load i8, i8* %9, align 1, !insn.addr !74
  %11 = zext i8 %10 to i32, !insn.addr !76
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2021, i64 0, i64 0), i32 %11), !insn.addr !77
  %13 = add nuw i32 %storemerge1.reload, 1, !insn.addr !78
  %14 = load i32, i32* %stack_var_-80, align 4, !insn.addr !70
  %15 = icmp ult i32 %13, %14, !insn.addr !71
  store i32 %13, i32* %storemerge1.reg2mem, !insn.addr !72
  br i1 %15, label %dec_label_pc_136b, label %dec_label_pc_139c, !insn.addr !72

dec_label_pc_139c:                                ; preds = %dec_label_pc_136b, %dec_label_pc_12f9
  %16 = call i32 @putchar(i32 10), !insn.addr !79
  %17 = call i64 @__readfsqword(i64 40), !insn.addr !80
  %18 = icmp eq i64 %0, %17, !insn.addr !80
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !81
  br i1 %18, label %dec_label_pc_13bb, label %dec_label_pc_13b6, !insn.addr !81

dec_label_pc_13b6:                                ; preds = %dec_label_pc_139c
  call void @__stack_chk_fail(), !insn.addr !82
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !82
  br label %dec_label_pc_13bb, !insn.addr !82

dec_label_pc_13bb:                                ; preds = %dec_label_pc_13b6, %dec_label_pc_139c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !83

; uselistorder directives
  uselistorder i32* %stack_var_-80, { 2, 0, 1, 3 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 3, 0, 4 }
  uselistorder i32 0, { 0, 2, 4, 1, 3, 5 }
  uselistorder label %dec_label_pc_136b, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13bd:
  %0 = call i64 @function_bad(), !insn.addr !84
  %1 = call i64 @function_good(), !insn.addr !85
  ret i64 0, !insn.addr !86

; uselistorder directives
  uselistorder i64 0, { 5, 0, 7, 8, 1, 9, 10, 11, 12, 2, 3, 14, 6, 4, 15, 13 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !87

; uselistorder directives
  uselistorder i32 1, { 1, 18, 12, 11, 10, 9, 3, 2, 19, 16, 15, 14, 13, 5, 4, 6, 7, 0, 17, 8 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!26 = !{i64 4528}
!27 = !{i64 4531}
!28 = !{i64 4544}
!29 = !{i64 4550}
!30 = !{i64 4560}
!31 = !{i64 4562}
!32 = !{i64 4566}
!33 = !{i64 4574}
!34 = !{i64 4575}
!35 = !{i64 4614}
!36 = !{i64 4617}
!37 = !{i64 4630}
!38 = !{i64 4633}
!39 = !{i64 4636}
!40 = !{i64 4646}
!41 = !{i64 4648}
!42 = !{i64 4652}
!43 = !{i64 4660}
!44 = !{i64 4661}
!45 = !{i64 4673}
!46 = !{i64 4698}
!47 = !{i64 4716}
!48 = !{i64 4741}
!49 = !{i64 4761}
!50 = !{i64 4817}
!51 = !{i64 4820}
!52 = !{i64 4822}
!53 = !{i64 4666}
!54 = !{i64 4780}
!55 = !{i64 4778}
!56 = !{i64 4788}
!57 = !{i64 4805}
!58 = !{i64 4810}
!59 = !{i64 4829}
!60 = !{i64 4839}
!61 = !{i64 4848}
!62 = !{i64 4850}
!63 = !{i64 4856}
!64 = !{i64 4857}
!65 = !{i64 4869}
!66 = !{i64 4894}
!67 = !{i64 4912}
!68 = !{i64 4937}
!69 = !{i64 4957}
!70 = !{i64 5013}
!71 = !{i64 5016}
!72 = !{i64 5018}
!73 = !{i64 4862}
!74 = !{i64 4976}
!75 = !{i64 4974}
!76 = !{i64 4984}
!77 = !{i64 5001}
!78 = !{i64 5006}
!79 = !{i64 5025}
!80 = !{i64 5035}
!81 = !{i64 5044}
!82 = !{i64 5046}
!83 = !{i64 5052}
!84 = !{i64 5066}
!85 = !{i64 5076}
!86 = !{i64 5087}
!87 = !{i64 5100}
