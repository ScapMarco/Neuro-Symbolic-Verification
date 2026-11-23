source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4030 = global i64 0
@global_var_2008 = constant [27 x i8] c"abcdefghijklmnopqrstuvwxyz\00"
@global_var_2023 = constant [27 x i8] c"ABCDEFGHIJKLMNOPQRSTUVWXYZ\00"
@global_var_203e = constant [11 x i8] c"0123456789\00"
@global_var_2049 = constant [17 x i8] c"!@#$%^&*()_+=-`~\00"
@global_var_4010 = local_unnamed_addr global [4 x i8*] [i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2008, i32 0, i32 0), i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2023, i32 0, i32 0), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_203e, i32 0, i32 0), i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2049, i32 0, i32 0)]
@global_var_4018 = local_unnamed_addr global [3 x i8*] [i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2023, i32 0, i32 0), i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_203e, i32 0, i32 0), i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2049, i32 0, i32 0)]
@global_var_4020 = local_unnamed_addr global [2 x i8*] [i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_203e, i32 0, i32 0), i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2049, i32 0, i32 0)]
@global_var_4028 = local_unnamed_addr global [17 x i8]* @global_var_2049
@global_var_2060 = constant [36 x i8] c"Enter the desired password length: \00"
@global_var_2084 = constant [3 x i8] c"%d\00"
@global_var_2087 = constant [22 x i8] c"Your password is: %s\0A\00"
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

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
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
  %3 = call i32 @__libc_start_main(i64 5020, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4030 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4030 to i8*), align 8, !insn.addr !20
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
  store i8 1, i8* bitcast (i64* @global_var_4030 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @random_character(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  %0 = call i32 @rand(), !insn.addr !31
  %1 = sext i32 %0 to i64, !insn.addr !32
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %3 = call i32 @strlen(i8* %2), !insn.addr !33
  %4 = sext i32 %3 to i64, !insn.addr !33
  %5 = urem i64 %1, %4
  %sext = mul i64 %5, 4294967296
  %6 = ashr exact i64 %sext, 32, !insn.addr !34
  %7 = add i64 %6, %arg1, !insn.addr !35
  %8 = inttoptr i64 %7 to i8*, !insn.addr !36
  %9 = load i8, i8* %8, align 1, !insn.addr !36
  %10 = zext i8 %9 to i64, !insn.addr !36
  ret i64 %10, !insn.addr !37
}

define i64 @generate_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_129b:
  %storemerge.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-40.0.reg2mem = alloca i8**, !insn.addr !38
  %indvars.iv.reg2mem = alloca i64, !insn.addr !38
  %0 = trunc i64 %arg1 to i32, !insn.addr !39
  %1 = add i32 %0, 1, !insn.addr !40
  %2 = call i64* @malloc(i32 %1), !insn.addr !41
  %3 = icmp eq i64* %2, null, !insn.addr !42
  %4 = icmp eq i1 %3, false, !insn.addr !43
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !43
  br i1 %4, label %dec_label_pc_1376.preheader, label %dec_label_pc_1396, !insn.addr !43

dec_label_pc_1376.preheader:                      ; preds = %dec_label_pc_129b
  %5 = ptrtoint i64* %2 to i64, !insn.addr !41
  %6 = icmp sgt i32 %0, 0, !insn.addr !44
  br i1 %6, label %dec_label_pc_12dc.preheader, label %dec_label_pc_1382, !insn.addr !44

dec_label_pc_12dc.preheader:                      ; preds = %dec_label_pc_1376.preheader
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12dc

dec_label_pc_12dc:                                ; preds = %dec_label_pc_12dc.preheader, %dec_label_pc_1356
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = call i32 @rand(), !insn.addr !45
  %8 = srem i32 %7, 4, !insn.addr !46
  store i8** null, i8*** %stack_var_-40.0.reg2mem
  switch i32 %8, label %dec_label_pc_1356 [
    i32 3, label %dec_label_pc_134a
    i32 2, label %dec_label_pc_133d
    i32 0, label %dec_label_pc_1323
    i32 1, label %dec_label_pc_1330
  ]

dec_label_pc_1323:                                ; preds = %dec_label_pc_12dc
  %9 = load i64, i64* bitcast ([4 x i8*]* @global_var_4010 to i64*), align 16, !insn.addr !47
  %10 = inttoptr i64 %9 to i8**, !insn.addr !48
  store i8** %10, i8*** %stack_var_-40.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1356, !insn.addr !49

dec_label_pc_1330:                                ; preds = %dec_label_pc_12dc
  %11 = load i64, i64* bitcast ([3 x i8*]* @global_var_4018 to i64*), align 16, !insn.addr !50
  %12 = inttoptr i64 %11 to i8**, !insn.addr !51
  store i8** %12, i8*** %stack_var_-40.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1356, !insn.addr !52

dec_label_pc_133d:                                ; preds = %dec_label_pc_12dc
  %13 = load i64, i64* bitcast ([2 x i8*]* @global_var_4020 to i64*), align 8, !insn.addr !53
  %14 = inttoptr i64 %13 to i8**, !insn.addr !54
  store i8** %14, i8*** %stack_var_-40.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_1356, !insn.addr !55

dec_label_pc_134a:                                ; preds = %dec_label_pc_12dc
  %15 = load [17 x i8]*, [17 x i8]** @global_var_4028, align 8, !insn.addr !56
  %16 = bitcast [17 x i8]* %15 to i8**
  store i8** %16, i8*** %stack_var_-40.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1356, !insn.addr !57

dec_label_pc_1356:                                ; preds = %dec_label_pc_12dc, %dec_label_pc_134a, %dec_label_pc_133d, %dec_label_pc_1330, %dec_label_pc_1323
  %stack_var_-40.0.reload = load i8**, i8*** %stack_var_-40.0.reg2mem
  %17 = add i64 %indvars.iv.reload, %5, !insn.addr !58
  %18 = ptrtoint i8** %stack_var_-40.0.reload to i64, !insn.addr !59
  %19 = call i64 @random_character(i64 %18), !insn.addr !60
  %20 = trunc i64 %19 to i8, !insn.addr !61
  %21 = inttoptr i64 %17 to i8*, !insn.addr !61
  store i8 %20, i8* %21, align 1, !insn.addr !61
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !44
  br i1 %exitcond, label %dec_label_pc_1382, label %dec_label_pc_12dc, !insn.addr !44

dec_label_pc_1382:                                ; preds = %dec_label_pc_1356, %dec_label_pc_1376.preheader
  %sext = mul i64 %arg1, 4294967296
  %22 = ashr exact i64 %sext, 32, !insn.addr !62
  %23 = add i64 %22, %5, !insn.addr !63
  %24 = inttoptr i64 %23 to i8*, !insn.addr !64
  store i8 0, i8* %24, align 1, !insn.addr !64
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !65
  br label %dec_label_pc_1396, !insn.addr !65

dec_label_pc_1396:                                ; preds = %dec_label_pc_129b, %dec_label_pc_1382
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !66

; uselistorder directives
  uselistorder i64* %2, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i8*** %stack_var_-40.0.reg2mem, { 0, 5, 4, 2, 3, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i32 0, { 1, 0, 2, 3, 4, 5, 6, 7, 8, 9 }
  uselistorder label %dec_label_pc_1396, { 1, 0 }
  uselistorder label %dec_label_pc_1356, { 1, 2, 3, 4, 0 }
  uselistorder label %dec_label_pc_12dc, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_139c:
  %rax.0.reg2mem = alloca i64, !insn.addr !67
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %1 = call i32 @time(i32* null), !insn.addr !69
  call void @srand(i32 %1), !insn.addr !70
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !71
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2084, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !72
  %4 = load i64, i64* %stack_var_-28, align 8, !insn.addr !73
  %5 = and i64 %4, 4294967295, !insn.addr !74
  %6 = call i64 @generate_password(i64 %5), !insn.addr !75
  %7 = inttoptr i64 %6 to i8*, !insn.addr !76
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2087, i64 0, i64 0), i8* %7), !insn.addr !76
  %9 = inttoptr i64 %6 to i64*, !insn.addr !77
  call void @free(i64* %9), !insn.addr !77
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !78
  %11 = icmp eq i64 %0, %10, !insn.addr !78
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !79
  br i1 %11, label %dec_label_pc_1445, label %dec_label_pc_1440, !insn.addr !79

