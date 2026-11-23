source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [23 x i8] c"Current directory: %s\0A\00"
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

define i32 @function_1080(i8* %path) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @chdir(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10b0(i8* %buf) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @getwd(i8* %buf), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4791, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-26 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %2 = call i32 @chdir(i8* %1), !insn.addr !28
  %3 = icmp eq i32 %2, 0, !insn.addr !29
  %4 = icmp eq i1 %3, false, !insn.addr !30
  br i1 %4, label %dec_label_pc_120a, label %dec_label_pc_11d8, !insn.addr !30

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a9
  %5 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !31
  %6 = call i8* @getwd(i8* nonnull %5), !insn.addr !31
  %7 = icmp eq i8* %6, null, !insn.addr !32
  br i1 %7, label %dec_label_pc_120a, label %dec_label_pc_11ef, !insn.addr !33

dec_label_pc_11ef:                                ; preds = %dec_label_pc_11d8
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !34
  br label %dec_label_pc_120a, !insn.addr !34

dec_label_pc_120a:                                ; preds = %dec_label_pc_11ef, %dec_label_pc_11d8, %dec_label_pc_11a9
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %10 = icmp eq i64 %0, %9, !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %10, label %dec_label_pc_121f, label %dec_label_pc_121a, !insn.addr !36

dec_label_pc_121a:                                ; preds = %dec_label_pc_120a
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_121f, !insn.addr !37

dec_label_pc_121f:                                ; preds = %dec_label_pc_121a, %dec_label_pc_120a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1221:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-4120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !41
  %2 = call i32 @chdir(i8* %1), !insn.addr !41
  %3 = icmp eq i32 %2, 0, !insn.addr !42
  %4 = icmp eq i1 %3, false, !insn.addr !43
  br i1 %4, label %dec_label_pc_12a0, label %dec_label_pc_1262, !insn.addr !43

dec_label_pc_1262:                                ; preds = %dec_label_pc_1221
  %5 = bitcast i64* %stack_var_-4120 to i8*, !insn.addr !44
  %6 = call i8* @getwd(i8* nonnull %5), !insn.addr !44
  %7 = icmp eq i8* %6, null, !insn.addr !45
  br i1 %7, label %dec_label_pc_12a0, label %dec_label_pc_1282, !insn.addr !46

dec_label_pc_1282:                                ; preds = %dec_label_pc_1262
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-4120), !insn.addr !47
  br label %dec_label_pc_12a0, !insn.addr !47

dec_label_pc_12a0:                                ; preds = %dec_label_pc_1282, %dec_label_pc_1262, %dec_label_pc_1221
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %10 = icmp eq i64 %0, %9, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %10, label %dec_label_pc_12b5, label %dec_label_pc_12b0, !insn.addr !49

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12a0
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_12b5, !insn.addr !50

dec_label_pc_12b5:                                ; preds = %dec_label_pc_12b0, %dec_label_pc_12a0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i8* (i8*)* @getwd, { 1, 0, 2 }
  uselistorder i32 (i8*)* @chdir, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12b7:
  %storemerge.reg2mem = alloca i64, !insn.addr !52
  %0 = trunc i64 %argc to i32, !insn.addr !53
  %1 = icmp sgt i32 %0, 1, !insn.addr !54
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !54
  br i1 %1, label %dec_label_pc_12d7, label %dec_label_pc_1302, !insn.addr !54

dec_label_pc_12d7:                                ; preds = %dec_label_pc_12b7
  %2 = ptrtoint i8** %argv to i64, !insn.addr !55
  %3 = add i64 %2, 8, !insn.addr !56
  %4 = inttoptr i64 %3 to i64*, !insn.addr !57
  %5 = load i64, i64* %4, align 8, !insn.addr !57
  %6 = call i64 @function_bad(i64 %5), !insn.addr !58
  %7 = load i64, i64* %4, align 8, !insn.addr !59
  %8 = call i64 @function_good(i64 %7), !insn.addr !60
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !61
  br label %dec_label_pc_1302, !insn.addr !61

dec_label_pc_1302:                                ; preds = %dec_label_pc_12b7, %dec_label_pc_12d7
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 8, 4, 3, 9, 7 }
  uselistorder label %dec_label_pc_1302, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i32 @chdir(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @getwd(i8*) local_unnamed_addr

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
!27 = !{i64 4537}
!28 = !{i64 4559}
!29 = !{i64 4564}
!30 = !{i64 4566}
!31 = !{i64 4575}
!32 = !{i64 4584}
!33 = !{i64 4589}
!34 = !{i64 4613}
!35 = !{i64 4623}
!36 = !{i64 4632}
!37 = !{i64 4634}
!38 = !{i64 4640}
!39 = !{i64 4641}
!40 = !{i64 4672}
!41 = !{i64 4697}
!42 = !{i64 4702}
!43 = !{i64 4704}
!44 = !{i64 4716}
!45 = !{i64 4728}
!46 = !{i64 4736}
!47 = !{i64 4763}
!48 = !{i64 4773}
!49 = !{i64 4782}
!50 = !{i64 4784}
!51 = !{i64 4790}
!52 = !{i64 4791}
!53 = !{i64 4803}
!54 = !{i64 4814}
!55 = !{i64 4823}
!56 = !{i64 4827}
!57 = !{i64 4831}
!58 = !{i64 4837}
!59 = !{i64 4850}
!60 = !{i64 4856}
!61 = !{i64 4861}
!62 = !{i64 4867}
!63 = !{i64 4880}
