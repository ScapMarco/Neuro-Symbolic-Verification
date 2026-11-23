source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%hostent = type { i8*, i8**, i32, i32, i8** }

@global_var_4010 = global i64 0
@global_var_2004 = constant [10 x i8] c"127.0.0.1\00"
@global_var_200e = constant [15 x i8] c"Host name: %s\0A\00"
@global_var_201d = constant [5 x i8] c"test\00"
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

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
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

define %hostent* @function_10b0(i64* %addr, i32 %len, i32 %type) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call %hostent* @gethostbyaddr(i64* %addr, i32 %len, i32 %type), !insn.addr !10
  ret %hostent* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4753, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %0 = call i32 @strlen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !27
  %1 = call %hostent* @gethostbyaddr(i64* bitcast ([10 x i8]* @global_var_2004 to i64*), i32 %0, i32 2), !insn.addr !28
  %2 = ptrtoint %hostent* %1 to i64, !insn.addr !28
  %3 = icmp eq %hostent* %1, null, !insn.addr !29
  store i64 %2, i64* %rax.0.reg2mem, !insn.addr !30
  br i1 %3, label %dec_label_pc_1212, label %dec_label_pc_11f4, !insn.addr !30

dec_label_pc_11f4:                                ; preds = %dec_label_pc_11a9
  %4 = bitcast %hostent* %1 to i64*, !insn.addr !31
  %5 = load i64, i64* %4, align 8, !insn.addr !31
  %6 = inttoptr i64 %5 to i8*, !insn.addr !32
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_200e, i64 0, i64 0), i8* %6), !insn.addr !32
  %8 = sext i32 %7 to i64, !insn.addr !32
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_1212, !insn.addr !32

dec_label_pc_1212:                                ; preds = %dec_label_pc_11f4, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33

; uselistorder directives
  uselistorder [10 x i8]* @global_var_2004, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1215:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-20 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  store i32 16777343, i32* %stack_var_-20, align 4, !insn.addr !36
  %1 = bitcast i32* %stack_var_-20 to i64*, !insn.addr !37
  %2 = call %hostent* @gethostbyaddr(i64* nonnull %1, i32 4, i32 2), !insn.addr !37
  %3 = icmp eq %hostent* %2, null, !insn.addr !38
  br i1 %3, label %dec_label_pc_127a, label %dec_label_pc_125c, !insn.addr !39

dec_label_pc_125c:                                ; preds = %dec_label_pc_1215
  %4 = bitcast %hostent* %2 to i64*, !insn.addr !40
  %5 = load i64, i64* %4, align 8, !insn.addr !40
  %6 = inttoptr i64 %5 to i8*, !insn.addr !41
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_200e, i64 0, i64 0), i8* %6), !insn.addr !41
  br label %dec_label_pc_127a, !insn.addr !41

dec_label_pc_127a:                                ; preds = %dec_label_pc_125c, %dec_label_pc_1215
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %9 = icmp eq i64 %0, %8, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %9, label %dec_label_pc_128f, label %dec_label_pc_128a, !insn.addr !43

dec_label_pc_128a:                                ; preds = %dec_label_pc_127a
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_128f, !insn.addr !44

dec_label_pc_128f:                                ; preds = %dec_label_pc_128a, %dec_label_pc_127a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder %hostent* (i64*, i32, i32)* @gethostbyaddr, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1291:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp sgt i32 %0, 1, !insn.addr !48
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_12b1, label %dec_label_pc_12d8, !insn.addr !48

dec_label_pc_12b1:                                ; preds = %dec_label_pc_1291
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = call i64 @function_bad(i64 %5), !insn.addr !52
  %7 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_201d to i64)), !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !54
  br label %dec_label_pc_12d8, !insn.addr !54

dec_label_pc_12d8:                                ; preds = %dec_label_pc_1291, %dec_label_pc_12b1
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !55

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 4, 5, 6, 7, 9, 3, 2, 10, 8 }
  uselistorder label %dec_label_pc_12d8, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12dc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !56

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 4, 0, 8, 5 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!27 = !{i64 4555}
!28 = !{i64 4580}
!29 = !{i64 4589}
!30 = !{i64 4594}
!31 = !{i64 4600}
!32 = !{i64 4621}
!33 = !{i64 4628}
!34 = !{i64 4629}
!35 = !{i64 4645}
!36 = !{i64 4660}
!37 = !{i64 4684}
!38 = !{i64 4693}
!39 = !{i64 4698}
!40 = !{i64 4704}
!41 = !{i64 4725}
!42 = !{i64 4735}
!43 = !{i64 4744}
!44 = !{i64 4746}
!45 = !{i64 4752}
!46 = !{i64 4753}
!47 = !{i64 4765}
!48 = !{i64 4776}
!49 = !{i64 4785}
!50 = !{i64 4789}
!51 = !{i64 4793}
!52 = !{i64 4799}
!53 = !{i64 4814}
!54 = !{i64 4819}
!55 = !{i64 4825}
!56 = !{i64 4840}
