source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%hostent = type { i8*, i8**, i32, i32, i8** }

@global_var_4010 = global i64 0
@global_var_2004 = constant [19 x i8] c"Host lookup failed\00"
@global_var_2017 = constant [16 x i8] c"Host found: %s\0A\00"
@global_var_2027 = constant [15 x i8] c"Input too long\00"
@global_var_2036 = constant [12 x i8] c"example.com\00"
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

define i8* @function_10a0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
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

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define %hostent* @function_10f0(i8* %name) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %hostent* @gethostbyname(i8* %name), !insn.addr !12
  ret %hostent* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4956, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-152 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = bitcast i64* %stack_var_-152 to i8*, !insn.addr !30
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %3 = call i8* @strcpy(i8* nonnull %1, i8* %2), !insn.addr !30
  %4 = call %hostent* @gethostbyname(i8* nonnull %1), !insn.addr !31
  %5 = icmp eq %hostent* %4, null, !insn.addr !32
  %6 = icmp eq i1 %5, false, !insn.addr !33
  br i1 %6, label %dec_label_pc_1258, label %dec_label_pc_1247, !insn.addr !33

dec_label_pc_1247:                                ; preds = %dec_label_pc_11e9
  %7 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  br label %dec_label_pc_1279, !insn.addr !35

dec_label_pc_1258:                                ; preds = %dec_label_pc_11e9
  %8 = bitcast %hostent* %4 to i64*, !insn.addr !36
  %9 = load i64, i64* %8, align 8, !insn.addr !36
  %10 = inttoptr i64 %9 to i8*, !insn.addr !37
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2017, i64 0, i64 0), i8* %10), !insn.addr !37
  br label %dec_label_pc_1279, !insn.addr !37

dec_label_pc_1279:                                ; preds = %dec_label_pc_1258, %dec_label_pc_1247
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %13 = icmp eq i64 %0, %12, !insn.addr !38
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %13, label %dec_label_pc_128e, label %dec_label_pc_1289, !insn.addr !39

dec_label_pc_1289:                                ; preds = %dec_label_pc_1279
  call void @__stack_chk_fail(), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_128e, !insn.addr !40

dec_label_pc_128e:                                ; preds = %dec_label_pc_1289, %dec_label_pc_1279
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1290:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-152 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %2 = call i32 @strlen(i8* %1), !insn.addr !44
  %3 = icmp ult i32 %2, 128
  br i1 %3, label %dec_label_pc_12db, label %dec_label_pc_12ca, !insn.addr !45

dec_label_pc_12ca:                                ; preds = %dec_label_pc_1290
  %4 = call i32 @puts(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2027, i64 0, i64 0)), !insn.addr !46
  br label %dec_label_pc_1346, !insn.addr !47

dec_label_pc_12db:                                ; preds = %dec_label_pc_1290
  %5 = bitcast i64* %stack_var_-152 to i8*, !insn.addr !48
  %6 = call i8* @strcpy(i8* nonnull %5, i8* %1), !insn.addr !48
  %7 = call %hostent* @gethostbyname(i8* nonnull %5), !insn.addr !49
  %8 = icmp eq %hostent* %7, null, !insn.addr !50
  %9 = icmp eq i1 %8, false, !insn.addr !51
  br i1 %9, label %dec_label_pc_1325, label %dec_label_pc_1314, !insn.addr !51

dec_label_pc_1314:                                ; preds = %dec_label_pc_12db
  %10 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !52
  br label %dec_label_pc_1346, !insn.addr !53

dec_label_pc_1325:                                ; preds = %dec_label_pc_12db
  %11 = bitcast %hostent* %7 to i64*, !insn.addr !54
  %12 = load i64, i64* %11, align 8, !insn.addr !54
  %13 = inttoptr i64 %12 to i8*, !insn.addr !55
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2017, i64 0, i64 0), i8* %13), !insn.addr !55
  br label %dec_label_pc_1346, !insn.addr !55

dec_label_pc_1346:                                ; preds = %dec_label_pc_1325, %dec_label_pc_1314, %dec_label_pc_12ca
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %16 = icmp eq i64 %0, %15, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %16, label %dec_label_pc_135a, label %dec_label_pc_1355, !insn.addr !57

dec_label_pc_1355:                                ; preds = %dec_label_pc_1346
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_135a, !insn.addr !58

dec_label_pc_135a:                                ; preds = %dec_label_pc_1355, %dec_label_pc_1346
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder %hostent* (i8*)* @gethostbyname, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_135c:
  %storemerge.reg2mem = alloca i64, !insn.addr !60
  %0 = trunc i64 %argc to i32, !insn.addr !61
  %1 = icmp sgt i32 %0, 1, !insn.addr !62
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !62
  br i1 %1, label %dec_label_pc_137c, label %dec_label_pc_13a3, !insn.addr !62

dec_label_pc_137c:                                ; preds = %dec_label_pc_135c
  %2 = ptrtoint i8** %argv to i64, !insn.addr !63
  %3 = add i64 %2, 8, !insn.addr !64
  %4 = inttoptr i64 %3 to i64*, !insn.addr !65
  %5 = load i64, i64* %4, align 8, !insn.addr !65
  %6 = call i64 @function_bad(i64 %5), !insn.addr !66
  %7 = call i64 @function_good(i64 ptrtoint ([12 x i8]* @global_var_2036 to i64)), !insn.addr !67
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !68
  br label %dec_label_pc_13a3, !insn.addr !68

dec_label_pc_13a3:                                ; preds = %dec_label_pc_135c, %dec_label_pc_137c
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !69

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 5, 6, 2, 7, 8, 9, 10, 12, 4, 3, 13, 11 }
  uselistorder label %dec_label_pc_13a3, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !70

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare %hostent* @gethostbyname(i8*) local_unnamed_addr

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
!31 = !{i64 4657}
!32 = !{i64 4669}
!33 = !{i64 4677}
!34 = !{i64 4689}
!35 = !{i64 4694}
!36 = !{i64 4703}
!37 = !{i64 4724}
!38 = !{i64 4734}
!39 = !{i64 4743}
!40 = !{i64 4745}
!41 = !{i64 4751}
!42 = !{i64 4752}
!43 = !{i64 4774}
!44 = !{i64 4799}
!45 = !{i64 4808}
!46 = !{i64 4820}
!47 = !{i64 4825}
!48 = !{i64 4847}
!49 = !{i64 4862}
!50 = !{i64 4874}
!51 = !{i64 4882}
!52 = !{i64 4894}
!53 = !{i64 4899}
!54 = !{i64 4908}
!55 = !{i64 4929}
!56 = !{i64 4938}
!57 = !{i64 4947}
!58 = !{i64 4949}
!59 = !{i64 4955}
!60 = !{i64 4956}
!61 = !{i64 4968}
!62 = !{i64 4979}
!63 = !{i64 4988}
!64 = !{i64 4992}
!65 = !{i64 4996}
!66 = !{i64 5002}
!67 = !{i64 5017}
!68 = !{i64 5022}
!69 = !{i64 5028}
!70 = !{i64 5044}
