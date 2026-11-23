source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [12 x i8] c"Result: %s\0A\00"
@global_var_2013 = constant [11 x i8] c"safe input\00"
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

define i32 @function_10a0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i8* %s, i32 %n, i32 %flag, i32 %slen, i8* %format, i64 %ap) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @__vsnprintf_chk(i8* %s, i32 %n, i32 %flag, i32 %slen, i8* %format, i64 %ap), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5233, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @sink_function_bad(i64* %arg1, i64 %arg2, i8* %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !27
  %12 = icmp eq i8 %11, 0, !insn.addr !27
  br i1 %12, label %dec_label_pc_1206, label %dec_label_pc_11e6, !insn.addr !28

dec_label_pc_11e6:                                ; preds = %dec_label_pc_11a9
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !29
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !30
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !31
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !32
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !33
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !34
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !35
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !36
  br label %dec_label_pc_1206, !insn.addr !36

dec_label_pc_1206:                                ; preds = %dec_label_pc_11e6, %dec_label_pc_11a9
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !37
  store i32 24, i32* %stack_var_-216, align 4, !insn.addr !38
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !39
  %23 = bitcast i64* %arg1 to i8*, !insn.addr !40
  %24 = trunc i64 %arg2 to i32, !insn.addr !40
  %25 = call i32 @__vsnprintf_chk(i8* %23, i32 %24, i32 0, i32 %24, i8* %arg3, i64 %22), !insn.addr !40
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %27 = icmp eq i64 %21, %26, !insn.addr !41
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !42
  br i1 %27, label %dec_label_pc_1296, label %dec_label_pc_1291, !insn.addr !42

dec_label_pc_1291:                                ; preds = %dec_label_pc_1206
  call void @__stack_chk_fail(), !insn.addr !43
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_1296, !insn.addr !43

dec_label_pc_1296:                                ; preds = %dec_label_pc_1291, %dec_label_pc_1206
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @sink_function_good(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1298:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-216 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !46
  %12 = icmp eq i8 %11, 0, !insn.addr !46
  br i1 %12, label %dec_label_pc_12f5, label %dec_label_pc_12d5, !insn.addr !47

dec_label_pc_12d5:                                ; preds = %dec_label_pc_1298
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !48
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !49
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !50
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !51
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !52
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !53
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !54
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !55
  br label %dec_label_pc_12f5, !insn.addr !55

dec_label_pc_12f5:                                ; preds = %dec_label_pc_12d5, %dec_label_pc_1298
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !56
  store i32 24, i32* %stack_var_-216, align 4, !insn.addr !57
  %22 = ptrtoint i32* %stack_var_-216 to i64, !insn.addr !58
  %23 = inttoptr i64 %arg1 to i8*, !insn.addr !59
  %24 = trunc i64 %arg2 to i32, !insn.addr !59
  %25 = inttoptr i64 %arg3 to i8*, !insn.addr !59
  %26 = call i32 @__vsnprintf_chk(i8* %23, i32 %24, i32 0, i32 %24, i8* %25, i64 %22), !insn.addr !59
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %28 = icmp eq i64 %21, %27, !insn.addr !60
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %28, label %dec_label_pc_1385, label %dec_label_pc_1380, !insn.addr !61

dec_label_pc_1380:                                ; preds = %dec_label_pc_12f5
  call void @__stack_chk_fail(), !insn.addr !62
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_1385, !insn.addr !62

dec_label_pc_1385:                                ; preds = %dec_label_pc_1380, %dec_label_pc_12f5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (i8*, i32, i32, i32, i8*, i64)* @__vsnprintf_chk, { 1, 0, 2 }
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1387:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !64
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %stack_var_-120 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !65
  %4 = call i64 @sink_function_bad(i64* nonnull %stack_var_-120, i64 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64 %arg1, i64 %2, i64 %1), !insn.addr !66
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !67
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %7 = icmp eq i64 %3, %6, !insn.addr !68
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !69
  br i1 %7, label %dec_label_pc_13fa, label %dec_label_pc_13f5, !insn.addr !69

dec_label_pc_13f5:                                ; preds = %dec_label_pc_1387
  call void @__stack_chk_fail(), !insn.addr !70
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_13fa, !insn.addr !70

dec_label_pc_13fa:                                ; preds = %dec_label_pc_13f5, %dec_label_pc_1387
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !71

; uselistorder directives
  uselistorder i64* %0, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_13fc:
  %rax.0.reg2mem = alloca i64, !insn.addr !72
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !74
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !74
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !74
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2007, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !75
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !76
  %6 = icmp eq i64 %0, %5, !insn.addr !76
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !77
  br i1 %6, label %dec_label_pc_146f, label %dec_label_pc_146a, !insn.addr !77

dec_label_pc_146a:                                ; preds = %dec_label_pc_13fc
  call void @__stack_chk_fail(), !insn.addr !78
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_146f, !insn.addr !78

dec_label_pc_146f:                                ; preds = %dec_label_pc_146a, %dec_label_pc_13fc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !79

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 3, 0, 1, 2, 4 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1471:
  %storemerge.reg2mem = alloca i64, !insn.addr !80
  %0 = trunc i64 %argc to i32, !insn.addr !81
  %1 = icmp sgt i32 %0, 1, !insn.addr !82
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !82
  br i1 %1, label %dec_label_pc_1491, label %dec_label_pc_14b8, !insn.addr !82

dec_label_pc_1491:                                ; preds = %dec_label_pc_1471
  %2 = ptrtoint i8** %argv to i64, !insn.addr !83
  %3 = add i64 %2, 8, !insn.addr !84
  %4 = inttoptr i64 %3 to i64*, !insn.addr !85
  %5 = load i64, i64* %4, align 8, !insn.addr !85
  %6 = call i64 @function_bad(i64 %5), !insn.addr !86
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2013 to i64)), !insn.addr !87
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !88
  br label %dec_label_pc_14b8, !insn.addr !88

