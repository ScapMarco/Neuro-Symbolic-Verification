source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_530 = local_unnamed_addr global i64 6872906874541244526
@global_var_2004 = constant [9 x i8] c"ls -l %s\00"
@global_var_200f = constant [3 x i8] c"%s\00"
@global_var_2012 = constant [20 x i8] c"ls -l /home/user/%s\00"
@global_var_2026 = constant [11 x i8] c"report.txt\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_400 = global i32 0
@global_var_200d = constant [2 x i8] c"r\00"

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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @pclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_10e0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define %_IO_FILE* @function_10f0(i8* %command, i8* %modes) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %_IO_FILE* @popen(i8* %command, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5031, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1304 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = bitcast i64* %stack_var_-1304 to i8*, !insn.addr !30
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !30
  %4 = call %_IO_FILE* @popen(i8* nonnull %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200d, i64 0, i64 0)), !insn.addr !31
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !32
  br i1 %5, label %dec_label_pc_12b1, label %dec_label_pc_1282.preheader, !insn.addr !33

dec_label_pc_1282.preheader:                      ; preds = %dec_label_pc_11e9
  %6 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !34
  %7 = call i8* @fgets(i8* nonnull %6, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %4), !insn.addr !34
  %8 = icmp eq i8* %7, null, !insn.addr !35
  %9 = icmp eq i1 %8, false, !insn.addr !36
  br i1 %9, label %dec_label_pc_1264, label %dec_label_pc_12a2, !insn.addr !36

dec_label_pc_1264:                                ; preds = %dec_label_pc_1282.preheader, %dec_label_pc_1264
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200f, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !37
  %11 = call i8* @fgets(i8* nonnull %6, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %4), !insn.addr !34
  %12 = icmp eq i8* %11, null, !insn.addr !35
  %13 = icmp eq i1 %12, false, !insn.addr !36
  br i1 %13, label %dec_label_pc_1264, label %dec_label_pc_12a2, !insn.addr !36

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1264, %dec_label_pc_1282.preheader
  %14 = call i32 @pclose(%_IO_FILE* nonnull %4), !insn.addr !38
  br label %dec_label_pc_12b1, !insn.addr !38

dec_label_pc_12b1:                                ; preds = %dec_label_pc_12a2, %dec_label_pc_11e9
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %16 = icmp eq i64 %0, %15, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %16, label %dec_label_pc_12c6, label %dec_label_pc_12c1, !insn.addr !40

dec_label_pc_12c1:                                ; preds = %dec_label_pc_12b1
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12c6, !insn.addr !41

dec_label_pc_12c6:                                ; preds = %dec_label_pc_12c1, %dec_label_pc_12b1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42

; uselistorder directives
  uselistorder i8* %6, { 1, 0 }
  uselistorder %_IO_FILE* %4, { 1, 2, 0, 3 }
  uselistorder label %dec_label_pc_1264, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c8:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1304 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %1 = bitcast i64* %stack_var_-1304 to i8*, !insn.addr !45
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !45
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2012, i64 0, i64 0), i8* %2), !insn.addr !45
  %4 = call %_IO_FILE* @popen(i8* nonnull %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200d, i64 0, i64 0)), !insn.addr !46
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !47
  br i1 %5, label %dec_label_pc_1390, label %dec_label_pc_1361.preheader, !insn.addr !48

dec_label_pc_1361.preheader:                      ; preds = %dec_label_pc_12c8
  %6 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !49
  %7 = call i8* @fgets(i8* nonnull %6, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %4), !insn.addr !49
  %8 = icmp eq i8* %7, null, !insn.addr !50
  %9 = icmp eq i1 %8, false, !insn.addr !51
  br i1 %9, label %dec_label_pc_1343, label %dec_label_pc_1381, !insn.addr !51

dec_label_pc_1343:                                ; preds = %dec_label_pc_1361.preheader, %dec_label_pc_1343
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200f, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !52
  %11 = call i8* @fgets(i8* nonnull %6, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %4), !insn.addr !49
  %12 = icmp eq i8* %11, null, !insn.addr !50
  %13 = icmp eq i1 %12, false, !insn.addr !51
  br i1 %13, label %dec_label_pc_1343, label %dec_label_pc_1381, !insn.addr !51

