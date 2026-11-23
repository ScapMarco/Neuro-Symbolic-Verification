source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [11 x i8] c"Title: %s\0A\00"
@global_var_2013 = constant [12 x i8] c"Author: %s\0A\00"
@global_var_201f = constant [11 x i8] c"Genre: %s\0A\00"
@global_var_202a = constant [11 x i8] c"Pages: %d\0A\00"
@global_var_2037 = constant [20 x i8] c"Error opening file.\00"
@global_var_2050 = constant [35 x i8] c"Error allocating memory for ebook.\00"
@global_var_2073 = constant [16 x i8] c"Classic Fiction\00"
@global_var_2083 = constant [20 x i8] c"F. Scott Fitzgerald\00"
@global_var_2097 = constant [17 x i8] c"The Great Gatsby\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2035 = constant [2 x i8] c"r\00"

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

define i8* @function_1100(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1150(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  call void @rewind(%_IO_FILE* %stream), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1160(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1170(i32 %size) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_1180(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define %_IO_FILE* @function_1190(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 5362, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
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

define i64 @printEbookInfo(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2008, i64 0, i64 0), i8* %0), !insn.addr !33
  %2 = add i64 %arg1, 100, !insn.addr !34
  %3 = inttoptr i64 %2 to i8*, !insn.addr !35
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2013, i64 0, i64 0), i8* %3), !insn.addr !35
  %5 = add i64 %arg1, 150, !insn.addr !36
  %6 = inttoptr i64 %5 to i8*, !insn.addr !37
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_201f, i64 0, i64 0), i8* %6), !insn.addr !37
  %8 = add i64 %arg1, 200, !insn.addr !38
  %9 = inttoptr i64 %8 to i32*, !insn.addr !38
  %10 = load i32, i32* %9, align 4, !insn.addr !38
  %11 = zext i32 %10 to i64, !insn.addr !39
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_202a, i64 0, i64 0), i64 %11), !insn.addr !40
  %13 = sext i32 %12 to i64, !insn.addr !40
  ret i64 %13, !insn.addr !41

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
}

define i64 @readEbookContents(i64 %arg1) local_unnamed_addr {
dec_label_pc_1317:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !42
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !43
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2035, i64 0, i64 0)), !insn.addr !43
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !44
  %3 = icmp eq i1 %2, false, !insn.addr !45
  br i1 %3, label %dec_label_pc_135c, label %dec_label_pc_1348, !insn.addr !45

dec_label_pc_1348:                                ; preds = %dec_label_pc_1317
  %4 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2037, i64 0, i64 0)), !insn.addr !46
  store i32 %4, i32* %storemerge.in.reg2mem, !insn.addr !47
  br label %dec_label_pc_13ef, !insn.addr !47

dec_label_pc_135c:                                ; preds = %dec_label_pc_1317
  %5 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !48
  %6 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !49
  call void @rewind(%_IO_FILE* %1), !insn.addr !50
  %7 = add i32 %6, 1, !insn.addr !51
  %8 = call i64* @malloc(i32 %7), !insn.addr !52
  %9 = ptrtoint i64* %8 to i64, !insn.addr !52
  %10 = add i64 %arg1, 208, !insn.addr !53
  %11 = inttoptr i64 %10 to i64*, !insn.addr !53
  store i64 %9, i64* %11, align 8, !insn.addr !53
  %12 = call i32 @fread(i64* %8, i32 1, i32 %6, %_IO_FILE* %1), !insn.addr !54
  %13 = load i64, i64* %11, align 8, !insn.addr !55
  %14 = sext i32 %6 to i64, !insn.addr !56
  %15 = add i64 %13, %14, !insn.addr !57
  %16 = inttoptr i64 %15 to i8*, !insn.addr !58
  store i8 0, i8* %16, align 1, !insn.addr !58
  %17 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !59
  store i32 %17, i32* %storemerge.in.reg2mem, !insn.addr !59
  br label %dec_label_pc_13ef, !insn.addr !59

dec_label_pc_13ef:                                ; preds = %dec_label_pc_135c, %dec_label_pc_1348
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !60

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 0, 1, 4, 3, 2, 5 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @displayEbookContents(i64 %arg1) local_unnamed_addr {
dec_label_pc_13f1:
  %0 = add i64 %arg1, 208, !insn.addr !61
  %1 = inttoptr i64 %0 to i64*, !insn.addr !61
  %2 = load i64, i64* %1, align 8, !insn.addr !61
  %3 = inttoptr i64 %2 to i8*, !insn.addr !62
  %4 = call i32 @puts(i8* %3), !insn.addr !62
  %5 = sext i32 %4 to i64, !insn.addr !62
  ret i64 %5, !insn.addr !63
}

define i64 @deleteEbook(i64 %arg1) local_unnamed_addr {
dec_label_pc_1417:
  %0 = add i64 %arg1, 208, !insn.addr !64
  %1 = inttoptr i64 %0 to i64*, !insn.addr !64
  %2 = load i64, i64* %1, align 8, !insn.addr !64
  %3 = inttoptr i64 %2 to i64*, !insn.addr !65
  call void @free(i64* %3), !insn.addr !65
  %4 = inttoptr i64 %arg1 to i64*, !insn.addr !66
  call void @free(i64* %4), !insn.addr !66
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !67

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
}

