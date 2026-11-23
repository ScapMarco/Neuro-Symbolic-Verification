source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [20 x i8] c"Failed to set egid\0A\00"
@global_var_2020 = constant [45 x i8] c"Privileged operation completed with gid: %d\0A\00"
@global_var_2050 = constant [51 x i8] c"Not running as root, skipping privileged operation\00"
@global_var_2083 = constant [27 x i8] c"Failed to drop privileges\0A\00"
@global_var_20a0 = constant [44 x i8] c"Operation completed with privileges dropped\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_3e8 = global i32 0
@global_var_3e9 = global i32 0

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

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @getuid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i32 %gid) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @setegid(i32 %gid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4963, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 16400, !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !17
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @mock_setegid(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %storemerge.reg2mem = alloca i64, !insn.addr !28
  %0 = trunc i64 %arg1 to i32, !insn.addr !29
  %1 = call i32 @setegid(i32 %0), !insn.addr !30
  %2 = icmp eq i32 %1, 0, !insn.addr !31
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !32
  br i1 %2, label %dec_label_pc_1235, label %dec_label_pc_1206, !insn.addr !32

dec_label_pc_1206:                                ; preds = %dec_label_pc_11e9
  %3 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !33
  %4 = call i32 @fwrite(i64* bitcast ([20 x i8]* @global_var_2008 to i64*), i32 1, i32 19, %_IO_FILE* %3), !insn.addr !34
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !35
  br label %dec_label_pc_1235, !insn.addr !35

dec_label_pc_1235:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_1206
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1235, { 1, 0 }
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1237:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !37
  %0 = call i32 @getuid(), !insn.addr !38
  %1 = icmp eq i32 %0, 0, !insn.addr !39
  %2 = icmp eq i1 %1, false, !insn.addr !40
  br i1 %2, label %dec_label_pc_12a5, label %dec_label_pc_1254, !insn.addr !40

dec_label_pc_1254:                                ; preds = %dec_label_pc_1237
  %3 = and i64 %arg1, 4294967295
  %4 = call i64 @mock_setegid(i64 %3), !insn.addr !41
  %5 = trunc i64 %4 to i32, !insn.addr !42
  %6 = icmp eq i32 %5, 0, !insn.addr !43
  br i1 %6, label %dec_label_pc_128a, label %dec_label_pc_1267, !insn.addr !44

dec_label_pc_1267:                                ; preds = %dec_label_pc_1254
  %7 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !45
  %8 = call i32 @fwrite(i64* bitcast ([20 x i8]* @global_var_2008 to i64*), i32 1, i32 19, %_IO_FILE* %7), !insn.addr !46
  br label %dec_label_pc_128a, !insn.addr !46

dec_label_pc_128a:                                ; preds = %dec_label_pc_1267, %dec_label_pc_1254
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([45 x i8], [45 x i8]* @global_var_2020, i64 0, i64 0), i64 %3), !insn.addr !47
  store i32 %9, i32* %storemerge.in.reg2mem, !insn.addr !48
  br label %dec_label_pc_12b4, !insn.addr !48

dec_label_pc_12a5:                                ; preds = %dec_label_pc_1237
  %10 = call i32 @puts(i8* getelementptr inbounds ([51 x i8], [51 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !49
  store i32 %10, i32* %storemerge.in.reg2mem, !insn.addr !49
  br label %dec_label_pc_12b4, !insn.addr !49

dec_label_pc_12b4:                                ; preds = %dec_label_pc_12a5, %dec_label_pc_128a
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !50

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b7:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !51
  %0 = call i32 @getuid(), !insn.addr !52
  %1 = icmp eq i32 %0, 0, !insn.addr !53
  %2 = icmp eq i1 %1, false, !insn.addr !54
  br i1 %2, label %dec_label_pc_1351, label %dec_label_pc_12d4, !insn.addr !54

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12b7
  %3 = and i64 %arg1, 4294967295
  %4 = call i64 @mock_setegid(i64 %3), !insn.addr !55
  %5 = trunc i64 %4 to i32, !insn.addr !56
  %6 = icmp eq i32 %5, 0, !insn.addr !57
  br i1 %6, label %dec_label_pc_130a, label %dec_label_pc_12e7, !insn.addr !58

dec_label_pc_12e7:                                ; preds = %dec_label_pc_12d4
  %7 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !59
  %8 = call i32 @fwrite(i64* bitcast ([20 x i8]* @global_var_2008 to i64*), i32 1, i32 19, %_IO_FILE* %7), !insn.addr !60
  br label %dec_label_pc_130a, !insn.addr !60

dec_label_pc_130a:                                ; preds = %dec_label_pc_12e7, %dec_label_pc_12d4
  %9 = call i64 @mock_setegid(i64 ptrtoint (i32* @global_var_3e8 to i64)), !insn.addr !61
  %10 = trunc i64 %9 to i32, !insn.addr !62
  %11 = icmp eq i32 %10, 0, !insn.addr !63
  br i1 %11, label %dec_label_pc_1340, label %dec_label_pc_131d, !insn.addr !64

dec_label_pc_131d:                                ; preds = %dec_label_pc_130a
  %12 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !65
  %13 = call i32 @fwrite(i64* bitcast ([27 x i8]* @global_var_2083 to i64*), i32 1, i32 26, %_IO_FILE* %12), !insn.addr !66
  br label %dec_label_pc_1340, !insn.addr !66

dec_label_pc_1340:                                ; preds = %dec_label_pc_131d, %dec_label_pc_130a
  %14 = call i32 @puts(i8* getelementptr inbounds ([44 x i8], [44 x i8]* @global_var_20a0, i64 0, i64 0)), !insn.addr !67
  store i32 %14, i32* %storemerge.in.reg2mem, !insn.addr !68
  br label %dec_label_pc_1360, !insn.addr !68

dec_label_pc_1351:                                ; preds = %dec_label_pc_12b7
  %15 = call i32 @puts(i8* getelementptr inbounds ([51 x i8], [51 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !69
  store i32 %15, i32* %storemerge.in.reg2mem, !insn.addr !69
  br label %dec_label_pc_1360, !insn.addr !69

dec_label_pc_1360:                                ; preds = %dec_label_pc_1351, %dec_label_pc_1340
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !70

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 3, 2, 1, 0, 4 }
  uselistorder %_IO_FILE** @global_var_4020, { 3, 2, 1, 0 }
  uselistorder i64 (i64)* @mock_setegid, { 2, 1, 0 }
  uselistorder i64 4294967295, { 2, 1, 0 }
  uselistorder i32 ()* @getuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1363:
  %stack_var_-12.0.reg2mem = alloca i32, !insn.addr !71
  %0 = trunc i64 %argc to i32, !insn.addr !72
  %1 = icmp slt i32 %0, 2, !insn.addr !73
  store i32 ptrtoint (i32* @global_var_3e9 to i32), i32* %stack_var_-12.0.reg2mem, !insn.addr !73
  br i1 %1, label %dec_label_pc_1399, label %dec_label_pc_1383, !insn.addr !73

dec_label_pc_1383:                                ; preds = %dec_label_pc_1363
  %2 = ptrtoint i8** %argv to i64, !insn.addr !74
  %3 = add i64 %2, 8, !insn.addr !75
  %4 = inttoptr i64 %3 to i64*, !insn.addr !76
  %5 = load i64, i64* %4, align 8, !insn.addr !76
  %6 = inttoptr i64 %5 to i8*, !insn.addr !77
  %7 = call i32 @atoi(i8* %6), !insn.addr !77
  store i32 %7, i32* %stack_var_-12.0.reg2mem, !insn.addr !78
  br label %dec_label_pc_1399, !insn.addr !78

dec_label_pc_1399:                                ; preds = %dec_label_pc_1383, %dec_label_pc_1363
  %stack_var_-12.0.reload = load i32, i32* %stack_var_-12.0.reg2mem
  %8 = zext i32 %stack_var_-12.0.reload to i64, !insn.addr !79
  %9 = call i64 @function_bad(i64 %8), !insn.addr !80
  %10 = call i64 @function_good(i64 %8), !insn.addr !81
  ret i64 0, !insn.addr !82

; uselistorder directives
  uselistorder i64 0, { 2, 4, 5, 6, 7, 8, 9, 0, 10, 3, 1, 11 }
  uselistorder i32 0, { 2, 3, 4, 5, 6, 7, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !83

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 8, 3, 9, 4, 10, 5, 0, 11, 6 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @setegid(i32) local_unnamed_addr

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
!29 = !{i64 4597}
!30 = !{i64 4605}
!31 = !{i64 4610}
!32 = !{i64 4612}
!33 = !{i64 4614}
!34 = !{i64 4644}
!35 = !{i64 4654}
!36 = !{i64 4662}
!37 = !{i64 4663}
!38 = !{i64 4678}
!39 = !{i64 4686}
!40 = !{i64 4690}
!41 = !{i64 4697}
!42 = !{i64 4702}
!43 = !{i64 4705}
!44 = !{i64 4709}
!45 = !{i64 4711}
!46 = !{i64 4741}
!47 = !{i64 4766}
!48 = !{i64 4771}
!49 = !{i64 4783}
!50 = !{i64 4790}
!51 = !{i64 4791}
!52 = !{i64 4806}
!53 = !{i64 4814}
!54 = !{i64 4818}
!55 = !{i64 4825}
!56 = !{i64 4830}
!57 = !{i64 4833}
!58 = !{i64 4837}
!59 = !{i64 4839}
!60 = !{i64 4869}
!61 = !{i64 4879}
!62 = !{i64 4884}
!63 = !{i64 4887}
!64 = !{i64 4891}
!65 = !{i64 4893}
!66 = !{i64 4923}
!67 = !{i64 4938}
!68 = !{i64 4943}
!69 = !{i64 4955}
!70 = !{i64 4962}
!71 = !{i64 4963}
!72 = !{i64 4975}
!73 = !{i64 4993}
!74 = !{i64 4995}
!75 = !{i64 4999}
!76 = !{i64 5003}
!77 = !{i64 5009}
!78 = !{i64 5014}
!79 = !{i64 5020}
!80 = !{i64 5022}
!81 = !{i64 5032}
!82 = !{i64 5043}
!83 = !{i64 5056}
