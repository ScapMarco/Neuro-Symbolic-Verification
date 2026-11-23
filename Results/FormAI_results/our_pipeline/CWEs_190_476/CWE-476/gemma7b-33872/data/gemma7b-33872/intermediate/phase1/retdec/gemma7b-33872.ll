source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [21 x i8] c"Target number found.\00"
@global_var_2019 = constant [25 x i8] c"Target number not found.\00"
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

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_10a0(i32 %size) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i32 @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @rand(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4521, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_11a9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-52.18.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv13.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-52.0.reg2mem = alloca i32, !insn.addr !26
  %storemerge27.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv19.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv16.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv22.reg2mem = alloca i64, !insn.addr !26
  %0 = call i64* @malloc(i32 40), !insn.addr !27
  %1 = ptrtoint i64* %0 to i64, !insn.addr !27
  store i64 0, i64* %indvars.iv22.reg2mem
  br label %dec_label_pc_11cd

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11cd, %dec_label_pc_11a9
  %indvars.iv22.reload = load i64, i64* %indvars.iv22.reg2mem
  %2 = mul i64 %indvars.iv22.reload, 8, !insn.addr !28
  %3 = add i64 %2, %1, !insn.addr !29
  %4 = call i64* @malloc(i32 40), !insn.addr !30
  %5 = ptrtoint i64* %4 to i64, !insn.addr !30
  %6 = inttoptr i64 %3 to i64*, !insn.addr !31
  store i64 %5, i64* %6, align 8, !insn.addr !31
  %indvars.iv.next23 = add nuw nsw i64 %indvars.iv22.reload, 1
  %exitcond24 = icmp eq i64 %indvars.iv.next23, 5
  store i64 %indvars.iv.next23, i64* %indvars.iv22.reg2mem, !insn.addr !32
  store i64 0, i64* %indvars.iv19.reg2mem, !insn.addr !32
  br i1 %exitcond24, label %dec_label_pc_125b.preheader, label %dec_label_pc_11cd, !insn.addr !32

dec_label_pc_120b:                                ; preds = %dec_label_pc_120b, %dec_label_pc_125b.preheader
  %indvars.iv16.reload = load i64, i64* %indvars.iv16.reg2mem
  %7 = call i32 @rand(), !insn.addr !33
  %8 = load i64, i64* %15, align 8, !insn.addr !34
  %9 = mul i64 %indvars.iv16.reload, 4, !insn.addr !35
  %10 = add i64 %8, %9, !insn.addr !36
  %11 = srem i32 %7, 100
  %12 = inttoptr i64 %10 to i32*, !insn.addr !37
  store i32 %11, i32* %12, align 4, !insn.addr !37
  %indvars.iv.next17 = add nuw nsw i64 %indvars.iv16.reload, 1
  %exitcond18 = icmp eq i64 %indvars.iv.next17, 10
  store i64 %indvars.iv.next17, i64* %indvars.iv16.reg2mem, !insn.addr !38
  br i1 %exitcond18, label %dec_label_pc_1261, label %dec_label_pc_120b, !insn.addr !38

dec_label_pc_1261:                                ; preds = %dec_label_pc_120b
  %indvars.iv.next20 = add nuw nsw i64 %indvars.iv19.reload, 1
  %exitcond21 = icmp eq i64 %indvars.iv.next20, 5
  store i64 %indvars.iv.next20, i64* %indvars.iv19.reg2mem, !insn.addr !39
  store i64 0, i64* %indvars.iv13.reg2mem, !insn.addr !39
  store i32 0, i32* %stack_var_-52.18.reg2mem, !insn.addr !39
  br i1 %exitcond21, label %dec_label_pc_12c3.preheader, label %dec_label_pc_125b.preheader, !insn.addr !39

dec_label_pc_125b.preheader:                      ; preds = %dec_label_pc_11cd, %dec_label_pc_1261
  %indvars.iv19.reload = load i64, i64* %indvars.iv19.reg2mem
  %13 = mul i64 %indvars.iv19.reload, 8
  %14 = add i64 %13, %1
  %15 = inttoptr i64 %14 to i64*
  store i64 0, i64* %indvars.iv16.reg2mem
  br label %dec_label_pc_120b

dec_label_pc_128b:                                ; preds = %dec_label_pc_12c3.preheader, %dec_label_pc_12c3
  %storemerge27.reload = load i32, i32* %storemerge27.reg2mem
  %16 = sext i32 %storemerge27.reload to i64, !insn.addr !40
  %17 = mul i64 %16, 4, !insn.addr !41
  %18 = add i64 %17, %28, !insn.addr !42
  %19 = inttoptr i64 %18 to i32*, !insn.addr !43
  %20 = load i32, i32* %19, align 4, !insn.addr !43
  %21 = icmp eq i32 %20, 50, !insn.addr !44
  %22 = icmp eq i1 %21, false, !insn.addr !45
  store i32 1, i32* %stack_var_-52.0.reg2mem, !insn.addr !45
  br i1 %22, label %dec_label_pc_12c3, label %dec_label_pc_12c9, !insn.addr !45

dec_label_pc_12c3:                                ; preds = %dec_label_pc_128b
  %23 = add nuw i32 %storemerge27.reload, 1, !insn.addr !46
  %24 = icmp ult i32 %23, 10, !insn.addr !47
  store i32 %23, i32* %storemerge27.reg2mem, !insn.addr !47
  store i32 %stack_var_-52.18.reload, i32* %stack_var_-52.0.reg2mem, !insn.addr !47
  br i1 %24, label %dec_label_pc_128b, label %dec_label_pc_12c9, !insn.addr !47

dec_label_pc_12c9:                                ; preds = %dec_label_pc_128b, %dec_label_pc_12c3
  %stack_var_-52.0.reload = load i32, i32* %stack_var_-52.0.reg2mem
  %indvars.iv.next14 = add nuw nsw i64 %indvars.iv13.reload, 1
  %exitcond15 = icmp eq i64 %indvars.iv.next14, 5
  store i64 %indvars.iv.next14, i64* %indvars.iv13.reg2mem, !insn.addr !48
  store i32 %stack_var_-52.0.reload, i32* %stack_var_-52.18.reg2mem, !insn.addr !48
  br i1 %exitcond15, label %dec_label_pc_12d3, label %dec_label_pc_12c3.preheader, !insn.addr !48

dec_label_pc_12c3.preheader:                      ; preds = %dec_label_pc_1261, %dec_label_pc_12c9
  %stack_var_-52.18.reload = load i32, i32* %stack_var_-52.18.reg2mem
  %indvars.iv13.reload = load i64, i64* %indvars.iv13.reg2mem
  %25 = mul i64 %indvars.iv13.reload, 8
  %26 = add i64 %25, %1
  %27 = inttoptr i64 %26 to i64*
  %28 = load i64, i64* %27, align 8, !insn.addr !49
  store i32 0, i32* %storemerge27.reg2mem
  br label %dec_label_pc_128b

dec_label_pc_12d3:                                ; preds = %dec_label_pc_12c9
  %29 = icmp eq i32 %stack_var_-52.0.reload, 0, !insn.addr !50
  br i1 %29, label %dec_label_pc_12ea, label %dec_label_pc_12d9, !insn.addr !51

dec_label_pc_12d9:                                ; preds = %dec_label_pc_12d3
  %30 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !52
  br label %dec_label_pc_12f9, !insn.addr !53

dec_label_pc_12ea:                                ; preds = %dec_label_pc_12d3
  %31 = call i32 @puts(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !54
  br label %dec_label_pc_12f9, !insn.addr !54

dec_label_pc_12f9:                                ; preds = %dec_label_pc_12ea, %dec_label_pc_12d9
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1302

dec_label_pc_1302:                                ; preds = %dec_label_pc_1302, %dec_label_pc_12f9
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %32 = mul i64 %indvars.iv.reload, 8, !insn.addr !55
  %33 = add i64 %32, %1, !insn.addr !56
  %34 = inttoptr i64 %33 to i64*, !insn.addr !57
  %35 = load i64, i64* %34, align 8, !insn.addr !57
  %36 = inttoptr i64 %35 to i64*, !insn.addr !58
  call void @free(i64* %36), !insn.addr !58
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 5
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !59
  br i1 %exitcond, label %dec_label_pc_132b, label %dec_label_pc_1302, !insn.addr !59

dec_label_pc_132b:                                ; preds = %dec_label_pc_1302
  call void @free(i64* %0), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 %indvars.iv13.reload, { 1, 0 }
  uselistorder i32 %stack_var_-52.0.reload, { 1, 0 }
  uselistorder i64 %indvars.iv19.reload, { 1, 0 }
  uselistorder i64* %indvars.iv22.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv16.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv19.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge27.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-52.0.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv13.reg2mem, { 0, 2, 1 }
  uselistorder i32* %stack_var_-52.18.reg2mem, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 0, { 2, 1, 0 }
  uselistorder i64 5, { 3, 2, 1, 0 }
  uselistorder i64 1, { 4, 3, 1, 2, 0 }
  uselistorder i64 0, { 6, 0, 8, 9, 10, 11, 3, 1, 2, 4, 13, 7, 5, 14, 12 }
  uselistorder label %dec_label_pc_12c3.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12c9, { 1, 0 }
  uselistorder label %dec_label_pc_125b.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_120b, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1344:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 13, 5, 10, 9, 8, 7, 6, 4, 3, 2, 0, 12, 11 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!26 = !{i64 4521}
!27 = !{i64 4539}
!28 = !{i64 4562}
!29 = !{i64 4574}
!30 = !{i64 4583}
!31 = !{i64 4588}
!32 = !{i64 4599}
!33 = !{i64 4619}
!34 = !{i64 4645}
!35 = !{i64 4654}
!36 = !{i64 4658}
!37 = !{i64 4693}
!38 = !{i64 4703}
!39 = !{i64 4713}
!40 = !{i64 4773}
!41 = !{i64 4776}
!42 = !{i64 4780}
!43 = !{i64 4783}
!44 = !{i64 4785}
!45 = !{i64 4788}
!46 = !{i64 4799}
!47 = !{i64 4807}
!48 = !{i64 4817}
!49 = !{i64 4767}
!50 = !{i64 4819}
!51 = !{i64 4823}
!52 = !{i64 4835}
!53 = !{i64 4840}
!54 = !{i64 4852}
!55 = !{i64 4871}
!56 = !{i64 4883}
!57 = !{i64 4886}
!58 = !{i64 4892}
!59 = !{i64 4905}
!60 = !{i64 4914}
!61 = !{i64 4929}
!62 = !{i64 4944}
