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

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64* @function_1090(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4811, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @ripemd160_final(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %0 = call i64* @memset(i64* %arg1, i32 66, i32 20), !insn.addr !25
  %1 = ptrtoint i64* %0 to i64, !insn.addr !25
  ret i64 %1, !insn.addr !26
}

define i64 @sha256(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11ba:
  %0 = call i64* @memset(i64* %arg1, i32 36, i32 32), !insn.addr !27
  %1 = ptrtoint i64* %0 to i64, !insn.addr !27
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11eb:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-54 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  store i64 6278066737626506568, i64* %stack_var_-54, align 8, !insn.addr !31
  %1 = bitcast i64* %stack_var_-54 to i8*, !insn.addr !32
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !32
  %3 = sext i32 %2 to i64, !insn.addr !32
  %4 = call i64 @ripemd160_final(i64* nonnull %stack_var_-40, i64* nonnull %stack_var_-54, i64 %3), !insn.addr !33
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %6 = icmp eq i64 %0, %5, !insn.addr !34
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %6, label %dec_label_pc_1259, label %dec_label_pc_1254, !insn.addr !35

dec_label_pc_1254:                                ; preds = %dec_label_pc_11eb
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_1259, !insn.addr !36

dec_label_pc_1259:                                ; preds = %dec_label_pc_1254, %dec_label_pc_11eb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_125b:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-70 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  store i64 6278066737626506568, i64* %stack_var_-70, align 8, !insn.addr !40
  %1 = bitcast i64* %stack_var_-70 to i8*, !insn.addr !41
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !41
  %3 = sext i32 %2 to i64, !insn.addr !41
  %4 = call i64 @sha256(i64* nonnull %stack_var_-56, i64* nonnull %stack_var_-70, i64 %3), !insn.addr !42
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %6 = icmp eq i64 %0, %5, !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %6, label %dec_label_pc_12c9, label %dec_label_pc_12c4, !insn.addr !44

dec_label_pc_12c4:                                ; preds = %dec_label_pc_125b
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_12c9, !insn.addr !45

dec_label_pc_12c9:                                ; preds = %dec_label_pc_12c4, %dec_label_pc_125b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12cb:
  %0 = call i64 @function_bad(), !insn.addr !47
  %1 = call i64 @function_good(), !insn.addr !48
  ret i64 0, !insn.addr !49

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !50

; uselistorder directives
  uselistorder i32 1, { 1, 6, 5, 2, 8, 7, 3, 0, 9, 4 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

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
!25 = !{i64 4530}
!26 = !{i64 4537}
!27 = !{i64 4579}
!28 = !{i64 4586}
!29 = !{i64 4587}
!30 = !{i64 4599}
!31 = !{i64 4624}
!32 = !{i64 4649}
!33 = !{i64 4671}
!34 = !{i64 4681}
!35 = !{i64 4690}
!36 = !{i64 4692}
!37 = !{i64 4698}
!38 = !{i64 4699}
!39 = !{i64 4711}
!40 = !{i64 4736}
!41 = !{i64 4761}
!42 = !{i64 4783}
!43 = !{i64 4793}
!44 = !{i64 4802}
!45 = !{i64 4804}
!46 = !{i64 4810}
!47 = !{i64 4824}
!48 = !{i64 4834}
!49 = !{i64 4845}
!50 = !{i64 4860}
