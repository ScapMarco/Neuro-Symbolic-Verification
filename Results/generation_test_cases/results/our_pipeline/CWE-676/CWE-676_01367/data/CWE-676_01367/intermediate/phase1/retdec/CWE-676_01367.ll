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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1090(i64* %ptr) local_unnamed_addr {
dec_label_pc_1090:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i64* @function_10c0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64* @function_10d0(i32 %size) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4981, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @sink_memcpy(i64* %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11c9:
  %0 = inttoptr i64 %arg2 to i64*, !insn.addr !27
  %1 = trunc i64 %arg3 to i32, !insn.addr !27
  %2 = call i64* @memcpy(i64* %arg1, i64* %0, i32 %1), !insn.addr !27
  %3 = ptrtoint i64* %2 to i64, !insn.addr !27
  ret i64 %3, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11fb:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = call i64* @malloc(i32 200), !insn.addr !31
  %2 = icmp eq i64* %1, null, !insn.addr !32
  br i1 %2, label %dec_label_pc_1293, label %dec_label_pc_1235, !insn.addr !33

dec_label_pc_1235:                                ; preds = %dec_label_pc_11fb
  %3 = ptrtoint i64* %1 to i64, !insn.addr !31
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %5 = call i32 @strlen(i8* %4), !insn.addr !34
  %6 = add i32 %5, 1, !insn.addr !35
  %7 = inttoptr i64 %arg1 to i64*, !insn.addr !36
  %8 = call i64* @memcpy(i64* nonnull %1, i64* %7, i32 %6), !insn.addr !36
  %9 = call i32 @strlen(i8* %4), !insn.addr !37
  %10 = sext i32 %9 to i64, !insn.addr !37
  %11 = add nsw i64 %10, 1, !insn.addr !38
  %12 = call i64 @sink_memcpy(i64* nonnull %stack_var_-120, i64 %3, i64 %11), !insn.addr !39
  call void @free(i64* nonnull %1), !insn.addr !40
  br label %dec_label_pc_1293, !insn.addr !41

dec_label_pc_1293:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_1235
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %14 = icmp eq i64 %0, %13, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %14, label %dec_label_pc_12a7, label %dec_label_pc_12a2, !insn.addr !43

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1293
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_12a7, !insn.addr !44

dec_label_pc_12a7:                                ; preds = %dec_label_pc_12a2, %dec_label_pc_1293
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64* %1, { 0, 1, 3, 2 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1293, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %1 = call i64* @malloc(i32 200), !insn.addr !48
  %2 = icmp eq i64* %1, null, !insn.addr !49
  br i1 %2, label %dec_label_pc_135f, label %dec_label_pc_12e3, !insn.addr !50

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12a9
  %3 = ptrtoint i64* %1 to i64, !insn.addr !48
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !51
  %5 = call i32 @strlen(i8* %4), !insn.addr !51
  %6 = sext i32 %5 to i64, !insn.addr !51
  %7 = icmp ult i64 %6, 199
  %spec.select = select i1 %7, i64 %6, i64 199
  %8 = inttoptr i64 %arg1 to i64*, !insn.addr !52
  %9 = trunc i64 %spec.select to i32
  %10 = add nuw nsw i32 %9, 1, !insn.addr !52
  %11 = call i64* @memcpy(i64* nonnull %1, i64* %8, i32 %10), !insn.addr !52
  %12 = icmp ult i64 %spec.select, 99
  %.op = add nsw i64 %6, 1
  %13 = select i1 %12, i64 %.op, i64 100, !insn.addr !53
  %14 = call i64 @sink_memcpy(i64* nonnull %stack_var_-120, i64 %3, i64 %13), !insn.addr !54
  call void @free(i64* nonnull %1), !insn.addr !55
  br label %dec_label_pc_135f, !insn.addr !56

dec_label_pc_135f:                                ; preds = %dec_label_pc_12a9, %dec_label_pc_12e3
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %16 = icmp eq i64 %0, %15, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %16, label %dec_label_pc_1373, label %dec_label_pc_136e, !insn.addr !58

dec_label_pc_136e:                                ; preds = %dec_label_pc_135f
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_1373, !insn.addr !59

dec_label_pc_1373:                                ; preds = %dec_label_pc_136e, %dec_label_pc_135f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64* %1, { 0, 1, 3, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 (i64*, i64, i64)* @sink_memcpy, { 1, 0 }
  uselistorder i64* (i64*, i64*, i32)* @memcpy, { 2, 1, 0, 3 }
  uselistorder i32 (i8*)* @strlen, { 2, 1, 0, 3 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_135f, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1375:
  %rax.0.reg2mem = alloca i64, !insn.addr !61
  %stack_var_-21 = alloca i32, align 4
  %0 = trunc i64 %argc to i32, !insn.addr !62
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %2 = icmp slt i32 %0, 2, !insn.addr !64
  br i1 %2, label %dec_label_pc_13c5, label %dec_label_pc_139d, !insn.addr !64

dec_label_pc_139d:                                ; preds = %dec_label_pc_1375
  %3 = ptrtoint i8** %argv to i64, !insn.addr !65
  %4 = add i64 %3, 8, !insn.addr !66
  %5 = inttoptr i64 %4 to i64*, !insn.addr !67
  %6 = load i64, i64* %5, align 8, !insn.addr !67
  %7 = call i64 @function_bad(i64 %6), !insn.addr !68
  %8 = load i64, i64* %5, align 8, !insn.addr !69
  %9 = call i64 @function_good(i64 %8), !insn.addr !70
  br label %dec_label_pc_13e8, !insn.addr !71

dec_label_pc_13c5:                                ; preds = %dec_label_pc_1375
  store i32 1953719668, i32* %stack_var_-21, align 4, !insn.addr !72
  %10 = ptrtoint i32* %stack_var_-21 to i64, !insn.addr !73
  %11 = call i64 @function_bad(i64 %10), !insn.addr !74
  %12 = call i64 @function_good(i64 %10), !insn.addr !75
  br label %dec_label_pc_13e8, !insn.addr !75

dec_label_pc_13e8:                                ; preds = %dec_label_pc_13c5, %dec_label_pc_139d
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %14 = icmp eq i64 %1, %13, !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %14, label %dec_label_pc_1401, label %dec_label_pc_13fc, !insn.addr !77

dec_label_pc_13fc:                                ; preds = %dec_label_pc_13e8
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_1401, !insn.addr !78

dec_label_pc_1401:                                ; preds = %dec_label_pc_13fc, %dec_label_pc_13e8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder i64 (i64)* @function_good, { 1, 0 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1404:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !80

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 6, 9, 3, 7, 10, 4, 0, 11, 5 }
}

declare void @free(i64*) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4595}
!28 = !{i64 4602}
!29 = !{i64 4603}
!30 = !{i64 4625}
!31 = !{i64 4645}
!32 = !{i64 4654}
!33 = !{i64 4659}
!34 = !{i64 4671}
!35 = !{i64 4676}
!36 = !{i64 4697}
!37 = !{i64 4712}
!38 = !{i64 4717}
!39 = !{i64 4735}
!40 = !{i64 4747}
!41 = !{i64 4752}
!42 = !{i64 4759}
!43 = !{i64 4768}
!44 = !{i64 4770}
!45 = !{i64 4776}
!46 = !{i64 4777}
!47 = !{i64 4799}
!48 = !{i64 4819}
!49 = !{i64 4828}
!50 = !{i64 4833}
!51 = !{i64 4845}
!52 = !{i64 4897}
!53 = !{i64 4921}
!54 = !{i64 4939}
!55 = !{i64 4951}
!56 = !{i64 4956}
!57 = !{i64 4963}
!58 = !{i64 4972}
!59 = !{i64 4974}
!60 = !{i64 4980}
!61 = !{i64 4981}
!62 = !{i64 4993}
!63 = !{i64 5000}
!64 = !{i64 5019}
!65 = !{i64 5021}
!66 = !{i64 5025}
!67 = !{i64 5029}
!68 = !{i64 5035}
!69 = !{i64 5048}
!70 = !{i64 5054}
!71 = !{i64 5059}
!72 = !{i64 5061}
!73 = !{i64 5076}
!74 = !{i64 5079}
!75 = !{i64 5091}
!76 = !{i64 5105}
!77 = !{i64 5114}
!78 = !{i64 5116}
!79 = !{i64 5122}
!80 = !{i64 5136}
