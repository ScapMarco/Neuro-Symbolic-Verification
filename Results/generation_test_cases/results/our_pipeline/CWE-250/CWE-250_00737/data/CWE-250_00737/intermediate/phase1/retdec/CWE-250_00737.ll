source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1060(i8* %nptr) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1070(i32 %uid) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @seteuid(i32 %uid), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4589, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1169:
  %0 = trunc i64 %arg1 to i32, !insn.addr !24
  %1 = call i32 @seteuid(i32 0), !insn.addr !25
  %2 = icmp slt i32 %0, 101, !insn.addr !26
  br i1 %2, label %dec_label_pc_1194, label %dec_label_pc_1188, !insn.addr !26

dec_label_pc_1188:                                ; preds = %dec_label_pc_1169
  %3 = call i32 @seteuid(i32 0), !insn.addr !27
  br label %dec_label_pc_119e, !insn.addr !28

dec_label_pc_1194:                                ; preds = %dec_label_pc_1169
  %4 = call i32 @seteuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !29
  br label %dec_label_pc_119e, !insn.addr !29

dec_label_pc_119e:                                ; preds = %dec_label_pc_1194, %dec_label_pc_1188
  %5 = call i32 @seteuid(i32 0), !insn.addr !30
  %6 = sext i32 %5 to i64, !insn.addr !30
  ret i64 %6, !insn.addr !31
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11ab:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !32
  %0 = trunc i64 %arg1 to i32, !insn.addr !33
  %1 = call i32 @seteuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !34
  %2 = icmp slt i32 %0, 101, !insn.addr !35
  br i1 %2, label %dec_label_pc_11e0, label %dec_label_pc_11ca, !insn.addr !35

dec_label_pc_11ca:                                ; preds = %dec_label_pc_11ab
  %3 = call i32 @seteuid(i32 0), !insn.addr !36
  %4 = call i32 @seteuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !37
  store i32 %4, i32* %storemerge.in.reg2mem, !insn.addr !38
  br label %dec_label_pc_11ea, !insn.addr !38

dec_label_pc_11e0:                                ; preds = %dec_label_pc_11ab
  %5 = call i32 @seteuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !39
  store i32 %5, i32* %storemerge.in.reg2mem, !insn.addr !39
  br label %dec_label_pc_11ea, !insn.addr !39

dec_label_pc_11ea:                                ; preds = %dec_label_pc_11e0, %dec_label_pc_11ca
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !40

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i32)* @seteuid, { 7, 6, 5, 4, 3, 2, 1, 0, 8 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11ed:
  %storemerge.reg2mem = alloca i64, !insn.addr !41
  %0 = trunc i64 %argc to i32, !insn.addr !42
  %1 = icmp eq i32 %0, 2, !insn.addr !43
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !44
  br i1 %1, label %dec_label_pc_120d, label %dec_label_pc_123c, !insn.addr !44

dec_label_pc_120d:                                ; preds = %dec_label_pc_11ed
  %2 = ptrtoint i8** %argv to i64, !insn.addr !45
  %3 = add i64 %2, 8, !insn.addr !46
  %4 = inttoptr i64 %3 to i64*, !insn.addr !47
  %5 = load i64, i64* %4, align 8, !insn.addr !47
  %6 = inttoptr i64 %5 to i8*, !insn.addr !48
  %7 = call i32 @atoi(i8* %6), !insn.addr !48
  %8 = zext i32 %7 to i64, !insn.addr !49
  %9 = call i64 @function_bad(i64 %8), !insn.addr !50
  %10 = call i64 @function_good(i64 %8), !insn.addr !51
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !52
  br label %dec_label_pc_123c, !insn.addr !52

dec_label_pc_123c:                                ; preds = %dec_label_pc_11ed, %dec_label_pc_120d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !53

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 2, 1, 5, 3 }
  uselistorder label %dec_label_pc_123c, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !54

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4469}
!25 = !{i64 4477}
!26 = !{i64 4486}
!27 = !{i64 4493}
!28 = !{i64 4498}
!29 = !{i64 4505}
!30 = !{i64 4515}
!31 = !{i64 4522}
!32 = !{i64 4523}
!33 = !{i64 4535}
!34 = !{i64 4543}
!35 = !{i64 4552}
!36 = !{i64 4559}
!37 = !{i64 4569}
!38 = !{i64 4574}
!39 = !{i64 4581}
!40 = !{i64 4588}
!41 = !{i64 4589}
!42 = !{i64 4601}
!43 = !{i64 4608}
!44 = !{i64 4612}
!45 = !{i64 4621}
!46 = !{i64 4625}
!47 = !{i64 4629}
!48 = !{i64 4635}
!49 = !{i64 4646}
!50 = !{i64 4648}
!51 = !{i64 4658}
!52 = !{i64 4663}
!53 = !{i64 4669}
!54 = !{i64 4684}
