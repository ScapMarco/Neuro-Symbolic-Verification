source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [3 x i8] c"%d\00"
@global_var_200a = constant [4 x i8] c"%9s\00"
@global_var_2010 = constant [10 x i8] c"/dev/null\00"
@0 = external global i32
@global_var_3e7 = global i1 false
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_200e = constant [2 x i8] c"r\00"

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

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define %_IO_FILE* @function_10f0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4997, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-26 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = icmp eq i64 %arg1, 0, !insn.addr !30
  br i1 %1, label %dec_label_pc_129b, label %dec_label_pc_1213, !insn.addr !31

dec_label_pc_1213:                                ; preds = %dec_label_pc_11e9
  %2 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !32
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !32
  %4 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-44), !insn.addr !33
  %5 = load i64, i64* %stack_var_-44, align 8, !insn.addr !34
  %6 = trunc i64 %5 to i32, !insn.addr !35
  %7 = icmp slt i32 %6, 1
  br i1 %7, label %dec_label_pc_129b, label %dec_label_pc_1258, !insn.addr !36

dec_label_pc_1258:                                ; preds = %dec_label_pc_1213
  %8 = call i64* @malloc(i32 %6), !insn.addr !37
  %9 = icmp eq i64* %8, null, !insn.addr !38
  br i1 %9, label %dec_label_pc_129b, label %dec_label_pc_1270, !insn.addr !39

dec_label_pc_1270:                                ; preds = %dec_label_pc_1258
  %10 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %8), !insn.addr !40
  call void @free(i64* nonnull %8), !insn.addr !41
  br label %dec_label_pc_129b, !insn.addr !41

dec_label_pc_129b:                                ; preds = %dec_label_pc_1270, %dec_label_pc_1258, %dec_label_pc_1213, %dec_label_pc_11e9
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %12 = icmp eq i64 %0, %11, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %12, label %dec_label_pc_12b0, label %dec_label_pc_12ab, !insn.addr !43

dec_label_pc_12ab:                                ; preds = %dec_label_pc_129b
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_12b0, !insn.addr !44

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_129b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64* %8, { 1, 0, 2 }
  uselistorder i64* %stack_var_-44, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b2:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-44 = alloca i64, align 8
  %stack_var_-26 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %1 = icmp eq i64 %arg1, 0, !insn.addr !48
  br i1 %1, label %dec_label_pc_136e, label %dec_label_pc_12dc, !insn.addr !49

dec_label_pc_12dc:                                ; preds = %dec_label_pc_12b2
  %2 = inttoptr i64 %arg1 to %_IO_FILE*, !insn.addr !50
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_200a, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !50
  %4 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-44), !insn.addr !51
  %5 = load i64, i64* %stack_var_-44, align 8, !insn.addr !52
  %6 = trunc i64 %5 to i32, !insn.addr !53
  %7 = icmp slt i32 %6, 1
  %8 = icmp sgt i32 %6, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !54
  %or.cond = or i1 %7, %8
  br i1 %or.cond, label %dec_label_pc_136e, label %dec_label_pc_132b, !insn.addr !55

dec_label_pc_132b:                                ; preds = %dec_label_pc_12dc
  %9 = call i64* @malloc(i32 %6), !insn.addr !56
  %10 = icmp eq i64* %9, null, !insn.addr !57
  br i1 %10, label %dec_label_pc_136e, label %dec_label_pc_1343, !insn.addr !58

dec_label_pc_1343:                                ; preds = %dec_label_pc_132b
  %11 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %9), !insn.addr !59
  call void @free(i64* nonnull %9), !insn.addr !60
  br label %dec_label_pc_136e, !insn.addr !60

dec_label_pc_136e:                                ; preds = %dec_label_pc_1343, %dec_label_pc_132b, %dec_label_pc_12dc, %dec_label_pc_12b2
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !61
  %13 = icmp eq i64 %0, %12, !insn.addr !61
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !62
  br i1 %13, label %dec_label_pc_1383, label %dec_label_pc_137e, !insn.addr !62

dec_label_pc_137e:                                ; preds = %dec_label_pc_136e
  call void @__stack_chk_fail(), !insn.addr !63
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !63
  br label %dec_label_pc_1383, !insn.addr !63

dec_label_pc_1383:                                ; preds = %dec_label_pc_137e, %dec_label_pc_136e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !64

