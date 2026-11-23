source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [20 x i8] c"Changed root to %s\0A\00"
@global_var_201c = constant [26 x i8] c"Failed to drop privileges\00"
@global_var_2038 = constant [43 x i8] c"Changed root to %s and dropped privileges\0A\00"
@global_var_2063 = constant [18 x i8] c"Usage: %s <path>\0A\00"
@0 = external global i32
@global_var_3e8 = global i32 0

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

define i32 @function_10a0(i8* %path) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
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

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i32 %uid) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4903, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !30
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !30
  %6 = or i32 %5, %1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %dec_label_pc_1235, label %dec_label_pc_1262, !insn.addr !31

dec_label_pc_1235:                                ; preds = %dec_label_pc_11e9
  %8 = call i32 @chroot(i8* %3), !insn.addr !32
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2008, i64 0, i64 0), i8* %3), !insn.addr !33
  br label %dec_label_pc_1262, !insn.addr !33

dec_label_pc_1262:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_1235
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %11 = icmp eq i64 %2, %10, !insn.addr !34
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %11, label %dec_label_pc_1277, label %dec_label_pc_1272, !insn.addr !35

dec_label_pc_1272:                                ; preds = %dec_label_pc_1262
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_1277, !insn.addr !36

dec_label_pc_1277:                                ; preds = %dec_label_pc_1272, %dec_label_pc_1262
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37

; uselistorder directives
  uselistorder i8* %3, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1262, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1279:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !40
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !40
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !40
  %6 = or i32 %5, %1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %dec_label_pc_12c5, label %dec_label_pc_1310, !insn.addr !41

dec_label_pc_12c5:                                ; preds = %dec_label_pc_1279
  %8 = call i32 @chroot(i8* %3), !insn.addr !42
  %9 = call i32 @setuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !43
  %10 = icmp eq i32 %9, -1, !insn.addr !44
  %11 = icmp eq i1 %10, false, !insn.addr !45
  br i1 %11, label %dec_label_pc_12f2, label %dec_label_pc_12e3, !insn.addr !45

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12c5
  %12 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !46
  br label %dec_label_pc_12f2, !insn.addr !46

dec_label_pc_12f2:                                ; preds = %dec_label_pc_12e3, %dec_label_pc_12c5
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2038, i64 0, i64 0), i8* %3), !insn.addr !47
  br label %dec_label_pc_1310, !insn.addr !47

dec_label_pc_1310:                                ; preds = %dec_label_pc_1279, %dec_label_pc_12f2
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %15 = icmp eq i64 %2, %14, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %15, label %dec_label_pc_1325, label %dec_label_pc_1320, !insn.addr !49

dec_label_pc_1320:                                ; preds = %dec_label_pc_1310
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_1325, !insn.addr !50

dec_label_pc_1325:                                ; preds = %dec_label_pc_1320, %dec_label_pc_1310
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1310, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1327:
  %storemerge.reg2mem = alloca i64, !insn.addr !52
  %0 = trunc i64 %argc to i32, !insn.addr !53
  %1 = icmp eq i32 %0, 2, !insn.addr !54
  br i1 %1, label %dec_label_pc_1365, label %dec_label_pc_1340, !insn.addr !55

dec_label_pc_1340:                                ; preds = %dec_label_pc_1327
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2063, i64 0, i64 0), i8** %argv), !insn.addr !56
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !57
  br label %dec_label_pc_1390, !insn.addr !57

dec_label_pc_1365:                                ; preds = %dec_label_pc_1327
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 8, !insn.addr !58
  %5 = inttoptr i64 %4 to i64*, !insn.addr !59
  %6 = load i64, i64* %5, align 8, !insn.addr !59
  %7 = call i64 @function_bad(i64 %6), !insn.addr !60
  %8 = load i64, i64* %5, align 8, !insn.addr !61
  %9 = call i64 @function_good(i64 %8), !insn.addr !62
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !63
  br label %dec_label_pc_1390, !insn.addr !63

dec_label_pc_1390:                                ; preds = %dec_label_pc_1365, %dec_label_pc_1340
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !64

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 5, 6, 1, 7, 8, 9, 10, 2, 11, 12, 14, 4, 3, 15, 13 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1394:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !65

; uselistorder directives
  uselistorder i32 1, { 1, 4, 8, 5, 3, 9, 6, 2, 0, 10, 7 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!30 = !{i64 4642}
!31 = !{i64 4649}
!32 = !{i64 4671}
!33 = !{i64 4701}
!34 = !{i64 4711}
!35 = !{i64 4720}
!36 = !{i64 4722}
!37 = !{i64 4728}
!38 = !{i64 4729}
!39 = !{i64 4751}
!40 = !{i64 4786}
!41 = !{i64 4793}
!42 = !{i64 4815}
!43 = !{i64 4825}
!44 = !{i64 4830}
!45 = !{i64 4833}
!46 = !{i64 4845}
!47 = !{i64 4875}
!48 = !{i64 4885}
!49 = !{i64 4894}
!50 = !{i64 4896}
!51 = !{i64 4902}
!52 = !{i64 4903}
!53 = !{i64 4915}
!54 = !{i64 4922}
!55 = !{i64 4926}
!56 = !{i64 4953}
!57 = !{i64 4963}
!58 = !{i64 4969}
!59 = !{i64 4973}
!60 = !{i64 4979}
!61 = !{i64 4992}
!62 = !{i64 4998}
!63 = !{i64 5003}
!64 = !{i64 5009}
!65 = !{i64 5024}
