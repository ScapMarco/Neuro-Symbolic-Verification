source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_3e8 = global i64 0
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

define void @function_1040(i64* %d) local_unnamed_addr {
dec_label_pc_1040:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1050(i8* %nptr) local_unnamed_addr {
dec_label_pc_1050:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1060:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !8
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !8
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !8
  %3 = call i32 @__libc_start_main(i64 4565, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
  %4 = call i64 @__asm_hlt(), !insn.addr !9
  unreachable, !insn.addr !9
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1090:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !10
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10c0:
  ret i64 0, !insn.addr !11
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1100:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !12
  %3 = icmp eq i8 %2, 0, !insn.addr !12
  %4 = icmp eq i1 %3, false, !insn.addr !13
  br i1 %4, label %dec_label_pc_1138, label %dec_label_pc_110d, !insn.addr !13

dec_label_pc_110d:                                ; preds = %dec_label_pc_1100
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !14
  %6 = icmp eq i64 %5, 0, !insn.addr !14
  br i1 %6, label %dec_label_pc_1127, label %dec_label_pc_111b, !insn.addr !15

dec_label_pc_111b:                                ; preds = %dec_label_pc_110d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !16
  %8 = inttoptr i64 %7 to i64*, !insn.addr !17
  call void @__cxa_finalize(i64* %8), !insn.addr !17
  br label %dec_label_pc_1127, !insn.addr !17

dec_label_pc_1127:                                ; preds = %dec_label_pc_111b, %dec_label_pc_110d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !18
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  ret i64 %9, !insn.addr !20

dec_label_pc_1138:                                ; preds = %dec_label_pc_1100
  ret i64 %1, !insn.addr !21
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64 @register_tm_clones(), !insn.addr !22
  ret i64 %0, !insn.addr !22
}

define i64 @seteuid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1149:
  ret i64 0, !insn.addr !23
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_115b:
  %storemerge.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = call i64 @seteuid(i64 0), !insn.addr !26
  %2 = icmp slt i32 %0, 101, !insn.addr !27
  br i1 %2, label %dec_label_pc_1186, label %dec_label_pc_117a, !insn.addr !27

dec_label_pc_117a:                                ; preds = %dec_label_pc_115b
  %3 = call i64 @seteuid(i64 0), !insn.addr !28
  store i64 %3, i64* %storemerge.reg2mem, !insn.addr !29
  br label %dec_label_pc_1190, !insn.addr !29

dec_label_pc_1186:                                ; preds = %dec_label_pc_115b
  %4 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !30
  store i64 %4, i64* %storemerge.reg2mem, !insn.addr !30
  br label %dec_label_pc_1190, !insn.addr !30

dec_label_pc_1190:                                ; preds = %dec_label_pc_1186, %dec_label_pc_117a
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !31

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1193:
  %storemerge.reg2mem = alloca i64, !insn.addr !32
  %0 = trunc i64 %arg1 to i32, !insn.addr !33
  %1 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !34
  %2 = icmp slt i32 %0, 101, !insn.addr !35
  br i1 %2, label %dec_label_pc_11c8, label %dec_label_pc_11b2, !insn.addr !35

dec_label_pc_11b2:                                ; preds = %dec_label_pc_1193
  %3 = call i64 @seteuid(i64 0), !insn.addr !36
  %4 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !37
  store i64 %4, i64* %storemerge.reg2mem, !insn.addr !38
  br label %dec_label_pc_11d2, !insn.addr !38

dec_label_pc_11c8:                                ; preds = %dec_label_pc_1193
  %5 = call i64 @seteuid(i64 ptrtoint (i64* @global_var_3e8 to i64)), !insn.addr !39
  store i64 %5, i64* %storemerge.reg2mem, !insn.addr !39
  br label %dec_label_pc_11d2, !insn.addr !39

dec_label_pc_11d2:                                ; preds = %dec_label_pc_11c8, %dec_label_pc_11b2
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !40

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 (i64)* @seteuid, { 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11d5:
  %stack_var_-12.0.reg2mem = alloca i64, !insn.addr !41
  %0 = trunc i64 %argc to i32, !insn.addr !42
  %1 = icmp slt i32 %0, 2, !insn.addr !43
  store i64 0, i64* %stack_var_-12.0.reg2mem, !insn.addr !43
  br i1 %1, label %dec_label_pc_120b, label %dec_label_pc_11f5, !insn.addr !43

dec_label_pc_11f5:                                ; preds = %dec_label_pc_11d5
  %2 = ptrtoint i8** %argv to i64, !insn.addr !44
  %3 = add i64 %2, 8, !insn.addr !45
  %4 = inttoptr i64 %3 to i64*, !insn.addr !46
  %5 = load i64, i64* %4, align 8, !insn.addr !46
  %6 = inttoptr i64 %5 to i8*, !insn.addr !47
  %7 = call i32 @atoi(i8* %6), !insn.addr !47
  %phitmp = zext i32 %7 to i64
  store i64 %phitmp, i64* %stack_var_-12.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_120b, !insn.addr !48

dec_label_pc_120b:                                ; preds = %dec_label_pc_11f5, %dec_label_pc_11d5
  %stack_var_-12.0.reload = load i64, i64* %stack_var_-12.0.reg2mem
  %8 = call i64 @function_bad(i64 %stack_var_-12.0.reload), !insn.addr !49
  %9 = call i64 @function_good(i64 50), !insn.addr !50
  ret i64 0, !insn.addr !51

; uselistorder directives
  uselistorder i64 0, { 2, 0, 5, 6, 7, 3, 10, 4, 1, 11, 8, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1228:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !52

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 4, 0, 6, 5 }
}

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
!6 = !{i64 4164}
!7 = !{i64 4180}
!8 = !{i64 4223}
!9 = !{i64 4229}
!10 = !{i64 4280}
!11 = !{i64 4344}
!12 = !{i64 4356}
!13 = !{i64 4363}
!14 = !{i64 4366}
!15 = !{i64 4377}
!16 = !{i64 4379}
!17 = !{i64 4386}
!18 = !{i64 4391}
!19 = !{i64 4396}
!20 = !{i64 4404}
!21 = !{i64 4408}
!22 = !{i64 4420}
!23 = !{i64 4442}
!24 = !{i64 4443}
!25 = !{i64 4455}
!26 = !{i64 4463}
!27 = !{i64 4472}
!28 = !{i64 4479}
!29 = !{i64 4484}
!30 = !{i64 4491}
!31 = !{i64 4498}
!32 = !{i64 4499}
!33 = !{i64 4511}
!34 = !{i64 4519}
!35 = !{i64 4528}
!36 = !{i64 4535}
!37 = !{i64 4545}
!38 = !{i64 4550}
!39 = !{i64 4557}
!40 = !{i64 4564}
!41 = !{i64 4565}
!42 = !{i64 4577}
!43 = !{i64 4595}
!44 = !{i64 4597}
!45 = !{i64 4601}
!46 = !{i64 4605}
!47 = !{i64 4611}
!48 = !{i64 4616}
!49 = !{i64 4624}
!50 = !{i64 4634}
!51 = !{i64 4645}
!52 = !{i64 4660}
