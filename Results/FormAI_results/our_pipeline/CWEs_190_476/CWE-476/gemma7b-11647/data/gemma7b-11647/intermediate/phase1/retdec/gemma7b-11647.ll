source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [13 x i8] c"Enter name: \00"
@global_var_2011 = constant [3 x i8] c"%s\00"
@global_var_2014 = constant [17 x i8] c"Enter password: \00"
@global_var_2025 = constant [10 x i8] c"Name: %s\0A\00"
@global_var_202f = constant [14 x i8] c"Password: %s\0A\00"
@global_var_203d = constant [16 x i8] c"1. Add Password\00"
@global_var_204d = constant [21 x i8] c"2. Display Passwords\00"
@global_var_2062 = constant [20 x i8] c"Enter your choice: \00"
@global_var_2076 = constant [3 x i8] c"%d\00"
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

define i32 @function_10a0(i32 %c) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10d0(i32 %size) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_10f0(i32 %status) local_unnamed_addr {
dec_label_pc_10f0:
  call void @exit(i32 %status), !insn.addr !12
  ret void, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4935, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @addPassword(i64* %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @malloc(i32 24), !insn.addr !28
  %2 = ptrtoint i64* %1 to i64, !insn.addr !28
  %3 = call i64* @malloc(i32 20), !insn.addr !29
  %4 = ptrtoint i64* %3 to i64, !insn.addr !29
  store i64 %4, i64* %1, align 8, !insn.addr !30
  %5 = call i64* @malloc(i32 20), !insn.addr !31
  %6 = ptrtoint i64* %5 to i64, !insn.addr !31
  %7 = add i64 %2, 8, !insn.addr !32
  %8 = inttoptr i64 %7 to i64*, !insn.addr !32
  store i64 %6, i64* %8, align 8, !insn.addr !32
  %9 = add i64 %2, 16, !insn.addr !33
  %10 = inttoptr i64 %9 to i64*, !insn.addr !33
  store i64 0, i64* %10, align 8, !insn.addr !33
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %12 = load i64, i64* %1, align 8, !insn.addr !35
  %13 = inttoptr i64 %12 to i8**, !insn.addr !36
  %14 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2011, i64 0, i64 0), i8** %13), !insn.addr !36
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2014, i64 0, i64 0)), !insn.addr !37
  %16 = load i64, i64* %8, align 8, !insn.addr !38
  %17 = inttoptr i64 %16 to i8**, !insn.addr !39
  %18 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2011, i64 0, i64 0), i8** %17), !insn.addr !39
  store i64 %2, i64* inttoptr (i64 add (i64 ptrtoint ([3 x i8]* @global_var_2011 to i64), i64 16) to i64*), align 8, !insn.addr !40
  store i64 %2, i64* %arg1, align 8, !insn.addr !41
  ret i64 %0, !insn.addr !42

; uselistorder directives
  uselistorder i64 %2, { 1, 0, 2, 3 }
  uselistorder [3 x i8]* @global_var_2011, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
}

define i64 @displayPasswords(i64 %arg1) local_unnamed_addr {
dec_label_pc_12d7:
  %rax.0.lcssa.reg2mem = alloca i64, !insn.addr !43
  %storemerge1.reg2mem = alloca i64, !insn.addr !43
  %0 = icmp eq i64 %arg1, 0, !insn.addr !44
  %1 = icmp eq i1 %0, false, !insn.addr !45
  store i64 %arg1, i64* %storemerge1.reg2mem, !insn.addr !45
  br i1 %1, label %dec_label_pc_12e9, label %dec_label_pc_1343, !insn.addr !45

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12d7, %dec_label_pc_12e9
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %2 = inttoptr i64 %storemerge1.reload to i64*, !insn.addr !46
  %3 = load i64, i64* %2, align 8, !insn.addr !46
  %4 = inttoptr i64 %3 to i8*, !insn.addr !47
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2025, i64 0, i64 0), i8* %4), !insn.addr !47
  %6 = add i64 %storemerge1.reload, 8, !insn.addr !48
  %7 = inttoptr i64 %6 to i64*, !insn.addr !48
  %8 = load i64, i64* %7, align 8, !insn.addr !48
  %9 = inttoptr i64 %8 to i8*, !insn.addr !49
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_202f, i64 0, i64 0), i8* %9), !insn.addr !49
  %11 = call i32 @putchar(i32 10), !insn.addr !50
  %12 = add i64 %storemerge1.reload, 16, !insn.addr !51
  %13 = inttoptr i64 %12 to i64*, !insn.addr !51
  %14 = load i64, i64* %13, align 8, !insn.addr !51
  %15 = icmp eq i64 %14, 0, !insn.addr !44
  %16 = icmp eq i1 %15, false, !insn.addr !45
  store i64 %14, i64* %storemerge1.reg2mem, !insn.addr !45
  store i64 %14, i64* %rax.0.lcssa.reg2mem, !insn.addr !45
  br i1 %16, label %dec_label_pc_12e9, label %dec_label_pc_1343, !insn.addr !45

