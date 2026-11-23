source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [14 x i8] c"setgid failed\00"
@global_var_2018 = constant [59 x i8] c"Privileged operation performed, but privileges not dropped\00"
@global_var_2058 = constant [31 x i8] c"Privileged operation performed\00"
@global_var_2077 = constant [17 x i8] c"Usage: %s <gid>\0A\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10c0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @getgid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10e0(i32 %gid) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  call void @perror(i8* %s), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1100(i8* %nptr) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1110(i32 %status) local_unnamed_addr {
dec_label_pc_1110:
  call void @exit(i32 %status), !insn.addr !13
  ret void, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4786, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 16400, !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !18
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @setgid_wrapper(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %0 = trunc i64 %arg1 to i32, !insn.addr !30
  %1 = call i32 @setgid(i32 %0), !insn.addr !31
  %2 = icmp eq i32 %1, 0, !insn.addr !32
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %2, label %dec_label_pc_1235, label %dec_label_pc_1226, !insn.addr !33

dec_label_pc_1226:                                ; preds = %dec_label_pc_1209
  call void @perror(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !34
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1235, !insn.addr !34

dec_label_pc_1235:                                ; preds = %dec_label_pc_1226, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1238:
  %0 = trunc i64 %arg1 to i32, !insn.addr !36
  %1 = call i32 @getgid(), !insn.addr !37
  %2 = call i32 @setgid(i32 %0), !insn.addr !38
  %3 = call i32 @puts(i8* getelementptr inbounds ([59 x i8], [59 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !39
  %4 = call i32 @setgid(i32 %1), !insn.addr !40
  %5 = sext i32 %4 to i64, !insn.addr !40
  ret i64 %5, !insn.addr !41
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1275:
  %0 = trunc i64 %arg1 to i32, !insn.addr !42
  %1 = call i32 @getgid(), !insn.addr !43
  %2 = call i32 @setgid(i32 %0), !insn.addr !44
  %3 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !45
  %4 = call i32 @setgid(i32 %1), !insn.addr !46
  %5 = sext i32 %4 to i64, !insn.addr !46
  ret i64 %5, !insn.addr !47

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i32)* @setgid, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32 ()* @getgid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12b2:
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = icmp eq i32 %0, 2, !insn.addr !49
  br i1 %1, label %dec_label_pc_12fa, label %dec_label_pc_12cb, !insn.addr !50

dec_label_pc_12cb:                                ; preds = %dec_label_pc_12b2
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !51
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2077, i64 0, i64 0), i8** %argv), !insn.addr !52
  call void @exit(i32 1), !insn.addr !53
  unreachable, !insn.addr !53

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12b2
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !54
  %6 = inttoptr i64 %5 to i64*, !insn.addr !55
  %7 = load i64, i64* %6, align 8, !insn.addr !55
  %8 = inttoptr i64 %7 to i8*, !insn.addr !56
  %9 = call i32 @atoi(i8* %8), !insn.addr !56
  %10 = zext i32 %9 to i64, !insn.addr !57
  %11 = call i64 @function_bad(i64 %10), !insn.addr !58
  %12 = call i64 @function_good(i64 %10), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 2, 4, 5, 6, 7, 8, 9, 10, 11, 0, 12, 3, 1, 13 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_132c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 4, 2, 0, 5, 3 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!30 = !{i64 4629}
!31 = !{i64 4637}
!32 = !{i64 4642}
!33 = !{i64 4644}
!34 = !{i64 4656}
!35 = !{i64 4663}
!36 = !{i64 4676}
!37 = !{i64 4679}
!38 = !{i64 4692}
!39 = !{i64 4707}
!40 = !{i64 4717}
!41 = !{i64 4724}
!42 = !{i64 4737}
!43 = !{i64 4740}
!44 = !{i64 4753}
!45 = !{i64 4768}
!46 = !{i64 4778}
!47 = !{i64 4785}
!48 = !{i64 4798}
!49 = !{i64 4805}
!50 = !{i64 4809}
!51 = !{i64 4818}
!52 = !{i64 4843}
!53 = !{i64 4853}
!54 = !{i64 4862}
!55 = !{i64 4866}
!56 = !{i64 4872}
!57 = !{i64 4883}
!58 = !{i64 4885}
!59 = !{i64 4895}
!60 = !{i64 4906}
!61 = !{i64 4920}
