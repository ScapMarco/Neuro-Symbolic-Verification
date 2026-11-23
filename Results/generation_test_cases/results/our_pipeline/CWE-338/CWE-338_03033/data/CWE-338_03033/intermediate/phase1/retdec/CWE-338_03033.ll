source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"Bad token: %s\0A\00"
@global_var_2015 = constant [13 x i8] c"/dev/urandom\00"
@global_var_2022 = constant [16 x i8] c"Good token: %s\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2013 = constant [2 x i8] c"r\00"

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

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_10f0(i32 %seed) local_unnamed_addr {
dec_label_pc_10f0:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define %_IO_FILE* @function_1100(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i32 @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @rand(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5149, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @random() local_unnamed_addr {
dec_label_pc_1209:
  %0 = call i32 @rand(), !insn.addr !29
  %1 = sext i32 %0 to i64, !insn.addr !30
  ret i64 %1, !insn.addr !31
}

define i64 @generate_session_token(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_121a:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %0 = ptrtoint i64* %arg1 to i64
  %1 = trunc i64 %arg2 to i32, !insn.addr !33
  %2 = icmp sgt i32 %1, 0, !insn.addr !34
  br i1 %2, label %dec_label_pc_1236.preheader, label %dec_label_pc_1297, !insn.addr !34

dec_label_pc_1236.preheader:                      ; preds = %dec_label_pc_121a
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1236

dec_label_pc_1236:                                ; preds = %dec_label_pc_1236.preheader, %dec_label_pc_1236
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = call i64 @random(), !insn.addr !35
  %4 = ashr i64 %3, 63
  %5 = and i64 %4, 230
  %6 = add i64 %5, %3, !insn.addr !36
  %7 = trunc i64 %6 to i8
  %8 = add i8 %7, 97, !insn.addr !37
  %9 = add i64 %indvars.iv.reload, %0, !insn.addr !38
  %10 = inttoptr i64 %9 to i8*, !insn.addr !39
  store i8 %8, i8* %10, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !34
  br i1 %exitcond, label %dec_label_pc_1297, label %dec_label_pc_1236, !insn.addr !34

dec_label_pc_1297:                                ; preds = %dec_label_pc_1236, %dec_label_pc_121a
  %sext = mul i64 %arg2, 4294967296
  %11 = ashr exact i64 %sext, 32, !insn.addr !40
  %12 = add i64 %11, %0, !insn.addr !41
  %13 = inttoptr i64 %12 to i8*, !insn.addr !42
  store i8 0, i8* %13, align 1, !insn.addr !42
  ret i64 %12, !insn.addr !43

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64 %3, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1236, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_12aa:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  call void @srand(i32 12345), !insn.addr !46
  %1 = call i64 @generate_session_token(i64* nonnull %stack_var_-40, i64 16), !insn.addr !47
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !48
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %4 = icmp eq i64 %0, %3, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %4, label %dec_label_pc_1310, label %dec_label_pc_130b, !insn.addr !50

dec_label_pc_130b:                                ; preds = %dec_label_pc_12aa
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1310, !insn.addr !51

dec_label_pc_1310:                                ; preds = %dec_label_pc_130b, %dec_label_pc_12aa
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1312:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %indvars.iv.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2015, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2013, i64 0, i64 0)), !insn.addr !55
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !56
  br i1 %2, label %dec_label_pc_13cc, label %dec_label_pc_1351, !insn.addr !57

dec_label_pc_1351:                                ; preds = %dec_label_pc_1312
  %3 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !58
  %4 = call i32 @fread(i64* nonnull %stack_var_-40, i32 1, i32 16, %_IO_FILE* nonnull %1), !insn.addr !59
  %5 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !60
  %6 = add i64 %3, -32, !insn.addr !61
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1383

dec_label_pc_1383:                                ; preds = %dec_label_pc_1383, %dec_label_pc_1351
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = add i64 %6, %indvars.iv.reload, !insn.addr !61
  %8 = inttoptr i64 %7 to i8*, !insn.addr !61
  %9 = load i8, i8* %8, align 1, !insn.addr !61
  %10 = sext i8 %9 to i64, !insn.addr !62
  %11 = mul nsw i64 %10, 79, !insn.addr !62
  %12 = udiv i64 %11, 256, !insn.addr !63
  %13 = trunc i64 %12 to i8, !insn.addr !64
  %14 = ashr i8 %13, 3, !insn.addr !64
  %15 = ashr i8 %9, 7, !insn.addr !65
  %16 = sub nsw i8 %14, %15, !insn.addr !66
  %17 = mul i8 %16, -26
  %18 = add i8 %9, 97, !insn.addr !67
  %19 = add i8 %18, %17, !insn.addr !68
  store i8 %19, i8* %8, align 1, !insn.addr !69
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !70
  br i1 %exitcond, label %dec_label_pc_13e7, label %dec_label_pc_1383, !insn.addr !70

dec_label_pc_13cc:                                ; preds = %dec_label_pc_1312
  call void @srand(i32 54321), !insn.addr !71
  %20 = call i64 @generate_session_token(i64* nonnull %stack_var_-40, i64 16), !insn.addr !72
  br label %dec_label_pc_13e7, !insn.addr !72

dec_label_pc_13e7:                                ; preds = %dec_label_pc_1383, %dec_label_pc_13cc
  %21 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2022, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !73
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !74
  %23 = icmp eq i64 %0, %22, !insn.addr !74
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %23, label %dec_label_pc_141b, label %dec_label_pc_1416, !insn.addr !75

dec_label_pc_1416:                                ; preds = %dec_label_pc_13e7
  call void @__stack_chk_fail(), !insn.addr !76
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_141b, !insn.addr !76

dec_label_pc_141b:                                ; preds = %dec_label_pc_1416, %dec_label_pc_13e7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !77

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 (i64*, i64)* @generate_session_token, { 1, 0 }
  uselistorder void (i32)* @srand, { 1, 0, 2 }
  uselistorder i64 16, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13e7, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_141d:
  %0 = call i64 @function_bad(), !insn.addr !78
  %1 = call i64 @function_good(), !insn.addr !79
  ret i64 0, !insn.addr !80

; uselistorder directives
  uselistorder i64 0, { 5, 0, 11, 12, 1, 6, 7, 13, 14, 2, 15, 16, 3, 18, 8, 4, 19, 9, 10, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1440:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !81

; uselistorder directives
  uselistorder i32 1, { 1, 7, 9, 8, 3, 2, 10, 4, 5, 0, 11, 6 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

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
!29 = !{i64 4625}
!30 = !{i64 4630}
!31 = !{i64 4633}
!32 = !{i64 4634}
!33 = !{i64 4754}
!34 = !{i64 4757}
!35 = !{i64 4662}
!36 = !{i64 4719}
!37 = !{i64 4727}
!38 = !{i64 4740}
!39 = !{i64 4745}
!40 = !{i64 4762}
!41 = !{i64 4769}
!42 = !{i64 4772}
!43 = !{i64 4777}
!44 = !{i64 4778}
!45 = !{i64 4790}
!46 = !{i64 4810}
!47 = !{i64 4827}
!48 = !{i64 4854}
!49 = !{i64 4864}
!50 = !{i64 4873}
!51 = !{i64 4875}
!52 = !{i64 4881}
!53 = !{i64 4882}
!54 = !{i64 4894}
!55 = !{i64 4929}
!56 = !{i64 4938}
!57 = !{i64 4943}
!58 = !{i64 4887}
!59 = !{i64 4969}
!60 = !{i64 4981}
!61 = !{i64 5000}
!62 = !{i64 5012}
!63 = !{i64 5014}
!64 = !{i64 5018}
!65 = !{i64 5023}
!66 = !{i64 5026}
!67 = !{i64 5040}
!68 = !{i64 5042}
!69 = !{i64 5052}
!70 = !{i64 5064}
!71 = !{i64 5073}
!72 = !{i64 5090}
!73 = !{i64 5121}
!74 = !{i64 5131}
!75 = !{i64 5140}
!76 = !{i64 5142}
!77 = !{i64 5148}
!78 = !{i64 5162}
!79 = !{i64 5172}
!80 = !{i64 5183}
!81 = !{i64 5196}