dec_label_pc_1343:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_12d7
  %rax.0.lcssa.reload = load i64, i64* %rax.0.lcssa.reg2mem
  ret i64 %rax.0.lcssa.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64 %storemerge1.reload, { 0, 2, 1 }
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder i64 16, { 1, 0, 2 }
  uselistorder i1 false, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12e9, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1347:
  %stack_var_-28 = alloca i64, align 8
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !53
  store i64 0, i64* %stack_var_-24, align 8, !insn.addr !54
  br label %dec_label_pc_136a, !insn.addr !54

dec_label_pc_136a:                                ; preds = %dec_label_pc_13ec, %dec_label_pc_1347
  %1 = call i32 @puts(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_203d, i64 0, i64 0)), !insn.addr !55
  %2 = call i32 @puts(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_204d, i64 0, i64 0)), !insn.addr !56
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2062, i64 0, i64 0)), !insn.addr !57
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2076, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !58
  %5 = load i64, i64* %stack_var_-28, align 8, !insn.addr !59
  %6 = trunc i64 %5 to i32, !insn.addr !60
  switch i32 %6, label %dec_label_pc_13e2 [
    i32 1, label %dec_label_pc_13c6
    i32 2, label %dec_label_pc_13d4
  ]

dec_label_pc_13c6:                                ; preds = %dec_label_pc_136a
  %7 = call i64 @addPassword(i64* nonnull %stack_var_-24), !insn.addr !61
  br label %dec_label_pc_13ec, !insn.addr !62

dec_label_pc_13d4:                                ; preds = %dec_label_pc_136a
  %8 = load i64, i64* %stack_var_-24, align 8, !insn.addr !63
  %9 = call i64 @displayPasswords(i64 %8), !insn.addr !64
  br label %dec_label_pc_13ec, !insn.addr !65

dec_label_pc_13e2:                                ; preds = %dec_label_pc_136a
  call void @exit(i32 0), !insn.addr !66
  unreachable, !insn.addr !66

dec_label_pc_13ec:                                ; preds = %dec_label_pc_13d4, %dec_label_pc_13c6
  br label %dec_label_pc_136a, !insn.addr !67

; uselistorder directives
  uselistorder i64* %stack_var_-24, { 1, 0, 2 }
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 3, 4, 1, 0, 5 }
  uselistorder i64 0, { 3, 4, 5, 6, 7, 8, 9, 10, 22, 23, 11, 12, 13, 14, 2, 15, 16, 17, 18, 19, 20, 24, 25, 1, 0, 26, 21 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !68

; uselistorder directives
  uselistorder i32 1, { 1, 5, 7, 6, 3, 2, 0, 8, 4 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!28 = !{i64 4606}
!29 = !{i64 4620}
!30 = !{i64 4632}
!31 = !{i64 4640}
!32 = !{i64 4652}
!33 = !{i64 4660}
!34 = !{i64 4683}
!35 = !{i64 4692}
!36 = !{i64 4713}
!37 = !{i64 4733}
!38 = !{i64 4742}
!39 = !{i64 4764}
!40 = !{i64 4805}
!41 = !{i64 4817}
!42 = !{i64 4822}
!43 = !{i64 4823}
!44 = !{i64 4924}
!45 = !{i64 4929}
!46 = !{i64 4845}
!47 = !{i64 4866}
!48 = !{i64 4875}
!49 = !{i64 4897}
!50 = !{i64 4907}
!51 = !{i64 4916}
!52 = !{i64 4934}
!53 = !{i64 4947}
!54 = !{i64 4962}
!55 = !{i64 4980}
!56 = !{i64 4995}
!57 = !{i64 5015}
!58 = !{i64 5042}
!59 = !{i64 5047}
!60 = !{i64 5050}
!61 = !{i64 5069}
!62 = !{i64 5074}
!63 = !{i64 5076}
!64 = !{i64 5083}
!65 = !{i64 5088}
!66 = !{i64 5095}
!67 = !{i64 5100}
!68 = !{i64 5120}
