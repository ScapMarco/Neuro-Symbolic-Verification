source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [25 x i8] c"Converted character: %s\0A\00"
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

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i8* %s, i32 %wchar) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @wctomb(i8* %s, i32 %wchar), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4745, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %storemerge.reg2mem = alloca i64, !insn.addr !25
  %1 = load i64, i64* %0
  %stack_var_-26 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %3 = trunc i64 %1 to i32
  %4 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !27
  %5 = call i32 @wctomb(i8* nonnull %4, i32 %3), !insn.addr !27
  %6 = icmp eq i32 %5, -1, !insn.addr !28
  %7 = icmp eq i1 %6, false, !insn.addr !29
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !29
  br i1 %7, label %dec_label_pc_11cc, label %dec_label_pc_11ec, !insn.addr !29

dec_label_pc_11cc:                                ; preds = %dec_label_pc_1189
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !30
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !31
  br label %dec_label_pc_11ec, !insn.addr !31

dec_label_pc_11ec:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11cc
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %10 = icmp eq i64 %2, %9, !insn.addr !32
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %10, label %dec_label_pc_1200, label %dec_label_pc_11fb, !insn.addr !33

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ec
  call void @__stack_chk_fail(), !insn.addr !34
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1200, !insn.addr !34

dec_label_pc_1200:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ec
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_11ec, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1202:
  %0 = alloca i64
  %rax.1.reg2mem = alloca i64, !insn.addr !36
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %1 = load i64, i64* %0
  %stack_var_-26 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %3 = icmp eq i64 %arg1, 0, !insn.addr !38
  %4 = icmp eq i1 %3, false, !insn.addr !39
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %4, label %dec_label_pc_122f, label %dec_label_pc_1273, !insn.addr !39

dec_label_pc_122f:                                ; preds = %dec_label_pc_1202
  %5 = trunc i64 %1 to i32
  %6 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !40
  %7 = call i32 @wctomb(i8* nonnull %6, i32 %5), !insn.addr !40
  %8 = icmp eq i32 %7, -1, !insn.addr !41
  %9 = icmp eq i1 %8, false, !insn.addr !42
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !42
  br i1 %9, label %dec_label_pc_1253, label %dec_label_pc_1273, !insn.addr !42

dec_label_pc_1253:                                ; preds = %dec_label_pc_122f
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1273, !insn.addr !44

dec_label_pc_1273:                                ; preds = %dec_label_pc_122f, %dec_label_pc_1202, %dec_label_pc_1253
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %12 = icmp eq i64 %2, %11, !insn.addr !45
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !46
  br i1 %12, label %dec_label_pc_1287, label %dec_label_pc_1282, !insn.addr !46

dec_label_pc_1282:                                ; preds = %dec_label_pc_1273
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !47
  br label %dec_label_pc_1287, !insn.addr !47

dec_label_pc_1287:                                ; preds = %dec_label_pc_1282, %dec_label_pc_1273
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !48

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1273, { 2, 0, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1289:
  %storemerge.reg2mem = alloca i64, !insn.addr !49
  %0 = trunc i64 %argc to i32, !insn.addr !50
  %1 = icmp sgt i32 %0, 1, !insn.addr !51
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !51
  br i1 %1, label %dec_label_pc_12a9, label %dec_label_pc_12d2, !insn.addr !51

dec_label_pc_12a9:                                ; preds = %dec_label_pc_1289
  %2 = ptrtoint i8** %argv to i64, !insn.addr !52
  %3 = add i64 %2, 8, !insn.addr !53
  %4 = inttoptr i64 %3 to i64*, !insn.addr !53
  %5 = load i64, i64* %4, align 8, !insn.addr !53
  %6 = call i64 @function_bad(i64 %5), !insn.addr !54
  %7 = call i64 @function_good(i64 %5), !insn.addr !55
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !56
  br label %dec_label_pc_12d2, !insn.addr !56

dec_label_pc_12d2:                                ; preds = %dec_label_pc_1289, %dec_label_pc_12a9
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !57

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 8, 2, 5, 6, 9, 4, 3, 10, 7 }
  uselistorder label %dec_label_pc_12d2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !58

; uselistorder directives
  uselistorder i32 1, { 3, 10, 4, 11, 6, 5, 2, 12, 8, 7, 1, 0, 13, 9 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @wctomb(i8*, i32) local_unnamed_addr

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
!26 = !{i64 4505}
!27 = !{i64 4535}
!28 = !{i64 4543}
!29 = !{i64 4547}
!30 = !{i64 4578}
!31 = !{i64 4583}
!32 = !{i64 4592}
!33 = !{i64 4601}
!34 = !{i64 4603}
!35 = !{i64 4609}
!36 = !{i64 4610}
!37 = !{i64 4626}
!38 = !{i64 4641}
!39 = !{i64 4646}
!40 = !{i64 4670}
!41 = !{i64 4678}
!42 = !{i64 4682}
!43 = !{i64 4713}
!44 = !{i64 4718}
!45 = !{i64 4727}
!46 = !{i64 4736}
!47 = !{i64 4738}
!48 = !{i64 4744}
!49 = !{i64 4745}
!50 = !{i64 4757}
!51 = !{i64 4768}
!52 = !{i64 4777}
!53 = !{i64 4781}
!54 = !{i64 4796}
!55 = !{i64 4808}
!56 = !{i64 4813}
!57 = !{i64 4819}
!58 = !{i64 4832}
