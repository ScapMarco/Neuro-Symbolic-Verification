source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"%s\00"
@global_var_2007 = constant [5 x i8] c"test\00"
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

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10d0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4939, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = call i64* @malloc(i32 200), !insn.addr !30
  %2 = icmp eq i64* %1, null, !insn.addr !31
  br i1 %2, label %dec_label_pc_127f, label %dec_label_pc_1223, !insn.addr !32

dec_label_pc_1223:                                ; preds = %dec_label_pc_11e9
  %3 = bitcast i64* %1 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %5 = call i32 (i8*, i8*, ...) @sprintf(i8* %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %4), !insn.addr !33
  %6 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !34
  %7 = call i32 (i8*, i8*, ...) @sprintf(i8* nonnull %6, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %1), !insn.addr !34
  %8 = call i32 @puts(i8* nonnull %6), !insn.addr !35
  call void @free(i64* nonnull %1), !insn.addr !36
  br label %dec_label_pc_127f, !insn.addr !37

dec_label_pc_127f:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_1223
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %10 = icmp eq i64 %0, %9, !insn.addr !38
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %10, label %dec_label_pc_1293, label %dec_label_pc_128e, !insn.addr !39

dec_label_pc_128e:                                ; preds = %dec_label_pc_127f
  call void @__stack_chk_fail(), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_1293, !insn.addr !40

dec_label_pc_1293:                                ; preds = %dec_label_pc_128e, %dec_label_pc_127f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41

; uselistorder directives
  uselistorder i64* %1, { 0, 1, 3, 2 }
  uselistorder i32 (i8*, i8*, ...)* @sprintf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_127f, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1295:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = call i64* @malloc(i32 200), !insn.addr !44
  %2 = icmp eq i64* %1, null, !insn.addr !45
  br i1 %2, label %dec_label_pc_1335, label %dec_label_pc_12cf, !insn.addr !46

dec_label_pc_12cf:                                ; preds = %dec_label_pc_1295
  %3 = bitcast i64* %1 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !47
  %5 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %3, i32 200, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i8* %4), !insn.addr !47
  %6 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !48
  %7 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %6, i32 100, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %1), !insn.addr !48
  %8 = call i32 @puts(i8* nonnull %6), !insn.addr !49
  call void @free(i64* nonnull %1), !insn.addr !50
  br label %dec_label_pc_1335, !insn.addr !51

dec_label_pc_1335:                                ; preds = %dec_label_pc_1295, %dec_label_pc_12cf
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %10 = icmp eq i64 %0, %9, !insn.addr !52
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %10, label %dec_label_pc_1349, label %dec_label_pc_1344, !insn.addr !53

dec_label_pc_1344:                                ; preds = %dec_label_pc_1335
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1349, !insn.addr !54

dec_label_pc_1349:                                ; preds = %dec_label_pc_1344, %dec_label_pc_1335
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !55

; uselistorder directives
  uselistorder i64* %1, { 0, 1, 3, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1335, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_134b:
  %0 = trunc i64 %argc to i32, !insn.addr !56
  %1 = icmp slt i32 %0, 2, !insn.addr !57
  br i1 %1, label %dec_label_pc_1379, label %dec_label_pc_1364, !insn.addr !57

dec_label_pc_1364:                                ; preds = %dec_label_pc_134b
  %2 = ptrtoint i8** %argv to i64, !insn.addr !58
  %3 = add i64 %2, 8, !insn.addr !59
  %4 = inttoptr i64 %3 to i64*, !insn.addr !60
  %5 = load i64, i64* %4, align 8, !insn.addr !60
  %6 = call i64 @function_bad(i64 %5), !insn.addr !61
  br label %dec_label_pc_1388, !insn.addr !62

dec_label_pc_1379:                                ; preds = %dec_label_pc_134b
  %7 = call i64 @function_bad(i64 ptrtoint ([5 x i8]* @global_var_2007 to i64)), !insn.addr !63
  br label %dec_label_pc_1388, !insn.addr !63

dec_label_pc_1388:                                ; preds = %dec_label_pc_1379, %dec_label_pc_1364
  %8 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_2007 to i64)), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 5, 6, 8, 4, 2, 9, 7 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 6, 3, 0, 7, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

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
!28 = !{i64 4585}
!29 = !{i64 4607}
!30 = !{i64 4627}
!31 = !{i64 4636}
!32 = !{i64 4641}
!33 = !{i64 4672}
!34 = !{i64 4703}
!35 = !{i64 4715}
!36 = !{i64 4727}
!37 = !{i64 4732}
!38 = !{i64 4739}
!39 = !{i64 4748}
!40 = !{i64 4750}
!41 = !{i64 4756}
!42 = !{i64 4757}
!43 = !{i64 4779}
!44 = !{i64 4799}
!45 = !{i64 4808}
!46 = !{i64 4813}
!47 = !{i64 4849}
!48 = !{i64 4885}
!49 = !{i64 4897}
!50 = !{i64 4909}
!51 = !{i64 4914}
!52 = !{i64 4921}
!53 = !{i64 4930}
!54 = !{i64 4932}
!55 = !{i64 4938}
!56 = !{i64 4951}
!57 = !{i64 4962}
!58 = !{i64 4964}
!59 = !{i64 4968}
!60 = !{i64 4972}
!61 = !{i64 4978}
!62 = !{i64 4983}
!63 = !{i64 4995}
!64 = !{i64 5010}
!65 = !{i64 5021}
!66 = !{i64 5036}
