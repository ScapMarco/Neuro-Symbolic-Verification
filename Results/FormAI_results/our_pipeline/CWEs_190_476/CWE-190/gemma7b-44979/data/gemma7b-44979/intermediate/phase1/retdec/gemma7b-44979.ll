source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [29 x i8] c"Total number of students: %d\00"
@global_var_2028 = constant [31 x i8] c"Enter the number of students: \00"
@global_var_2047 = constant [3 x i8] c"%d\00"
@global_var_2050 = constant [32 x i8] c"Enter the seating arrangement: \00"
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

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_10a0(i32 %size) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4680, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @greedy_algorithm(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2008, i64 0, i64 0), i64 0), !insn.addr !26
  %1 = sext i32 %0 to i64, !insn.addr !26
  ret i64 %1, !insn.addr !27
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1248:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %.lcssa.reg2mem = alloca i64, !insn.addr !28
  %storemerge5.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem14 = alloca i64, !insn.addr !28
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %storemerge27.reg2mem = alloca i32, !insn.addr !28
  %.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-36 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !30
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2047, i64 0, i64 0), i64* nonnull %stack_var_-36), !insn.addr !31
  %3 = load i64, i64* %stack_var_-36, align 8, !insn.addr !32
  %sext = mul i64 %3, 42949672960
  %4 = udiv i64 %sext, 1073741824
  %5 = trunc i64 %4 to i32, !insn.addr !33
  %6 = call i64* @malloc(i32 %5), !insn.addr !33
  %7 = ptrtoint i64* %6 to i64, !insn.addr !33
  %8 = load i64, i64* %stack_var_-36, align 8, !insn.addr !34
  %9 = and i64 %8, 4294967295, !insn.addr !34
  %10 = icmp eq i64 %9, 0, !insn.addr !35
  store i64 0, i64* %.reg2mem, !insn.addr !35
  store i32 0, i32* %storemerge27.reg2mem, !insn.addr !35
  br i1 %10, label %dec_label_pc_1302, label %dec_label_pc_12f0.preheader, !insn.addr !35

dec_label_pc_12c2:                                ; preds = %dec_label_pc_12c2, %dec_label_pc_12f0.preheader
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %11 = load i64, i64* %22, align 8, !insn.addr !36
  %12 = mul i64 %indvars.iv9.reload, 4, !insn.addr !37
  %13 = add i64 %11, %12, !insn.addr !38
  %14 = inttoptr i64 %13 to i32*, !insn.addr !39
  store i32 0, i32* %14, align 4, !insn.addr !39
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 10
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !40
  br i1 %exitcond11, label %dec_label_pc_12f6, label %dec_label_pc_12c2, !insn.addr !40

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12c2
  %15 = add i32 %storemerge27.reload, 1, !insn.addr !41
  %16 = load i64, i64* %stack_var_-36, align 8, !insn.addr !34
  %17 = and i64 %16, 4294967295, !insn.addr !34
  %18 = sext i32 %15 to i64, !insn.addr !35
  %19 = icmp sgt i64 %17, %18, !insn.addr !35
  store i64 %18, i64* %.reg2mem, !insn.addr !35
  store i32 %15, i32* %storemerge27.reg2mem, !insn.addr !35
  br i1 %19, label %dec_label_pc_12f0.preheader, label %dec_label_pc_1302, !insn.addr !35

dec_label_pc_12f0.preheader:                      ; preds = %dec_label_pc_1248, %dec_label_pc_12f6
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %20 = mul i64 %.reload, 8, !insn.addr !42
  %21 = add i64 %20, %7, !insn.addr !43
  %22 = inttoptr i64 %21 to i64*, !insn.addr !36
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_12c2

dec_label_pc_1302:                                ; preds = %dec_label_pc_12f6, %dec_label_pc_1248
  %23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !44
  %24 = load i64, i64* %stack_var_-36, align 8, !insn.addr !45
  %25 = and i64 %24, 4294967295, !insn.addr !45
  %26 = icmp eq i64 %25, 0, !insn.addr !46
  store i64 0, i64* %.reg2mem14, !insn.addr !46
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !46
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !46
  br i1 %26, label %dec_label_pc_1379, label %dec_label_pc_1367.preheader, !insn.addr !46

