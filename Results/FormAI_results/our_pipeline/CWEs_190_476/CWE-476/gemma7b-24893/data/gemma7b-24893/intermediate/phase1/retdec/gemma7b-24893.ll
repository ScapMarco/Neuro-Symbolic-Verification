source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2024 = constant i64 -15049565408724
@global_var_2004 = local_unnamed_addr constant i64 -2150468643248348632
@global_var_200a = local_unnamed_addr constant i64 -2150468643231571416
@global_var_2010 = local_unnamed_addr constant i64 -2150468643214794200
@global_var_2016 = local_unnamed_addr constant i64 -2150468643198016984
@global_var_201c = local_unnamed_addr constant i64 11822127910019624
@global_var_2022 = constant i64 -986288318626136022
@global_var_20b8 = constant [24 x i8] c"Generating ASCII art...\00"
@global_var_20d0 = constant [14 x i8] c"Hello, world!\00"
@0 = external global i32
@global_var_320 = constant i32 1768697188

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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0(i32 %seed) local_unnamed_addr {
dec_label_pc_10c0:
  call void @srand(i32 %seed), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(i32* %timer) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @time(i32* %timer), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @rand(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4901, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @text_to_ascii(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11e9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !28
  %storemerge3.reg2mem = alloca i32, !insn.addr !28
  %0 = trunc i64 %arg2 to i32, !insn.addr !29
  %1 = icmp sgt i32 %0, 0, !insn.addr !30
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !30
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %1, label %dec_label_pc_1204, label %dec_label_pc_1321, !insn.addr !30

dec_label_pc_1204:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_12f3
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %2 = sext i32 %storemerge3.reload to i64, !insn.addr !31
  %3 = mul i64 %2, 8, !insn.addr !32
  %4 = add i64 %3, %arg1, !insn.addr !33
  %5 = inttoptr i64 %4 to i64*, !insn.addr !34
  %6 = load i64, i64* %5, align 8, !insn.addr !34
  %7 = inttoptr i64 %6 to i8*, !insn.addr !35
  %8 = load i8, i8* %7, align 1, !insn.addr !35
  %9 = sext i8 %8 to i64, !insn.addr !36
  %10 = add nsw i64 %9, 4294967231, !insn.addr !36
  %11 = trunc i64 %10 to i32, !insn.addr !37
  %12 = icmp ult i32 %11, 37
  br i1 %12, label %dec_label_pc_122d, label %dec_label_pc_12f3, !insn.addr !38

dec_label_pc_122d:                                ; preds = %dec_label_pc_1204
  %13 = mul i64 %10, 4, !insn.addr !36
  %14 = and i64 %13, 17179869180, !insn.addr !39
  %15 = add i64 %14, ptrtoint (i64* @global_var_2024 to i64), !insn.addr !40
  %16 = inttoptr i64 %15 to i32*, !insn.addr !40
  %17 = load i32, i32* %16, align 4, !insn.addr !40
  %18 = sext i32 %17 to i64, !insn.addr !41
  %19 = add i64 %18, ptrtoint (i64* @global_var_2024 to i64), !insn.addr !42
  ret i64 %19, !insn.addr !43

dec_label_pc_12f3:                                ; preds = %dec_label_pc_1204
  store i64 ptrtoint (i64* @global_var_2022 to i64), i64* %5, align 8, !insn.addr !44
  %20 = add nuw i32 %storemerge3.reload, 1, !insn.addr !45
  %21 = icmp slt i32 %20, %0, !insn.addr !30
  store i32 %20, i32* %storemerge3.reg2mem, !insn.addr !30
  br i1 %21, label %dec_label_pc_1204, label %dec_label_pc_1315.dec_label_pc_1321_crit_edge, !insn.addr !30

dec_label_pc_1315.dec_label_pc_1321_crit_edge:    ; preds = %dec_label_pc_12f3
  %phitmp = zext i32 %20 to i64
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1321

dec_label_pc_1321:                                ; preds = %dec_label_pc_1315.dec_label_pc_1321_crit_edge, %dec_label_pc_11e9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !46

; uselistorder directives
  uselistorder i32 %20, { 1, 0, 2 }
  uselistorder i32 %0, { 1, 0 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64 ptrtoint (i64* @global_var_2024 to i64), { 1, 0 }
  uselistorder label %dec_label_pc_1204, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1325:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !47
  %indvars.iv8.reg2mem = alloca i64, !insn.addr !47
  %indvars.iv11.reg2mem = alloca i64, !insn.addr !47
  %indvars.iv15.reg2mem = alloca i64, !insn.addr !47
  %0 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !48
  %1 = ptrtoint i64* %0 to i64, !insn.addr !48
  store i64 0, i64* %indvars.iv15.reg2mem
  br label %dec_label_pc_1349

dec_label_pc_1349:                                ; preds = %dec_label_pc_1349, %dec_label_pc_1325
  %indvars.iv15.reload = load i64, i64* %indvars.iv15.reg2mem
  %2 = mul i64 %indvars.iv15.reload, 8, !insn.addr !49
  %3 = add i64 %2, %1, !insn.addr !50
  %4 = call i64* @malloc(i32 100), !insn.addr !51
  %5 = ptrtoint i64* %4 to i64, !insn.addr !51
  %6 = inttoptr i64 %3 to i64*, !insn.addr !52
  store i64 %5, i64* %6, align 8, !insn.addr !52
  %indvars.iv.next16 = add nuw nsw i64 %indvars.iv15.reload, 1
  %exitcond17 = icmp eq i64 %indvars.iv.next16, 100
  store i64 %indvars.iv.next16, i64* %indvars.iv15.reg2mem, !insn.addr !53
  br i1 %exitcond17, label %dec_label_pc_1375, label %dec_label_pc_1349, !insn.addr !53

dec_label_pc_1375:                                ; preds = %dec_label_pc_1349
  %7 = call i32 @time(i32* null), !insn.addr !54
  call void @srand(i32 %7), !insn.addr !55
  %8 = call i32 @rand(), !insn.addr !56
  %9 = srem i32 %8, 100
  %10 = call i32 @puts(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_20b8, i64 0, i64 0)), !insn.addr !57
  %11 = icmp sgt i32 %9, 0
  %wide.trip.count13 = zext i32 %9 to i64
  store i64 0, i64* %indvars.iv11.reg2mem, !insn.addr !58
  br i1 %11, label %dec_label_pc_13c9, label %dec_label_pc_13f3.thread, !insn.addr !58

dec_label_pc_13f3.thread:                         ; preds = %dec_label_pc_1375
  %12 = call i64 @text_to_ascii(i64 %1, i64 %wide.trip.count13), !insn.addr !59
  br label %dec_label_pc_1464.preheader

dec_label_pc_13c9:                                ; preds = %dec_label_pc_1375, %dec_label_pc_13c9
  %indvars.iv11.reload = load i64, i64* %indvars.iv11.reg2mem
  %13 = mul i64 %indvars.iv11.reload, 8, !insn.addr !60
  %14 = add i64 %13, %1, !insn.addr !61
  %15 = inttoptr i64 %14 to i64*, !insn.addr !62
  store i64 ptrtoint ([14 x i8]* @global_var_20d0 to i64), i64* %15, align 8, !insn.addr !62
  %indvars.iv.next12 = add nuw nsw i64 %indvars.iv11.reload, 1
  %exitcond14 = icmp eq i64 %indvars.iv.next12, %wide.trip.count13
  store i64 %indvars.iv.next12, i64* %indvars.iv11.reg2mem, !insn.addr !58
  br i1 %exitcond14, label %dec_label_pc_140d.preheader, label %dec_label_pc_13c9, !insn.addr !58

dec_label_pc_140d.preheader:                      ; preds = %dec_label_pc_13c9
  %16 = call i64 @text_to_ascii(i64 %1, i64 %wide.trip.count13), !insn.addr !59
  store i64 0, i64* %indvars.iv8.reg2mem
  br label %dec_label_pc_140d

dec_label_pc_140d:                                ; preds = %dec_label_pc_140d.preheader, %dec_label_pc_140d
  %indvars.iv8.reload = load i64, i64* %indvars.iv8.reg2mem
  %17 = mul i64 %indvars.iv8.reload, 8, !insn.addr !63
  %18 = add i64 %17, %1, !insn.addr !64
  %19 = inttoptr i64 %18 to i64*, !insn.addr !65
  %20 = load i64, i64* %19, align 8, !insn.addr !65
  %21 = inttoptr i64 %20 to i8*, !insn.addr !66
  %22 = call i32 @puts(i8* %21), !insn.addr !66
  %indvars.iv.next9 = add nuw nsw i64 %indvars.iv8.reload, 1
  %exitcond10 = icmp eq i64 %indvars.iv.next9, %wide.trip.count13
  store i64 %indvars.iv.next9, i64* %indvars.iv8.reg2mem, !insn.addr !67
  br i1 %exitcond10, label %dec_label_pc_1464.preheader, label %dec_label_pc_140d, !insn.addr !67

dec_label_pc_1464.preheader:                      ; preds = %dec_label_pc_140d, %dec_label_pc_13f3.thread
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1441

dec_label_pc_1441:                                ; preds = %dec_label_pc_1441, %dec_label_pc_1464.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %23 = mul i64 %indvars.iv.reload, 8, !insn.addr !68
  %24 = add i64 %23, %1, !insn.addr !69
  %25 = inttoptr i64 %24 to i64*, !insn.addr !70
  %26 = load i64, i64* %25, align 8, !insn.addr !70
  %27 = inttoptr i64 %26 to i64*, !insn.addr !71
  call void @free(i64* %27), !insn.addr !71
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 100
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !72
  br i1 %exitcond, label %dec_label_pc_146a, label %dec_label_pc_1441, !insn.addr !72

dec_label_pc_146a:                                ; preds = %dec_label_pc_1441
  call void @free(i64* %0), !insn.addr !73
  ret i64 0, !insn.addr !74

; uselistorder directives
  uselistorder i64 %wide.trip.count13, { 2, 1, 3, 0 }
  uselistorder i32 %9, { 1, 0 }
  uselistorder i64 %1, { 0, 1, 5, 2, 4, 3 }
  uselistorder i64* %indvars.iv15.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv11.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv8.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64 (i64, i64)* @text_to_ascii, { 1, 0 }
  uselistorder i32 0, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 100, { 1, 0 }
  uselistorder i64 1, { 3, 2, 1, 0 }
  uselistorder i64 0, { 6, 0, 1, 2, 8, 9, 3, 4, 11, 7, 5, 12, 10 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_140d, { 1, 0 }
  uselistorder label %dec_label_pc_13c9, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1484:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !75

; uselistorder directives
  uselistorder i32 1, { 1, 5, 4, 3, 2, 10, 7, 6, 0, 9, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4888}
!30 = !{i64 4891}
!31 = !{i64 4615}
!32 = !{i64 4617}
!33 = !{i64 4629}
!34 = !{i64 4632}
!35 = !{i64 4635}
!36 = !{i64 4641}
!37 = !{i64 4644}
!38 = !{i64 4647}
!39 = !{i64 4653}
!40 = !{i64 4670}
!41 = !{i64 4673}
!42 = !{i64 4682}
!43 = !{i64 4685}
!44 = !{i64 4878}
!45 = !{i64 4881}
!46 = !{i64 4900}
!47 = !{i64 4901}
!48 = !{i64 4919}
!49 = !{i64 4942}
!50 = !{i64 4954}
!51 = !{i64 4963}
!52 = !{i64 4968}
!53 = !{i64 4979}
!54 = !{i64 4986}
!55 = !{i64 4993}
!56 = !{i64 4998}
!57 = !{i64 5051}
!58 = !{i64 5105}
!59 = !{i64 5119}
!60 = !{i64 5070}
!61 = !{i64 5082}
!62 = !{i64 5092}
!63 = !{i64 5138}
!64 = !{i64 5150}
!65 = !{i64 5153}
!66 = !{i64 5159}
!67 = !{i64 5174}
!68 = !{i64 5190}
!69 = !{i64 5202}
!70 = !{i64 5205}
!71 = !{i64 5211}
!72 = !{i64 5224}
!73 = !{i64 5233}
!74 = !{i64 5248}
!75 = !{i64 5264}
