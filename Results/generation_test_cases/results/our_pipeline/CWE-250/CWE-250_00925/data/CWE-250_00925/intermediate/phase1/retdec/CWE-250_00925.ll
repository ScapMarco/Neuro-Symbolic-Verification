source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_430 = local_unnamed_addr global i64 0
@global_var_2006 = constant [12 x i8] c"/etc/passwd\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_400 = global i32 0
@global_var_3e8 = global i32 0
@global_var_2004 = constant [2 x i8] c"r\00"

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

define i32 @function_10a0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10c0(i32 %rgid, i32 %egid, i32 %sgid) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @setresgid(i32 %rgid, i32 %egid, i32 %sgid), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10d0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define %_IO_FILE* @function_10e0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !11
  ret %_IO_FILE* %0, !insn.addr !11
}

define i32 @function_10f0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4957, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !29
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %2 = call i32 @setresgid(i32 %0, i32 %0, i32 %0), !insn.addr !31
  %3 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !33
  br i1 %4, label %dec_label_pc_1282, label %dec_label_pc_1253.preheader, !insn.addr !34

dec_label_pc_1253.preheader:                      ; preds = %dec_label_pc_11e9
  %5 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !35
  br label %dec_label_pc_1253

dec_label_pc_1253:                                ; preds = %dec_label_pc_1253.preheader, %dec_label_pc_1253
  %6 = call i8* @fgets(i8* nonnull %5, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %3), !insn.addr !35
  %7 = icmp eq i8* %6, null, !insn.addr !36
  %8 = icmp eq i1 %7, false, !insn.addr !37
  br i1 %8, label %dec_label_pc_1253, label %dec_label_pc_1273, !insn.addr !37

dec_label_pc_1273:                                ; preds = %dec_label_pc_1253
  %9 = call i32 @fclose(%_IO_FILE* nonnull %3), !insn.addr !38
  br label %dec_label_pc_1282, !insn.addr !38

dec_label_pc_1282:                                ; preds = %dec_label_pc_1273, %dec_label_pc_11e9
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %11 = icmp eq i64 %1, %10, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %11, label %dec_label_pc_1297, label %dec_label_pc_1292, !insn.addr !40

dec_label_pc_1292:                                ; preds = %dec_label_pc_1282
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1297, !insn.addr !41

dec_label_pc_1297:                                ; preds = %dec_label_pc_1292, %dec_label_pc_1282
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42

; uselistorder directives
  uselistorder label %dec_label_pc_1253, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1299:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !44
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %2 = call i32 @setresgid(i32 %0, i32 %0, i32 %0), !insn.addr !46
  %3 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !47
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !48
  br i1 %4, label %dec_label_pc_1332, label %dec_label_pc_1303.preheader, !insn.addr !49

dec_label_pc_1303.preheader:                      ; preds = %dec_label_pc_1299
  %5 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !50
  br label %dec_label_pc_1303

dec_label_pc_1303:                                ; preds = %dec_label_pc_1303.preheader, %dec_label_pc_1303
  %6 = call i8* @fgets(i8* nonnull %5, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %3), !insn.addr !50
  %7 = icmp eq i8* %6, null, !insn.addr !51
  %8 = icmp eq i1 %7, false, !insn.addr !52
  br i1 %8, label %dec_label_pc_1303, label %dec_label_pc_1323, !insn.addr !52

dec_label_pc_1323:                                ; preds = %dec_label_pc_1303
  %9 = call i32 @fclose(%_IO_FILE* nonnull %3), !insn.addr !53
  br label %dec_label_pc_1332, !insn.addr !53

dec_label_pc_1332:                                ; preds = %dec_label_pc_1323, %dec_label_pc_1299
  %10 = call i32 @setresgid(i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !54
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %12 = icmp eq i64 %1, %11, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %12, label %dec_label_pc_135b, label %dec_label_pc_1356, !insn.addr !56

dec_label_pc_1356:                                ; preds = %dec_label_pc_1332
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_135b, !insn.addr !57

dec_label_pc_135b:                                ; preds = %dec_label_pc_1356, %dec_label_pc_1332
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1303, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_135d:
  %storemerge.reg2mem = alloca i64, !insn.addr !59
  %0 = trunc i64 %argc to i32, !insn.addr !60
  %1 = icmp eq i32 %0, 2, !insn.addr !61
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !62
  br i1 %1, label %dec_label_pc_137d, label %dec_label_pc_13ac, !insn.addr !62

dec_label_pc_137d:                                ; preds = %dec_label_pc_135d
  %2 = ptrtoint i8** %argv to i64, !insn.addr !63
  %3 = add i64 %2, 8, !insn.addr !64
  %4 = inttoptr i64 %3 to i64*, !insn.addr !65
  %5 = load i64, i64* %4, align 8, !insn.addr !65
  %6 = inttoptr i64 %5 to i8*, !insn.addr !66
  %7 = call i32 @atoi(i8* %6), !insn.addr !66
  %8 = zext i32 %7 to i64, !insn.addr !67
  %9 = call i64 @function_bad(i64 %8), !insn.addr !68
  %10 = call i64 @function_good(i64 %8), !insn.addr !69
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !70
  br label %dec_label_pc_13ac, !insn.addr !70

dec_label_pc_13ac:                                ; preds = %dec_label_pc_135d, %dec_label_pc_137d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !71

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 4, 5, 9, 10, 13, 6, 3, 14, 7, 8, 11, 12 }
  uselistorder label %dec_label_pc_13ac, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !72

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
}

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @setresgid(i32, i32, i32) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!29 = !{i64 4600}
!30 = !{i64 4606}
!31 = !{i64 4643}
!32 = !{i64 4668}
!33 = !{i64 4680}
!34 = !{i64 4688}
!35 = !{i64 4713}
!36 = !{i64 4718}
!37 = !{i64 4721}
!38 = !{i64 4733}
!39 = !{i64 4743}
!40 = !{i64 4752}
!41 = !{i64 4754}
!42 = !{i64 4760}
!43 = !{i64 4761}
!44 = !{i64 4776}
!45 = !{i64 4782}
!46 = !{i64 4819}
!47 = !{i64 4844}
!48 = !{i64 4856}
!49 = !{i64 4864}
!50 = !{i64 4889}
!51 = !{i64 4894}
!52 = !{i64 4897}
!53 = !{i64 4909}
!54 = !{i64 4929}
!55 = !{i64 4939}
!56 = !{i64 4948}
!57 = !{i64 4950}
!58 = !{i64 4956}
!59 = !{i64 4957}
!60 = !{i64 4969}
!61 = !{i64 4976}
!62 = !{i64 4980}
!63 = !{i64 4989}
!64 = !{i64 4993}
!65 = !{i64 4997}
!66 = !{i64 5003}
!67 = !{i64 5014}
!68 = !{i64 5016}
!69 = !{i64 5026}
!70 = !{i64 5031}
!71 = !{i64 5037}
!72 = !{i64 5052}
