source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [11 x i8] c"/lib/%s.so\00"
@global_var_200f = constant [27 x i8] c"Error loading library: %s\0A\00"
@global_var_202a = constant [8 x i8] c"libm.so\00"
@global_var_2032 = local_unnamed_addr constant [8 x i8] c"libc.so\00"
@global_var_203a = local_unnamed_addr constant [9 x i8] c"libdl.so\00"
@global_var_2043 = constant [25 x i8] c"Library not allowed: %s\0A\00"
@global_var_205c = constant [8 x i8] c"/lib/%s\00"
@global_var_2064 = constant [26 x i8] c"Usage: %s <library_name>\0A\00"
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

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10d0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10e0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !10
  ret i32 %0, !insn.addr !10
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
  %3 = call i32 @__libc_start_main(i64 5184, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !31
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !31
  %4 = call i64* @dlopen(i8* nonnull %1, i32 1), !insn.addr !32
  %5 = icmp eq i64* %4, null, !insn.addr !33
  %6 = icmp eq i1 %5, false, !insn.addr !34
  br i1 %6, label %dec_label_pc_12a5, label %dec_label_pc_127d, !insn.addr !34

dec_label_pc_127d:                                ; preds = %dec_label_pc_1209
  %7 = call i8* @dlerror(), !insn.addr !35
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !36
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %8, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200f, i64 0, i64 0), i8* %7), !insn.addr !37
  br label %dec_label_pc_12b4, !insn.addr !38

dec_label_pc_12a5:                                ; preds = %dec_label_pc_1209
  %10 = call i32 @dlclose(i64* %4), !insn.addr !39
  br label %dec_label_pc_12b4, !insn.addr !39

dec_label_pc_12b4:                                ; preds = %dec_label_pc_12a5, %dec_label_pc_127d
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %12 = icmp eq i64 %0, %11, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %12, label %dec_label_pc_12c8, label %dec_label_pc_12c3, !insn.addr !41

dec_label_pc_12c3:                                ; preds = %dec_label_pc_12b4
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12c8, !insn.addr !42

dec_label_pc_12c8:                                ; preds = %dec_label_pc_12c3, %dec_label_pc_12b4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ca:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %indvars.iv.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !45
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %2 = add i64 %0, -304, !insn.addr !47
  %3 = inttoptr i64 %arg1 to i8*
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_132f

dec_label_pc_132f:                                ; preds = %dec_label_pc_12ca, %dec_label_pc_1368
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = mul i64 %indvars.iv.reload, 8, !insn.addr !47
  %5 = add i64 %2, %4, !insn.addr !47
  %6 = inttoptr i64 %5 to i64*, !insn.addr !47
  %7 = load i64, i64* %6, align 8, !insn.addr !47
  %8 = inttoptr i64 %7 to i8*, !insn.addr !48
  %9 = call i32 @strcmp(i8* %3, i8* %8), !insn.addr !48
  %10 = icmp eq i32 %9, 0, !insn.addr !49
  %11 = icmp eq i1 %10, false, !insn.addr !50
  br i1 %11, label %dec_label_pc_1368, label %dec_label_pc_13a4, !insn.addr !50

dec_label_pc_1368:                                ; preds = %dec_label_pc_132f
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %12 = icmp ult i64 %indvars.iv.next, 3, !insn.addr !51
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !51
  br i1 %12, label %dec_label_pc_132f, label %dec_label_pc_137a.critedge, !insn.addr !51

dec_label_pc_137a.critedge:                       ; preds = %dec_label_pc_1368
  %13 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !52
  %14 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %13, i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2043, i64 0, i64 0), i8* %3), !insn.addr !53
  br label %dec_label_pc_142a, !insn.addr !54

dec_label_pc_13a4:                                ; preds = %dec_label_pc_132f
  %15 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !55
  %16 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %15, i32 256, i8* getelementptr inbounds ([8 x i8], [8 x i8]* @global_var_205c, i64 0, i64 0), i8* %3), !insn.addr !55
  %17 = call i64* @dlopen(i8* nonnull %15, i32 1), !insn.addr !56
  %18 = icmp eq i64* %17, null, !insn.addr !57
  %19 = icmp eq i1 %18, false, !insn.addr !58
  br i1 %19, label %dec_label_pc_141b, label %dec_label_pc_13f3, !insn.addr !58

dec_label_pc_13f3:                                ; preds = %dec_label_pc_13a4
  %20 = call i8* @dlerror(), !insn.addr !59
  %21 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !60
  %22 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %21, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200f, i64 0, i64 0), i8* %20), !insn.addr !61
  br label %dec_label_pc_142a, !insn.addr !62

