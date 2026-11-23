source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%d\0A\00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4892, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @create_tower(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv.next5.reg2mem = alloca i64, !insn.addr !25
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = call i64* @malloc(i32 16), !insn.addr !27
  %2 = ptrtoint i64* %1 to i64, !insn.addr !27
  %3 = bitcast i64* %1 to i32*, !insn.addr !28
  store i32 %0, i32* %3, align 4, !insn.addr !28
  %4 = mul i32 %0, 4, !insn.addr !29
  %5 = call i64* @malloc(i32 %4), !insn.addr !29
  %6 = ptrtoint i64* %5 to i64, !insn.addr !29
  %7 = add i64 %2, 8, !insn.addr !30
  %8 = inttoptr i64 %7 to i64*, !insn.addr !30
  store i64 %6, i64* %8, align 8, !insn.addr !30
  %9 = icmp sgt i32 %0, 0, !insn.addr !31
  br i1 %9, label %dec_label_pc_11d4.preheader, label %dec_label_pc_11fa, !insn.addr !31

dec_label_pc_11d4.preheader:                      ; preds = %dec_label_pc_1189
  %10 = bitcast i64* %5 to i32*, !insn.addr !32
  store i32 0, i32* %10, align 4, !insn.addr !32
  %wide.trip.count = and i64 %arg1, 4294967295
  %exitcond4 = icmp eq i64 %wide.trip.count, 1
  store i64 1, i64* %indvars.iv.next5.reg2mem, !insn.addr !31
  br i1 %exitcond4, label %dec_label_pc_11fa, label %dec_label_pc_11d4.dec_label_pc_11d4_crit_edge, !insn.addr !31

dec_label_pc_11d4.dec_label_pc_11d4_crit_edge:    ; preds = %dec_label_pc_11d4.preheader, %dec_label_pc_11d4.dec_label_pc_11d4_crit_edge
  %indvars.iv.next5.reload = load i64, i64* %indvars.iv.next5.reg2mem
  %.pre = load i64, i64* %8, align 8
  %11 = mul i64 %indvars.iv.next5.reload, 4, !insn.addr !33
  %12 = add i64 %11, %.pre, !insn.addr !34
  %13 = inttoptr i64 %12 to i32*, !insn.addr !32
  %14 = trunc i64 %indvars.iv.next5.reload to i32
  store i32 %14, i32* %13, align 4, !insn.addr !32
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next5.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.next5.reg2mem, !insn.addr !31
  br i1 %exitcond, label %dec_label_pc_11fa, label %dec_label_pc_11d4.dec_label_pc_11d4_crit_edge, !insn.addr !31

dec_label_pc_11fa:                                ; preds = %dec_label_pc_11d4.preheader, %dec_label_pc_11d4.dec_label_pc_11d4_crit_edge, %dec_label_pc_1189
  ret i64 %2, !insn.addr !35

; uselistorder directives
  uselistorder i64 %indvars.iv.next5.reload, { 1, 0, 2 }
  uselistorder i64 %wide.trip.count, { 1, 0 }
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next5.reg2mem, { 2, 0, 1 }
  uselistorder i64 1, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_11fa, { 1, 0, 2 }
  uselistorder label %dec_label_pc_11d4.dec_label_pc_11d4_crit_edge, { 1, 0 }
}

define i64 @destroy_tower(i64 %arg1) local_unnamed_addr {
dec_label_pc_1200:
  %0 = add i64 %arg1, 8, !insn.addr !36
  %1 = inttoptr i64 %0 to i64*, !insn.addr !36
  %2 = load i64, i64* %1, align 8, !insn.addr !36
  %3 = inttoptr i64 %2 to i64*, !insn.addr !37
  call void @free(i64* %3), !insn.addr !37
  %4 = inttoptr i64 %arg1 to i64*, !insn.addr !38
  call void @free(i64* %4), !insn.addr !38
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !39

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
}

