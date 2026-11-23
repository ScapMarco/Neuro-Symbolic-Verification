source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [40 x i8] c"Privileged operation: setegid(0) called\00"
@global_var_2030 = constant [46 x i8] c"Non-privileged operation: setegid(%d) called\0A\00"
@global_var_205e = constant [27 x i8] c"Performing privileged task\00"
@global_var_2079 = constant [23 x i8] c"Performing normal task\00"
@0 = external global i32
@global_var_3e8 = global i1 false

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

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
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
  %3 = call i32 @__libc_start_main(i64 4723, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @mock_setegid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !25
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = icmp eq i32 %0, 0, !insn.addr !27
  %2 = icmp eq i1 %1, false, !insn.addr !28
  br i1 %2, label %dec_label_pc_11af, label %dec_label_pc_119e, !insn.addr !28

dec_label_pc_119e:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @puts(i8* getelementptr inbounds ([40 x i8], [40 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !29
  store i32 %3, i32* %storemerge.in.reg2mem, !insn.addr !30
  br label %dec_label_pc_11c8, !insn.addr !30

dec_label_pc_11af:                                ; preds = %dec_label_pc_1189
  %4 = and i64 %arg1, 4294967295
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([46 x i8], [46 x i8]* @global_var_2030, i64 0, i64 0), i64 %4), !insn.addr !31
  store i32 %5, i32* %storemerge.in.reg2mem, !insn.addr !31
  br label %dec_label_pc_11c8, !insn.addr !31

dec_label_pc_11c8:                                ; preds = %dec_label_pc_11af, %dec_label_pc_119e
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !32

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11cb:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !33
  %0 = trunc i64 %arg1 to i32, !insn.addr !34
  %1 = icmp sgt i32 %0, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !35
  br i1 %1, label %dec_label_pc_11e3, label %dec_label_pc_11fe, !insn.addr !35

dec_label_pc_11e3:                                ; preds = %dec_label_pc_11cb
  %2 = call i64 @mock_setegid(i64 0), !insn.addr !36
  %3 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_205e, i64 0, i64 0)), !insn.addr !37
  store i32 %3, i32* %storemerge.in.reg2mem, !insn.addr !38
  br label %dec_label_pc_1217, !insn.addr !38

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11cb
  %4 = call i64 @mock_setegid(i64 ptrtoint (i1* @global_var_3e8 to i64)), !insn.addr !39
  %5 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2079, i64 0, i64 0)), !insn.addr !40
  store i32 %5, i32* %storemerge.in.reg2mem, !insn.addr !40
  br label %dec_label_pc_1217, !insn.addr !40

dec_label_pc_1217:                                ; preds = %dec_label_pc_11fe, %dec_label_pc_11e3
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !41

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_121a:
  %storemerge.reg2mem = alloca i64, !insn.addr !42
  %0 = trunc i64 %arg1 to i32, !insn.addr !43
  %1 = icmp sgt i32 %0, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !44
  br i1 %1, label %dec_label_pc_1232, label %dec_label_pc_1257, !insn.addr !44

dec_label_pc_1232:                                ; preds = %dec_label_pc_121a
  %2 = call i64 @mock_setegid(i64 0), !insn.addr !45
  %3 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_205e, i64 0, i64 0)), !insn.addr !46
  %4 = call i64 @mock_setegid(i64 ptrtoint (i1* @global_var_3e8 to i64)), !insn.addr !47
  store i64 %4, i64* %storemerge.reg2mem, !insn.addr !48
  br label %dec_label_pc_1270, !insn.addr !48

dec_label_pc_1257:                                ; preds = %dec_label_pc_121a
  %5 = call i64 @mock_setegid(i64 ptrtoint (i1* @global_var_3e8 to i64)), !insn.addr !49
  %6 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2079, i64 0, i64 0)), !insn.addr !50
  %7 = sext i32 %6 to i64, !insn.addr !50
  store i64 %7, i64* %storemerge.reg2mem, !insn.addr !50
  br label %dec_label_pc_1270, !insn.addr !50

dec_label_pc_1270:                                ; preds = %dec_label_pc_1257, %dec_label_pc_1232
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !51

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 ptrtoint (i1* @global_var_3e8 to i64), { 2, 1, 0 }
  uselistorder i32 (i8*)* @puts, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 (i64)* @mock_setegid, { 4, 3, 2, 1, 0 }
  uselistorder i1 false, { 1, 2, 0 }
  uselistorder i1* @global_var_3e8, { 1, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e8 to i32), { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1273:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !52
  %0 = trunc i64 %argc to i32, !insn.addr !53
  %1 = icmp slt i32 %0, 2, !insn.addr !54
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !54
  br i1 %1, label %dec_label_pc_12a9, label %dec_label_pc_1293, !insn.addr !54

dec_label_pc_1293:                                ; preds = %dec_label_pc_1273
  %2 = ptrtoint i8** %argv to i64, !insn.addr !55
  %3 = add i64 %2, 8, !insn.addr !56
  %4 = inttoptr i64 %3 to i64*, !insn.addr !57
  %5 = load i64, i64* %4, align 8, !insn.addr !57
  %6 = inttoptr i64 %5 to i8*, !insn.addr !58
  %7 = call i32 @atoi(i8* %6), !insn.addr !58
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_12a9, !insn.addr !59

dec_label_pc_12a9:                                ; preds = %dec_label_pc_1293, %dec_label_pc_1273
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !60
  %9 = call i64 @function_good(i64 %stack_var_-12.0.reload), !insn.addr !61
  ret i64 0, !insn.addr !62

; uselistorder directives
  uselistorder i64 0, { 2, 0, 12, 4, 5, 6, 7, 13, 8, 9, 10, 11, 15, 3, 1, 16, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 4, 5, 0, 7, 6 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!26 = !{i64 4501}
!27 = !{i64 4504}
!28 = !{i64 4508}
!29 = !{i64 4520}
!30 = !{i64 4525}
!31 = !{i64 4547}
!32 = !{i64 4554}
!33 = !{i64 4555}
!34 = !{i64 4567}
!35 = !{i64 4577}
!36 = !{i64 4584}
!37 = !{i64 4599}
!38 = !{i64 4604}
!39 = !{i64 4611}
!40 = !{i64 4626}
!41 = !{i64 4633}
!42 = !{i64 4634}
!43 = !{i64 4646}
!44 = !{i64 4656}
!45 = !{i64 4663}
!46 = !{i64 4678}
!47 = !{i64 4688}
!48 = !{i64 4693}
!49 = !{i64 4700}
!50 = !{i64 4715}
!51 = !{i64 4722}
!52 = !{i64 4723}
!53 = !{i64 4735}
!54 = !{i64 4753}
!55 = !{i64 4755}
!56 = !{i64 4759}
!57 = !{i64 4763}
!58 = !{i64 4769}
!59 = !{i64 4774}
!60 = !{i64 4782}
!61 = !{i64 4792}
!62 = !{i64 4803}
!63 = !{i64 4816}
