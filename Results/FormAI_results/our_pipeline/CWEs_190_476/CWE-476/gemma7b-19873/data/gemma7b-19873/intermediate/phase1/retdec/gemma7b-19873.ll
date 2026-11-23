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

define i32 @function_10b0(i32 %c) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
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
  %3 = call i32 @__libc_start_main(i64 4728, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @draw_maze(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11e9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %0 = trunc i64 %arg2 to i32, !insn.addr !29
  %1 = icmp sgt i32 %0, 0, !insn.addr !30
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %1, label %dec_label_pc_1256.preheader.lr.ph, label %dec_label_pc_1274, !insn.addr !30

dec_label_pc_1256.preheader.lr.ph:                ; preds = %dec_label_pc_11e9
  %2 = trunc i64 %arg3 to i32, !insn.addr !31
  %3 = icmp sgt i32 %2, 0, !insn.addr !32
  %wide.trip.count = and i64 %arg3, 4294967295
  %wide.trip.count8 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_1256.preheader

dec_label_pc_1211:                                ; preds = %dec_label_pc_1252, %dec_label_pc_1211.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = load i64, i64* %16, align 8, !insn.addr !33
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !34
  %6 = add i64 %4, %5, !insn.addr !35
  %7 = inttoptr i64 %6 to i32*, !insn.addr !36
  %8 = load i32, i32* %7, align 4, !insn.addr !36
  %9 = icmp eq i32 %8, 1, !insn.addr !37
  %10 = icmp eq i1 %9, false, !insn.addr !38
  br i1 %10, label %dec_label_pc_1248, label %dec_label_pc_123c, !insn.addr !38

dec_label_pc_123c:                                ; preds = %dec_label_pc_1211
  %11 = call i32 @putchar(i32 87), !insn.addr !39
  br label %dec_label_pc_1252, !insn.addr !40

dec_label_pc_1248:                                ; preds = %dec_label_pc_1211
  %12 = call i32 @putchar(i32 32), !insn.addr !41
  br label %dec_label_pc_1252, !insn.addr !41

dec_label_pc_1252:                                ; preds = %dec_label_pc_1248, %dec_label_pc_123c
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !32
  br i1 %exitcond, label %dec_label_pc_125e, label %dec_label_pc_1211, !insn.addr !32

dec_label_pc_125e:                                ; preds = %dec_label_pc_1252, %dec_label_pc_1256.preheader
  %13 = call i32 @putchar(i32 10), !insn.addr !42
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond9 = icmp eq i64 %indvars.iv.next7, %wide.trip.count8
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !30
  store i64 %wide.trip.count8, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %exitcond9, label %dec_label_pc_1274, label %dec_label_pc_1256.preheader, !insn.addr !30

dec_label_pc_1256.preheader:                      ; preds = %dec_label_pc_125e, %dec_label_pc_1256.preheader.lr.ph
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  br i1 %3, label %dec_label_pc_1211.lr.ph, label %dec_label_pc_125e, !insn.addr !32

dec_label_pc_1211.lr.ph:                          ; preds = %dec_label_pc_1256.preheader
  %14 = mul i64 %indvars.iv6.reload, 8, !insn.addr !43
  %15 = add i64 %14, %arg1, !insn.addr !44
  %16 = inttoptr i64 %15 to i64*, !insn.addr !33
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1211

dec_label_pc_1274:                                ; preds = %dec_label_pc_125e, %dec_label_pc_11e9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32 (i32)* @putchar, { 1, 2, 0, 3 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder label %dec_label_pc_125e, { 1, 0 }
  uselistorder label %dec_label_pc_1211, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1278:
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !46
  %indvars.iv.reg2mem = alloca i64, !insn.addr !46
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !46
  %0 = call i32 @time(i32* null), !insn.addr !47
  call void @srand(i32 %0), !insn.addr !48
  %1 = call i64* @malloc(i32 80), !insn.addr !49
  %2 = ptrtoint i64* %1 to i64, !insn.addr !49
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_12ad

dec_label_pc_12ad:                                ; preds = %dec_label_pc_12ad, %dec_label_pc_1278
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %3 = mul i64 %indvars.iv9.reload, 8, !insn.addr !50
  %4 = add i64 %3, %2, !insn.addr !51
  %5 = call i64* @malloc(i32 40), !insn.addr !52
  %6 = ptrtoint i64* %5 to i64, !insn.addr !52
  %7 = inttoptr i64 %4 to i64*, !insn.addr !53
  store i64 %6, i64* %7, align 8, !insn.addr !53
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 10
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !54
  store i64 0, i64* %indvars.iv6.reg2mem, !insn.addr !54
  br i1 %exitcond11, label %dec_label_pc_1319.preheader, label %dec_label_pc_12ad, !insn.addr !54

dec_label_pc_12eb:                                ; preds = %dec_label_pc_12eb, %dec_label_pc_1319.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = load i64, i64* %14, align 8, !insn.addr !55
  %9 = mul i64 %indvars.iv.reload, 4, !insn.addr !56
  %10 = add i64 %8, %9, !insn.addr !57
  %11 = inttoptr i64 %10 to i32*, !insn.addr !58
  store i32 0, i32* %11, align 4, !insn.addr !58
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 10
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !59
  br i1 %exitcond, label %dec_label_pc_131f, label %dec_label_pc_12eb, !insn.addr !59

dec_label_pc_131f:                                ; preds = %dec_label_pc_12eb
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 10
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !60
  br i1 %exitcond8, label %dec_label_pc_1329, label %dec_label_pc_1319.preheader, !insn.addr !60

dec_label_pc_1319.preheader:                      ; preds = %dec_label_pc_12ad, %dec_label_pc_131f
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %12 = mul i64 %indvars.iv6.reload, 8, !insn.addr !61
  %13 = add i64 %12, %2, !insn.addr !62
  %14 = inttoptr i64 %13 to i64*, !insn.addr !55
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12eb

dec_label_pc_1329:                                ; preds = %dec_label_pc_131f
  %15 = call i32 @rand(), !insn.addr !63
  %16 = srem i32 %15, 10
  %17 = call i32 @rand(), !insn.addr !64
  %18 = srem i32 %17, 10
  %19 = sext i32 %16 to i64, !insn.addr !65
  %20 = mul i64 %19, 8, !insn.addr !66
  %21 = add i64 %20, %2, !insn.addr !67
  %22 = inttoptr i64 %21 to i64*, !insn.addr !68
  %23 = load i64, i64* %22, align 8, !insn.addr !68
  %24 = sext i32 %18 to i64, !insn.addr !69
  %25 = mul i64 %24, 4, !insn.addr !70
  %26 = add i64 %25, %23, !insn.addr !71
  %27 = inttoptr i64 %26 to i32*, !insn.addr !72
  store i32 1, i32* %27, align 4, !insn.addr !72
  %28 = call i64 @draw_maze(i64 %2, i64 10, i64 10), !insn.addr !73
  call void @free(i64* %1), !insn.addr !74
  ret i64 0, !insn.addr !75

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64 %2, { 3, 0, 1, 2 }
  uselistorder i64* %indvars.iv9.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 0, 2, 1 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i32 0, { 2, 0, 1 }
  uselistorder i64 10, { 4, 3, 1, 2, 0 }
  uselistorder i64 1, { 1, 2, 0, 3, 4 }
  uselistorder i64 0, { 7, 1, 0, 2, 5, 4, 3, 10, 8, 6, 11, 9 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1319.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12eb, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !76

; uselistorder directives
  uselistorder i32 1, { 1, 11, 4, 3, 2, 9, 7, 6, 5, 0, 10, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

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
!29 = !{i64 4719}
!30 = !{i64 4722}
!31 = !{i64 4697}
!32 = !{i64 4700}
!33 = !{i64 4645}
!34 = !{i64 4654}
!35 = !{i64 4658}
!36 = !{i64 4661}
!37 = !{i64 4663}
!38 = !{i64 4666}
!39 = !{i64 4673}
!40 = !{i64 4678}
!41 = !{i64 4685}
!42 = !{i64 4707}
!43 = !{i64 4630}
!44 = !{i64 4642}
!45 = !{i64 4727}
!46 = !{i64 4728}
!47 = !{i64 4746}
!48 = !{i64 4753}
!49 = !{i64 4763}
!50 = !{i64 4786}
!51 = !{i64 4798}
!52 = !{i64 4807}
!53 = !{i64 4812}
!54 = !{i64 4823}
!55 = !{i64 4863}
!56 = !{i64 4872}
!57 = !{i64 4876}
!58 = !{i64 4879}
!59 = !{i64 4893}
!60 = !{i64 4903}
!61 = !{i64 4848}
!62 = !{i64 4860}
!63 = !{i64 4905}
!64 = !{i64 4956}
!65 = !{i64 5010}
!66 = !{i64 5012}
!67 = !{i64 5024}
!68 = !{i64 5027}
!69 = !{i64 5033}
!70 = !{i64 5036}
!71 = !{i64 5040}
!72 = !{i64 5043}
!73 = !{i64 5066}
!74 = !{i64 5078}
!75 = !{i64 5093}
!76 = !{i64 5108}
