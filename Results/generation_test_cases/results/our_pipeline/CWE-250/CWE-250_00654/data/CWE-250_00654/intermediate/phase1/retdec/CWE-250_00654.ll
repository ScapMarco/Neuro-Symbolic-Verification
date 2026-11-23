source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%passwd = type { i8*, i8*, i32, i32, i8*, i8*, i8* }

@global_var_4010 = global i64 0
@global_var_2004 = constant [7 x i8] c"nobody\00"
@0 = external global i32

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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i32 %rgid, i32 %egid, i32 %sgid) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @setresgid(i32 %rgid, i32 %egid, i32 %sgid), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define %passwd* @function_1080(i8* %name) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call %passwd* @getpwnam(i8* %name), !insn.addr !8
  ret %passwd* %0, !insn.addr !8
}

define i32 @function_1090(i8* %nptr) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4687, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %0 = call %passwd* @getpwnam(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !26
  %1 = ptrtoint %passwd* %0 to i64, !insn.addr !26
  %2 = icmp eq %passwd* %0, null, !insn.addr !27
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !28
  br i1 %2, label %dec_label_pc_11eb, label %dec_label_pc_11b2, !insn.addr !28

dec_label_pc_11b2:                                ; preds = %dec_label_pc_1189
  %3 = add i64 %1, 20, !insn.addr !29
  %4 = inttoptr i64 %3 to i32*, !insn.addr !29
  %5 = load i32, i32* %4, align 4, !insn.addr !29
  %6 = call i32 @setresgid(i32 %5, i32 %5, i32 %5), !insn.addr !30
  %7 = sext i32 %6 to i64, !insn.addr !30
  %8 = trunc i64 %arg1 to i32, !insn.addr !31
  %9 = icmp slt i32 %8, 1, !insn.addr !32
  store i64 %7, i64* %rax.0.reg2mem, !insn.addr !32
  br i1 %9, label %dec_label_pc_11eb, label %dec_label_pc_11d4, !insn.addr !32

dec_label_pc_11d4:                                ; preds = %dec_label_pc_11b2
  %10 = call i32 @setresgid(i32 0, i32 0, i32 0), !insn.addr !33
  %11 = sext i32 %10 to i64, !insn.addr !33
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_11eb, !insn.addr !34

dec_label_pc_11eb:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11d4, %dec_label_pc_11b2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder label %dec_label_pc_11eb, { 1, 2, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11ed:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %0 = call %passwd* @getpwnam(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !37
  %1 = ptrtoint %passwd* %0 to i64, !insn.addr !37
  %2 = icmp eq %passwd* %0, null, !insn.addr !38
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %2, label %dec_label_pc_124d, label %dec_label_pc_1216, !insn.addr !39

dec_label_pc_1216:                                ; preds = %dec_label_pc_11ed
  %3 = add i64 %1, 20, !insn.addr !40
  %4 = inttoptr i64 %3 to i32*, !insn.addr !40
  %5 = load i32, i32* %4, align 4, !insn.addr !40
  %6 = call i32 @setresgid(i32 %5, i32 %5, i32 %5), !insn.addr !41
  %7 = sext i32 %6 to i64, !insn.addr !41
  %8 = trunc i64 %arg1 to i32, !insn.addr !42
  %9 = icmp slt i32 %8, 1, !insn.addr !43
  store i64 %7, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %9, label %dec_label_pc_124d, label %dec_label_pc_1238, !insn.addr !43

dec_label_pc_1238:                                ; preds = %dec_label_pc_1216
  %10 = call i32 @setresgid(i32 %5, i32 %5, i32 %5), !insn.addr !44
  %11 = sext i32 %10 to i64, !insn.addr !44
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_124d, !insn.addr !45

dec_label_pc_124d:                                ; preds = %dec_label_pc_11ed, %dec_label_pc_1238, %dec_label_pc_1216
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder i32 %5, { 2, 1, 0, 3, 4, 5 }
  uselistorder i64 %1, { 1, 0 }
  uselistorder i32 (i32, i32, i32)* @setresgid, { 1, 0, 3, 2, 4 }
  uselistorder %passwd* (i8*)* @getpwnam, { 1, 0, 2 }
  uselistorder label %dec_label_pc_124d, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_124f:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !47
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = icmp slt i32 %0, 2, !insn.addr !49
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !49
  br i1 %1, label %dec_label_pc_1285, label %dec_label_pc_126f, !insn.addr !49

dec_label_pc_126f:                                ; preds = %dec_label_pc_124f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !50
  %3 = add i64 %2, 8, !insn.addr !51
  %4 = inttoptr i64 %3 to i64*, !insn.addr !52
  %5 = load i64, i64* %4, align 8, !insn.addr !52
  %6 = inttoptr i64 %5 to i8*, !insn.addr !53
  %7 = call i32 @atoi(i8* %6), !insn.addr !53
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1285, !insn.addr !54

dec_label_pc_1285:                                ; preds = %dec_label_pc_126f, %dec_label_pc_124f
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !55
  %9 = call i64 @function_good(i64 %stack_var_-12.0.reload), !insn.addr !56
  ret i64 0, !insn.addr !57

; uselistorder directives
  uselistorder i64 0, { 2, 0, 4, 5, 7, 3, 1, 8, 6 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !58

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
}

declare i32 @setresgid(i32, i32, i32) local_unnamed_addr

declare %passwd* @getpwnam(i8*) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4514}
!27 = !{i64 4523}
!28 = !{i64 4528}
!29 = !{i64 4534}
!30 = !{i64 4553}
!31 = !{i64 4558}
!32 = !{i64 4562}
!33 = !{i64 4579}
!34 = !{i64 4584}
!35 = !{i64 4588}
!36 = !{i64 4589}
!37 = !{i64 4614}
!38 = !{i64 4623}
!39 = !{i64 4628}
!40 = !{i64 4634}
!41 = !{i64 4653}
!42 = !{i64 4658}
!43 = !{i64 4662}
!44 = !{i64 4677}
!45 = !{i64 4682}
!46 = !{i64 4686}
!47 = !{i64 4687}
!48 = !{i64 4699}
!49 = !{i64 4717}
!50 = !{i64 4719}
!51 = !{i64 4723}
!52 = !{i64 4727}
!53 = !{i64 4733}
!54 = !{i64 4738}
!55 = !{i64 4746}
!56 = !{i64 4756}
!57 = !{i64 4767}
!58 = !{i64 4780}