define i64 @createEbook(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1449:
  %storemerge.reg2mem = alloca i64, !insn.addr !68
  %0 = call i64* @malloc(i32 216), !insn.addr !69
  %1 = icmp eq i64* %0, null, !insn.addr !70
  %2 = icmp eq i1 %1, false, !insn.addr !71
  br i1 %2, label %dec_label_pc_148f, label %dec_label_pc_1479, !insn.addr !71

dec_label_pc_1479:                                ; preds = %dec_label_pc_1449
  %3 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !72
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !73
  br label %dec_label_pc_14f0, !insn.addr !73

dec_label_pc_148f:                                ; preds = %dec_label_pc_1449
  %4 = bitcast i64* %0 to i8*
  %5 = inttoptr i64 %arg1 to i8*, !insn.addr !74
  %6 = call i8* @strcpy(i8* %4, i8* %5), !insn.addr !74
  %7 = ptrtoint i64* %0 to i64, !insn.addr !75
  %8 = add i64 %7, 100, !insn.addr !76
  %9 = inttoptr i64 %8 to i8*, !insn.addr !77
  %10 = inttoptr i64 %arg2 to i8*, !insn.addr !77
  %11 = call i8* @strcpy(i8* %9, i8* %10), !insn.addr !77
  %12 = add i64 %7, 150, !insn.addr !78
  %13 = inttoptr i64 %12 to i8*, !insn.addr !79
  %14 = inttoptr i64 %arg3 to i8*, !insn.addr !79
  %15 = call i8* @strcpy(i8* %13, i8* %14), !insn.addr !79
  %16 = trunc i64 %arg4 to i32, !insn.addr !80
  %17 = add i64 %7, 200, !insn.addr !81
  %18 = inttoptr i64 %17 to i32*, !insn.addr !81
  store i32 %16, i32* %18, align 4, !insn.addr !81
  %19 = call i64 @readEbookContents(i64 %7), !insn.addr !82
  store i64 %7, i64* %storemerge.reg2mem, !insn.addr !83
  br label %dec_label_pc_14f0, !insn.addr !83

dec_label_pc_14f0:                                ; preds = %dec_label_pc_148f, %dec_label_pc_1479
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !84

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 2, 0, 1, 3 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14f2:
  %storemerge.reg2mem = alloca i64, !insn.addr !85
  %0 = call i64 @createEbook(i64 ptrtoint ([17 x i8]* @global_var_2097 to i64), i64 ptrtoint ([20 x i8]* @global_var_2083 to i64), i64 ptrtoint ([16 x i8]* @global_var_2073 to i64), i64 200), !insn.addr !86
  %1 = icmp eq i64 %0, 0, !insn.addr !87
  %2 = icmp eq i1 %1, false, !insn.addr !88
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !88
  br i1 %2, label %dec_label_pc_1538, label %dec_label_pc_1561, !insn.addr !88

dec_label_pc_1538:                                ; preds = %dec_label_pc_14f2
  %3 = call i64 @printEbookInfo(i64 %0), !insn.addr !89
  %4 = call i64 @displayEbookContents(i64 %0), !insn.addr !90
  %5 = call i64 @deleteEbook(i64 %0), !insn.addr !91
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !92
  br label %dec_label_pc_1561, !insn.addr !92

dec_label_pc_1561:                                ; preds = %dec_label_pc_14f2, %dec_label_pc_1538
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !93

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 21, 1, 8, 9, 10, 11, 3, 4, 12, 13, 14, 15, 16, 17, 18, 19, 22, 5, 2, 23, 6, 7, 20 }
  uselistorder label %dec_label_pc_1561, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1564:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !94

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 6, 8, 4, 0, 7, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @rewind(%_IO_FILE*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!33 = !{i64 4783}
!34 = !{i64 4792}
!35 = !{i64 4814}
!36 = !{i64 4823}
!37 = !{i64 4847}
!38 = !{i64 4856}
!39 = !{i64 4862}
!40 = !{i64 4879}
!41 = !{i64 4886}
!42 = !{i64 4887}
!43 = !{i64 4920}
!44 = !{i64 4929}
!45 = !{i64 4934}
!46 = !{i64 4946}
!47 = !{i64 4951}
!48 = !{i64 4973}
!49 = !{i64 4985}
!50 = !{i64 5000}
!51 = !{i64 5008}
!52 = !{i64 5016}
!53 = !{i64 5028}
!54 = !{i64 5064}
!55 = !{i64 5073}
!56 = !{i64 5083}
!57 = !{i64 5085}
!58 = !{i64 5088}
!59 = !{i64 5098}
!60 = !{i64 5104}
!61 = !{i64 5125}
!62 = !{i64 5135}
!63 = !{i64 5142}
!64 = !{i64 5163}
!65 = !{i64 5173}
!66 = !{i64 5185}
!67 = !{i64 5192}
!68 = !{i64 5193}
!69 = !{i64 5225}
!70 = !{i64 5234}
!71 = !{i64 5239}
!72 = !{i64 5251}
!73 = !{i64 5261}
!74 = !{i64 5277}
!75 = !{i64 5282}
!76 = !{i64 5286}
!77 = !{i64 5300}
!78 = !{i64 5309}
!79 = !{i64 5326}
!80 = !{i64 5335}
!81 = !{i64 5338}
!82 = !{i64 5351}
!83 = !{i64 5356}
!84 = !{i64 5361}
!85 = !{i64 5362}
!86 = !{i64 5409}
!87 = !{i64 5418}
!88 = !{i64 5423}
!89 = !{i64 5439}
!90 = !{i64 5451}
!91 = !{i64 5463}
!92 = !{i64 5468}
!93 = !{i64 5474}
!94 = !{i64 5488}
