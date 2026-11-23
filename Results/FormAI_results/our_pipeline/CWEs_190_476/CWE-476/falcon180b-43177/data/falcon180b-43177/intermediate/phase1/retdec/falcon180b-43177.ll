source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [42 x i8] c"Welcome to the Alien Language Translator!\00"
@global_var_2038 = constant [51 x i8] c"Enter an English word (or type 'done' to finish): \00"
@global_var_206d = constant [5 x i8] c"done\00"
@global_var_3ea0 = global i64 9
@global_var_2072 = constant [17 x i8] c"\0AEnglish   Alien\00"
@global_var_3e98 = global i64 216
@global_var_2083 = constant [10 x i8] c"%-20s %s\0A\00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"\0A\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_3e7 = global i1 false
@global_var_206b = constant [2 x i8] c"\0A\00"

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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1100(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_1110(i32 %c) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @toupper(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i8* @function_1160(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i32 @function_1170(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1180(i32 %size) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1190(i32 %c) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @isalpha(i32 %c), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i8* @function_11a0(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !17
  ret i8* %0, !insn.addr !17
}

define i8* @function_11b0(i8* %s) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i8* @strdup(i8* %s), !insn.addr !18
  ret i8* %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 4777, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (%_IO_FILE** @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4018, align 1, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* @global_var_4018, align 1, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-16084.0.lcssa.reg2mem = alloca i32, !insn.addr !34
  %storemerge35.reg2mem = alloca i32, !insn.addr !34
  %stack_var_-16084.06.reg2mem = alloca i32, !insn.addr !34
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call i32 @puts(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3e7 to i32), i32 0), label %dec_label_pc_14ac.thread, label %dec_label_pc_130a.lr.ph, !insn.addr !37

dec_label_pc_14ac.thread:                         ; preds = %dec_label_pc_12a9
  %2 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2072, i64 0, i64 0)), !insn.addr !38
  br label %dec_label_pc_152b

dec_label_pc_130a.lr.ph:                          ; preds = %dec_label_pc_12a9
  %3 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !39
  %4 = bitcast i64* %stack_var_-56 to i8*
  %5 = add i64 %3, -16
  store i32 0, i32* %stack_var_-16084.06.reg2mem
  br label %dec_label_pc_130a

dec_label_pc_130a:                                ; preds = %dec_label_pc_130a.lr.ph, %dec_label_pc_1440
  %stack_var_-16084.06.reload = load i32, i32* %stack_var_-16084.06.reg2mem
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([51 x i8], [51 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !40
  %7 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !41
  %8 = call i8* @fgets(i8* nonnull %4, i32 21, %_IO_FILE* %7), !insn.addr !42
  %9 = call i8* @strtok(i8* nonnull %4, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_206b, i64 0, i64 0)), !insn.addr !43
  %10 = call i32 @strcmp(i8* %9, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_206d, i64 0, i64 0)), !insn.addr !44
  %11 = icmp eq i32 %10, 0, !insn.addr !45
  store i32 %stack_var_-16084.06.reload, i32* %stack_var_-16084.0.lcssa.reg2mem, !insn.addr !46
  br i1 %11, label %dec_label_pc_14ac, label %dec_label_pc_1374, !insn.addr !46

dec_label_pc_1374:                                ; preds = %dec_label_pc_130a
  %12 = call i32 @strlen(i8* %9), !insn.addr !47
  %13 = add i32 %12, 1, !insn.addr !48
  %14 = call i64* @malloc(i32 %13), !insn.addr !49
  %15 = bitcast i64* %14 to i8*
  %16 = call i8* @strcpy(i8* %15, i8* %9), !insn.addr !50
  %17 = call i32 @strlen(i8* %15), !insn.addr !51
  %18 = icmp eq i32 %17, 0, !insn.addr !52
  %.pre = ptrtoint i64* %14 to i64
  store i32 0, i32* %storemerge35.reg2mem, !insn.addr !53
  br i1 %18, label %dec_label_pc_1440, label %dec_label_pc_13bb, !insn.addr !53

dec_label_pc_13bb:                                ; preds = %dec_label_pc_1374, %dec_label_pc_1418
  %storemerge35.reload = load i32, i32* %storemerge35.reg2mem
  %19 = sext i32 %storemerge35.reload to i64, !insn.addr !54
  %20 = add i64 %19, %.pre, !insn.addr !55
  %21 = inttoptr i64 %20 to i8*, !insn.addr !56
  %22 = load i8, i8* %21, align 1, !insn.addr !56
  %23 = sext i8 %22 to i32, !insn.addr !57
  %24 = call i32 @isalpha(i32 %23), !insn.addr !58
  %25 = icmp eq i32 %24, 0, !insn.addr !59
  br i1 %25, label %dec_label_pc_1418, label %dec_label_pc_13df, !insn.addr !60

dec_label_pc_13df:                                ; preds = %dec_label_pc_13bb
  %26 = load i8, i8* %21, align 1, !insn.addr !61
  %27 = sext i8 %26 to i32, !insn.addr !62
  %28 = call i32 @toupper(i32 %27), !insn.addr !63
  %29 = trunc i32 %28 to i8, !insn.addr !64
  store i8 %29, i8* %21, align 1, !insn.addr !64
  br label %dec_label_pc_1418, !insn.addr !64

dec_label_pc_1418:                                ; preds = %dec_label_pc_13df, %dec_label_pc_13bb
  %30 = add nuw i32 %storemerge35.reload, 1, !insn.addr !65
  %31 = call i32 @strlen(i8* %15), !insn.addr !51
  %32 = icmp ult i32 %30, %31, !insn.addr !52
  store i32 %30, i32* %storemerge35.reg2mem, !insn.addr !53
  br i1 %32, label %dec_label_pc_13bb, label %dec_label_pc_1440, !insn.addr !53

dec_label_pc_1440:                                ; preds = %dec_label_pc_1418, %dec_label_pc_1374
  %33 = call i8* @strdup(i8* %9), !insn.addr !66
  %34 = ptrtoint i8* %33 to i64, !insn.addr !66
  %35 = sext i32 %stack_var_-16084.06.reload to i64, !insn.addr !67
  %36 = mul i64 %35, 16, !insn.addr !68
  %37 = add i64 %36, %5, !insn.addr !69
  %38 = sub i64 %37, ptrtoint (i64* @global_var_3ea0 to i64), !insn.addr !70
  %39 = inttoptr i64 %38 to i64*, !insn.addr !71
  store i64 %34, i64* %39, align 8, !insn.addr !71
  %40 = add i64 %37, -16024, !insn.addr !72
  %41 = inttoptr i64 %40 to i64*, !insn.addr !73
  store i64 %.pre, i64* %41, align 8, !insn.addr !73
  %42 = add i32 %stack_var_-16084.06.reload, 1, !insn.addr !74
  %43 = icmp sgt i32 %42, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !37
  store i32 %42, i32* %stack_var_-16084.06.reg2mem, !insn.addr !37
  store i32 %42, i32* %stack_var_-16084.0.lcssa.reg2mem, !insn.addr !37
  br i1 %43, label %dec_label_pc_14ac, label %dec_label_pc_130a, !insn.addr !37

dec_label_pc_14ac:                                ; preds = %dec_label_pc_1440, %dec_label_pc_130a
  %stack_var_-16084.0.lcssa.reload = load i32, i32* %stack_var_-16084.0.lcssa.reg2mem
  %44 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2072, i64 0, i64 0)), !insn.addr !38
  %45 = icmp sgt i32 %stack_var_-16084.0.lcssa.reload, 0, !insn.addr !75
  br i1 %45, label %dec_label_pc_14c7.preheader, label %dec_label_pc_152b, !insn.addr !75

