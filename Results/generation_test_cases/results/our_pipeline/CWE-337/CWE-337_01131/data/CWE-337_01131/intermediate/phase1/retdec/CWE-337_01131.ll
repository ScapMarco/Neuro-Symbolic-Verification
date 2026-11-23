source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%random_data = type { i32*, i32*, i32*, i32, i32, i32, i32* }

@global_var_4010 = global i64 0
@global_var_450 = local_unnamed_addr global i64 77309411329
@global_var_2006 = constant [13 x i8] c"/dev/urandom\00"
@0 = external global i32
@global_var_400 = global i32 0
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10b0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(%random_data* %buf, i32* %result) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @random_r(%random_data* %buf, i32* %result), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10f0(i32 %seed, %random_data* %buf) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @srandom_r(i32 %seed, %random_data* %buf), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define %_IO_FILE* @function_1100(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i32 @function_1110(i32 %seed, i8* %statebuf, i32 %statelen, %random_data* %buf) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @initstate_r(i32 %seed, i8* %statebuf, i32 %statelen, %random_data* %buf), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5038, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-1104 = alloca i32, align 4
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1096 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !31
  %2 = bitcast i64* %stack_var_-1096 to %random_data*, !insn.addr !31
  %3 = call i32 @initstate_r(i32 12345, i8* nonnull %1, i32 ptrtoint (i32* @global_var_400 to i32), %random_data* nonnull %2), !insn.addr !31
  %4 = call i32 @srandom_r(i32 12345, %random_data* nonnull %2), !insn.addr !32
  %5 = call i32 @random_r(%random_data* nonnull %2, i32* nonnull %stack_var_-1104), !insn.addr !33
  %6 = icmp eq i32 %5, 0, !insn.addr !34
  %7 = icmp eq i1 %6, false, !insn.addr !35
  %8 = load i32, i32* %stack_var_-1104, align 4
  %9 = zext i32 %8 to i64
  %storemerge = select i1 %7, i64 0, i64 %9
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %11 = icmp eq i64 %0, %10, !insn.addr !36
  store i64 %storemerge, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %11, label %dec_label_pc_12a9, label %dec_label_pc_12a4, !insn.addr !37

dec_label_pc_12a4:                                ; preds = %dec_label_pc_1209
  call void @__stack_chk_fail(), !insn.addr !38
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_12a9, !insn.addr !38

dec_label_pc_12a9:                                ; preds = %dec_label_pc_12a4, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12ab:
  %rax.1.reg2mem = alloca i64, !insn.addr !40
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-1108 = alloca i32, align 4
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1096 = alloca i64, align 8
  %stack_var_-1112 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !43
  %3 = icmp eq i1 %2, false, !insn.addr !44
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %3, label %dec_label_pc_12fd, label %dec_label_pc_1398, !insn.addr !44

dec_label_pc_12fd:                                ; preds = %dec_label_pc_12ab
  %4 = call i32 @fread(i64* nonnull %stack_var_-1112, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !45
  %5 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !46
  %6 = load i64, i64* %stack_var_-1112, align 8, !insn.addr !47
  %7 = trunc i64 %6 to i32, !insn.addr !47
  %8 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !48
  %9 = bitcast i64* %stack_var_-1096 to %random_data*, !insn.addr !48
  %10 = call i32 @initstate_r(i32 %7, i8* nonnull %8, i32 ptrtoint (i32* @global_var_400 to i32), %random_data* nonnull %9), !insn.addr !48
  %11 = load i64, i64* %stack_var_-1112, align 8, !insn.addr !49
  %12 = trunc i64 %11 to i32, !insn.addr !49
  %13 = call i32 @srandom_r(i32 %12, %random_data* nonnull %9), !insn.addr !50
  %14 = call i32 @random_r(%random_data* nonnull %9, i32* nonnull %stack_var_-1108), !insn.addr !51
  %15 = icmp eq i32 %14, 0, !insn.addr !52
  %16 = icmp eq i1 %15, false, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %16, label %dec_label_pc_1398, label %dec_label_pc_138b, !insn.addr !53

dec_label_pc_138b:                                ; preds = %dec_label_pc_12fd
  %17 = load i32, i32* %stack_var_-1108, align 4, !insn.addr !54
  %18 = zext i32 %17 to i64, !insn.addr !54
  store i64 %18, i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_1398, !insn.addr !55

dec_label_pc_1398:                                ; preds = %dec_label_pc_12fd, %dec_label_pc_12ab, %dec_label_pc_138b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %19 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %20 = icmp eq i64 %0, %19, !insn.addr !56
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !57
  br i1 %20, label %dec_label_pc_13ac, label %dec_label_pc_13a7, !insn.addr !57

dec_label_pc_13a7:                                ; preds = %dec_label_pc_1398
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !58
  br label %dec_label_pc_13ac, !insn.addr !58

dec_label_pc_13ac:                                ; preds = %dec_label_pc_13a7, %dec_label_pc_1398
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !59

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-1112, { 1, 2, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (%random_data*, i32*)* @random_r, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 1, 0, 2 }
  uselistorder i32 (i32, i8*, i32, %random_data*)* @initstate_r, { 1, 0, 2 }
  uselistorder i32 0, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1398, { 2, 0, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13ae:
  %0 = call i64 @function_bad(), !insn.addr !60
  %1 = call i64 @function_good(), !insn.addr !61
  ret i64 0, !insn.addr !62

; uselistorder directives
  uselistorder i64 0, { 2, 0, 3, 4, 9, 10, 8, 12, 5, 1, 13, 6, 7, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 6, 11, 10, 9, 7, 3, 2, 13, 12, 8, 4, 0, 14, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @random_r(%random_data*, i32*) local_unnamed_addr

declare i32 @srandom_r(i32, %random_data*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @initstate_r(i32, i8*, i32, %random_data*) local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4632}
!31 = !{i64 4687}
!32 = !{i64 4710}
!33 = !{i64 4735}
!34 = !{i64 4740}
!35 = !{i64 4742}
!36 = !{i64 4761}
!37 = !{i64 4770}
!38 = !{i64 4772}
!39 = !{i64 4778}
!40 = !{i64 4779}
!41 = !{i64 4794}
!42 = !{i64 4829}
!43 = !{i64 4841}
!44 = !{i64 4849}
!45 = !{i64 4891}
!46 = !{i64 4906}
!47 = !{i64 4911}
!48 = !{i64 4944}
!49 = !{i64 4949}
!50 = !{i64 4969}
!51 = !{i64 4994}
!52 = !{i64 4999}
!53 = !{i64 5001}
!54 = !{i64 5003}
!55 = !{i64 5009}
!56 = !{i64 5020}
!57 = !{i64 5029}
!58 = !{i64 5031}
!59 = !{i64 5037}
!60 = !{i64 5051}
!61 = !{i64 5061}
!62 = !{i64 5072}
!63 = !{i64 5088}
