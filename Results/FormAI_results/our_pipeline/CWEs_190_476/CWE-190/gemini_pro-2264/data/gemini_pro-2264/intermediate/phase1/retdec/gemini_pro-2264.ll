source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2006 = constant [6 x i8] c"fopen\00"
@global_var_200c = constant [7 x i8] c"malloc\00"
@global_var_2013 = constant [4 x i8] c"%d\0A\00"
@global_var_2017 = constant [22 x i8] c"Usage: %s <filename>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_2004 = constant [2 x i8] c"r\00"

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

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1140(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1150(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1160(i32 %size) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1170(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define %_IO_FILE* @function_1180(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define void @function_1190(i8* %s) local_unnamed_addr {
dec_label_pc_1190:
  call void @perror(i8* %s), !insn.addr !17
  ret void, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5274, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 16400, !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !22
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @read_book(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !35
  %3 = icmp eq i1 %2, false, !insn.addr !36
  br i1 %3, label %dec_label_pc_12d3, label %dec_label_pc_12ba, !insn.addr !36

dec_label_pc_12ba:                                ; preds = %dec_label_pc_1289
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2006, i64 0, i64 0)), !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_13f2, !insn.addr !38

dec_label_pc_12d3:                                ; preds = %dec_label_pc_1289
  %4 = call i64* @malloc(i32 24), !insn.addr !39
  %5 = icmp eq i64* %4, null, !insn.addr !40
  %6 = icmp eq i1 %5, false, !insn.addr !41
  br i1 %6, label %dec_label_pc_130d, label %dec_label_pc_12e8, !insn.addr !41

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12d3
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_200c, i64 0, i64 0)), !insn.addr !42
  %7 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_13f2, !insn.addr !44

dec_label_pc_130d:                                ; preds = %dec_label_pc_12d3
  %8 = ptrtoint i64* %4 to i64, !insn.addr !39
  %9 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !45
  %10 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !46
  %11 = add i64 %8, 8, !insn.addr !47
  %12 = inttoptr i64 %11 to i32*, !insn.addr !47
  store i32 %10, i32* %12, align 4, !insn.addr !47
  %13 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 0), !insn.addr !48
  %14 = load i32, i32* %12, align 4, !insn.addr !49
  %15 = add i32 %14, 1, !insn.addr !50
  %16 = call i64* @malloc(i32 %15), !insn.addr !51
  %17 = ptrtoint i64* %16 to i64, !insn.addr !51
  %18 = add i64 %8, 16, !insn.addr !52
  %19 = inttoptr i64 %18 to i64*, !insn.addr !52
  store i64 %17, i64* %19, align 8, !insn.addr !52
  %20 = icmp eq i64* %16, null, !insn.addr !53
  %21 = icmp eq i1 %20, false, !insn.addr !54
  br i1 %21, label %dec_label_pc_13a8, label %dec_label_pc_137a, !insn.addr !54

dec_label_pc_137a:                                ; preds = %dec_label_pc_130d
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_200c, i64 0, i64 0)), !insn.addr !55
  %22 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !56
  call void @free(i64* %4), !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_13f2, !insn.addr !58

dec_label_pc_13a8:                                ; preds = %dec_label_pc_130d
  %23 = load i32, i32* %12, align 4, !insn.addr !59
  %24 = call i32 @fread(i64* %16, i32 1, i32 %23, %_IO_FILE* %1), !insn.addr !60
  %25 = load i64, i64* %19, align 8, !insn.addr !61
  %26 = load i32, i32* %12, align 4, !insn.addr !62
  %27 = sext i32 %26 to i64, !insn.addr !63
  %28 = add i64 %25, %27, !insn.addr !64
  %29 = inttoptr i64 %28 to i8*, !insn.addr !65
  store i8 0, i8* %29, align 1, !insn.addr !65
  %30 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !66
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !67
  br label %dec_label_pc_13f2, !insn.addr !67

dec_label_pc_13f2:                                ; preds = %dec_label_pc_13a8, %dec_label_pc_137a, %dec_label_pc_12e8, %dec_label_pc_12ba
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !68

; uselistorder directives
  uselistorder i64* %16, { 1, 0, 2 }
  uselistorder i64* %4, { 0, 2, 1 }
  uselistorder %_IO_FILE* %1, { 2, 3, 1, 4, 6, 5, 0, 7 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 2, 1, 0, 3 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 2, 1, 0, 3 }
}

define i64 @free_book(i64 %arg1) local_unnamed_addr {
dec_label_pc_13f4:
  %0 = icmp eq i64 %arg1, 0, !insn.addr !69
  br i1 %0, label %dec_label_pc_141f, label %dec_label_pc_1410, !insn.addr !70

dec_label_pc_1410:                                ; preds = %dec_label_pc_13f4
  %1 = inttoptr i64 %arg1 to i64*, !insn.addr !71
  call void @free(i64* %1), !insn.addr !71
  br label %dec_label_pc_141f, !insn.addr !71

dec_label_pc_141f:                                ; preds = %dec_label_pc_1410, %dec_label_pc_13f4
  %2 = add i64 %arg1, 16, !insn.addr !72
  %3 = inttoptr i64 %2 to i64*, !insn.addr !72
  %4 = load i64, i64* %3, align 8, !insn.addr !72
  %5 = icmp eq i64 %4, 0, !insn.addr !73
  br i1 %5, label %dec_label_pc_143c, label %dec_label_pc_142c, !insn.addr !74

dec_label_pc_142c:                                ; preds = %dec_label_pc_141f
  %6 = inttoptr i64 %4 to i64*, !insn.addr !75
  call void @free(i64* %6), !insn.addr !75
  br label %dec_label_pc_143c, !insn.addr !75

dec_label_pc_143c:                                ; preds = %dec_label_pc_142c, %dec_label_pc_141f
  %7 = inttoptr i64 %arg1 to i64*, !insn.addr !76
  call void @free(i64* %7), !insn.addr !76
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !77

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder void (i64*)* @free, { 3, 2, 1, 0, 4 }
  uselistorder i64 %arg1, { 1, 2, 0, 3 }
}