dec_label_pc_1440:                                ; preds = %dec_label_pc_139c
  call void @__stack_chk_fail(), !insn.addr !80
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !80
  br label %dec_label_pc_1445, !insn.addr !80

dec_label_pc_1445:                                ; preds = %dec_label_pc_1440, %dec_label_pc_139c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !81

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 9, 10, 2, 1, 12, 4, 3, 13, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1448:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !82

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 7, 10, 5, 4, 3, 0, 9, 6 }
}

declare void @free(i64*) local_unnamed_addr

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
!31 = !{i64 4698}
!32 = !{i64 4703}
!33 = !{i64 4713}
!34 = !{i64 4744}
!35 = !{i64 4751}
!36 = !{i64 4754}
!37 = !{i64 4762}
!38 = !{i64 4763}
!39 = !{i64 4776}
!40 = !{i64 4782}
!41 = !{i64 4790}
!42 = !{i64 4799}
!43 = !{i64 4804}
!44 = !{i64 4988}
!45 = !{i64 4828}
!46 = !{i64 4848}
!47 = !{i64 4899}
!48 = !{i64 4906}
!49 = !{i64 4910}
!50 = !{i64 4912}
!51 = !{i64 4919}
!52 = !{i64 4923}
!53 = !{i64 4925}
!54 = !{i64 4932}
!55 = !{i64 4936}
!56 = !{i64 4938}
!57 = !{i64 4949}
!58 = !{i64 4960}
!59 = !{i64 4964}
!60 = !{i64 4971}
!61 = !{i64 4976}
!62 = !{i64 4997}
!63 = !{i64 5004}
!64 = !{i64 5007}
!65 = !{i64 5010}
!66 = !{i64 5019}
!67 = !{i64 5020}
!68 = !{i64 5032}
!69 = !{i64 5052}
!70 = !{i64 5059}
!71 = !{i64 5079}
!72 = !{i64 5106}
!73 = !{i64 5111}
!74 = !{i64 5114}
!75 = !{i64 5116}
!76 = !{i64 5147}
!77 = !{i64 5159}
!78 = !{i64 5173}
!79 = !{i64 5182}
!80 = !{i64 5184}
!81 = !{i64 5190}
!82 = !{i64 5204}