dec_label_pc_14b8:                                ; preds = %dec_label_pc_1471, %dec_label_pc_1491
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !89

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 7, 8, 9, 10, 3, 4, 12, 6, 5, 13, 11 }
  uselistorder label %dec_label_pc_14b8, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14bc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !90

; uselistorder directives
  uselistorder i32 1, { 6, 13, 7, 14, 8, 15, 9, 5, 16, 10, 4, 1, 17, 11, 3, 0, 2, 18, 12 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i32 @__vsnprintf_chk(i8*, i32, i32, i32, i8*, i64) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__asm_movaps(i128) local_unnamed_addr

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
!26 = !{i64 4521}
!27 = !{i64 4578}
!28 = !{i64 4580}
!29 = !{i64 4582}
!30 = !{i64 4586}
!31 = !{i64 4590}
!32 = !{i64 4594}
!33 = !{i64 4598}
!34 = !{i64 4602}
!35 = !{i64 4606}
!36 = !{i64 4610}
!37 = !{i64 4614}
!38 = !{i64 4632}
!39 = !{i64 4712}
!40 = !{i64 4729}
!41 = !{i64 4742}
!42 = !{i64 4751}
!43 = !{i64 4753}
!44 = !{i64 4759}
!45 = !{i64 4760}
!46 = !{i64 4817}
!47 = !{i64 4819}
!48 = !{i64 4821}
!49 = !{i64 4825}
!50 = !{i64 4829}
!51 = !{i64 4833}
!52 = !{i64 4837}
!53 = !{i64 4841}
!54 = !{i64 4845}
!55 = !{i64 4849}
!56 = !{i64 4853}
!57 = !{i64 4871}
!58 = !{i64 4951}
!59 = !{i64 4968}
!60 = !{i64 4981}
!61 = !{i64 4990}
!62 = !{i64 4992}
!63 = !{i64 4998}
!64 = !{i64 4999}
!65 = !{i64 5015}
!66 = !{i64 5061}
!67 = !{i64 5088}
!68 = !{i64 5098}
!69 = !{i64 5107}
!70 = !{i64 5109}
!71 = !{i64 5115}
!72 = !{i64 5116}
!73 = !{i64 5132}
!74 = !{i64 5178}
!75 = !{i64 5205}
!76 = !{i64 5215}
!77 = !{i64 5224}
!78 = !{i64 5226}
!79 = !{i64 5232}
!80 = !{i64 5233}
!81 = !{i64 5245}
!82 = !{i64 5256}
!83 = !{i64 5265}
!84 = !{i64 5269}
!85 = !{i64 5273}
!86 = !{i64 5279}
!87 = !{i64 5294}
!88 = !{i64 5299}
!89 = !{i64 5305}
!90 = !{i64 5320}