dec_label_pc_1381:                                ; preds = %dec_label_pc_1343, %dec_label_pc_1361.preheader
  %14 = call i32 @pclose(%_IO_FILE* nonnull %4), !insn.addr !53
  br label %dec_label_pc_1390, !insn.addr !53

dec_label_pc_1390:                                ; preds = %dec_label_pc_1381, %dec_label_pc_12c8
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %16 = icmp eq i64 %0, %15, !insn.addr !54
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %16, label %dec_label_pc_13a5, label %dec_label_pc_13a0, !insn.addr !55

dec_label_pc_13a0:                                ; preds = %dec_label_pc_1390
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !56
  br label %dec_label_pc_13a5, !insn.addr !56

dec_label_pc_13a5:                                ; preds = %dec_label_pc_13a0, %dec_label_pc_1390
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !57

; uselistorder directives
  uselistorder i8* %6, { 1, 0 }
  uselistorder %_IO_FILE* %4, { 1, 2, 0, 3 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @pclose, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i1 false, { 2, 0, 3, 1, 4 }
  uselistorder i8* null, { 2, 0, 3, 1 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 2, 0, 3, 1, 4 }
  uselistorder i32 ptrtoint (i32* @global_var_400 to i32), { 2, 0, 3, 1 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1343, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13a7:
  %storemerge.reg2mem = alloca i64, !insn.addr !58
  %0 = trunc i64 %argc to i32, !insn.addr !59
  %1 = icmp sgt i32 %0, 1, !insn.addr !60
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !60
  br i1 %1, label %dec_label_pc_13c7, label %dec_label_pc_13ee, !insn.addr !60

dec_label_pc_13c7:                                ; preds = %dec_label_pc_13a7
  %2 = ptrtoint i8** %argv to i64, !insn.addr !61
  %3 = add i64 %2, 8, !insn.addr !62
  %4 = inttoptr i64 %3 to i64*, !insn.addr !63
  %5 = load i64, i64* %4, align 8, !insn.addr !63
  %6 = call i64 @function_bad(i64 %5), !insn.addr !64
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2026 to i64)), !insn.addr !65
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !66
  br label %dec_label_pc_13ee, !insn.addr !66

dec_label_pc_13ee:                                ; preds = %dec_label_pc_13a7, %dec_label_pc_13c7
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 9, 10, 2, 11, 12, 4, 5, 13, 14, 16, 6, 3, 17, 7, 8, 15 }
  uselistorder label %dec_label_pc_13ee, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !68

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 8, 7, 3, 10, 9, 4, 0, 11, 5 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @pclose(%_IO_FILE*) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare %_IO_FILE* @popen(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4607}
!30 = !{i64 4659}
!31 = !{i64 4684}
!32 = !{i64 4696}
!33 = !{i64 4704}
!34 = !{i64 4760}
!35 = !{i64 4765}
!36 = !{i64 4768}
!37 = !{i64 4733}
!38 = !{i64 4780}
!39 = !{i64 4790}
!40 = !{i64 4799}
!41 = !{i64 4801}
!42 = !{i64 4807}
!43 = !{i64 4808}
!44 = !{i64 4830}
!45 = !{i64 4882}
!46 = !{i64 4907}
!47 = !{i64 4919}
!48 = !{i64 4927}
!49 = !{i64 4983}
!50 = !{i64 4988}
!51 = !{i64 4991}
!52 = !{i64 4956}
!53 = !{i64 5003}
!54 = !{i64 5013}
!55 = !{i64 5022}
!56 = !{i64 5024}
!57 = !{i64 5030}
!58 = !{i64 5031}
!59 = !{i64 5043}
!60 = !{i64 5054}
!61 = !{i64 5063}
!62 = !{i64 5067}
!63 = !{i64 5071}
!64 = !{i64 5077}
!65 = !{i64 5092}
!66 = !{i64 5097}
!67 = !{i64 5103}
!68 = !{i64 5116}
