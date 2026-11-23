source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [32 x i8] c"Privilege escalated to gid: %d\0A\00"
@global_var_2028 = constant [27 x i8] c"Failed to drop privileges\0A\00"
@global_var_2048 = constant [31 x i8] c"Failed to escalate privileges\0A\00"
@global_var_2067 = constant [17 x i8] c"Usage: %s <gid>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @getgid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i32 %gid) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4789, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 16400, !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !17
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !28
  %1 = call i32 @setgid(i32 %0), !insn.addr !29
  %2 = and i64 %arg1, 4294967295, !insn.addr !30
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0), i64 %2), !insn.addr !31
  %4 = sext i32 %3 to i64, !insn.addr !31
  ret i64 %4, !insn.addr !32
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_121e:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !33
  %0 = trunc i64 %arg1 to i32, !insn.addr !34
  %1 = call i32 @getgid(), !insn.addr !35
  %2 = call i32 @setgid(i32 %0), !insn.addr !36
  %3 = icmp eq i32 %2, 0, !insn.addr !37
  %4 = icmp eq i1 %3, false, !insn.addr !38
  br i1 %4, label %dec_label_pc_128f, label %dec_label_pc_1243, !insn.addr !38

dec_label_pc_1243:                                ; preds = %dec_label_pc_121e
  %5 = and i64 %arg1, 4294967295
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0), i64 %5), !insn.addr !39
  %7 = call i32 @setgid(i32 %1), !insn.addr !40
  %8 = icmp eq i32 %7, 0, !insn.addr !41
  store i32 0, i32* %rax.0.in.reg2mem, !insn.addr !42
  br i1 %8, label %dec_label_pc_12b2, label %dec_label_pc_126a, !insn.addr !42

dec_label_pc_126a:                                ; preds = %dec_label_pc_1243
  %9 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !43
  %10 = call i32 @fwrite(i64* bitcast ([27 x i8]* @global_var_2028 to i64*), i32 1, i32 26, %_IO_FILE* %9), !insn.addr !44
  store i32 %10, i32* %rax.0.in.reg2mem, !insn.addr !45
  br label %dec_label_pc_12b2, !insn.addr !45

dec_label_pc_128f:                                ; preds = %dec_label_pc_121e
  %11 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !46
  %12 = call i32 @fwrite(i64* bitcast ([31 x i8]* @global_var_2048 to i64*), i32 1, i32 30, %_IO_FILE* %11), !insn.addr !47
  store i32 %12, i32* %rax.0.in.reg2mem, !insn.addr !47
  br label %dec_label_pc_12b2, !insn.addr !47

dec_label_pc_12b2:                                ; preds = %dec_label_pc_128f, %dec_label_pc_126a, %dec_label_pc_1243
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !48

; uselistorder directives
  uselistorder i32* %rax.0.in.reg2mem, { 0, 3, 1, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder i32 (i32)* @setgid, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12b5:
  %storemerge.reg2mem = alloca i64, !insn.addr !49
  %0 = trunc i64 %argc to i32, !insn.addr !50
  %1 = icmp eq i32 %0, 2, !insn.addr !51
  br i1 %1, label %dec_label_pc_12fa, label %dec_label_pc_12ce, !insn.addr !52

dec_label_pc_12ce:                                ; preds = %dec_label_pc_12b5
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !53
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2067, i64 0, i64 0), i8** %argv), !insn.addr !54
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br label %dec_label_pc_1329, !insn.addr !55

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12b5
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !56
  %6 = inttoptr i64 %5 to i64*, !insn.addr !57
  %7 = load i64, i64* %6, align 8, !insn.addr !57
  %8 = inttoptr i64 %7 to i8*, !insn.addr !58
  %9 = call i32 @atoi(i8* %8), !insn.addr !58
  %10 = zext i32 %9 to i64, !insn.addr !59
  %11 = call i64 @function_bad(i64 %10), !insn.addr !60
  %12 = call i64 @function_good(i64 %10), !insn.addr !61
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_1329, !insn.addr !62

dec_label_pc_1329:                                ; preds = %dec_label_pc_12fa, %dec_label_pc_12ce
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 7, 2, 1, 8 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_132c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 2, 5, 6, 3, 0, 7, 4 }
}

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!28 = !{i64 4597}
!29 = !{i64 4605}
!30 = !{i64 4613}
!31 = !{i64 4630}
!32 = !{i64 4637}
!33 = !{i64 4638}
!34 = !{i64 4650}
!35 = !{i64 4653}
!36 = !{i64 4666}
!37 = !{i64 4671}
!38 = !{i64 4673}
!39 = !{i64 4695}
!40 = !{i64 4705}
!41 = !{i64 4710}
!42 = !{i64 4712}
!43 = !{i64 4714}
!44 = !{i64 4744}
!45 = !{i64 4749}
!46 = !{i64 4751}
!47 = !{i64 4781}
!48 = !{i64 4788}
!49 = !{i64 4789}
!50 = !{i64 4801}
!51 = !{i64 4808}
!52 = !{i64 4812}
!53 = !{i64 4821}
!54 = !{i64 4846}
!55 = !{i64 4856}
!56 = !{i64 4862}
!57 = !{i64 4866}
!58 = !{i64 4872}
!59 = !{i64 4883}
!60 = !{i64 4885}
!61 = !{i64 4895}
!62 = !{i64 4900}
!63 = !{i64 4906}
!64 = !{i64 4920}
