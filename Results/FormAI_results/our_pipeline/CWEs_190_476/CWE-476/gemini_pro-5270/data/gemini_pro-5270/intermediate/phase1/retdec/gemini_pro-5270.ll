source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [13 x i8] c"Abracadabra!\00"
@global_var_420 = local_unnamed_addr global i64 137438953617
@global_var_2011 = constant [23 x i8] c"Enter the plain text: \00"
@global_var_2028 = constant [3 x i8] c"%s\00"
@global_var_202b = constant [20 x i8] c"Encrypted text: %s\0A\00"
@global_var_203f = constant [20 x i8] c"Decrypted text: %s\0A\00"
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

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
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

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4977, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @encrypt(i64* %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %storemerge.off07.reg2mem = alloca i32, !insn.addr !28
  %storemerge.off058.reg2mem = alloca i64, !insn.addr !28
  %.reg2mem = alloca i8, !insn.addr !28
  %0 = ptrtoint i64* %arg1 to i64
  %1 = bitcast i64* %arg1 to i8*
  %2 = call i32 @strlen(i8* %1), !insn.addr !29
  %3 = add i32 %2, 1, !insn.addr !30
  %4 = call i64* @malloc(i32 %3), !insn.addr !31
  %5 = ptrtoint i64* %4 to i64, !insn.addr !31
  %6 = load i8, i8* %1, align 1, !insn.addr !32
  %7 = icmp eq i8 %6, 0, !insn.addr !33
  %8 = icmp eq i1 %7, false, !insn.addr !34
  store i8 %6, i8* %.reg2mem, !insn.addr !34
  store i64 0, i64* %storemerge.off058.reg2mem, !insn.addr !34
  store i32 0, i32* %storemerge.off07.reg2mem, !insn.addr !34
  br i1 %8, label %dec_label_pc_121e, label %dec_label_pc_1291, !insn.addr !34

dec_label_pc_121e:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_121e
  %storemerge.off07.reload = load i32, i32* %storemerge.off07.reg2mem
  %storemerge.off058.reload = load i64, i64* %storemerge.off058.reg2mem
  %.reload = load i8, i8* %.reg2mem
  %9 = add i64 %storemerge.off058.reload, ptrtoint ([13 x i8]* @global_var_2004 to i64), !insn.addr !35
  %10 = inttoptr i64 %9 to i8*, !insn.addr !36
  %11 = load i8, i8* %10, align 1, !insn.addr !36
  %12 = add i64 %storemerge.off058.reload, %5, !insn.addr !37
  %13 = xor i8 %11, %.reload
  %14 = inttoptr i64 %12 to i8*, !insn.addr !38
  store i8 %13, i8* %14, align 1, !insn.addr !38
  %15 = add i32 %storemerge.off07.reload, 1, !insn.addr !39
  %extract.t6 = sext i32 %15 to i64
  %16 = add i64 %extract.t6, %0, !insn.addr !40
  %17 = inttoptr i64 %16 to i8*, !insn.addr !32
  %18 = load i8, i8* %17, align 1, !insn.addr !32
  %19 = icmp eq i8 %18, 0, !insn.addr !33
  %20 = icmp eq i1 %19, false, !insn.addr !34
  store i8 %18, i8* %.reg2mem, !insn.addr !34
  store i64 %extract.t6, i64* %storemerge.off058.reg2mem, !insn.addr !34
  store i32 %15, i32* %storemerge.off07.reg2mem, !insn.addr !34
  br i1 %20, label %dec_label_pc_121e, label %dec_label_pc_1291, !insn.addr !34

dec_label_pc_1291:                                ; preds = %dec_label_pc_121e, %dec_label_pc_11e9
  %21 = call i32 @strlen(i8* %1), !insn.addr !41
  %22 = sext i32 %21 to i64, !insn.addr !41
  %23 = add i64 %22, %5, !insn.addr !42
  %24 = inttoptr i64 %23 to i8*, !insn.addr !43
  store i8 0, i8* %24, align 1, !insn.addr !43
  ret i64 %5, !insn.addr !44

; uselistorder directives
  uselistorder i64 %storemerge.off058.reload, { 1, 0 }
  uselistorder i64 %5, { 2, 0, 1 }
  uselistorder i8* %1, { 1, 0, 2 }
  uselistorder i8* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.off058.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge.off07.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_121e, { 1, 0 }
}

