source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [11 x i8] c"safe input\00"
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1060(i8* %s, i32 %maxlen, i8* %format, i64 %arg) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 @vsnprintf(i8* %s, i32 %maxlen, i8* %format, i64 %arg), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4778, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1169:
  %rax.0.reg2mem = alloca i64, !insn.addr !24
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !25
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !26
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !26
  %3 = call i32 @vsnprintf(i8* nonnull %1, i32 100, i8* %2, i64 0), !insn.addr !26
  %4 = zext i32 %3 to i64, !insn.addr !27
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %6 = icmp eq i64 %0, %5, !insn.addr !28
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !29
  br i1 %6, label %dec_label_pc_11c5, label %dec_label_pc_11c0, !insn.addr !29

dec_label_pc_11c0:                                ; preds = %dec_label_pc_1169
  call void @__stack_chk_fail(), !insn.addr !30
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !30
  br label %dec_label_pc_11c5, !insn.addr !30

dec_label_pc_11c5:                                ; preds = %dec_label_pc_11c0, %dec_label_pc_1169
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !31
}

define i64 @function_good(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c7:
  %0 = alloca i128
  %1 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %2 = load i64, i64* %1
  %3 = load i128, i128* %0
  %4 = load i128, i128* %0
  %5 = load i128, i128* %0
  %6 = load i128, i128* %0
  %7 = load i128, i128* %0
  %8 = load i128, i128* %0
  %9 = load i128, i128* %0
  %10 = load i128, i128* %0
  %stack_var_-296 = alloca i64, align 8
  %stack_var_-320 = alloca i32, align 4
  %11 = trunc i64 %2 to i8, !insn.addr !33
  %12 = icmp eq i8 %11, 0, !insn.addr !33
  br i1 %12, label %dec_label_pc_1224, label %dec_label_pc_1204, !insn.addr !34

dec_label_pc_1204:                                ; preds = %dec_label_pc_11c7
  %13 = call i64 @__asm_movaps(i128 %10), !insn.addr !35
  %14 = call i64 @__asm_movaps(i128 %9), !insn.addr !36
  %15 = call i64 @__asm_movaps(i128 %8), !insn.addr !37
  %16 = call i64 @__asm_movaps(i128 %7), !insn.addr !38
  %17 = call i64 @__asm_movaps(i128 %6), !insn.addr !39
  %18 = call i64 @__asm_movaps(i128 %5), !insn.addr !40
  %19 = call i64 @__asm_movaps(i128 %4), !insn.addr !41
  %20 = call i64 @__asm_movaps(i128 %3), !insn.addr !42
  br label %dec_label_pc_1224, !insn.addr !42

dec_label_pc_1224:                                ; preds = %dec_label_pc_1204, %dec_label_pc_11c7
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !43
  store i32 8, i32* %stack_var_-320, align 4, !insn.addr !44
  %22 = ptrtoint i32* %stack_var_-320 to i64, !insn.addr !45
  %23 = bitcast i64* %stack_var_-296 to i8*, !insn.addr !46
  %24 = inttoptr i64 %arg1 to i8*, !insn.addr !46
  %25 = call i32 @vsnprintf(i8* nonnull %23, i32 100, i8* %24, i64 %22), !insn.addr !46
  %26 = zext i32 %25 to i64, !insn.addr !47
  %27 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %28 = icmp eq i64 %21, %27, !insn.addr !48
  store i64 %26, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %28, label %dec_label_pc_12a8, label %dec_label_pc_12a3, !insn.addr !49

dec_label_pc_12a3:                                ; preds = %dec_label_pc_1224
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_12a8, !insn.addr !50

dec_label_pc_12a8:                                ; preds = %dec_label_pc_12a3, %dec_label_pc_1224
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder i128* %0, { 7, 6, 5, 4, 3, 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12aa:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64, !insn.addr !52
  %1 = load i64, i64* %0
  %2 = load i64, i64* %0
  %3 = load i64, i64* %0
  %4 = load i64, i64* %0
  %5 = trunc i64 %argc to i32, !insn.addr !53
  %6 = icmp sgt i32 %5, 1, !insn.addr !54
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !54
  br i1 %6, label %dec_label_pc_12ca, label %dec_label_pc_12f6, !insn.addr !54

dec_label_pc_12ca:                                ; preds = %dec_label_pc_12aa
  %7 = ptrtoint i8** %argv to i64
  %8 = add i64 %7, 8, !insn.addr !55
  %9 = inttoptr i64 %8 to i64*, !insn.addr !56
  %10 = load i64, i64* %9, align 8, !insn.addr !56
  %11 = call i64 @function_bad(i64 %10), !insn.addr !57
  %12 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2004 to i64), i64 %7, i64 %3, i64 %4, i64 %2, i64 %1), !insn.addr !58
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !59
  br label %dec_label_pc_12f6, !insn.addr !59

dec_label_pc_12f6:                                ; preds = %dec_label_pc_12aa, %dec_label_pc_12ca
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64* %0, { 3, 2, 1, 0 }
  uselistorder i64 0, { 0, 3, 5, 2, 1, 6, 4 }
  uselistorder label %dec_label_pc_12f6, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12f8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 4, 9, 5, 3, 11, 10, 6, 2, 0, 12, 7, 1, 13, 8 }
}

declare i32 @vsnprintf(i8*, i32, i8*, i64) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4479}
!26 = !{i64 4518}
!27 = !{i64 4526}
!28 = !{i64 4533}
!29 = !{i64 4542}
!30 = !{i64 4544}
!31 = !{i64 4550}
!32 = !{i64 4551}
!33 = !{i64 4608}
!34 = !{i64 4610}
!35 = !{i64 4612}
!36 = !{i64 4616}
!37 = !{i64 4620}
!38 = !{i64 4624}
!39 = !{i64 4628}
!40 = !{i64 4632}
!41 = !{i64 4636}
!42 = !{i64 4640}
!43 = !{i64 4644}
!44 = !{i64 4662}
!45 = !{i64 4707}
!46 = !{i64 4736}
!47 = !{i64 4747}
!48 = !{i64 4760}
!49 = !{i64 4769}
!50 = !{i64 4771}
!51 = !{i64 4777}
!52 = !{i64 4778}
!53 = !{i64 4790}
!54 = !{i64 4801}
!55 = !{i64 4814}
!56 = !{i64 4818}
!57 = !{i64 4824}
!58 = !{i64 4844}
!59 = !{i64 4849}
!60 = !{i64 4855}
!61 = !{i64 4868}
