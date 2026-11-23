source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [47 x i8] c"Error: Could not allocate memory for sequence.\00"
@global_var_2038 = constant [35 x i8] c"Enter the length of the sequence: \00"
@global_var_205b = constant [3 x i8] c"%d\00"
@global_var_2060 = constant [42 x i8] c"Enter the number of errors to introduce: \00"
@global_var_208a = constant [19 x i8] c"Original sequence:\00"
@global_var_209d = constant [22 x i8] c"Sequence with errors:\00"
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

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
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

define i32 @function_1130(i32* %timer) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define void @function_1160(i32 %status) local_unnamed_addr {
dec_label_pc_1160:
  call void @exit(i32 %status), !insn.addr !15
  ret void, !insn.addr !15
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
  %3 = call i32 @__libc_start_main(i64 5112, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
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

define i64 @generate_nucleotide() local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !33
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %2 = call i32 @rand(), !insn.addr !35
  %3 = srem i32 %2, 4, !insn.addr !36
  %4 = sext i32 %3 to i64, !insn.addr !37
  %5 = add i64 %0, -12, !insn.addr !38
  %6 = add i64 %5, %4, !insn.addr !38
  %7 = inttoptr i64 %6 to i8*, !insn.addr !38
  %8 = load i8, i8* %7, align 1, !insn.addr !38
  %9 = zext i8 %8 to i64, !insn.addr !38
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %11 = icmp eq i64 %1, %10, !insn.addr !39
  store i64 %9, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %11, label %dec_label_pc_12be, label %dec_label_pc_12b9, !insn.addr !40

dec_label_pc_12b9:                                ; preds = %dec_label_pc_1269
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12be, !insn.addr !41

dec_label_pc_12be:                                ; preds = %dec_label_pc_12b9, %dec_label_pc_1269
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @generate_sequence(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c0:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !43
  %0 = trunc i64 %arg1 to i32, !insn.addr !44
  %1 = add i32 %0, 1, !insn.addr !45
  %2 = call i64* @malloc(i32 %1), !insn.addr !46
  %3 = icmp eq i64* %2, null, !insn.addr !47
  %4 = icmp eq i1 %3, false, !insn.addr !48
  br i1 %4, label %dec_label_pc_1326.preheader, label %dec_label_pc_12eb, !insn.addr !48

dec_label_pc_1326.preheader:                      ; preds = %dec_label_pc_12c0
  %5 = ptrtoint i64* %2 to i64, !insn.addr !46
  %6 = icmp sgt i32 %0, 0, !insn.addr !49
  br i1 %6, label %dec_label_pc_130d.preheader, label %dec_label_pc_132e, !insn.addr !49

dec_label_pc_130d.preheader:                      ; preds = %dec_label_pc_1326.preheader
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_130d

dec_label_pc_12eb:                                ; preds = %dec_label_pc_12c0
  %7 = call i32 @puts(i8* getelementptr inbounds ([47 x i8], [47 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !50
  call void @exit(i32 1), !insn.addr !51
  unreachable, !insn.addr !51

dec_label_pc_130d:                                ; preds = %dec_label_pc_130d.preheader, %dec_label_pc_130d
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = add i64 %indvars.iv.reload, %5, !insn.addr !52
  %9 = call i64 @generate_nucleotide(), !insn.addr !53
  %10 = trunc i64 %9 to i8, !insn.addr !54
  %11 = inttoptr i64 %8 to i8*, !insn.addr !54
  store i8 %10, i8* %11, align 1, !insn.addr !54
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !49
  br i1 %exitcond, label %dec_label_pc_132e, label %dec_label_pc_130d, !insn.addr !49

dec_label_pc_132e:                                ; preds = %dec_label_pc_130d, %dec_label_pc_1326.preheader
  %sext = mul i64 %arg1, 4294967296
  %12 = ashr exact i64 %sext, 32, !insn.addr !55
  %13 = add i64 %12, %5, !insn.addr !56
  %14 = inttoptr i64 %13 to i8*, !insn.addr !57
  store i8 0, i8* %14, align 1, !insn.addr !57
  ret i64 %5, !insn.addr !58

; uselistorder directives
  uselistorder i64 %5, { 2, 0, 1 }
  uselistorder i64* %2, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_130d, { 1, 0 }
}

define i64 @print_sequence(i64 %arg1) local_unnamed_addr {
dec_label_pc_1348:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !59
  %1 = call i32 @puts(i8* %0), !insn.addr !59
  %2 = sext i32 %1 to i64, !insn.addr !59
  ret i64 %2, !insn.addr !60
}

define i64 @simulate_genome_sequencing(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1367:
  %.lcssa.reg2mem = alloca i64, !insn.addr !61
  %storemerge1.reg2mem = alloca i32, !insn.addr !61
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !62
  %1 = call i32 @strlen(i8* %0), !insn.addr !62
  %2 = icmp eq i32 %1, 0, !insn.addr !63
  store i32 0, i32* %storemerge1.reg2mem, !insn.addr !64
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !64
  br i1 %2, label %dec_label_pc_13f0, label %dec_label_pc_1384, !insn.addr !64

dec_label_pc_1384:                                ; preds = %dec_label_pc_1367, %dec_label_pc_13d5
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %3 = call i32 @rand(), !insn.addr !65
  %4 = sext i32 %3 to i64, !insn.addr !66
  %5 = call i32 @strlen(i8* %0), !insn.addr !67
  %6 = sext i32 %5 to i64, !insn.addr !67
  %7 = urem i64 %4, %6
  %8 = trunc i64 %7 to i32, !insn.addr !68
  %9 = icmp eq i32 %storemerge1.reload, %8, !insn.addr !69
  br i1 %9, label %dec_label_pc_13d5, label %dec_label_pc_13b7, !insn.addr !70

dec_label_pc_13b7:                                ; preds = %dec_label_pc_1384
  %10 = call i64 @generate_nucleotide(), !insn.addr !71
  %11 = trunc i64 %10 to i8, !insn.addr !72
  %sext = mul i64 %7, 4294967296
  %12 = ashr exact i64 %sext, 32, !insn.addr !73
  %13 = add i64 %12, %arg1, !insn.addr !74
  %14 = inttoptr i64 %13 to i8*, !insn.addr !75
  store i8 %11, i8* %14, align 1, !insn.addr !75
  br label %dec_label_pc_13d5, !insn.addr !76

dec_label_pc_13d5:                                ; preds = %dec_label_pc_1384, %dec_label_pc_13b7
  %15 = add nuw i32 %storemerge1.reload, 1, !insn.addr !77
  %16 = call i32 @strlen(i8* %0), !insn.addr !62
  %17 = icmp ult i32 %15, %16, !insn.addr !63
  store i32 %15, i32* %storemerge1.reg2mem, !insn.addr !64
  br i1 %17, label %dec_label_pc_1384, label %dec_label_pc_13d9.dec_label_pc_13f0_crit_edge, !insn.addr !64

dec_label_pc_13d9.dec_label_pc_13f0_crit_edge:    ; preds = %dec_label_pc_13d5
  %phitmp = sext i32 %16 to i64
  store i64 %phitmp, i64* %.lcssa.reg2mem
  br label %dec_label_pc_13f0

dec_label_pc_13f0:                                ; preds = %dec_label_pc_1367, %dec_label_pc_13d9.dec_label_pc_13f0_crit_edge
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !78

; uselistorder directives
  uselistorder i8* %0, { 2, 1, 0 }
  uselistorder i32* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64 ()* @generate_nucleotide, { 1, 0 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_13f0, { 1, 0 }
  uselistorder label %dec_label_pc_13d5, { 1, 0 }
  uselistorder label %dec_label_pc_1384, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13f8:
  %rax.0.reg2mem = alloca i64, !insn.addr !79
  %stack_var_-28 = alloca i64, align 8
  %stack_var_-32 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !80
  %1 = call i32 @time(i32* null), !insn.addr !81
  call void @srand(i32 %1), !insn.addr !82
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !83
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_205b, i64 0, i64 0), i64* nonnull %stack_var_-32), !insn.addr !84
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !85
  %5 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_205b, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !86
  %6 = load i64, i64* %stack_var_-32, align 8, !insn.addr !87
  %7 = and i64 %6, 4294967295, !insn.addr !88
  %8 = call i64 @generate_sequence(i64 %7), !insn.addr !89
  %9 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_208a, i64 0, i64 0)), !insn.addr !90
  %10 = call i64 @print_sequence(i64 %8), !insn.addr !91
  %11 = load i64, i64* %stack_var_-28, align 8, !insn.addr !92
  %12 = and i64 %11, 4294967295, !insn.addr !93
  %13 = call i64 @simulate_genome_sequencing(i64 %8, i64 %12), !insn.addr !94
  %14 = call i32 @puts(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_209d, i64 0, i64 0)), !insn.addr !95
  %15 = call i64 @print_sequence(i64 %8), !insn.addr !96
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !97
  %17 = icmp eq i64 %0, %16, !insn.addr !97
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !98
  br i1 %17, label %dec_label_pc_14f0, label %dec_label_pc_14eb, !insn.addr !98

dec_label_pc_14eb:                                ; preds = %dec_label_pc_13f8
  call void @__stack_chk_fail(), !insn.addr !99
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_14f0, !insn.addr !99

dec_label_pc_14f0:                                ; preds = %dec_label_pc_14eb, %dec_label_pc_13f8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !100

; uselistorder directives
  uselistorder i64* %stack_var_-32, { 1, 0 }
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64 (i64)* @print_sequence, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 3, 2, 1, 0, 4 }
  uselistorder i64 4294967295, { 1, 2, 0 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 1, 15, 16, 2, 18, 4, 3, 19, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !101

; uselistorder directives
  uselistorder i32 1, { 1, 10, 9, 2, 13, 4, 3, 8, 14, 5, 11, 6, 0, 12, 7 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!33 = !{i64 4718}
!34 = !{i64 4725}
!35 = !{i64 4747}
!36 = !{i64 4767}
!37 = !{i64 4771}
!38 = !{i64 4773}
!39 = !{i64 4782}
!40 = !{i64 4791}
!41 = !{i64 4793}
!42 = !{i64 4799}
!43 = !{i64 4800}
!44 = !{i64 4813}
!45 = !{i64 4819}
!46 = !{i64 4827}
!47 = !{i64 4836}
!48 = !{i64 4841}
!49 = !{i64 4908}
!50 = !{i64 4853}
!51 = !{i64 4863}
!52 = !{i64 4887}
!53 = !{i64 4891}
!54 = !{i64 4896}
!55 = !{i64 4913}
!56 = !{i64 4920}
!57 = !{i64 4923}
!58 = !{i64 4935}
!59 = !{i64 4959}
!60 = !{i64 4966}
!61 = !{i64 4967}
!62 = !{i64 5094}
!63 = !{i64 5099}
!64 = !{i64 5102}
!65 = !{i64 4996}
!66 = !{i64 5001}
!67 = !{i64 5011}
!68 = !{i64 5036}
!69 = !{i64 5042}
!70 = !{i64 5045}
!71 = !{i64 5047}
!72 = !{i64 5052}
!73 = !{i64 5058}
!74 = !{i64 5065}
!75 = !{i64 5072}
!76 = !{i64 5074}
!77 = !{i64 5077}
!78 = !{i64 5111}
!79 = !{i64 5112}
!80 = !{i64 5124}
!81 = !{i64 5144}
!82 = !{i64 5151}
!83 = !{i64 5171}
!84 = !{i64 5198}
!85 = !{i64 5218}
!86 = !{i64 5245}
!87 = !{i64 5250}
!88 = !{i64 5253}
!89 = !{i64 5255}
!90 = !{i64 5274}
!91 = !{i64 5286}
!92 = !{i64 5291}
!93 = !{i64 5298}
!94 = !{i64 5303}
!95 = !{i64 5318}
!96 = !{i64 5330}
!97 = !{i64 5344}
!98 = !{i64 5353}
!99 = !{i64 5355}
!100 = !{i64 5361}
!101 = !{i64 5376}
