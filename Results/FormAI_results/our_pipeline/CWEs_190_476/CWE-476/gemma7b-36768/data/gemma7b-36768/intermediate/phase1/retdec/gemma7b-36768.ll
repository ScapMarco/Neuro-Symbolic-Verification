source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = external global i32
@global_var_400 = global i32 0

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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1080(i64* %ptr) local_unnamed_addr {
dec_label_pc_1080:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64* @function_10a0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4879, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @parseJson(i64* %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %stack_var_-40.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-40.11.reg2mem = alloca i64, !insn.addr !26
  %storemerge3.reg2mem = alloca i32, !insn.addr !26
  %.reg2mem4 = alloca i64, !insn.addr !26
  %.reg2mem = alloca i8, !insn.addr !26
  %0 = call i64* @malloc(i32 24), !insn.addr !27
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !28
  %2 = load i8, i8* %1, align 1, !insn.addr !28
  %3 = icmp eq i8 %2, 0, !insn.addr !29
  %4 = icmp eq i1 %3, false, !insn.addr !30
  br i1 %4, label %dec_label_pc_11eb.lr.ph, label %dec_label_pc_1300, !insn.addr !30

dec_label_pc_11eb.lr.ph:                          ; preds = %dec_label_pc_11a9
  %5 = ptrtoint i64* %arg1 to i64
  %6 = ptrtoint i64* %0 to i64, !insn.addr !27
  store i8 %2, i8* %.reg2mem
  store i64 0, i64* %.reg2mem4
  store i32 0, i32* %storemerge3.reg2mem
  store i64 %6, i64* %stack_var_-40.11.reg2mem
  br label %dec_label_pc_11eb

dec_label_pc_11eb:                                ; preds = %dec_label_pc_11eb.lr.ph, %dec_label_pc_12e4
  %stack_var_-40.11.reload = load i64, i64* %stack_var_-40.11.reg2mem
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload5 = load i64, i64* %.reg2mem4
  %.reload = load i8, i8* %.reg2mem
  switch i8 %.reload, label %dec_label_pc_1213 [
    i8 44, label %dec_label_pc_122b
    i8 58, label %dec_label_pc_122b
  ]

dec_label_pc_1213:                                ; preds = %dec_label_pc_11eb
  %7 = icmp eq i8 %.reload, 125, !insn.addr !31
  %8 = icmp eq i1 %7, false, !insn.addr !32
  store i64 %stack_var_-40.11.reload, i64* %stack_var_-40.0.reg2mem, !insn.addr !32
  br i1 %8, label %dec_label_pc_12e4, label %dec_label_pc_122b, !insn.addr !32

dec_label_pc_122b:                                ; preds = %dec_label_pc_11eb, %dec_label_pc_11eb, %dec_label_pc_1213
  %9 = call i64* @malloc(i32 24), !insn.addr !33
  %10 = ptrtoint i64* %9 to i64, !insn.addr !33
  %11 = call i64* @malloc(i32 24), !insn.addr !34
  %12 = ptrtoint i64* %11 to i64, !insn.addr !34
  %13 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !35
  %14 = ptrtoint i64* %13 to i64, !insn.addr !35
  store i64 %14, i64* %9, align 8, !insn.addr !36
  %15 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !37
  %16 = ptrtoint i64* %15 to i64, !insn.addr !37
  %17 = add i64 %12, 16, !insn.addr !38
  %18 = inttoptr i64 %17 to i64*, !insn.addr !38
  store i64 %16, i64* %18, align 8, !insn.addr !38
  %19 = add i64 %.reload5, %5
  %20 = add i64 %19, -1024, !insn.addr !39
  %21 = load i64, i64* %9, align 8, !insn.addr !40
  %22 = inttoptr i64 %21 to i64*, !insn.addr !41
  %23 = inttoptr i64 %20 to i64*, !insn.addr !41
  %24 = call i64* @memcpy(i64* %22, i64* %23, i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !41
  %25 = add i64 %19, 1, !insn.addr !42
  %26 = load i64, i64* %18, align 8, !insn.addr !43
  %27 = inttoptr i64 %26 to i64*, !insn.addr !44
  %28 = inttoptr i64 %25 to i64*, !insn.addr !44
  %29 = call i64* @memcpy(i64* %27, i64* %28, i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !44
  %30 = add i64 %stack_var_-40.11.reload, 8, !insn.addr !45
  %31 = inttoptr i64 %30 to i64*, !insn.addr !45
  store i64 %10, i64* %31, align 8, !insn.addr !45
  %32 = add i64 %10, 8, !insn.addr !46
  %33 = inttoptr i64 %32 to i64*, !insn.addr !46
  store i64 %12, i64* %33, align 8, !insn.addr !46
  store i64 %12, i64* %stack_var_-40.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_12e4, !insn.addr !47

dec_label_pc_12e4:                                ; preds = %dec_label_pc_122b, %dec_label_pc_1213
  %stack_var_-40.0.reload = load i64, i64* %stack_var_-40.0.reg2mem
  %34 = add i32 %storemerge3.reload, 1, !insn.addr !48
  %35 = sext i32 %34 to i64, !insn.addr !49
  %36 = add i64 %35, %5, !insn.addr !50
  %37 = inttoptr i64 %36 to i8*, !insn.addr !28
  %38 = load i8, i8* %37, align 1, !insn.addr !28
  %39 = icmp eq i8 %38, 0, !insn.addr !29
  %40 = icmp eq i1 %39, false, !insn.addr !30
  store i8 %38, i8* %.reg2mem, !insn.addr !30
  store i64 %35, i64* %.reg2mem4, !insn.addr !30
  store i32 %34, i32* %storemerge3.reg2mem, !insn.addr !30
  store i64 %stack_var_-40.0.reload, i64* %stack_var_-40.11.reg2mem, !insn.addr !30
  br i1 %40, label %dec_label_pc_11eb, label %dec_label_pc_1300, !insn.addr !30

dec_label_pc_1300:                                ; preds = %dec_label_pc_12e4, %dec_label_pc_11a9
  call void @free(i64* %0), !insn.addr !51
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !52

; uselistorder directives
  uselistorder i8 %.reload, { 1, 0 }
  uselistorder i64 %stack_var_-40.11.reload, { 1, 0 }
  uselistorder i8* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem4, { 1, 0, 2 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-40.11.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-40.0.reg2mem, { 0, 2, 1 }
  uselistorder i1 false, { 2, 1, 0, 3 }
  uselistorder i8 0, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64* %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_122b, { 2, 0, 1 }
  uselistorder label %dec_label_pc_11eb, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_130f:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-104 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  store i64 2838795405354279035, i64* %stack_var_-104, align 8, !insn.addr !55
  %1 = call i64 @parseJson(i64* nonnull %stack_var_-104), !insn.addr !56
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %3 = icmp eq i64 %0, %2, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %3, label %dec_label_pc_13e9, label %dec_label_pc_13e4, !insn.addr !58

dec_label_pc_13e4:                                ; preds = %dec_label_pc_130f
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_13e9, !insn.addr !59

dec_label_pc_13e9:                                ; preds = %dec_label_pc_13e4, %dec_label_pc_130f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 5, 3, 2, 6, 4 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 9, 2, 11, 7, 6, 5, 4, 3, 0, 10, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4521}
!27 = !{i64 4558}
!28 = !{i64 4853}
!29 = !{i64 4856}
!30 = !{i64 4858}
!31 = !{i64 4643}
!32 = !{i64 4645}
!33 = !{i64 4656}
!34 = !{i64 4670}
!35 = !{i64 4684}
!36 = !{i64 4696}
!37 = !{i64 4704}
!38 = !{i64 4716}
!39 = !{i64 4736}
!40 = !{i64 4744}
!41 = !{i64 4758}
!42 = !{i64 4776}
!43 = !{i64 4784}
!44 = !{i64 4799}
!45 = !{i64 4812}
!46 = !{i64 4824}
!47 = !{i64 4832}
!48 = !{i64 4836}
!49 = !{i64 4843}
!50 = !{i64 4850}
!51 = !{i64 4871}
!52 = !{i64 4878}
!53 = !{i64 4879}
!54 = !{i64 4891}
!55 = !{i64 4926}
!56 = !{i64 5067}
!57 = !{i64 5081}
!58 = !{i64 5090}
!59 = !{i64 5092}
!60 = !{i64 5098}
!61 = !{i64 5112}
