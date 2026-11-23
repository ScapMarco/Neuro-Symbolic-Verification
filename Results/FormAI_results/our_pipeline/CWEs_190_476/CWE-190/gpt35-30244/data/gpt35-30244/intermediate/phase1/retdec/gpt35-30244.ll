source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [17 x i8] c"dna_sequence.txt\00"
@global_var_2017 = constant [27 x i8] c"Error: Unable to open file\00"
@global_var_2032 = constant [4 x i8] c"%d\0A\00"
@global_var_2038 = constant [25 x i8] c"The DNA sequence is: %s\0A\00"
@global_var_2098 = constant i64 -13907104107711
@global_var_2051 = constant [13 x i8] c"A count: %d\0A\00"
@global_var_205e = constant [13 x i8] c"T count: %d\0A\00"
@global_var_206b = constant [13 x i8] c"G count: %d\0A\00"
@global_var_2078 = constant [13 x i8] c"C count: %d\0A\00"
@global_var_2085 = constant [19 x i8] c"GC content: %.2f%\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"\0A\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"r\00"
@global_var_2036 = constant [2 x i8] c"\0A\00"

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

define i32 @function_1100(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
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

define i32 @function_1150(i8* %s, i8* %reject) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @strcspn(i8* %s, i8* %reject), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_1160(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define void @function_1190(i32 %status) local_unnamed_addr {
dec_label_pc_1190:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 4745, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1289:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %storemerge2.reg2mem = alloca i32, !insn.addr !33
  %.reg2mem = alloca i64, !insn.addr !33
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = load i128, i128* %0
  %stack_var_-64 = alloca i32, align 4
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !34
  store i32 0, i32* %stack_var_-64, align 4, !insn.addr !35
  %5 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !36
  %6 = icmp eq %_IO_FILE* %5, null, !insn.addr !37
  %7 = icmp eq i1 %6, false, !insn.addr !38
  br i1 %7, label %dec_label_pc_12f0, label %dec_label_pc_12d7, !insn.addr !38

dec_label_pc_12d7:                                ; preds = %dec_label_pc_1289
  %8 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2017, i64 0, i64 0)), !insn.addr !39
  call void @exit(i32 1), !insn.addr !40
  unreachable, !insn.addr !40

dec_label_pc_12f0:                                ; preds = %dec_label_pc_1289
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %5, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2032, i64 0, i64 0), i32* nonnull %stack_var_-64), !insn.addr !41
  %10 = load i32, i32* %stack_var_-64, align 4, !insn.addr !42
  %11 = add i32 %10, 1, !insn.addr !43
  %12 = call i64* @malloc(i32 %11), !insn.addr !44
  %13 = ptrtoint i64* %12 to i64, !insn.addr !44
  %14 = load i32, i32* %stack_var_-64, align 4, !insn.addr !45
  %15 = add i32 %14, 1, !insn.addr !46
  %16 = bitcast i64* %12 to i8*, !insn.addr !47
  %17 = call i8* @fgets(i8* %16, i32 %15, %_IO_FILE* %5), !insn.addr !47
  %18 = call i32 @strcspn(i8* %16, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2036, i64 0, i64 0)), !insn.addr !48
  %19 = sext i32 %18 to i64, !insn.addr !48
  %20 = add i64 %19, %13, !insn.addr !49
  %21 = inttoptr i64 %20 to i8*, !insn.addr !50
  store i8 0, i8* %21, align 1, !insn.addr !50
  %22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2038, i64 0, i64 0), i64* %12), !insn.addr !51
  %23 = load i32, i32* %stack_var_-64, align 4, !insn.addr !52
  %24 = icmp eq i32 %23, 0, !insn.addr !53
  br i1 %24, label %dec_label_pc_13fe, label %dec_label_pc_139b.lr.ph, !insn.addr !53

dec_label_pc_139b.lr.ph:                          ; preds = %dec_label_pc_12f0
  %25 = zext i32 %23 to i64
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge2.reg2mem
  br label %dec_label_pc_139b

