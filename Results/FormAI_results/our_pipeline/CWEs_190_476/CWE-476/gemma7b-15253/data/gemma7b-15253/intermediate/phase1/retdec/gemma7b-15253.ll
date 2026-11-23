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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i32 %c) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i64* @function_1080(i32 %size) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i64* @malloc(i32 %size), !insn.addr !8
  ret i64* %0, !insn.addr !8
}

define i32 @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @rand(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4743, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @draw_maze(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !25
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !25
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %0 = trunc i64 %arg2 to i32, !insn.addr !26
  %1 = icmp sgt i32 %0, 0, !insn.addr !27
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !27
  br i1 %1, label %dec_label_pc_125d.preheader.lr.ph, label %dec_label_pc_1283, !insn.addr !27

dec_label_pc_125d.preheader.lr.ph:                ; preds = %dec_label_pc_1189
  %2 = trunc i64 %arg3 to i32, !insn.addr !28
  %3 = icmp sgt i32 %2, 0, !insn.addr !29
  %wide.trip.count = and i64 %arg3, 4294967295
  %wide.trip.count8 = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_125d.preheader

dec_label_pc_11b7:                                ; preds = %dec_label_pc_1259, %dec_label_pc_11b7.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = load i64, i64* %21, align 8, !insn.addr !30
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !31
  %6 = add i64 %4, %5, !insn.addr !32
  %7 = inttoptr i64 %6 to i32*, !insn.addr !33
  %8 = load i32, i32* %7, align 4, !insn.addr !33
  %9 = icmp eq i32 %8, 0, !insn.addr !34
  %10 = icmp eq i1 %9, false, !insn.addr !35
  br i1 %10, label %dec_label_pc_11ed, label %dec_label_pc_11e1, !insn.addr !35

dec_label_pc_11e1:                                ; preds = %dec_label_pc_11b7
  %11 = call i32 @putchar(i32 32), !insn.addr !36
  br label %dec_label_pc_1259, !insn.addr !37

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11b7
  %12 = icmp eq i32 %8, 1, !insn.addr !38
  %13 = icmp eq i1 %12, false, !insn.addr !39
  br i1 %13, label %dec_label_pc_1224, label %dec_label_pc_1218, !insn.addr !39

dec_label_pc_1218:                                ; preds = %dec_label_pc_11ed
  %14 = call i32 @putchar(i32 35), !insn.addr !40
  br label %dec_label_pc_1259, !insn.addr !41

dec_label_pc_1224:                                ; preds = %dec_label_pc_11ed
  %15 = icmp eq i32 %8, 2, !insn.addr !42
  %16 = icmp eq i1 %15, false, !insn.addr !43
  br i1 %16, label %dec_label_pc_1259, label %dec_label_pc_124f, !insn.addr !43

dec_label_pc_124f:                                ; preds = %dec_label_pc_1224
  %17 = call i32 @putchar(i32 36), !insn.addr !44
  br label %dec_label_pc_1259, !insn.addr !44

dec_label_pc_1259:                                ; preds = %dec_label_pc_124f, %dec_label_pc_1224, %dec_label_pc_1218, %dec_label_pc_11e1
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !29
  br i1 %exitcond, label %dec_label_pc_1269, label %dec_label_pc_11b7, !insn.addr !29

dec_label_pc_1269:                                ; preds = %dec_label_pc_1259, %dec_label_pc_125d.preheader
  %18 = call i32 @putchar(i32 10), !insn.addr !45
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond9 = icmp eq i64 %indvars.iv.next7, %wide.trip.count8
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !27
  store i64 %wide.trip.count8, i64* %storemerge.lcssa.reg2mem, !insn.addr !27
  br i1 %exitcond9, label %dec_label_pc_1283, label %dec_label_pc_125d.preheader, !insn.addr !27

dec_label_pc_125d.preheader:                      ; preds = %dec_label_pc_1269, %dec_label_pc_125d.preheader.lr.ph
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  br i1 %3, label %dec_label_pc_11b7.lr.ph, label %dec_label_pc_1269, !insn.addr !29

dec_label_pc_11b7.lr.ph:                          ; preds = %dec_label_pc_125d.preheader
  %19 = mul i64 %indvars.iv6.reload, 8, !insn.addr !46
  %20 = add i64 %19, %arg1, !insn.addr !47
  %21 = inttoptr i64 %20 to i64*, !insn.addr !30
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11b7

dec_label_pc_1283:                                ; preds = %dec_label_pc_1269, %dec_label_pc_1189
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !48

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32 (i32)* @putchar, { 0, 3, 2, 1, 4 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i32 0, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1269, { 1, 0 }
  uselistorder label %dec_label_pc_11b7, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1287:
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !49
  %indvars.iv.reg2mem = alloca i64, !insn.addr !49
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !49
  %0 = call i64* @malloc(i32 160), !insn.addr !50
  %1 = ptrtoint i64* %0 to i64, !insn.addr !50
  store i64 0, i64* %indvars.iv9.reg2mem
  br label %dec_label_pc_12ab

dec_label_pc_12ab:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_1287
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %2 = mul i64 %indvars.iv9.reload, 8, !insn.addr !51
  %3 = add i64 %2, %1, !insn.addr !52
  %4 = call i64* @malloc(i32 80), !insn.addr !53
  %5 = ptrtoint i64* %4 to i64, !insn.addr !53
  %6 = inttoptr i64 %3 to i64*, !insn.addr !54
  store i64 %5, i64* %6, align 8, !insn.addr !54
  %indvars.iv.next10 = add nuw nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 20
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !55
  store i64 0, i64* %indvars.iv6.reg2mem, !insn.addr !55
  br i1 %exitcond11, label %dec_label_pc_133d.preheader, label %dec_label_pc_12ab, !insn.addr !55

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_133d.preheader
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = call i32 @rand(), !insn.addr !56
  %8 = load i64, i64* %15, align 8, !insn.addr !57
  %9 = mul i64 %indvars.iv.reload, 4, !insn.addr !58
  %10 = add i64 %8, %9, !insn.addr !59
  %11 = srem i32 %7, 3
  %12 = inttoptr i64 %10 to i32*, !insn.addr !60
  store i32 %11, i32* %12, align 4, !insn.addr !60
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !61
  br i1 %exitcond, label %dec_label_pc_1343, label %dec_label_pc_12e9, !insn.addr !61

dec_label_pc_1343:                                ; preds = %dec_label_pc_12e9
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 20
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !62
  br i1 %exitcond8, label %dec_label_pc_134d, label %dec_label_pc_133d.preheader, !insn.addr !62

dec_label_pc_133d.preheader:                      ; preds = %dec_label_pc_12ab, %dec_label_pc_1343
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %13 = mul i64 %indvars.iv6.reload, 8
  %14 = add i64 %13, %1
  %15 = inttoptr i64 %14 to i64*
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12e9

dec_label_pc_134d:                                ; preds = %dec_label_pc_1343
  %16 = call i64 @draw_maze(i64 %1, i64 20, i64 20), !insn.addr !63
  ret i64 0, !insn.addr !64

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64 %1, { 2, 0, 1 }
  uselistorder i64* %indvars.iv9.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 0, 2, 1 }
  uselistorder i64 20, { 4, 3, 1, 2, 0 }
  uselistorder i64 1, { 1, 2, 0, 3, 4 }
  uselistorder i64 0, { 7, 1, 0, 2, 5, 4, 3, 10, 8, 6, 11, 9 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_133d.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12e9, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1370:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !65

; uselistorder directives
  uselistorder i32 1, { 1, 4, 3, 2, 9, 7, 6, 5, 0, 10, 8 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!26 = !{i64 4730}
!27 = !{i64 4733}
!28 = !{i64 4704}
!29 = !{i64 4707}
!30 = !{i64 4555}
!31 = !{i64 4564}
!32 = !{i64 4568}
!33 = !{i64 4571}
!34 = !{i64 4573}
!35 = !{i64 4575}
!36 = !{i64 4582}
!37 = !{i64 4587}
!38 = !{i64 4627}
!39 = !{i64 4630}
!40 = !{i64 4637}
!41 = !{i64 4642}
!42 = !{i64 4682}
!43 = !{i64 4685}
!44 = !{i64 4692}
!45 = !{i64 4718}
!46 = !{i64 4540}
!47 = !{i64 4552}
!48 = !{i64 4742}
!49 = !{i64 4743}
!50 = !{i64 4761}
!51 = !{i64 4784}
!52 = !{i64 4796}
!53 = !{i64 4805}
!54 = !{i64 4810}
!55 = !{i64 4821}
!56 = !{i64 4841}
!57 = !{i64 4868}
!58 = !{i64 4877}
!59 = !{i64 4881}
!60 = !{i64 4919}
!61 = !{i64 4929}
!62 = !{i64 4939}
!63 = !{i64 4958}
!64 = !{i64 4973}
!65 = !{i64 4988}
