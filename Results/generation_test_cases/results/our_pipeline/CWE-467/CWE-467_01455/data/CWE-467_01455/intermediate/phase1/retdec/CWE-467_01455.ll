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

define i32 @function_10a0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10c0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32* @function_10d0(i32* %s1, i32* %s2, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32* @wmemmove(i32* %s1, i32* %s2, i32 %n), !insn.addr !11
  ret i32* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4763, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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
  %0 = call i64* @malloc(i32 40), !insn.addr !28
  %1 = ptrtoint i64* %0 to i64, !insn.addr !28
  %2 = icmp eq i64* %0, null, !insn.addr !29
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !30
  br i1 %2, label %dec_label_pc_1230, label %dec_label_pc_11ee, !insn.addr !30

dec_label_pc_11ee:                                ; preds = %dec_label_pc_11c9
  %3 = bitcast i64* %0 to i32*
  %4 = inttoptr i64 %arg1 to i32*, !insn.addr !31
  %5 = call i32* @wmemmove(i32* %3, i32* %4, i32 8), !insn.addr !31
  %6 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  call void @free(i64* nonnull %0), !insn.addr !33
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1230, !insn.addr !34

dec_label_pc_1230:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_11ee
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1230, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1232:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %0 = call i64* @malloc(i32 40), !insn.addr !37
  %1 = ptrtoint i64* %0 to i64, !insn.addr !37
  %2 = icmp eq i64* %0, null, !insn.addr !38
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %2, label %dec_label_pc_1299, label %dec_label_pc_1257, !insn.addr !39

dec_label_pc_1257:                                ; preds = %dec_label_pc_1232
  %3 = bitcast i64* %0 to i32*
  %4 = inttoptr i64 %arg1 to i32*, !insn.addr !40
  %5 = call i32* @wmemmove(i32* %3, i32* %4, i32 10), !insn.addr !40
  %6 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !41
  call void @free(i64* nonnull %0), !insn.addr !42
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_1299, !insn.addr !43

dec_label_pc_1299:                                ; preds = %dec_label_pc_1232, %dec_label_pc_1257
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1, 3 }
  uselistorder i32 (i32*, ...)* @wprintf, { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wmemmove, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1299, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_129b:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %0 = trunc i64 %argc to i32, !insn.addr !46
  %1 = icmp sgt i32 %0, 1, !insn.addr !47
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %1, label %dec_label_pc_12bb, label %dec_label_pc_131f, !insn.addr !47

dec_label_pc_12bb:                                ; preds = %dec_label_pc_129b
  %2 = call i64* @malloc(i32 40), !insn.addr !48
  %3 = icmp eq i64* %2, null, !insn.addr !49
  %4 = icmp eq i1 %3, false, !insn.addr !50
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %4, label %dec_label_pc_12d7, label %dec_label_pc_131f, !insn.addr !50

dec_label_pc_12d7:                                ; preds = %dec_label_pc_12bb
  %5 = bitcast i64* %2 to i32*
  %6 = ptrtoint i8** %argv to i64, !insn.addr !51
  %7 = add i64 %6, 8, !insn.addr !52
  %8 = inttoptr i64 %7 to i64*, !insn.addr !53
  %9 = load i64, i64* %8, align 8, !insn.addr !53
  %10 = inttoptr i64 %9 to i8*, !insn.addr !54
  %11 = call i32 @mbstowcs(i32* %5, i8* %10, i32 10), !insn.addr !54
  %12 = ptrtoint i64* %2 to i64, !insn.addr !55
  %13 = call i64 @function_bad(i64 %12), !insn.addr !56
  %14 = call i64 @function_good(i64 %12), !insn.addr !57
  call void @free(i64* %2), !insn.addr !58
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_131f, !insn.addr !59

dec_label_pc_131f:                                ; preds = %dec_label_pc_12bb, %dec_label_pc_129b, %dec_label_pc_12d7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64* %2, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 2, 3, 6, 4, 1, 7, 5 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_131f, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1324:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32* @wmemmove(i32*, i32*, i32) local_unnamed_addr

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
!31 = !{i64 4609}
!32 = !{i64 4636}
!33 = !{i64 4648}
!34 = !{i64 4653}
!35 = !{i64 4657}
!36 = !{i64 4658}
!37 = !{i64 4679}
!38 = !{i64 4688}
!39 = !{i64 4693}
!40 = !{i64 4714}
!41 = !{i64 4741}
!42 = !{i64 4753}
!43 = !{i64 4758}
!44 = !{i64 4762}
!45 = !{i64 4763}
!46 = !{i64 4775}
!47 = !{i64 4786}
!48 = !{i64 4800}
!49 = !{i64 4809}
!50 = !{i64 4814}
!51 = !{i64 4823}
!52 = !{i64 4827}
!53 = !{i64 4831}
!54 = !{i64 4849}
!55 = !{i64 4854}
!56 = !{i64 4861}
!57 = !{i64 4873}
!58 = !{i64 4885}
!59 = !{i64 4890}
!60 = !{i64 4896}
!61 = !{i64 4912}