dec_label_pc_139b:                                ; preds = %dec_label_pc_139b.lr.ph, %dec_label_pc_13f6
  %.reload = load i64, i64* %.reg2mem
  %26 = add i64 %.reload, %13, !insn.addr !54
  %27 = inttoptr i64 %26 to i8*, !insn.addr !55
  %28 = load i8, i8* %27, align 1, !insn.addr !55
  %29 = sext i8 %28 to i64, !insn.addr !56
  %30 = add nsw i64 %29, 4294967231, !insn.addr !56
  %31 = trunc i64 %30 to i32, !insn.addr !57
  %32 = icmp ult i32 %31, 52
  br i1 %32, label %dec_label_pc_13b6, label %dec_label_pc_13f6, !insn.addr !58

dec_label_pc_13b6:                                ; preds = %dec_label_pc_139b
  %33 = mul i64 %30, 4, !insn.addr !56
  %34 = and i64 %33, 17179869180, !insn.addr !59
  %35 = add i64 %34, ptrtoint (i64* @global_var_2098 to i64), !insn.addr !60
  %36 = inttoptr i64 %35 to i32*, !insn.addr !60
  %37 = load i32, i32* %36, align 4, !insn.addr !60
  %38 = sext i32 %37 to i64, !insn.addr !61
  %39 = add i64 %38, ptrtoint (i64* @global_var_2098 to i64), !insn.addr !62
  ret i64 %39, !insn.addr !63

dec_label_pc_13f6:                                ; preds = %dec_label_pc_139b
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %40 = add i32 %storemerge2.reload, 1, !insn.addr !64
  %41 = sext i32 %40 to i64, !insn.addr !53
  %42 = icmp slt i64 %41, %25, !insn.addr !53
  store i64 %41, i64* %.reg2mem, !insn.addr !53
  store i32 %40, i32* %storemerge2.reg2mem, !insn.addr !53
  br i1 %42, label %dec_label_pc_139b, label %dec_label_pc_13fe, !insn.addr !53

dec_label_pc_13fe:                                ; preds = %dec_label_pc_13f6, %dec_label_pc_12f0
  %43 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2051, i64 0, i64 0), i64 0), !insn.addr !65
  %44 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_205e, i64 0, i64 0), i64 0), !insn.addr !66
  %45 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_206b, i64 0, i64 0), i64 0), !insn.addr !67
  %46 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2078, i64 0, i64 0), i64 0), !insn.addr !68
  %47 = call i128 @__asm_pxor(i128 %3, i128 %3), !insn.addr !69
  %48 = call i128 @__asm_cvtsi2ss(i32 0), !insn.addr !70
  %49 = load i32, i32* %stack_var_-64, align 4, !insn.addr !71
  %50 = call i128 @__asm_pxor(i128 %2, i128 %2), !insn.addr !72
  %51 = call i128 @__asm_cvtsi2ss(i32 %49), !insn.addr !73
  %52 = call i128 @__asm_movaps(i128 %48), !insn.addr !74
  %53 = call i128 @__asm_divss(i128 %52, i128 %51), !insn.addr !75
  %54 = load i32, i32* inttoptr (i64 8552 to i32*), align 8, !insn.addr !76
  %55 = call i128 @__asm_movss(i32 %54), !insn.addr !76
  %56 = call i128 @__asm_mulss(i128 %55, i128 %53), !insn.addr !77
  %57 = call i64 @__asm_movss.1(i128 %56), !insn.addr !78
  %58 = trunc i64 %57 to i32, !insn.addr !78
  %59 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !79
  %60 = call i128 @__asm_cvtss2sd(i32 %58), !insn.addr !80
  %61 = call i64 @__asm_movq(i128 %60), !insn.addr !81
  %62 = call i128 @__asm_movq.2(i64 %61), !insn.addr !82
  %63 = trunc i128 %62 to i64, !insn.addr !83
  %64 = bitcast i64 %63 to double, !insn.addr !83
  %65 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2085, i64 0, i64 0), double %64, i64 0), !insn.addr !83
  call void @free(i64* %12), !insn.addr !84
  %66 = call i32 @fclose(%_IO_FILE* %5), !insn.addr !85
  %67 = call i64 @__readfsqword(i64 40), !insn.addr !86
  %68 = icmp eq i64 %4, %67, !insn.addr !86
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !87
  br i1 %68, label %dec_label_pc_14f1, label %dec_label_pc_14ec, !insn.addr !87

