source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [9 x i8] c"You win!\00"
@global_var_200d = constant [10 x i8] c"You lose.\00"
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

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4489, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %indvars.iv4.reg2mem = alloca i64, !insn.addr !25
  %0 = call i64* @malloc(i32 80), !insn.addr !26
  %1 = ptrtoint i64* %0 to i64, !insn.addr !26
  store i64 0, i64* %indvars.iv4.reg2mem
  br label %dec_label_pc_11c3

dec_label_pc_11c3:                                ; preds = %dec_label_pc_11c3, %dec_label_pc_1189
  %indvars.iv4.reload = load i64, i64* %indvars.iv4.reg2mem
  %2 = mul i64 %indvars.iv4.reload, 8, !insn.addr !27
  %3 = add i64 %2, %1, !insn.addr !28
  %4 = call i64* @malloc(i32 20), !insn.addr !29
  %5 = ptrtoint i64* %4 to i64, !insn.addr !29
  %6 = inttoptr i64 %3 to i64*, !insn.addr !30
  store i64 %5, i64* %6, align 8, !insn.addr !30
  %indvars.iv.next5 = add nuw nsw i64 %indvars.iv4.reload, 1
  %exitcond6 = icmp eq i64 %indvars.iv.next5, 10
  store i64 %indvars.iv.next5, i64* %indvars.iv4.reg2mem, !insn.addr !31
  br i1 %exitcond6, label %dec_label_pc_11ef, label %dec_label_pc_11c3, !insn.addr !31

dec_label_pc_11ef:                                ; preds = %dec_label_pc_11c3
  %7 = call i64 @deal_cards(i64 %1, i64 0), !insn.addr !32
  %8 = call i64 @show_cards(i64 %1, i64 0), !insn.addr !33
  %9 = call i64 @check_royal_flush(i64 %1), !insn.addr !34
  %10 = trunc i64 %9 to i32, !insn.addr !35
  %11 = icmp eq i32 %10, 0, !insn.addr !35
  br i1 %11, label %dec_label_pc_123f, label %dec_label_pc_122e, !insn.addr !36

dec_label_pc_122e:                                ; preds = %dec_label_pc_11ef
  %12 = call i32 @puts(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !37
  br label %dec_label_pc_124e, !insn.addr !38

dec_label_pc_123f:                                ; preds = %dec_label_pc_11ef
  %13 = call i32 @puts(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_200d, i64 0, i64 0)), !insn.addr !39
  br label %dec_label_pc_124e, !insn.addr !39

dec_label_pc_124e:                                ; preds = %dec_label_pc_123f, %dec_label_pc_122e
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1257

dec_label_pc_1257:                                ; preds = %dec_label_pc_1257, %dec_label_pc_124e
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %14 = mul i64 %indvars.iv.reload, 8, !insn.addr !40
  %15 = add i64 %14, %1, !insn.addr !41
  %16 = inttoptr i64 %15 to i64*, !insn.addr !42
  %17 = load i64, i64* %16, align 8, !insn.addr !42
  %18 = inttoptr i64 %17 to i64*, !insn.addr !43
  call void @free(i64* %18), !insn.addr !43
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !44
  br i1 %exitcond, label %dec_label_pc_1280, label %dec_label_pc_1257, !insn.addr !44

dec_label_pc_1280:                                ; preds = %dec_label_pc_1257
  call void @free(i64* %0), !insn.addr !45
  ret i64 0, !insn.addr !46

; uselistorder directives
  uselistorder i64 %1, { 0, 4, 3, 2, 1 }
  uselistorder i64* %indvars.iv4.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 10, { 1, 0 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i64 0, { 3, 0, 7, 8, 9, 10, 6, 5, 1, 12, 4, 2, 13, 11 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @deal_cards(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1297:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !47
}

define i64 @show_cards(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !48
}

define i64 @check_royal_flush(i64 %arg1) local_unnamed_addr {
dec_label_pc_12bb:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !49
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12cc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !50

; uselistorder directives
  uselistorder i32 1, { 4, 3, 2, 1, 6, 5, 0, 8, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!26 = !{i64 4529}
!27 = !{i64 4552}
!28 = !{i64 4564}
!29 = !{i64 4573}
!30 = !{i64 4578}
!31 = !{i64 4589}
!32 = !{i64 4603}
!33 = !{i64 4620}
!34 = !{i64 4632}
!35 = !{i64 4637}
!36 = !{i64 4652}
!37 = !{i64 4664}
!38 = !{i64 4669}
!39 = !{i64 4681}
!40 = !{i64 4700}
!41 = !{i64 4712}
!42 = !{i64 4715}
!43 = !{i64 4721}
!44 = !{i64 4734}
!45 = !{i64 4743}
!46 = !{i64 4758}
!47 = !{i64 4776}
!48 = !{i64 4794}
!49 = !{i64 4809}
!50 = !{i64 4824}
