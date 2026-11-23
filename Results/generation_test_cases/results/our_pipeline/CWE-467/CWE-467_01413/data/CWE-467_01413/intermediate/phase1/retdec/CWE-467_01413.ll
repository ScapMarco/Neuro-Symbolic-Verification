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

define void @function_1080(i64* %ptr) local_unnamed_addr {
dec_label_pc_1080:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_1090(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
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
  %3 = call i32 @__libc_start_main(i64 5017, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !27
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %2 = call i64* @malloc(i32 100), !insn.addr !29
  %3 = bitcast i64* %2 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !30
  %6 = add i64 %0, -1, !insn.addr !31
  %7 = and i64 %6, -16, !insn.addr !32
  %8 = inttoptr i64 %7 to i8*, !insn.addr !33
  %9 = call i8* @strcpy(i8* %8, i8* %3), !insn.addr !33
  call void @free(i64* %2), !insn.addr !34
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %11 = icmp eq i64 %1, %10, !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %11, label %dec_label_pc_129f, label %dec_label_pc_129a, !insn.addr !36

dec_label_pc_129a:                                ; preds = %dec_label_pc_11a9
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_129f, !insn.addr !37

dec_label_pc_129f:                                ; preds = %dec_label_pc_129a, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a1:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !40
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %2 = call i64* @malloc(i32 100), !insn.addr !42
  %3 = bitcast i64* %2 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !43
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !43
  %6 = add i64 %0, -97, !insn.addr !44
  %7 = and i64 %6, -16, !insn.addr !45
  %8 = inttoptr i64 %7 to i8*, !insn.addr !46
  %9 = call i8* @strcpy(i8* %8, i8* %3), !insn.addr !46
  call void @free(i64* %2), !insn.addr !47
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %11 = icmp eq i64 %1, %10, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %11, label %dec_label_pc_1397, label %dec_label_pc_1392, !insn.addr !49

dec_label_pc_1392:                                ; preds = %dec_label_pc_12a1
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_1397, !insn.addr !50

dec_label_pc_1397:                                ; preds = %dec_label_pc_1392, %dec_label_pc_12a1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 1, 3, 2, 0, 4 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1399:
  %storemerge.reg2mem = alloca i64, !insn.addr !52
  %0 = trunc i64 %argc to i32, !insn.addr !53
  %1 = icmp sgt i32 %0, 1, !insn.addr !54
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !54
  br i1 %1, label %dec_label_pc_13b9, label %dec_label_pc_13e4, !insn.addr !54

dec_label_pc_13b9:                                ; preds = %dec_label_pc_1399
  %2 = ptrtoint i8** %argv to i64, !insn.addr !55
  %3 = add i64 %2, 8, !insn.addr !56
  %4 = inttoptr i64 %3 to i64*, !insn.addr !57
  %5 = load i64, i64* %4, align 8, !insn.addr !57
  %6 = call i64 @function_bad(i64 %5), !insn.addr !58
  %7 = load i64, i64* %4, align 8, !insn.addr !59
  %8 = call i64 @function_good(i64 %7), !insn.addr !60
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !61
  br label %dec_label_pc_13e4, !insn.addr !61

dec_label_pc_13e4:                                ; preds = %dec_label_pc_1399, %dec_label_pc_13b9
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_13e4, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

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
!27 = !{i64 4529}
!28 = !{i64 4537}
!29 = !{i64 4557}
!30 = !{i64 4580}
!31 = !{i64 4699}
!32 = !{i64 4703}
!33 = !{i64 4729}
!34 = !{i64 4741}
!35 = !{i64 4751}
!36 = !{i64 4760}
!37 = !{i64 4762}
!38 = !{i64 4768}
!39 = !{i64 4769}
!40 = !{i64 4777}
!41 = !{i64 4785}
!42 = !{i64 4805}
!43 = !{i64 4828}
!44 = !{i64 4947}
!45 = !{i64 4951}
!46 = !{i64 4977}
!47 = !{i64 4989}
!48 = !{i64 4999}
!49 = !{i64 5008}
!50 = !{i64 5010}
!51 = !{i64 5016}
!52 = !{i64 5017}
!53 = !{i64 5029}
!54 = !{i64 5040}
!55 = !{i64 5049}
!56 = !{i64 5053}
!57 = !{i64 5057}
!58 = !{i64 5063}
!59 = !{i64 5076}
!60 = !{i64 5082}
!61 = !{i64 5087}
!62 = !{i64 5093}
!63 = !{i64 5108}
