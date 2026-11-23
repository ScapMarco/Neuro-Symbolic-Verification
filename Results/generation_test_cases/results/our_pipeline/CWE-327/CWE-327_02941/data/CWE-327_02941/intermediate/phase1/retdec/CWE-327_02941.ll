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

define void @function_1040(i64* %d) local_unnamed_addr {
dec_label_pc_1040:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1050() local_unnamed_addr {
dec_label_pc_1050:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1060:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !8
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !8
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !8
  %3 = call i32 @__libc_start_main(i64 4817, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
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

define i64 @md5_transform(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1149:
  %0 = ptrtoint i64* %arg2 to i64
  %1 = bitcast i64* %arg2 to i32*, !insn.addr !23
  store i32 305419896, i32* %1, align 4, !insn.addr !23
  %2 = add i64 %0, 4, !insn.addr !24
  %3 = inttoptr i64 %2 to i32*, !insn.addr !25
  store i32 -1698898192, i32* %3, align 4, !insn.addr !25
  %4 = add i64 %0, 8, !insn.addr !26
  %5 = inttoptr i64 %4 to i32*, !insn.addr !27
  store i32 -2023406815, i32* %5, align 4, !insn.addr !27
  %6 = add i64 %0, 12, !insn.addr !28
  %7 = inttoptr i64 %6 to i32*, !insn.addr !29
  store i32 267242409, i32* %7, align 4, !insn.addr !29
  ret i64 %6, !insn.addr !30

; uselistorder directives
  uselistorder i64 %6, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1190:
  %0 = ptrtoint i64* %arg2 to i64
  %1 = bitcast i64* %arg2 to i32*, !insn.addr !31
  store i32 627542443, i32* %1, align 4, !insn.addr !31
  %2 = add i64 %0, 4, !insn.addr !32
  %3 = inttoptr i64 %2 to i32*, !insn.addr !33
  store i32 878082192, i32* %3, align 4, !insn.addr !33
  %4 = add i64 %0, 8, !insn.addr !34
  %5 = inttoptr i64 %4 to i32*, !insn.addr !35
  store i32 1164413185, i32* %5, align 4, !insn.addr !35
  %6 = add i64 %0, 12, !insn.addr !36
  %7 = inttoptr i64 %6 to i32*, !insn.addr !37
  store i32 1450741778, i32* %7, align 4, !insn.addr !37
  %8 = add i64 %0, 16, !insn.addr !38
  %9 = inttoptr i64 %8 to i32*, !insn.addr !39
  store i32 1737031971, i32* %9, align 4, !insn.addr !39
  %10 = add i64 %0, 20, !insn.addr !40
  %11 = inttoptr i64 %10 to i32*, !insn.addr !41
  store i32 2022707764, i32* %11, align 4, !insn.addr !41
  %12 = add i64 %0, 24, !insn.addr !42
  %13 = inttoptr i64 %12 to i32*, !insn.addr !43
  store i32 -1996414139, i32* %13, align 4, !insn.addr !43
  %14 = add i64 %0, 28, !insn.addr !44
  %15 = inttoptr i64 %14 to i32*, !insn.addr !45
  store i32 -1877855146, i32* %15, align 4, !insn.addr !45
  ret i64 %14, !insn.addr !46

; uselistorder directives
  uselistorder i64 %14, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_120f:
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-30 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !48
  store i64 6278066737626506568, i64* %stack_var_-30, align 8, !insn.addr !49
  %1 = call i64 @md5_transform(i64* nonnull %stack_var_-30, i64* nonnull %stack_var_-56), !insn.addr !50
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %3 = icmp eq i64 %0, %2, !insn.addr !51
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %3, label %dec_label_pc_126e, label %dec_label_pc_1269, !insn.addr !52

dec_label_pc_1269:                                ; preds = %dec_label_pc_120f
  call void @__stack_chk_fail(), !insn.addr !53
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_126e, !insn.addr !53

dec_label_pc_126e:                                ; preds = %dec_label_pc_1269, %dec_label_pc_120f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1270:
  %rax.0.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-30 = alloca i64, align 8
  %stack_var_-72 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !56
  store i64 6278066737626506568, i64* %stack_var_-30, align 8, !insn.addr !57
  %1 = call i64 @sha256(i64* nonnull %stack_var_-30, i64* nonnull %stack_var_-72), !insn.addr !58
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %3 = icmp eq i64 %0, %2, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %3, label %dec_label_pc_12cf, label %dec_label_pc_12ca, !insn.addr !60

dec_label_pc_12ca:                                ; preds = %dec_label_pc_1270
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_12cf, !insn.addr !61

dec_label_pc_12cf:                                ; preds = %dec_label_pc_12ca, %dec_label_pc_1270
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12d1:
  %0 = call i64 @function_bad(), !insn.addr !63
  %1 = call i64 @function_good(), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 6, 5, 2, 8, 7, 3, 0, 9, 4 }
}

declare void @__stack_chk_fail() local_unnamed_addr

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
!23 = !{i64 4445}
!24 = !{i64 4455}
!25 = !{i64 4459}
!26 = !{i64 4469}
!27 = !{i64 4473}
!28 = !{i64 4483}
!29 = !{i64 4487}
!30 = !{i64 4495}
!31 = !{i64 4516}
!32 = !{i64 4526}
!33 = !{i64 4530}
!34 = !{i64 4540}
!35 = !{i64 4544}
!36 = !{i64 4554}
!37 = !{i64 4558}
!38 = !{i64 4568}
!39 = !{i64 4572}
!40 = !{i64 4582}
!41 = !{i64 4586}
!42 = !{i64 4596}
!43 = !{i64 4600}
!44 = !{i64 4610}
!45 = !{i64 4614}
!46 = !{i64 4622}
!47 = !{i64 4623}
!48 = !{i64 4635}
!49 = !{i64 4660}
!50 = !{i64 4692}
!51 = !{i64 4702}
!52 = !{i64 4711}
!53 = !{i64 4713}
!54 = !{i64 4719}
!55 = !{i64 4720}
!56 = !{i64 4732}
!57 = !{i64 4757}
!58 = !{i64 4789}
!59 = !{i64 4799}
!60 = !{i64 4808}
!61 = !{i64 4810}
!62 = !{i64 4816}
!63 = !{i64 4830}
!64 = !{i64 4840}
!65 = !{i64 4851}
!66 = !{i64 4864}
