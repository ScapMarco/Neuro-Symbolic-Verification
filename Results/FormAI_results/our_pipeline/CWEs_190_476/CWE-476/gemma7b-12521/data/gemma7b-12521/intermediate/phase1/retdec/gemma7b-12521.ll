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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1080(i32 %seed) local_unnamed_addr {
dec_label_pc_1080:
  call void @srand(i32 %seed), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1090(i32* %timer) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @time(i32* %timer), !insn.addr !8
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
  %3 = call i32 @__libc_start_main(i64 5055, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @generateMaze(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %stack_var_-24.01.reg2mem = alloca i64, !insn.addr !26
  %storemerge2.reg2mem = alloca i32, !insn.addr !26
  %0 = trunc i64 %arg1 to i32, !insn.addr !27
  call void @srand(i32 %0), !insn.addr !28
  %1 = call i64* @malloc(i32 40), !insn.addr !29
  %2 = ptrtoint i64* %1 to i64, !insn.addr !29
  %3 = bitcast i64* %1 to i32*, !insn.addr !30
  store i32 1, i32* %3, align 4, !insn.addr !30
  %4 = add i64 %2, 8, !insn.addr !31
  %5 = inttoptr i64 %4 to i64*, !insn.addr !31
  store i64 0, i64* %5, align 8, !insn.addr !31
  %6 = add i64 %2, 16, !insn.addr !32
  %7 = inttoptr i64 %6 to i64*, !insn.addr !32
  store i64 0, i64* %7, align 8, !insn.addr !32
  %8 = add i64 %2, 24, !insn.addr !33
  %9 = inttoptr i64 %8 to i64*, !insn.addr !33
  store i64 0, i64* %9, align 8, !insn.addr !33
  %10 = add i64 %2, 32, !insn.addr !34
  %11 = inttoptr i64 %10 to i64*, !insn.addr !34
  store i64 0, i64* %11, align 8, !insn.addr !34
  store i32 2, i32* %storemerge2.reg2mem
  store i64 %2, i64* %stack_var_-24.01.reg2mem
  br label %dec_label_pc_121e

dec_label_pc_121e:                                ; preds = %dec_label_pc_139f, %dec_label_pc_11a9
  %stack_var_-24.01.reload = load i64, i64* %stack_var_-24.01.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %12 = call i64* @malloc(i32 40), !insn.addr !35
  %13 = ptrtoint i64* %12 to i64, !insn.addr !35
  %14 = add i64 %stack_var_-24.01.reload, 8, !insn.addr !36
  %15 = inttoptr i64 %14 to i64*, !insn.addr !36
  store i64 %13, i64* %15, align 8, !insn.addr !36
  %16 = bitcast i64* %12 to i32*, !insn.addr !37
  store i32 %storemerge2.reload, i32* %16, align 4, !insn.addr !37
  %17 = call i64* @malloc(i32 40), !insn.addr !38
  %18 = ptrtoint i64* %17 to i64, !insn.addr !38
  %19 = add i64 %stack_var_-24.01.reload, 16, !insn.addr !39
  %20 = inttoptr i64 %19 to i64*, !insn.addr !39
  store i64 %18, i64* %20, align 8, !insn.addr !39
  %21 = add nuw nsw i32 %storemerge2.reload, 1, !insn.addr !40
  %22 = bitcast i64* %17 to i32*, !insn.addr !41
  store i32 %21, i32* %22, align 4, !insn.addr !41
  %23 = call i64* @malloc(i32 40), !insn.addr !42
  %24 = ptrtoint i64* %23 to i64, !insn.addr !42
  %25 = add i64 %stack_var_-24.01.reload, 24, !insn.addr !43
  %26 = inttoptr i64 %25 to i64*, !insn.addr !43
  store i64 %24, i64* %26, align 8, !insn.addr !43
  %27 = add nuw nsw i32 %storemerge2.reload, 2, !insn.addr !44
  %28 = bitcast i64* %23 to i32*, !insn.addr !45
  store i32 %27, i32* %28, align 4, !insn.addr !45
  %29 = call i64* @malloc(i32 40), !insn.addr !46
  %30 = ptrtoint i64* %29 to i64, !insn.addr !46
  %31 = add i64 %stack_var_-24.01.reload, 32, !insn.addr !47
  %32 = inttoptr i64 %31 to i64*, !insn.addr !47
  store i64 %30, i64* %32, align 8, !insn.addr !47
  %33 = add nuw nsw i32 %storemerge2.reload, 3, !insn.addr !48
  %34 = bitcast i64* %29 to i32*, !insn.addr !49
  store i32 %33, i32* %34, align 4, !insn.addr !49
  %35 = call i32 @rand(), !insn.addr !50
  %36 = srem i32 %35, 20
  %37 = icmp eq i32 %36, 3, !insn.addr !51
  br i1 %37, label %dec_label_pc_137e, label %dec_label_pc_12ed, !insn.addr !52

dec_label_pc_12ed:                                ; preds = %dec_label_pc_121e
  %38 = icmp sgt i32 %36, 3, !insn.addr !53
  br i1 %38, label %dec_label_pc_139f, label %dec_label_pc_12f7, !insn.addr !53

dec_label_pc_12f7:                                ; preds = %dec_label_pc_12ed
  switch i32 %36, label %dec_label_pc_139f [
    i32 2, label %dec_label_pc_135c
    i32 0, label %dec_label_pc_1318
    i32 1, label %dec_label_pc_133a
  ]

dec_label_pc_1318:                                ; preds = %dec_label_pc_12f7
  %39 = load i64, i64* %15, align 8, !insn.addr !54
  %40 = add i64 %39, 16, !insn.addr !55
  %41 = inttoptr i64 %40 to i64*, !insn.addr !55
  store i64 %stack_var_-24.01.reload, i64* %41, align 8, !insn.addr !55
  %42 = load i64, i64* %15, align 8, !insn.addr !56
  store i64 %42, i64* %20, align 8, !insn.addr !57
  br label %dec_label_pc_139f, !insn.addr !58

dec_label_pc_133a:                                ; preds = %dec_label_pc_12f7
  %43 = load i64, i64* %26, align 8, !insn.addr !59
  %44 = add i64 %43, 32, !insn.addr !60
  %45 = inttoptr i64 %44 to i64*, !insn.addr !60
  store i64 %stack_var_-24.01.reload, i64* %45, align 8, !insn.addr !60
  %46 = load i64, i64* %26, align 8, !insn.addr !61
  store i64 %46, i64* %32, align 8, !insn.addr !62
  br label %dec_label_pc_139f, !insn.addr !63

dec_label_pc_135c:                                ; preds = %dec_label_pc_12f7
  %47 = load i64, i64* %20, align 8, !insn.addr !64
  %48 = add i64 %47, 8, !insn.addr !65
  %49 = inttoptr i64 %48 to i64*, !insn.addr !65
  store i64 %stack_var_-24.01.reload, i64* %49, align 8, !insn.addr !65
  %50 = load i64, i64* %20, align 8, !insn.addr !66
  store i64 %50, i64* %15, align 8, !insn.addr !67
  br label %dec_label_pc_139f, !insn.addr !68

dec_label_pc_137e:                                ; preds = %dec_label_pc_121e
  %51 = load i64, i64* %32, align 8, !insn.addr !69
  %52 = add i64 %51, 24, !insn.addr !70
  %53 = inttoptr i64 %52 to i64*, !insn.addr !70
  store i64 %stack_var_-24.01.reload, i64* %53, align 8, !insn.addr !70
  %54 = load i64, i64* %32, align 8, !insn.addr !71
  store i64 %54, i64* %26, align 8, !insn.addr !72
  br label %dec_label_pc_139f, !insn.addr !73

dec_label_pc_139f:                                ; preds = %dec_label_pc_12f7, %dec_label_pc_137e, %dec_label_pc_135c, %dec_label_pc_133a, %dec_label_pc_1318, %dec_label_pc_12ed
  %55 = load i64, i64* %20, align 8, !insn.addr !74
  %exitcond = icmp eq i32 %21, 11
  store i32 %21, i32* %storemerge2.reg2mem, !insn.addr !75
  store i64 %55, i64* %stack_var_-24.01.reg2mem, !insn.addr !75
  br i1 %exitcond, label %dec_label_pc_13b9, label %dec_label_pc_121e, !insn.addr !75

dec_label_pc_13b9:                                ; preds = %dec_label_pc_139f
  ret i64 %2, !insn.addr !76

; uselistorder directives
  uselistorder i32 %36, { 2, 1, 0 }
  uselistorder i64* %32, { 1, 2, 0, 3 }
  uselistorder i64* %26, { 2, 0, 1, 3 }
  uselistorder i64* %20, { 3, 1, 2, 0, 4 }
  uselistorder i64* %15, { 2, 0, 1, 3 }
  uselistorder i64 %stack_var_-24.01.reload, { 3, 2, 0, 1, 4, 5, 6, 7 }
  uselistorder i64 %2, { 1, 0, 2, 3, 4, 5 }
  uselistorder i32* %storemerge2.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-24.01.reg2mem, { 1, 0, 2 }
  uselistorder i32 3, { 1, 0, 2 }
  uselistorder i32 2, { 1, 2, 0 }
  uselistorder i64* (i32)* @malloc, { 4, 3, 2, 1, 0, 5 }
  uselistorder label %dec_label_pc_139f, { 1, 2, 3, 4, 0, 5 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13bf:
  %0 = call i32 @time(i32* null), !insn.addr !77
  %1 = zext i32 %0 to i64, !insn.addr !78
  %2 = call i64 @generateMaze(i64 %1), !insn.addr !79
  ret i64 0, !insn.addr !80

; uselistorder directives
  uselistorder i64 0, { 1, 4, 5, 6, 7, 8, 2, 0, 9, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !81

; uselistorder directives
  uselistorder i32 1, { 1, 5, 7, 8, 3, 2, 0, 6, 4 }
}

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
!27 = !{i64 4533}
!28 = !{i64 4541}
!29 = !{i64 4551}
!30 = !{i64 4564}
!31 = !{i64 4574}
!32 = !{i64 4586}
!33 = !{i64 4598}
!34 = !{i64 4610}
!35 = !{i64 4643}
!36 = !{i64 4655}
!37 = !{i64 4670}
!38 = !{i64 4677}
!39 = !{i64 4689}
!40 = !{i64 4704}
!41 = !{i64 4707}
!42 = !{i64 4714}
!43 = !{i64 4726}
!44 = !{i64 4741}
!45 = !{i64 4744}
!46 = !{i64 4751}
!47 = !{i64 4763}
!48 = !{i64 4778}
!49 = !{i64 4781}
!50 = !{i64 4783}
!51 = !{i64 4835}
!52 = !{i64 4839}
!53 = !{i64 4849}
!54 = !{i64 4892}
!55 = !{i64 4900}
!56 = !{i64 4908}
!57 = !{i64 4916}
!58 = !{i64 4920}
!59 = !{i64 4926}
!60 = !{i64 4934}
!61 = !{i64 4942}
!62 = !{i64 4950}
!63 = !{i64 4954}
!64 = !{i64 4960}
!65 = !{i64 4968}
!66 = !{i64 4976}
!67 = !{i64 4984}
!68 = !{i64 4988}
!69 = !{i64 4994}
!70 = !{i64 5002}
!71 = !{i64 5010}
!72 = !{i64 5018}
!73 = !{i64 5022}
!74 = !{i64 5027}
!75 = !{i64 5043}
!76 = !{i64 5054}
!77 = !{i64 5072}
!78 = !{i64 5077}
!79 = !{i64 5079}
!80 = !{i64 5094}
!81 = !{i64 5108}
