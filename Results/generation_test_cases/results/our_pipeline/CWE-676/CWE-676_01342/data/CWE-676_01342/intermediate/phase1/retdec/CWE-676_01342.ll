source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = constant [13 x i32] %wide-string
@1 = external global i32
@global_var_2008 = constant [13 x i32] %wide-string

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 16360 to i64*), align 8, !insn.addr !1
  %1 = icmp eq i64 %0, 0, !insn.addr !2
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !3
  br i1 %1, label %dec_label_pc_1016, label %dec_label_pc_1014, !insn.addr !3

dec_label_pc_1014:                                ; preds = %dec_label_pc_1000
  call void @__gmon_start__(), !insn.addr !4
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !4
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

define i32 @function_10c0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(i32* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32* @function_1110(i32* %s1, i32* %s2, i32 %n) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32* @wmemmove(i32* %s1, i32* %s2, i32 %n), !insn.addr !13
  ret i32* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4913, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = bitcast i64* %stack_var_-56 to i32*, !insn.addr !31
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !31
  %3 = call i32* @wmemmove(i32* nonnull %1, i32* %2, i32 15), !insn.addr !31
  %4 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %6 = icmp eq i64 %0, %5, !insn.addr !33
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %6, label %dec_label_pc_1270, label %dec_label_pc_126b, !insn.addr !34

dec_label_pc_126b:                                ; preds = %dec_label_pc_1209
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1270, !insn.addr !35

dec_label_pc_1270:                                ; preds = %dec_label_pc_126b, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1272:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !39
  %2 = call i32 @wcslen(i32* %1), !insn.addr !39
  %3 = icmp ult i32 %2, 10
  %4 = bitcast i64* %stack_var_-56 to i32*
  br i1 %3, label %dec_label_pc_12a8, label %dec_label_pc_12e0, !insn.addr !40

dec_label_pc_12a8:                                ; preds = %dec_label_pc_1272
  %5 = add i32 %2, 1, !insn.addr !41
  %6 = call i32* @wmemmove(i32* nonnull %4, i32* %1, i32 %5), !insn.addr !41
  %7 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !42
  br label %dec_label_pc_131a, !insn.addr !43

dec_label_pc_12e0:                                ; preds = %dec_label_pc_1272
  %8 = call i32* @wmemmove(i32* nonnull %4, i32* %1, i32 9), !insn.addr !44
  %9 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !45
  br label %dec_label_pc_131a, !insn.addr !45

dec_label_pc_131a:                                ; preds = %dec_label_pc_12e0, %dec_label_pc_12a8
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %11 = icmp eq i64 %0, %10, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %11, label %dec_label_pc_132f, label %dec_label_pc_132a, !insn.addr !47

dec_label_pc_132a:                                ; preds = %dec_label_pc_131a
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_132f, !insn.addr !48

dec_label_pc_132f:                                ; preds = %dec_label_pc_132a, %dec_label_pc_131a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder i32* %1, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32*, ...)* @wprintf, { 2, 1, 0, 3 }
  uselistorder i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0), { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wmemmove, { 0, 2, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1331:
  %storemerge.reg2mem = alloca i64, !insn.addr !50
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp sgt i32 %0, 1, !insn.addr !52
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !52
  br i1 %1, label %dec_label_pc_1351, label %dec_label_pc_13a7, !insn.addr !52

dec_label_pc_1351:                                ; preds = %dec_label_pc_1331
  %2 = call i64* @malloc(i32 120), !insn.addr !53
  %3 = ptrtoint i64* %2 to i64, !insn.addr !53
  %4 = ptrtoint i8** %argv to i64, !insn.addr !54
  %5 = add i64 %4, 8, !insn.addr !55
  %6 = inttoptr i64 %5 to i64*, !insn.addr !56
  %7 = load i64, i64* %6, align 8, !insn.addr !56
  %8 = bitcast i64* %2 to i32*, !insn.addr !57
  %9 = inttoptr i64 %7 to i8*, !insn.addr !57
  %10 = call i32 @mbstowcs(i32* %8, i8* %9, i32 30), !insn.addr !57
  %11 = call i64 @function_bad(i64 %3), !insn.addr !58
  %12 = call i64 @function_good(i64 %3), !insn.addr !59
  call void @free(i64* %2), !insn.addr !60
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !61
  br label %dec_label_pc_13a7, !insn.addr !61

dec_label_pc_13a7:                                ; preds = %dec_label_pc_1331, %dec_label_pc_1351
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 4, 5, 8, 6, 3, 9, 7 }
  uselistorder label %dec_label_pc_13a7, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 6, 8, 3, 9, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32* @wmemmove(i32*, i32*, i32) local_unnamed_addr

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
!29 = !{i64 4617}
!30 = !{i64 4633}
!31 = !{i64 4667}
!32 = !{i64 4694}
!33 = !{i64 4704}
!34 = !{i64 4713}
!35 = !{i64 4715}
!36 = !{i64 4721}
!37 = !{i64 4722}
!38 = !{i64 4738}
!39 = !{i64 4760}
!40 = !{i64 4774}
!41 = !{i64 4798}
!42 = !{i64 4825}
!43 = !{i64 4830}
!44 = !{i64 4851}
!45 = !{i64 4885}
!46 = !{i64 4895}
!47 = !{i64 4904}
!48 = !{i64 4906}
!49 = !{i64 4912}
!50 = !{i64 4913}
!51 = !{i64 4925}
!52 = !{i64 4936}
!53 = !{i64 4950}
!54 = !{i64 4959}
!55 = !{i64 4963}
!56 = !{i64 4967}
!57 = !{i64 4985}
!58 = !{i64 4997}
!59 = !{i64 5009}
!60 = !{i64 5021}
!61 = !{i64 5026}
!62 = !{i64 5032}
!63 = !{i64 5048}