define i64 @move_disk(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_122f:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %rsi = alloca i64, align 8
  %2 = add i64 %arg1, 8, !insn.addr !40
  %3 = inttoptr i64 %2 to i64*, !insn.addr !40
  %4 = load i64, i64* %3, align 8, !insn.addr !40
  %5 = trunc i64 %1 to i32
  %sext = mul i64 %1, 4294967296
  %6 = ashr exact i64 %sext, 30, !insn.addr !41
  %7 = add nsw i64 %6, -4, !insn.addr !42
  %8 = add i64 %7, %4, !insn.addr !43
  %9 = inttoptr i64 %8 to i32*, !insn.addr !44
  %10 = load i32, i32* %9, align 4, !insn.addr !44
  %11 = add i32 %5, -1, !insn.addr !45
  %12 = inttoptr i64 %arg1 to i32*, !insn.addr !46
  store i32 %11, i32* %12, align 4, !insn.addr !46
  %13 = add i64 %arg2, 8, !insn.addr !47
  %14 = inttoptr i64 %13 to i64*, !insn.addr !47
  %15 = load i64, i64* %14, align 8, !insn.addr !47
  %16 = bitcast i64* %rsi to i32*
  %17 = load i32, i32* %16, align 8, !insn.addr !48
  %18 = sext i32 %17 to i64, !insn.addr !49
  %19 = mul i64 %18, 4, !insn.addr !50
  %20 = add i64 %19, %15, !insn.addr !51
  %21 = inttoptr i64 %20 to i32*, !insn.addr !52
  store i32 %10, i32* %21, align 4, !insn.addr !52
  %22 = load i32, i32* %16, align 8, !insn.addr !53
  %23 = add i32 %22, 1, !insn.addr !54
  %24 = inttoptr i64 %arg2 to i32*, !insn.addr !55
  store i32 %23, i32* %24, align 4, !insn.addr !55
  ret i64 %arg2, !insn.addr !56

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder i64 %arg2, { 1, 0, 2 }
}

