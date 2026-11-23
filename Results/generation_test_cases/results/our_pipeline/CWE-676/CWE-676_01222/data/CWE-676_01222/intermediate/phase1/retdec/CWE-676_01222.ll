source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [6 x i8] c"data=\00"
@global_var_200a = constant [3 x i8] c"%s\00"
@global_var_200d = constant [18 x i8] c"Parsed value: %s\0A\00"
@global_var_201f = constant [5 x i8] c"%99s\00"
@global_var_2024 = constant [11 x i8] c"data=hello\00"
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

define i32 @function_10a0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, i8*, ...) @sscanf(i8* %s, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10b0(i8* %haystack, i8* %needle) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @strstr(i8* %haystack, i8* %needle), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4893, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %rax.1.reg2mem = alloca i64, !insn.addr !26
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %2 = call i8* @strstr(i8* %1, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !28
  %3 = icmp eq i8* %2, null, !insn.addr !29
  %4 = icmp eq i1 %3, false, !insn.addr !30
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !30
  br i1 %4, label %dec_label_pc_11f9, label %dec_label_pc_124d, !insn.addr !30

dec_label_pc_11f9:                                ; preds = %dec_label_pc_11a9
  %5 = ptrtoint i8* %2 to i64, !insn.addr !28
  %6 = add i64 %5, 5, !insn.addr !31
  %7 = inttoptr i64 %6 to i8*, !insn.addr !32
  %8 = call i32 (i8*, i8*, ...) @sscanf(i8* %7, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200a, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !32
  %9 = icmp eq i32 %8, 1, !insn.addr !33
  %10 = icmp eq i1 %9, false, !insn.addr !34
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %10, label %dec_label_pc_124d, label %dec_label_pc_1226, !insn.addr !34

dec_label_pc_1226:                                ; preds = %dec_label_pc_11f9
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_200d, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_124d, !insn.addr !36

dec_label_pc_124d:                                ; preds = %dec_label_pc_11f9, %dec_label_pc_11a9, %dec_label_pc_1226
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %13 = icmp eq i64 %0, %12, !insn.addr !37
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !38
  br i1 %13, label %dec_label_pc_1261, label %dec_label_pc_125c, !insn.addr !38

dec_label_pc_125c:                                ; preds = %dec_label_pc_124d
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !39
  br label %dec_label_pc_1261, !insn.addr !39

dec_label_pc_1261:                                ; preds = %dec_label_pc_125c, %dec_label_pc_124d
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !40

; uselistorder directives
  uselistorder i8* %2, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder label %dec_label_pc_124d, { 2, 0, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1263:
  %rax.1.reg2mem = alloca i64, !insn.addr !41
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !43
  %2 = call i8* @strstr(i8* %1, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !43
  %3 = icmp eq i8* %2, null, !insn.addr !44
  %4 = icmp eq i1 %3, false, !insn.addr !45
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %4, label %dec_label_pc_12b3, label %dec_label_pc_1307, !insn.addr !45

dec_label_pc_12b3:                                ; preds = %dec_label_pc_1263
  %5 = ptrtoint i8* %2 to i64, !insn.addr !43
  %6 = add i64 %5, 5, !insn.addr !46
  %7 = inttoptr i64 %6 to i8*, !insn.addr !47
  %8 = call i32 (i8*, i8*, ...) @sscanf(i8* %7, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201f, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !47
  %9 = icmp eq i32 %8, 1, !insn.addr !48
  %10 = icmp eq i1 %9, false, !insn.addr !49
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %10, label %dec_label_pc_1307, label %dec_label_pc_12e0, !insn.addr !49

dec_label_pc_12e0:                                ; preds = %dec_label_pc_12b3
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_200d, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !50
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1307, !insn.addr !51

dec_label_pc_1307:                                ; preds = %dec_label_pc_12b3, %dec_label_pc_1263, %dec_label_pc_12e0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %13 = icmp eq i64 %0, %12, !insn.addr !52
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !53
  br i1 %13, label %dec_label_pc_131b, label %dec_label_pc_1316, !insn.addr !53

dec_label_pc_1316:                                ; preds = %dec_label_pc_1307
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !54
  br label %dec_label_pc_131b, !insn.addr !54

dec_label_pc_131b:                                ; preds = %dec_label_pc_1316, %dec_label_pc_1307
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !55

; uselistorder directives
  uselistorder i8* %2, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @strstr, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1307, { 2, 0, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131d:
  %storemerge.reg2mem = alloca i8*, !insn.addr !56
  %0 = trunc i64 %argc to i32, !insn.addr !57
  %1 = icmp sgt i32 %0, 1, !insn.addr !58
  store i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2024, i64 0, i64 0), i8** %storemerge.reg2mem, !insn.addr !58
  br i1 %1, label %dec_label_pc_1343, label %dec_label_pc_134f, !insn.addr !58

dec_label_pc_1343:                                ; preds = %dec_label_pc_131d
  %2 = ptrtoint i8** %argv to i64, !insn.addr !59
  %3 = add i64 %2, 8, !insn.addr !60
  %4 = inttoptr i64 %3 to i64*, !insn.addr !60
  %5 = load i64, i64* %4, align 8, !insn.addr !60
  %6 = inttoptr i64 %5 to i8*, !insn.addr !61
  store i8* %6, i8** %storemerge.reg2mem, !insn.addr !61
  br label %dec_label_pc_134f, !insn.addr !61

dec_label_pc_134f:                                ; preds = %dec_label_pc_131d, %dec_label_pc_1343
  %storemerge.reload = load i8*, i8** %storemerge.reg2mem
  %7 = ptrtoint i8* %storemerge.reload to i64, !insn.addr !62
  %8 = call i64 @function_bad(i64 %7), !insn.addr !63
  %9 = call i64 @function_good(i64 %7), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i8** %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 3, 5, 6, 0, 7, 8, 1, 9, 10, 11, 12, 13, 14, 16, 4, 2, 17, 15 }
  uselistorder label %dec_label_pc_134f, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1370:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 10, 2, 8, 11, 4, 3, 9, 12, 6, 5, 0, 13, 7 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @sscanf(i8*, i8*, ...) local_unnamed_addr

declare i8* @strstr(i8*, i8*) local_unnamed_addr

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
!27 = !{i64 4543}
!28 = !{i64 4578}
!29 = !{i64 4587}
!30 = !{i64 4592}
!31 = !{i64 4601}
!32 = !{i64 4632}
!33 = !{i64 4640}
!34 = !{i64 4644}
!35 = !{i64 4668}
!36 = !{i64 4678}
!37 = !{i64 4689}
!38 = !{i64 4698}
!39 = !{i64 4700}
!40 = !{i64 4706}
!41 = !{i64 4707}
!42 = !{i64 4729}
!43 = !{i64 4764}
!44 = !{i64 4773}
!45 = !{i64 4778}
!46 = !{i64 4787}
!47 = !{i64 4818}
!48 = !{i64 4826}
!49 = !{i64 4830}
!50 = !{i64 4854}
!51 = !{i64 4864}
!52 = !{i64 4875}
!53 = !{i64 4884}
!54 = !{i64 4886}
!55 = !{i64 4892}
!56 = !{i64 4893}
!57 = !{i64 4905}
!58 = !{i64 4916}
!59 = !{i64 4931}
!60 = !{i64 4935}
!61 = !{i64 4939}
!62 = !{i64 4943}
!63 = !{i64 4950}
!64 = !{i64 4962}
!65 = !{i64 4973}
!66 = !{i64 4988}
