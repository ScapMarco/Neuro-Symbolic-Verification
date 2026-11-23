source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [18 x i8] c"DNA Sequence: %s\0A\00"
@global_var_201a = constant [29 x i8] c"The sequences are identical.\00"
@global_var_2037 = constant [29 x i8] c"The sequences are different.\00"
@global_var_2058 = constant [44 x i8] c"Enter the desired length of DNA sequences: \00"
@global_var_2084 = constant [3 x i8] c"%d\00"
@global_var_2087 = constant [21 x i8] c"Generated sequences:\00"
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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10e0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10e0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1120(i32 %seed) local_unnamed_addr {
dec_label_pc_1120:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1130(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1140(i32* %timer) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @time(i32* %timer), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_1170() local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @rand(), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 5043, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @generate_random_sequence(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-8 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !33
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %2 = add i32 %0, 1, !insn.addr !35
  %3 = call i64* @malloc(i32 %2), !insn.addr !36
  %4 = ptrtoint i64* %3 to i64, !insn.addr !36
  %5 = icmp sgt i32 %0, 0, !insn.addr !37
  br i1 %5, label %dec_label_pc_12af.lr.ph, label %dec_label_pc_12ea, !insn.addr !37

dec_label_pc_12af.lr.ph:                          ; preds = %dec_label_pc_1269
  %6 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !38
  %7 = add i64 %6, -13
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12af

dec_label_pc_12af:                                ; preds = %dec_label_pc_12af, %dec_label_pc_12af.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = call i32 @rand(), !insn.addr !39
  %9 = srem i32 %8, 4, !insn.addr !40
  %10 = add i64 %indvars.iv.reload, %4, !insn.addr !41
  %11 = sext i32 %9 to i64, !insn.addr !42
  %12 = add i64 %7, %11, !insn.addr !43
  %13 = inttoptr i64 %12 to i8*, !insn.addr !43
  %14 = load i8, i8* %13, align 1, !insn.addr !43
  %15 = inttoptr i64 %10 to i8*, !insn.addr !44
  store i8 %14, i8* %15, align 1, !insn.addr !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !37
  br i1 %exitcond, label %dec_label_pc_12ea, label %dec_label_pc_12af, !insn.addr !37

dec_label_pc_12ea:                                ; preds = %dec_label_pc_12af, %dec_label_pc_1269
  %sext = mul i64 %arg1, 4294967296
  %16 = ashr exact i64 %sext, 32, !insn.addr !45
  %17 = add i64 %16, %4, !insn.addr !46
  %18 = inttoptr i64 %17 to i8*, !insn.addr !47
  store i8 0, i8* %18, align 1, !insn.addr !47
  %19 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %20 = icmp eq i64 %1, %19, !insn.addr !48
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %20, label %dec_label_pc_1312, label %dec_label_pc_130d, !insn.addr !49

dec_label_pc_130d:                                ; preds = %dec_label_pc_12ea
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_1312, !insn.addr !50

dec_label_pc_1312:                                ; preds = %dec_label_pc_130d, %dec_label_pc_12ea
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @print_sequence(i64 %arg1) local_unnamed_addr {
dec_label_pc_1314:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !52
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2008, i64 0, i64 0), i8* %0), !insn.addr !52
  %2 = sext i32 %1 to i64, !insn.addr !52
  ret i64 %2, !insn.addr !53
}

define i64 @compare_sequences(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1342:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !54
  %1 = inttoptr i64 %arg2 to i8*, !insn.addr !54
  %2 = call i32 @strcmp(i8* %0, i8* %1), !insn.addr !54
  %3 = icmp eq i32 %2, 0, !insn.addr !55
  %4 = icmp eq i1 %3, false, !insn.addr !56
  %. = zext i1 %4 to i64
  ret i64 %., !insn.addr !57
}

define i64 @print_comparison_result(i64 %arg1) local_unnamed_addr {
dec_label_pc_137b:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !58
  %0 = trunc i64 %arg1 to i32, !insn.addr !59
  %1 = icmp eq i32 %0, 0, !insn.addr !60
  %2 = icmp eq i1 %1, false, !insn.addr !61
  br i1 %2, label %dec_label_pc_13a1, label %dec_label_pc_1390, !insn.addr !61

dec_label_pc_1390:                                ; preds = %dec_label_pc_137b
  %3 = call i32 @puts(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_201a, i64 0, i64 0)), !insn.addr !62
  store i32 %3, i32* %storemerge.in.reg2mem, !insn.addr !63
  br label %dec_label_pc_13b0, !insn.addr !63

dec_label_pc_13a1:                                ; preds = %dec_label_pc_137b
  %4 = call i32 @puts(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2037, i64 0, i64 0)), !insn.addr !64
  store i32 %4, i32* %storemerge.in.reg2mem, !insn.addr !64
  br label %dec_label_pc_13b0, !insn.addr !64

