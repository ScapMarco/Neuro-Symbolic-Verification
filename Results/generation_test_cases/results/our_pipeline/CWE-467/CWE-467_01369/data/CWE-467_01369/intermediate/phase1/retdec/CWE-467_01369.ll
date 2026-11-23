source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define i32* @function_1070(i32* %s1, i32* %s2, i32 %n) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32* @wmemcpy(i32* %s1, i32* %s2, i32 %n), !insn.addr !7
  ret i32* %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_1090(i32* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4707, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !27
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !27
  %3 = call i32* @wmemcpy(i32* nonnull %1, i32* %2, i32 8), !insn.addr !27
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %5 = icmp eq i64 %0, %4, !insn.addr !28
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !29
  br i1 %5, label %dec_label_pc_11e1, label %dec_label_pc_11dc, !insn.addr !29

dec_label_pc_11dc:                                ; preds = %dec_label_pc_1189
  call void @__stack_chk_fail(), !insn.addr !30
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !30
  br label %dec_label_pc_11e1, !insn.addr !30

dec_label_pc_11e1:                                ; preds = %dec_label_pc_11dc, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !31
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e3:
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !34
  %2 = call i32 @wcslen(i32* %1), !insn.addr !34
  %3 = icmp ult i32 %2, 100
  br i1 %3, label %dec_label_pc_1228, label %dec_label_pc_124c, !insn.addr !35

dec_label_pc_1228:                                ; preds = %dec_label_pc_11e3
  %4 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !36
  %5 = add i32 %2, 1, !insn.addr !36
  %6 = call i32* @wmemcpy(i32* nonnull %4, i32* %1, i32 %5), !insn.addr !36
  br label %dec_label_pc_124c, !insn.addr !36

dec_label_pc_124c:                                ; preds = %dec_label_pc_11e3, %dec_label_pc_1228
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %8 = icmp eq i64 %0, %7, !insn.addr !37
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %8, label %dec_label_pc_1261, label %dec_label_pc_125c, !insn.addr !38

dec_label_pc_125c:                                ; preds = %dec_label_pc_124c
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_1261, !insn.addr !39

dec_label_pc_1261:                                ; preds = %dec_label_pc_125c, %dec_label_pc_124c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40

; uselistorder directives
  uselistorder i32* (i32*, i32*, i32)* @wmemcpy, { 1, 0, 2 }
  uselistorder label %dec_label_pc_124c, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1263:
  %storemerge.reg2mem = alloca i64, !insn.addr !41
  %0 = trunc i64 %argc to i32, !insn.addr !42
  %1 = icmp sgt i32 %0, 1, !insn.addr !43
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !43
  br i1 %1, label %dec_label_pc_1283, label %dec_label_pc_12ae, !insn.addr !43

dec_label_pc_1283:                                ; preds = %dec_label_pc_1263
  %2 = ptrtoint i8** %argv to i64, !insn.addr !44
  %3 = add i64 %2, 8, !insn.addr !45
  %4 = inttoptr i64 %3 to i64*, !insn.addr !46
  %5 = load i64, i64* %4, align 8, !insn.addr !46
  %6 = call i64 @function_bad(i64 %5), !insn.addr !47
  %7 = load i64, i64* %4, align 8, !insn.addr !48
  %8 = call i64 @function_good(i64 %7), !insn.addr !49
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !50
  br label %dec_label_pc_12ae, !insn.addr !50

dec_label_pc_12ae:                                ; preds = %dec_label_pc_1263, %dec_label_pc_1283
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !51

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_12ae, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !52

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 6, 8, 3, 9, 4, 0, 10, 5 }
}

declare i32* @wmemcpy(i32*, i32*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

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
!26 = !{i64 4511}
!27 = !{i64 4551}
!28 = !{i64 4561}
!29 = !{i64 4570}
!30 = !{i64 4572}
!31 = !{i64 4578}
!32 = !{i64 4579}
!33 = !{i64 4601}
!34 = !{i64 4626}
!35 = !{i64 4646}
!36 = !{i64 4679}
!37 = !{i64 4689}
!38 = !{i64 4698}
!39 = !{i64 4700}
!40 = !{i64 4706}
!41 = !{i64 4707}
!42 = !{i64 4719}
!43 = !{i64 4730}
!44 = !{i64 4739}
!45 = !{i64 4743}
!46 = !{i64 4747}
!47 = !{i64 4753}
!48 = !{i64 4766}
!49 = !{i64 4772}
!50 = !{i64 4777}
!51 = !{i64 4783}
!52 = !{i64 4796}
