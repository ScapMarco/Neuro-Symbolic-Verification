source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [30 x i8] c"Setting effective UID to root\00"
@global_var_2026 = constant [29 x i8] c"Setting effective UID to %d\0A\00"
@global_var_2048 = constant [32 x i8] c"Performing privileged operation\00"
@global_var_3e8 = global i64 0
@global_var_2068 = constant [28 x i8] c"Performing normal operation\00"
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
  %3 = call i32 @__libc_start_main(i64 4721, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @seteuid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = icmp eq i32 %0, 0, !insn.addr !26
  %2 = icmp eq i1 %1, false, !insn.addr !27
  br i1 %2, label %dec_label_pc_11af, label %dec_label_pc_119e, !insn.addr !27

dec_label_pc_119e:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @puts(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !28
  br label %dec_label_pc_11c8, !insn.addr !29

dec_label_pc_11af:                                ; preds = %dec_label_pc_1189
  %4 = and i64 %arg1, 4294967295
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2026, i64 0, i64 0), i64 %4), !insn.addr !30
  br label %dec_label_pc_11c8, !insn.addr !30

dec_label_pc_11c8:                                ; preds = %dec_label_pc_11af, %dec_label_pc_119e
  ret i64 0, !insn.addr !31
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11cf:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !32
  %0 = trunc i64 %arg1 to i32, !insn.addr !33
  %1 = icmp eq i32 %0, 1, !insn.addr !34
  %2 = icmp eq i1 %1, false, !insn.addr !35
  br i1 %2, label %dec_label_pc_11ff, label %dec_label_pc_11e4, !insn.addr !35

dec_label_pc_11e4:                                ; preds = %dec_label_pc_11cf
  %3 = call i64 @seteuid(i64 0), !insn.addr !36
  %4 = call i32 @puts(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !37
  store i32 %4, i32* %storemerge.in.reg2mem, !insn.addr !38
  br label %dec_label_pc_1218, !insn.addr !38

dec_label_pc_11ff:                                ; preds = %dec_label_pc_11cf
  %5 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !39
  %6 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !40
  store i32 %6, i32* %storemerge.in.reg2mem, !insn.addr !40
  br label %dec_label_pc_1218, !insn.addr !40

dec_label_pc_1218:                                ; preds = %dec_label_pc_11ff, %dec_label_pc_11e4
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !41

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_121b:
  %storemerge.reg2mem = alloca i64, !insn.addr !42
  %0 = trunc i64 %arg1 to i32, !insn.addr !43
  %1 = icmp eq i32 %0, 1, !insn.addr !44
  %2 = icmp eq i1 %1, false, !insn.addr !45
  br i1 %2, label %dec_label_pc_1255, label %dec_label_pc_1230, !insn.addr !45

dec_label_pc_1230:                                ; preds = %dec_label_pc_121b
  %3 = call i64 @seteuid(i64 0), !insn.addr !46
  %4 = call i32 @puts(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2048, i64 0, i64 0)), !insn.addr !47
  %5 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !48
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !49
  br label %dec_label_pc_126e, !insn.addr !49

dec_label_pc_1255:                                ; preds = %dec_label_pc_121b
  %6 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !50
  %7 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2068, i64 0, i64 0)), !insn.addr !51
  %8 = sext i32 %7 to i64, !insn.addr !51
  store i64 %8, i64* %storemerge.reg2mem, !insn.addr !51
  br label %dec_label_pc_126e, !insn.addr !51

dec_label_pc_126e:                                ; preds = %dec_label_pc_1255, %dec_label_pc_1230
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 (i64)* @seteuid, { 4, 3, 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1271:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp slt i32 %0, 2, !insn.addr !55
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !55
  br i1 %1, label %dec_label_pc_12a7, label %dec_label_pc_1291, !insn.addr !55

dec_label_pc_1291:                                ; preds = %dec_label_pc_1271
  %2 = ptrtoint i8** %argv to i64, !insn.addr !56
  %3 = add i64 %2, 8, !insn.addr !57
  %4 = inttoptr i64 %3 to i64*, !insn.addr !58
  %5 = load i64, i64* %4, align 8, !insn.addr !58
  %6 = inttoptr i64 %5 to i8*, !insn.addr !59
  %7 = call i32 @atoi(i8* %6), !insn.addr !59
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_12a7, !insn.addr !60

dec_label_pc_12a7:                                ; preds = %dec_label_pc_1291, %dec_label_pc_1271
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !61
  %9 = call i64 @function_good(i64 %stack_var_-12.0.reload), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64 0, { 2, 0, 13, 5, 6, 7, 8, 14, 3, 9, 10, 11, 12, 17, 4, 1, 18, 15, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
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
!25 = !{i64 4501}
!26 = !{i64 4504}
!27 = !{i64 4508}
!28 = !{i64 4520}
!29 = !{i64 4525}
!30 = !{i64 4547}
!31 = !{i64 4558}
!32 = !{i64 4559}
!33 = !{i64 4571}
!34 = !{i64 4574}
!35 = !{i64 4578}
!36 = !{i64 4585}
!37 = !{i64 4600}
!38 = !{i64 4605}
!39 = !{i64 4612}
!40 = !{i64 4627}
!41 = !{i64 4634}
!42 = !{i64 4635}
!43 = !{i64 4647}
!44 = !{i64 4650}
!45 = !{i64 4654}
!46 = !{i64 4661}
!47 = !{i64 4676}
!48 = !{i64 4686}
!49 = !{i64 4691}
!50 = !{i64 4698}
!51 = !{i64 4713}
!52 = !{i64 4720}
!53 = !{i64 4721}
!54 = !{i64 4733}
!55 = !{i64 4751}
!56 = !{i64 4753}
!57 = !{i64 4757}
!58 = !{i64 4761}
!59 = !{i64 4767}
!60 = !{i64 4772}
!61 = !{i64 4780}
!62 = !{i64 4790}
!63 = !{i64 4801}
!64 = !{i64 4816}
