source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [29 x i8] c"Session token generated: %d\0A\00"
@global_var_2023 = constant [13 x i8] c"/dev/urandom\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2021 = constant [2 x i8] c"r\00"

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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10c0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10d0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100(i32 %seed) local_unnamed_addr {
dec_label_pc_1100:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1110(i32* %timer) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define %_IO_FILE* @function_1120(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @rand(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4932, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @sink_function(i32* %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = and i64 %1, 4294967295, !insn.addr !30
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2004, i64 0, i64 0), i64 %2), !insn.addr !31
  %4 = sext i32 %3 to i64, !insn.addr !31
  ret i64 %4, !insn.addr !32
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1258:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-20 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %1 = call i32 @time(i32* null), !insn.addr !35
  call void @srand(i32 %1), !insn.addr !36
  %2 = call i32 @rand(), !insn.addr !37
  store i32 %2, i32* %stack_var_-20, align 4, !insn.addr !38
  %3 = call i64 @sink_function(i32* nonnull %stack_var_-20), !insn.addr !39
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %5 = icmp eq i64 %0, %4, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %5, label %dec_label_pc_12ad, label %dec_label_pc_12a8, !insn.addr !41

dec_label_pc_12a8:                                ; preds = %dec_label_pc_1258
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12ad, !insn.addr !42

dec_label_pc_12ad:                                ; preds = %dec_label_pc_12a8, %dec_label_pc_1258
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12af:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2023, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2021, i64 0, i64 0)), !insn.addr !46
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !47
  br i1 %2, label %dec_label_pc_1319, label %dec_label_pc_12ee, !insn.addr !48

dec_label_pc_12ee:                                ; preds = %dec_label_pc_12af
  %3 = call i32 @fread(i64* nonnull %stack_var_-28, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !49
  %4 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !50
  br label %dec_label_pc_1321, !insn.addr !51

dec_label_pc_1319:                                ; preds = %dec_label_pc_12af
  %5 = call i32 @rand(), !insn.addr !52
  %6 = sext i32 %5 to i64, !insn.addr !53
  store i64 %6, i64* %stack_var_-28, align 8, !insn.addr !53
  br label %dec_label_pc_1321, !insn.addr !53

dec_label_pc_1321:                                ; preds = %dec_label_pc_1319, %dec_label_pc_12ee
  %7 = bitcast i64* %stack_var_-28 to i32*, !insn.addr !54
  %8 = call i64 @sink_function(i32* nonnull %7), !insn.addr !54
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %10 = icmp eq i64 %0, %9, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %10, label %dec_label_pc_1342, label %dec_label_pc_133d, !insn.addr !56

dec_label_pc_133d:                                ; preds = %dec_label_pc_1321
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1342, !insn.addr !57

dec_label_pc_1342:                                ; preds = %dec_label_pc_133d, %dec_label_pc_1321
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-28, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 (i32*)* @sink_function, { 1, 0 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1344:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 3, 0, 4, 5, 9, 10, 1, 11, 12, 14, 6, 2, 15, 7, 8, 13 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1368:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 2, 6, 7, 3, 8, 4, 1, 0, 9, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4671}
!31 = !{i64 4688}
!32 = !{i64 4695}
!33 = !{i64 4696}
!34 = !{i64 4708}
!35 = !{i64 4728}
!36 = !{i64 4735}
!37 = !{i64 4740}
!38 = !{i64 4745}
!39 = !{i64 4755}
!40 = !{i64 4765}
!41 = !{i64 4774}
!42 = !{i64 4776}
!43 = !{i64 4782}
!44 = !{i64 4783}
!45 = !{i64 4795}
!46 = !{i64 4830}
!47 = !{i64 4839}
!48 = !{i64 4844}
!49 = !{i64 4870}
!50 = !{i64 4882}
!51 = !{i64 4887}
!52 = !{i64 4889}
!53 = !{i64 4894}
!54 = !{i64 4904}
!55 = !{i64 4914}
!56 = !{i64 4923}
!57 = !{i64 4925}
!58 = !{i64 4931}
!59 = !{i64 4945}
!60 = !{i64 4955}
!61 = !{i64 4966}
!62 = !{i64 4980}
