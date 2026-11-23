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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10a0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(%random_data* %buf, i32* %result) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @random_r(%random_data* %buf, i32* %result), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i32 %seed, %random_data* %buf) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @srandom_r(i32 %seed, %random_data* %buf), !insn.addr !11
  ret i32 %0, !insn.addr !11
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
  %3 = call i32 @__libc_start_main(i64 4848, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-80 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = bitcast i64* %stack_var_-72 to %random_data*, !insn.addr !30
  %2 = call i32 @srandom_r(i32 42, %random_data* nonnull %1), !insn.addr !30
  %3 = bitcast i64* %stack_var_-80 to i32*, !insn.addr !31
  %4 = call i32 @random_r(%random_data* nonnull %1, i32* nonnull %3), !insn.addr !31
  %5 = sext i32 %4 to i64, !insn.addr !31
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %7 = icmp eq i64 %0, %6, !insn.addr !32
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %7, label %dec_label_pc_1243, label %dec_label_pc_123e, !insn.addr !33

dec_label_pc_123e:                                ; preds = %dec_label_pc_11e9
  call void @__stack_chk_fail(), !insn.addr !34
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1243, !insn.addr !34

dec_label_pc_1243:                                ; preds = %dec_label_pc_123e, %dec_label_pc_11e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1245:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %storemerge.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-84 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !38
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !39
  %3 = icmp eq i1 %2, false, !insn.addr !40
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !40
  br i1 %3, label %dec_label_pc_128b, label %dec_label_pc_12da, !insn.addr !40

dec_label_pc_128b:                                ; preds = %dec_label_pc_1245
  %4 = call i32 @fread(i64* nonnull %stack_var_-84, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !41
  %5 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !42
  %6 = load i64, i64* %stack_var_-84, align 8, !insn.addr !43
  %7 = trunc i64 %6 to i32, !insn.addr !43
  %8 = bitcast i64* %stack_var_-72 to %random_data*, !insn.addr !44
  %9 = call i32 @srandom_r(i32 %7, %random_data* nonnull %8), !insn.addr !44
  %10 = bitcast i64* %stack_var_-88 to i32*, !insn.addr !45
  %11 = call i32 @random_r(%random_data* nonnull %8, i32* nonnull %10), !insn.addr !45
  %12 = sext i32 %11 to i64, !insn.addr !45
  store i64 %12, i64* %storemerge.reg2mem, !insn.addr !45
  br label %dec_label_pc_12da, !insn.addr !45

dec_label_pc_12da:                                ; preds = %dec_label_pc_1245, %dec_label_pc_128b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %14 = icmp eq i64 %0, %13, !insn.addr !46
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %14, label %dec_label_pc_12ee, label %dec_label_pc_12e9, !insn.addr !47

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12da
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12ee, !insn.addr !48

dec_label_pc_12ee:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_12da
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-84, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (%random_data*, i32*)* @random_r, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12da, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f0:
  %0 = call i64 @function_bad(), !insn.addr !50
  %1 = call i64 @function_good(), !insn.addr !51
  ret i64 0, !insn.addr !52

; uselistorder directives
  uselistorder i64 0, { 1, 2, 3, 7, 8, 10, 4, 0, 11, 5, 6, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1314:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !53

; uselistorder directives
  uselistorder i32 1, { 1, 6, 9, 8, 7, 3, 2, 11, 10, 4, 0, 12, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @random_r(%random_data*, i32*) local_unnamed_addr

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
!29 = !{i64 4597}
!30 = !{i64 4631}
!31 = !{i64 4650}
!32 = !{i64 4659}
!33 = !{i64 4668}
!34 = !{i64 4670}
!35 = !{i64 4676}
!36 = !{i64 4677}
!37 = !{i64 4689}
!38 = !{i64 4724}
!39 = !{i64 4733}
!40 = !{i64 4738}
!41 = !{i64 4771}
!42 = !{i64 4783}
!43 = !{i64 4788}
!44 = !{i64 4802}
!45 = !{i64 4821}
!46 = !{i64 4830}
!47 = !{i64 4839}
!48 = !{i64 4841}
!49 = !{i64 4847}
!50 = !{i64 4861}
!51 = !{i64 4871}
!52 = !{i64 4882}
!53 = !{i64 4896}
