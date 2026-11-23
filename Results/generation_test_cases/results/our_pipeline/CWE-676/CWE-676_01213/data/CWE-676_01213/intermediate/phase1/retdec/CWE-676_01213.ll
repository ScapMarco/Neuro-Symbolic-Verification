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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @abort(), !insn.addr !8
  ret void, !insn.addr !8
}

define i8* @function_10d0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i64* @function_1100(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5009, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @__memcpy_chk(i64* %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1209:
  %0 = icmp ult i64 %arg4, %arg3, !insn.addr !29
  %1 = icmp eq i1 %0, false, !insn.addr !30
  br i1 %1, label %dec_label_pc_1234, label %dec_label_pc_122f, !insn.addr !30

dec_label_pc_122f:                                ; preds = %dec_label_pc_1209
  call void @abort(), !insn.addr !31
  unreachable, !insn.addr !31

dec_label_pc_1234:                                ; preds = %dec_label_pc_1209
  %2 = inttoptr i64 %arg2 to i64*, !insn.addr !32
  %3 = trunc i64 %arg3 to i32, !insn.addr !32
  %4 = call i64* @memcpy(i64* %arg1, i64* %2, i32 %3), !insn.addr !32
  %5 = ptrtoint i64* %4 to i64, !insn.addr !32
  ret i64 %5, !insn.addr !33
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_124e:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = call i64* @malloc(i32 150), !insn.addr !36
  %2 = icmp eq i64* %1, null, !insn.addr !37
  br i1 %2, label %dec_label_pc_12d2, label %dec_label_pc_1288, !insn.addr !38

dec_label_pc_1288:                                ; preds = %dec_label_pc_124e
  %3 = bitcast i64* %1 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !39
  %6 = call i32 @strlen(i8* %3), !insn.addr !40
  %7 = sext i32 %6 to i64, !insn.addr !40
  %8 = add nsw i64 %7, 1, !insn.addr !41
  %9 = ptrtoint i64* %1 to i64, !insn.addr !42
  %10 = call i64 @__memcpy_chk(i64* nonnull %stack_var_-120, i64 %9, i64 %8, i64 100), !insn.addr !43
  call void @free(i64* nonnull %1), !insn.addr !44
  br label %dec_label_pc_12d2, !insn.addr !45

dec_label_pc_12d2:                                ; preds = %dec_label_pc_124e, %dec_label_pc_1288
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %12 = icmp eq i64 %0, %11, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %12, label %dec_label_pc_12e6, label %dec_label_pc_12e1, !insn.addr !47

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12d2
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12e6, !insn.addr !48

dec_label_pc_12e6:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_12d2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder i8* %3, { 1, 0 }
  uselistorder i64* %1, { 0, 1, 3, 2 }
  uselistorder label %dec_label_pc_12d2, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12e8:
  %rax.0.reg2mem = alloca i64, !insn.addr !50
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %1 = call i64* @malloc(i32 150), !insn.addr !52
  %2 = icmp eq i64* %1, null, !insn.addr !53
  br i1 %2, label %dec_label_pc_137b, label %dec_label_pc_1322, !insn.addr !54

dec_label_pc_1322:                                ; preds = %dec_label_pc_12e8
  %3 = bitcast i64* %1 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !55
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !55
  %6 = call i32 @strlen(i8* %3), !insn.addr !56
  %7 = sext i32 %6 to i64, !insn.addr !56
  %8 = add nsw i64 %7, 1, !insn.addr !57
  %9 = icmp ult i64 %8, 100, !insn.addr !58
  %10 = icmp eq i32 %6, 99, !insn.addr !58
  %11 = or i1 %10, %9, !insn.addr !59
  br i1 %11, label %dec_label_pc_1353, label %dec_label_pc_136c, !insn.addr !59

dec_label_pc_1353:                                ; preds = %dec_label_pc_1322
  %12 = ptrtoint i64* %1 to i64, !insn.addr !60
  %13 = call i64 @__memcpy_chk(i64* nonnull %stack_var_-120, i64 %12, i64 %8, i64 100), !insn.addr !61
  br label %dec_label_pc_136c, !insn.addr !61

dec_label_pc_136c:                                ; preds = %dec_label_pc_1322, %dec_label_pc_1353
  call void @free(i64* nonnull %1), !insn.addr !62
  br label %dec_label_pc_137b, !insn.addr !63

dec_label_pc_137b:                                ; preds = %dec_label_pc_12e8, %dec_label_pc_136c
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %15 = icmp eq i64 %0, %14, !insn.addr !64
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !65
  br i1 %15, label %dec_label_pc_138f, label %dec_label_pc_138a, !insn.addr !65

dec_label_pc_138a:                                ; preds = %dec_label_pc_137b
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_138f, !insn.addr !66

dec_label_pc_138f:                                ; preds = %dec_label_pc_138a, %dec_label_pc_137b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !67

; uselistorder directives
  uselistorder i8* %3, { 1, 0 }
  uselistorder i64* %1, { 1, 0, 3, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 (i64*, i64, i64, i64)* @__memcpy_chk, { 1, 0 }
  uselistorder i64 100, { 0, 2, 1 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_137b, { 1, 0 }
  uselistorder label %dec_label_pc_136c, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1391:
  %storemerge.reg2mem = alloca i64, !insn.addr !68
  %0 = trunc i64 %argc to i32, !insn.addr !69
  %1 = icmp sgt i32 %0, 1, !insn.addr !70
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !70
  br i1 %1, label %dec_label_pc_13b1, label %dec_label_pc_13dc, !insn.addr !70

dec_label_pc_13b1:                                ; preds = %dec_label_pc_1391
  %2 = ptrtoint i8** %argv to i64, !insn.addr !71
  %3 = add i64 %2, 8, !insn.addr !72
  %4 = inttoptr i64 %3 to i64*, !insn.addr !73
  %5 = load i64, i64* %4, align 8, !insn.addr !73
  %6 = call i64 @function_bad(i64 %5), !insn.addr !74
  %7 = load i64, i64* %4, align 8, !insn.addr !75
  %8 = call i64 @function_good(i64 %7), !insn.addr !76
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !77
  br label %dec_label_pc_13dc, !insn.addr !77

dec_label_pc_13dc:                                ; preds = %dec_label_pc_1391, %dec_label_pc_13b1
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !78

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_13dc, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !79

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare void @abort() local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4649}
!30 = !{i64 4653}
!31 = !{i64 4655}
!32 = !{i64 4678}
!33 = !{i64 4685}
!34 = !{i64 4686}
!35 = !{i64 4708}
!36 = !{i64 4728}
!37 = !{i64 4737}
!38 = !{i64 4742}
!39 = !{i64 4761}
!40 = !{i64 4773}
!41 = !{i64 4778}
!42 = !{i64 4782}
!43 = !{i64 4798}
!44 = !{i64 4810}
!45 = !{i64 4815}
!46 = !{i64 4822}
!47 = !{i64 4831}
!48 = !{i64 4833}
!49 = !{i64 4839}
!50 = !{i64 4840}
!51 = !{i64 4862}
!52 = !{i64 4882}
!53 = !{i64 4891}
!54 = !{i64 4896}
!55 = !{i64 4915}
!56 = !{i64 4927}
!57 = !{i64 4932}
!58 = !{i64 4940}
!59 = !{i64 4945}
!60 = !{i64 4951}
!61 = !{i64 4967}
!62 = !{i64 4979}
!63 = !{i64 4984}
!64 = !{i64 4991}
!65 = !{i64 5000}
!66 = !{i64 5002}
!67 = !{i64 5008}
!68 = !{i64 5009}
!69 = !{i64 5021}
!70 = !{i64 5032}
!71 = !{i64 5041}
!72 = !{i64 5045}
!73 = !{i64 5049}
!74 = !{i64 5055}
!75 = !{i64 5068}
!76 = !{i64 5074}
!77 = !{i64 5079}
!78 = !{i64 5085}
!79 = !{i64 5100}
