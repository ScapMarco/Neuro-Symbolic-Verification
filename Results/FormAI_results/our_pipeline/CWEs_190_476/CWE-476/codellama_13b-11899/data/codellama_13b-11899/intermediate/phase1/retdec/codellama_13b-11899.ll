source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [14 x i8] c"Queue is full\00"
@global_var_2012 = constant [15 x i8] c"Queue is empty\00"
@global_var_2021 = constant [20 x i8] c"Dequeued value: %d\0A\00"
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

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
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
  %3 = call i32 @__libc_start_main(i64 4860, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @createQueue(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = call i64* @malloc(i32 24), !insn.addr !26
  %2 = ptrtoint i64* %1 to i64, !insn.addr !26
  %3 = mul i32 %0, 4, !insn.addr !27
  %4 = call i64* @malloc(i32 %3), !insn.addr !27
  %5 = ptrtoint i64* %4 to i64, !insn.addr !27
  store i64 %5, i64* %1, align 8, !insn.addr !28
  %6 = add i64 %2, 8, !insn.addr !29
  %7 = inttoptr i64 %6 to i32*, !insn.addr !29
  store i32 %0, i32* %7, align 4, !insn.addr !29
  %8 = add i64 %2, 12, !insn.addr !30
  %9 = inttoptr i64 %8 to i32*, !insn.addr !30
  store i32 0, i32* %9, align 4, !insn.addr !30
  %10 = add i64 %2, 16, !insn.addr !31
  %11 = inttoptr i64 %10 to i32*, !insn.addr !31
  store i32 0, i32* %11, align 4, !insn.addr !31
  %12 = add i64 %2, 20, !insn.addr !32
  %13 = inttoptr i64 %12 to i32*, !insn.addr !32
  store i32 -1, i32* %13, align 4, !insn.addr !32
  ret i64 %2, !insn.addr !33

; uselistorder directives
  uselistorder i32 %0, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @enqueue(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11f2:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %0 = add i64 %arg1, 12, !insn.addr !35
  %1 = inttoptr i64 %0 to i32*, !insn.addr !35
  %2 = load i32, i32* %1, align 4, !insn.addr !35
  %3 = add i64 %arg1, 8, !insn.addr !36
  %4 = inttoptr i64 %3 to i32*, !insn.addr !36
  %5 = load i32, i32* %4, align 4, !insn.addr !36
  %6 = icmp eq i32 %2, %5, !insn.addr !37
  %7 = icmp eq i1 %6, false, !insn.addr !38
  br i1 %7, label %dec_label_pc_1228, label %dec_label_pc_1217, !insn.addr !38

dec_label_pc_1217:                                ; preds = %dec_label_pc_11f2
  %8 = call i32 @puts(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !39
  %9 = sext i32 %8 to i64, !insn.addr !39
  store i64 %9, i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_1276, !insn.addr !40

dec_label_pc_1228:                                ; preds = %dec_label_pc_11f2
  %10 = add i64 %arg1, 20, !insn.addr !41
  %11 = inttoptr i64 %10 to i32*, !insn.addr !41
  %12 = load i32, i32* %11, align 4, !insn.addr !41
  %13 = add i32 %12, 1, !insn.addr !42
  %14 = ashr i32 %13, 31, !insn.addr !43
  %15 = zext i32 %13 to i64, !insn.addr !44
  %16 = zext i32 %14 to i64, !insn.addr !44
  %17 = mul i64 %16, 4294967296, !insn.addr !44
  %18 = or i64 %17, %15, !insn.addr !44
  %19 = zext i32 %5 to i64, !insn.addr !44
  %20 = srem i64 %18, %19, !insn.addr !44
  %21 = trunc i64 %20 to i32, !insn.addr !44
  store i32 %21, i32* %11, align 4, !insn.addr !45
  %sext = mul i64 %20, 4294967296
  %22 = ashr exact i64 %sext, 30, !insn.addr !46
  %23 = add i64 %22, %arg1, !insn.addr !47
  %24 = trunc i64 %arg2 to i32, !insn.addr !48
  %25 = inttoptr i64 %23 to i32*, !insn.addr !49
  store i32 %24, i32* %25, align 4, !insn.addr !49
  %26 = load i32, i32* %1, align 4, !insn.addr !50
  %27 = add i32 %26, 1, !insn.addr !51
  store i32 %27, i32* %1, align 4, !insn.addr !52
  store i64 %arg1, i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1276, !insn.addr !52

dec_label_pc_1276:                                ; preds = %dec_label_pc_1228, %dec_label_pc_1217
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i32* %1, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 2, 1 }
}

define i64 @dequeue(i64 %arg1) local_unnamed_addr {
dec_label_pc_1278:
  %storemerge.reg2mem = alloca i64, !insn.addr !54
  %0 = add i64 %arg1, 12, !insn.addr !55
  %1 = inttoptr i64 %0 to i32*, !insn.addr !55
  %2 = load i32, i32* %1, align 4, !insn.addr !55
  %3 = icmp eq i32 %2, 0, !insn.addr !56
  %4 = icmp eq i1 %3, false, !insn.addr !57
  br i1 %4, label %dec_label_pc_12a9, label %dec_label_pc_1293, !insn.addr !57

dec_label_pc_1293:                                ; preds = %dec_label_pc_1278
  %5 = call i32 @puts(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2012, i64 0, i64 0)), !insn.addr !58
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !59
  br label %dec_label_pc_12fa, !insn.addr !59

dec_label_pc_12a9:                                ; preds = %dec_label_pc_1278
  %6 = add i64 %arg1, 16, !insn.addr !60
  %7 = inttoptr i64 %6 to i32*, !insn.addr !60
  %8 = load i32, i32* %7, align 4, !insn.addr !60
  %9 = sext i32 %8 to i64, !insn.addr !61
  %10 = mul i64 %9, 4, !insn.addr !62
  %11 = add i64 %10, %arg1, !insn.addr !63
  %12 = inttoptr i64 %11 to i32*, !insn.addr !64
  %13 = load i32, i32* %12, align 4, !insn.addr !64
  %14 = add i32 %8, 1, !insn.addr !65
  %15 = add i64 %arg1, 8, !insn.addr !66
  %16 = inttoptr i64 %15 to i32*, !insn.addr !66
  %17 = load i32, i32* %16, align 4, !insn.addr !66
  %18 = ashr i32 %14, 31, !insn.addr !67
  %19 = zext i32 %14 to i64, !insn.addr !68
  %20 = zext i32 %18 to i64, !insn.addr !68
  %21 = mul i64 %20, 4294967296, !insn.addr !68
  %22 = or i64 %21, %19, !insn.addr !68
  %23 = zext i32 %17 to i64, !insn.addr !68
  %24 = srem i64 %22, %23, !insn.addr !68
  %25 = trunc i64 %24 to i32, !insn.addr !68
  store i32 %25, i32* %7, align 4, !insn.addr !69
  %26 = load i32, i32* %1, align 4, !insn.addr !70
  %27 = add i32 %26, -1, !insn.addr !71
  store i32 %27, i32* %1, align 4, !insn.addr !72
  %28 = zext i32 %13 to i64, !insn.addr !73
  store i64 %28, i64* %storemerge.reg2mem, !insn.addr !73
  br label %dec_label_pc_12fa, !insn.addr !73

dec_label_pc_12fa:                                ; preds = %dec_label_pc_12a9, %dec_label_pc_1293
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !74

; uselistorder directives
  uselistorder i32* %1, { 1, 0, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0, 2, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12fc:
  %0 = call i64 @createQueue(i64 5), !insn.addr !75
  %1 = call i64 @enqueue(i64 %0, i64 10), !insn.addr !76
  %2 = call i64 @enqueue(i64 %0, i64 20), !insn.addr !77
  %3 = call i64 @enqueue(i64 %0, i64 30), !insn.addr !78
  %4 = call i64 @enqueue(i64 %0, i64 40), !insn.addr !79
  %5 = call i64 @enqueue(i64 %0, i64 50), !insn.addr !80
  %6 = call i64 @enqueue(i64 %0, i64 60), !insn.addr !81
  %7 = call i64 @dequeue(i64 %0), !insn.addr !82
  %8 = and i64 %7, 4294967295, !insn.addr !83
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2021, i64 0, i64 0), i64 %8), !insn.addr !84
  %10 = call i64 @dequeue(i64 %0), !insn.addr !85
  %11 = and i64 %10, 4294967295, !insn.addr !86
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2021, i64 0, i64 0), i64 %11), !insn.addr !87
  %13 = call i64 @enqueue(i64 %0, i64 70), !insn.addr !88
  %14 = call i64 @dequeue(i64 %0), !insn.addr !89
  %15 = and i64 %14, 4294967295, !insn.addr !90
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2021, i64 0, i64 0), i64 %15), !insn.addr !91
  %17 = call i64 @dequeue(i64 %0), !insn.addr !92
  %18 = and i64 %17, 4294967295, !insn.addr !93
  %19 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2021, i64 0, i64 0), i64 %18), !insn.addr !94
  %20 = call i64 @dequeue(i64 %0), !insn.addr !95
  %21 = and i64 %20, 4294967295, !insn.addr !96
  %22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2021, i64 0, i64 0), i64 %21), !insn.addr !97
  ret i64 0, !insn.addr !98

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 0, 3, 1, 2, 4, 5 }
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 10, 2, 0, 11, 9 }
  uselistorder i64 4294967295, { 1, 2, 3, 4, 5, 0 }
  uselistorder i64 (i64)* @dequeue, { 4, 3, 2, 1, 0 }
  uselistorder i64 30, { 1, 0 }
  uselistorder i64 (i64, i64)* @enqueue, { 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1440:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !99

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 6, 7, 3, 0, 8, 4 }
}

