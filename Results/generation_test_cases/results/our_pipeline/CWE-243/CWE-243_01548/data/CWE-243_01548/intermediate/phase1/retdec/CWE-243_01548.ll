source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = external global i32
@1 = internal constant [2 x i8] c"/\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_3e8 = global i32 0
@global_var_2004 = constant [2 x i8] c"/\00"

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

define i32 @function_1080(i8* %path) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %path) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10a0(i32 %gid) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i32 %uid) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !26
  %1 = call i32 @chroot(i8* %0), !insn.addr !26
  %2 = icmp eq i32 %1, 0, !insn.addr !27
  %. = select i1 %2, i64 0, i64 4294967295
  ret i64 %., !insn.addr !28
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11d7:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %1 = call i32 @chroot(i8* %0), !insn.addr !30
  %2 = icmp eq i32 %1, 0, !insn.addr !31
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !32
  br i1 %2, label %dec_label_pc_11fe, label %dec_label_pc_1247, !insn.addr !32

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11d7
  %3 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !33
  %4 = icmp eq i32 %3, 0, !insn.addr !34
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_1247, !insn.addr !35

dec_label_pc_1218:                                ; preds = %dec_label_pc_11fe
  %5 = call i32 @setuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !36
  %6 = icmp eq i32 %5, 0, !insn.addr !37
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %6, label %dec_label_pc_122d, label %dec_label_pc_1247, !insn.addr !38

dec_label_pc_122d:                                ; preds = %dec_label_pc_1218
  %7 = call i32 @setgid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !39
  %8 = icmp eq i32 %7, 0, !insn.addr !40
  %. = select i1 %8, i64 0, i64 4294967295
  store i64 %., i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1247, !insn.addr !41

dec_label_pc_1247:                                ; preds = %dec_label_pc_122d, %dec_label_pc_1218, %dec_label_pc_11fe, %dec_label_pc_11d7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42

; uselistorder directives
  uselistorder i64 4294967295, { 3, 0, 1, 2, 4 }
  uselistorder i32 0, { 1, 2, 3, 4, 5, 0 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %storemerge.reg2mem = alloca i64, !insn.addr !43
  %0 = trunc i64 %argc to i32, !insn.addr !44
  %1 = icmp eq i32 %0, 2, !insn.addr !45
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !46
  br i1 %1, label %dec_label_pc_1269, label %dec_label_pc_1294, !insn.addr !46

dec_label_pc_1269:                                ; preds = %dec_label_pc_1249
  %2 = ptrtoint i8** %argv to i64, !insn.addr !47
  %3 = add i64 %2, 8, !insn.addr !48
  %4 = inttoptr i64 %3 to i64*, !insn.addr !49
  %5 = load i64, i64* %4, align 8, !insn.addr !49
  %6 = call i64 @function_bad(i64 %5), !insn.addr !50
  %7 = load i64, i64* %4, align 8, !insn.addr !51
  %8 = call i64 @function_good(i64 %7), !insn.addr !52
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !53
  br label %dec_label_pc_1294, !insn.addr !53

dec_label_pc_1294:                                ; preds = %dec_label_pc_1249, %dec_label_pc_1269
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !54

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 5, 2, 3, 8, 10, 4, 1, 11, 6, 7, 9 }
  uselistorder label %dec_label_pc_1294, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1298:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !55

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!26 = !{i64 4544}
!27 = !{i64 4549}
!28 = !{i64 4566}
!29 = !{i64 4567}
!30 = !{i64 4590}
!31 = !{i64 4595}
!32 = !{i64 4597}
!33 = !{i64 4616}
!34 = !{i64 4621}
!35 = !{i64 4623}
!36 = !{i64 4637}
!37 = !{i64 4642}
!38 = !{i64 4644}
!39 = !{i64 4658}
!40 = !{i64 4663}
!41 = !{i64 4674}
!42 = !{i64 4680}
!43 = !{i64 4681}
!44 = !{i64 4693}
!45 = !{i64 4700}
!46 = !{i64 4704}
!47 = !{i64 4713}
!48 = !{i64 4717}
!49 = !{i64 4721}
!50 = !{i64 4727}
!51 = !{i64 4740}
!52 = !{i64 4746}
!53 = !{i64 4751}
!54 = !{i64 4757}
!55 = !{i64 4772}
