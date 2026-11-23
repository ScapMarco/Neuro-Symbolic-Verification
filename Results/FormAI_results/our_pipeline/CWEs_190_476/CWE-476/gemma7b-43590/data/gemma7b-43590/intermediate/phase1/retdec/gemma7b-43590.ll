source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [9 x i8] c"%d - %d\0A\00"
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
  %3 = call i32 @__libc_start_main(i64 4845, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @graph_create(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = trunc i64 %arg2 to i32, !insn.addr !27
  %2 = call i64* @malloc(i32 16), !insn.addr !28
  %3 = ptrtoint i64* %2 to i64, !insn.addr !28
  %4 = mul i32 %0, 8, !insn.addr !29
  %5 = call i64* @malloc(i32 %4), !insn.addr !29
  %6 = ptrtoint i64* %5 to i64, !insn.addr !29
  store i64 %6, i64* %2, align 8, !insn.addr !30
  %7 = add i64 %3, 8, !insn.addr !31
  %8 = inttoptr i64 %7 to i32*, !insn.addr !31
  store i32 %0, i32* %8, align 4, !insn.addr !31
  %9 = add i64 %3, 12, !insn.addr !32
  %10 = inttoptr i64 %9 to i32*, !insn.addr !32
  store i32 %1, i32* %10, align 4, !insn.addr !32
  %11 = icmp sgt i32 %0, 0, !insn.addr !33
  br i1 %11, label %dec_label_pc_11e2.lr.ph, label %dec_label_pc_1217, !insn.addr !33

dec_label_pc_11e2.lr.ph:                          ; preds = %dec_label_pc_1189
  %12 = mul i32 %1, 4, !insn.addr !34
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11e2

dec_label_pc_11e2:                                ; preds = %dec_label_pc_11e2, %dec_label_pc_11e2.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %13 = load i64, i64* %2, align 8, !insn.addr !35
  %14 = mul i64 %indvars.iv.reload, 8, !insn.addr !36
  %15 = add i64 %13, %14, !insn.addr !37
  %16 = call i64* @malloc(i32 %12), !insn.addr !34
  %17 = ptrtoint i64* %16 to i64, !insn.addr !34
  %18 = inttoptr i64 %15 to i64*, !insn.addr !38
  store i64 %17, i64* %18, align 8, !insn.addr !38
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !33
  br i1 %exitcond, label %dec_label_pc_1217, label %dec_label_pc_11e2, !insn.addr !33

dec_label_pc_1217:                                ; preds = %dec_label_pc_11e2, %dec_label_pc_1189
  ret i64 %3, !insn.addr !39

; uselistorder directives
  uselistorder i32 %0, { 1, 2, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 0, 2, 1, 3 }
}

define i64 @graph_add_edge(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1221:
  %sext = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext, 29, !insn.addr !40
  %1 = add i64 %0, %arg1, !insn.addr !41
  %2 = inttoptr i64 %1 to i64*, !insn.addr !42
  %3 = load i64, i64* %2, align 8, !insn.addr !42
  %sext1 = mul i64 %arg3, 4294967296
  %4 = ashr exact i64 %sext1, 30, !insn.addr !43
  %5 = add i64 %3, %4, !insn.addr !44
  %6 = inttoptr i64 %5 to i32*, !insn.addr !45
  store i32 1, i32* %6, align 4, !insn.addr !45
  ret i64 %5, !insn.addr !46

; uselistorder directives
  uselistorder i64 %5, { 1, 0 }
}

define i64 @graph_print(i64 %arg1) local_unnamed_addr {
dec_label_pc_1260:
  %.lcssa.reg2mem = alloca i64, !insn.addr !47
  %rdi.24.reg2mem = alloca i64, !insn.addr !47
  %storemerge5.reg2mem = alloca i32, !insn.addr !47
  %.reg2mem24 = alloca i64, !insn.addr !47
  %.reg2mem22 = alloca i32, !insn.addr !47
  %rdi.1.lcssa.reg2mem = alloca i64, !insn.addr !47
  %.reg2mem20 = alloca i32, !insn.addr !47
  %rdi.0.reg2mem = alloca i64, !insn.addr !47
  %.reg2mem18 = alloca i32, !insn.addr !47
  %.reg2mem16 = alloca i32, !insn.addr !47
  %rdi.12.reg2mem = alloca i64, !insn.addr !47
  %storemerge13.reg2mem = alloca i32, !insn.addr !47
  %.reg2mem14 = alloca i64, !insn.addr !47
  %.reg2mem12 = alloca i32, !insn.addr !47
  %.reg2mem = alloca i32, !insn.addr !47
  %0 = add i64 %arg1, 8, !insn.addr !48
  %1 = inttoptr i64 %0 to i32*, !insn.addr !48
  %2 = load i32, i32* %1, align 4, !insn.addr !48
  %3 = icmp eq i32 %2, 0, !insn.addr !49
  store i32 %2, i32* %.reg2mem22, !insn.addr !49
  store i64 0, i64* %.reg2mem24, !insn.addr !49
  store i32 0, i32* %storemerge5.reg2mem, !insn.addr !49
  store i64 %arg1, i64* %rdi.24.reg2mem, !insn.addr !49
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !49
  br i1 %3, label %dec_label_pc_12e9, label %dec_label_pc_12cd.preheader, !insn.addr !49

dec_label_pc_1282:                                ; preds = %dec_label_pc_1282.lr.ph, %dec_label_pc_12c9
  %rdi.12.reload = load i64, i64* %rdi.12.reg2mem
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %.reload15 = load i64, i64* %.reg2mem14
  %.reload13 = load i32, i32* %.reg2mem12
  %.reload = load i32, i32* %.reg2mem
  %4 = add i64 %rdi.12.reload, %24, !insn.addr !50
  %5 = inttoptr i64 %4 to i64*, !insn.addr !51
  %6 = load i64, i64* %5, align 8, !insn.addr !51
  %7 = mul i64 %.reload15, 4, !insn.addr !52
  %8 = add i64 %6, %7, !insn.addr !53
  %9 = inttoptr i64 %8 to i32*, !insn.addr !54
  %10 = load i32, i32* %9, align 4, !insn.addr !54
  %11 = icmp eq i32 %10, 1, !insn.addr !55
  %12 = icmp eq i1 %11, false, !insn.addr !56
  store i32 %.reload, i32* %.reg2mem16, !insn.addr !56
  store i32 %.reload13, i32* %.reg2mem18, !insn.addr !56
  store i64 %rdi.12.reload, i64* %rdi.0.reg2mem, !insn.addr !56
  br i1 %12, label %dec_label_pc_12c9, label %dec_label_pc_12ad, !insn.addr !56

dec_label_pc_12ad:                                ; preds = %dec_label_pc_1282
  %13 = zext i32 %storemerge13.reload to i64, !insn.addr !57
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2004, i64 0, i64 0), i64 %25, i64 %13), !insn.addr !58
  %.pre = load i32, i32* %1, align 4
  store i32 %.pre, i32* %.reg2mem16, !insn.addr !58
  store i32 %.pre, i32* %.reg2mem18, !insn.addr !58
  store i64 ptrtoint ([9 x i8]* @global_var_2004 to i64), i64* %rdi.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_12c9, !insn.addr !58

