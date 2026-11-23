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
  %3 = call i32 @__libc_start_main(i64 4845, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @des_set_key_checked(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64, !insn.addr !25
  %1 = load i64, i64* %0
  %2 = trunc i64 %1 to i8
  %3 = icmp eq i8 %2, 0, !insn.addr !26
  %4 = icmp eq i1 %3, false, !insn.addr !27
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11a4, !insn.addr !27

dec_label_pc_11a4:                                ; preds = %dec_label_pc_1189
  %5 = ptrtoint i64* %arg1 to i64
  %6 = add i64 %5, 1, !insn.addr !28
  %7 = inttoptr i64 %6 to i8*, !insn.addr !29
  %8 = load i8, i8* %7, align 1, !insn.addr !29
  %9 = icmp eq i8 %8, 0, !insn.addr !30
  %10 = icmp eq i1 %9, false, !insn.addr !31
  br i1 %10, label %dec_label_pc_11d8, label %dec_label_pc_11b3, !insn.addr !31

dec_label_pc_11b3:                                ; preds = %dec_label_pc_11a4
  %11 = add i64 %5, 2, !insn.addr !32
  %12 = inttoptr i64 %11 to i8*, !insn.addr !33
  %13 = load i8, i8* %12, align 1, !insn.addr !33
  %14 = icmp eq i8 %13, 0, !insn.addr !34
  %15 = icmp eq i1 %14, false, !insn.addr !35
  br i1 %15, label %dec_label_pc_11d8, label %dec_label_pc_11c2, !insn.addr !35

dec_label_pc_11c2:                                ; preds = %dec_label_pc_11b3
  %16 = add i64 %5, 3, !insn.addr !36
  %17 = inttoptr i64 %16 to i8*, !insn.addr !37
  %18 = load i8, i8* %17, align 1, !insn.addr !37
  %19 = icmp eq i8 %18, 0, !insn.addr !38
  %20 = icmp eq i1 %19, false, !insn.addr !39
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !39
  br i1 %20, label %dec_label_pc_11d8, label %dec_label_pc_11dd, !insn.addr !39

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11c2, %dec_label_pc_11b3, %dec_label_pc_11a4, %dec_label_pc_1189
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !40
  br label %dec_label_pc_11dd, !insn.addr !40

dec_label_pc_11dd:                                ; preds = %dec_label_pc_11c2, %dec_label_pc_11d8
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !41

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_11dd, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11df:
  %0 = call i64* @memset(i64* %arg3, i32 66, i32 32), !insn.addr !42
  ret i64 0, !insn.addr !43
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1214:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-96 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 0, i64* %stack_var_-96, align 8, !insn.addr !46
  %1 = call i64 @des_set_key_checked(i64* nonnull %stack_var_-96, i64* nonnull %stack_var_-88), !insn.addr !47
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %3 = icmp eq i64 %0, %2, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %3, label %dec_label_pc_125f, label %dec_label_pc_125a, !insn.addr !49

dec_label_pc_125a:                                ; preds = %dec_label_pc_1214
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_125f, !insn.addr !50

dec_label_pc_125f:                                ; preds = %dec_label_pc_125a, %dec_label_pc_1214
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1261:
  %rax.0.reg2mem = alloca i64, !insn.addr !52
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !53
  store i64 8386094071696024948, i64* %stack_var_-88, align 8, !insn.addr !54
  %1 = bitcast i64* %stack_var_-88 to i8*, !insn.addr !55
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !55
  %3 = sext i32 %2 to i64, !insn.addr !55
  %4 = call i64 @sha256(i64* nonnull %stack_var_-88, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !56
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %6 = icmp eq i64 %0, %5, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %6, label %dec_label_pc_12eb, label %dec_label_pc_12e6, !insn.addr !58

dec_label_pc_12e6:                                ; preds = %dec_label_pc_1261
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_12eb, !insn.addr !59

dec_label_pc_12eb:                                ; preds = %dec_label_pc_12e6, %dec_label_pc_1261
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ed:
  %0 = call i64 @function_bad(), !insn.addr !61
  %1 = call i64 @function_good(), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64 0, { 4, 0, 1, 8, 5, 2, 9, 6, 3, 10, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1310:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 2, 8, 7, 3, 10, 9, 4, 5, 1, 0, 11, 6 }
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
!25 = !{i64 4489}
!26 = !{i64 4512}
!27 = !{i64 4514}
!28 = !{i64 4520}
!29 = !{i64 4524}
!30 = !{i64 4527}
!31 = !{i64 4529}
!32 = !{i64 4535}
!33 = !{i64 4539}
!34 = !{i64 4542}
!35 = !{i64 4544}
!36 = !{i64 4550}
!37 = !{i64 4554}
!38 = !{i64 4557}
!39 = !{i64 4559}
!40 = !{i64 4568}
!41 = !{i64 4574}
!42 = !{i64 4616}
!43 = !{i64 4627}
!44 = !{i64 4628}
!45 = !{i64 4640}
!46 = !{i64 4655}
!47 = !{i64 4677}
!48 = !{i64 4687}
!49 = !{i64 4696}
!50 = !{i64 4698}
!51 = !{i64 4704}
!52 = !{i64 4705}
!53 = !{i64 4717}
!54 = !{i64 4752}
!55 = !{i64 4795}
!56 = !{i64 4817}
!57 = !{i64 4827}
!58 = !{i64 4836}
!59 = !{i64 4838}
!60 = !{i64 4844}
!61 = !{i64 4858}
!62 = !{i64 4868}
!63 = !{i64 4879}
!64 = !{i64 4892}
