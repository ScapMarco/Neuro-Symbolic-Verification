source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [27 x i8] c"Error loading library: %s\0A\00"
@global_var_201f = constant [10 x i8] c"libm.so.6\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @dlerror(), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_10c0(i8* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i8* @function_10e0(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i8* @strncat(i8* %dest, i8* %src, i32 %n), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i64* @function_10f0(i8* %file, i32 %mode) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @dlopen(i8* %file, i32 %mode), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1110(i64* %handle) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @dlclose(i64* %handle), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5231, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 16400, !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !18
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !29
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %1 = call i64* @dlopen(i8* %0, i32 1), !insn.addr !30
  %2 = icmp eq i64* %1, null, !insn.addr !31
  %3 = icmp eq i1 %2, false, !insn.addr !32
  br i1 %3, label %dec_label_pc_125d, label %dec_label_pc_1235, !insn.addr !32

dec_label_pc_1235:                                ; preds = %dec_label_pc_1209
  %4 = call i8* @dlerror(), !insn.addr !33
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !34
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2004, i64 0, i64 0), i8* %4), !insn.addr !35
  store i32 %6, i32* %storemerge.in.reg2mem, !insn.addr !36
  br label %dec_label_pc_1269, !insn.addr !36

dec_label_pc_125d:                                ; preds = %dec_label_pc_1209
  %7 = call i32 @dlclose(i64* %1), !insn.addr !37
  store i32 %7, i32* %storemerge.in.reg2mem, !insn.addr !37
  br label %dec_label_pc_1269, !insn.addr !37

dec_label_pc_1269:                                ; preds = %dec_label_pc_125d, %dec_label_pc_1235
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !38

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_126b:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  store i64 7091318039310988591, i64* %stack_var_-280, align 8, !insn.addr !41
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !42
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !42
  %3 = sub i32 255, %2, !insn.addr !43
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %5 = call i8* @strncat(i8* nonnull %1, i8* %4, i32 %3), !insn.addr !44
  %6 = call i64* @dlopen(i8* nonnull %1, i32 1), !insn.addr !45
  %7 = icmp eq i64* %6, null, !insn.addr !46
  %8 = icmp eq i1 %7, false, !insn.addr !47
  br i1 %8, label %dec_label_pc_144a, label %dec_label_pc_1422, !insn.addr !47

dec_label_pc_1422:                                ; preds = %dec_label_pc_126b
  %9 = call i8* @dlerror(), !insn.addr !48
  %10 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !49
  %11 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %10, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2004, i64 0, i64 0), i8* %9), !insn.addr !50
  br label %dec_label_pc_1459, !insn.addr !51

dec_label_pc_144a:                                ; preds = %dec_label_pc_126b
  %12 = call i32 @dlclose(i64* %6), !insn.addr !52
  br label %dec_label_pc_1459, !insn.addr !52

dec_label_pc_1459:                                ; preds = %dec_label_pc_144a, %dec_label_pc_1422
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %14 = icmp eq i64 %0, %13, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %14, label %dec_label_pc_146d, label %dec_label_pc_1468, !insn.addr !54

dec_label_pc_1468:                                ; preds = %dec_label_pc_1459
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_146d, !insn.addr !55

dec_label_pc_146d:                                ; preds = %dec_label_pc_1468, %dec_label_pc_1459
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder i32 (i64*)* @dlclose, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8* ()* @dlerror, { 1, 0, 2 }
  uselistorder i64* (i8*, i32)* @dlopen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_146f:
  %storemerge.reg2mem = alloca i64, !insn.addr !57
  %0 = trunc i64 %argc to i32, !insn.addr !58
  %1 = icmp sgt i32 %0, 1, !insn.addr !59
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !59
  br i1 %1, label %dec_label_pc_148f, label %dec_label_pc_14b6, !insn.addr !59

dec_label_pc_148f:                                ; preds = %dec_label_pc_146f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !60
  %3 = add i64 %2, 8, !insn.addr !61
  %4 = inttoptr i64 %3 to i64*, !insn.addr !62
  %5 = load i64, i64* %4, align 8, !insn.addr !62
  %6 = call i64 @function_bad(i64 %5), !insn.addr !63
  %7 = call i64 @function_good(i64 ptrtoint ([10 x i8]* @global_var_201f to i64)), !insn.addr !64
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !65
  br label %dec_label_pc_14b6, !insn.addr !65

dec_label_pc_14b6:                                ; preds = %dec_label_pc_146f, %dec_label_pc_148f
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !66

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 4, 5, 6, 3, 2, 7 }
  uselistorder label %dec_label_pc_14b6, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !67

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 6, 9, 3, 7, 4, 0, 10, 5 }
}

declare i8* @dlerror() local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @strncat(i8*, i8*, i32) local_unnamed_addr

declare i64* @dlopen(i8*, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @dlclose(i64*) local_unnamed_addr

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
!30 = !{i64 4645}
!31 = !{i64 4654}
!32 = !{i64 4659}
!33 = !{i64 4661}
!34 = !{i64 4669}
!35 = !{i64 4694}
!36 = !{i64 4699}
!37 = !{i64 4708}
!38 = !{i64 4714}
!39 = !{i64 4715}
!40 = !{i64 4737}
!41 = !{i64 4767}
!42 = !{i64 5079}
!43 = !{i64 5089}
!44 = !{i64 5112}
!45 = !{i64 5132}
!46 = !{i64 5144}
!47 = !{i64 5152}
!48 = !{i64 5154}
!49 = !{i64 5162}
!50 = !{i64 5187}
!51 = !{i64 5192}
!52 = !{i64 5204}
!53 = !{i64 5213}
!54 = !{i64 5222}
!55 = !{i64 5224}
!56 = !{i64 5230}
!57 = !{i64 5231}
!58 = !{i64 5243}
!59 = !{i64 5254}
!60 = !{i64 5263}
!61 = !{i64 5267}
!62 = !{i64 5271}
!63 = !{i64 5277}
!64 = !{i64 5292}
!65 = !{i64 5297}
!66 = !{i64 5303}
!67 = !{i64 5316}
