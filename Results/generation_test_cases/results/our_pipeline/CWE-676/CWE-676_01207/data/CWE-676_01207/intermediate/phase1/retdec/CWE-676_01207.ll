source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%hostent = type { i8*, i8**, i32, i32, i8** }

@global_var_4010 = global i64 0
@global_var_2006 = constant [15 x i8] c"Host name: %s\0A\00"
@global_var_2015 = constant [10 x i8] c"127.0.0.1\00"
@0 = external global i32
@1 = internal constant [2 x i8] c".\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c".\00"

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

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_10b0(i8* %s, i32 %c) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @strchr(i8* %s, i32 %c), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i8* @function_10d0(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !10
  ret i8* %0, !insn.addr !10
}

define i32 @function_10e0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define %hostent* @function_10f0(i64* %addr, i32 %len, i32 %type) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %hostent* @gethostbyaddr(i64* %addr, i32 %len, i32 %type), !insn.addr !12
  ret %hostent* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4989, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-48.01.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-20 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !29
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %2 = add i64 %0, -12
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %arg1, i64* %stack_var_-48.01.reg2mem
  br label %dec_label_pc_1211

dec_label_pc_1211:                                ; preds = %dec_label_pc_1211, %dec_label_pc_11e9
  %stack_var_-48.01.reload = load i64, i64* %stack_var_-48.01.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = inttoptr i64 %stack_var_-48.01.reload to i8*, !insn.addr !31
  %4 = call i8* @strtok(i8* %3, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !31
  %5 = call i32 @atoi(i8* %4), !insn.addr !32
  %6 = trunc i32 %5 to i8, !insn.addr !33
  %7 = add nuw nsw i64 %2, %indvars.iv.reload, !insn.addr !33
  %8 = inttoptr i64 %7 to i8*, !insn.addr !33
  store i8 %6, i8* %8, align 1, !insn.addr !33
  %9 = call i8* @strchr(i8* %3, i32 46), !insn.addr !34
  %10 = ptrtoint i8* %9 to i64, !insn.addr !34
  %11 = add i64 %10, 1, !insn.addr !35
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 4
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !36
  store i64 %11, i64* %stack_var_-48.01.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_125d, label %dec_label_pc_1211, !insn.addr !36

dec_label_pc_125d:                                ; preds = %dec_label_pc_1211
  %12 = call %hostent* @gethostbyaddr(i64* nonnull %stack_var_-20, i32 4, i32 2), !insn.addr !37
  %13 = icmp eq %hostent* %12, null, !insn.addr !38
  br i1 %13, label %dec_label_pc_129c, label %dec_label_pc_127e, !insn.addr !39

dec_label_pc_127e:                                ; preds = %dec_label_pc_125d
  %14 = bitcast %hostent* %12 to i64*, !insn.addr !40
  %15 = load i64, i64* %14, align 8, !insn.addr !40
  %16 = inttoptr i64 %15 to i8*, !insn.addr !41
  %17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2006, i64 0, i64 0), i8* %16), !insn.addr !41
  br label %dec_label_pc_129c, !insn.addr !41

dec_label_pc_129c:                                ; preds = %dec_label_pc_127e, %dec_label_pc_125d
  %18 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %19 = icmp eq i64 %1, %18, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %19, label %dec_label_pc_12b1, label %dec_label_pc_12ac, !insn.addr !43

dec_label_pc_12ac:                                ; preds = %dec_label_pc_129c
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_12b1, !insn.addr !44

dec_label_pc_12b1:                                ; preds = %dec_label_pc_12ac, %dec_label_pc_129c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-48.01.reg2mem, { 1, 0, 2 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b3:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-48.01.reg2mem = alloca i64, !insn.addr !46
  %indvars.iv.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-20 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !47
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %2 = add i64 %0, -12
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %arg1, i64* %stack_var_-48.01.reg2mem
  br label %dec_label_pc_12db

dec_label_pc_12db:                                ; preds = %dec_label_pc_12db, %dec_label_pc_12b3
  %stack_var_-48.01.reload = load i64, i64* %stack_var_-48.01.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = inttoptr i64 %stack_var_-48.01.reload to i8*, !insn.addr !49
  %4 = call i8* @strtok(i8* %3, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !49
  %5 = call i32 @atoi(i8* %4), !insn.addr !50
  %6 = trunc i32 %5 to i8, !insn.addr !51
  %7 = add nuw nsw i64 %2, %indvars.iv.reload, !insn.addr !51
  %8 = inttoptr i64 %7 to i8*, !insn.addr !51
  store i8 %6, i8* %8, align 1, !insn.addr !51
  %9 = call i8* @strchr(i8* %3, i32 46), !insn.addr !52
  %10 = ptrtoint i8* %9 to i64, !insn.addr !52
  %11 = add i64 %10, 1, !insn.addr !53
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 4
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !54
  store i64 %11, i64* %stack_var_-48.01.reg2mem, !insn.addr !54
  br i1 %exitcond, label %dec_label_pc_1327, label %dec_label_pc_12db, !insn.addr !54

dec_label_pc_1327:                                ; preds = %dec_label_pc_12db
  %12 = call %hostent* @gethostbyaddr(i64* nonnull %stack_var_-20, i32 4, i32 2), !insn.addr !55
  %13 = icmp eq %hostent* %12, null, !insn.addr !56
  br i1 %13, label %dec_label_pc_1366, label %dec_label_pc_1348, !insn.addr !57

dec_label_pc_1348:                                ; preds = %dec_label_pc_1327
  %14 = bitcast %hostent* %12 to i64*, !insn.addr !58
  %15 = load i64, i64* %14, align 8, !insn.addr !58
  %16 = inttoptr i64 %15 to i8*, !insn.addr !59
  %17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2006, i64 0, i64 0), i8* %16), !insn.addr !59
  br label %dec_label_pc_1366, !insn.addr !59

