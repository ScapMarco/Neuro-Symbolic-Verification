source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [12 x i8] c"Vertex %d: \00"
@global_var_2010 = constant [14 x i8] c"-> Vertex %d \00"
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
  %3 = call i32 @__libc_start_main(i64 4951, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @createNetwork(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %.lcssa.reg2mem = alloca i64, !insn.addr !25
  %rdi.01.reg2mem = alloca i64, !insn.addr !25
  %storemerge2.reg2mem = alloca i32, !insn.addr !25
  %.reg2mem = alloca i64, !insn.addr !25
  %0 = add i64 %arg1, 8, !insn.addr !26
  %1 = inttoptr i64 %0 to i32*, !insn.addr !26
  %2 = load i32, i32* %1, align 4, !insn.addr !26
  %3 = sext i32 %2 to i64, !insn.addr !27
  %4 = mul i64 %3, 16, !insn.addr !28
  %5 = trunc i64 %4 to i32, !insn.addr !29
  %6 = call i64* @malloc(i32 %5), !insn.addr !29
  %7 = ptrtoint i64* %6 to i64, !insn.addr !29
  %8 = inttoptr i64 %arg1 to i64*, !insn.addr !30
  store i64 %7, i64* %8, align 8, !insn.addr !30
  %9 = load i32, i32* %1, align 4, !insn.addr !31
  %10 = icmp eq i32 %9, 0, !insn.addr !32
  store i64 0, i64* %.reg2mem, !insn.addr !32
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !32
  store i64 %4, i64* %rdi.01.reg2mem, !insn.addr !32
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !32
  br i1 %10, label %dec_label_pc_122f, label %dec_label_pc_11c2, !insn.addr !32

dec_label_pc_11c2:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11c2
  %rdi.01.reload = load i64, i64* %rdi.01.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %11 = mul i64 %.reload, 8, !insn.addr !33
  %12 = add nsw i64 %rdi.01.reload, %11, !insn.addr !34
  %13 = call i64* @malloc(i32 16), !insn.addr !35
  %14 = ptrtoint i64* %13 to i64, !insn.addr !35
  %15 = inttoptr i64 %12 to i64*, !insn.addr !36
  store i64 %14, i64* %15, align 8, !insn.addr !36
  %16 = add nsw i64 %11, 16, !insn.addr !37
  %17 = inttoptr i64 %16 to i64*, !insn.addr !38
  %18 = load i64, i64* %17, align 8, !insn.addr !38
  %19 = inttoptr i64 %18 to i32*, !insn.addr !39
  store i32 %storemerge2.reload, i32* %19, align 4, !insn.addr !39
  %20 = load i64, i64* %17, align 8, !insn.addr !40
  %21 = add i64 %20, 8, !insn.addr !41
  %22 = inttoptr i64 %21 to i64*, !insn.addr !41
  store i64 0, i64* %22, align 8, !insn.addr !41
  %23 = add i32 %storemerge2.reload, 1, !insn.addr !42
  %24 = load i32, i32* %1, align 4, !insn.addr !31
  %25 = zext i32 %24 to i64, !insn.addr !31
  %26 = sext i32 %23 to i64, !insn.addr !32
  %27 = icmp slt i64 %26, %25, !insn.addr !32
  store i64 %26, i64* %.reg2mem, !insn.addr !32
  store i32 %23, i32* %storemerge2.reg2mem, !insn.addr !32
  store i64 16, i64* %rdi.01.reg2mem, !insn.addr !32
  store i64 %25, i64* %.lcssa.reg2mem, !insn.addr !32
  br i1 %27, label %dec_label_pc_11c2, label %dec_label_pc_122f, !insn.addr !32

dec_label_pc_122f:                                ; preds = %dec_label_pc_11c2, %dec_label_pc_1189
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !43

; uselistorder directives
  uselistorder i32* %1, { 1, 0, 2 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.01.reg2mem, { 2, 0, 1 }
  uselistorder i64 16, { 0, 2, 1 }
  uselistorder label %dec_label_pc_11c2, { 1, 0 }
}

define i64 @addEdge(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1237:
  %sext1 = mul i64 %arg2, 4294967296
  %0 = ashr exact i64 %sext1, 29, !insn.addr !44
  %1 = add i64 %0, %arg1, !insn.addr !45
  %2 = inttoptr i64 %1 to i64*, !insn.addr !46
  %3 = load i64, i64* %2, align 8, !insn.addr !46
  %4 = call i64* @malloc(i32 16), !insn.addr !47
  %5 = ptrtoint i64* %4 to i64, !insn.addr !47
  %6 = trunc i64 %arg3 to i32, !insn.addr !48
  %7 = bitcast i64* %4 to i32*, !insn.addr !49
  store i32 %6, i32* %7, align 4, !insn.addr !49
  %8 = add i64 %5, 8, !insn.addr !50
  %9 = inttoptr i64 %8 to i64*, !insn.addr !50
  store i64 0, i64* %9, align 8, !insn.addr !50
  %10 = add i64 %3, 8, !insn.addr !51
  %11 = inttoptr i64 %10 to i64*, !insn.addr !51
  store i64 %5, i64* %11, align 8, !insn.addr !51
  ret i64 %3, !insn.addr !52

; uselistorder directives
  uselistorder i64 %3, { 1, 0 }
}

define i64 @printTopology(i64 %arg1) local_unnamed_addr {
dec_label_pc_129a:
  %.lcssa.reg2mem = alloca i64, !insn.addr !53
  %storemerge2.in6.reg2mem = alloca i64, !insn.addr !53
  %rdi.07.reg2mem = alloca i64, !insn.addr !53
  %storemerge8.reg2mem = alloca i32, !insn.addr !53
  %.reg2mem = alloca i64, !insn.addr !53
  %0 = add i64 %arg1, 8, !insn.addr !54
  %1 = inttoptr i64 %0 to i32*, !insn.addr !54
  %2 = load i32, i32* %1, align 4, !insn.addr !54
  %3 = icmp eq i32 %2, 0, !insn.addr !55
  store i64 0, i64* %.reg2mem, !insn.addr !55
  store i32 0, i32* %storemerge8.reg2mem, !insn.addr !55
  store i64 %arg1, i64* %rdi.07.reg2mem, !insn.addr !55
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !55
  br i1 %3, label %dec_label_pc_1353, label %dec_label_pc_12b6, !insn.addr !55

dec_label_pc_12b6:                                ; preds = %dec_label_pc_129a, %dec_label_pc_1335
  %rdi.07.reload = load i64, i64* %rdi.07.reg2mem
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %4 = mul i64 %.reload, 8, !insn.addr !56
  %5 = add i64 %rdi.07.reload, %4, !insn.addr !57
  %6 = inttoptr i64 %5 to i64*, !insn.addr !58
  %7 = load i64, i64* %6, align 8, !insn.addr !58
  %8 = inttoptr i64 %7 to i32*, !insn.addr !59
  %9 = load i32, i32* %8, align 4, !insn.addr !59
  %10 = zext i32 %9 to i64, !insn.addr !60
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0), i64 %10), !insn.addr !61
  %12 = add i64 %4, ptrtoint ([12 x i8]* @global_var_2004 to i64), !insn.addr !62
  %13 = inttoptr i64 %12 to i64*, !insn.addr !63
  %14 = load i64, i64* %13, align 8, !insn.addr !63
  %storemerge2.in.in.in3 = add i64 %14, 8
  %storemerge2.in.in4 = inttoptr i64 %storemerge2.in.in.in3 to i64*
  %storemerge2.in5 = load i64, i64* %storemerge2.in.in4, align 8
  %15 = icmp eq i64 %storemerge2.in5, 0, !insn.addr !64
  %16 = icmp eq i1 %15, false, !insn.addr !65
  store i64 %storemerge2.in5, i64* %storemerge2.in6.reg2mem, !insn.addr !65
  br i1 %16, label %dec_label_pc_1306, label %dec_label_pc_1335, !insn.addr !65

dec_label_pc_1306:                                ; preds = %dec_label_pc_12b6, %dec_label_pc_1306
  %storemerge2.in6.reload = load i64, i64* %storemerge2.in6.reg2mem
  %storemerge2 = inttoptr i64 %storemerge2.in6.reload to i32*
  %17 = load i32, i32* %storemerge2, align 4, !insn.addr !66
  %18 = zext i32 %17 to i64, !insn.addr !67
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2010, i64 0, i64 0), i64 %18), !insn.addr !68
  %storemerge2.in.in.in = add i64 %storemerge2.in6.reload, 8
  %storemerge2.in.in = inttoptr i64 %storemerge2.in.in.in to i64*
  %storemerge2.in = load i64, i64* %storemerge2.in.in, align 8
  %20 = icmp eq i64 %storemerge2.in, 0, !insn.addr !64
  %21 = icmp eq i1 %20, false, !insn.addr !65
  store i64 %storemerge2.in, i64* %storemerge2.in6.reg2mem, !insn.addr !65
  br i1 %21, label %dec_label_pc_1306, label %dec_label_pc_1335, !insn.addr !65