declare i32 @puts(i8*) local_unnamed_addr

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
!25 = !{i64 4501}
!26 = !{i64 4509}
!27 = !{i64 4530}
!28 = !{i64 4542}
!29 = !{i64 4552}
!30 = !{i64 4559}
!31 = !{i64 4570}
!32 = !{i64 4581}
!33 = !{i64 4593}
!34 = !{i64 4594}
!35 = !{i64 4617}
!36 = !{i64 4624}
!37 = !{i64 4627}
!38 = !{i64 4629}
!39 = !{i64 4641}
!40 = !{i64 4646}
!41 = !{i64 4652}
!42 = !{i64 4655}
!43 = !{i64 4667}
!44 = !{i64 4668}
!45 = !{i64 4678}
!46 = !{i64 4697}
!47 = !{i64 4701}
!48 = !{i64 4704}
!49 = !{i64 4707}
!50 = !{i64 4713}
!51 = !{i64 4716}
!52 = !{i64 4723}
!53 = !{i64 4727}
!54 = !{i64 4728}
!55 = !{i64 4748}
!56 = !{i64 4751}
!57 = !{i64 4753}
!58 = !{i64 4765}
!59 = !{i64 4775}
!60 = !{i64 4788}
!61 = !{i64 4791}
!62 = !{i64 4793}
!63 = !{i64 4797}
!64 = !{i64 4800}
!65 = !{i64 4812}
!66 = !{i64 4819}
!67 = !{i64 4824}
!68 = !{i64 4825}
!69 = !{i64 4835}
!70 = !{i64 4842}
!71 = !{i64 4845}
!72 = !{i64 4852}
!73 = !{i64 4855}
!74 = !{i64 4859}
!75 = !{i64 4877}
!76 = !{i64 4898}
!77 = !{i64 4915}
!78 = !{i64 4932}
!79 = !{i64 4949}
!80 = !{i64 4966}
!81 = !{i64 4983}
!82 = !{i64 4995}
!83 = !{i64 5000}
!84 = !{i64 5017}
!85 = !{i64 5029}
!86 = !{i64 5034}
!87 = !{i64 5051}
!88 = !{i64 5068}
!89 = !{i64 5080}
!90 = !{i64 5085}
!91 = !{i64 5102}
!92 = !{i64 5114}
!93 = !{i64 5119}
!94 = !{i64 5136}
!95 = !{i64 5148}
!96 = !{i64 5153}
!97 = !{i64 5170}
!98 = !{i64 5181}
!99 = !{i64 5196}
