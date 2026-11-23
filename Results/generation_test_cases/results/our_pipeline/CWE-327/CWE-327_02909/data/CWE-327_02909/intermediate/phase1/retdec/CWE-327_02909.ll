source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = external global i32
@global_var_4014 = local_unnamed_addr global i32 0
@global_var_4015 = global i32 0
@global_var_3e8 = global i1 false
@global_var_4018 = local_unnamed_addr global i32 0
@global_var_4019 = global i32 0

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

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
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
  %3 = call i32 @__libc_start_main(i64 4935, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @mdc2_update(i64 %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %1 = load i64, i64* %0
  store i32 ptrtoint (i32* @global_var_4015 to i32), i32* @global_var_4014, align 4, !insn.addr !27
  store i64 zext (i32 ptrtoint (i32* @global_var_4015 to i32) to i64), i64* %rax.0.reg2mem, !insn.addr !28
  br i1 icmp sle (i32 ptrtoint (i32* @global_var_4015 to i32), i32 ptrtoint (i1* @global_var_3e8 to i32)), label %dec_label_pc_11eb, label %dec_label_pc_11d9, !insn.addr !28

dec_label_pc_11d9:                                ; preds = %dec_label_pc_11a9
  %2 = trunc i64 %1 to i8
  %3 = ptrtoint i64* %arg2 to i64
  %4 = xor i8 %2, 85
  %5 = bitcast i64* %arg2 to i8*, !insn.addr !29
  store i8 %4, i8* %5, align 1, !insn.addr !29
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !29
  br label %dec_label_pc_11eb, !insn.addr !29

dec_label_pc_11eb:                                ; preds = %dec_label_pc_11d9, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !30
}

define i64 @sha256_update(i64 %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11ee:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %1 = load i64, i64* %0
  store i32 ptrtoint (i32* @global_var_4019 to i32), i32* @global_var_4018, align 4, !insn.addr !32
  store i64 zext (i32 ptrtoint (i32* @global_var_4019 to i32) to i64), i64* %rax.0.reg2mem, !insn.addr !33
  br i1 icmp sle (i32 ptrtoint (i32* @global_var_4019 to i32), i32 ptrtoint (i1* @global_var_3e8 to i32)), label %dec_label_pc_1230, label %dec_label_pc_121e, !insn.addr !33

dec_label_pc_121e:                                ; preds = %dec_label_pc_11ee
  %2 = trunc i64 %1 to i8
  %3 = ptrtoint i64* %arg2 to i64
  %4 = xor i8 %2, -86, !insn.addr !34
  %5 = bitcast i64* %arg2 to i8*, !insn.addr !35
  store i8 %4, i8* %5, align 1, !insn.addr !35
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1230, !insn.addr !35

dec_label_pc_1230:                                ; preds = %dec_label_pc_121e, %dec_label_pc_11ee
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36

; uselistorder directives
  uselistorder i1 false, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1233:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-31 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  store i64 8532478965287118195, i64* %stack_var_-31, align 8, !insn.addr !39
  %1 = call i64* @malloc(i32 100), !insn.addr !40
  %2 = ptrtoint i64* %1 to i64, !insn.addr !40
  %3 = bitcast i64* %stack_var_-31 to i8*, !insn.addr !41
  %4 = call i32 @strlen(i8* nonnull %3), !insn.addr !41
  %5 = sext i32 %4 to i64, !insn.addr !41
  %6 = call i64 @mdc2_update(i64 %2, i64* nonnull %stack_var_-31, i64 %5), !insn.addr !42
  call void @free(i64* %1), !insn.addr !43
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %8 = icmp eq i64 %0, %7, !insn.addr !44
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %8, label %dec_label_pc_12bb, label %dec_label_pc_12b6, !insn.addr !45

dec_label_pc_12b6:                                ; preds = %dec_label_pc_1233
  call void @__stack_chk_fail(), !insn.addr !46
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_12bb, !insn.addr !46

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12b6, %dec_label_pc_1233
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12bd:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %stack_var_-31 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !49
  store i64 8532478965287118195, i64* %stack_var_-31, align 8, !insn.addr !50
  %1 = call i64* @malloc(i32 100), !insn.addr !51
  %2 = ptrtoint i64* %1 to i64, !insn.addr !51
  %3 = bitcast i64* %stack_var_-31 to i8*, !insn.addr !52
  %4 = call i32 @strlen(i8* nonnull %3), !insn.addr !52
  %5 = sext i32 %4 to i64, !insn.addr !52
  %6 = call i64 @sha256_update(i64 %2, i64* nonnull %stack_var_-31, i64 %5), !insn.addr !53
  call void @free(i64* %1), !insn.addr !54
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %8 = icmp eq i64 %0, %7, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %8, label %dec_label_pc_1345, label %dec_label_pc_1340, !insn.addr !56

dec_label_pc_1340:                                ; preds = %dec_label_pc_12bd
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1345, !insn.addr !57

dec_label_pc_1345:                                ; preds = %dec_label_pc_1340, %dec_label_pc_12bd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1347:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_136c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 3, 9, 4, 10, 5, 6, 2, 7, 1, 0, 11, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!27 = !{i64 4550}
!28 = !{i64 4567}
!29 = !{i64 4585}
!30 = !{i64 4589}
!31 = !{i64 4590}
!32 = !{i64 4619}
!33 = !{i64 4636}
!34 = !{i64 4645}
!35 = !{i64 4654}
!36 = !{i64 4658}
!37 = !{i64 4659}
!38 = !{i64 4671}
!39 = !{i64 4696}
!40 = !{i64 4719}
!41 = !{i64 4735}
!42 = !{i64 4757}
!43 = !{i64 4769}
!44 = !{i64 4779}
!45 = !{i64 4788}
!46 = !{i64 4790}
!47 = !{i64 4796}
!48 = !{i64 4797}
!49 = !{i64 4809}
!50 = !{i64 4834}
!51 = !{i64 4857}
!52 = !{i64 4873}
!53 = !{i64 4895}
!54 = !{i64 4907}
!55 = !{i64 4917}
!56 = !{i64 4926}
!57 = !{i64 4928}
!58 = !{i64 4934}
!59 = !{i64 4948}
!60 = !{i64 4958}
!61 = !{i64 4969}
!62 = !{i64 4984}