dec_label_pc_13b0:                                ; preds = %dec_label_pc_13a1, %dec_label_pc_1390
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !65

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 0, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13b3:
  %rax.0.reg2mem = alloca i64, !insn.addr !66
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %1 = call i32 @time(i32* null), !insn.addr !68
  call void @srand(i32 %1), !insn.addr !69
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !70
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2084, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !71
  %4 = load i64, i64* %stack_var_-40, align 8, !insn.addr !72
  %5 = and i64 %4, 4294967295, !insn.addr !73
  %6 = call i64 @generate_random_sequence(i64 %5), !insn.addr !74
  %7 = load i64, i64* %stack_var_-40, align 8, !insn.addr !75
  %8 = and i64 %7, 4294967295, !insn.addr !76
  %9 = call i64 @generate_random_sequence(i64 %8), !insn.addr !77
  %10 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2087, i64 0, i64 0)), !insn.addr !78
  %11 = call i64 @print_sequence(i64 %6), !insn.addr !79
  %12 = call i64 @print_sequence(i64 %9), !insn.addr !80
  %13 = call i64 @compare_sequences(i64 %6, i64 %9), !insn.addr !81
  %14 = and i64 %13, 4294967295, !insn.addr !82
  %15 = call i64 @print_comparison_result(i64 %14), !insn.addr !83
  %16 = inttoptr i64 %6 to i64*, !insn.addr !84
  call void @free(i64* %16), !insn.addr !84
  %17 = inttoptr i64 %9 to i64*, !insn.addr !85
  call void @free(i64* %17), !insn.addr !85
  %18 = call i64 @__readfsqword(i64 40), !insn.addr !86
  %19 = icmp eq i64 %0, %18, !insn.addr !86
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !87
  br i1 %19, label %dec_label_pc_14a2, label %dec_label_pc_149d, !insn.addr !87

dec_label_pc_149d:                                ; preds = %dec_label_pc_13b3
  call void @__stack_chk_fail(), !insn.addr !88
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !88
  br label %dec_label_pc_14a2, !insn.addr !88

dec_label_pc_14a2:                                ; preds = %dec_label_pc_149d, %dec_label_pc_13b3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !89

; uselistorder directives
  uselistorder i64* %stack_var_-40, { 1, 2, 0 }
  uselistorder i64 (i64)* @print_sequence, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 (i64)* @generate_random_sequence, { 1, 0 }
  uselistorder i64 4294967295, { 1, 2, 3, 0 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 1, 17, 3, 2, 18, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14a4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !90

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 3, 10, 8, 5, 4, 0, 9, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4725}
!34 = !{i64 4728}
!35 = !{i64 4746}
!36 = !{i64 4754}
!37 = !{i64 4840}
!38 = !{i64 4718}
!39 = !{i64 4783}
!40 = !{i64 4803}
!41 = !{i64 4817}
!42 = !{i64 4820}
!43 = !{i64 4823}
!44 = !{i64 4828}
!45 = !{i64 4845}
!46 = !{i64 4852}
!47 = !{i64 4855}
!48 = !{i64 4866}
!49 = !{i64 4875}
!50 = !{i64 4877}
!51 = !{i64 4883}
!52 = !{i64 4922}
!53 = !{i64 4929}
!54 = !{i64 4964}
!55 = !{i64 4969}
!56 = !{i64 4971}
!57 = !{i64 4986}
!58 = !{i64 4987}
!59 = !{i64 4999}
!60 = !{i64 5002}
!61 = !{i64 5006}
!62 = !{i64 5018}
!63 = !{i64 5023}
!64 = !{i64 5035}
!65 = !{i64 5042}
!66 = !{i64 5043}
!67 = !{i64 5055}
!68 = !{i64 5075}
!69 = !{i64 5082}
!70 = !{i64 5102}
!71 = !{i64 5129}
!72 = !{i64 5134}
!73 = !{i64 5137}
!74 = !{i64 5139}
!75 = !{i64 5148}
!76 = !{i64 5151}
!77 = !{i64 5153}
!78 = !{i64 5172}
!79 = !{i64 5184}
!80 = !{i64 5196}
!81 = !{i64 5215}
!82 = !{i64 5226}
!83 = !{i64 5228}
!84 = !{i64 5240}
!85 = !{i64 5252}
!86 = !{i64 5266}
!87 = !{i64 5275}
!88 = !{i64 5277}
!89 = !{i64 5283}
!90 = !{i64 5296}