define i64 @print_book(i64 %arg1) local_unnamed_addr {
dec_label_pc_144b:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !78
  %1 = call i32 @puts(i8* %0), !insn.addr !78
  %2 = add i64 %arg1, 8, !insn.addr !79
  %3 = inttoptr i64 %2 to i32*, !insn.addr !79
  %4 = load i32, i32* %3, align 4, !insn.addr !79
  %5 = zext i32 %4 to i64, !insn.addr !80
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2013, i64 0, i64 0), i64 %5), !insn.addr !81
  %7 = add i64 %arg1, 16, !insn.addr !82
  %8 = inttoptr i64 %7 to i64*, !insn.addr !82
  %9 = load i64, i64* %8, align 8, !insn.addr !82
  %10 = inttoptr i64 %9 to i8*, !insn.addr !83
  %11 = call i32 @puts(i8* %10), !insn.addr !83
  %12 = sext i32 %11 to i64, !insn.addr !83
  ret i64 %12, !insn.addr !84

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_149a:
  %rax.0.reg2mem = alloca i64, !insn.addr !85
  %0 = trunc i64 %argc to i32, !insn.addr !86
  %1 = icmp eq i32 %0, 2, !insn.addr !87
  br i1 %1, label %dec_label_pc_14df, label %dec_label_pc_14b3, !insn.addr !88

dec_label_pc_14b3:                                ; preds = %dec_label_pc_149a
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !89
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2017, i64 0, i64 0), i8** %argv), !insn.addr !90
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !91
  br label %dec_label_pc_1521, !insn.addr !91

dec_label_pc_14df:                                ; preds = %dec_label_pc_149a
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !92
  %6 = inttoptr i64 %5 to i64*, !insn.addr !93
  %7 = load i64, i64* %6, align 8, !insn.addr !93
  %8 = call i64 @read_book(i64 %7), !insn.addr !94
  %9 = icmp eq i64 %8, 0, !insn.addr !95
  %10 = icmp eq i1 %9, false, !insn.addr !96
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %10, label %dec_label_pc_1504, label %dec_label_pc_1521, !insn.addr !96

dec_label_pc_1504:                                ; preds = %dec_label_pc_14df
  %11 = call i64 @print_book(i64 %8), !insn.addr !97
  %12 = call i64 @free_book(i64 %8), !insn.addr !98
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !99
  br label %dec_label_pc_1521, !insn.addr !99

dec_label_pc_1521:                                ; preds = %dec_label_pc_14df, %dec_label_pc_1504, %dec_label_pc_14b3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !100

; uselistorder directives
  uselistorder i64 %8, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 18, 10, 11, 12, 13, 19, 20, 3, 2, 14, 15, 1, 16, 17, 5, 6, 21, 7, 4, 22, 8, 9 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1521, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1524:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !101

; uselistorder directives
  uselistorder i32 1, { 1, 2, 5, 7, 3, 0, 6, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!34 = !{i64 4778}
!35 = !{i64 4787}
!36 = !{i64 4792}
!37 = !{i64 4804}
!38 = !{i64 4814}
!39 = !{i64 4824}
!40 = !{i64 4833}
!41 = !{i64 4838}
!42 = !{i64 4850}
!43 = !{i64 4862}
!44 = !{i64 4872}
!45 = !{i64 4894}
!46 = !{i64 4906}
!47 = !{i64 4917}
!48 = !{i64 4937}
!49 = !{i64 4946}
!50 = !{i64 4949}
!51 = !{i64 4957}
!52 = !{i64 4969}
!53 = !{i64 4981}
!54 = !{i64 4984}
!55 = !{i64 4996}
!56 = !{i64 5008}
!57 = !{i64 5020}
!58 = !{i64 5030}
!59 = !{i64 5036}
!60 = !{i64 5062}
!61 = !{i64 5071}
!62 = !{i64 5079}
!63 = !{i64 5082}
!64 = !{i64 5084}
!65 = !{i64 5087}
!66 = !{i64 5097}
!67 = !{i64 5102}
!68 = !{i64 5107}
!69 = !{i64 5131}
!70 = !{i64 5134}
!71 = !{i64 5146}
!72 = !{i64 5155}
!73 = !{i64 5159}
!74 = !{i64 5162}
!75 = !{i64 5175}
!76 = !{i64 5187}
!77 = !{i64 5194}
!78 = !{i64 5221}
!79 = !{i64 5230}
!80 = !{i64 5233}
!81 = !{i64 5250}
!82 = !{i64 5259}
!83 = !{i64 5266}
!84 = !{i64 5273}
!85 = !{i64 5274}
!86 = !{i64 5286}
!87 = !{i64 5293}
!88 = !{i64 5297}
!89 = !{i64 5306}
!90 = !{i64 5331}
!91 = !{i64 5341}
!92 = !{i64 5347}
!93 = !{i64 5351}
!94 = !{i64 5357}
!95 = !{i64 5366}
!96 = !{i64 5371}
!97 = !{i64 5387}
!98 = !{i64 5399}
!99 = !{i64 5404}
!100 = !{i64 5410}
!101 = !{i64 5424}