dec_label_pc_14c7.preheader:                      ; preds = %dec_label_pc_14ac
  %wide.trip.count = zext i32 %stack_var_-16084.0.lcssa.reload to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_14c7

dec_label_pc_14c7:                                ; preds = %dec_label_pc_14c7.preheader, %dec_label_pc_14c7
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %46 = mul i64 %indvars.iv.reload, 16, !insn.addr !76
  %47 = add i64 %46, %5, !insn.addr !77
  %48 = sub i64 %47, ptrtoint (i64* @global_var_3e98 to i64), !insn.addr !78
  %49 = inttoptr i64 %48 to i64*, !insn.addr !79
  %50 = load i64, i64* %49, align 8, !insn.addr !79
  %51 = sub i64 %47, ptrtoint (i64* @global_var_3ea0 to i64), !insn.addr !80
  %52 = inttoptr i64 %51 to i64*, !insn.addr !81
  %53 = load i64, i64* %52, align 8, !insn.addr !81
  %54 = inttoptr i64 %53 to i8*, !insn.addr !82
  %55 = inttoptr i64 %50 to i8*, !insn.addr !82
  %56 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2083, i64 0, i64 0), i8* %54, i8* %55), !insn.addr !82
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !75
  br i1 %exitcond, label %dec_label_pc_152b, label %dec_label_pc_14c7, !insn.addr !75

