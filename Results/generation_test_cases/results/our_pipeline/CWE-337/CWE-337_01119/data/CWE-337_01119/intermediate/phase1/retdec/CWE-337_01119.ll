source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [20 x i8] c"Bad seed value: %d\0A\00"
@global_var_201a = constant [13 x i8] c"/dev/urandom\00"
@global_var_2027 = constant [21 x i8] c"Good seed value: %d\0A\00"
@global_var_203c = constant [25 x i8] c"Fallback seed value: %d\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2018 = constant [2 x i8] c"r\00"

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

define void @function_10c0(i32 %seed) local_unnamed_addr {
dec_label_pc_10c0:
  call void @srandom(i32 %seed), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1110(i32* %timer) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @random(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define %_IO_FILE* @function_1130(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4929, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1229:
  call void @srandom(i32 12345), !insn.addr !30
  %0 = call i32 @random(), !insn.addr !31
  %1 = zext i32 %0 to i64, !insn.addr !32
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !33
  %3 = sext i32 %2 to i64, !insn.addr !33
  ret i64 %3, !insn.addr !34
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1263:
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-36 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_201a, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !37
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !38
  br i1 %2, label %dec_label_pc_12f8, label %dec_label_pc_12a2, !insn.addr !39

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1263
  %3 = call i32 @fread(i64* nonnull %stack_var_-36, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !40
  %4 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !41
  %5 = load i64, i64* %stack_var_-36, align 8, !insn.addr !42
  %6 = trunc i64 %5 to i32, !insn.addr !42
  call void @srandom(i32 %6), !insn.addr !43
  %7 = call i32 @random(), !insn.addr !44
  %8 = zext i32 %7 to i64, !insn.addr !45
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2027, i64 0, i64 0), i64 %8), !insn.addr !46
  br label %dec_label_pc_132a, !insn.addr !47

dec_label_pc_12f8:                                ; preds = %dec_label_pc_1263
  %10 = call i32 @time(i32* null), !insn.addr !48
  call void @srandom(i32 %10), !insn.addr !49
  %11 = call i32 @random(), !insn.addr !50
  %12 = zext i32 %11 to i64, !insn.addr !51
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_203c, i64 0, i64 0), i64 %12), !insn.addr !52
  br label %dec_label_pc_132a, !insn.addr !52

dec_label_pc_132a:                                ; preds = %dec_label_pc_12f8, %dec_label_pc_12a2
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %15 = icmp eq i64 %0, %14, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %15, label %dec_label_pc_133f, label %dec_label_pc_133a, !insn.addr !54

dec_label_pc_133a:                                ; preds = %dec_label_pc_132a
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_133f, !insn.addr !55

dec_label_pc_133f:                                ; preds = %dec_label_pc_133a, %dec_label_pc_132a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-36, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 0, 1, 3 }
  uselistorder void (i32)* @srandom, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1341:
  %0 = call i64 @function_bad(), !insn.addr !57
  %1 = call i64 @function_good(), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64 0, { 2, 0, 8, 9, 10, 11, 3, 4, 12, 13, 14, 15, 17, 5, 1, 18, 6, 7, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1364:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 4, 5, 2, 0, 6, 3 }
}

declare void @srandom(i32) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @random() local_unnamed_addr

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
!30 = !{i64 4666}
!31 = !{i64 4671}
!32 = !{i64 4682}
!33 = !{i64 4699}
!34 = !{i64 4706}
!35 = !{i64 4707}
!36 = !{i64 4719}
!37 = !{i64 4754}
!38 = !{i64 4763}
!39 = !{i64 4768}
!40 = !{i64 4794}
!41 = !{i64 4806}
!42 = !{i64 4811}
!43 = !{i64 4816}
!44 = !{i64 4821}
!45 = !{i64 4832}
!46 = !{i64 4849}
!47 = !{i64 4854}
!48 = !{i64 4861}
!49 = !{i64 4868}
!50 = !{i64 4873}
!51 = !{i64 4884}
!52 = !{i64 4901}
!53 = !{i64 4911}
!54 = !{i64 4920}
!55 = !{i64 4922}
!56 = !{i64 4928}
!57 = !{i64 4942}
!58 = !{i64 4952}
!59 = !{i64 4963}
!60 = !{i64 4976}
