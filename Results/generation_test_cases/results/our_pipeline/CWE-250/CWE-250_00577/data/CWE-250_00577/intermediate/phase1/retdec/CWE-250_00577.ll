source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_420 = local_unnamed_addr global i64 77309411329
@global_var_2004 = constant [21 x i8] c"Processing input: %d\00"
@0 = external global i32
@global_var_3e8 = global i1 false
@global_var_400 = global i32 0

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

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64* @function_10b0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10c0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10d0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4875, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @seteuid(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c9:
  ret i64 0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11db:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !29
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %2 = call i64 @seteuid(i64 0), !insn.addr !31
  %3 = icmp sgt i32 %0, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !32
  br i1 %3, label %dec_label_pc_1215, label %dec_label_pc_1261, !insn.addr !32

dec_label_pc_1215:                                ; preds = %dec_label_pc_11db
  %4 = and i64 %arg1, 4294967295
  %5 = call i64* @memset(i64* nonnull %stack_var_-1048, i32 0, i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !33
  %6 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !34
  %7 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %6, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2004, i64 0, i64 0), i64 %4), !insn.addr !34
  %8 = call i32 @puts(i8* nonnull %6), !insn.addr !35
  br label %dec_label_pc_1261, !insn.addr !35

dec_label_pc_1261:                                ; preds = %dec_label_pc_11db, %dec_label_pc_1215
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %10 = icmp eq i64 %1, %9, !insn.addr !36
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %10, label %dec_label_pc_1276, label %dec_label_pc_1271, !insn.addr !37

dec_label_pc_1271:                                ; preds = %dec_label_pc_1261
  call void @__stack_chk_fail(), !insn.addr !38
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_1276, !insn.addr !38

dec_label_pc_1276:                                ; preds = %dec_label_pc_1271, %dec_label_pc_1261
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39

; uselistorder directives
  uselistorder label %dec_label_pc_1261, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1278:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !41
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %2 = icmp sgt i32 %0, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !43
  br i1 %2, label %dec_label_pc_12a8, label %dec_label_pc_12f4, !insn.addr !43

dec_label_pc_12a8:                                ; preds = %dec_label_pc_1278
  %3 = and i64 %arg1, 4294967295
  %4 = call i64* @memset(i64* nonnull %stack_var_-1048, i32 0, i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !44
  %5 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !45
  %6 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %5, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2004, i64 0, i64 0), i64 %3), !insn.addr !45
  %7 = call i32 @puts(i8* nonnull %5), !insn.addr !46
  br label %dec_label_pc_12f4, !insn.addr !46

dec_label_pc_12f4:                                ; preds = %dec_label_pc_1278, %dec_label_pc_12a8
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %9 = icmp eq i64 %1, %8, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %9, label %dec_label_pc_1309, label %dec_label_pc_1304, !insn.addr !48

dec_label_pc_1304:                                ; preds = %dec_label_pc_12f4
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1309, !insn.addr !49

dec_label_pc_1309:                                ; preds = %dec_label_pc_1304, %dec_label_pc_12f4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, i8*, ...)* @sprintf, { 1, 0, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i1 false, { 1, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e8 to i32), { 1, 0 }
  uselistorder label %dec_label_pc_12f4, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_130b:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp slt i32 %0, 2, !insn.addr !53
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_1341, label %dec_label_pc_132b, !insn.addr !53

dec_label_pc_132b:                                ; preds = %dec_label_pc_130b
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !56
  %5 = load i64, i64* %4, align 8, !insn.addr !56
  %6 = inttoptr i64 %5 to i8*, !insn.addr !57
  %7 = call i32 @atoi(i8* %6), !insn.addr !57
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_1341, !insn.addr !58

dec_label_pc_1341:                                ; preds = %dec_label_pc_132b, %dec_label_pc_130b
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !59
  %9 = call i64 @function_good(i64 %stack_var_-12.0.reload), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 4, 0, 1, 2, 7, 8, 9, 5, 11, 6, 3, 12, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_135c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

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
!27 = !{i64 4570}
!28 = !{i64 4571}
!29 = !{i64 4586}
!30 = !{i64 4592}
!31 = !{i64 4612}
!32 = !{i64 4627}
!33 = !{i64 4649}
!34 = !{i64 4685}
!35 = !{i64 4700}
!36 = !{i64 4710}
!37 = !{i64 4719}
!38 = !{i64 4721}
!39 = !{i64 4727}
!40 = !{i64 4728}
!41 = !{i64 4743}
!42 = !{i64 4749}
!43 = !{i64 4774}
!44 = !{i64 4796}
!45 = !{i64 4832}
!46 = !{i64 4847}
!47 = !{i64 4857}
!48 = !{i64 4866}
!49 = !{i64 4868}
!50 = !{i64 4874}
!51 = !{i64 4875}
!52 = !{i64 4887}
!53 = !{i64 4905}
!54 = !{i64 4907}
!55 = !{i64 4911}
!56 = !{i64 4915}
!57 = !{i64 4921}
!58 = !{i64 4926}
!59 = !{i64 4934}
!60 = !{i64 4944}
!61 = !{i64 4955}
!62 = !{i64 4968}