dec_label_pc_141b:                                ; preds = %dec_label_pc_13a4
  %23 = call i32 @dlclose(i64* %17), !insn.addr !63
  br label %dec_label_pc_142a, !insn.addr !63

dec_label_pc_142a:                                ; preds = %dec_label_pc_141b, %dec_label_pc_13f3, %dec_label_pc_137a.critedge
  %24 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %25 = icmp eq i64 %1, %24, !insn.addr !64
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !65
  br i1 %25, label %dec_label_pc_143e, label %dec_label_pc_1439, !insn.addr !65

dec_label_pc_1439:                                ; preds = %dec_label_pc_142a
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_143e, !insn.addr !66

dec_label_pc_143e:                                ; preds = %dec_label_pc_1439, %dec_label_pc_142a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !67

; uselistorder directives
  uselistorder i8* %3, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i64*)* @dlclose, { 1, 0, 2 }
  uselistorder i64* (i8*, i32)* @dlopen, { 1, 0, 2 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 1, 0, 2 }
  uselistorder label %dec_label_pc_132f, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1440:
  %storemerge.reg2mem = alloca i64, !insn.addr !68
  %0 = trunc i64 %argc to i32, !insn.addr !69
  %1 = icmp sgt i32 %0, 1, !insn.addr !70
  br i1 %1, label %dec_label_pc_1485, label %dec_label_pc_1459, !insn.addr !70

dec_label_pc_1459:                                ; preds = %dec_label_pc_1440
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !71
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2064, i64 0, i64 0), i8** %argv), !insn.addr !72
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !73
  br label %dec_label_pc_14ac, !insn.addr !73

dec_label_pc_1485:                                ; preds = %dec_label_pc_1440
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !74
  %6 = inttoptr i64 %5 to i64*, !insn.addr !75
  %7 = load i64, i64* %6, align 8, !insn.addr !75
  %8 = call i64 @function_bad(i64 %7), !insn.addr !76
  %9 = call i64 @function_good(i64 ptrtoint ([8 x i8]* @global_var_202a to i64)), !insn.addr !77
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !78
  br label %dec_label_pc_14ac, !insn.addr !78

dec_label_pc_14ac:                                ; preds = %dec_label_pc_1485, %dec_label_pc_1459
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 8, { 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 3, 0, 2, 1, 4 }
  uselistorder i64 0, { 0, 6, 7, 1, 8, 9, 10, 11, 2, 3, 12, 13, 14, 15, 16, 5, 4, 17 }
  uselistorder %_IO_FILE** @global_var_4020, { 3, 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !80

; uselistorder directives
  uselistorder i32 1, { 1, 9, 2, 7, 11, 10, 4, 3, 8, 12, 5, 0, 13, 6 }
}

declare i8* @dlerror() local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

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
!30 = !{i64 4639}
!31 = !{i64 4691}
!32 = !{i64 4711}
!33 = !{i64 4723}
!34 = !{i64 4731}
!35 = !{i64 4733}
!36 = !{i64 4741}
!37 = !{i64 4766}
!38 = !{i64 4771}
!39 = !{i64 4783}
!40 = !{i64 4792}
!41 = !{i64 4801}
!42 = !{i64 4803}
!43 = !{i64 4809}
!44 = !{i64 4810}
!45 = !{i64 4815}
!46 = !{i64 4832}
!47 = !{i64 4919}
!48 = !{i64 4940}
!49 = !{i64 4945}
!50 = !{i64 4947}
!51 = !{i64 4975}
!52 = !{i64 4986}
!53 = !{i64 5018}
!54 = !{i64 5023}
!55 = !{i64 5065}
!56 = !{i64 5085}
!57 = !{i64 5097}
!58 = !{i64 5105}
!59 = !{i64 5107}
!60 = !{i64 5115}
!61 = !{i64 5140}
!62 = !{i64 5145}
!63 = !{i64 5157}
!64 = !{i64 5166}
!65 = !{i64 5175}
!66 = !{i64 5177}
!67 = !{i64 5183}
!68 = !{i64 5184}
!69 = !{i64 5196}
!70 = !{i64 5207}
!71 = !{i64 5216}
!72 = !{i64 5241}
!73 = !{i64 5251}
!74 = !{i64 5257}
!75 = !{i64 5261}
!76 = !{i64 5267}
!77 = !{i64 5282}
!78 = !{i64 5287}
!79 = !{i64 5293}
!80 = !{i64 5308}
