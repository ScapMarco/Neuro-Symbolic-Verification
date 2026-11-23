source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [30 x i8] c"Reading %d bytes from buffer\0A\00"
@global_var_2022 = constant [3 x i8] c"%c\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"\0A\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2025 = constant [2 x i8] c"\0A\00"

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

define void @function_1040(i64* %d) local_unnamed_addr {
dec_label_pc_1040:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1050(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1050:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1060:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !8
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !8
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !8
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !8
  %4 = call i64 @__asm_hlt(), !insn.addr !9
  unreachable, !insn.addr !9
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1090:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !10
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10c0:
  ret i64 0, !insn.addr !11
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1100:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !12
  %3 = icmp eq i8 %2, 0, !insn.addr !12
  %4 = icmp eq i1 %3, false, !insn.addr !13
  br i1 %4, label %dec_label_pc_1138, label %dec_label_pc_110d, !insn.addr !13

dec_label_pc_110d:                                ; preds = %dec_label_pc_1100
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !14
  %6 = icmp eq i64 %5, 0, !insn.addr !14
  br i1 %6, label %dec_label_pc_1127, label %dec_label_pc_111b, !insn.addr !15

dec_label_pc_111b:                                ; preds = %dec_label_pc_110d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !16
  %8 = inttoptr i64 %7 to i64*, !insn.addr !17
  call void @__cxa_finalize(i64* %8), !insn.addr !17
  br label %dec_label_pc_1127, !insn.addr !17

dec_label_pc_1127:                                ; preds = %dec_label_pc_111b, %dec_label_pc_110d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !18
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  ret i64 %9, !insn.addr !20

dec_label_pc_1138:                                ; preds = %dec_label_pc_1100
  ret i64 %1, !insn.addr !21
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64 @register_tm_clones(), !insn.addr !22
  ret i64 %0, !insn.addr !22
}

define i64 @read(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1149:
  %storemerge2.reg2mem = alloca i32, !insn.addr !23
  %0 = ptrtoint i64* %arg1 to i64
  %1 = and i64 %arg2, 4294967295, !insn.addr !24
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !25
  %3 = trunc i64 %arg2 to i32, !insn.addr !26
  %4 = icmp sgt i32 %3, 0, !insn.addr !27
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !27
  br i1 %4, label %dec_label_pc_117e, label %dec_label_pc_11ca, !insn.addr !27

dec_label_pc_117e:                                ; preds = %dec_label_pc_1149, %dec_label_pc_1192
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %5 = sext i32 %storemerge2.reload to i64, !insn.addr !28
  %6 = add i64 %5, %0, !insn.addr !29
  %7 = inttoptr i64 %6 to i8*, !insn.addr !30
  %8 = load i8, i8* %7, align 1, !insn.addr !30
  %9 = icmp eq i8 %8, 0, !insn.addr !31
  br i1 %9, label %dec_label_pc_11ca, label %dec_label_pc_1192, !insn.addr !32

dec_label_pc_1192:                                ; preds = %dec_label_pc_117e
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2022, i64 0, i64 0), i8 %8), !insn.addr !33
  %11 = add nuw i32 %storemerge2.reload, 1, !insn.addr !34
  %12 = icmp slt i32 %11, %3, !insn.addr !27
  store i32 %11, i32* %storemerge2.reg2mem, !insn.addr !27
  br i1 %12, label %dec_label_pc_117e, label %dec_label_pc_11ca, !insn.addr !27

dec_label_pc_11ca:                                ; preds = %dec_label_pc_1192, %dec_label_pc_117e, %dec_label_pc_1149
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2025, i64 0, i64 0)), !insn.addr !35
  %14 = sext i32 %13 to i64, !insn.addr !35
  ret i64 %14, !insn.addr !36

; uselistorder directives
  uselistorder i32 %3, { 1, 0 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_117e, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11e1:
  %stack_var_-18 = alloca i64, align 8
  store i64 478560413032, i64* %stack_var_-18, align 8, !insn.addr !37
  %0 = call i64 @read(i64* nonnull %stack_var_-18, i64 15), !insn.addr !38
  ret i64 %0, !insn.addr !39
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1215:
  %stack_var_-18 = alloca i64, align 8
  store i64 478560413032, i64* %stack_var_-18, align 8, !insn.addr !40
  %0 = call i64 @read(i64* nonnull %stack_var_-18, i64 10), !insn.addr !41
  ret i64 %0, !insn.addr !42

; uselistorder directives
  uselistorder i64 (i64*, i64)* @read, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %0 = call i64 @function_bad(), !insn.addr !43
  %1 = call i64 @function_good(), !insn.addr !44
  ret i64 0, !insn.addr !45

; uselistorder directives
  uselistorder i64 0, { 1, 2, 3, 7, 8, 9, 10, 12, 4, 0, 13, 5, 6, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_126c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !46

; uselistorder directives
  uselistorder i32 1, { 1, 4, 5, 7, 2, 0, 6, 3 }
}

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
!6 = !{i64 4164}
!7 = !{i64 4180}
!8 = !{i64 4223}
!9 = !{i64 4229}
!10 = !{i64 4280}
!11 = !{i64 4344}
!12 = !{i64 4356}
!13 = !{i64 4363}
!14 = !{i64 4366}
!15 = !{i64 4377}
!16 = !{i64 4379}
!17 = !{i64 4386}
!18 = !{i64 4391}
!19 = !{i64 4396}
!20 = !{i64 4404}
!21 = !{i64 4408}
!22 = !{i64 4420}
!23 = !{i64 4425}
!24 = !{i64 4447}
!25 = !{i64 4464}
!26 = !{i64 4546}
!27 = !{i64 4549}
!28 = !{i64 4481}
!29 = !{i64 4488}
!30 = !{i64 4491}
!31 = !{i64 4494}
!32 = !{i64 4496}
!33 = !{i64 4534}
!34 = !{i64 4539}
!35 = !{i64 4569}
!36 = !{i64 4576}
!37 = !{i64 4599}
!38 = !{i64 4621}
!39 = !{i64 4628}
!40 = !{i64 4651}
!41 = !{i64 4673}
!42 = !{i64 4680}
!43 = !{i64 4694}
!44 = !{i64 4704}
!45 = !{i64 4715}
!46 = !{i64 4728}
