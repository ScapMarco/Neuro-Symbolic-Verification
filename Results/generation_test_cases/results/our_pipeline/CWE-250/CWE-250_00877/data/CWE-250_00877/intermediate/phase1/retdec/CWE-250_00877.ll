source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%passwd = type { i8*, i8*, i32, i32, i8*, i8*, i8* }

@global_var_4010 = global i64 0
@global_var_420 = local_unnamed_addr global i64 77309411346
@global_var_2004 = constant [7 x i8] c"nobody\00"
@global_var_200d = constant [12 x i8] c"/etc/passwd\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_3ff = global i32 0
@global_var_200b = constant [2 x i8] c"r\00"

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

define i32 @function_10e0(i32 %rgid, i32 %egid, i32 %sgid) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @setresgid(i32 %rgid, i32 %egid, i32 %sgid), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define %passwd* @function_10f0(i8* %name) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %passwd* @getpwnam(i8* %name), !insn.addr !11
  ret %passwd* %0, !insn.addr !11
}

define i32 @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @getgid(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4958, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @sink_setresgid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %0 = trunc i64 %arg1 to i32, !insn.addr !29
  %1 = call i32 @setresgid(i32 %0, i32 %0, i32 %0), !insn.addr !30
  %2 = sext i32 %1 to i64, !insn.addr !30
  ret i64 %2, !insn.addr !31
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1232:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-1048 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %1 = call %passwd* @getpwnam(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %2 = icmp eq %passwd* %1, null, !insn.addr !35
  br i1 %2, label %dec_label_pc_12e1, label %dec_label_pc_1270, !insn.addr !36

dec_label_pc_1270:                                ; preds = %dec_label_pc_1232
  %3 = ptrtoint %passwd* %1 to i64, !insn.addr !34
  %4 = add i64 %3, 20, !insn.addr !37
  %5 = inttoptr i64 %4 to i32*, !insn.addr !37
  %6 = load i32, i32* %5, align 4, !insn.addr !37
  %7 = zext i32 %6 to i64, !insn.addr !38
  %8 = call i64 @sink_setresgid(i64 %7), !insn.addr !39
  %9 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_200d, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !40
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !41
  br i1 %10, label %dec_label_pc_12e1, label %dec_label_pc_12ab, !insn.addr !42

dec_label_pc_12ab:                                ; preds = %dec_label_pc_1270
  %11 = call i32 @fread(i64* nonnull %stack_var_-1048, i32 1, i32 ptrtoint (i32* @global_var_3ff to i32), %_IO_FILE* nonnull %9), !insn.addr !43
  %12 = call i32 @fclose(%_IO_FILE* nonnull %9), !insn.addr !44
  br label %dec_label_pc_12e1, !insn.addr !44

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_1270, %dec_label_pc_1232
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %14 = icmp eq i64 %0, %13, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %14, label %dec_label_pc_12f6, label %dec_label_pc_12f1, !insn.addr !46

dec_label_pc_12f1:                                ; preds = %dec_label_pc_12e1
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_12f6, !insn.addr !47

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12f1, %dec_label_pc_12e1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48

; uselistorder directives
  uselistorder %_IO_FILE* %9, { 1, 0, 2 }
  uselistorder %passwd* %1, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12f8:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %0 = call %passwd* @getpwnam(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !50
  %1 = ptrtoint %passwd* %0 to i64, !insn.addr !50
  %2 = icmp eq %passwd* %0, null, !insn.addr !51
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %2, label %dec_label_pc_1354, label %dec_label_pc_1321, !insn.addr !52

dec_label_pc_1321:                                ; preds = %dec_label_pc_12f8
  %3 = add i64 %1, 20, !insn.addr !53
  %4 = inttoptr i64 %3 to i32*, !insn.addr !53
  %5 = load i32, i32* %4, align 4, !insn.addr !53
  %6 = zext i32 %5 to i64, !insn.addr !54
  %7 = call i64 @sink_setresgid(i64 %6), !insn.addr !55
  %8 = call i32 @getgid(), !insn.addr !56
  %9 = call i32 @getgid(), !insn.addr !57
  %10 = call i32 @getgid(), !insn.addr !58
  %11 = call i32 @setresgid(i32 %10, i32 %9, i32 %8), !insn.addr !59
  %12 = sext i32 %11 to i64, !insn.addr !59
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_1354, !insn.addr !59

dec_label_pc_1354:                                ; preds = %dec_label_pc_1321, %dec_label_pc_12f8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i32 (i32, i32, i32)* @setresgid, { 1, 0, 2 }
  uselistorder i32 ()* @getgid, { 2, 0, 1, 3 }
  uselistorder i64 (i64)* @sink_setresgid, { 1, 0 }
  uselistorder %passwd* (i8*)* @getpwnam, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_135e:
  %0 = trunc i64 %argc to i32, !insn.addr !61
  %1 = icmp slt i32 %0, 2, !insn.addr !62
  br i1 %1, label %dec_label_pc_1381, label %dec_label_pc_1377, !insn.addr !62

dec_label_pc_1377:                                ; preds = %dec_label_pc_135e
  %2 = call i64 @function_bad(), !insn.addr !63
  br label %dec_label_pc_1381, !insn.addr !63

dec_label_pc_1381:                                ; preds = %dec_label_pc_1377, %dec_label_pc_135e
  %3 = call i64 @function_good(), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 2, 0, 3, 4, 8, 9, 10, 11, 13, 5, 1, 14, 6, 7, 12 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1394:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 2, 5, 6, 3, 0, 7, 4 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @setresgid(i32, i32, i32) local_unnamed_addr

declare %passwd* @getpwnam(i8*) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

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
!29 = !{i64 4629}
!30 = !{i64 4650}
!31 = !{i64 4657}
!32 = !{i64 4658}
!33 = !{i64 4673}
!34 = !{i64 4698}
!35 = !{i64 4710}
!36 = !{i64 4718}
!37 = !{i64 4727}
!38 = !{i64 4730}
!39 = !{i64 4732}
!40 = !{i64 4757}
!41 = !{i64 4769}
!42 = !{i64 4777}
!43 = !{i64 4809}
!44 = !{i64 4828}
!45 = !{i64 4838}
!46 = !{i64 4847}
!47 = !{i64 4849}
!48 = !{i64 4855}
!49 = !{i64 4856}
!50 = !{i64 4881}
!51 = !{i64 4890}
!52 = !{i64 4895}
!53 = !{i64 4901}
!54 = !{i64 4904}
!55 = !{i64 4906}
!56 = !{i64 4911}
!57 = !{i64 4919}
!58 = !{i64 4926}
!59 = !{i64 4943}
!60 = !{i64 4957}
!61 = !{i64 4970}
!62 = !{i64 4981}
!63 = !{i64 4988}
!64 = !{i64 4998}
!65 = !{i64 5009}
!66 = !{i64 5024}