; uselistorder directives
  uselistorder i64* %9, { 1, 0, 2 }
  uselistorder i32 %6, { 1, 0, 2 }
  uselistorder i64* %stack_var_-44, { 1, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i1 false, { 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 4, 3, 5, 2, 1, 0, 6 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1385:
  %0 = trunc i64 %argc to i32, !insn.addr !65
  %1 = icmp slt i32 %0, 2, !insn.addr !66
  br i1 %1, label %dec_label_pc_13de, label %dec_label_pc_139e, !insn.addr !66

dec_label_pc_139e:                                ; preds = %dec_label_pc_1385
  %2 = ptrtoint i8** %argv to i64, !insn.addr !67
  %3 = add i64 %2, 8, !insn.addr !68
  %4 = inttoptr i64 %3 to i64*, !insn.addr !69
  %5 = load i64, i64* %4, align 8, !insn.addr !69
  %6 = inttoptr i64 %5 to i8*, !insn.addr !70
  %7 = call %_IO_FILE* @fopen(i8* %6, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !70
  %8 = icmp eq %_IO_FILE* %7, null, !insn.addr !71
  br i1 %8, label %dec_label_pc_13de, label %dec_label_pc_13c6, !insn.addr !72

dec_label_pc_13c6:                                ; preds = %dec_label_pc_139e
  %9 = ptrtoint %_IO_FILE* %7 to i64, !insn.addr !73
  %10 = call i64 @function_bad(i64 %9), !insn.addr !74
  %11 = call i32 @fclose(%_IO_FILE* nonnull %7), !insn.addr !75
  br label %dec_label_pc_13de, !insn.addr !75

dec_label_pc_13de:                                ; preds = %dec_label_pc_13c6, %dec_label_pc_139e, %dec_label_pc_1385
  %12 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2010, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200e, i64 0, i64 0)), !insn.addr !76
  %13 = icmp eq %_IO_FILE* %12, null, !insn.addr !77
  br i1 %13, label %dec_label_pc_141a, label %dec_label_pc_1402, !insn.addr !78

dec_label_pc_1402:                                ; preds = %dec_label_pc_13de
  %14 = ptrtoint %_IO_FILE* %12 to i64, !insn.addr !79
  %15 = call i64 @function_good(i64 %14), !insn.addr !80
  %16 = call i32 @fclose(%_IO_FILE* nonnull %12), !insn.addr !81
  br label %dec_label_pc_141a, !insn.addr !81

dec_label_pc_141a:                                ; preds = %dec_label_pc_1402, %dec_label_pc_13de
  ret i64 0, !insn.addr !82

; uselistorder directives
  uselistorder %_IO_FILE* %12, { 1, 0, 2 }
  uselistorder %_IO_FILE* %7, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i64 0, { 3, 9, 10, 4, 5, 0, 11, 12, 18, 1, 13, 14, 15, 16, 19, 20, 6, 2, 21, 7, 8, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1424:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !83

; uselistorder directives
  uselistorder i32 1, { 1, 5, 8, 7, 2, 6, 10, 9, 3, 0, 11, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!29 = !{i64 4601}
!30 = !{i64 4616}
!31 = !{i64 4621}
!32 = !{i64 4653}
!33 = !{i64 4684}
!34 = !{i64 4689}
!35 = !{i64 4692}
!36 = !{i64 4694}
!37 = !{i64 4704}
!38 = !{i64 4713}
!39 = !{i64 4718}
!40 = !{i64 4746}
!41 = !{i64 4758}
!42 = !{i64 4768}
!43 = !{i64 4777}
!44 = !{i64 4779}
!45 = !{i64 4785}
!46 = !{i64 4786}
!47 = !{i64 4802}
!48 = !{i64 4817}
!49 = !{i64 4822}
!50 = !{i64 4854}
!51 = !{i64 4885}
!52 = !{i64 4890}
!53 = !{i64 4893}
!54 = !{i64 4905}
!55 = !{i64 4895}
!56 = !{i64 4915}
!57 = !{i64 4924}
!58 = !{i64 4929}
!59 = !{i64 4957}
!60 = !{i64 4969}
!61 = !{i64 4979}
!62 = !{i64 4988}
!63 = !{i64 4990}
!64 = !{i64 4996}
!65 = !{i64 5009}
!66 = !{i64 5020}
!67 = !{i64 5022}
!68 = !{i64 5026}
!69 = !{i64 5030}
!70 = !{i64 5046}
!71 = !{i64 5055}
!72 = !{i64 5060}
!73 = !{i64 5062}
!74 = !{i64 5069}
!75 = !{i64 5081}
!76 = !{i64 5106}
!77 = !{i64 5115}
!78 = !{i64 5120}
!79 = !{i64 5122}
!80 = !{i64 5129}
!81 = !{i64 5141}
!82 = !{i64 5152}
!83 = !{i64 5168}
