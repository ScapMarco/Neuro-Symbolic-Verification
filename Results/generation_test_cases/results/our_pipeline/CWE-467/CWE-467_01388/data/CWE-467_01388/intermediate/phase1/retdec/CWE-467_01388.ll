source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i8] c"test\00"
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

define i8* @function_10b0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10c0(i8* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64* @function_10e0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5113, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !29
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %2 = call i64* @malloc(i32 100), !insn.addr !31
  %3 = bitcast i64* %2 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !32
  %6 = add i64 %0, -1, !insn.addr !33
  %7 = and i64 %6, -16, !insn.addr !34
  %8 = call i32 @strlen(i8* %3), !insn.addr !35
  %9 = add i32 %8, 1, !insn.addr !36
  %10 = inttoptr i64 %7 to i64*, !insn.addr !37
  %11 = call i64* @memcpy(i64* %10, i64* %2, i32 %9), !insn.addr !37
  call void @free(i64* %2), !insn.addr !38
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %13 = icmp eq i64 %1, %12, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %13, label %dec_label_pc_12ef, label %dec_label_pc_12ea, !insn.addr !40

dec_label_pc_12ea:                                ; preds = %dec_label_pc_11e9
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12ef, !insn.addr !41

dec_label_pc_12ef:                                ; preds = %dec_label_pc_12ea, %dec_label_pc_11e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12f1:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !44
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %2 = call i64* @malloc(i32 100), !insn.addr !46
  %3 = bitcast i64* %2 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !47
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !47
  %6 = add i64 %0, -97, !insn.addr !48
  %7 = and i64 %6, -16, !insn.addr !49
  %8 = call i32 @strlen(i8* %3), !insn.addr !50
  %9 = add i32 %8, 1, !insn.addr !51
  %10 = inttoptr i64 %7 to i64*, !insn.addr !52
  %11 = call i64* @memcpy(i64* %10, i64* %2, i32 %9), !insn.addr !52
  call void @free(i64* %2), !insn.addr !53
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %13 = icmp eq i64 %1, %12, !insn.addr !54
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %13, label %dec_label_pc_13f7, label %dec_label_pc_13f2, !insn.addr !55

dec_label_pc_13f2:                                ; preds = %dec_label_pc_12f1
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !56
  br label %dec_label_pc_13f7, !insn.addr !56

dec_label_pc_13f7:                                ; preds = %dec_label_pc_13f2, %dec_label_pc_12f1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !57

; uselistorder directives
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i64*, i64*, i32)* @memcpy, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i8* (i8*, i8*)* @strcpy, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13f9:
  %0 = trunc i64 %argc to i32, !insn.addr !58
  %1 = icmp slt i32 %0, 2, !insn.addr !59
  br i1 %1, label %dec_label_pc_1427, label %dec_label_pc_1412, !insn.addr !59

dec_label_pc_1412:                                ; preds = %dec_label_pc_13f9
  %2 = ptrtoint i8** %argv to i64, !insn.addr !60
  %3 = add i64 %2, 8, !insn.addr !61
  %4 = inttoptr i64 %3 to i64*, !insn.addr !62
  %5 = load i64, i64* %4, align 8, !insn.addr !62
  %6 = call i64 @function_bad(i64 %5), !insn.addr !63
  br label %dec_label_pc_1436, !insn.addr !64

dec_label_pc_1427:                                ; preds = %dec_label_pc_13f9
  %7 = call i64 @function_bad(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64)), !insn.addr !65
  br label %dec_label_pc_1436, !insn.addr !65

dec_label_pc_1436:                                ; preds = %dec_label_pc_1427, %dec_label_pc_1412
  %8 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64)), !insn.addr !66
  ret i64 0, !insn.addr !67

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_144c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !68

; uselistorder directives
  uselistorder i32 1, { 1, 5, 7, 2, 6, 8, 3, 0, 9, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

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
!29 = !{i64 4593}
!30 = !{i64 4601}
!31 = !{i64 4621}
!32 = !{i64 4644}
!33 = !{i64 4763}
!34 = !{i64 4767}
!35 = !{i64 4786}
!36 = !{i64 4791}
!37 = !{i64 4809}
!38 = !{i64 4821}
!39 = !{i64 4831}
!40 = !{i64 4840}
!41 = !{i64 4842}
!42 = !{i64 4848}
!43 = !{i64 4849}
!44 = !{i64 4857}
!45 = !{i64 4865}
!46 = !{i64 4885}
!47 = !{i64 4908}
!48 = !{i64 5027}
!49 = !{i64 5031}
!50 = !{i64 5050}
!51 = !{i64 5055}
!52 = !{i64 5073}
!53 = !{i64 5085}
!54 = !{i64 5095}
!55 = !{i64 5104}
!56 = !{i64 5106}
!57 = !{i64 5112}
!58 = !{i64 5125}
!59 = !{i64 5136}
!60 = !{i64 5138}
!61 = !{i64 5142}
!62 = !{i64 5146}
!63 = !{i64 5152}
!64 = !{i64 5157}
!65 = !{i64 5169}
!66 = !{i64 5184}
!67 = !{i64 5195}
!68 = !{i64 5208}
