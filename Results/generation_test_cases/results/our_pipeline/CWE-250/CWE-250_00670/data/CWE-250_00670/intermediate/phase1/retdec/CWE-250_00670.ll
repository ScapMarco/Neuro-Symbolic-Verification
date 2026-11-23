source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [31 x i8] c"setresuid called with uid: %d\0A\00"
@global_var_3e8 = global i64 0
@global_var_2028 = constant [31 x i8] c"Privileged operation performed\00"
@global_var_2047 = constant [21 x i8] c"Privileges escalated\00"
@global_var_205c = constant [22 x i8] c"Processing input: %s\0A\00"
@global_var_2072 = constant [11 x i8] c"test_input\00"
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

define i32 @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @getuid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4803, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @setresuid(i64* %arg1, i64* %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %0 = ptrtoint i64* %arg1 to i64
  %1 = trunc i64 %0 to i32, !insn.addr !26
  %2 = icmp eq i32 %1, 0, !insn.addr !27
  br i1 %2, label %dec_label_pc_11bd, label %dec_label_pc_11a4, !insn.addr !28

dec_label_pc_11a4:                                ; preds = %dec_label_pc_1189
  %3 = and i64 %0, 4294967295, !insn.addr !29
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0), i64 %3), !insn.addr !30
  %5 = sext i32 %4 to i64, !insn.addr !30
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !30
  br label %dec_label_pc_11bd, !insn.addr !30

dec_label_pc_11bd:                                ; preds = %dec_label_pc_11a4, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !31
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c0:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !32
  %0 = call i32 @getuid(), !insn.addr !33
  %1 = icmp eq i32 %0, 0, !insn.addr !34
  %2 = icmp eq i1 %1, false, !insn.addr !35
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !35
  br i1 %2, label %dec_label_pc_1246, label %dec_label_pc_11de, !insn.addr !35

dec_label_pc_11de:                                ; preds = %dec_label_pc_11c0
  %3 = call i64 @setresuid(i64* nonnull @global_var_3e8, i64* nonnull @global_var_3e8, i64* nonnull @global_var_3e8), !insn.addr !36
  %4 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !37
  %5 = call i64 @setresuid(i64* null, i64* null, i64* null), !insn.addr !38
  %6 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2047, i64 0, i64 0)), !insn.addr !39
  %7 = icmp eq i64 %arg1, 0, !insn.addr !40
  store i32 %6, i32* %rax.0.in.reg2mem, !insn.addr !41
  br i1 %7, label %dec_label_pc_1246, label %dec_label_pc_122b, !insn.addr !41

dec_label_pc_122b:                                ; preds = %dec_label_pc_11de
  %8 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_205c, i64 0, i64 0), i8* %8), !insn.addr !42
  store i32 %9, i32* %rax.0.in.reg2mem, !insn.addr !42
  br label %dec_label_pc_1246, !insn.addr !42

dec_label_pc_1246:                                ; preds = %dec_label_pc_122b, %dec_label_pc_11de, %dec_label_pc_11c0
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !43

; uselistorder directives
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %0 = call i32 @getuid(), !insn.addr !45
  %1 = sext i32 %0 to i64, !insn.addr !45
  %2 = icmp eq i32 %0, 0, !insn.addr !46
  %3 = icmp eq i1 %2, false, !insn.addr !47
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %3, label %dec_label_pc_12c0, label %dec_label_pc_1267, !insn.addr !47

dec_label_pc_1267:                                ; preds = %dec_label_pc_1249
  %4 = call i64 @setresuid(i64* nonnull @global_var_3e8, i64* nonnull @global_var_3e8, i64* nonnull @global_var_3e8), !insn.addr !48
  %5 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !49
  %6 = call i64 @setresuid(i64* nonnull @global_var_3e8, i64* nonnull @global_var_3e8, i64* nonnull @global_var_3e8), !insn.addr !50
  %7 = icmp eq i64 %arg1, 0, !insn.addr !51
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %7, label %dec_label_pc_12c0, label %dec_label_pc_12a5, !insn.addr !52

dec_label_pc_12a5:                                ; preds = %dec_label_pc_1267
  %8 = inttoptr i64 %arg1 to i8*, !insn.addr !53
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_205c, i64 0, i64 0), i8* %8), !insn.addr !53
  %10 = sext i32 %9 to i64, !insn.addr !53
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_12c0, !insn.addr !53

dec_label_pc_12c0:                                ; preds = %dec_label_pc_12a5, %dec_label_pc_1267, %dec_label_pc_1249
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 (i64*, i64*, i64*)* @setresuid, { 3, 2, 1, 0 }
  uselistorder i32 ()* @getuid, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c3:
  %storemerge.reg2mem = alloca i64, !insn.addr !55
  %0 = trunc i64 %argc to i32, !insn.addr !56
  %1 = icmp slt i32 %0, 2, !insn.addr !57
  store i64 ptrtoint ([11 x i8]* @global_var_2072 to i64), i64* %storemerge.reg2mem, !insn.addr !57
  br i1 %1, label %dec_label_pc_12ed, label %dec_label_pc_12dc, !insn.addr !57

dec_label_pc_12dc:                                ; preds = %dec_label_pc_12c3
  %2 = ptrtoint i8** %argv to i64, !insn.addr !58
  %3 = add i64 %2, 8, !insn.addr !59
  %4 = inttoptr i64 %3 to i64*, !insn.addr !59
  %5 = load i64, i64* %4, align 8, !insn.addr !59
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !60
  br label %dec_label_pc_12ed, !insn.addr !60

dec_label_pc_12ed:                                ; preds = %dec_label_pc_12c3, %dec_label_pc_12dc
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %6 = call i64 @function_bad(i64 %storemerge.reload), !insn.addr !61
  %7 = call i64 @function_good(i64 %storemerge.reload), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 1, 13, 3, 4, 14, 5, 6, 7, 8, 9, 10, 15, 2, 0, 16, 11, 12 }
  uselistorder label %dec_label_pc_12ed, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1310:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 4, 5, 0, 7, 6 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!27 = !{i64 4510}
!28 = !{i64 4514}
!29 = !{i64 4519}
!30 = !{i64 4536}
!31 = !{i64 4543}
!32 = !{i64 4544}
!33 = !{i64 4560}
!34 = !{i64 4568}
!35 = !{i64 4572}
!36 = !{i64 4589}
!37 = !{i64 4604}
!38 = !{i64 4624}
!39 = !{i64 4639}
!40 = !{i64 4644}
!41 = !{i64 4649}
!42 = !{i64 4673}
!43 = !{i64 4680}
!44 = !{i64 4681}
!45 = !{i64 4697}
!46 = !{i64 4705}
!47 = !{i64 4709}
!48 = !{i64 4726}
!49 = !{i64 4741}
!50 = !{i64 4761}
!51 = !{i64 4766}
!52 = !{i64 4771}
!53 = !{i64 4795}
!54 = !{i64 4802}
!55 = !{i64 4803}
!56 = !{i64 4815}
!57 = !{i64 4826}
!58 = !{i64 4828}
!59 = !{i64 4832}
!60 = !{i64 4836}
!61 = !{i64 4856}
!62 = !{i64 4868}
!63 = !{i64 4879}
!64 = !{i64 4892}
