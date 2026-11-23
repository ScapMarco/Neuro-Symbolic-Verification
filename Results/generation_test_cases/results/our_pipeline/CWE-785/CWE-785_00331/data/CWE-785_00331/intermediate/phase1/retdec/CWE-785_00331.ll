source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [19 x i8] c"Resolved path: %s\0A\00"
@global_var_2017 = constant [9 x i8] c"realpath\00"
@global_var_2020 = constant [18 x i8] c"Usage: %s <path>\0A\00"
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

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10d0(i8* %name, i8* %resolved) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @realpath(i8* %name, i8* %resolved), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define void @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  call void @perror(i8* %s), !insn.addr !11
  ret void, !insn.addr !11
}

define void @function_10f0(i32 %status) local_unnamed_addr {
dec_label_pc_10f0:
  call void @exit(i32 %status), !insn.addr !12
  ret void, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4892, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-2072 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %2 = bitcast i64* %stack_var_-2072 to i8*, !insn.addr !30
  %3 = call i8* @realpath(i8* %1, i8* nonnull %2), !insn.addr !30
  %4 = icmp eq i8* %3, null, !insn.addr !31
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_1238, !insn.addr !32

dec_label_pc_1238:                                ; preds = %dec_label_pc_11e9
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0), i8* nonnull %3), !insn.addr !33
  br label %dec_label_pc_1267, !insn.addr !34

dec_label_pc_1258:                                ; preds = %dec_label_pc_11e9
  call void @perror(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2017, i64 0, i64 0)), !insn.addr !35
  br label %dec_label_pc_1267, !insn.addr !35

dec_label_pc_1267:                                ; preds = %dec_label_pc_1258, %dec_label_pc_1238
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %7 = icmp eq i64 %0, %6, !insn.addr !36
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %7, label %dec_label_pc_127c, label %dec_label_pc_1277, !insn.addr !37

dec_label_pc_1277:                                ; preds = %dec_label_pc_1267
  call void @__stack_chk_fail(), !insn.addr !38
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_127c, !insn.addr !38

dec_label_pc_127c:                                ; preds = %dec_label_pc_1277, %dec_label_pc_1267
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_127e:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-4120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %2 = bitcast i64* %stack_var_-4120 to i8*, !insn.addr !42
  %3 = call i8* @realpath(i8* %1, i8* nonnull %2), !insn.addr !42
  %4 = icmp eq i8* %3, null, !insn.addr !43
  br i1 %4, label %dec_label_pc_12f6, label %dec_label_pc_12d6, !insn.addr !44

dec_label_pc_12d6:                                ; preds = %dec_label_pc_127e
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0), i8* nonnull %3), !insn.addr !45
  br label %dec_label_pc_1305, !insn.addr !46

dec_label_pc_12f6:                                ; preds = %dec_label_pc_127e
  call void @perror(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2017, i64 0, i64 0)), !insn.addr !47
  br label %dec_label_pc_1305, !insn.addr !47

dec_label_pc_1305:                                ; preds = %dec_label_pc_12f6, %dec_label_pc_12d6
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %7 = icmp eq i64 %0, %6, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %7, label %dec_label_pc_131a, label %dec_label_pc_1315, !insn.addr !49

dec_label_pc_1315:                                ; preds = %dec_label_pc_1305
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_131a, !insn.addr !50

dec_label_pc_131a:                                ; preds = %dec_label_pc_1315, %dec_label_pc_1305
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @realpath, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131c:
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp eq i32 %0, 2, !insn.addr !53
  br i1 %1, label %dec_label_pc_1364, label %dec_label_pc_1335, !insn.addr !54

dec_label_pc_1335:                                ; preds = %dec_label_pc_131c
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !55
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2020, i64 0, i64 0), i8** %argv), !insn.addr !56
  call void @exit(i32 1), !insn.addr !57
  unreachable, !insn.addr !57

dec_label_pc_1364:                                ; preds = %dec_label_pc_131c
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !58
  %6 = inttoptr i64 %5 to i64*, !insn.addr !59
  %7 = load i64, i64* %6, align 8, !insn.addr !59
  %8 = call i64 @function_bad(i64 %7), !insn.addr !60
  %9 = load i64, i64* %6, align 8, !insn.addr !61
  %10 = call i64 @function_good(i64 %9), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64 0, { 3, 5, 6, 0, 1, 7, 8, 9, 10, 11, 4, 2, 12 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1394:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 2, 7, 3, 0, 8, 4 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i8* @realpath(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!29 = !{i64 4607}
!30 = !{i64 4642}
!31 = !{i64 4654}
!32 = !{i64 4662}
!33 = !{i64 4689}
!34 = !{i64 4694}
!35 = !{i64 4706}
!36 = !{i64 4716}
!37 = !{i64 4725}
!38 = !{i64 4727}
!39 = !{i64 4733}
!40 = !{i64 4734}
!41 = !{i64 4765}
!42 = !{i64 4800}
!43 = !{i64 4812}
!44 = !{i64 4820}
!45 = !{i64 4847}
!46 = !{i64 4852}
!47 = !{i64 4864}
!48 = !{i64 4874}
!49 = !{i64 4883}
!50 = !{i64 4885}
!51 = !{i64 4891}
!52 = !{i64 4904}
!53 = !{i64 4911}
!54 = !{i64 4915}
!55 = !{i64 4924}
!56 = !{i64 4949}
!57 = !{i64 4959}
!58 = !{i64 4968}
!59 = !{i64 4972}
!60 = !{i64 4978}
!61 = !{i64 4991}
!62 = !{i64 4997}
!63 = !{i64 5008}
!64 = !{i64 5024}