dec_label_pc_12c9:                                ; preds = %dec_label_pc_12ad, %dec_label_pc_1282
  %rdi.0.reload = load i64, i64* %rdi.0.reg2mem
  %.reload19 = load i32, i32* %.reg2mem18, !insn.addr !59
  %.reload17 = load i32, i32* %.reg2mem16
  %15 = add i32 %storemerge13.reload, 1, !insn.addr !60
  %16 = zext i32 %.reload19 to i64, !insn.addr !59
  %17 = sext i32 %15 to i64, !insn.addr !61
  %18 = icmp slt i64 %17, %16, !insn.addr !61
  store i32 %.reload17, i32* %.reg2mem, !insn.addr !61
  store i32 %.reload19, i32* %.reg2mem12, !insn.addr !61
  store i64 %17, i64* %.reg2mem14, !insn.addr !61
  store i32 %15, i32* %storemerge13.reg2mem, !insn.addr !61
  store i64 %rdi.0.reload, i64* %rdi.12.reg2mem, !insn.addr !61
  store i32 %.reload17, i32* %.reg2mem20, !insn.addr !61
  store i64 %rdi.0.reload, i64* %rdi.1.lcssa.reg2mem, !insn.addr !61
  br i1 %18, label %dec_label_pc_1282, label %dec_label_pc_12d9, !insn.addr !61

dec_label_pc_12d9:                                ; preds = %dec_label_pc_12c9, %dec_label_pc_12cd.preheader
  %rdi.1.lcssa.reload = load i64, i64* %rdi.1.lcssa.reg2mem
  %.reload21 = load i32, i32* %.reg2mem20, !insn.addr !48
  %19 = add i32 %storemerge5.reload, 1, !insn.addr !62
  %20 = zext i32 %.reload21 to i64, !insn.addr !48
  %21 = sext i32 %19 to i64, !insn.addr !49
  %22 = icmp slt i64 %21, %20, !insn.addr !49
  store i32 %.reload21, i32* %.reg2mem22, !insn.addr !49
  store i64 %21, i64* %.reg2mem24, !insn.addr !49
  store i32 %19, i32* %storemerge5.reg2mem, !insn.addr !49
  store i64 %rdi.1.lcssa.reload, i64* %rdi.24.reg2mem, !insn.addr !49
  store i64 %20, i64* %.lcssa.reg2mem, !insn.addr !49
  br i1 %22, label %dec_label_pc_12cd.preheader, label %dec_label_pc_12e9, !insn.addr !49

dec_label_pc_12cd.preheader:                      ; preds = %dec_label_pc_1260, %dec_label_pc_12d9
  %rdi.24.reload = load i64, i64* %rdi.24.reg2mem
  %storemerge5.reload = load i32, i32* %storemerge5.reg2mem
  %.reload23 = load i32, i32* %.reg2mem22
  %23 = icmp eq i32 %.reload23, 0, !insn.addr !61
  store i32 0, i32* %.reg2mem20, !insn.addr !61
  store i64 %rdi.24.reload, i64* %rdi.1.lcssa.reg2mem, !insn.addr !61
  br i1 %23, label %dec_label_pc_12d9, label %dec_label_pc_1282.lr.ph, !insn.addr !61

