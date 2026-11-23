source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%random_data = type { i32*, i32*, i32*, i32, i32, i32, i32* }

@global_var_4010 = global i64 0
@global_var_2006 = constant [13 x i8] c"/dev/urandom\00"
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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1090(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10a0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10c0(i32 %seed, %random_data* %buf) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @srandom_r(i32 %seed, %random_data* %buf), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define %_IO_FILE* @function_10d0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !11
  ret %_IO_FILE* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4824, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !27
  %stack_var_-168 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %1 = bitcast i64* %stack_var_-168 to %random_data*, !insn.addr !29
  %2 = call i32 @srandom_r(i32 42, %random_data* nonnull %1), !insn.addr !29
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %4 = icmp eq i64 %0, %3, !insn.addr !30
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %4, label %dec_label_pc_1221, label %dec_label_pc_121c, !insn.addr !31

dec_label_pc_121c:                                ; preds = %dec_label_pc_11c9
  call void @__stack_chk_fail(), !insn.addr !32
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_1221, !insn.addr !32

dec_label_pc_1221:                                ; preds = %dec_label_pc_121c, %dec_label_pc_11c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1223:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %storemerge.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-168 = alloca i64, align 8
  %stack_var_-180 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !36
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !37
  %3 = icmp eq i1 %2, false, !insn.addr !38
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !38
  br i1 %3, label %dec_label_pc_1272, label %dec_label_pc_12c2, !insn.addr !38

dec_label_pc_1272:                                ; preds = %dec_label_pc_1223
  %4 = call i32 @fread(i64* nonnull %stack_var_-180, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !39
  %5 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !40
  %6 = load i64, i64* %stack_var_-180, align 8, !insn.addr !41
  %7 = trunc i64 %6 to i32, !insn.addr !41
  %8 = bitcast i64* %stack_var_-168 to %random_data*, !insn.addr !42
  %9 = call i32 @srandom_r(i32 %7, %random_data* nonnull %8), !insn.addr !42
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !43
  br label %dec_label_pc_12c2, !insn.addr !43

dec_label_pc_12c2:                                ; preds = %dec_label_pc_1223, %dec_label_pc_1272
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %11 = icmp eq i64 %0, %10, !insn.addr !44
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %11, label %dec_label_pc_12d6, label %dec_label_pc_12d1, !insn.addr !45

dec_label_pc_12d1:                                ; preds = %dec_label_pc_12c2
  call void @__stack_chk_fail(), !insn.addr !46
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_12d6, !insn.addr !46

dec_label_pc_12d6:                                ; preds = %dec_label_pc_12d1, %dec_label_pc_12c2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-180, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12c2, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12d8:
  %0 = call i64 @function_bad(), !insn.addr !48
  %1 = call i64 @function_good(), !insn.addr !49
  ret i64 0, !insn.addr !50

; uselistorder directives
  uselistorder i64 0, { 3, 0, 4, 5, 9, 10, 1, 12, 6, 2, 13, 7, 8, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !51

; uselistorder directives
  uselistorder i32 1, { 1, 6, 8, 7, 3, 2, 9, 4, 0, 10, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @srandom_r(i32, %random_data*) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4553}
!28 = !{i64 4568}
!29 = !{i64 4611}
!30 = !{i64 4625}
!31 = !{i64 4634}
!32 = !{i64 4636}
!33 = !{i64 4642}
!34 = !{i64 4643}
!35 = !{i64 4658}
!36 = !{i64 4693}
!37 = !{i64 4705}
!38 = !{i64 4713}
!39 = !{i64 4752}
!40 = !{i64 4767}
!41 = !{i64 4772}
!42 = !{i64 4792}
!43 = !{i64 4797}
!44 = !{i64 4806}
!45 = !{i64 4815}
!46 = !{i64 4817}
!47 = !{i64 4823}
!48 = !{i64 4837}
!49 = !{i64 4847}
!50 = !{i64 4858}
!51 = !{i64 4872}
