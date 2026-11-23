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

define i8* @function_10a0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i64* @function_10c0(i32 %size) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32* @function_10d0(i32* %dest, i32* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32* @wcpncpy(i32* %dest, i32* %src, i32 %n), !insn.addr !11
  ret i32* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4890, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !27
  %0 = call i64* @malloc(i32 256), !insn.addr !28
  %1 = icmp eq i64* %0, null, !insn.addr !29
  %2 = icmp eq i1 %1, false, !insn.addr !30
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !30
  br i1 %2, label %dec_label_pc_11f5, label %dec_label_pc_1269, !insn.addr !30

dec_label_pc_11f5:                                ; preds = %dec_label_pc_11c9
  %3 = bitcast i64* %0 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !31
  %6 = call i64* @malloc(i32 256), !insn.addr !32
  %7 = icmp eq i64* %6, null, !insn.addr !33
  %8 = icmp eq i1 %7, false, !insn.addr !34
  br i1 %8, label %dec_label_pc_1230, label %dec_label_pc_121d, !insn.addr !34

dec_label_pc_121d:                                ; preds = %dec_label_pc_11f5
  call void @free(i64* %0), !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_1269, !insn.addr !36

dec_label_pc_1230:                                ; preds = %dec_label_pc_11f5
  %9 = bitcast i64* %0 to i32*
  %10 = bitcast i64* %6 to i32*
  %11 = call i32* @wcpncpy(i32* %10, i32* %9, i32 8), !insn.addr !37
  call void @free(i64* %0), !insn.addr !38
  call void @free(i64* %6), !insn.addr !39
  %12 = ptrtoint i64* %6 to i64, !insn.addr !40
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_1269, !insn.addr !40

dec_label_pc_1269:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_1230, %dec_label_pc_121d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41

; uselistorder directives
  uselistorder i64* %6, { 0, 1, 3, 2 }
  uselistorder i64* %0, { 0, 4, 1, 2, 3 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder label %dec_label_pc_1269, { 1, 2, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_126b:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %storemerge.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !44
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %3 = call i8* @strcpy(i8* nonnull %1, i8* %2), !insn.addr !44
  %4 = call i64* @malloc(i32 256), !insn.addr !45
  %5 = icmp eq i64* %4, null, !insn.addr !46
  %6 = icmp eq i1 %5, false, !insn.addr !47
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !47
  br i1 %6, label %dec_label_pc_12cb, label %dec_label_pc_1304, !insn.addr !47

dec_label_pc_12cb:                                ; preds = %dec_label_pc_126b
  %7 = bitcast i64* %4 to i32*
  %8 = bitcast i64* %stack_var_-280 to i32*, !insn.addr !48
  %9 = call i32* @wcpncpy(i32* %7, i32* nonnull %8, i32 256), !insn.addr !48
  call void @free(i64* %4), !insn.addr !49
  %10 = ptrtoint i64* %4 to i64, !insn.addr !50
  store i64 %10, i64* %storemerge.reg2mem, !insn.addr !50
  br label %dec_label_pc_1304, !insn.addr !50

dec_label_pc_1304:                                ; preds = %dec_label_pc_126b, %dec_label_pc_12cb
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %12 = icmp eq i64 %0, %11, !insn.addr !51
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %12, label %dec_label_pc_1318, label %dec_label_pc_1313, !insn.addr !52

dec_label_pc_1313:                                ; preds = %dec_label_pc_1304
  call void @__stack_chk_fail(), !insn.addr !53
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_1318, !insn.addr !53

dec_label_pc_1318:                                ; preds = %dec_label_pc_1313, %dec_label_pc_1304
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54

; uselistorder directives
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void (i64*)* @free, { 3, 2, 1, 0, 4 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1304, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131a:
  %storemerge.reg2mem = alloca i64, !insn.addr !55
  %0 = trunc i64 %argc to i32, !insn.addr !56
  %1 = icmp sgt i32 %0, 1, !insn.addr !57
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !57
  br i1 %1, label %dec_label_pc_133a, label %dec_label_pc_1365, !insn.addr !57

dec_label_pc_133a:                                ; preds = %dec_label_pc_131a
  %2 = ptrtoint i8** %argv to i64, !insn.addr !58
  %3 = add i64 %2, 8, !insn.addr !59
  %4 = inttoptr i64 %3 to i64*, !insn.addr !60
  %5 = load i64, i64* %4, align 8, !insn.addr !60
  %6 = call i64 @function_bad(i64 %5), !insn.addr !61
  %7 = load i64, i64* %4, align 8, !insn.addr !62
  %8 = call i64 @function_good(i64 %7), !insn.addr !63
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !64
  br label %dec_label_pc_1365, !insn.addr !64

dec_label_pc_1365:                                ; preds = %dec_label_pc_131a, %dec_label_pc_133a
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !65

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 3, 2, 7, 5, 4, 8, 6 }
  uselistorder label %dec_label_pc_1365, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1368:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 8, 4, 3, 5, 0, 9, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32* @wcpncpy(i32*, i32*, i32) local_unnamed_addr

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
!27 = !{i64 4553}
!28 = !{i64 4574}
!29 = !{i64 4583}
!30 = !{i64 4588}
!31 = !{i64 4611}
!32 = !{i64 4621}
!33 = !{i64 4630}
!34 = !{i64 4635}
!35 = !{i64 4644}
!36 = !{i64 4654}
!37 = !{i64 4680}
!38 = !{i64 4692}
!39 = !{i64 4704}
!40 = !{i64 4709}
!41 = !{i64 4714}
!42 = !{i64 4715}
!43 = !{i64 4737}
!44 = !{i64 4772}
!45 = !{i64 4782}
!46 = !{i64 4794}
!47 = !{i64 4802}
!48 = !{i64 4841}
!49 = !{i64 4856}
!50 = !{i64 4861}
!51 = !{i64 4872}
!52 = !{i64 4881}
!53 = !{i64 4883}
!54 = !{i64 4889}
!55 = !{i64 4890}
!56 = !{i64 4902}
!57 = !{i64 4913}
!58 = !{i64 4922}
!59 = !{i64 4926}
!60 = !{i64 4930}
!61 = !{i64 4936}
!62 = !{i64 4949}
!63 = !{i64 4955}
!64 = !{i64 4960}
!65 = !{i64 4966}
!66 = !{i64 4980}