dec_label_pc_1366:                                ; preds = %dec_label_pc_1348, %dec_label_pc_1327
  %18 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %19 = icmp eq i64 %1, %18, !insn.addr !60
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %19, label %dec_label_pc_137b, label %dec_label_pc_1376, !insn.addr !61

dec_label_pc_1376:                                ; preds = %dec_label_pc_1366
  call void @__stack_chk_fail(), !insn.addr !62
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_137b, !insn.addr !62

dec_label_pc_137b:                                ; preds = %dec_label_pc_1376, %dec_label_pc_1366
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %stack_var_-48.01.reg2mem, { 1, 0, 2 }
  uselistorder %hostent* (i64*, i32, i32)* @gethostbyaddr, { 1, 0, 2 }
  uselistorder i64 1, { 0, 2, 1, 3 }
  uselistorder i8* (i8*, i32)* @strchr, { 1, 0, 2 }
  uselistorder i32 (i8*)* @atoi, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_137d:
  %storemerge.reg2mem = alloca i8*, !insn.addr !64
  %0 = trunc i64 %argc to i32, !insn.addr !65
  %1 = icmp sgt i32 %0, 1, !insn.addr !66
  store i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2015, i64 0, i64 0), i8** %storemerge.reg2mem, !insn.addr !66
  br i1 %1, label %dec_label_pc_13a3, label %dec_label_pc_13af, !insn.addr !66

dec_label_pc_13a3:                                ; preds = %dec_label_pc_137d
  %2 = ptrtoint i8** %argv to i64, !insn.addr !67
  %3 = add i64 %2, 8, !insn.addr !68
  %4 = inttoptr i64 %3 to i64*, !insn.addr !68
  %5 = load i64, i64* %4, align 8, !insn.addr !68
  %6 = inttoptr i64 %5 to i8*, !insn.addr !69
  store i8* %6, i8** %storemerge.reg2mem, !insn.addr !69
  br label %dec_label_pc_13af, !insn.addr !69

dec_label_pc_13af:                                ; preds = %dec_label_pc_137d, %dec_label_pc_13a3
  %storemerge.reload = load i8*, i8** %storemerge.reg2mem
  %7 = ptrtoint i8* %storemerge.reload to i64, !insn.addr !70
  %8 = call i64 @function_bad(i64 %7), !insn.addr !71
  %9 = call i64 @function_good(i64 ptrtoint ([10 x i8]* @global_var_2015 to i64)), !insn.addr !72
  ret i64 0, !insn.addr !73

; uselistorder directives
  uselistorder i8** %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 5, 11, 12, 0, 1, 2, 13, 14, 6, 7, 3, 16, 8, 4, 17, 9, 10, 15 }
  uselistorder [10 x i8]* @global_var_2015, { 1, 0 }
  uselistorder label %dec_label_pc_13af, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !74

; uselistorder directives
  uselistorder i32 1, { 1, 10, 2, 12, 11, 5, 4, 3, 14, 13, 8, 7, 6, 0, 15, 9 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @strchr(i8*, i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare %hostent* @gethostbyaddr(i64*, i32, i32) local_unnamed_addr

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
!29 = !{i64 4590}
!30 = !{i64 4601}
!31 = !{i64 4642}
!32 = !{i64 4650}
!33 = !{i64 4662}
!34 = !{i64 4678}
!35 = !{i64 4683}
!36 = !{i64 4699}
!37 = !{i64 4718}
!38 = !{i64 4727}
!39 = !{i64 4732}
!40 = !{i64 4738}
!41 = !{i64 4759}
!42 = !{i64 4769}
!43 = !{i64 4778}
!44 = !{i64 4780}
!45 = !{i64 4786}
!46 = !{i64 4787}
!47 = !{i64 4792}
!48 = !{i64 4803}
!49 = !{i64 4844}
!50 = !{i64 4852}
!51 = !{i64 4864}
!52 = !{i64 4880}
!53 = !{i64 4885}
!54 = !{i64 4901}
!55 = !{i64 4920}
!56 = !{i64 4929}
!57 = !{i64 4934}
!58 = !{i64 4940}
!59 = !{i64 4961}
!60 = !{i64 4971}
!61 = !{i64 4980}
!62 = !{i64 4982}
!63 = !{i64 4988}
!64 = !{i64 4989}
!65 = !{i64 5001}
!66 = !{i64 5012}
!67 = !{i64 5027}
!68 = !{i64 5031}
!69 = !{i64 5035}
!70 = !{i64 5039}
!71 = !{i64 5046}
!72 = !{i64 5061}
!73 = !{i64 5072}
!74 = !{i64 5088}
