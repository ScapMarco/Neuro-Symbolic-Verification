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

define i8* @function_1070(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32* @function_1090(i32* %dest, i32* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32* @wcpncpy(i32* %dest, i32* %src, i32 %n), !insn.addr !9
  ret i32* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4740, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !27
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !28
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %4 = call i8* @strncpy(i8* nonnull %2, i8* %3, i32 7), !insn.addr !28
  %5 = or i64 %1, 7, !insn.addr !29
  %6 = inttoptr i64 %5 to i8*, !insn.addr !30
  store i8 0, i8* %6, align 1, !insn.addr !30
  %7 = bitcast i64* %stack_var_-120 to i32*, !insn.addr !31
  %8 = inttoptr i64 %arg1 to i32*, !insn.addr !31
  %9 = call i32* @wcpncpy(i32* nonnull %7, i32* %8, i32 8), !insn.addr !31
  %10 = ptrtoint i32* %9 to i64, !insn.addr !31
  %sext = mul i64 %10, 4294967296
  %11 = ashr exact i64 %sext, 32, !insn.addr !32
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %13 = icmp eq i64 %0, %12, !insn.addr !33
  store i64 %11, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %13, label %dec_label_pc_1212, label %dec_label_pc_120d, !insn.addr !34

dec_label_pc_120d:                                ; preds = %dec_label_pc_1189
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1212, !insn.addr !35

dec_label_pc_1212:                                ; preds = %dec_label_pc_120d, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1214:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !39
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %3 = call i8* @strncpy(i8* nonnull %1, i8* %2, i32 99), !insn.addr !39
  %4 = bitcast i64* %stack_var_-120 to i32*, !insn.addr !40
  %5 = inttoptr i64 %arg1 to i32*, !insn.addr !40
  %6 = call i32* @wcpncpy(i32* nonnull %4, i32* %5, i32 100), !insn.addr !40
  %7 = ptrtoint i32* %6 to i64, !insn.addr !40
  %sext = mul i64 %7, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !41
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %10 = icmp eq i64 %0, %9, !insn.addr !42
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %10, label %dec_label_pc_1282, label %dec_label_pc_127d, !insn.addr !43

dec_label_pc_127d:                                ; preds = %dec_label_pc_1214
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1282, !insn.addr !44

dec_label_pc_1282:                                ; preds = %dec_label_pc_127d, %dec_label_pc_1214
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wcpncpy, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*, i32)* @strncpy, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1284:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp sgt i32 %0, 1, !insn.addr !48
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_12a4, label %dec_label_pc_12cf, !insn.addr !48

dec_label_pc_12a4:                                ; preds = %dec_label_pc_1284
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = call i64 @function_bad(i64 %5), !insn.addr !52
  %7 = load i64, i64* %4, align 8, !insn.addr !53
  %8 = call i64 @function_good(i64 %7), !insn.addr !54
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !55
  br label %dec_label_pc_12cf, !insn.addr !55

dec_label_pc_12cf:                                ; preds = %dec_label_pc_1284, %dec_label_pc_12a4
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !56

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 2, 1, 5, 3 }
  uselistorder label %dec_label_pc_12cf, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!26 = !{i64 4511}
!27 = !{i64 4530}
!28 = !{i64 4556}
!29 = !{i64 4565}
!30 = !{i64 4569}
!31 = !{i64 4599}
!32 = !{i64 4604}
!33 = !{i64 4610}
!34 = !{i64 4619}
!35 = !{i64 4621}
!36 = !{i64 4627}
!37 = !{i64 4628}
!38 = !{i64 4644}
!39 = !{i64 4678}
!40 = !{i64 4711}
!41 = !{i64 4716}
!42 = !{i64 4722}
!43 = !{i64 4731}
!44 = !{i64 4733}
!45 = !{i64 4739}
!46 = !{i64 4740}
!47 = !{i64 4752}
!48 = !{i64 4763}
!49 = !{i64 4772}
!50 = !{i64 4776}
!51 = !{i64 4780}
!52 = !{i64 4786}
!53 = !{i64 4799}
!54 = !{i64 4805}
!55 = !{i64 4810}
!56 = !{i64 4816}
!57 = !{i64 4832}
