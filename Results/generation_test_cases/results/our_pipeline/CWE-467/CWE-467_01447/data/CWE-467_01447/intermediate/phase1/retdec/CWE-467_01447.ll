source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = constant [13 x i32] %wide-string
@1 = external global i32
@global_var_2008 = constant [13 x i32] %wide-string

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

define i32 @function_10b0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i8* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10d0(i32 %size) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10e0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32* @function_10f0(i32* %s1, i32* %s2, i32 %n) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32* @wmemmove(i32* %s1, i32* %s2, i32 %n), !insn.addr !12
  ret i32* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4805, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %0 = call i64* @malloc(i32 40), !insn.addr !29
  %1 = ptrtoint i64* %0 to i64, !insn.addr !29
  %2 = icmp eq i64* %0, null, !insn.addr !30
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %2, label %dec_label_pc_1255, label %dec_label_pc_120e, !insn.addr !31

dec_label_pc_120e:                                ; preds = %dec_label_pc_11e9
  %3 = bitcast i64* %0 to i32*
  %4 = inttoptr i64 %arg1 to i32*, !insn.addr !32
  %5 = call i32* @wmemmove(i32* %3, i32* %4, i32 8), !insn.addr !32
  %6 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !33
  call void @free(i64* nonnull %0), !insn.addr !34
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1255, !insn.addr !35

dec_label_pc_1255:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_120e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1, 3 }
  uselistorder label %dec_label_pc_1255, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1257:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %0 = call i64* @malloc(i32 40), !insn.addr !38
  %1 = ptrtoint i64* %0 to i64, !insn.addr !38
  %2 = icmp eq i64* %0, null, !insn.addr !39
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %2, label %dec_label_pc_12c3, label %dec_label_pc_127c, !insn.addr !40

dec_label_pc_127c:                                ; preds = %dec_label_pc_1257
  %3 = bitcast i64* %0 to i32*
  %4 = inttoptr i64 %arg1 to i32*, !insn.addr !41
  %5 = call i32* @wmemmove(i32* %3, i32* %4, i32 10), !insn.addr !41
  %6 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !42
  call void @free(i64* nonnull %0), !insn.addr !43
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_12c3, !insn.addr !44

dec_label_pc_12c3:                                ; preds = %dec_label_pc_1257, %dec_label_pc_127c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1, 3 }
  uselistorder i32 (i32*, ...)* @wprintf, { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wmemmove, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12c3, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c5:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp sgt i32 %0, 1, !insn.addr !48
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_12e8, label %dec_label_pc_1377, !insn.addr !48

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12c5
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = inttoptr i64 %5 to i8*, !insn.addr !52
  %7 = call i32 @strlen(i8* %6), !insn.addr !52
  %8 = mul i32 %7, 4, !insn.addr !53
  %9 = add i32 %8, 4, !insn.addr !54
  %10 = call i64* @malloc(i32 %9), !insn.addr !55
  %11 = icmp eq i64* %10, null, !insn.addr !56
  %12 = icmp eq i1 %11, false, !insn.addr !57
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %12, label %dec_label_pc_131d, label %dec_label_pc_1377, !insn.addr !57

dec_label_pc_131d:                                ; preds = %dec_label_pc_12e8
  %13 = bitcast i64* %10 to i32*
  %14 = load i64, i64* %4, align 8, !insn.addr !58
  %15 = inttoptr i64 %14 to i8*, !insn.addr !59
  %16 = call i32 @strlen(i8* %15), !insn.addr !59
  %17 = add i32 %16, 1, !insn.addr !60
  %18 = load i64, i64* %4, align 8, !insn.addr !61
  %19 = inttoptr i64 %18 to i8*, !insn.addr !62
  %20 = call i32 @mbstowcs(i32* %13, i8* %19, i32 %17), !insn.addr !62
  %21 = ptrtoint i64* %10 to i64, !insn.addr !63
  %22 = call i64 @function_bad(i64 %21), !insn.addr !64
  %23 = call i64 @function_good(i64 %21), !insn.addr !65
  call void @free(i64* %10), !insn.addr !66
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !67
  br label %dec_label_pc_1377, !insn.addr !67

dec_label_pc_1377:                                ; preds = %dec_label_pc_12e8, %dec_label_pc_12c5, %dec_label_pc_131d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !68

; uselistorder directives
  uselistorder i64 %21, { 1, 0 }
  uselistorder i64* %10, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 2, 3, 6, 4, 1, 7, 5 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i32 4, { 1, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1377, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_137c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !69

; uselistorder directives
  uselistorder i32 1, { 1, 6, 7, 2, 3, 4, 0, 8, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32* @wmemmove(i32*, i32*, i32) local_unnamed_addr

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
!29 = !{i64 4606}
!30 = !{i64 4615}
!31 = !{i64 4620}
!32 = !{i64 4646}
!33 = !{i64 4673}
!34 = !{i64 4685}
!35 = !{i64 4690}
!36 = !{i64 4694}
!37 = !{i64 4695}
!38 = !{i64 4716}
!39 = !{i64 4725}
!40 = !{i64 4730}
!41 = !{i64 4756}
!42 = !{i64 4783}
!43 = !{i64 4795}
!44 = !{i64 4800}
!45 = !{i64 4804}
!46 = !{i64 4805}
!47 = !{i64 4817}
!48 = !{i64 4828}
!49 = !{i64 4840}
!50 = !{i64 4844}
!51 = !{i64 4848}
!52 = !{i64 4854}
!53 = !{i64 4859}
!54 = !{i64 4863}
!55 = !{i64 4870}
!56 = !{i64 4879}
!57 = !{i64 4884}
!58 = !{i64 4901}
!59 = !{i64 4907}
!60 = !{i64 4912}
!61 = !{i64 4924}
!62 = !{i64 4937}
!63 = !{i64 4942}
!64 = !{i64 4949}
!65 = !{i64 4961}
!66 = !{i64 4973}
!67 = !{i64 4978}
!68 = !{i64 4984}
!69 = !{i64 5000}
