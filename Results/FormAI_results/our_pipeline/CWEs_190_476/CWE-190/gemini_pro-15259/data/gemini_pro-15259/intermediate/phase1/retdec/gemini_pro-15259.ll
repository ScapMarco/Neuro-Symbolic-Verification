source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [35 x i8] c"Enter the length of the password: \00"
@global_var_202b = constant [3 x i8] c"%d\00"
@global_var_202e = constant [22 x i8] c"Your password is: %s\0A\00"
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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0(i32 %seed) local_unnamed_addr {
dec_label_pc_10f0:
  call void @srand(i32 %seed), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i32* %timer) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @time(i32* %timer), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @rand(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5136, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @random_number(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1229:
  %0 = call i32 @rand(), !insn.addr !30
  %1 = sub i64 1, %arg1, !insn.addr !31
  %2 = add i64 %1, %arg2, !insn.addr !32
  %3 = ashr i32 %0, 31, !insn.addr !33
  %4 = zext i32 %0 to i64, !insn.addr !34
  %5 = zext i32 %3 to i64, !insn.addr !34
  %6 = mul i64 %5, 4294967296, !insn.addr !34
  %7 = or i64 %6, %4, !insn.addr !34
  %8 = and i64 %2, 4294967295, !insn.addr !34
  %9 = srem i64 %7, %8, !insn.addr !34
  %10 = add i64 %9, %arg1, !insn.addr !35
  %11 = and i64 %10, 4294967295, !insn.addr !35
  ret i64 %11, !insn.addr !36

; uselistorder directives
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @random_char() local_unnamed_addr {
dec_label_pc_1257:
  %0 = call i64 @random_number(i64 97, i64 122), !insn.addr !37
  ret i64 %0, !insn.addr !38
}

define i64 @random_digit() local_unnamed_addr {
dec_label_pc_1282:
  %0 = call i64 @random_number(i64 48, i64 57), !insn.addr !39
  ret i64 %0, !insn.addr !40
}

define i64 @random_special_char() local_unnamed_addr {
dec_label_pc_12ad:
  %storemerge.reg2mem = alloca i64, !insn.addr !41
  %0 = call i64 @random_number(i64 0, i64 1), !insn.addr !42
  %1 = trunc i64 %0 to i32, !insn.addr !43
  %2 = icmp eq i32 %1, 0, !insn.addr !44
  %3 = icmp eq i1 %2, false, !insn.addr !45
  br i1 %3, label %dec_label_pc_1303, label %dec_label_pc_12ed, !insn.addr !45

dec_label_pc_12ed:                                ; preds = %dec_label_pc_12ad
  %4 = call i64 @random_number(i64 33, i64 47), !insn.addr !46
  store i64 %4, i64* %storemerge.reg2mem, !insn.addr !47
  br label %dec_label_pc_1324, !insn.addr !47

dec_label_pc_1303:                                ; preds = %dec_label_pc_12ad
  %5 = call i64 @random_number(i64 48, i64 53), !insn.addr !48
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !48
  br label %dec_label_pc_1324, !insn.addr !48

dec_label_pc_1324:                                ; preds = %dec_label_pc_1303, %dec_label_pc_12ed
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !49

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
}

define i64 @generate_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_1326:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !50
  %0 = trunc i64 %arg1 to i32, !insn.addr !51
  %1 = add i32 %0, 1, !insn.addr !52
  %2 = call i64* @malloc(i32 %1), !insn.addr !53
  %3 = ptrtoint i64* %2 to i64, !insn.addr !53
  %4 = icmp sgt i32 %0, 0, !insn.addr !54
  br i1 %4, label %dec_label_pc_1356.preheader, label %dec_label_pc_13f6, !insn.addr !54

dec_label_pc_1356.preheader:                      ; preds = %dec_label_pc_1326
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1356

dec_label_pc_1356:                                ; preds = %dec_label_pc_1356.preheader, %dec_label_pc_13e6
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i64 @random_number(i64 0, i64 2), !insn.addr !55
  %6 = trunc i64 %5 to i32, !insn.addr !56
  %7 = icmp eq i32 %6, 2, !insn.addr !57
  br i1 %7, label %dec_label_pc_13ba, label %dec_label_pc_136e, !insn.addr !58

dec_label_pc_136e:                                ; preds = %dec_label_pc_1356
  %8 = icmp sgt i32 %6, 2, !insn.addr !59
  br i1 %8, label %dec_label_pc_13d6, label %dec_label_pc_1374, !insn.addr !59

dec_label_pc_1374:                                ; preds = %dec_label_pc_136e
  switch i32 %6, label %dec_label_pc_13d6 [
    i32 0, label %dec_label_pc_1382
    i32 1, label %dec_label_pc_139e
  ]

dec_label_pc_1382:                                ; preds = %dec_label_pc_1374
  %9 = add i64 %indvars.iv.reload, %3, !insn.addr !60
  %10 = call i64 @random_char(), !insn.addr !61
  %11 = trunc i64 %10 to i8, !insn.addr !62
  %12 = inttoptr i64 %9 to i8*, !insn.addr !62
  store i8 %11, i8* %12, align 1, !insn.addr !62
  br label %dec_label_pc_13e6, !insn.addr !63

dec_label_pc_139e:                                ; preds = %dec_label_pc_1374
  %13 = add i64 %indvars.iv.reload, %3, !insn.addr !64
  %14 = call i64 @random_digit(), !insn.addr !65
  %15 = trunc i64 %14 to i8, !insn.addr !66
  %16 = inttoptr i64 %13 to i8*, !insn.addr !66
  store i8 %15, i8* %16, align 1, !insn.addr !66
  br label %dec_label_pc_13e6, !insn.addr !67

dec_label_pc_13ba:                                ; preds = %dec_label_pc_1356
  %17 = add i64 %indvars.iv.reload, %3, !insn.addr !68
  %18 = call i64 @random_special_char(), !insn.addr !69
  %19 = trunc i64 %18 to i8, !insn.addr !70
  %20 = inttoptr i64 %17 to i8*, !insn.addr !70
  store i8 %19, i8* %20, align 1, !insn.addr !70
  br label %dec_label_pc_13e6, !insn.addr !71

dec_label_pc_13d6:                                ; preds = %dec_label_pc_1374, %dec_label_pc_136e
  %21 = add i64 %indvars.iv.reload, %3, !insn.addr !72
  %22 = inttoptr i64 %21 to i8*, !insn.addr !73
  store i8 97, i8* %22, align 1, !insn.addr !73
  br label %dec_label_pc_13e6, !insn.addr !73

dec_label_pc_13e6:                                ; preds = %dec_label_pc_13d6, %dec_label_pc_13ba, %dec_label_pc_139e, %dec_label_pc_1382
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !54
  br i1 %exitcond, label %dec_label_pc_13f6, label %dec_label_pc_1356, !insn.addr !54

dec_label_pc_13f6:                                ; preds = %dec_label_pc_13e6, %dec_label_pc_1326
  %sext = mul i64 %arg1, 4294967296
  %23 = ashr exact i64 %sext, 32, !insn.addr !74
  %24 = add i64 %23, %3, !insn.addr !75
  %25 = inttoptr i64 %24 to i8*, !insn.addr !76
  store i8 0, i8* %25, align 1, !insn.addr !76
  ret i64 %3, !insn.addr !77

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 4, 1, 2 }
  uselistorder i64 %3, { 5, 0, 2, 1, 4, 3 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 1, { 1, 2, 0 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i64 (i64, i64)* @random_number, { 5, 4, 3, 2, 1, 0 }
  uselistorder i32 0, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1356, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1410:
  %rax.0.reg2mem = alloca i64, !insn.addr !78
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !79
  %1 = call i32 @time(i32* null), !insn.addr !80
  call void @srand(i32 %1), !insn.addr !81
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !82
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202b, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !83
  %4 = load i64, i64* %stack_var_-28, align 8, !insn.addr !84
  %5 = and i64 %4, 4294967295, !insn.addr !85
  %6 = call i64 @generate_password(i64 %5), !insn.addr !86
  %7 = inttoptr i64 %6 to i8*, !insn.addr !87
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_202e, i64 0, i64 0), i8* %7), !insn.addr !87
  %9 = inttoptr i64 %6 to i64*, !insn.addr !88
  call void @free(i64* %9), !insn.addr !88
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !89
  %11 = icmp eq i64 %0, %10, !insn.addr !89
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !90
  br i1 %11, label %dec_label_pc_14b9, label %dec_label_pc_14b4, !insn.addr !90

dec_label_pc_14b4:                                ; preds = %dec_label_pc_1410
  call void @__stack_chk_fail(), !insn.addr !91
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !91
  br label %dec_label_pc_14b9, !insn.addr !91

dec_label_pc_14b9:                                ; preds = %dec_label_pc_14b4, %dec_label_pc_1410
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !92

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0, 2, 3 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 1, 11, 13, 3, 2, 14, 12 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14bc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !93

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 6, 9, 3, 4, 0, 8, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4667}
!31 = !{i64 4675}
!32 = !{i64 4678}
!33 = !{i64 4681}
!34 = !{i64 4682}
!35 = !{i64 4691}
!36 = !{i64 4694}
!37 = !{i64 4731}
!38 = !{i64 4737}
!39 = !{i64 4774}
!40 = !{i64 4780}
!41 = !{i64 4781}
!42 = !{i64 4831}
!43 = !{i64 4836}
!44 = !{i64 4839}
!45 = !{i64 4843}
!46 = !{i64 4860}
!47 = !{i64 4865}
!48 = !{i64 4895}
!49 = !{i64 4901}
!50 = !{i64 4902}
!51 = !{i64 4915}
!52 = !{i64 4921}
!53 = !{i64 4929}
!54 = !{i64 5104}
!55 = !{i64 4960}
!56 = !{i64 4965}
!57 = !{i64 4968}
!58 = !{i64 4972}
!59 = !{i64 4978}
!60 = !{i64 5004}
!61 = !{i64 5013}
!62 = !{i64 5018}
!63 = !{i64 5020}
!64 = !{i64 5032}
!65 = !{i64 5041}
!66 = !{i64 5046}
!67 = !{i64 5048}
!68 = !{i64 5060}
!69 = !{i64 5069}
!70 = !{i64 5074}
!71 = !{i64 5076}
!72 = !{i64 5088}
!73 = !{i64 5091}
!74 = !{i64 5113}
!75 = !{i64 5120}
!76 = !{i64 5123}
!77 = !{i64 5135}
!78 = !{i64 5136}
!79 = !{i64 5148}
!80 = !{i64 5168}
!81 = !{i64 5175}
!82 = !{i64 5195}
!83 = !{i64 5222}
!84 = !{i64 5227}
!85 = !{i64 5230}
!86 = !{i64 5232}
!87 = !{i64 5263}
!88 = !{i64 5275}
!89 = !{i64 5289}
!90 = !{i64 5298}
!91 = !{i64 5300}
!92 = !{i64 5306}
!93 = !{i64 5320}
