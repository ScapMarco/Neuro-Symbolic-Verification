source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [24 x i8] c"Enter password length: \00"
@global_var_2020 = constant [3 x i8] c"%d\00"
@global_var_2028 = constant [32 x i8] c"Your generated password is: %s\0A\00"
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
  %3 = call i32 @__libc_start_main(i64 5203, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @generateLowercase() local_unnamed_addr {
dec_label_pc_1229:
  %0 = call i32 @rand(), !insn.addr !30
  %1 = srem i32 %0, 26
  %2 = add nsw i32 %1, 97, !insn.addr !31
  %3 = zext i32 %2 to i64, !insn.addr !31
  ret i64 %3, !insn.addr !32
}

define i64 @generateUppercase() local_unnamed_addr {
dec_label_pc_125c:
  %0 = call i32 @rand(), !insn.addr !33
  %1 = srem i32 %0, 26
  %2 = add nsw i32 %1, 65, !insn.addr !34
  %3 = zext i32 %2 to i64, !insn.addr !34
  ret i64 %3, !insn.addr !35
}

define i64 @generateNumber() local_unnamed_addr {
dec_label_pc_128f:
  %0 = call i32 @rand(), !insn.addr !36
  %1 = srem i32 %0, 10
  %2 = add nsw i32 %1, 48, !insn.addr !37
  %3 = zext i32 %2 to i64, !insn.addr !37
  ret i64 %3, !insn.addr !38
}

define i64 @generateSpecial() local_unnamed_addr {
dec_label_pc_12cc:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !40
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %2 = call i32 @rand(), !insn.addr !42
  %3 = srem i32 %2, 12
  %4 = sext i32 %3 to i64, !insn.addr !43
  %5 = add i64 %0, -20, !insn.addr !44
  %6 = add i64 %5, %4, !insn.addr !44
  %7 = inttoptr i64 %6 to i8*, !insn.addr !44
  %8 = load i8, i8* %7, align 1, !insn.addr !44
  %9 = zext i8 %8 to i64, !insn.addr !44
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %11 = icmp eq i64 %1, %10, !insn.addr !45
  store i64 %9, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %11, label %dec_label_pc_1345, label %dec_label_pc_1340, !insn.addr !46

dec_label_pc_1340:                                ; preds = %dec_label_pc_12cc
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_1345, !insn.addr !47

dec_label_pc_1345:                                ; preds = %dec_label_pc_1340, %dec_label_pc_12cc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @generatePassword(i64 %arg1) local_unnamed_addr {
dec_label_pc_1347:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !49
  %0 = trunc i64 %arg1 to i32, !insn.addr !50
  %1 = add i32 %0, 1, !insn.addr !51
  %2 = call i64* @malloc(i32 %1), !insn.addr !52
  %3 = ptrtoint i64* %2 to i64, !insn.addr !52
  %4 = icmp sgt i32 %0, 0, !insn.addr !53
  br i1 %4, label %dec_label_pc_1377.preheader, label %dec_label_pc_1439, !insn.addr !53

dec_label_pc_1377.preheader:                      ; preds = %dec_label_pc_1347
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1377

dec_label_pc_1377:                                ; preds = %dec_label_pc_1377.preheader, %dec_label_pc_1429
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i32 @rand(), !insn.addr !54
  %6 = srem i32 %5, 4, !insn.addr !55
  switch i32 %6, label %dec_label_pc_1429 [
    i32 3, label %dec_label_pc_140e
    i32 2, label %dec_label_pc_13f2
    i32 0, label %dec_label_pc_13ba
    i32 1, label %dec_label_pc_13d6
  ]

dec_label_pc_13ba:                                ; preds = %dec_label_pc_1377
  %7 = add i64 %indvars.iv.reload, %3, !insn.addr !56
  %8 = call i64 @generateLowercase(), !insn.addr !57
  %9 = trunc i64 %8 to i8, !insn.addr !58
  %10 = inttoptr i64 %7 to i8*, !insn.addr !58
  store i8 %9, i8* %10, align 1, !insn.addr !58
  br label %dec_label_pc_1429, !insn.addr !59

dec_label_pc_13d6:                                ; preds = %dec_label_pc_1377
  %11 = add i64 %indvars.iv.reload, %3, !insn.addr !60
  %12 = call i64 @generateUppercase(), !insn.addr !61
  %13 = trunc i64 %12 to i8, !insn.addr !62
  %14 = inttoptr i64 %11 to i8*, !insn.addr !62
  store i8 %13, i8* %14, align 1, !insn.addr !62
  br label %dec_label_pc_1429, !insn.addr !63

dec_label_pc_13f2:                                ; preds = %dec_label_pc_1377
  %15 = add i64 %indvars.iv.reload, %3, !insn.addr !64
  %16 = call i64 @generateNumber(), !insn.addr !65
  %17 = trunc i64 %16 to i8, !insn.addr !66
  %18 = inttoptr i64 %15 to i8*, !insn.addr !66
  store i8 %17, i8* %18, align 1, !insn.addr !66
  br label %dec_label_pc_1429, !insn.addr !67

dec_label_pc_140e:                                ; preds = %dec_label_pc_1377
  %19 = add i64 %indvars.iv.reload, %3, !insn.addr !68
  %20 = call i64 @generateSpecial(), !insn.addr !69
  %21 = trunc i64 %20 to i8, !insn.addr !70
  %22 = inttoptr i64 %19 to i8*, !insn.addr !70
  store i8 %21, i8* %22, align 1, !insn.addr !70
  br label %dec_label_pc_1429, !insn.addr !71

dec_label_pc_1429:                                ; preds = %dec_label_pc_1377, %dec_label_pc_140e, %dec_label_pc_13f2, %dec_label_pc_13d6, %dec_label_pc_13ba
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !53
  br i1 %exitcond, label %dec_label_pc_1439, label %dec_label_pc_1377, !insn.addr !53

dec_label_pc_1439:                                ; preds = %dec_label_pc_1429, %dec_label_pc_1347
  %sext = mul i64 %arg1, 4294967296
  %23 = ashr exact i64 %sext, 32, !insn.addr !72
  %24 = add i64 %23, %3, !insn.addr !73
  %25 = inttoptr i64 %24 to i8*, !insn.addr !74
  store i8 0, i8* %25, align 1, !insn.addr !74
  ret i64 %3, !insn.addr !75

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 4, 3, 1, 2 }
  uselistorder i64 %3, { 5, 0, 1, 2, 4, 3 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32 ()* @rand, { 3, 4, 0, 1, 2, 5 }
  uselistorder i32 0, { 1, 0 }
  uselistorder label %dec_label_pc_1429, { 1, 2, 3, 4, 0 }
  uselistorder label %dec_label_pc_1377, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1453:
  %rax.0.reg2mem = alloca i64, !insn.addr !76
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !77
  %1 = call i32 @time(i32* null), !insn.addr !78
  call void @srand(i32 %1), !insn.addr !79
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !80
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !81
  %4 = load i64, i64* %stack_var_-28, align 8, !insn.addr !82
  %5 = and i64 %4, 4294967295, !insn.addr !83
  %6 = call i64 @generatePassword(i64 %5), !insn.addr !84
  %7 = inttoptr i64 %6 to i8*, !insn.addr !85
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2028, i64 0, i64 0), i8* %7), !insn.addr !85
  %9 = inttoptr i64 %6 to i64*, !insn.addr !86
  call void @free(i64* %9), !insn.addr !86
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !87
  %11 = icmp eq i64 %0, %10, !insn.addr !87
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !88
  br i1 %11, label %dec_label_pc_14fc, label %dec_label_pc_14f7, !insn.addr !88

dec_label_pc_14f7:                                ; preds = %dec_label_pc_1453
  call void @__stack_chk_fail(), !insn.addr !89
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !89
  br label %dec_label_pc_14fc, !insn.addr !89

dec_label_pc_14fc:                                ; preds = %dec_label_pc_14f7, %dec_label_pc_1453
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !90

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 1, 11, 3, 2, 12, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1500:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !91

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 6, 10, 3, 8, 4, 0, 9, 5 }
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
!30 = !{i64 4657}
!31 = !{i64 4695}
!32 = !{i64 4699}
!33 = !{i64 4708}
!34 = !{i64 4746}
!35 = !{i64 4750}
!36 = !{i64 4759}
!37 = !{i64 4807}
!38 = !{i64 4811}
!39 = !{i64 4812}
!40 = !{i64 4817}
!41 = !{i64 4824}
!42 = !{i64 4860}
!43 = !{i64 4905}
!44 = !{i64 4908}
!45 = !{i64 4917}
!46 = !{i64 4926}
!47 = !{i64 4928}
!48 = !{i64 4934}
!49 = !{i64 4935}
!50 = !{i64 4948}
!51 = !{i64 4954}
!52 = !{i64 4962}
!53 = !{i64 5171}
!54 = !{i64 4983}
!55 = !{i64 5003}
!56 = !{i64 5060}
!57 = !{i64 5069}
!58 = !{i64 5074}
!59 = !{i64 5076}
!60 = !{i64 5088}
!61 = !{i64 5097}
!62 = !{i64 5102}
!63 = !{i64 5104}
!64 = !{i64 5116}
!65 = !{i64 5125}
!66 = !{i64 5130}
!67 = !{i64 5132}
!68 = !{i64 5144}
!69 = !{i64 5153}
!70 = !{i64 5158}
!71 = !{i64 5160}
!72 = !{i64 5180}
!73 = !{i64 5187}
!74 = !{i64 5190}
!75 = !{i64 5202}
!76 = !{i64 5203}
!77 = !{i64 5215}
!78 = !{i64 5235}
!79 = !{i64 5242}
!80 = !{i64 5262}
!81 = !{i64 5289}
!82 = !{i64 5294}
!83 = !{i64 5297}
!84 = !{i64 5299}
!85 = !{i64 5330}
!86 = !{i64 5342}
!87 = !{i64 5356}
!88 = !{i64 5365}
!89 = !{i64 5367}
!90 = !{i64 5373}
!91 = !{i64 5388}
