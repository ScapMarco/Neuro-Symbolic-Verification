source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_20a8 = local_unnamed_addr constant i64 4633641066610819072
@global_var_2008 = constant [41 x i8] c"Enter the desired length of the string: \00"
@global_var_2031 = constant [3 x i8] c"%d\00"
@global_var_2038 = constant [54 x i8] c"Type the following string as quickly as possible:\0A%s\0A\00"
@global_var_206e = constant [3 x i8] c"%s\00"
@global_var_20b0 = local_unnamed_addr constant i64 4696837146684686336
@global_var_2078 = constant [45 x i8] c"Your typing speed is: %.2f words per minute\0A\00"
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

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @clock(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1130(i32 %seed) local_unnamed_addr {
dec_label_pc_1130:
  call void @srand(i32 %seed), !insn.addr !12
  ret void, !insn.addr !12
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
  %3 = call i32 @__libc_start_main(i64 4917, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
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

define i64 @generateString(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %0 = trunc i64 %arg1 to i32, !insn.addr !33
  %1 = add i32 %0, 1, !insn.addr !34
  %2 = call i64* @malloc(i32 %1), !insn.addr !35
  %3 = ptrtoint i64* %2 to i64, !insn.addr !35
  %4 = icmp sgt i32 %0, 0, !insn.addr !36
  br i1 %4, label %dec_label_pc_1295.preheader, label %dec_label_pc_12db, !insn.addr !36

dec_label_pc_1295.preheader:                      ; preds = %dec_label_pc_1269
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1295

dec_label_pc_1295:                                ; preds = %dec_label_pc_1295.preheader, %dec_label_pc_1295
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i32 @rand(), !insn.addr !37
  %6 = srem i32 %5, 26
  %7 = add i64 %indvars.iv.reload, %3, !insn.addr !38
  %8 = trunc i32 %6 to i8
  %9 = add i8 %8, 97, !insn.addr !39
  %10 = inttoptr i64 %7 to i8*, !insn.addr !39
  store i8 %9, i8* %10, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_12db, label %dec_label_pc_1295, !insn.addr !36

dec_label_pc_12db:                                ; preds = %dec_label_pc_1295, %dec_label_pc_1269
  %sext = mul i64 %arg1, 4294967296
  %11 = ashr exact i64 %sext, 32, !insn.addr !40
  %12 = add i64 %11, %3, !insn.addr !41
  %13 = inttoptr i64 %12 to i8*, !insn.addr !42
  store i8 0, i8* %13, align 1, !insn.addr !42
  ret i64 %3, !insn.addr !43

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1295, { 1, 0 }
}

define i128 @computeTypingSpeed(i64 %arg1) local_unnamed_addr {
dec_label_pc_12f1:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = call i64 @__asm_movsd(i128 %1), !insn.addr !44
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !45
  %4 = call i32 @strlen(i8* %3), !insn.addr !45
  %5 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !46
  %6 = call i128 @__asm_cvtsi2sd(i32 %4), !insn.addr !47
  %7 = call i128 @__asm_movapd(i128 %6), !insn.addr !48
  %8 = call i128 @__asm_divsd(i128 %7, i64 %2), !insn.addr !49
  %9 = call i128 @__asm_movsd.1(i64 4633641066610819072), !insn.addr !50
  %10 = call i128 @__asm_mulsd(i128 %9, i128 %8), !insn.addr !51
  ret i128 %10, !insn.addr !52

; uselistorder directives
  uselistorder i128 %1, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1335:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %1 = load i128, i128* %0
  %stack_var_-92 = alloca i64, align 8
  %stack_var_-104 = alloca i64, align 8
  %2 = ptrtoint i64* %stack_var_-104 to i64, !insn.addr !54
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %4 = call i32 @time(i32* null), !insn.addr !56
  call void @srand(i32 %4), !insn.addr !57
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([41 x i8], [41 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !58
  %6 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2031, i64 0, i64 0), i64* nonnull %stack_var_-92), !insn.addr !59
  %7 = load i64, i64* %stack_var_-92, align 8, !insn.addr !60
  %8 = and i64 %7, 4294967295, !insn.addr !61
  %9 = call i64 @generateString(i64 %8), !insn.addr !62
  %10 = inttoptr i64 %9 to i8*, !insn.addr !63
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([54 x i8], [54 x i8]* @global_var_2038, i64 0, i64 0), i8* %10), !insn.addr !63
  %12 = call i32 @clock(), !insn.addr !64
  %13 = load i64, i64* %stack_var_-92, align 8, !insn.addr !65
  %14 = mul i64 %13, 4294967296, !insn.addr !66
  %sext = add i64 %14, 4294967296
  %15 = ashr exact i64 %sext, 32, !insn.addr !67
  %16 = add nsw i64 %15, 15, !insn.addr !68
  %17 = udiv i64 %16, 16
  %18 = mul i64 %17, 16
  %19 = and i64 %18, -4096, !insn.addr !69
  %20 = sub i64 %2, %19, !insn.addr !70
  %21 = sext i32 %12 to i64, !insn.addr !64
  %22 = and i64 %18, 4080, !insn.addr !71
  %23 = sub i64 %20, %22, !insn.addr !72
  %24 = inttoptr i64 %23 to i8**, !insn.addr !73
  %25 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_206e, i64 0, i64 0), i8** %24), !insn.addr !73
  %26 = call i32 @clock(), !insn.addr !74
  %27 = sext i32 %26 to i64, !insn.addr !74
  %28 = sub nsw i64 %27, %21, !insn.addr !75
  %29 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !76
  %30 = call i128 @__asm_cvtsi2sd.2(i64 %28), !insn.addr !77
  %31 = call i128 @__asm_movsd.1(i64 4696837146684686336), !insn.addr !78
  %32 = call i128 @__asm_divsd.3(i128 %30, i128 %31), !insn.addr !79
  %33 = call i64 @__asm_movsd(i128 %32), !insn.addr !80
  %34 = call i128 @__asm_movq(i64 %33), !insn.addr !81
  %35 = call i128 @computeTypingSpeed(i64 %9), !insn.addr !82
  %36 = call i64 @__asm_movq.4(i128 %35), !insn.addr !83
  %37 = call i128 @__asm_movq(i64 %36), !insn.addr !84
  %38 = trunc i128 %37 to i64, !insn.addr !85
  %39 = bitcast i64 %38 to double, !insn.addr !85
  %40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([45 x i8], [45 x i8]* @global_var_2078, i64 0, i64 0), double %39), !insn.addr !85
  %41 = inttoptr i64 %9 to i64*, !insn.addr !86
  call void @free(i64* %41), !insn.addr !86
  %42 = call i64 @__readfsqword(i64 40), !insn.addr !87
  %43 = icmp eq i64 %3, %42, !insn.addr !87
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !88
  br i1 %43, label %dec_label_pc_14fe, label %dec_label_pc_14f9, !insn.addr !88