dec_label_pc_1335:                                ; preds = %dec_label_pc_1306, %dec_label_pc_12b6
  %22 = call i32 @putchar(i32 10), !insn.addr !69
  %23 = add i32 %storemerge8.reload, 1, !insn.addr !70
  %24 = load i32, i32* %1, align 4, !insn.addr !54
  %25 = zext i32 %24 to i64, !insn.addr !54
  %26 = sext i32 %23 to i64, !insn.addr !55
  %27 = icmp slt i64 %26, %25, !insn.addr !55
  store i64 %26, i64* %.reg2mem, !insn.addr !55
  store i32 %23, i32* %storemerge8.reg2mem, !insn.addr !55
  store i64 10, i64* %rdi.07.reg2mem, !insn.addr !55
  store i64 %25, i64* %.lcssa.reg2mem, !insn.addr !55
  br i1 %27, label %dec_label_pc_12b6, label %dec_label_pc_1353, !insn.addr !55

dec_label_pc_1353:                                ; preds = %dec_label_pc_1335, %dec_label_pc_129a
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !71

; uselistorder directives
  uselistorder i64 %storemerge2.in6.reload, { 1, 0 }
  uselistorder i32* %1, { 1, 0 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge8.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.07.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge2.in6.reg2mem, { 2, 0, 1 }
  uselistorder i1 false, { 1, 0, 2 }
  uselistorder [12 x i8]* @global_var_2004, { 1, 0 }
  uselistorder i32 0, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1306, { 1, 0 }
  uselistorder label %dec_label_pc_12b6, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1357:
  %0 = call i64* @malloc(i32 16), !insn.addr !72
  %1 = ptrtoint i64* %0 to i64, !insn.addr !72
  %2 = add i64 %1, 8, !insn.addr !73
  %3 = inttoptr i64 %2 to i32*, !insn.addr !73
  store i32 5, i32* %3, align 4, !insn.addr !73
  %4 = call i64 @createNetwork(i64 %1), !insn.addr !74
  %5 = call i64 @addEdge(i64 %1, i64 0, i64 1), !insn.addr !75
  %6 = call i64 @addEdge(i64 %1, i64 0, i64 2), !insn.addr !76
  %7 = call i64 @addEdge(i64 %1, i64 1, i64 3), !insn.addr !77
  %8 = call i64 @addEdge(i64 %1, i64 2, i64 4), !insn.addr !78
  %9 = call i64 @printTopology(i64 %1), !insn.addr !79
  ret i64 0, !insn.addr !80

; uselistorder directives
  uselistorder i64 (i64, i64, i64)* @addEdge, { 3, 2, 1, 0 }
  uselistorder i64 0, { 5, 13, 14, 8, 9, 10, 7, 11, 12, 0, 1, 16, 17, 2, 3, 18, 6, 4, 19, 15 }
  uselistorder i64 8, { 4, 3, 2, 0, 5, 6, 7, 8, 1, 9 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !81

; uselistorder directives
  uselistorder i32 1, { 1, 13, 6, 5, 4, 3, 2, 14, 10, 9, 8, 7, 0, 12, 11 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!26 = !{i64 4510}
!27 = !{i64 4513}
!28 = !{i64 4515}
!29 = !{i64 4522}
!30 = !{i64 4534}
!31 = !{i64 4647}
!32 = !{i64 4653}
!33 = !{i64 4559}
!34 = !{i64 4563}
!35 = !{i64 4572}
!36 = !{i64 4577}
!37 = !{i64 4597}
!38 = !{i64 4600}
!39 = !{i64 4606}
!40 = !{i64 4628}
!41 = !{i64 4631}
!42 = !{i64 4639}
!43 = !{i64 4662}
!44 = !{i64 4698}
!45 = !{i64 4702}
!46 = !{i64 4705}
!47 = !{i64 4717}
!48 = !{i64 4730}
!49 = !{i64 4733}
!50 = !{i64 4739}
!51 = !{i64 4755}
!52 = !{i64 4761}
!53 = !{i64 4762}
!54 = !{i64 4935}
!55 = !{i64 4941}
!56 = !{i64 4803}
!57 = !{i64 4807}
!58 = !{i64 4810}
!59 = !{i64 4813}
!60 = !{i64 4815}
!61 = !{i64 4832}
!62 = !{i64 4854}
!63 = !{i64 4857}
!64 = !{i64 4910}
!65 = !{i64 4915}
!66 = !{i64 4874}
!67 = !{i64 4876}
!68 = !{i64 4893}
!69 = !{i64 4922}
!70 = !{i64 4927}
!71 = !{i64 4950}
!72 = !{i64 4968}
!73 = !{i64 4981}
!74 = !{i64 4995}
!75 = !{i64 5017}
!76 = !{i64 5039}
!77 = !{i64 5061}
!78 = !{i64 5083}
!79 = !{i64 5095}
!80 = !{i64 5106}
!81 = !{i64 5120}
