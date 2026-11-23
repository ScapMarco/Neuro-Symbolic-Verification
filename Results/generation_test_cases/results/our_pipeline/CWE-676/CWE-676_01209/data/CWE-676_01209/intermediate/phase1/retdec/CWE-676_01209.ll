source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = constant [3 x i32] %wide-string
@1 = external global i32
@global_var_320 = constant i32 1768697188
@global_var_2004 = constant [3 x i32] %wide-string

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 16360 to i64*), align 8, !insn.addr !1
  %1 = icmp eq i64 %0, 0, !insn.addr !2
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !3
  br i1 %1, label %dec_label_pc_1016, label %dec_label_pc_1014, !insn.addr !3

dec_label_pc_1014:                                ; preds = %dec_label_pc_1000
  call void @__gmon_start__(), !insn.addr !4
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !4
  br label %dec_label_pc_1016, !insn.addr !4

dec_label_pc_1016:                                ; preds = %dec_label_pc_1014, %dec_label_pc_1000
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !5
}

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_10f0(i32* %s, i32 %n, i32* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @vswprintf(i32* %s, i32 %n, i32* %format, i64 %arg), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1100(i32* %s, i32 %n, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i32*, i32, i32*, ...) @swprintf(i32* %s, i32 %n, i32* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4924, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !31
  %2 = call i32 @vswprintf(i32* nonnull %1, i32 100, i32* getelementptr inbounds ([3 x i32], [3 x i32]* @global_var_2004, i64 0, i64 0), i64 %arg1), !insn.addr !31
  %3 = zext i32 %2 to i64, !insn.addr !32
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %5 = icmp eq i64 %0, %4, !insn.addr !33
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %5, label %dec_label_pc_1273, label %dec_label_pc_126e, !insn.addr !34

dec_label_pc_126e:                                ; preds = %dec_label_pc_1209
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1273, !insn.addr !35

dec_label_pc_1273:                                ; preds = %dec_label_pc_126e, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1275:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %storemerge.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = call i64* @malloc(i32 ptrtoint (i32* @global_var_320 to i32)), !insn.addr !39
  %2 = icmp eq i64* %1, null, !insn.addr !40
  %3 = icmp eq i1 %2, false, !insn.addr !41
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !41
  br i1 %3, label %dec_label_pc_12bc, label %dec_label_pc_1326, !insn.addr !41

dec_label_pc_12bc:                                ; preds = %dec_label_pc_1275
  %4 = bitcast i64* %1 to i32*
  %5 = call i32 (i32*, i32, i32*, ...) @swprintf(i32* %4, i32 200, i32* getelementptr inbounds ([3 x i32], [3 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %6 = ptrtoint i64* %1 to i64, !insn.addr !43
  %7 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !44
  %8 = call i32 @vswprintf(i32* nonnull %7, i32 100, i32* getelementptr inbounds ([3 x i32], [3 x i32]* @global_var_2004, i64 0, i64 0), i64 %6), !insn.addr !44
  call void @free(i64* %1), !insn.addr !45
  %9 = zext i32 %8 to i64, !insn.addr !46
  store i64 %9, i64* %storemerge.reg2mem, !insn.addr !46
  br label %dec_label_pc_1326, !insn.addr !46

dec_label_pc_1326:                                ; preds = %dec_label_pc_1275, %dec_label_pc_12bc
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %11 = icmp eq i64 %0, %10, !insn.addr !47
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %11, label %dec_label_pc_133a, label %dec_label_pc_1335, !insn.addr !48

dec_label_pc_1335:                                ; preds = %dec_label_pc_1326
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_133a, !insn.addr !49

dec_label_pc_133a:                                ; preds = %dec_label_pc_1335, %dec_label_pc_1326
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64* %1, { 1, 0, 3, 2 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32*, i32, i32*, i64)* @vswprintf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1326, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_133c:
  %storemerge.reg2mem = alloca i64, !insn.addr !51
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp sgt i32 %0, 1, !insn.addr !53
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_135f, label %dec_label_pc_13e0, !insn.addr !53

dec_label_pc_135f:                                ; preds = %dec_label_pc_133c
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !56
  %5 = load i64, i64* %4, align 8, !insn.addr !56
  %6 = inttoptr i64 %5 to i8*, !insn.addr !57
  %7 = call i32 @strlen(i8* %6), !insn.addr !57
  %8 = mul i32 %7, 4, !insn.addr !58
  %9 = add i32 %8, 4, !insn.addr !59
  %10 = call i64* @malloc(i32 %9), !insn.addr !60
  %11 = ptrtoint i64* %10 to i64, !insn.addr !60
  %12 = load i64, i64* %4, align 8, !insn.addr !61
  %13 = inttoptr i64 %12 to i8*, !insn.addr !62
  %14 = call i32 @strlen(i8* %13), !insn.addr !62
  %15 = add i32 %14, 1, !insn.addr !63
  %16 = load i64, i64* %4, align 8, !insn.addr !64
  %17 = bitcast i64* %10 to i32*, !insn.addr !65
  %18 = inttoptr i64 %16 to i8*, !insn.addr !65
  %19 = call i32 @mbstowcs(i32* %17, i8* %18, i32 %15), !insn.addr !65
  %20 = call i64 @function_bad(i64 %11), !insn.addr !66
  %21 = call i64 @function_good(i64 %11), !insn.addr !67
  call void @free(i64* %10), !insn.addr !68
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !69
  br label %dec_label_pc_13e0, !insn.addr !69

dec_label_pc_13e0:                                ; preds = %dec_label_pc_133c, %dec_label_pc_135f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 6, 4, 1, 7, 5 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 4, { 1, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_13e0, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !71

; uselistorder directives
  uselistorder i32 1, { 1, 7, 8, 2, 9, 4, 3, 10, 5, 0, 11, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @vswprintf(i32*, i32, i32*, i64) local_unnamed_addr

declare i32 @swprintf(i32*, i32, i32*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4639}
!31 = !{i64 4686}
!32 = !{i64 4697}
!33 = !{i64 4707}
!34 = !{i64 4716}
!35 = !{i64 4718}
!36 = !{i64 4724}
!37 = !{i64 4725}
!38 = !{i64 4747}
!39 = !{i64 4767}
!40 = !{i64 4779}
!41 = !{i64 4787}
!42 = !{i64 4833}
!43 = !{i64 4838}
!44 = !{i64 4870}
!45 = !{i64 4891}
!46 = !{i64 4896}
!47 = !{i64 4906}
!48 = !{i64 4915}
!49 = !{i64 4917}
!50 = !{i64 4923}
!51 = !{i64 4924}
!52 = !{i64 4936}
!53 = !{i64 4947}
!54 = !{i64 4959}
!55 = !{i64 4963}
!56 = !{i64 4967}
!57 = !{i64 4973}
!58 = !{i64 4978}
!59 = !{i64 4982}
!60 = !{i64 4989}
!61 = !{i64 5006}
!62 = !{i64 5012}
!63 = !{i64 5017}
!64 = !{i64 5029}
!65 = !{i64 5042}
!66 = !{i64 5054}
!67 = !{i64 5066}
!68 = !{i64 5078}
!69 = !{i64 5083}
!70 = !{i64 5089}
!71 = !{i64 5104}
