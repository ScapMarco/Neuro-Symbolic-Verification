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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64* @function_10a0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64* @function_10b0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4925, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @mdc2(i64* %arg1, i64* %arg2, i32* %arg3) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = call i64* @memset(i64* %arg2, i32 0, i32 16), !insn.addr !26
  %3 = trunc i64 %1 to i32
  %4 = icmp ult i32 %3, 16
  %5 = select i1 %4, i32 %3, i32 16, !insn.addr !27
  %6 = call i64* @memcpy(i64* %arg2, i64* %arg1, i32 %5), !insn.addr !28
  %7 = ptrtoint i64* %6 to i64, !insn.addr !28
  ret i64 %7, !insn.addr !29

; uselistorder directives
  uselistorder i32 %3, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i32* %arg3) local_unnamed_addr {
dec_label_pc_11ff:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = call i64* @memset(i64* %arg2, i32 0, i32 32), !insn.addr !30
  %3 = trunc i64 %1 to i32
  %4 = icmp ult i32 %3, 32
  %5 = select i1 %4, i32 %3, i32 32, !insn.addr !31
  %6 = call i64* @memcpy(i64* %arg2, i64* %arg1, i32 %5), !insn.addr !32
  %7 = ptrtoint i64* %6 to i64, !insn.addr !32
  ret i64 %7, !insn.addr !33

; uselistorder directives
  uselistorder i32 %3, { 1, 0 }
  uselistorder i64* (i64*, i64*, i32)* @memcpy, { 1, 0, 2 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1255:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-60 = alloca i32, align 4
  %stack_var_-55 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  store i64 8532478965287118195, i64* %stack_var_-55, align 8, !insn.addr !36
  %1 = bitcast i64* %stack_var_-55 to i8*, !insn.addr !37
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !37
  store i32 %2, i32* %stack_var_-60, align 4, !insn.addr !38
  %3 = call i64 @mdc2(i64* nonnull %stack_var_-55, i64* nonnull %stack_var_-40, i32* nonnull %stack_var_-60), !insn.addr !39
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %5 = icmp eq i64 %0, %4, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %5, label %dec_label_pc_12c7, label %dec_label_pc_12c2, !insn.addr !41

dec_label_pc_12c2:                                ; preds = %dec_label_pc_1255
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12c7, !insn.addr !42

dec_label_pc_12c7:                                ; preds = %dec_label_pc_12c2, %dec_label_pc_1255
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-76 = alloca i32, align 4
  %stack_var_-71 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !46
  %1 = bitcast i64* %stack_var_-71 to i8*, !insn.addr !47
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !47
  store i32 %2, i32* %stack_var_-76, align 4, !insn.addr !48
  %3 = call i64 @sha256(i64* nonnull %stack_var_-71, i64* nonnull %stack_var_-56, i32* nonnull %stack_var_-76), !insn.addr !49
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %5 = icmp eq i64 %0, %4, !insn.addr !50
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %5, label %dec_label_pc_133b, label %dec_label_pc_1336, !insn.addr !51

dec_label_pc_1336:                                ; preds = %dec_label_pc_12c9
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_133b, !insn.addr !52

dec_label_pc_133b:                                ; preds = %dec_label_pc_1336, %dec_label_pc_12c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_133d:
  %0 = call i64 @function_bad(), !insn.addr !54
  %1 = call i64 @function_good(), !insn.addr !55
  ret i64 0, !insn.addr !56

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1360:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 3, 9, 8, 7, 4, 12, 11, 10, 5, 2, 1, 0, 13, 6 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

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
!26 = !{i64 4562}
!27 = !{i64 4580}
!28 = !{i64 4599}
!29 = !{i64 4606}
!30 = !{i64 4648}
!31 = !{i64 4666}
!32 = !{i64 4685}
!33 = !{i64 4692}
!34 = !{i64 4693}
!35 = !{i64 4705}
!36 = !{i64 4730}
!37 = !{i64 4755}
!38 = !{i64 4760}
!39 = !{i64 4781}
!40 = !{i64 4791}
!41 = !{i64 4800}
!42 = !{i64 4802}
!43 = !{i64 4808}
!44 = !{i64 4809}
!45 = !{i64 4821}
!46 = !{i64 4846}
!47 = !{i64 4871}
!48 = !{i64 4876}
!49 = !{i64 4897}
!50 = !{i64 4907}
!51 = !{i64 4916}
!52 = !{i64 4918}
!53 = !{i64 4924}
!54 = !{i64 4938}
!55 = !{i64 4948}
!56 = !{i64 4959}
!57 = !{i64 4972}