dec_label_pc_1282.lr.ph:                          ; preds = %dec_label_pc_12cd.preheader
  %.reload25 = load i64, i64* %.reg2mem24
  %24 = mul i64 %.reload25, 8, !insn.addr !63
  %25 = zext i32 %storemerge5.reload to i64
  store i32 %.reload23, i32* %.reg2mem
  store i32 %.reload23, i32* %.reg2mem12
  store i64 0, i64* %.reg2mem14
  store i32 0, i32* %storemerge13.reg2mem
  store i64 %rdi.24.reload, i64* %rdi.12.reg2mem
  br label %dec_label_pc_1282

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12d9, %dec_label_pc_1260
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !64

; uselistorder directives
  uselistorder i32 %.reload23, { 2, 1, 0 }
  uselistorder i32 %storemerge5.reload, { 1, 0 }
  uselistorder i32 %.reload19, { 1, 0 }
  uselistorder i32* %.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem12, { 2, 1, 0 }
  uselistorder i64* %.reg2mem14, { 2, 1, 0 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 1, 0 }
  uselistorder i64* %rdi.12.reg2mem, { 2, 1, 0 }
  uselistorder i32* %.reg2mem20, { 2, 0, 1 }
  uselistorder i64* %rdi.1.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem22, { 0, 2, 1 }
  uselistorder i64* %.reg2mem24, { 0, 2, 1 }
  uselistorder i32* %storemerge5.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rdi.24.reg2mem, { 0, 2, 1 }
  uselistorder [9 x i8]* @global_var_2004, { 1, 0 }
  uselistorder i32 0, { 2, 1, 3, 0, 4, 5 }
  uselistorder i64 8, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_12cd.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_12d9, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ed:
  %0 = call i64 @graph_create(i64 5, i64 6), !insn.addr !65
  %1 = call i64 @graph_add_edge(i64 %0, i64 0, i64 1), !insn.addr !66
  %2 = call i64 @graph_add_edge(i64 %0, i64 0, i64 2), !insn.addr !67
  %3 = call i64 @graph_add_edge(i64 %0, i64 1, i64 2), !insn.addr !68
  %4 = call i64 @graph_add_edge(i64 %0, i64 2, i64 3), !insn.addr !69
  %5 = call i64 @graph_add_edge(i64 %0, i64 3, i64 4), !insn.addr !70
  %6 = call i64 @graph_add_edge(i64 %0, i64 4, i64 0), !insn.addr !71
  %7 = call i64 @graph_print(i64 %0), !insn.addr !72
  %8 = inttoptr i64 %0 to i64*, !insn.addr !73
  call void @free(i64* %8), !insn.addr !73
  ret i64 0, !insn.addr !74

; uselistorder directives
  uselistorder i64 4, { 1, 2, 0 }
  uselistorder i64 (i64, i64, i64)* @graph_add_edge, { 5, 4, 3, 2, 1, 0 }
  uselistorder i64 1, { 1, 2, 0 }
  uselistorder i64 0, { 5, 9, 10, 11, 2, 7, 8, 0, 1, 3, 13, 6, 4, 14, 12 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !75

; uselistorder directives
  uselistorder i32 1, { 1, 22, 21, 19, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 23, 17, 0, 20, 18 }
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
!26 = !{i64 4502}
!27 = !{i64 4505}
!28 = !{i64 4513}
!29 = !{i64 4534}
!30 = !{i64 4546}
!31 = !{i64 4556}
!32 = !{i64 4566}
!33 = !{i64 4629}
!34 = !{i64 4611}
!35 = !{i64 4591}
!36 = !{i64 4600}
!37 = !{i64 4604}
!38 = !{i64 4616}
!39 = !{i64 4640}
!40 = !{i64 4672}
!41 = !{i64 4676}
!42 = !{i64 4679}
!43 = !{i64 4688}
!44 = !{i64 4692}
!45 = !{i64 4695}
!46 = !{i64 4703}
!47 = !{i64 4704}
!48 = !{i64 4833}
!49 = !{i64 4839}
!50 = !{i64 4755}
!51 = !{i64 4758}
!52 = !{i64 4767}
!53 = !{i64 4771}
!54 = !{i64 4774}
!55 = !{i64 4776}
!56 = !{i64 4779}
!57 = !{i64 4781}
!58 = !{i64 4804}
!59 = !{i64 4817}
!60 = !{i64 4809}
!61 = !{i64 4823}
!62 = !{i64 4825}
!63 = !{i64 4751}
!64 = !{i64 4844}
!65 = !{i64 4867}
!66 = !{i64 4893}
!67 = !{i64 4915}
!68 = !{i64 4937}
!69 = !{i64 4959}
!70 = !{i64 4981}
!71 = !{i64 5003}
!72 = !{i64 5015}
!73 = !{i64 5027}
!74 = !{i64 5038}
!75 = !{i64 5052}
