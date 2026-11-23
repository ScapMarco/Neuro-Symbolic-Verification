source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [3 x i8] c"%s\00"
@global_var_2009 = constant [5 x i8] c"%99s\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define %_IO_FILE* @function_10b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !10
  ret %_IO_FILE* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4821, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %storemerge.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !28
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !29
  %4 = icmp eq i1 %3, false, !insn.addr !30
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !30
  br i1 %4, label %dec_label_pc_11f9, label %dec_label_pc_1229, !insn.addr !30

dec_label_pc_11f9:                                ; preds = %dec_label_pc_11a9
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2006, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !31
  %6 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !32
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !33
  br label %dec_label_pc_1229, !insn.addr !33

dec_label_pc_1229:                                ; preds = %dec_label_pc_11a9, %dec_label_pc_11f9
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %8 = icmp eq i64 %0, %7, !insn.addr !34
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %8, label %dec_label_pc_123d, label %dec_label_pc_1238, !insn.addr !35

dec_label_pc_1238:                                ; preds = %dec_label_pc_1229
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_123d, !insn.addr !36

dec_label_pc_123d:                                ; preds = %dec_label_pc_1238, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1229, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_123f:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %storemerge.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !40
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !40
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !41
  %4 = icmp eq i1 %3, false, !insn.addr !42
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !42
  br i1 %4, label %dec_label_pc_128f, label %dec_label_pc_12bf, !insn.addr !42

dec_label_pc_128f:                                ; preds = %dec_label_pc_123f
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %2, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2009, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !43
  %6 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !44
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !45
  br label %dec_label_pc_12bf, !insn.addr !45

dec_label_pc_12bf:                                ; preds = %dec_label_pc_123f, %dec_label_pc_128f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %8 = icmp eq i64 %0, %7, !insn.addr !46
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %8, label %dec_label_pc_12d3, label %dec_label_pc_12ce, !insn.addr !47

dec_label_pc_12ce:                                ; preds = %dec_label_pc_12bf
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12d3, !insn.addr !48

dec_label_pc_12d3:                                ; preds = %dec_label_pc_12ce, %dec_label_pc_12bf
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fscanf, { 1, 0, 2 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12bf, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12d5:
  %storemerge.reg2mem = alloca i64, !insn.addr !50
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp sgt i32 %0, 1, !insn.addr !52
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !52
  br i1 %1, label %dec_label_pc_12f5, label %dec_label_pc_1320, !insn.addr !52

dec_label_pc_12f5:                                ; preds = %dec_label_pc_12d5
  %2 = ptrtoint i8** %argv to i64, !insn.addr !53
  %3 = add i64 %2, 8, !insn.addr !54
  %4 = inttoptr i64 %3 to i64*, !insn.addr !55
  %5 = load i64, i64* %4, align 8, !insn.addr !55
  %6 = call i64 @function_bad(i64 %5), !insn.addr !56
  %7 = load i64, i64* %4, align 8, !insn.addr !57
  %8 = call i64 @function_good(i64 %7), !insn.addr !58
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !59
  br label %dec_label_pc_1320, !insn.addr !59

dec_label_pc_1320:                                ; preds = %dec_label_pc_12d5, %dec_label_pc_12f5
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 9, 10, 2, 11, 12, 4, 5, 14, 6, 3, 15, 7, 8, 13 }
  uselistorder label %dec_label_pc_1320, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1324:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 9, 4, 3, 10, 6, 5, 0, 11, 7 }
}

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4521}
!27 = !{i64 4543}
!28 = !{i64 4578}
!29 = !{i64 4587}
!30 = !{i64 4592}
!31 = !{i64 4627}
!32 = !{i64 4639}
!33 = !{i64 4644}
!34 = !{i64 4653}
!35 = !{i64 4662}
!36 = !{i64 4664}
!37 = !{i64 4670}
!38 = !{i64 4671}
!39 = !{i64 4693}
!40 = !{i64 4728}
!41 = !{i64 4737}
!42 = !{i64 4742}
!43 = !{i64 4777}
!44 = !{i64 4789}
!45 = !{i64 4794}
!46 = !{i64 4803}
!47 = !{i64 4812}
!48 = !{i64 4814}
!49 = !{i64 4820}
!50 = !{i64 4821}
!51 = !{i64 4833}
!52 = !{i64 4844}
!53 = !{i64 4853}
!54 = !{i64 4857}
!55 = !{i64 4861}
!56 = !{i64 4867}
!57 = !{i64 4880}
!58 = !{i64 4886}
!59 = !{i64 4891}
!60 = !{i64 4897}
!61 = !{i64 4912}
