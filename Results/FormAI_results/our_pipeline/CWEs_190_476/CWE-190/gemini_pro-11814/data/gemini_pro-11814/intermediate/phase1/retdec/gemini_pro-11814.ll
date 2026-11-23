source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [18 x i8] c"Enter your name: \00"
@global_var_201a = constant [3 x i8] c"%s\00"
@global_var_2020 = constant [54 x i8] c"Enter the length of the test string (in characters): \00"
@global_var_2056 = constant [3 x i8] c"%d\00"
@global_var_2060 = constant [46 x i8] c"Type the following string as fast as you can:\00"
@global_var_208e = constant [12 x i8] c"Type here: \00"
@global_var_20c0 = local_unnamed_addr constant i64 4696837146684686336
@global_var_209a = constant [30 x i8] c"Your typing speed is: %d WPM\0A\00"
@0 = external global i32
@global_var_20b8 = local_unnamed_addr constant i32 1114636288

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

define void @function_10e0(i64* %d) local_unnamed_addr {
dec_label_pc_10e0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10f0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10f0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @clock(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1150(i32 %seed) local_unnamed_addr {
dec_label_pc_1150:
  call void @srand(i32 %seed), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1160(i32* %timer) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @time(i32* %timer), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1180(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i32 @function_1190() local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @rand(), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 4979, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  %3 = icmp eq i8 %2, 0, !insn.addr !22
  %4 = icmp eq i1 %3, false, !insn.addr !23
  br i1 %4, label %dec_label_pc_1278, label %dec_label_pc_124d, !insn.addr !23

dec_label_pc_124d:                                ; preds = %dec_label_pc_1240
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !24
  %6 = icmp eq i64 %5, 0, !insn.addr !24
  br i1 %6, label %dec_label_pc_1267, label %dec_label_pc_125b, !insn.addr !25

dec_label_pc_125b:                                ; preds = %dec_label_pc_124d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !26
  %8 = inttoptr i64 %7 to i64*, !insn.addr !27
  call void @__cxa_finalize(i64* %8), !insn.addr !27
  br label %dec_label_pc_1267, !insn.addr !27

dec_label_pc_1267:                                ; preds = %dec_label_pc_125b, %dec_label_pc_124d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !28
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @generate_random_string(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !33
  %0 = trunc i64 %arg1 to i32, !insn.addr !34
  %1 = add i32 %0, 1, !insn.addr !35
  %2 = call i64* @malloc(i32 %1), !insn.addr !36
  %3 = ptrtoint i64* %2 to i64, !insn.addr !36
  %4 = icmp sgt i32 %0, 0, !insn.addr !37
  br i1 %4, label %dec_label_pc_12b5.preheader, label %dec_label_pc_1308, !insn.addr !37

dec_label_pc_12b5.preheader:                      ; preds = %dec_label_pc_1289
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12b5

dec_label_pc_12b5:                                ; preds = %dec_label_pc_12b5.preheader, %dec_label_pc_12b5
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i32 @rand(), !insn.addr !38
  %6 = srem i32 %5, 26
  %7 = trunc i32 %6 to i8
  %8 = add i8 %7, 97, !insn.addr !39
  %9 = add i64 %indvars.iv.reload, %3, !insn.addr !40
  %10 = inttoptr i64 %9 to i8*, !insn.addr !41
  store i8 %8, i8* %10, align 1, !insn.addr !41
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !37
  br i1 %exitcond, label %dec_label_pc_1308, label %dec_label_pc_12b5, !insn.addr !37

dec_label_pc_1308:                                ; preds = %dec_label_pc_12b5, %dec_label_pc_1289
  %sext = mul i64 %arg1, 4294967296
  %11 = ashr exact i64 %sext, 32, !insn.addr !42
  %12 = add i64 %11, %3, !insn.addr !43
  %13 = inttoptr i64 %12 to i8*, !insn.addr !44
  store i8 0, i8* %13, align 1, !insn.addr !44
  ret i64 %3, !insn.addr !45

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_12b5, { 1, 0 }
}

define i64 @calculate_wpm(i64 %arg1) local_unnamed_addr {
dec_label_pc_131e:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movss(i128 %1), !insn.addr !46
  %3 = trunc i64 %2 to i32, !insn.addr !46
  %sext = mul i64 %arg1, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !47
  %narrow = mul nsw i64 %4, 1717986919
  %5 = udiv i64 %narrow, 4294967296, !insn.addr !48
  %6 = trunc i64 %5 to i32, !insn.addr !49
  %7 = ashr i32 %6, 1, !insn.addr !49
  %8 = trunc i64 %arg1 to i32, !insn.addr !50
  %9 = ashr i32 %8, 31, !insn.addr !50
  %10 = sub nsw i32 %7, %9, !insn.addr !51
  %11 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !52
  %12 = call i128 @__asm_cvtsi2ss(i32 %10), !insn.addr !53
  %13 = call i128 @__asm_movss.1(i32 %3), !insn.addr !54
  %14 = call i128 @__asm_movss.1(i32 1114636288), !insn.addr !55
  %15 = call i128 @__asm_divss(i128 %13, i128 %14), !insn.addr !56
  %16 = call i128 @__asm_divss(i128 %12, i128 %15), !insn.addr !57
  %17 = call i64 @__asm_movss(i128 %16), !insn.addr !58
  %18 = trunc i64 %17 to i32, !insn.addr !58
  %19 = call i128 @__asm_movss.1(i32 %18), !insn.addr !59
  %20 = call i32 @__asm_cvttss2si(i128 %19), !insn.addr !60
  %21 = sext i32 %20 to i64, !insn.addr !60
  ret i64 %21, !insn.addr !61

; uselistorder directives
  uselistorder i128 %1, { 1, 2, 0 }
  uselistorder i64 4294967296, { 2, 0, 1 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1373:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %1 = load i128, i128* %0
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-572 = alloca i64, align 8
  %stack_var_-536 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %3 = call i32 @time(i32* null), !insn.addr !64
  call void @srand(i32 %3), !insn.addr !65
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !66
  %5 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201a, i64 0, i64 0), i64* nonnull %stack_var_-536), !insn.addr !67
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !68
  %7 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2056, i64 0, i64 0), i64* nonnull %stack_var_-572), !insn.addr !69
  %8 = load i64, i64* %stack_var_-572, align 8, !insn.addr !70
  %9 = and i64 %8, 4294967295, !insn.addr !71
  %10 = call i64 @generate_random_string(i64 %9), !insn.addr !72
  %11 = call i32 @puts(i8* getelementptr inbounds ([46 x i8], [46 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !73
  %12 = inttoptr i64 %10 to i8*, !insn.addr !74
  %13 = call i32 @puts(i8* %12), !insn.addr !74
  %14 = call i32 @clock(), !insn.addr !75
  %15 = sext i32 %14 to i64, !insn.addr !75
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_208e, i64 0, i64 0)), !insn.addr !76
  %17 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201a, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !77
  %18 = call i32 @clock(), !insn.addr !78
  %19 = sext i32 %18 to i64, !insn.addr !78
  %20 = sub nsw i64 %19, %15, !insn.addr !79
  %21 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !80
  %22 = call i128 @__asm_cvtsi2sd(i64 %20), !insn.addr !81
  %23 = call i128 @__asm_movsd(i64 4696837146684686336), !insn.addr !82
  %24 = call i128 @__asm_divsd(i128 %22, i128 %23), !insn.addr !83
  %25 = call i128 @__asm_cvtsd2ss(i128 %24), !insn.addr !84
  %26 = call i64 @__asm_movss(i128 %25), !insn.addr !85
  %27 = trunc i64 %26 to i32, !insn.addr !85
  %28 = call i32 @strlen(i8* %12), !insn.addr !86
  %29 = call i128 @__asm_movd(i32 %27), !insn.addr !87
  %30 = zext i32 %28 to i64, !insn.addr !88
  %31 = call i64 @calculate_wpm(i64 %30), !insn.addr !89
  %32 = and i64 %31, 4294967295, !insn.addr !90
  %33 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_209a, i64 0, i64 0), i64 %32), !insn.addr !91
  %34 = inttoptr i64 %10 to i64*, !insn.addr !92
  call void @free(i64* %34), !insn.addr !92
  %35 = call i64 @__readfsqword(i64 40), !insn.addr !93
  %36 = icmp eq i64 %2, %35, !insn.addr !93
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !94
  br i1 %36, label %dec_label_pc_151d, label %dec_label_pc_1518, !insn.addr !94

dec_label_pc_1518:                                ; preds = %dec_label_pc_1373
  call void @__stack_chk_fail(), !insn.addr !95
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !95
  br label %dec_label_pc_151d, !insn.addr !95

dec_label_pc_151d:                                ; preds = %dec_label_pc_1518, %dec_label_pc_1373
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !96

; uselistorder directives
  uselistorder i64* %stack_var_-572, { 1, 0 }
  uselistorder i32 ()* @clock, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 4294967295, { 1, 2, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 0, 2, 1, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 1, 19, 3, 2, 20, 18 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1520:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !97

; uselistorder directives
  uselistorder i32 1, { 3, 9, 8, 7, 4, 1, 11, 0, 12, 5, 2, 10, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @clock() local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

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

declare i64 @__asm_movss(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movss.1(i32) local_unnamed_addr

declare i128 @__asm_divss(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttss2si(i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i64) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsd2ss(i128) local_unnamed_addr

declare i128 @__asm_movd(i32) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4324}
!7 = !{i64 4340}
!8 = !{i64 4356}
!9 = !{i64 4372}
!10 = !{i64 4388}
!11 = !{i64 4404}
!12 = !{i64 4420}
!13 = !{i64 4436}
!14 = !{i64 4452}
!15 = !{i64 4468}
!16 = !{i64 4484}
!17 = !{i64 4500}
!18 = !{i64 4543}
!19 = !{i64 4549}
!20 = !{i64 4600}
!21 = !{i64 4664}
!22 = !{i64 4676}
!23 = !{i64 4683}
!24 = !{i64 4686}
!25 = !{i64 4697}
!26 = !{i64 4699}
!27 = !{i64 4706}
!28 = !{i64 4711}
!29 = !{i64 4716}
!30 = !{i64 4724}
!31 = !{i64 4728}
!32 = !{i64 4740}
!33 = !{i64 4745}
!34 = !{i64 4757}
!35 = !{i64 4763}
!36 = !{i64 4771}
!37 = !{i64 4870}
!38 = !{i64 4789}
!39 = !{i64 4838}
!40 = !{i64 4851}
!41 = !{i64 4858}
!42 = !{i64 4875}
!43 = !{i64 4882}
!44 = !{i64 4885}
!45 = !{i64 4893}
!46 = !{i64 4905}
!47 = !{i64 4913}
!48 = !{i64 4923}
!49 = !{i64 4927}
!50 = !{i64 4929}
!51 = !{i64 4932}
!52 = !{i64 4934}
!53 = !{i64 4938}
!54 = !{i64 4942}
!55 = !{i64 4947}
!56 = !{i64 4955}
!57 = !{i64 4959}
!58 = !{i64 4963}
!59 = !{i64 4968}
!60 = !{i64 4973}
!61 = !{i64 4978}
!62 = !{i64 4979}
!63 = !{i64 4994}
!64 = !{i64 5014}
!65 = !{i64 5021}
!66 = !{i64 5041}
!67 = !{i64 5071}
!68 = !{i64 5091}
!69 = !{i64 5121}
!70 = !{i64 5126}
!71 = !{i64 5132}
!72 = !{i64 5134}
!73 = !{i64 5156}
!74 = !{i64 5171}
!75 = !{i64 5176}
!76 = !{i64 5203}
!77 = !{i64 5233}
!78 = !{i64 5238}
!79 = !{i64 5257}
!80 = !{i64 5264}
!81 = !{i64 5268}
!82 = !{i64 5273}
!83 = !{i64 5281}
!84 = !{i64 5285}
!85 = !{i64 5289}
!86 = !{i64 5307}
!87 = !{i64 5320}
!88 = !{i64 5324}
!89 = !{i64 5326}
!90 = !{i64 5343}
!91 = !{i64 5360}
!92 = !{i64 5375}
!93 = !{i64 5389}
!94 = !{i64 5398}
!95 = !{i64 5400}
!96 = !{i64 5406}
!97 = !{i64 5420}