define i64 @towers_of_hanoi(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_129c:
  %storemerge.reg2mem = alloca i64, !insn.addr !57
  %0 = trunc i64 %arg4 to i32, !insn.addr !58
  %1 = icmp eq i32 %0, 1, !insn.addr !59
  %2 = icmp eq i1 %1, false, !insn.addr !60
  br i1 %2, label %dec_label_pc_12d2, label %dec_label_pc_12bd, !insn.addr !60

dec_label_pc_12bd:                                ; preds = %dec_label_pc_129c
  %3 = call i64 @move_disk(i64 %arg1, i64 %arg2), !insn.addr !61
  store i64 %3, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_1319, !insn.addr !62

dec_label_pc_12d2:                                ; preds = %dec_label_pc_129c
  %4 = add i64 %arg4, 4294967295, !insn.addr !63
  %5 = and i64 %4, 4294967295, !insn.addr !63
  %6 = call i64 @towers_of_hanoi(i64 %arg1, i64 %arg3, i64 %arg2, i64 %5), !insn.addr !64
  %7 = call i64 @move_disk(i64 %arg1, i64 %arg2), !insn.addr !65
  %8 = call i64 @towers_of_hanoi(i64 %arg3, i64 %arg2, i64 %arg1, i64 %5), !insn.addr !66
  store i64 %8, i64* %storemerge.reg2mem, !insn.addr !66
  br label %dec_label_pc_1319, !insn.addr !66

dec_label_pc_1319:                                ; preds = %dec_label_pc_12d2, %dec_label_pc_12bd
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 4294967295, { 1, 2, 0 }
  uselistorder i64 (i64, i64)* @move_disk, { 1, 0 }
  uselistorder i64 %arg2, { 1, 3, 2, 0 }
  uselistorder i64 %arg1, { 3, 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131c:
  %storemerge2.reg2mem = alloca i32, !insn.addr !68
  %.reg2mem = alloca i64, !insn.addr !68
  %0 = call i64 @create_tower(i64 3), !insn.addr !69
  %1 = call i64 @create_tower(i64 0), !insn.addr !70
  %2 = inttoptr i64 %1 to i32*, !insn.addr !71
  %3 = call i64 @create_tower(i64 0), !insn.addr !72
  %4 = call i64 @towers_of_hanoi(i64 %0, i64 %1, i64 %3, i64 3), !insn.addr !73
  %5 = load i32, i32* %2, align 4, !insn.addr !74
  %6 = icmp eq i32 %5, 0, !insn.addr !75
  br i1 %6, label %dec_label_pc_13b0, label %dec_label_pc_1374.lr.ph, !insn.addr !75

dec_label_pc_1374.lr.ph:                          ; preds = %dec_label_pc_131c
  %7 = add i64 %1, 8, !insn.addr !76
  %8 = inttoptr i64 %7 to i64*, !insn.addr !76
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge2.reg2mem
  br label %dec_label_pc_1374

dec_label_pc_1374:                                ; preds = %dec_label_pc_1374.lr.ph, %dec_label_pc_1374
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %9 = load i64, i64* %8, align 8, !insn.addr !76
  %10 = mul i64 %.reload, 4, !insn.addr !77
  %11 = add i64 %9, %10, !insn.addr !78
  %12 = inttoptr i64 %11 to i32*, !insn.addr !79
  %13 = load i32, i32* %12, align 4, !insn.addr !79
  %14 = zext i32 %13 to i64, !insn.addr !80
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i64 %14), !insn.addr !81
  %16 = add i32 %storemerge2.reload, 1, !insn.addr !82
  %17 = load i32, i32* %2, align 4, !insn.addr !74
  %18 = zext i32 %17 to i64, !insn.addr !74
  %19 = sext i32 %16 to i64, !insn.addr !75
  %20 = icmp slt i64 %19, %18, !insn.addr !75
  store i64 %19, i64* %.reg2mem, !insn.addr !75
  store i32 %16, i32* %storemerge2.reg2mem, !insn.addr !75
  br i1 %20, label %dec_label_pc_1374, label %dec_label_pc_13b0, !insn.addr !75

dec_label_pc_13b0:                                ; preds = %dec_label_pc_1374, %dec_label_pc_131c
  %21 = call i64 @destroy_tower(i64 %0), !insn.addr !83
  %22 = call i64 @destroy_tower(i64 %1), !insn.addr !84
  %23 = call i64 @destroy_tower(i64 %3), !insn.addr !85
  ret i64 0, !insn.addr !86

; uselistorder directives
  uselistorder i32* %2, { 1, 0 }
  uselistorder i64 %1, { 1, 0, 3, 2 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i64 (i64)* @destroy_tower, { 2, 1, 0 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder i64 (i64, i64, i64, i64)* @towers_of_hanoi, { 2, 1, 0 }
  uselistorder i64 0, { 2, 4, 5, 0, 6, 7, 9, 3, 1, 10, 8 }
  uselistorder i64 (i64)* @create_tower, { 2, 1, 0 }
  uselistorder label %dec_label_pc_1374, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13dc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !87

; uselistorder directives
  uselistorder i32 1, { 2, 12, 4, 3, 8, 5, 9, 10, 1, 6, 0, 11, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4501}
!27 = !{i64 4509}
!28 = !{i64 4525}
!29 = !{i64 4539}
!30 = !{i64 4551}
!31 = !{i64 4600}
!32 = !{i64 4588}
!33 = !{i64 4578}
!34 = !{i64 4582}
!35 = !{i64 4607}
!36 = !{i64 4628}
!37 = !{i64 4635}
!38 = !{i64 4647}
!39 = !{i64 4654}
!40 = !{i64 4675}
!41 = !{i64 4687}
!42 = !{i64 4691}
!43 = !{i64 4695}
!44 = !{i64 4698}
!45 = !{i64 4709}
!46 = !{i64 4716}
!47 = !{i64 4722}
!48 = !{i64 4730}
!49 = !{i64 4732}
!50 = !{i64 4734}
!51 = !{i64 4738}
!52 = !{i64 4744}
!53 = !{i64 4750}
!54 = !{i64 4752}
!55 = !{i64 4759}
!56 = !{i64 4763}
!57 = !{i64 4764}
!58 = !{i64 4788}
!59 = !{i64 4791}
!60 = !{i64 4795}
!61 = !{i64 4811}
!62 = !{i64 4816}
!63 = !{i64 4821}
!64 = !{i64 4839}
!65 = !{i64 4858}
!66 = !{i64 4884}
!67 = !{i64 4891}
!68 = !{i64 4892}
!69 = !{i64 4909}
!70 = !{i64 4923}
!71 = !{i64 4928}
!72 = !{i64 4937}
!73 = !{i64 4966}
!74 = !{i64 5033}
!75 = !{i64 5038}
!76 = !{i64 4984}
!77 = !{i64 4994}
!78 = !{i64 4998}
!79 = !{i64 5001}
!80 = !{i64 5003}
!81 = !{i64 5020}
!82 = !{i64 5025}
!83 = !{i64 5047}
!84 = !{i64 5059}
!85 = !{i64 5071}
!86 = !{i64 5082}
!87 = !{i64 5096}