define i64 @decrypt(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ad:
  %storemerge.off07.reg2mem = alloca i32, !insn.addr !45
  %storemerge.off058.reg2mem = alloca i64, !insn.addr !45
  %.reg2mem = alloca i8, !insn.addr !45
  %0 = inttoptr i64 %arg1 to i8*
  %1 = call i32 @strlen(i8* %0), !insn.addr !46
  %2 = add i32 %1, 1, !insn.addr !47
  %3 = call i64* @malloc(i32 %2), !insn.addr !48
  %4 = ptrtoint i64* %3 to i64, !insn.addr !48
  %5 = load i8, i8* %0, align 1, !insn.addr !49
  %6 = icmp eq i8 %5, 0, !insn.addr !50
  %7 = icmp eq i1 %6, false, !insn.addr !51
  store i8 %5, i8* %.reg2mem, !insn.addr !51
  store i64 0, i64* %storemerge.off058.reg2mem, !insn.addr !51
  store i32 0, i32* %storemerge.off07.reg2mem, !insn.addr !51
  br i1 %7, label %dec_label_pc_12e2, label %dec_label_pc_1355, !insn.addr !51

dec_label_pc_12e2:                                ; preds = %dec_label_pc_12ad, %dec_label_pc_12e2
  %storemerge.off07.reload = load i32, i32* %storemerge.off07.reg2mem
  %storemerge.off058.reload = load i64, i64* %storemerge.off058.reg2mem
  %.reload = load i8, i8* %.reg2mem
  %8 = add i64 %storemerge.off058.reload, ptrtoint ([13 x i8]* @global_var_2004 to i64), !insn.addr !52
  %9 = inttoptr i64 %8 to i8*, !insn.addr !53
  %10 = load i8, i8* %9, align 1, !insn.addr !53
  %11 = add i64 %storemerge.off058.reload, %4, !insn.addr !54
  %12 = xor i8 %10, %.reload
  %13 = inttoptr i64 %11 to i8*, !insn.addr !55
  store i8 %12, i8* %13, align 1, !insn.addr !55
  %14 = add i32 %storemerge.off07.reload, 1, !insn.addr !56
  %extract.t6 = sext i32 %14 to i64
  %15 = add i64 %extract.t6, %arg1, !insn.addr !57
  %16 = inttoptr i64 %15 to i8*, !insn.addr !49
  %17 = load i8, i8* %16, align 1, !insn.addr !49
  %18 = icmp eq i8 %17, 0, !insn.addr !50
  %19 = icmp eq i1 %18, false, !insn.addr !51
  store i8 %17, i8* %.reg2mem, !insn.addr !51
  store i64 %extract.t6, i64* %storemerge.off058.reg2mem, !insn.addr !51
  store i32 %14, i32* %storemerge.off07.reg2mem, !insn.addr !51
  br i1 %19, label %dec_label_pc_12e2, label %dec_label_pc_1355, !insn.addr !51

dec_label_pc_1355:                                ; preds = %dec_label_pc_12e2, %dec_label_pc_12ad
  %20 = call i32 @strlen(i8* %0), !insn.addr !58
  %21 = sext i32 %20 to i64, !insn.addr !58
  %22 = add i64 %21, %4, !insn.addr !59
  %23 = inttoptr i64 %22 to i8*, !insn.addr !60
  store i8 0, i8* %23, align 1, !insn.addr !60
  ret i64 %4, !insn.addr !61

; uselistorder directives
  uselistorder i64 %storemerge.off058.reload, { 1, 0 }
  uselistorder i64 %4, { 2, 0, 1 }
  uselistorder i8* %0, { 1, 0, 2 }
  uselistorder i8* %.reg2mem, { 2, 0, 1 }
  uselistorder i64* %storemerge.off058.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge.off07.reg2mem, { 2, 0, 1 }
  uselistorder i1 false, { 2, 0, 3, 1, 4 }
  uselistorder i8 0, { 2, 3, 0, 4, 5, 1, 6 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_12e2, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1371:
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %stack_var_-1048 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !64
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2028, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !65
  %3 = call i64 @encrypt(i64* nonnull %stack_var_-1048), !insn.addr !66
  %4 = inttoptr i64 %3 to i8*, !insn.addr !67
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_202b, i64 0, i64 0), i8* %4), !insn.addr !68
  %6 = call i64 @decrypt(i64 %3), !insn.addr !69
  %7 = inttoptr i64 %6 to i8*, !insn.addr !70
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_203f, i64 0, i64 0), i8* %7), !insn.addr !70
  %9 = inttoptr i64 %3 to i64*
  call void @free(i64* %9), !insn.addr !71
  %10 = inttoptr i64 %6 to i64*, !insn.addr !72
  call void @free(i64* %10), !insn.addr !72
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !73
  %12 = icmp eq i64 %0, %11, !insn.addr !73
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !74
  br i1 %12, label %dec_label_pc_1460, label %dec_label_pc_145b, !insn.addr !74

