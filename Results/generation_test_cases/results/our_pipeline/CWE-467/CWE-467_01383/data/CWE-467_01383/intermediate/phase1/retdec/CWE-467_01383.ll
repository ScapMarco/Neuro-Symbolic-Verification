source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [11 x i8] c"safe_input\00"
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
  %3 = call i32 @__libc_start_main(i64 5059, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !28
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %2 = call i64* @malloc(i32 100), !insn.addr !30
  %3 = bitcast i64* %2 to i8*, !insn.addr !31
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !31
  %6 = add i64 %0, -1, !insn.addr !32
  %7 = and i64 %6, -16, !insn.addr !33
  %8 = inttoptr i64 %7 to i64*, !insn.addr !34
  %9 = call i64* @memcpy(i64* %8, i64* %2, i32 100), !insn.addr !34
  call void @free(i64* %2), !insn.addr !35
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %11 = icmp eq i64 %1, %10, !insn.addr !36
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %11, label %dec_label_pc_12c4, label %dec_label_pc_12bf, !insn.addr !37

dec_label_pc_12bf:                                ; preds = %dec_label_pc_11c9
  call void @__stack_chk_fail(), !insn.addr !38
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_12c4, !insn.addr !38

dec_label_pc_12c4:                                ; preds = %dec_label_pc_12bf, %dec_label_pc_11c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !39
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c6:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !41
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %2 = call i64* @malloc(i32 100), !insn.addr !43
  %3 = bitcast i64* %2 to i8*, !insn.addr !44
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !44
  %6 = add i64 %0, -97, !insn.addr !45
  %7 = and i64 %6, -16, !insn.addr !46
  %8 = inttoptr i64 %7 to i64*, !insn.addr !47
  %9 = call i64* @memcpy(i64* %8, i64* %2, i32 100), !insn.addr !47
  call void @free(i64* %2), !insn.addr !48
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %11 = icmp eq i64 %1, %10, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %11, label %dec_label_pc_13c1, label %dec_label_pc_13bc, !insn.addr !50

dec_label_pc_13bc:                                ; preds = %dec_label_pc_12c6
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_13c1, !insn.addr !51

dec_label_pc_13c1:                                ; preds = %dec_label_pc_13bc, %dec_label_pc_12c6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13c3:
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp sgt i32 %0, 1, !insn.addr !55
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br i1 %1, label %dec_label_pc_13e3, label %dec_label_pc_140a, !insn.addr !55

dec_label_pc_13e3:                                ; preds = %dec_label_pc_13c3
  %2 = ptrtoint i8** %argv to i64, !insn.addr !56
  %3 = add i64 %2, 8, !insn.addr !57
  %4 = inttoptr i64 %3 to i64*, !insn.addr !58
  %5 = load i64, i64* %4, align 8, !insn.addr !58
  %6 = call i64 @function_bad(i64 %5), !insn.addr !59
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2004 to i64)), !insn.addr !60
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !61
  br label %dec_label_pc_140a, !insn.addr !61

dec_label_pc_140a:                                ; preds = %dec_label_pc_13c3, %dec_label_pc_13e3
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_140a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_140c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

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
!27 = !{i64 4553}
!28 = !{i64 4561}
!29 = !{i64 4569}
!30 = !{i64 4589}
!31 = !{i64 4612}
!32 = !{i64 4731}
!33 = !{i64 4735}
!34 = !{i64 4766}
!35 = !{i64 4778}
!36 = !{i64 4788}
!37 = !{i64 4797}
!38 = !{i64 4799}
!39 = !{i64 4805}
!40 = !{i64 4806}
!41 = !{i64 4814}
!42 = !{i64 4822}
!43 = !{i64 4842}
!44 = !{i64 4865}
!45 = !{i64 4984}
!46 = !{i64 4988}
!47 = !{i64 5019}
!48 = !{i64 5031}
!49 = !{i64 5041}
!50 = !{i64 5050}
!51 = !{i64 5052}
!52 = !{i64 5058}
!53 = !{i64 5059}
!54 = !{i64 5071}
!55 = !{i64 5082}
!56 = !{i64 5091}
!57 = !{i64 5095}
!58 = !{i64 5099}
!59 = !{i64 5105}
!60 = !{i64 5120}
!61 = !{i64 5125}
!62 = !{i64 5131}
!63 = !{i64 5144}
