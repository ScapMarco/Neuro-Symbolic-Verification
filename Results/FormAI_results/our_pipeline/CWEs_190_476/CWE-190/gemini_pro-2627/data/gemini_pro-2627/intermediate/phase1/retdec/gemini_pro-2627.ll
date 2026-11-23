source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [35 x i8] c"Enter the length of the sequence: \00"
@global_var_202b = constant [3 x i8] c"%d\00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i32 %c) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110(i32 %seed) local_unnamed_addr {
dec_label_pc_1110:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(i32* %timer) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %1 = call i32 @time(i32* null), !insn.addr !33
  call void @srand(i32 %1), !insn.addr !34
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !35
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202b, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !36
  %4 = load i64, i64* %stack_var_-28, align 8, !insn.addr !37
  %5 = trunc i64 %4 to i32, !insn.addr !37
  %6 = add i32 %5, 1, !insn.addr !38
  %7 = call i64* @malloc(i32 %6), !insn.addr !39
  %8 = ptrtoint i64* %7 to i64, !insn.addr !39
  %9 = load i64, i64* %stack_var_-28, align 8, !insn.addr !40
  %10 = and i64 %9, 4294967295, !insn.addr !41
  %11 = call i64 @generateSequence(i64 %8, i64 %10), !insn.addr !42
  %12 = load i64, i64* %stack_var_-28, align 8, !insn.addr !43
  %13 = and i64 %12, 4294967295, !insn.addr !44
  %14 = call i64 @printSequence(i64 %8, i64 %13), !insn.addr !45
  call void @free(i64* %7), !insn.addr !46
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %16 = icmp eq i64 %0, %15, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %16, label %dec_label_pc_12ff, label %dec_label_pc_12fa, !insn.addr !48

dec_label_pc_12fa:                                ; preds = %dec_label_pc_1249
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_12ff, !insn.addr !49

dec_label_pc_12ff:                                ; preds = %dec_label_pc_12fa, %dec_label_pc_1249
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 2, 3, 0 }
}

define i64 @generateSequence(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1301:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %arg2 to i32, !insn.addr !52
  %1 = icmp sgt i32 %0, 0, !insn.addr !53
  br i1 %1, label %dec_label_pc_1320.preheader, label %dec_label_pc_13b6, !insn.addr !53

dec_label_pc_1320.preheader:                      ; preds = %dec_label_pc_1301
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1320

dec_label_pc_1320:                                ; preds = %dec_label_pc_1320.preheader, %dec_label_pc_13a6
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = call i32 @rand(), !insn.addr !54
  %3 = srem i32 %2, 4, !insn.addr !55
  switch i32 %3, label %dec_label_pc_13a6 [
    i32 3, label %dec_label_pc_1395
    i32 2, label %dec_label_pc_1383
    i32 0, label %dec_label_pc_135f
    i32 1, label %dec_label_pc_1371
  ]

dec_label_pc_135f:                                ; preds = %dec_label_pc_1320
  %4 = add i64 %indvars.iv.reload, %arg1, !insn.addr !56
  %5 = inttoptr i64 %4 to i8*, !insn.addr !57
  store i8 65, i8* %5, align 1, !insn.addr !57
  br label %dec_label_pc_13a6, !insn.addr !58

dec_label_pc_1371:                                ; preds = %dec_label_pc_1320
  %6 = add i64 %indvars.iv.reload, %arg1, !insn.addr !59
  %7 = inttoptr i64 %6 to i8*, !insn.addr !60
  store i8 67, i8* %7, align 1, !insn.addr !60
  br label %dec_label_pc_13a6, !insn.addr !61

dec_label_pc_1383:                                ; preds = %dec_label_pc_1320
  %8 = add i64 %indvars.iv.reload, %arg1, !insn.addr !62
  %9 = inttoptr i64 %8 to i8*, !insn.addr !63
  store i8 71, i8* %9, align 1, !insn.addr !63
  br label %dec_label_pc_13a6, !insn.addr !64

dec_label_pc_1395:                                ; preds = %dec_label_pc_1320
  %10 = add i64 %indvars.iv.reload, %arg1, !insn.addr !65
  %11 = inttoptr i64 %10 to i8*, !insn.addr !66
  store i8 84, i8* %11, align 1, !insn.addr !66
  br label %dec_label_pc_13a6, !insn.addr !67

dec_label_pc_13a6:                                ; preds = %dec_label_pc_1320, %dec_label_pc_1395, %dec_label_pc_1383, %dec_label_pc_1371, %dec_label_pc_135f
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !53
  br i1 %exitcond, label %dec_label_pc_13b6, label %dec_label_pc_1320, !insn.addr !53

dec_label_pc_13b6:                                ; preds = %dec_label_pc_13a6, %dec_label_pc_1301
  %sext = mul i64 %arg2, 4294967296
  %12 = ashr exact i64 %sext, 32, !insn.addr !68
  %13 = add i64 %12, %arg1, !insn.addr !69
  %14 = inttoptr i64 %13 to i8*, !insn.addr !70
  store i8 0, i8* %14, align 1, !insn.addr !70
  ret i64 %13, !insn.addr !71

; uselistorder directives
  uselistorder i64 %13, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 0, 4, 3, 1, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 %arg1, { 0, 1, 2, 4, 3 }
  uselistorder label %dec_label_pc_13a6, { 1, 2, 3, 4, 0 }
  uselistorder label %dec_label_pc_1320, { 1, 0 }
}