dec_label_pc_145b:                                ; preds = %dec_label_pc_1371
  call void @__stack_chk_fail(), !insn.addr !75
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !75
  br label %dec_label_pc_1460, !insn.addr !75

dec_label_pc_1460:                                ; preds = %dec_label_pc_145b, %dec_label_pc_1371
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !76

; uselistorder directives
  uselistorder i64* %stack_var_-1048, { 1, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 2, 0, 3 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 9, 10, 11, 12, 1, 2, 14, 4, 3, 15, 13 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1464:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !77

; uselistorder directives
  uselistorder i32 1, { 1, 12, 2, 14, 10, 5, 4, 3, 15, 11, 8, 7, 6, 0, 13, 9 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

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
!29 = !{i64 4608}
!30 = !{i64 4613}
!31 = !{i64 4620}
!32 = !{i64 4746}
!33 = !{i64 4749}
!34 = !{i64 4751}
!35 = !{i64 4693}
!36 = !{i64 4706}
!37 = !{i64 4720}
!38 = !{i64 4727}
!39 = !{i64 4729}
!40 = !{i64 4743}
!41 = !{i64 4760}
!42 = !{i64 4769}
!43 = !{i64 4772}
!44 = !{i64 4780}
!45 = !{i64 4781}
!46 = !{i64 4804}
!47 = !{i64 4809}
!48 = !{i64 4816}
!49 = !{i64 4942}
!50 = !{i64 4945}
!51 = !{i64 4947}
!52 = !{i64 4889}
!53 = !{i64 4902}
!54 = !{i64 4916}
!55 = !{i64 4923}
!56 = !{i64 4925}
!57 = !{i64 4939}
!58 = !{i64 4956}
!59 = !{i64 4965}
!60 = !{i64 4968}
!61 = !{i64 4976}
!62 = !{i64 4977}
!63 = !{i64 4992}
!64 = !{i64 5022}
!65 = !{i64 5052}
!66 = !{i64 5067}
!67 = !{i64 5072}
!68 = !{i64 5104}
!69 = !{i64 5119}
!70 = !{i64 5156}
!71 = !{i64 5171}
!72 = !{i64 5186}
!73 = !{i64 5200}
!74 = !{i64 5209}
!75 = !{i64 5211}
!76 = !{i64 5217}
!77 = !{i64 5232}