dec_label_pc_152b:                                ; preds = %dec_label_pc_14c7, %dec_label_pc_14ac.thread, %dec_label_pc_14ac
  %57 = call i64 @__readfsqword(i64 40), !insn.addr !83
  %58 = icmp eq i64 %0, %57, !insn.addr !83
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !84
  br i1 %58, label %dec_label_pc_1544, label %dec_label_pc_153f, !insn.addr !84

dec_label_pc_153f:                                ; preds = %dec_label_pc_152b
  call void @__stack_chk_fail(), !insn.addr !85
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !85
  br label %dec_label_pc_1544, !insn.addr !85

dec_label_pc_1544:                                ; preds = %dec_label_pc_153f, %dec_label_pc_152b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !86

; uselistorder directives
  uselistorder i32 %stack_var_-16084.0.lcssa.reload, { 1, 0 }
  uselistorder i64 %.pre, { 1, 0 }
  uselistorder i8* %15, { 1, 0, 2 }
  uselistorder i8* %9, { 0, 2, 1, 3 }
  uselistorder i32 %stack_var_-16084.06.reload, { 1, 2, 0 }
  uselistorder i32* %stack_var_-16084.06.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge35.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*)* @strlen, { 2, 0, 1, 3 }
  uselistorder %_IO_FILE** @global_var_4010, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2072, i64 0, i64 0), { 1, 0 }
  uselistorder i32 0, { 2, 5, 0, 3, 6, 1, 4 }
  uselistorder i1 false, { 1, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e7 to i32), { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 2, 0, 1, 3 }
  uselistorder i64 0, { 0, 12, 13, 1, 8, 9, 3, 4, 10, 11, 14, 15, 16, 17, 18, 5, 2, 19, 6, 7 }
  uselistorder label %dec_label_pc_152b, { 0, 2, 1 }
  uselistorder label %dec_label_pc_14c7, { 1, 0 }
  uselistorder label %dec_label_pc_13bb, { 1, 0 }
  uselistorder label %dec_label_pc_130a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_154c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !87

; uselistorder directives
  uselistorder i32 1, { 1, 13, 12, 8, 10, 9, 6, 5, 4, 3, 2, 0, 11, 7 }
}

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @toupper(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @isalpha(i32) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i8* @strdup(i8*) local_unnamed_addr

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
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 4829}
!36 = !{i64 4864}
!37 = !{i64 5283}
!38 = !{i64 5302}
!39 = !{i64 4782}
!40 = !{i64 4889}
!41 = !{i64 4894}
!42 = !{i64 4913}
!43 = !{i64 4935}
!44 = !{i64 4967}
!45 = !{i64 4972}
!46 = !{i64 4974}
!47 = !{i64 4990}
!48 = !{i64 4995}
!49 = !{i64 5002}
!50 = !{i64 5034}
!51 = !{i64 5170}
!52 = !{i64 5175}
!53 = !{i64 5178}
!54 = !{i64 5057}
!55 = !{i64 5067}
!56 = !{i64 5070}
!57 = !{i64 5076}
!58 = !{i64 5078}
!59 = !{i64 5083}
!60 = !{i64 5085}
!61 = !{i64 5106}
!62 = !{i64 5112}
!63 = !{i64 5114}
!64 = !{i64 5142}
!65 = !{i64 5144}
!66 = !{i64 5194}
!67 = !{i64 5208}
!68 = !{i64 5210}
!69 = !{i64 5218}
!70 = !{i64 5221}
!71 = !{i64 5227}
!72 = !{i64 5249}
!73 = !{i64 5263}
!74 = !{i64 5266}
!75 = !{i64 5417}
!76 = !{i64 5327}
!77 = !{i64 5335}
!78 = !{i64 5338}
!79 = !{i64 5344}
!80 = !{i64 5366}
!81 = !{i64 5372}
!82 = !{i64 5393}
!83 = !{i64 5428}
!84 = !{i64 5437}
!85 = !{i64 5439}
!86 = !{i64 5449}
!87 = !{i64 5464}
