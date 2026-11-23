source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [29 x i8] c"Running with root privileges\00"
@global_var_2028 = constant [33 x i8] c"Running with elevated privileges\00"
@global_var_2050 = constant [31 x i8] c"Running with normal privileges\00"
@0 = external global i32
@global_var_3e8 = global i32 0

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

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @getuid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10b0(i32 %rgid, i32 %egid, i32 %sgid) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @setresgid(i32 %rgid, i32 %egid, i32 %sgid), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @getgid(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10d0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4773, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @function_bad(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11c9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !27
  %1 = trunc i64 %arg2 to i32, !insn.addr !28
  %2 = call i32 @setresgid(i32 %1, i32 %1, i32 %1), !insn.addr !29
  %3 = icmp eq i32 %0, 0, !insn.addr !30
  %4 = icmp eq i1 %3, false, !insn.addr !31
  br i1 %4, label %dec_label_pc_1207, label %dec_label_pc_11f8, !insn.addr !31

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c9
  %5 = call i32 @puts(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  br label %dec_label_pc_1207, !insn.addr !32

dec_label_pc_1207:                                ; preds = %dec_label_pc_11f8, %dec_label_pc_11c9
  %6 = call i32 @setresgid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !33
  %7 = sext i32 %6 to i64, !insn.addr !33
  ret i64 %7, !insn.addr !34
}

define i64 @function_good(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1223:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !35
  %0 = trunc i64 %arg1 to i32, !insn.addr !36
  %1 = icmp eq i32 %0, 0, !insn.addr !37
  %2 = icmp eq i1 %1, false, !insn.addr !38
  %3 = trunc i64 %arg2 to i32
  %4 = call i32 @setresgid(i32 %3, i32 %3, i32 %3)
  br i1 %2, label %dec_label_pc_127c, label %dec_label_pc_123b, !insn.addr !38

dec_label_pc_123b:                                ; preds = %dec_label_pc_1223
  %5 = call i32 @puts(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !39
  %6 = call i32 @setresgid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !40
  store i32 %6, i32* %storemerge.in.reg2mem, !insn.addr !41
  br label %dec_label_pc_12a2, !insn.addr !41

dec_label_pc_127c:                                ; preds = %dec_label_pc_1223
  %7 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !42
  store i32 %7, i32* %storemerge.in.reg2mem, !insn.addr !42
  br label %dec_label_pc_12a2, !insn.addr !42

dec_label_pc_12a2:                                ; preds = %dec_label_pc_127c, %dec_label_pc_123b
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !43

; uselistorder directives
  uselistorder i32 %3, { 2, 1, 0 }
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i32 (i32, i32, i32)* @setresgid, { 1, 0, 3, 2, 4 }
  uselistorder i32 0, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12a5:
  %stack_var_-16.0.reg2mem = alloca i32, !insn.addr !44
  %0 = trunc i64 %argc to i32, !insn.addr !45
  %1 = call i32 @getuid(), !insn.addr !46
  %2 = call i32 @getgid(), !insn.addr !47
  %3 = icmp slt i32 %0, 2, !insn.addr !48
  store i32 %2, i32* %stack_var_-16.0.reg2mem, !insn.addr !48
  br i1 %3, label %dec_label_pc_12e4, label %dec_label_pc_12ce, !insn.addr !48

dec_label_pc_12ce:                                ; preds = %dec_label_pc_12a5
  %4 = ptrtoint i8** %argv to i64, !insn.addr !49
  %5 = add i64 %4, 8, !insn.addr !50
  %6 = inttoptr i64 %5 to i64*, !insn.addr !51
  %7 = load i64, i64* %6, align 8, !insn.addr !51
  %8 = inttoptr i64 %7 to i8*, !insn.addr !52
  %9 = call i32 @atoi(i8* %8), !insn.addr !52
  store i32 %9, i32* %stack_var_-16.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_12e4, !insn.addr !53

dec_label_pc_12e4:                                ; preds = %dec_label_pc_12ce, %dec_label_pc_12a5
  %stack_var_-16.0.reload = load i32, i32* %stack_var_-16.0.reg2mem
  %10 = zext i32 %stack_var_-16.0.reload to i64, !insn.addr !54
  %11 = zext i32 %1 to i64, !insn.addr !55
  %12 = call i64 @function_bad(i64 %11, i64 %10), !insn.addr !56
  %13 = call i64 @function_good(i64 %11, i64 %10), !insn.addr !57
  ret i64 0, !insn.addr !58

; uselistorder directives
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 10, 2, 0, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_130c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !59

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @setresgid(i32, i32, i32) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!27 = !{i64 4565}
!28 = !{i64 4568}
!29 = !{i64 4589}
!30 = !{i64 4594}
!31 = !{i64 4598}
!32 = !{i64 4610}
!33 = !{i64 4635}
!34 = !{i64 4642}
!35 = !{i64 4643}
!36 = !{i64 4655}
!37 = !{i64 4661}
!38 = !{i64 4665}
!39 = !{i64 4700}
!40 = !{i64 4725}
!41 = !{i64 4730}
!42 = !{i64 4765}
!43 = !{i64 4772}
!44 = !{i64 4773}
!45 = !{i64 4785}
!46 = !{i64 4792}
!47 = !{i64 4800}
!48 = !{i64 4812}
!49 = !{i64 4814}
!50 = !{i64 4818}
!51 = !{i64 4822}
!52 = !{i64 4828}
!53 = !{i64 4833}
!54 = !{i64 4842}
!55 = !{i64 4844}
!56 = !{i64 4846}
!57 = !{i64 4861}
!58 = !{i64 4872}
!59 = !{i64 4888}