dec_label_pc_1328:                                ; preds = %dec_label_pc_1328, %dec_label_pc_1367.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %27 = load i64, i64* %39, align 8, !insn.addr !47
  %28 = mul i64 %indvars.iv.reload, 4, !insn.addr !48
  %29 = add i64 %27, %28, !insn.addr !49
  %30 = inttoptr i64 %29 to i64*, !insn.addr !50
  %31 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2047, i64 0, i64 0), i64* %30), !insn.addr !50
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !51
  br i1 %exitcond, label %dec_label_pc_136d, label %dec_label_pc_1328, !insn.addr !51

dec_label_pc_136d:                                ; preds = %dec_label_pc_1328
  %32 = add i32 %storemerge5.reload, 1, !insn.addr !52
  %33 = load i64, i64* %stack_var_-36, align 8, !insn.addr !45
  %34 = and i64 %33, 4294967295, !insn.addr !45
  %35 = sext i32 %32 to i64, !insn.addr !46
  %36 = icmp sgt i64 %34, %35, !insn.addr !46
  store i64 %35, i64* %.reg2mem14, !insn.addr !46
  store i32 %32, i32* %storemerge5.reg2mem, !insn.addr !46
  store i64 %34, i64* %.lcssa.reg2mem, !insn.addr !46
  br i1 %36, label %dec_label_pc_1367.preheader, label %dec_label_pc_1379, !insn.addr !46

dec_label_pc_1367.preheader:                      ; preds = %dec_label_pc_1302, %dec_label_pc_136d
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload15 = load i64, i64* %.reg2mem14
  %37 = mul i64 %.reload15, 8, !insn.addr !53
  %38 = add i64 %37, %7, !insn.addr !54
  %39 = inttoptr i64 %38 to i64*, !insn.addr !47
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1328

dec_label_pc_1379:                                ; preds = %dec_label_pc_136d, %dec_label_pc_1302
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %40 = call i64 @greedy_algorithm(i64 %7, i64 %.lcssa.reload), !insn.addr !55
  %41 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %42 = icmp eq i64 %0, %41, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %42, label %dec_label_pc_13a3, label %dec_label_pc_139e, !insn.addr !57

dec_label_pc_139e:                                ; preds = %dec_label_pc_1379
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_13a3, !insn.addr !58

dec_label_pc_13a3:                                ; preds = %dec_label_pc_139e, %dec_label_pc_1379
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder i64 %7, { 2, 0, 1 }
  uselistorder i64* %stack_var_-36, { 3, 1, 4, 0, 5, 2 }
  uselistorder i64* %indvars.iv9.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge27.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %.reg2mem14, { 0, 2, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 0, 2, 1 }
  uselistorder i64 10, { 1, 0 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i32 0, { 0, 2, 1 }
  uselistorder i64 4294967295, { 2, 1, 3, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 2, 1, 3 }
  uselistorder i64 0, { 0, 3, 1, 2, 9, 11, 12, 5, 4, 10, 13, 14, 15, 16, 8, 17, 18, 20, 7, 6, 21, 19 }
  uselistorder label %dec_label_pc_1367.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1328, { 1, 0 }
  uselistorder label %dec_label_pc_12f0.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12c2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 13, 14, 11, 9, 8, 7, 6, 5, 4, 3, 2, 0, 12, 10 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!26 = !{i64 4672}
!27 = !{i64 4679}
!28 = !{i64 4680}
!29 = !{i64 4692}
!30 = !{i64 4722}
!31 = !{i64 4749}
!32 = !{i64 4754}
!33 = !{i64 4775}
!34 = !{i64 4858}
!35 = !{i64 4864}
!36 = !{i64 4822}
!37 = !{i64 4831}
!38 = !{i64 4835}
!39 = !{i64 4838}
!40 = !{i64 4852}
!41 = !{i64 4854}
!42 = !{i64 4807}
!43 = !{i64 4819}
!44 = !{i64 4881}
!45 = !{i64 4977}
!46 = !{i64 4983}
!47 = !{i64 4924}
!48 = !{i64 4933}
!49 = !{i64 4937}
!50 = !{i64 4958}
!51 = !{i64 4971}
!52 = !{i64 4973}
!53 = !{i64 4909}
!54 = !{i64 4921}
!55 = !{i64 4997}
!56 = !{i64 5011}
!57 = !{i64 5020}
!58 = !{i64 5022}
!59 = !{i64 5028}
!60 = !{i64 5044}