dec_label_pc_14f9:                                ; preds = %dec_label_pc_1335
  call void @__stack_chk_fail(), !insn.addr !89
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !89
  br label %dec_label_pc_14fe, !insn.addr !89

dec_label_pc_14fe:                                ; preds = %dec_label_pc_14f9, %dec_label_pc_1335
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !90

; uselistorder directives
  uselistorder i64 %18, { 1, 0 }
  uselistorder i64* %stack_var_-92, { 1, 2, 0 }
  uselistorder i64 4294967296, { 2, 0, 1 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 2, 0, 3 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 1, 15, 3, 2, 16, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1504:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !91

; uselistorder directives
  uselistorder i32 1, { 3, 8, 7, 4, 1, 0, 10, 5, 2, 9, 6 }
}

declare void @free(i64*) local_unnamed_addr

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

declare i64 @__asm_movsd(i128) local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movapd(i128) local_unnamed_addr

declare i128 @__asm_divsd(i128, i64) local_unnamed_addr

declare i128 @__asm_movsd.1(i64) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd.2(i64) local_unnamed_addr

declare i128 @__asm_divsd.3(i128, i128) local_unnamed_addr

declare i128 @__asm_movq(i64) local_unnamed_addr

declare i64 @__asm_movq.4(i128) local_unnamed_addr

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
!34 = !{i64 4731}
!35 = !{i64 4739}
!36 = !{i64 4825}
!37 = !{i64 4757}
!38 = !{i64 4808}
!39 = !{i64 4813}
!40 = !{i64 4830}
!41 = !{i64 4837}
!42 = !{i64 4840}
!43 = !{i64 4848}
!44 = !{i64 4865}
!45 = !{i64 4877}
!46 = !{i64 4885}
!47 = !{i64 4889}
!48 = !{i64 4894}
!49 = !{i64 4898}
!50 = !{i64 4903}
!51 = !{i64 4911}
!52 = !{i64 4916}
!53 = !{i64 4917}
!54 = !{i64 4926}
!55 = !{i64 4930}
!56 = !{i64 4956}
!57 = !{i64 4963}
!58 = !{i64 4983}
!59 = !{i64 5010}
!60 = !{i64 5015}
!61 = !{i64 5018}
!62 = !{i64 5020}
!63 = !{i64 5051}
!64 = !{i64 5056}
!65 = !{i64 5065}
!66 = !{i64 5068}
!67 = !{i64 5082}
!68 = !{i64 5093}
!69 = !{i64 5116}
!70 = !{i64 5126}
!71 = !{i64 5155}
!72 = !{i64 5161}
!73 = !{i64 5227}
!74 = !{i64 5232}
!75 = !{i64 5245}
!76 = !{i64 5249}
!77 = !{i64 5253}
!78 = !{i64 5258}
!79 = !{i64 5266}
!80 = !{i64 5270}
!81 = !{i64 5283}
!82 = !{i64 5291}
!83 = !{i64 5296}
!84 = !{i64 5309}
!85 = !{i64 5329}
!86 = !{i64 5341}
!87 = !{i64 5358}
!88 = !{i64 5367}
!89 = !{i64 5369}
!90 = !{i64 5379}
!91 = !{i64 5392}
