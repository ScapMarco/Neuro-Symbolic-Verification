source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [31 x i8] c"Privileged operation performed\00"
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

define i32 @function_1080(i8* %nptr) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i32 %uid) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @seteuid(i32 %uid), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4623, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %rax.0.in.reg2mem = alloca i32, !insn.addr !25
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = call i32 @seteuid(i32 0), !insn.addr !27
  %2 = icmp sgt i32 %0, ptrtoint (i32* @global_var_3e8 to i32), !insn.addr !28
  store i32 %1, i32* %rax.0.in.reg2mem, !insn.addr !28
  br i1 %2, label %dec_label_pc_11ab, label %dec_label_pc_11c4, !insn.addr !28

dec_label_pc_11ab:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @seteuid(i32 0), !insn.addr !29
  %4 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !30
  store i32 %4, i32* %rax.0.in.reg2mem, !insn.addr !30
  br label %dec_label_pc_11c4, !insn.addr !30

dec_label_pc_11c4:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11ab
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !31

; uselistorder directives
  uselistorder i32* %rax.0.in.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_11c4, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c7:
  %0 = trunc i64 %arg1 to i32, !insn.addr !32
  %1 = call i32 @seteuid(i32 0), !insn.addr !33
  %2 = icmp sgt i32 %0, ptrtoint (i32* @global_var_3e8 to i32), !insn.addr !34
  br i1 %2, label %dec_label_pc_11e9, label %dec_label_pc_1202, !insn.addr !34

dec_label_pc_11e9:                                ; preds = %dec_label_pc_11c7
  %3 = call i32 @seteuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !35
  %4 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  br label %dec_label_pc_1202, !insn.addr !36

dec_label_pc_1202:                                ; preds = %dec_label_pc_11c7, %dec_label_pc_11e9
  %5 = call i32 @seteuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !37
  %6 = sext i32 %5 to i64, !insn.addr !37
  ret i64 %6, !insn.addr !38

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 ptrtoint (i32* @global_var_3e8 to i32), { 0, 1, 3, 2 }
  uselistorder i32 (i32)* @seteuid, { 4, 3, 2, 1, 0, 5 }
  uselistorder label %dec_label_pc_1202, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_120f:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !39
  %0 = trunc i64 %argc to i32, !insn.addr !40
  %1 = icmp slt i32 %0, 2, !insn.addr !41
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !41
  br i1 %1, label %dec_label_pc_1245, label %dec_label_pc_122f, !insn.addr !41

dec_label_pc_122f:                                ; preds = %dec_label_pc_120f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !42
  %3 = add i64 %2, 8, !insn.addr !43
  %4 = inttoptr i64 %3 to i64*, !insn.addr !44
  %5 = load i64, i64* %4, align 8, !insn.addr !44
  %6 = inttoptr i64 %5 to i8*, !insn.addr !45
  %7 = call i32 @atoi(i8* %6), !insn.addr !45
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1245, !insn.addr !46

dec_label_pc_1245:                                ; preds = %dec_label_pc_122f, %dec_label_pc_120f
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !47
  %9 = call i64 @function_good(i64 %stack_var_-12.0.reload), !insn.addr !48
  ret i64 0, !insn.addr !49

; uselistorder directives
  uselistorder i64 0, { 2, 0, 4, 5, 7, 3, 1, 8, 6 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !50

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @seteuid(i32) local_unnamed_addr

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
!27 = !{i64 4509}
!28 = !{i64 4521}
!29 = !{i64 4528}
!30 = !{i64 4543}
!31 = !{i64 4550}
!32 = !{i64 4563}
!33 = !{i64 4571}
!34 = !{i64 4583}
!35 = !{i64 4590}
!36 = !{i64 4605}
!37 = !{i64 4615}
!38 = !{i64 4622}
!39 = !{i64 4623}
!40 = !{i64 4635}
!41 = !{i64 4653}
!42 = !{i64 4655}
!43 = !{i64 4659}
!44 = !{i64 4663}
!45 = !{i64 4669}
!46 = !{i64 4674}
!47 = !{i64 4682}
!48 = !{i64 4692}
!49 = !{i64 4703}
!50 = !{i64 4716}
