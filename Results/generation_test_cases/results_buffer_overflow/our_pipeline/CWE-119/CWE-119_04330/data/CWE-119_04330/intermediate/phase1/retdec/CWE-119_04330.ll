source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [30 x i8] c"Reading %d bytes from buffer\0A\00"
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1060(i32 %c) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1070(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4688, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @read(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge2.reg2mem = alloca i32, !insn.addr !24
  %0 = ptrtoint i64* %arg1 to i64
  %1 = and i64 %arg2, 4294967295, !insn.addr !25
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !26
  %3 = trunc i64 %arg2 to i32, !insn.addr !27
  %4 = icmp sgt i32 %3, 0, !insn.addr !28
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !28
  br i1 %4, label %dec_label_pc_119e, label %dec_label_pc_11db, !insn.addr !28

dec_label_pc_119e:                                ; preds = %dec_label_pc_1169, %dec_label_pc_11b2
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %5 = sext i32 %storemerge2.reload to i64, !insn.addr !29
  %6 = add i64 %5, %0, !insn.addr !30
  %7 = inttoptr i64 %6 to i8*, !insn.addr !31
  %8 = load i8, i8* %7, align 1, !insn.addr !31
  %9 = icmp eq i8 %8, 0, !insn.addr !32
  br i1 %9, label %dec_label_pc_11db, label %dec_label_pc_11b2, !insn.addr !33

dec_label_pc_11b2:                                ; preds = %dec_label_pc_119e
  %10 = sext i8 %8 to i32, !insn.addr !34
  %11 = call i32 @putchar(i32 %10), !insn.addr !35
  %12 = add nuw i32 %storemerge2.reload, 1, !insn.addr !36
  %13 = icmp slt i32 %12, %3, !insn.addr !28
  store i32 %12, i32* %storemerge2.reg2mem, !insn.addr !28
  br i1 %13, label %dec_label_pc_119e, label %dec_label_pc_11db, !insn.addr !28

dec_label_pc_11db:                                ; preds = %dec_label_pc_11b2, %dec_label_pc_119e, %dec_label_pc_1169
  %14 = call i32 @putchar(i32 10), !insn.addr !37
  %15 = sext i32 %14 to i64, !insn.addr !37
  ret i64 %15, !insn.addr !38

; uselistorder directives
  uselistorder i32 %3, { 1, 0 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder label %dec_label_pc_119e, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11e8:
  %stack_var_-18 = alloca i64, align 8
  store i64 4050765991979987505, i64* %stack_var_-18, align 8, !insn.addr !39
  %0 = call i64 @read(i64* nonnull %stack_var_-18, i64 15), !insn.addr !40
  ret i64 %0, !insn.addr !41
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_121c:
  %stack_var_-18 = alloca i64, align 8
  store i64 4050765991979987505, i64* %stack_var_-18, align 8, !insn.addr !42
  %0 = call i64 @read(i64* nonnull %stack_var_-18, i64 10), !insn.addr !43
  ret i64 %0, !insn.addr !44

; uselistorder directives
  uselistorder i64 (i64*, i64)* @read, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1250:
  %0 = call i64 @function_bad(), !insn.addr !45
  %1 = call i64 @function_good(), !insn.addr !46
  ret i64 0, !insn.addr !47

; uselistorder directives
  uselistorder i64 0, { 1, 3, 4, 6, 2, 0, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1274:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !48

; uselistorder directives
  uselistorder i32 1, { 1, 4, 5, 7, 2, 0, 6, 3 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4479}
!26 = !{i64 4496}
!27 = !{i64 4563}
!28 = !{i64 4566}
!29 = !{i64 4513}
!30 = !{i64 4520}
!31 = !{i64 4523}
!32 = !{i64 4526}
!33 = !{i64 4528}
!34 = !{i64 4549}
!35 = !{i64 4551}
!36 = !{i64 4556}
!37 = !{i64 4576}
!38 = !{i64 4583}
!39 = !{i64 4606}
!40 = !{i64 4628}
!41 = !{i64 4635}
!42 = !{i64 4658}
!43 = !{i64 4680}
!44 = !{i64 4687}
!45 = !{i64 4701}
!46 = !{i64 4711}
!47 = !{i64 4722}
!48 = !{i64 4736}
