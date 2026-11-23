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

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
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
  %3 = call i32 @__libc_start_main(i64 4663, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %0 = call i64* @malloc(i32 8), !insn.addr !26
  %1 = bitcast i64* %0 to i8*, !insn.addr !27
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %3 = call i8* @strcpy(i8* %1, i8* %2), !insn.addr !27
  call void @free(i64* %0), !insn.addr !28
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !29
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %1 = call i32 @strlen(i8* %0), !insn.addr !30
  %2 = add i32 %1, 1, !insn.addr !31
  %3 = call i64* @malloc(i32 %2), !insn.addr !32
  %4 = bitcast i64* %3 to i8*, !insn.addr !33
  %5 = call i8* @strcpy(i8* %4, i8* %0), !insn.addr !33
  call void @free(i64* %3), !insn.addr !34
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !35

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 2, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1237:
  %storemerge.reg2mem = alloca i64, !insn.addr !36
  %0 = trunc i64 %argc to i32, !insn.addr !37
  %1 = icmp sgt i32 %0, 1, !insn.addr !38
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !38
  br i1 %1, label %dec_label_pc_1257, label %dec_label_pc_1282, !insn.addr !38

dec_label_pc_1257:                                ; preds = %dec_label_pc_1237
  %2 = ptrtoint i8** %argv to i64, !insn.addr !39
  %3 = add i64 %2, 8, !insn.addr !40
  %4 = inttoptr i64 %3 to i64*, !insn.addr !41
  %5 = load i64, i64* %4, align 8, !insn.addr !41
  %6 = call i64 @function_bad(i64 %5), !insn.addr !42
  %7 = load i64, i64* %4, align 8, !insn.addr !43
  %8 = call i64 @function_good(i64 %7), !insn.addr !44
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !45
  br label %dec_label_pc_1282, !insn.addr !45

dec_label_pc_1282:                                ; preds = %dec_label_pc_1237, %dec_label_pc_1257
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !46

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 2, 1, 5, 3 }
  uselistorder label %dec_label_pc_1282, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1284:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !47

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 4, 0, 6, 3 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!26 = !{i64 4542}
!27 = !{i64 4565}
!28 = !{i64 4577}
!29 = !{i64 4584}
!30 = !{i64 4608}
!31 = !{i64 4613}
!32 = !{i64 4620}
!33 = !{i64 4643}
!34 = !{i64 4655}
!35 = !{i64 4662}
!36 = !{i64 4663}
!37 = !{i64 4675}
!38 = !{i64 4686}
!39 = !{i64 4695}
!40 = !{i64 4699}
!41 = !{i64 4703}
!42 = !{i64 4709}
!43 = !{i64 4722}
!44 = !{i64 4728}
!45 = !{i64 4733}
!46 = !{i64 4739}
!47 = !{i64 4752}