dec_label_pc_14ec:                                ; preds = %dec_label_pc_13fe
  call void @__stack_chk_fail(), !insn.addr !88
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !88
  br label %dec_label_pc_14f1, !insn.addr !88

dec_label_pc_14f1:                                ; preds = %dec_label_pc_14ec, %dec_label_pc_13fe
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !89

; uselistorder directives
  uselistorder i32* %stack_var_-64, { 2, 0, 3, 4, 1, 5 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i128* %0, { 2, 1, 0 }
  uselistorder i64 ptrtoint (i64* @global_var_2098 to i64), { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 5, 4, 3, 2, 1, 0, 6 }
  uselistorder i64 0, { 0, 8, 17, 18, 9, 19, 20, 10, 21, 22, 11, 23, 24, 12, 25, 26, 1, 27, 28, 3, 4, 29, 30, 31, 32, 5, 6, 33, 34, 36, 7, 2, 37, 13, 14, 15, 16, 35 }
  uselistorder i32 0, { 2, 0, 1, 3 }
  uselistorder label %dec_label_pc_139b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !90

; uselistorder directives
  uselistorder i32 1, { 2, 11, 7, 12, 8, 9, 5, 4, 3, 0, 1, 10, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @strcspn(i8*, i8*) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2ss(i32) local_unnamed_addr

declare i128 @__asm_movaps(i128) local_unnamed_addr

declare i128 @__asm_divss(i128, i128) local_unnamed_addr

declare i128 @__asm_movss(i32) local_unnamed_addr

declare i128 @__asm_mulss(i128, i128) local_unnamed_addr

declare i64 @__asm_movss.1(i128) local_unnamed_addr

declare i128 @__asm_cvtss2sd(i32) local_unnamed_addr

declare i64 @__asm_movq(i128) local_unnamed_addr

declare i128 @__asm_movq.2(i64) local_unnamed_addr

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
!35 = !{i64 4772}
!36 = !{i64 4807}
!37 = !{i64 4816}
!38 = !{i64 4821}
!39 = !{i64 4833}
!40 = !{i64 4843}
!41 = !{i64 4874}
!42 = !{i64 4879}
!43 = !{i64 4882}
!44 = !{i64 4890}
!45 = !{i64 4899}
!46 = !{i64 4902}
!47 = !{i64 4918}
!48 = !{i64 4940}
!49 = !{i64 4949}
!50 = !{i64 4952}
!51 = !{i64 4977}
!52 = !{i64 5110}
!53 = !{i64 5116}
!54 = !{i64 5029}
!55 = !{i64 5032}
!56 = !{i64 5038}
!57 = !{i64 5041}
!58 = !{i64 5044}
!59 = !{i64 5046}
!60 = !{i64 5063}
!61 = !{i64 5066}
!62 = !{i64 5075}
!63 = !{i64 5078}
!64 = !{i64 5106}
!65 = !{i64 5138}
!66 = !{i64 5163}
!67 = !{i64 5188}
!68 = !{i64 5213}
!69 = !{i64 5229}
!70 = !{i64 5233}
!71 = !{i64 5238}
!72 = !{i64 5241}
!73 = !{i64 5245}
!74 = !{i64 5249}
!75 = !{i64 5252}
!76 = !{i64 5256}
!77 = !{i64 5264}
!78 = !{i64 5268}
!79 = !{i64 5273}
!80 = !{i64 5277}
!81 = !{i64 5282}
!82 = !{i64 5287}
!83 = !{i64 5307}
!84 = !{i64 5319}
!85 = !{i64 5331}
!86 = !{i64 5345}
!87 = !{i64 5354}
!88 = !{i64 5356}
!89 = !{i64 5362}
!90 = !{i64 5376}