define i64 @printSequence(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_13c9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !72
  %0 = trunc i64 %arg2 to i32, !insn.addr !73
  %1 = icmp sgt i32 %0, 0, !insn.addr !74
  br i1 %1, label %dec_label_pc_13e5.preheader, label %dec_label_pc_140b, !insn.addr !74

dec_label_pc_13e5.preheader:                      ; preds = %dec_label_pc_13c9
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13e5

dec_label_pc_13e5:                                ; preds = %dec_label_pc_13e5.preheader, %dec_label_pc_13e5
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %arg1, !insn.addr !75
  %3 = inttoptr i64 %2 to i8*, !insn.addr !76
  %4 = load i8, i8* %3, align 1, !insn.addr !76
  %5 = sext i8 %4 to i32, !insn.addr !77
  %6 = call i32 @putchar(i32 %5), !insn.addr !78
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !74
  br i1 %exitcond, label %dec_label_pc_140b, label %dec_label_pc_13e5, !insn.addr !74

dec_label_pc_140b:                                ; preds = %dec_label_pc_13e5, %dec_label_pc_13c9
  %7 = call i32 @putchar(i32 10), !insn.addr !79
  %8 = sext i32 %7 to i64, !insn.addr !79
  ret i64 %8, !insn.addr !80

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 10, 4, 3, 11, 9 }
  uselistorder i32 0, { 0, 2, 1 }
  uselistorder label %dec_label_pc_13e5, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1418:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !81

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 9, 7, 4, 0, 8, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4693}
!33 = !{i64 4713}
!34 = !{i64 4720}
!35 = !{i64 4740}
!36 = !{i64 4767}
!37 = !{i64 4772}
!38 = !{i64 4775}
!39 = !{i64 4783}
!40 = !{i64 4792}
!41 = !{i64 4799}
!42 = !{i64 4804}
!43 = !{i64 4809}
!44 = !{i64 4816}
!45 = !{i64 4821}
!46 = !{i64 4833}
!47 = !{i64 4847}
!48 = !{i64 4856}
!49 = !{i64 4858}
!50 = !{i64 4864}
!51 = !{i64 4865}
!52 = !{i64 5037}
!53 = !{i64 5040}
!54 = !{i64 4896}
!55 = !{i64 4916}
!56 = !{i64 4969}
!57 = !{i64 4972}
!58 = !{i64 4975}
!59 = !{i64 4987}
!60 = !{i64 4990}
!61 = !{i64 4993}
!62 = !{i64 5005}
!63 = !{i64 5008}
!64 = !{i64 5011}
!65 = !{i64 5023}
!66 = !{i64 5026}
!67 = !{i64 5029}
!68 = !{i64 5049}
!69 = !{i64 5056}
!70 = !{i64 5059}
!71 = !{i64 5064}
!72 = !{i64 5065}
!73 = !{i64 5126}
!74 = !{i64 5129}
!75 = !{i64 5103}
!76 = !{i64 5106}
!77 = !{i64 5112}
!78 = !{i64 5114}
!79 = !{i64 5136}
!80 = !{i64 5143}
!81 = !{i64 5156}
